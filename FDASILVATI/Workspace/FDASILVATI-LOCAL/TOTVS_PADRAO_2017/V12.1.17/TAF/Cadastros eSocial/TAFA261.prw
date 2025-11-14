#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA261.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA261
Afastamento Temporario (S-2230)

Evento foi reescrito após alinhamento de comportamento com todas as linha de produto TOTVS
que integram com o TAF, atenção na manutenção !

@Author Rodrigo Aguilar
@since 27/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA261()

Private oBrw as object

oBrw :=  FWmBrowse():New()

//------------------------------------------------------------
// Função que indica se o ambiente é válido para o eSocial 2.3
//------------------------------------------------------------
If TafAtualizado()

	//------------------------------------------------------------------------------------------
	//Verifico se o dicionário do cliente está compatível com a versão de repositório que possui
	//------------------------------------------------------------------------------------------
	If TAFAlsInDic( "T6M" )

		oBrw:SetDescription( STR0001 )  			//Afastamento Temporario
		oBrw:SetAlias( 'CM6' )
		oBrw:SetMenuDef( 'TAFA261' )
		oBrw:SetCacheView( .F. )
		oBrw:DisableDetails()
		
		If FindFunction('TAFSetFilter')
			oBrw:SetFilterDefault(TAFBrwSetFilter("CM6","TAFA261","S-2230"))
		Else
			oBrw:SetFilterDefault( "CM6_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
		EndIf
		
		If TafColumnPos( "CM6_XMLREC" )
			oBrw:AddLegend( "CM6_XMLREC  == 'COMP'	", "BROWN" 	, 'Afastamento Completo (Início e Término)' )
		EndIf
		oBrw:AddLegend( "CM6_EVENTO  == 'I' 	", "GREEN" 	, 'Início do Afastamento'  )
		oBrw:AddLegend( "CM6_EVENTO  == 'R' 	", "WHITE" 	, 'Afastamento Retificado' )
		oBrw:AddLegend( "CM6_EVENTO  == 'F' 	", "BLACK" 	, 'Término do Afastamento' )
		oBrw:AddLegend( "CM6_EVENTO  == 'E' 	", "RED" 		, 'Afastamento Excluído' )

		oBrw:Activate()

	Else
		Aviso( STR0013, TafAmbInvMsg(), { STR0014 }, 2 ) //##"Dicionário Incompatível" ##"Encerrar"

	EndIf

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Rodrig Aguilar
@since 27/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAFA261Op('2')" , "1" } )
Aadd( aFuncao, { "" , "TAFA261Op('3')" , "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xFunNewHis" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'CM6', 'TAFA261' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'CM6', 'TAFA261' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'CM6', 'S-2230' , 'evtAfastTemp' , 'TAF261Xml' )" , "5" } )

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA261' OPERATION 2 ACCESS 0
	
	// Menu dos extemporâneos
	If FindFunction( "xFunNewHis" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA261", "CM6" )
	EndIf
Else
	aRotina	:=	xFunMnuTAF( "TAFA261" , , aFuncao, ,STR0009,,STR0011) //"Retificar Evento" "Término do Afastamento"
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Rodrigo Aguilar
@since 27/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruCM6 	as object
Local oStruT6M 	as object
Local oModel   	as object

Local bValidCM6	as codeblock

oStruCM6	:= FWFormStruct( 1, 'CM6' )
oStruT6M	:= FWFormStruct( 1, 'T6M' )

oModel 	:= MPFormModel():New( 'TAFA261',, { |oModel| ValidModel( oModel ) }, { |oModel| SaveModel( oModel ) } )

bValidCM6	:=	{ |oModelCM6, cAction, cIDField, xValue| ValidCM6( oModelCM6, cAction, cIDField, xValue ) }

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCM6:SetProperty( "*", MODEL_FIELD_VALID, )
	oStruT6M:SetProperty( "*", MODEL_FIELD_VALID, )
EndIf

If Type( "cOperEvnt" ) <> "U"
	
	If cOperEvnt == '3'

		oStruCM6:SetProperty( "CM6_FUNC"  ,MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DFUNC" ,MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DTAFAS",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_MOTVAF",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DMOTVA",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_INFMTV",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_TPACID",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_OBSERV",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_CNPJCE",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_INFOCE",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_CNPJSD",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_INFOSD",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_ORIRET",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_IDPROC",MODEL_FIELD_WHEN,{|| .F. })
		oStruCM6:SetProperty( "CM6_DPROCJ",MODEL_FIELD_WHEN,{|| .F. })
		
		oStruT6M:SetProperty( "T6M_CODCID",MODEL_FIELD_WHEN,{|| .F. })
		oStruT6M:SetProperty( "T6M_DIASAF",MODEL_FIELD_WHEN,{|| .F. })
		oStruT6M:SetProperty( "T6M_IDPROF",MODEL_FIELD_WHEN,{|| .F. })
	
	EndIf
	
EndIf

//--------------------------------------
// Informações do afastamento temporário
//--------------------------------------
oModel:AddFields('MODEL_CM6', /*cOwner*/, oStruCM6, bValidCM6)

//---------------
// Info Atestado
//---------------
oModel:AddGrid('MODEL_T6M', 'MODEL_CM6', oStruT6M)
oModel:GetModel('MODEL_T6M'):SetOptional(.T.)
oModel:GetModel('MODEL_T6M'):SetUniqueLine({'T6M_SEQUEN'})
oModel:GetModel('MODEL_T6M'):SetMaxLine(9)

//------------
//Primary Key
//------------
oModel:GetModel('MODEL_CM6'):SetPrimaryKey({'CM6_FILIAL', 'CM6_FUNC', 'CM6_DTAFAS'})

//----------
//Relations
//----------
oModel:SetRelation('MODEL_T6M', {{'T6M_FILIAL','xFilial("T6M")'}, {'T6M_ID','CM6_ID'}, {'T6M_VERSAO','CM6_VERSAO'}}, T6M->(IndexKey(1)))

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Rodrigo Aguilar
@since 27/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   	as object
Local oStruCM6a 	as object
Local oStruCM6b	as object
Local oStruT6M	as object
Local oView    	as object

Local cCmpFil		as character
Local cCmpTrans	as character
Local cVinculo	as character
Local cIniAfast	as character
Local cInfoCess	as character
Local cMandSind	as character
Local cInfoRet	as character
Local cFimAfast	as character

Local nI			as numeric
Local aCmpGrp		as array

//--------------------------------------------------------
//Atribuindo os valores iniciais para as variáveis criadas
//--------------------------------------------------------
oModel		:= FwLoadModel("TAFA261")
oStruCM6a	:= Nil
oStruCM6b	:= Nil
oStruT6M	:= FWFormStruct( 2, 'T6M' )

cCmpFil	:= ""
cCmpTrans	:= ""
cVinculo	:= ""
cIniAfast	:= ""
cInfoCess	:= ""
cMandSind	:= ""
cInfoRet	:= ""
cFimAfast	:= ""

nI			:= 0
aCmpGrp	:= {}

oView		:= FWFormView():New()
oView:SetModel( oModel )

//--------------------------------------------
// Campos do folder Informacoes do Afastamento
//--------------------------------------------
cVinculo	:= 'CM6_ID|CM6_FUNC|CM6_DFUNC|'
cIniAfast	:= 'CM6_DTAFAS|CM6_MOTVAF|CM6_DMOTVA|CM6_INFMTV|CM6_TPACID|CM6_OBSERV|'
cInfoCess	:= 'CM6_CNPJCE|CM6_INFOCE|'
cMandSind	:= 'CM6_CNPJSD|CM6_INFOSD|'
cInfoRet	:= 'CM6_ORIRET|CM6_IDPROC|CM6_DPROCJ|'
cFimAfast	:= 'CM6_DTFAFA|'

cCmpFil	:= cVinculo + cIniAfast + cInfoCess + cMandSind + cInfoRet + cFimAfast
oStruCM6a	:= FwFormStruct( 2, "CM6",{|x| Alltrim( x ) + "|" $ cCmpFil } )

//--------------------------
// Ordem dos campos na tela
//--------------------------
oStruCM6a:SetProperty( "CM6_INFMTV"	, MVC_VIEW_ORDEM	, "09"	)
oStruCM6a:SetProperty( "CM6_TPACID"	, MVC_VIEW_ORDEM	, "10"	)
oStruCM6a:SetProperty( "CM6_OBSERV"	, MVC_VIEW_ORDEM	, "11"	)

oStruCM6a:SetProperty( "CM6_CNPJCE"	, MVC_VIEW_ORDEM	, "17"	)
oStruCM6a:SetProperty( "CM6_INFOCE"	, MVC_VIEW_ORDEM	, "18"	)

oStruCM6a:SetProperty( "CM6_ORIRET"	, MVC_VIEW_ORDEM	, "31"	)
oStruCM6a:SetProperty( "CM6_IDPROC"	, MVC_VIEW_ORDEM	, "32"	)
oStruCM6a:SetProperty( "CM6_DPROCJ"	, MVC_VIEW_ORDEM	, "33"	)

//-------------------------------------------
// Campos do folder Protocolo de Transmissão
//-------------------------------------------
cCmpTrans	:= 'CM6_PROTUL|'
oStruCM6b	:= FwFormStruct( 2, "CM6",{|x| Alltrim( x ) + "|" $ cCmpTrans } )

oStruCM6a:AddGroup( "GRP_AFAST_01", "", "", 1 )      //"Informações de Identificação do Trabalhador e do Vínculo"
oStruCM6a:AddGroup( "GRP_AFAST_02", STR0018, "", 1 ) //"Informações do Afastamento Temporário - Início" 
oStruCM6a:AddGroup( "GRP_AFAST_03", STR0019, "", 1 ) //"Afastamento por Cessão ou Requisição do Trabalhador"
oStruCM6a:AddGroup( "GRP_AFAST_04", STR0020, "", 1 ) //"Afastamento para Exercício de Mandato Sindical"
oStruCM6a:AddGroup( "GRP_AFAST_05", STR0021, "", 1 ) //"Informações de Retificação do Afastamento Temporário"
oStruCM6a:AddGroup( "GRP_AFAST_06", STR0022, "", 1 ) //"Informações do Término do Afastamento"


aCmpGrp := StrToKarr( cVinculo, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCM6a:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_AFAST_01" )
Next nI

aCmpGrp := StrToKarr( cIniAfast, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCM6a:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_AFAST_02" )
Next nI

aCmpGrp := StrToKarr( cInfoCess, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCM6a:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_AFAST_03" )
Next nI

aCmpGrp := StrToKarr( cMandSind, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCM6a:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_AFAST_04" )
Next nI

aCmpGrp := StrToKarr( cInfoRet, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCM6a:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_AFAST_05" )
Next nI

aCmpGrp := StrToKarr( cFimAfast, "|" )
For nI := 1 to Len( aCmpGrp )
	oStruCM6a:SetProperty( aCmpGrp[nI], MVC_VIEW_GROUP_NUMBER, "GRP_AFAST_06" )
Next nI

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruCM6b,"CM6")
EndIf

/*----------------------------------------------------------------------------------
Esrutura da View
------------------------------------------------------------------------------------*/
oView:AddField("VIEW_CM6a",oStruCM6a,"MODEL_CM6")
oView:EnableTitleView("VIEW_CM6a",STR0005) //Afastamento Temporario

oView:AddField("VIEW_CM6b",oStruCM6b,"MODEL_CM6")
If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_CM6b', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
Else
	oView:EnableTitleView("VIEW_CM6b",STR0008) //Protocolo de Transmissão
EndIf 

oView:AddGrid( 'VIEW_T6M', oStruT6M, 'MODEL_T6M' )
oView:EnableTitleView( 'VIEW_T6M',STR0015) //"Informações do Atestado"
oView:AddIncrementField( 'VIEW_T6M', 'T6M_SEQUEN' ) 

/*----------------------------------------------------------------------------------
Estrutura do Folder
------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox("PAINEL_CM6",100)

oView:CreateFolder("FOLDER_CM6","PAINEL_CM6")

oView:AddSheet( 'FOLDER_CM6', "ABA01", STR0005 ) //"Informações do Afastamento"
oView:CreateHorizontalBox("PAINEL_CM6a",75,,,"FOLDER_CM6","ABA01")
oView:CreateHorizontalBox("PAINEL_T6M" ,25,,,"FOLDER_CM6","ABA01")

If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_CM6', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_CM6', "ABA02", STR0008 ) //"Protocolo de Transmissão"
EndIf 

oView:CreateHorizontalBox("PAINEL_CM6b",100,,,"FOLDER_CM6","ABA02")

/*----------------------------------------------------------------------------------
Estrutura de Amarração
------------------------------------------------------------------------------------*/
oView:SetOwnerView("VIEW_CM6a","PAINEL_CM6a")
oView:SetOwnerView("VIEW_T6M" ,"PAINEL_T6M" )
oView:SetOwnerView("VIEW_CM6b","PAINEL_CM6b")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCM6a, 'CM6')
EndIf

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Rodrigo Aguilar
@Since 27/10/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento	 	as char
Local cXmlRecib	as char

Local nOperation 	as numeric
Local nlI			as numeric
Local nlY   		as numeric
Local nT6M			as numeric

Local aGrava     	as array
Local aGravaT6M  	as array

Local oModelCM6  	as object
Local oModelT6M  	as object

Local lReturn    	as logical

Default oModel	:= Nil

//--------------------------------------------------------
//Atribuindo os valores iniciais para as variáveis criadas
//--------------------------------------------------------
cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""
cXmlRecib	:= ""

nOperation	:= oModel:GetOperation()
nlI   	   	:= 0
nlY   	   	:= 0
nT6M		:= 0

aGrava    	:= {}
aGravaT6M	:= {}

oModelCM6 	:= Nil
oModelT6M 	:= Nil

lReturn   	:= .T.

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

If Type("cOperEvnt") <> "U"
	If cOperEvnt == '1'
		cEvento := "R"
	Else
		cEvento := "F"
	EndIf
EndIf

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifico se é um evento de Término³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oModelCM6	:=	oModel:GetModel( "MODEL_CM6" )
		
		If !Empty(oModelCM6:GetValue( "CM6_DTAFAS" )) .And. !Empty(oModelCM6:GetValue( "CM6_DTFAFA" ))	
			cXmlRecib 	:= "COMP"
			cEvento 	:= "C"
		ElseIf !Empty(oModelCM6:GetValue( "CM6_DTAFAS" )) 
			cXmlRecib 	:= "INIC"
			cEvento 	:= "I"
		ElseIf !Empty(oModelCM6:GetValue( "CM6_DTFAFA" ))	
			cXmlRecib 	:= "TERM"
			cEvento	:= "F"
		EndIf
		
		oModel:LoadValue( 'MODEL_CM6', 'CM6_VERSAO', xFunGetVer() )
		
		If !Empty(cEvento)
			oModel:LoadValue( 'MODEL_CM6', 'CM6_EVENTO', cEvento )
		EndIf
		
		If TafColumnPos( "CM6_XMLREC" )
			oModel:LoadValue( 'MODEL_CM6', 'CM6_XMLREC', cXmlRecib )
		EndIf
		
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CM6->( DbSetOrder( 3 ) )
		If lGoExtemp .OR. CM6->( MsSeek( xFilial( 'CM6' ) + M->CM6_ID + '1' ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CM6->CM6_STATUS $ ( "4" )

				oModelCM6 := oModel:GetModel( 'MODEL_CM6' )
				oModelT6M := oModel:GetModel( 'MODEL_T6M' )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt   := oModelCM6:GetValue( "CM6_VERSAO" )
				cProtocolo:= oModelCM6:GetValue( "CM6_PROTUL" )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCM6:aDataModel[ nlI ] )
						Aadd( aGrava, { oModelCM6:aDataModel[ nlI, nlY, 1 ], oModelCM6:aDataModel[ nlI, nlY, 2 ] } )
					Next
				Next

				/*------------------------------------------
				T6M - Informações do Atestado
				--------------------------------------------*/
				For nT6M := 1 To oModel:GetModel( 'MODEL_T6M' ):Length()
					oModel:GetModel( 'MODEL_T6M' ):GoLine(nT6M)

					If !oModel:GetModel( 'MODEL_T6M' ):IsDeleted()
						aAdd (aGravaT6M ,{oModelT6M:GetValue('T6M_SEQUEN'),;
							oModelT6M:GetValue('T6M_CODCID'),;
							oModelT6M:GetValue('T6M_DIASAF'),;
							oModelT6M:GetValue('T6M_IDPROF') })
					EndIf
				Next

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CM6', '2' )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu preciso setar a operacao do model³
				//³como Inclusao                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:DeActivate()
				oModel:SetOperation( 3 )
				oModel:Activate()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu realizo a inclusao do novo registro ja³
				//³contemplando as informacoes alteradas pelo usuario     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aGrava )
					oModel:LoadValue( 'MODEL_CM6', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
				Next

				/*------------------------------------------
				T6M - Informações do Atestado
				--------------------------------------------*/
				For nT6M := 1 To Len( aGravaT6M )
					If nT6M > 1
						oModel:GetModel( 'MODEL_T6M' ):AddLine()
					EndIf
					oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN" ,	aGravaT6M[nT6M][1] )
					oModel:LoadValue( "MODEL_T6M", "T6M_CODCID" ,	aGravaT6M[nT6M][2] )
					oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF" ,	aGravaT6M[nT6M][3] )
					oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF" ,	aGravaT6M[nT6M][4] )
				Next

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao que sera gravada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVersao := xFunGetVer()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oModel:LoadValue( 'MODEL_CM6', 'CM6_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_PROTUL', "" )
				oModel:LoadValue( 'MODEL_CM6', 'CM6_EVENTO', cEvento )
				
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "CM6"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

			ElseIf	CM6->CM6_STATUS == ( "2" )
				TAFMsgVldOp( oModel, "2" )
				lReturn := .F.

			ElseIf CM6->CM6_STATUS == ( "6" )
				TAFMsgVldOp( oModel, "6" )
				lReturn := .F.

			ElseIf CM6->CM6_STATUS == ( "7" )
				TAFMsgVldOp( oModel, "7" )
				lReturn := .F.

			EndIf

			If lReturn
			
				oModelCM6	:=	oModel:GetModel( "MODEL_CM6" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravo o XML Recebido³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If !Empty(oModelCM6:GetValue( "CM6_DTAFAS" )) .And. !Empty(oModelCM6:GetValue( "CM6_DTFAFA" ))	
					If CM6->CM6_STATUS == "4" 
						cXmlRecib 	:= Iif(!cEvento == "F", "COMP", "TERM")
						cEvento 	:= Iif(!cEvento == "R", "C", cEvento)
					Else
						cXmlRecib 	:= "COMP"
						cEvento 	:= "C"
					EndIf
				ElseIf !Empty(oModelCM6:GetValue( "CM6_DTAFAS" )) 
					cXmlRecib 	:= "INIC"
					cEvento 	:= Iif(!cEvento == "R", "I", cEvento)
				ElseIf !Empty(oModelCM6:GetValue( "CM6_DTFAFA" ))	
					cXmlRecib 	:= "TERM"
					cEvento 	:= Iif(!cEvento == "R", "F", cEvento)
				EndIf
					
				If TafColumnPos( "CM6_XMLREC" )	
					oModel:LoadValue( 'MODEL_CM6', 'CM6_XMLREC', cXmlRecib )
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravo o tipo do evento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If cEvento <> "R"
					oModel:LoadValue( 'MODEL_CM6', 'CM6_EVENTO', cEvento )
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//Gravo alteração para o Extemporâneo
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CM6', 'CM6' )			
				EndIf
				
				FwFormCommit( oModel ) 
				TAFAltStat( 'CM6', " " )   
			
			EndIf

		EndIf
		
	ElseIf nOperation == MODEL_OPERATION_DELETE

		cChvRegAnt := CM6->(CM6_ID + CM6_VERANT)

		If !Empty( cChvRegAnt )
			TAFAltStat( 'CM6', " " )
		
			FwFormCommit( oModel )
			If nOperation == MODEL_OPERATION_DELETE
				If CM6->CM6_EVENTO == "A" .Or. CM6->CM6_EVENTO == "E"
					TAFRastro( 'CM6', 1, cChvRegAnt, .T. )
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

Return ( lReturn )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Xml
Funcao de geracao do XML para atender o registro S-2230
Quando a rotina for chamada o registro deve estar posicionado

@Return:
cXml - Estrutura do Xml do Layout S-2230

@author Rodrigo Aguilar
@since 29/10/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF261Xml( cAlias, nRecno, nOpc, lJob )

Local cLayout			as char
Local cReg				as char
Local cCodMotAfast	as char
Local cInfEvt 		as char
Local cXml				as char
Local cXmlEmi			as char
Local cXmlAtes		as char
Local cXmlCes			as char
Local cXmlMan			as char
Local cTpProc			as char
Local cCodCateg		as char

Local aAreaCM6		as array
Local lTermAnt 		as logical
Local lFimAfast		as logical
Local lRegNovo 		as logical

Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

cLayout		:= "2230"
cReg			:= "AfastTemp"
cCodMotAfast	:= ""
cInfEvt 		:= CM6->CM6_VERSAO
cXml			:= ""
cXmlEmi		:= ""
cXmlAtes		:= ""
cXmlCes		:= ""
cXmlMan		:= ""
cTpProc		:= ""
cCodCateg		:= ""

aAreaCM6		:= {}
lTermAnt 		:= .F.
lFimAfast		:= .F.
lRegNovo 		:= .F. 

//---------------------------------------
//Posiciona no trabalhador do afastamento
//---------------------------------------
DbSelectArea("C9V")
C9V->( DbSetOrder( 2 ) )
C9V->( MsSeek ( xFilial("C9V") + CM6->CM6_FUNC + "1" ) )

//----------------------------------
//Somente gera a categoria para TSV
//----------------------------------
If C9V->C9V_NOMEVE == "S2300"
	cCodCateg	:= Posicione( "C87", 1, xFilial("C87") + C9V->C9V_CATCI, "C87_CODIGO" )
EndIf
	 
cCodMotAfast := Posicione( "C8N", 1, xFilial( "C8N" ) + CM6->CM6_MOTVAF, "C8N_CODIGO" )

cXml +=		"<ideVinculo>"
cXml += 			xTafTag("cpfTrab"  , C9V->C9V_CPF		,,.F.)
cXml +=			xTafTag("nisTrab"  , C9V->C9V_NIS		,,.T.)
cXml +=			xTafTag("matricula", C9V->C9V_MATRIC	,,.T.)
If C9V->C9V_NOMEVE == "S2300"
	cXml +=		xTafTag("codCateg" , cCodCateg			,,.T.)
EndIf
cXml +=		"</ideVinculo>"

cXml +=		"<infoAfastamento>"

//-- Verifico se existe término para esse afastamento
cId 		:= CM6->CM6_ID
cVerant 	:= CM6->CM6_VERANT

aAreaCM6	:= CM6->(GetArea())
CM6->( DbSetOrder( 1 ) )
If CM6->( MsSeek( xFilial( 'CM6' ) + cId + cVerant ) )
	lTermAnt := !Empty(CM6->CM6_DTFAFA)	
Else
	lRegNovo := .T.
EndIf
RestArea(aAreaCM6)	

lFimAfast := !lTermAnt .AND. !lRegNovo .AND. !Empty( CM6->CM6_DTFAFA )

If !Empty( CM6->CM6_DTAFAS ) .AND. !lFimAfast

	If T6M->(MsSeek(xFilial("T6M") + CM6->(CM6_ID+CM6_VERSAO)))

		While T6M->( !Eof()) .And. T6M->(T6M_FILIAL+T6M_ID+T6M_VERSAO) == xFilial("CM6")+CM6->(CM6_ID+CM6_VERSAO)
				
			CM7->( DbSetOrder( 1 ) )
			CM7->( MsSeek ( xFilial("CM7")+T6M->T6M_IDPROF) )
			
			xTafTagGroup("emitente", {{ "nmEmit",CM7->CM7_NOME														,,.F. };
									  ,  { "ideOC" ,CM7->CM7_IDEOC			                                   	,,.F. };
									  ,  {	"nrOc"  ,CM7->CM7_NRIOC                                  			 	,,.F. };
									  ,  {	"ufOC"  ,POSICIONE("C09",3, xFilial("C09")+CM7->CM7_NRIUF,"C09_UF")	,,.T. }};
									  ,  @cXmlEmi)


			xTafTagGroup("infoAtestado", {{ "codCID",StrTran(POSICIONE("CMM",1, xFilial("CMM")+T6M->T6M_CODCID,"CMM_CODIGO"),".","")		,,.T. };
									      ,  { "qtdDiasAfast",T6M->T6M_DIASAF			                                  							,,.F. }};
									      ,  @cXmlAtes, { {"emitente", cXmlEmi, 0 } })

			T6M->(DbSkip())
			
			//Zero as variaveis
			cXmlEmi 	:= ""

		EndDo

	EndIf

	xTafTagGroup("infoCessao"		, {{ "cnpjCess"		,CM6->CM6_CNPJCE									    ,,.F. };
										,  { "infOnus"		,CM6->CM6_INFOCE			                         ,,.F. }};
										,  @cXmlCes )

	xTafTagGroup("infoMandSind"		, {{ "cnpjSind"		,CM6->CM6_CNPJSD										,,.F. };
										,  { "infOnusRemun"	,CM6->CM6_INFOSD			                     	,,.F. }};
										,  @cXmlMan )
										
	//Posiciono no processo judicial
	C1G->( DbSetOrder( 8 ) )
	C1G->(MsSeek(xFilial("C1G") + CM6->CM6_IDPROC + "1"))

	//Inverto os códigos para atender o layout do eSocial
	If !Empty( C1G->C1G_TPPROC )
		If Alltrim(C1G->C1G_TPPROC) == "1"
			cTpProc := "2"
		ElseIf Alltrim(C1G->C1G_TPPROC) == "2"
			cTpProc := "1"
		Else
			cTpProc := C1G->C1G_TPPROC
		EndIf	
	EndIf							

	xTafTagGroup("iniAfastamento"	, {{ "dtIniAfast"		,CM6->CM6_DTAFAS	 								,,.F. };
									 	,  { "codMotAfast"	,cCodMotAfast			                        	,,.F. };
									 	,  { "infoMesmoMtv"	,xFunTrcSN(CM6->CM6_INFMTV,1)			          	,,.T. };
										,  { "tpAcidTransito",CM6->CM6_TPACID		                            ,,.T. };
										,  { "observacao"		,xTafMemo(CM6->CM6_OBSERV)                      ,,.T. }};
										,  @cXml, { {"infoAtestado", cXmlAtes, 0 }, {"infoCessao", cXmlCes, 0 }, {"infoMandSind", cXmlMan, 0 }} )
	
	//Gero o grupo de TAG <infoRetif> somente para retificação
	If lTermAnt .OR. Empty(CM6->CM6_DTFAFA)
    									
		xTafTagGroup("infoRetif"			, {{ "origRetif"		,CM6->CM6_ORIRET	,,.F. };
											,  { "tpProc"			,cTpProc			,,.T. };
											,  { "nrProc"			,C1G->C1G_NUMPRO	,,.T. }};
											,  @cXml)											
	EndIf
									
EndIf

If !Empty( CM6->CM6_DTFAFA )  
	cXml +=			"<fimAfastamento>"
	cXml +=				xTafTag("dtTermAfast"	,CM6->CM6_DTFAFA)
	cXml +=			"</fimAfastamento>"
EndIf

cXml +=		"</infoAfastamento>"

//------------------------
//³Estrutura do cabecalho
//------------------------
cXml := xTafCabXml(cXml,"CM6", cLayout,cReg, cInfEvt)

//------------------------------
//³Executa gravacao do registro
//------------------------------
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Grv
Funcao de gravacao para atender o registro S-2230

@parametros
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Rodrigo Aguilar
@since 27/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF261Grv( cLayout, nOpc, cFilEv, oXML, cOwner, cFilTran, cPredeces, nTafRecno )

Local nlI				as numeric
Local nJ				as numeric
Local nT6M				as numeric
Local nIndIDVer		as numeric
Local nIndChv			as numeric
Local nSeqErrGrv 		as numeric
Local nCM6Recno		as numeric

Local cCabecInfoAf 	as char
Local cCabecIdeVinc	as char
Local cCmpsNoUpd		as char
Local cChave			as char
Local cIdFunc 		as char
Local cEvento			as char
Local cInconMsg  		as char
Local cT6MPath		as char
Local cXmlMotAfast	as char
Local cCm6MotAfast  	as char
Local cCodEvent  		as char
Local cXmlRecib		as char
Local cChvSeek		as char
lOCAL cChvAtual		as char

Local aIncons			as array
Local aRules			as array
Local aChave			as array
Local aAreaCM6 		as array

Local lRet				as logical
Local lFindReg		as logical
Local lTrasmit  		as logical
Local lRetif   		as logical
Local lTermAfas		as logical

Local dDtIniAfs		as date
Local oModel			as object

Private lVldModel		as logical
Private oDados		as object

Default cLayout		:= ""
Default nOpc			:= 1
Default cFilEv		:= ""
Default oXML			:= Nil
Default cOwner		:= ""
Default cFilTran		:= ""
Default cPredeces		:= ""
Default nTafRecno		:= 0

//--------------------------------------------------------
//Atribuindo os valores iniciais para as variáveis criadas
//--------------------------------------------------------
nlI				:= 0
nJ  			:= 0
nT6M			:= 0
nIndIDVer		:= 2
nIndChv		:= 10
nSeqErrGrv 	:= 0
nCM6Recno		:= 0

cCabecInfoAf 	:= ""
cCabecIdeVinc	:= ""
cCmpsNoUpd		:= "|CM6_FILIAL|CM6_ID|CM6_VERSAO|CM6_VERANT|CM6_PROTPN|CM6_EVENTO|CM6_STATUS|CM6_ATIVO|"
cChave			:= ""
cIdFunc 		:= ""
cEvento		:= "" 
cInconMsg  	:= ""
cT6MPath		:= ""
cXmlMotAfast	:= ""
cCm6MotAfast  := ""
cCodEvent  	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
cXmlRecib		:= ""
cChvSeek		:= ""
cChvAtual		:= ""

aIncons		:= {}
aRules			:= {}
aChave			:= {}
aAreaCM6		:= {}

lRet			:= .F.
lFindReg		:= .F.
lTrasmit  		:= .F.
lRetif   		:= .F.
lTermAfas		:= .F.

dDtIniAfs		:= CTOD(" / / ")
oModel			:= Nil

lVldModel		:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados   		:= oXML

//-------------------------------------------------------------
//Monto o cabeçalho do evento para tratar os campos posteriores
//-------------------------------------------------------------
cCabecIdeVinc	:= "/eSocial/evtAfastTemp/ideVinculo"
cCabecInfoAf	:= "/eSocial/evtAfastTemp/infoAfastamento"
cCabecIdeEve	:= "/eSocial/evtAfastTemp/ideEvento"

//--------------------------------------------------------------------------------------------------------------
//Verifico quais são as informações recebidas no XML de Afastamento ( COMP=Completo, INIC=Início, TERM=Término )
//--------------------------------------------------------------------------------------------------------------
If oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ) .And. oDados:XPathHasNode( cCabecInfoAf + "/fimAfastamento/dtTermAfast" ) //Se for recebido o início e término no mesmo XML	
	cXmlRecib := "COMP"
ElseIf oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ) //Se for recebido início no XML 
	cXmlRecib := "INIC"
ElseIf oDados:XPathHasNode( cCabecInfoAf + "/fimAfastamento/dtTermAfast" ) //Se for recebido término no XML 
	cXmlRecib := "TERM"
EndIf

//---------------------------------------------------------------------------------------------------------------------------
//Chave do registro - De acordo com o layout é somente o campo de CPF, sendo assim considero somente esse campo na integração
//---------------------------------------------------------------------------------------------------------------------------
If !Empty( FTafGetVal( cCabecIdeVinc +"/cpfTrab", "C", .F., @aIncons, .F. ) ) 
	
	If Vld261CvSv(cCabecIdeVinc) == "2200"// Processo como 2200
		cIdFunc	:= FGetIdInt( "cpfTrab" ,"matricula", cCabecIdeVinc +"/cpfTrab",cCabecIdeVinc +"/matricula",,, @cInconMsg, @nSeqErrGrv)
	ElseIf Vld261CvSv(cCabecIdeVinc) == "2300" //Processo como 2300
		cIdFunc	:= FGetIdInt( "cpfTrab" ,"matricula", cCabecIdeVinc +"/cpfTrab",cCabecIdeVinc +"/matricula",,, @cInconMsg, @nSeqErrGrv,"codCateg",cCabecIdeVinc +"/codCateg" )
	EndIf
	
	//--------------------------------------------
	//Caso o trabalhador não exista na base do TAF
	//--------------------------------------------
	If Empty( cIdFunc )
	    Aadd( aIncons, STR0023 ) // "O trabalhador enviado nesse afastamento não existe na base de dados do TAF."
	    Return { .F., aIncons }
	Endif
	
	//Recebo a data de início do afastamento
	If cXmlRecib == "TERM"
		
		DbSelectArea("CM6")
	
		//Posiciono o registro para pegar a área 
		aAreaCM6 := CM6->( GetArea() )
		
		//Posiciono na CM6 e pego a data de início
		CM6->( DBGoTo( nTafRecno ) )
		dDtIniAfs := CM6->CM6_DTAFAS
		
		RestArea( aAreaCM6 )
	Else
		dDtIniAfs := FTafGetVal( cCabecInfoAf + "/iniAfastamento/dtIniAfast", 'D', .F., @aIncons, .F. )
	EndIf

	//Monto a chave do afastamento
	Aadd( aChave, { "C", "CM6_FUNC", cIdFunc, .T. } )
	Aadd( aChave, { "D", "CM6_DTAFAS", dDtIniAfs, .T. } )
	
	cChave	:= Padr( cIdFunc,	 TamSX3( aChave[ 1, 2 ] )[1] )
	cChave	+= DTOS( dDtIniAfs )

//------------------------------------------------------------------------------------------------------------------
//Caso esteja vazia não foi enviada a TAG refente a chave única do evento ( CPF ), sendo assim rejeito a integração
//------------------------------------------------------------------------------------------------------------------
Else
	Aadd( aIncons, STR0024 ) // "Não é possível realizar a integração pois não foi enviado o CPF do trabalhador ao qual se refere o afastamento na TAG <cpfTrab >."
	Return { .F., aIncons }

EndIf

//------------------------------------------------------------------
// Verifico se a operação que o usuário enviou no XML é retificação
//------------------------------------------------------------------
If oDados:XPathHasNode( cCabecIdeEve + "/indRetif" )
	If FTafGetVal( cCabecIdeEve + "/indRetif", "C", .F., @aIncons, .F. ) == '2' 
		lRetif := .T.
	EndIf
EndIf

lFindReg   := .F. //Indica que já existe um afastamento prévio na base de dados do TAF
lTrasmit   := .F. //Indica que o afastamento encontrado já foi transmitido para o Governo

//----------------------------------------------------------------
//Se for retificação, acrescento o campo XML recebido na chave
//----------------------------------------------------------------
If lRetif
	cChave	:= cChave + cXmlRecib
EndIf	

//----------------------------------------------------------------
//Verifico se já existe um evento para o trabalhador no TAF
//----------------------------------------------------------------
If cXmlRecib == "COMP"

	CM6->( DbSetOrder( nIndChv ) )
	If CM6->( MsSeek( FTafGetFil( cFilEv , @aIncons , "CM6" ) + cChave + '1'  ) )
	
		lFindReg  	:= .T.	
		lTrasmit	:= Iif( CM6->CM6_STATUS == '4', .T., .F. )	
	
	EndIf

Else
	CM6->( DBSetOrder( nIndChv ) )
	If CM6->( MsSeek( FTafGetFil( cFilEv , @aIncons , "CM6" ) + cChave ) ) .AND. CM6->CM6_EVENTO <> "E"
	
		//-----------------------------------------------------
		//Monto a chave de pesquisa
		//-----------------------------------------------------
		cChvSeek	:= CM6->(CM6_FILIAL+CM6_ID)
		cChvAtual	:= "xFilial( 'CM6' ) + CM6->CM6_ID" 
		
		If lRetif
			If TafColumnPos( "CM6_XMLREC" )
				cChvSeek	+= CM6->CM6_XMLREC
				cChvAtual	:= "xFilial( 'CM6' ) + CM6->CM6_ID + CM6->CM6_XMLREC" 
			EndIf
		EndIf	
		
		While CM6->(!Eof()) .And. &cChvAtual == cChvSeek
					
			lFindReg  	:= .T.	
			lTrasmit	:= Iif( CM6->CM6_STATUS == '4', .T., .F. )	
			
			nCM6Recno	:= CM6->( Recno() )
	
			CM6->(DbSkip())
	
		EndDo
	
		If nCM6Recno > 0
			CM6->( DBGoTo( nCM6Recno ) )
		EndIf
		
		If TafColumnPos( "CM6_XMLREC" )	
			If !lTrasmit .AND. cXmlRecib == "TERM" .AND. CM6->CM6_XMLREC == "INIC"
				lTermAfas := .T.
			EndIf
		EndIf
					
	EndIf
EndIf

//------------------------------------------------------------
//Cenário onde não existe um afastamento prévio na base do TAF
//------------------------------------------------------------
If !lFindReg

	Do Case

		Case lRetif //Se foi enviada uma retificação no XML
			Aadd( aIncons, STR0025) // "Não é possível realizar a integração desse afastamento pois o mesmo foi enviado como sendo uma retificação 
									   //( TAG <indRetif> igual a '2'  ) e não existe nenhum afastamento prévio desse trabalhador no TAF para ser retificado."

		Case oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ) .And. oDados:XPathHasNode( cCabecInfoAf + "/fimAfastamento/dtTermAfast" ) //Se for enviado início e término no mesmo XML
            cEvento := 'F'

			If oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se for enviada a TAG de retificação junto com o início sem ser uma retificação
				Aadd( aIncons, STR0026) //"Foi enviado o grupo de TAG <infoRetif> (Informações de retificação do Afastamento Temporário), só é possível a integração dessa 
							  	          //informação quando estiver sendo retificado um afastamento já existente no TAF." 

			EndIf			
				
		Case oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ) //Se foram enviadas informações de início de um novo afastamento
            cEvento := 'I'

			If oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se for enviada a TAG de retificação junto com o início sem ser uma retificação
				Aadd( aIncons, STR0026) //"Foi enviado o grupo de TAG <infoRetif> (Informações de retificação do Afastamento Temporário), só é possível a integração dessa
								          //informação quando estiver sendo retificado um afastamento já existente no TAF." 

			Else

				/*-----------------------------------------------------------------------------------------
				//Verifico se existe um trabalhador cadastrado no S-2200 com data de afastamento
				//preenchido, esse cenário se aplica para trabalhadores que já entraram no e-Social afastados 			
				/-------------------------------------------------------------------------------------------*/
				C9V->( dbSetOrder( 3 ) )
				If !C9V->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + Alltrim( FTafGetVal( cCabecIdeVinc + "/cpfTrab", "C", .F., @aIncons, .F. ) ) + '1' ) )		
					Aadd( aIncons, STR0028) //"Trabalhador não encontrado na base do TAF com o CPF informado."	
				EndIf			
				C9V->( dbSetOrder( 16 ) )
			
			EndIf

		Case oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se foi enviada apenas a TAG referente a retificação do motivo de afastamento
			
			/*---------------------------------------------------------------------------------------------------------------------------
			//Esse grupo de informações <infoRetif > somente pode ser enviado junto com o grupo <iniAfastamento>, sendo assim, caso entre
			//nesse CASE significa que a TAG <iniAfastamento> não foi enviada e assim a integração não poderá ser realizada
			/-----------------------------------------------------------------------------------------------------------------------------*/
			Aadd( aIncons, STR0029) //"Foi enviada somente a TAG <infoRetif>, para que uma retificação dessa natureza seja aceita
										//é necessário que o grupo de <iniAfastamento> também seja enviado na mensagem." 

		Case oDados:XPathHasNode( cCabecInfoAf + "/fimAfastamento/dtTermAfast" ) //Se foi enviada apenas a TAG referente ao término do afastamento

         	cEvento := 'F'

			C9V->( dbSetOrder( 3 ) )
			If C9V->( MsSeek( FTafGetFil( cFilEv , @aIncons , "C9V" ) + Alltrim( FTafGetVal( cCabecIdeVinc + "/cpfTrab", "C", .F., @aIncons, .F. ) ) + '1' ) )
				
				If Empty(cPredeces)
					Aadd( aIncons, STR0054) //"O término de afastamento informado não possui o registro predecessor, essa informação é obrigatória para relacionar ao seu respectivo início de afastamento." 
				EndIf     		     	
			
			Else			
			
				Aadd( aIncons, STR0028) //"Trabalhador não encontrado na base do TAF com o CPF informado." 	
			
			EndIf        		
			C9V->( dbSetOrder( 16 ) )
		
	EndCase

	//-----------------------------------------------------------------------------------------------------------------------------
	//Se não encontrou nenhum problema nas validações acima eu realizo a operação de incluir um novo registro na base, independente
	//do cenário que entrou nas regras acima , como não existe registro prévio de afastamento no TAF a operação a ser realizada 
	//deve ser uma inclusão
	//-----------------------------------------------------------------------------------------------------------------------------
	If Empty( aIncons )
		nOpc := 3
	EndIf

//--------------------------------------------------------
//Cenário onde existe um afastamento prévio na base do TAF
//--------------------------------------------------------
Else 

	Do Case

		Case lRetif //Se foi enviada uma retificação no XML
            			
			If oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se for enviada a TAG de retificação do motivo

				//------------------------------------------------------------------------------------------------------------
				//De acordo com o MOS do e-Social essa TAG só pode ser enviada quando for alterado o motivo de afastamento do
				//código 01 para 03 e vice-versa
				//------------------------------------------------------------------------------------------------------------
				If oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/codMotAfast" ) 
					
					cXmlMotAfast := Alltrim( FTafGetVal( cCabecInfoAf + "/iniAfastamento/codMotAfast", "C", .F., @aIncons, .F. ) )  //Motivo enviado no XML
					cCm6MotAfast := Alltrim( Posicione( "C8N", 1, xFilial("C8N") + CM6->CM6_MOTVAF, "C8N_CODIGO" ) ) 				//Motivo atual do afastamento

					If !( ( cXmlMotAfast == '01' .And. cCm6MotAfast == '03' ) .Or. ( cXmlMotAfast == '03' .And. cCm6MotAfast == '01' ) )
						Aadd( aIncons, STR0032) //"Somente deve ser enviada a TAG <infoRetif> quando o motivo de afastamento for alterado de 01 para 
												//03 ou vice-versa, por não ser o caso desse afastamento o mesmo não pode ser integrado com o TAF." 

					EndIf
				
				Else
					Aadd( aIncons, STR0033) //"A TAG <infoRetif> somente deve ser enviada quando também existir a TAG <codMotAfast> no mesmo XML
											   //identificando o novo código de motivo de afastamento." 

				EndIf

			EndIf

			//---------------------------------------------------------------------------------------
			//Se o evento vigente no TAF já estiver sido transmitido ao Governo eu faço a retificação, 
			//caso contrário eu apenas faço a alteração no TAF mantendo o status atual
			//---------------------------------------------------------------------------------------
          	If lTrasmit
				cEvento := 'R'
										
			Else
				cEvento := CM6->CM6_EVENTO //Mantenho o evento corrente na base do TAF apenas alterando as informações de acordo com o XML enviado
				
			EndIf

		Case oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ) .And. oDados:XPathHasNode( cCabecInfoAf + "/fimAfastamento/dtTermAfast" ) //Se for enviado início e término no mesmo XML			
        	cEvento := 'F'

			//-----------------------------------------------------------------
			//Se o evento vigente no TAF já estiver sido transmitido ao Governo
			//-----------------------------------------------------------------
         	If lTrasmit .AND. oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se for enviada a TAG de retificação junto com o início sem ser uma retificação
					Aadd( aIncons, STR0034) //"Foi enviada a TAG de retificação do motivo de afastamento <infoRetif>, só é possível a integração dessa 
												//informação quando estiver sendo retificado um afastamento já existente no TAF." 	
			Endif

		Case oDados:XPathHasNode( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ) //Se foram enviadas informações de início de um novo afastamento
           cEvento := 'I'

			//-----------------------------------------------------------------
			//Se o evento vigente no TAF já estiver sido transmitido ao Governo
			//-----------------------------------------------------------------
          	If lTrasmit .AND. oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se for enviada a TAG de retificação junto com o início sem ser uma retificação
					Aadd( aIncons, STR0037) //"Foi enviada a TAG de retificação do motivo de afastamento <infoRetif>, só é possível a integração dessa 
											   //informação quando estiver sendo retificado um afastamento já existente no TAF." 	
			Endif

		Case oDados:XPathHasNode( cCabecInfoAf + "/infoRetif/origRetif" ) //Se foi enviada apenas a TAG referente a retificação do motivo de afastamento
			
			/*---------------------------------------------------------------------------------------------------------------------------
			//Esse grupo de informações <infoRetif > somente pode ser enviado junto com o grupo <iniAfastamento>, sendo assim, caso entre
			//nesse CASE significa que a TAG <iniAfastamento> não foi enviada e assim a integração não poderá ser realizada
			/-----------------------------------------------------------------------------------------------------------------------------*/
			Aadd( aIncons, STR0040) //"Foi enviada somente a TAG <infoRetif>, para que uma retificação dessa natureza seja aceita 
									   //é necessário que o grupo de <iniAfastamento> também seja enviado na mensagem." 
							
		Case oDados:XPathHasNode( cCabecInfoAf + "/fimAfastamento/dtTermAfast" ) //Se foi enviada apenas a TAG referente ao término do afastamento
        	cEvento := 'F'
        	
			If Empty(cPredeces)
				Aadd( aIncons, STR0054) //"O término de afastamento informado não possui o registro predecessor, essa informação é obrigatória para relacionar ao seu respectivo início de afastamento." 
			EndIf     		     	
			
	EndCase

	//-----------------------------------------------------------------------------------------------------------------------------
	//Se não encontrou nenhum problema nas validações acima eu realizo a operação de alterar o registro na base, independente
	//do cenário que entrou nas regras acima , eu sempre vou realizar a alteração de algum dado corrente
	//-----------------------------------------------------------------------------------------------------------------------------
	If Empty( aIncons )
		nOpc := 4
	EndIf

EndIf
		
Begin Transaction

	//---------------------------------------------------------------
	//Funcao para validar se a operacao desejada pode ser realizada
	//---------------------------------------------------------------
	If Empty( aIncons ) .And. FTafVldOpe( 'CM6', nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA261', cCmpsNoUpd, nIndIDVer, .F.,,, nCM6Recno, lTermAfas )

		//-----------------------------------------------------------------
		//Carrego array com os campos De/Para de gravacao das informacoes
		//-----------------------------------------------------------------
		aRules := TAF261Rul( @cInconMsg, @nSeqErrGrv, @oModel, cCodEvent, cOwner )

		//-------------------------------------------------------------------
		//Quando se tratar de uma Exclusao direta apenas preciso realizar
		//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
		//-------------------------------------------------------------------
		If nOpc <> 5

			CM7->( dbSetOrder ( 4 ) )

			oModel:LoadValue( "MODEL_CM6", "CM6_EVENTO", cEvento )
			If TafColumnPos( "CM6_XMLREC" )
				oModel:LoadValue( "MODEL_CM6", "CM6_XMLREC", cXmlRecib )
			EndIf

			//-------------------------------------------
			//Rodo o aRules para gravar as informacoes
			//-------------------------------------------
			For nlI := 1 To Len( aRules )
				oModel:LoadValue( "MODEL_CM6", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			Next

			//------------------------------
			//T6M - Informações do Atestado
			//------------------------------
			nT6M := 1
			cT6MPath := "/eSocial/evtAfastTemp/infoAfastamento/iniAfastamento/infoAtestado[" + CVALTOCHAR(nT6M) + "]"

			If nOpc == 4
				For nJ := 1 to oModel:GetModel( 'MODEL_T6M' ):Length()
					oModel:GetModel( 'MODEL_T6M' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T6M' ):DeleteLine()
				Next nJ
			EndIf

			While oDados:XPathHasNode(cT6MPath)

				oModel:GetModel( 'MODEL_T6M' ):LVALID	:= .T.

				If nOpc == 4 .Or. nT6M > 1
					oModel:GetModel( 'MODEL_T6M' ):AddLine()
				EndIf

				oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN", STRZERO(nT6M,3) )

				If oDados:XPathHasNode( cT6MPath + "/codCID" )
					oModel:LoadValue( "MODEL_T6M", "T6M_CODCID", FGetIdInt( "codCID" , "",  cT6MPath + "/codCID",,,,@cInconMsg, @nSeqErrGrv))
				EndIf

				If oDados:XPathHasNode( cT6MPath + "/qtdDiasAfast" )
					oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF", FTafGetVal( cT6MPath + "/qtdDiasAfast", "C", .F., @aIncons, .F. ) )
				EndIf

				If oDados:XPathHasNode( cT6MPath + "/emitente/nrOc" )

					aInfoComp := {}

					If oDados:XPathHasNode( cT6MPath + "/emitente/nmEmit" )
						Aadd( aInfoComp, { "CM7_NOME", FTafGetVal( cT6MPath + "/emitente/nmEmit", "C", .F., @aIncons, .F. ) } )
					EndIf

					If oDados:XPathHasNode( cT6MPath + "/emitente/ideOC" )
						Aadd( aInfoComp, { "CM7_IDEOC", FTafGetVal( cT6MPath + "/emitente/ideOC", "C", .F., @aIncons, .F. ) } )
					EndIf

					If oDados:XPathHasNode( cT6MPath + "/emitente/ufOC" )
						Aadd( aInfoComp, { "CM7_NRIUF", FGetIdInt( "uf" , "",  cT6MPath + "/emitente/ufOC",,,,@cInconMsg, @nSeqErrGrv) } )
					EndIf

					cNrIoc := oDados:XPathGetNodeValue( cT6MPath + "/emitente/nrOc" )

					//-------------------------------------------------------------------------------------------------------------------------
					//Tratamento para que quando ja exista o médico na base realize a alteração dos dados enviados e se não existir inclua como
					//um médico novo
					//-------------------------------------------------------------------------------------------------------------------------
					If !CM7->( MsSeek( xFilial( 'CM7' ) + cNrIoc ) )
						oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF", FGetIdInt( "nrOc"	, "",  cNrIoc,,.F.,aInfoComp,@cInconMsg, @nSeqErrGrv ) )

					Else
						If RecLock( 'CM7', .F. )
							For nJ := 1 to len( aInfoComp )
								&('CM7->' + aInfoComp[nJ,1] ) := aInfoComp[nJ,2]
							Next

							CM7->( MsUnlock() )
						EndIf

						oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF", CM7->CM7_ID )
					EndIf

				EndIf

				nT6M++
				cT6MPath := "/eSocial/evtAfastTemp/infoAfastamento/iniAfastamento/infoAtestado[" + CVALTOCHAR(nT6M) + "]"
		
			EndDo

		EndIf
		
		//-----------------------------
		//Efetiva a operacao desejada
		//-----------------------------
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

//-----------------------------------------------------------
//Zerando os arrays e os Objetos utilizados no processamento
//-----------------------------------------------------------
aSize( aRules, 0 )
aRules     := Nil

aSize( aChave, 0 )
aChave     := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF261Rul
Regras para gravacao das informacoes do registro S-2320 do E-Social

@author Rodrigo Aguilar
@since 29/10/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF261Rul( cInconMsg, nSeqErrGrv, oModel, cCodEvent, cOwner )

Local aRull			as array
Local cCabecInfoAf	as char
Local cCabecIdeVinc	as char

Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default oModel		:= Nil
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull			:= {}
cCabecInfoAf	:= "/eSocial/evtAfastTemp/infoAfastamento"
cCabecIdeVinc	:= "/eSocial/evtAfastTemp/ideVinculo"

//Dados do Trabalhador - cpfTrab / nisTrab / matricula 
If Vld261CvSv(cCabecIdeVinc) == "2200"// referente ao 2200
	Aadd( aRull, {"CM6_FUNC"  , FGetIdInt( "cpfTrab" ,"matricula", cCabecIdeVinc +"/cpfTrab",cCabecIdeVinc +"/matricula",,, @cInconMsg, @nSeqErrGrv ) , "C", .T.} )
ElseIf Vld261CvSv(cCabecIdeVinc) == "2300" // referente ao 2300
	Aadd( aRull, {"CM6_FUNC"  , FGetIdInt( "cpfTrab" ,"matricula", cCabecIdeVinc +"/cpfTrab",cCabecIdeVinc +"/matricula",,, @cInconMsg, @nSeqErrGrv, "codCateg",cCabecIdeVinc +"/codCateg" ) , "C", .T.} )
EndIf

//Dados do início do afastamento - dtIniAfast
If TafXNode( oDados , cCodEvent, cOwner, ( cCabecInfoAf + "/iniAfastamento/dtIniAfast" ))
	Aadd( aRull, { "CM6_DTAFAS", cCabecInfoAf + "/iniAfastamento/dtIniAfast"																					, "D", .F. } )
EndIf

//Dados do início do afastamento - codMotAfast
If TafXNode( oDados , cCodEvent, cOwner, (cCabecInfoAf   +"/iniAfastamento/codMotAfast"))
	Aadd( aRull, {"CM6_MOTVAF", FGetIdInt( "codMotAfastamento" , "", cCabecInfoAf   +"/iniAfastamento/codMotAfast",,,,@cInconMsg, @nSeqErrGrv ) 	,"C", .T.} )
EndIf

//Dados do início do afastamento - infoMesmoMtv
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/iniAfastamento/infoMesmoMtv"))
	cInfMtv := oDados:XPathGetNodeValue( cCabecInfoAf + "/iniAfastamento/infoMesmoMtv" )
	Aadd( aRull, {"CM6_INFMTV", Iif( cInfMtv == 'N', '2', '1' ), "C", .T. } )
EndIf

//Dados do início do afastamento - tpAcidTransito
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/iniAfastamento/tpAcidTransito"))
	Aadd( aRull, {"CM6_TPACID", cCabecInfoAf + "/iniAfastamento/tpAcidTransito"					    														, "C", .F. } )
EndIf

//Dados do início do afastamento - observacao
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/iniAfastamento/observacao"))
	Aadd( aRull, {"CM6_OBSERV", cCabecInfoAf + "/iniAfastamento/observacao"																					, "C", .F. } )
EndIf

//Dados do início do afastamento - cnpjCess
If TafXNode( oDados, cCodEvent, cOwner, ( cCabecInfoAf + "/iniAfastamento/infoCessao/cnpjCess"))
	Aadd( aRull, {"CM6_CNPJCE", cCabecInfoAf + "/iniAfastamento/infoCessao/cnpjCess"												   							, "C", .F. } )
EndIf

//Dados do início do afastamento - infOnus
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/iniAfastamento/infoCessao/infOnus"))
	Aadd( aRull, {"CM6_INFOCE", cCabecInfoAf + "/iniAfastamento/infoCessao/infOnus"				   									   						, "C", .F. } )
EndIf

//Dados do início do afastamento - cnpjSind
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/iniAfastamento/infoMandSind/cnpjSind"))
	Aadd( aRull, {"CM6_CNPJSD", cCabecInfoAf + "/iniAfastamento/infoMandSind/cnpjSind"									   		 	   						, "C", .F. } )
EndIf

//Dados do início do afastamento - infOnusRemun
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/iniAfastamento/infoMandSind/infOnusRemun"))
	Aadd( aRull, {"CM6_INFOSD", cCabecInfoAf + "/iniAfastamento/infoMandSind/infOnusRemun"										       					, "C", .F. } )
EndIf

//Dados das informações do afastamento - origRetif
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/infoRetif/origRetif"))
	Aadd( aRull, {"CM6_ORIRET", cCabecInfoAf + "/infoRetif/origRetif"									   		 	   							 				, "C", .F. } )
EndIf

//Dados das informações do afastamento - tpProc
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/infoRetif/tpProc")) .OR. TafXNode( oDados , cCodEvent, cOwner, (cCabecInfoAf + "/infoRetif/nrProc"))
	Aadd( aRull, {"CM6_IDPROC", FGetIdInt("tpProc", "nrProc", cCabecInfoAf + "/infoRetif/tpProc", cCabecInfoAf + "/infoRetif/nrProc",,,@cInconMsg, @nSeqErrGrv),	"C", .T.} )
EndIf

//Dados do término do afastamento - dtTermAfast
If TafXNode( oDados, cCodEvent, cOwner, (cCabecInfoAf + "/fimAfastamento/dtTermAfast"))
	Aadd( aRull, {"CM6_DTFAFA", cCabecInfoAf + "/fimAfastamento/dtTermAfast"																					, "D", .F. } )
EndIf

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf261Vld
Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Fabio V. Santana
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Taf261Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos  	as array
Local aLogErro 	as array
Local aArea		as array
Local aAreaMot 	as array

Local lValida  	as logical

Local dDtIniAf	as date
Local dDtVldAf	as date
Local dDtTransf	as date

Local cCodMot		as character
Local cCodMotAnt	as character
Local cCUPDtadmi	as character
Local cC8NCod   	as character
Local cChave    	as character
Local cFuncCM6 	as character
Local cIdCateg	as character
Local cCodCat		as character
Local cTpAdm		as character

Local nRecnoCM6 	as numeric
Local nQtdDias 	as numeric

Default cAlias	:= ""
Default nRecno	:= 0
Default nOpc		:= 0
Default lJob		:= .F.

aCampos  	:= {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
aLogErro 	:= {}
aArea 		:= {}
aAreaCM6 	:= {}

lValida  	:= .F.

dDtIniAf	:= Date()
dDtVldAf	:= Date()
dDtTransf	:= Date()

cCodMot	:= ""
cCodMotAnt	:= ""
cCUPDtadmi	:= ""
cC8NCod   	:= ""
cChave    	:= ""
cFuncCM6 	:= ""
cIdCateg	:= ""
cCodCat	:= ""
cTpAdm 	:= ""

nRecnoCM6 	:= 0
nQtdDias	:= 0

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CM6->( Recno() )

lValida := ( CM6->CM6_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CM6", "000305", "CM6", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	If CM6->CM6_EVENTO = "I"
		dDtVldAf := CM6->CM6_DTAFAS
	ElseIf CM6->CM6_EVENTO = "F"
		dDtVldAf := CM6->CM6_DTFAFA
	Else
		dDtVldAf := Iif(Empty(CM6->CM6_DTFAFA),CM6->CM6_DTAFAS,CM6->CM6_DTFAFA)
	EndIf

	// -- REGRAS GENÉRICAS
	aAdd(aCampos,{dDtVldAf,,CM6->CM6_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aCampos, "CM6") 
	
	aCampos := {}
	aAdd(aCampos,{CM6->CM6_FUNC,dDtVldAf})   	
	xVldRegra("CM6","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "CM6")

	aCampos := {}
	aAdd(aCampos,{CM6->CM6_EVENTO,CM6->CM6_FUNC,CM6->CM6_ID,CM6->CM6_VERANT})
	xVldRegra("CM6","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "CM6")  

	//-- Código do Motivo de Afastamento **Anterior**
	aAreaMot := CM6->(GetArea())
	CM6->( DbSetOrder( 1 ) )
	If CM6->( MsSeek( xFilial( 'CM6' )+CM6->(CM6_ID+CM6_VERANT) ) )
		cCodMotAnt := POSICIONE("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")	
	EndIf
	RestArea(aAreaMot)	
	
	//-- Código do Motivo de Afastamento **Atual**
	cCodMot := POSICIONE("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")
	
	//Proteção para layout 2.4.02
	If TafLayESoc("02_04_02")
		nQtdDias := 15
	Else
		nQtdDias := 10
	Endif
		
	/*************************
	***     ideVinculo     ***
	**************************/
	If Empty(CM6->CM6_FUNC)
		Aadd( aLogErro, { "CM6_FUNC", "000010", "T6M", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
	Else
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := CM6->CM6_FUNC
		
		If xValRegTab("C9V",cChave,1,,@aLogErro,, { "CM6", "CM6_FUNC", nRecno } )
	
			C9V->( DbSetOrder( 2 ) )
			C9V->( MsSeek ( xFilial("C9V")+CM6->CM6_FUNC + "1") )
			
			cIdCateg	:= Posicione("CUP",1,xFilial("CUP")+C9V->(C9V_ID+C9V_VERSAO),"CUP_CODCAT")
			cCodCat 	:= Posicione("C87",1,xFilial("C87")+cIdCateg,"C87_CODIGO")
			cTpAdm 	:= Posicione("CUP",1,xFilial("CUP")+C9V->(C9V_ID+C9V_VERSAO),"CUP_TPADMI")
			dDtTransf 	:= Posicione("CUP",1,xFilial("CUP")+C9V->(C9V_ID+C9V_VERSAO),"CUP_DTINVI") 
			
			//cpfTrab
			If Empty(C9V->C9V_CPF)
				aAdd( aLogErro, {"C9V_CPF","000010","CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
			Else	
				If !CGC(C9V->C9V_CPF,,.F.)
					aAdd(aLogErro, {"C9V_CPF","000646","CM6", nRecno}) //STR0646 - "O CPF é inválido."
				EndIf
			EndIf
			
			//nisTrab
			If !(cCodCat $ "901|903|904|") .AND. Empty(C9V->C9V_NIS)
				aAdd( aLogErro, {"C9V_NIS","001068","CM6", nRecno }) //STR1068 - "O preenchimento do campo 'NIS' é obrigatório, exceto se o código de categoria do trabalhador for igual a [901, 903, 904]." 
			EndIf
			
			//matricula
			If Empty(C9V->C9V_MATRIC) .AND. C9V->C9V_NOMEVE == 'S2200'
				aAdd(aLogErro, {"C9V_MATRIC","000715","CM6", nRecno }) //STR0715 - "A matrícula deve informada pelo empregador no evento S-2200 do respectivo vínculo trabalhista. Se o trabalhador não está sujeito a esse evento (S-2200), a matrícula não deve ser informada, porém, o trabalhador deve ter sido registrado como TSVE - Trabalhador Sem Vínculo de Emprego/Estatutário, através do evento S-2300."
			EndIf
			
			//codCateg
			If C9V->C9V_NOMEVE == "S2300"
				
				If Empty(C9V->C9V_CATCI)
					aAdd( aLogErro, {"C9V_CATCI","000010","CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
				Else
					xValRegTab( "C87", C9V->C9V_CATCI, 1, , @aLogErro, /*Data validacao periodo*/, { "CM6", "C9V_CATCI", nRecno })
				Endif
					
			EndIf
		
		EndIf
	EndIf
	
	//-- Retorna o codigo do motivo de afastamento
	cC8NCod := Posicione("C8N", 1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")
	
	//-- Informações do Afastamento Temporário - Início
	If !Empty(CM6->CM6_DTAFAS)
	
		/**************************
		 ***   iniAfastamento   ***
		 **************************/
		//dtIniAfast
		//a)
		cCUPDtadmi := Posicione("CUP", 1, xFilial("CUP")+C9V->C9V_ID+C9V->C9V_VERSAO,"CUP_DTADMI")
		If !Empty(cCUPDtadmi) .And. cTpAdm == "1" 
			If !(CM6->CM6_DTAFAS >= cCUPDtadmi)
				aAdd(aLogErro,{"CM6_DTAFAS","000716", "CM6", nRecno }) //STR0716 - A data deve ser igual ou posterior a data de admissão do vínculo ao qual se refere o evento.
			EndIf
		Else 
			If !(CM6->CM6_DTAFAS >= dDtTransf)
				aAdd(aLogErro,{"CM6_DTAFAS","000716", "CM6", nRecno }) //STR0716 - A data deve ser igual ou posterior a data de transferencia do vínculo ao qual se refere o evento.
			EndIf
		EndIf
	
		//b)
		If CM6->CM6_DTAFAS > DATE()
			If !(cC8NCod == "15" .And. CM6->CM6_DTAFAS <= DATE()+60)
				aAdd(aLogErro,{"CM6_DTAFAS","000932", "CM6", nRecno }) //STR0932 - Não pode ser superior à data atual exceto se {codMotAfast} = [15] (férias), situação em que pode ser até 60 dias superior à data atual.
			EndIf	
		EndIf
	
		//c)
		dDtIniAf	:= CM6->CM6_DTAFAS	//Pego a data do ínicio do afastamento
		cFuncCM6	:= CM6->CM6_FUNC		//Id do funcionário corrente
		
		aArea := CM6->(GetArea())
	
		CM6->(dbSetOrder(9))
		CM6->(dbGoTop())
			
		While CM6->(!Eof())
	
			// --> Necessário guardar o recno para posicionar abaixo, pois o seek efetuado abaixo desposiciona o ponteiro do registro.
			nRecnoCM6 := CM6->( Recno() )
	
			If CM6->(DbSeek(xFilial("CM6")+CM6->CM6_FUNC+"1"))
				If (CM6->CM6_FUNC == cFuncCM6) .AND. (CM6->CM6_DTAFAS < dDtIniAf) .AND. Empty(CM6->CM6_DTFAFA) 
					aAdd(aLogErro,{"CM6_DTAFAS","000717", "CM6", nRecno }) //STR0717 - Não pode existir evento de afastamento anterior a {dtIniAfast} sem que este tenha sido encerrado.
					Exit
				EndIf
			EndIf
	
			// --> Reposiciona o ponteiro antes de efetuar o skip
			// --> Antes de reposicionar, verifica se o ponteiro foi alterado para não onerar performance
			If CM6->( Recno() ) <> nRecnoCM6
				CM6->( DbGoTo(nRecnoCM6) )
			EndIf
	
			CM6->(DbSkip())
		EndDo
	
		RestArea(aArea)	
		
		//codMotAfast
		If Empty(CM6->CM6_MOTVAF)
			AADD(aLogErro,{"CM6_MOTVAF","000010","CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"	
		Else
			xValRegTab( "C8N", CM6->CM6_MOTVAF, 1, , @aLogErro, /*Data validacao periodo*/, { "CM6", "CM6_MOTVAF", nRecno } )
		EndIf
	
		//infoMesmoMtv
		If !Empty(CM6->CM6_INFMTV)
			If !( CM6->CM6_INFMTV $ "1|2|" )
				AADD(aLogErro,{"CM6_INFMTV","000006","CM6", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
			EndIf
		EndIf
		
		//tpAcidTransito
		If !Empty(CM6->CM6_TPACID)
			If !(cC8NCod $ '01|03|')
				AADD(aLogErro,{"CM6_TPACID","001021","CM6", nRecno }) //"Somente pode ser preenchido se {codMotAfast} = [01, 03]."
			Else
				If !( CM6->CM6_TPACID $ "1|2|3|" )
					AADD(aLogErro,{"CM6_TPACID","000006","CM6", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
				EndIf
			EndIf
		EndIf
		
		//observacao
		If cC8NCod == '21' .AND. Empty(CM6->CM6_OBSERV)
			aAdd(aLogErro,{"CM6_OBSERV","000010", "CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio."
		EndIf
	
		/***********************************
		********   infoAtestado    ********
		***********************************/
		T6M->( DbSetOrder( 1 ) )
		If T6M->( MsSeek ( xFilial("T6M")+CM6->(CM6_ID+CM6_VERSAO)))
			While !T6M->(Eof()) .And. Alltrim(CM6->(CM6_ID+CM6_VERSAO)) == Alltrim(T6M->(T6M_ID+T6M_VERSAO))
	
				//codCID
				If cC8NCod == "01" .AND. Empty(T6M->T6M_CODCID)	
					Aadd( aLogErro, { "T6M_CODCID", "000010", "T6M", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				ElseIf !Empty(T6M->T6M_CODCID)			
					//Chave de busca na tabela FILHO ou Consulta padrao
					cChave := T6M->T6M_CODCID
					xValRegTab("CMM",cChave,1,,@aLogErro,, { "T6M", "T6M_CODCID", nRecno } )
				EndIf
					
				//qtdDiasAfast
				If Empty(T6M->T6M_DIASAF)
					Aadd( aLogErro, { "T6M_DIASAF", "000010", "T6M", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
				EndIf
	
				//-- emitente
				
				If TafLayESoc("02_04_02") // proteção para layout 2.4.02
				   	If Empty(T6M->T6M_IDPROF).And. cC8NCod == "01"
					   Aadd( aLogErro, { "T6M_IDPROF", "000010", "T6M", nRecno } ) //STR0053 - "Para {codMotAfast} = [01], o preenchimento do grupo de tags {emitente}(Id. Profissi.) é obrigatório."
					EndIf
				EndIf

				If !Empty(T6M->T6M_IDPROF)
					If xValRegTab("CM7", T6M->T6M_IDPROF, 1, , @aLogErro, , { "T6M", "T6M_IDPROF", nRecno } )
					
						CM7->( DbSetOrder( 1 ) )
						CM7->( MsSeek ( xFilial("CM7")+T6M->T6M_IDPROF) )
						
						//nmEmit
						If Empty(CM7->CM7_NOME)
							Aadd( aLogErro, { "CM7_NOME", "000010", "T6M", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						Else
							if !TafLayESoc("02_04_02")
								xVldRegra( "CM6", "REGRA_GERAL_VALIDA_NOME", @aLogErro, { CM7->CM7_NOME, "CM7_NOME", "CM7" }, "CM6" )
							endif
						EndIf
						
						//ideOC
						If Empty(CM7->CM7_IDEOC)
							Aadd( aLogErro, { "CM7_IDEOC", "000010", "CM6", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						Else
							If !( CM7->CM7_IDEOC $ "1|2|3|" )
								AADD(aLogErro,{"CM7_IDEOC","000006","CM6", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
							EndIf
						EndIf
						
						//nrOc
						If Empty(CM7->CM7_NRIOC)
							Aadd( aLogErro, { "CM7_NRIOC", "000010", "CM6", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
						EndIf
						
						//ufOC -->Sem Validação
						
					EndIf	
				EndIf
				T6M->(DbSkip())
	
			EndDo
		Else
		
			If cC8NCod $ "01|03"
				Aadd( aLogErro, { "T6M_DIASAF", "001069", "CM6", nRecno } ) //STR1069 - "Se o 'Código do Motivo de Afastamento' {codMotAfast} for igual a [01,03], o preechimento do grupo 'infoAtestado' é obrigatório." 
			EndIf
		
		EndIf
		
		/***********************************
		******** VALIDA INFO CESSÃO ********
		***********************************/		
		//cnpjCess
		If cC8NCod == "14" .AND. Empty(CM6->CM6_CNPJCE)
			Aadd( aLogErro, { "CM6_CNPJCE", "000010", "CM6", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		ElseIf !Empty(CM6->CM6_CNPJCE)		
			If !CGC(CM6->CM6_CNPJCE,,.F.)
				aAdd(aLogErro, {"CM6_CNPJCE","000646","CM6", nRecno}) //STR0646 - "O CPF é inválido."
			Else

				If SM0->M0_CGC == CM6->CM6_CNPJCE
					aAdd(aLogErro,{"CM6_CNPJCE","000718", "CM6", nRecno }) //STR0718 - "Deve ser um CNPJ diferente do CNPJ do empregador."
				EndIf
			
				("C92")->( DBSetOrder( 3 ) )
				If ("C92")->( MsSeek( xFilial("CM6") + CM6->CM6_CNPJCE) )
					aAdd(aLogErro,{"CM6_CNPJCE","000719", "CM6", nRecno }) //STR0719 - "Deve ser um CNPJ diferente dos estabelecimentos informados através do evento S-1005(Tabela de Estabelecimentos e Obras)"
				EndIf
			
			EndIf
		EndIf
	
		//infOnus
		If cC8NCod == "14" .AND. Empty(CM6->CM6_INFOCE)
			Aadd( aLogErro, { "CM6_INFOCE", "000010", "CM6", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		ElseIf !Empty(CM6->CM6_INFOCE)	
			If !( CM6->CM6_INFOCE $ "1|2|3|" )
				AADD(aLogErro,{"CM6_INFOCE","000006","CM6", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
			EndIf
		EndIf
	
		/**************************************
		******** VALIDA INFO MAND SIND ********
		**************************************/	
		//cnpjSind
		If cC8NCod == "24" .AND. Empty(CM6->CM6_CNPJSD)
			Aadd( aLogErro, { "CM6_CNPJSD", "000010", "CM6", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		ElseIf !Empty(CM6->CM6_CNPJSD)	
		
			If !CGC(CM6->CM6_CNPJSD,,.F.)
				aAdd(aLogErro, {"CM6_CNPJSD","000646","CM6", nRecno}) //STR0646 - "O CPF é inválido."
			Else	
				
				If SM0->M0_CGC == CM6->CM6_CNPJSD
					aAdd(aLogErro,{"CM6_CNPJSD","000718", "CM6", nRecno }) //STR0718 - "Deve ser um CNPJ diferente do CNPJ do empregador."
				EndIf
			
				("C92")->( DBSetOrder( 3 ) )
				If ("C92")->( MsSeek( xFilial("CM6") + CM6->CM6_CNPJSD) )
					aAdd(aLogErro,{"CM6_CNPJSD","000719", "CM6", nRecno }) //STR0719 - "Deve ser um CNPJ diferente dos estabelecimentos informados através do evento S-1005(Tabela de Estabelecimentos e Obras)"
				EndIf
			
			EndIf
		EndIf
	
		//infOnusRemun
		If cC8NCod == "24" .AND. Empty(CM6->CM6_INFOSD)
			Aadd( aLogErro, { "CM6_INFOSD", "000010", "CM6", nRecno } ) //STR0010 - Campo Inconsistente ou Vazio
		ElseIf !Empty(CM6->CM6_INFOSD)
			If !( CM6->CM6_INFOSD $ "1|2|3|" )
				AADD(aLogErro,{"CM6_INFOSD","000006","CM6", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
			EndIf
		EndIf
		
		/***********************************
		******** VALIDA INFO RETIF *********
		***********************************/	
		//origRetif
		If Empty(CM6->CM6_ORIRET) .AND. ( (cCodMotAnt == "01" .AND. cCodMot == "03") .OR. (cCodMotAnt == "03" .AND. cCodMot == "01") )
			Aadd( aLogErro, { "CM6_ORIRET", "001070", "CM6", nRecno } ) //STR1070 - "O preenchimento obrigatório caso {codMotAfast} seja retificado de [01] para [03] ou de [03] para [01]."
		EndIf
		
		If !Empty(CM6->CM6_ORIRET)
			If !( CM6->CM6_ORIRET $ "1|2|3|" )
				AADD(aLogErro,{"CM6_ORIRET","000006","CM6", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
			EndIf
			
			If !Empty(cCodMotAnt) .and. cCodMotAnt <> cCodMot 
			
				If !( ( cCodMotAnt == '01' .And. cCodMot == '03' ) .OR. ( cCodMotAnt == '03' .And. cCodMot == '01' ) )
					AADD(aLogErro,{"CM6_MOTVAF","001084","CM6", nRecno }) //STR1084 - "Na retificação do afastamento, o motivo de afastamento {codMotAfast} somente pode ser alterado de 01 para 03 ou 03 para 01." 
				EndIf
			EndIf
						
		EndIf
			
		//tpProc / nrProc
		If ( CM6->CM6_ORIRET $ "2|3|" ) .AND. Empty(CM6->CM6_IDPROC)
			Aadd( aLogErro, { "CM6_IDPROC", "001072", "CM6", nRecno } ) //STR1072 - "O preenchimento do campo é obrigatório para {origRetif} = [2, 3]." 
		Else	
			If !Empty(CM6->CM6_IDPROC)
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CM6->CM6_IDPROC + "1"
				xValRegTab("C1G",cChave,8,,@aLogErro,, { "CM6", "CM6_IDPROC", nRecno } )
			EndIf
		EndIf
		
		/***********************************
		******** VALIDA DT FIM AFAST *******
		***********************************/
		//dtTermAfast
		If !Empty(CM6->CM6_DTFAFA)
			
			If Alltrim(C9V->C9V_NOMEVE) == "S2200"
				//Posiciono no vinculo referente ao trabalhador
				CUP->(DBSetOrder(1))
				CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )

			 	If Empty(CUP->CUP_DTINIA)
			 		dDtVldAf := CM6->CM6_DTAFAS
			 	Else
			 		dDtVldAf := CUP->CUP_DTINIA
			 	EndIf
			
			ElseIf Alltrim(C9V->C9V_NOMEVE) == "S2300"

				CUU->( dbSetOrder( 1 ) )
				CUU->( MsSeek( xFilial("CUU") + C9V->(C9V_ID + C9V_VERSAO) ) )

			 	If Empty(CUU->CUU_DTINIA)
			 		dDtVldAf := CM6->CM6_DTAFAS
			 	Else
			 		dDtVldAf := CUU->CUU_DTINIA
			 	EndIf
			EndIf

		 	//a) 
			If (CM6->CM6_DTFAFA < dDtVldAf) 
				aAdd(aLogErro,{"CM6_DTFAFA", "000721", "CM6", nRecno }) //STR0721 - "Deve ser uma data igual ou posterior a data de início do afastamento do trabalhador."
			//b)
			ElseIf (CM6->CM6_DTFAFA > DATE()+nQtdDias) 						
				If !(cC8NCod == "15" .And. CM6->CM6_DTFAFA <= DATE()+60)
					aAdd(aLogErro,{"CM6_DTFAFA", "001083", "CM6", nRecno }) //STR1083 - "Deve ser uma data não superior à data atual acrescida de 10 dias corridos, exceto se {codMotAfast} = [15] (férias), situação em que pode ser superior à data atual em até 60 dias."	
		 		EndIf
	 		EndIf
		
		EndIf
	
	//-- Informações do Término do Afastamento
	Else

		/***********************************
		******** VALIDA DT FIM AFAST *******
		***********************************/
		//dtTermAfast
		If Empty(CM6->CM6_DTFAFA)
			aAdd(aLogErro,{"CM6_DTFAFA","000010", "CM6", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
		Else	
			If Alltrim(C9V->C9V_NOMEVE) == "S2200"
				//Posiciono no vinculo referente ao trabalhador
				CUP->(DBSetOrder(1))
				CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )
			 	
				If Empty(CUP->CUP_DTINIA)
					dDtVldAf := CM6->CM6_DTAFAS
				Else
					dDtVldAf := CUP->CUP_DTINIA
				EndIf

			ElseIf Alltrim(C9V->C9V_NOMEVE) == "S2300"
				CUU->( dbSetOrder( 1 ) )
				CUU->( MsSeek( xFilial("CUU") + C9V->(C9V_ID + C9V_VERSAO) ) )

			 	If Empty(CUU->CUU_DTINIA)
			 		dDtVldAf := CM6->CM6_DTAFAS
			 	Else
			 		dDtVldAf := CUU->CUU_DTINIA
			 	EndIf
			EndIf

		 	//a) 
			If (CM6->CM6_DTFAFA < dDtVldAf) 
				aAdd(aLogErro,{"CM6_DTFAFA", "000721", "CM6", nRecno }) //STR0721 - "Deve ser uma data igual ou posterior a data de início do afastamento do trabalhador."
			//b)
			ElseIf (CM6->CM6_DTFAFA > DATE()+nQtdDias) 						
				If !(cC8NCod == "15" .And. CM6->CM6_DTFAFA <= DATE()+60)
					aAdd(aLogErro,{"CM6_DTFAFA", "001083", "CM6", nRecno }) //STR1083 - "Deve ser uma data não superior à data atual acrescida de 10 dias corridos, exceto se {codMotAfast} = [15] (férias), situação em que pode ser superior à data atual em até 60 dias."	
		 		EndIf
	 		EndIf
	 	
	 	EndIf
	
	EndIf	

	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro) > 0
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("CM6",.F.)
		CM6->CM6_STATUS := "1"
		CM6->( MsUnlock() )
	Else
		RecLock("CM6",.F.)
		CM6->CM6_STATUS := "0"
		CM6->( MsUnlock() )
	EndIf

EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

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
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt   	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cEvento	 	as char

Local nlY        	as numeric
Local nlI		 	as numeric
Local nT6M		 	as numeric

Local aGrava     	as array
Local aGravaT6M  	as array

Local oModelCM6  	as object
Local oModelT6M  	as object

Default oModel	:= Nil
Default nRecno	:= 1
Default lRotExc 	:= .F.

cVerAnt    	:= ""
cProtocolo 	:= ""
cVersao    	:= ""
cEvento	 	:= ""

nlY        	:= 0
nlI		 		:= 0
nT6M	 		:= 0

aGrava     	:= {}
aGravaT6M		:= {}

oModelCM6  	:= Nil
oModelT6M		:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

//Abro as tabelas
dbSelectArea("CM6")
dbSelectArea("T6M")

Begin Transaction

	//Posiciona o item
	("CM6")->( DBGoTo( nRecno ) )

	oModelCM6 := oModel:GetModel( 'MODEL_CM6' )
	oModelT6M := oModel:GetModel( 'MODEL_T6M' )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt	:= oModelCM6:GetValue( "CM6_VERSAO" )
	cProtocolo	:= oModelCM6:GetValue( "CM6_PROTUL" )
	cEvento	:= oModelCM6:GetValue( "CM6_EVENTO" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelCM6:aDataModel[ nlI ] )
			Aadd( aGrava, { oModelCM6:aDataModel[ nlI, nlY, 1 ], oModelCM6:aDataModel[ nlI, nlY, 2 ] } )
		Next
	Next

	/*---------------------------------------------------------
	T6M - Informações do Atestado
	----------------------------------------------------------*/
	For nT6M := 1 To oModel:GetModel( 'MODEL_T6M' ):Length()
		oModel:GetModel( 'MODEL_T6M' ):GoLine(nT6M)

		If !oModel:GetModel( 'MODEL_T6M' ):IsDeleted()
			aAdd (aGravaT6M ,{oModelT6M:GetValue('T6M_SEQUEN'),;
				oModelT6M:GetValue('T6M_CODCID'),;
				oModelT6M:GetValue('T6M_DIASAF'),;
				oModelT6M:GetValue('T6M_IDPROF') })
		EndIf
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'CM6', '2' )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu preciso setar a operacao do model³
	//³como Inclusao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu realizo a inclusao do novo registro ja³
	//³contemplando as informacoes alteradas pelo usuario     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To Len( aGrava )
		oModel:LoadValue( 'MODEL_CM6', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
	Next

	/*------------------------------------------
	T6M - Informações do Atestado
	--------------------------------------------*/
	For nT6M := 1 To Len( aGravaT6M )
		If nT6M > 1
			oModel:GetModel( 'MODEL_T6M' ):AddLine()
		EndIf
		oModel:LoadValue( "MODEL_T6M", "T6M_SEQUEN" ,	aGravaT6M[nT6M][1] )
		oModel:LoadValue( "MODEL_T6M", "T6M_CODCID" ,	aGravaT6M[nT6M][2] )
		oModel:LoadValue( "MODEL_T6M", "T6M_DIASAF" ,	aGravaT6M[nT6M][3] )
		oModel:LoadValue( "MODEL_T6M", "T6M_IDPROF" ,	aGravaT6M[nT6M][4] )
	Next

	//Busco a nova versao do registro
	cVersao := xFunGetVer()

	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CM6", "CM6_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_CM6", "CM6_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_CM6", "CM6_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_CM6", "CM6_PROTUL", "" )

	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CM6", "CM6_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CM6", "CM6_ATIVO" , "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_CM6', 'CM6' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'CM6',"6" )

End Transaction

Return ( .T. )

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidCM6
Validação das informações da grid referente a tabela
CM6, indicado pelos tributos da conta da parte B.

@Param		oModelCM6		- Objeto de modelo da tabela CM6
			nLine			- Linha posicionada referente ao objeto oModelCM6
			cAction		- Ação origem da causa da validação
			cIDField		- Campo posicionado referente ao objeto oModelCM6
			xValue			- Valor a ser inserido na ação
			xCurrentValue	- Valor contido no atualmente no campo

@Return	lRet		- Informa se a ação foi validada

@Author	Felipe C. Seolin
@Since		06/06/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ValidCM6( oModelCM6, cAction, cIDField, xValue )

Local cLogErro	as character
Local cEvento		as character
Local cOriRet		as character

Local aAreaCM6	as array
Local lRet     	as logical

Default oModelCM6	:= Nil
Default cAction	:= ""
Default cIDField	:= ""

cLogErro	:= ""
cEvento	:= ""
cOriRet	:= ""

aAreaCM6	:=	CM6->( GetArea() )
lRet		:= .T.

cEvento := Iif( Type("cOperEvnt") == "U", "U", cOperEvnt)

If cAction == "SETVALUE"

	cOriRet	:= oModelCM6:GetValue( "CM6_ORIRET" )	
	
	If cIDField $ "CM6_ORIRET|CM6_IDPROC" .AND. !Empty(xValue)
		If cEvento <> "1"
			cLogErro	:= STR0043 //"Foi informado um campo do grupo de TAGs <infoRetif> (Informações de retificação do Afastamento Temporário), esse campo deve ser informado "+;
					       		//"somente quando estiver sendo retificado um afastamento já existente no TAF." 
			lRet	:= .F.
		EndIf
	EndIF
	
EndIf

If !Empty( cLogErro )
	Help( ,, STR0045,, cLogErro, 1, 0 ) //"Atenção"
EndIf

RestArea( aAreaCM6 )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidModel
Função de validação da inclusão dos dados, no momento da gravação do modelo.

@Param		oModel - Modelo de dados

@Return	lRet - Indica se o modelo é válido para gravação

@Author	Denis R. de Oliveira
@Since		10/11/2017
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function ValidModel( oModel )

Local oModelCM6	as object
Local nOperation	as numeric

Local cID		 	as character
Local cDtIniAfa	as character
Local cDtFimAfa	as character
Local cOriRet	 	as character
Local cCodMotAf	as character
Local cEvento 	as character
Local cCodMotAnt 	as character
Local cCodMot 	as character

Local aAreaCM6 	as array
Local lRet			as logical
Local lFindReg 	as logical

Default oModel	:= Nil

oModelCM6	:=	oModel:GetModel( "MODEL_CM6" )
nOperation	:=	oModel:GetOperation()

cID			:=	""
cDtIniAfa	:=	""
cDtFimAfa	:=	""
cOriRet	:=	""
cCodMotAf	:=	""
cEvento 	:= Iif( Type("cOperEvnt") == "U", "U", cOperEvnt)
cCodMotAnt	:= ""
cCodMot		:= ""
lFindReg      := .F.

aAreaCM6 	:=	CM6->( GetArea() )
lRet		:=	.T.

CM6->( DbSetOrder( 9 ) )
If CM6->( MsSeek( xFilial( "CM6" ) + oModelCM6:GetValue( "CM6_FUNC" ) + '1'  ) )
	lFindReg  	:= .T.	
EndIf

//-- Código do Motivo de Afastamento **Anterior** neste momento está posicionado na CM6 anterior
cCodMotAnt  := POSICIONE("C8N",1, xFilial("C8N")+CM6->CM6_MOTVAF,"C8N_CODIGO")  

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

	//Posiciono no vinculo referente ao trabalhador
	If Alltrim(C9V->C9V_NOMEVE) == "S2200"
		CUP->(DBSetOrder(1))
		CUP->( MsSeek( xFilial("CUP") + C9V->(C9V_ID + C9V_VERSAO) ) )

	ElseIf Alltrim(C9V->C9V_NOMEVE) == "S2300"
		CUU->(DBSetOrder(1))
		CUU->( MsSeek( xFilial("CUU") + C9V->(C9V_ID + C9V_VERSAO) ) )
	EndIf

	cID 		:= oModelCM6:GetValue( "CM6_FUNC" )
	cDtIniAfa	:= oModelCM6:GetValue( "CM6_DTAFAS" )
	cCodMotAf	:= oModelCM6:GetValue( "CM6_MOTVAF" )
	cOriRet	:= oModelCM6:GetValue( "CM6_ORIRET" )
	cIdProc	:= oModelCM6:GetValue( "CM6_IDPROC" )
	cDtFimAfa	:= oModelCM6:GetValue( "CM6_DTFAFA" )
	
	//Caso seja enviada informações do grupo <infoRetif> 
	If !Empty(cOriRet) .OR. !Empty(cIdProc)
		If Empty(cDtIniAfa) .OR. Empty(cCodMotAf) 
			Help( ,, STR0045,, STR0046, 1, 0 ) //"Atenção" # "Foi preenchida informações do grupo <infoRetif> (Informações de retificação do Afastamento Temporário), para que uma retificação dessa natureza 
			                                   //seja aceita é necessário que o grupo de <iniAfastamento> também seja preenchido."                                                                                                                                                                                                                                                                                  
			lRet	:=	.F.
		EndIf
	Else
		If cEvento == "1" .AND. ( !Empty(cDtIniAfa) .OR. !Empty(cCodMotAf) ) .AND. !Empty(CM6->CM6_PROTPN)
			Help( ,, STR0045,, STR0049, 1, 0 ) //"Atenção" # "Se o evento for de retificação {indRetif} = [2], e o grupo {iniAfastamento} estiver preenchido, é obrigatório o preenchimento do grupo 'infoRetif'."                                                                                                                                                                                                                                                                              
			lRet	:=	.F.
		EndIf
	EndIf

	//Valido a retificação do motivo do afastamento	
	cCodMot := POSICIONE("C8N",1, xFilial("C8N")+cCodMotAf,"C8N_CODIGO")	

	If !Empty(cOriRet)  .and. !Empty(cCodMotAnt) .and. cCodMotAnt <> cCodMot
		If  !( ( cCodMotAnt == '01' .And. cCodMot == '03' ) .OR. ( cCodMotAnt == '03' .And. cCodMot == '01' ) )
			Help( ,, STR0045,, STR0044, 1, 0 ) //STR0044 //"Na retificação do afastamento, o motivo de afastamento pode ser alterado somente de 01 para 03 ou vice-versa."
			lRet	:=	.F.	
		EndIf
	EndIf
	
EndIf

RestArea( aAreaCM6 )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} Vld261CvSv
Função de verificação do XML 2230. 

Se o XML 2230 é pertencente a um Trabalhador Com Vinculo (2200)
O retorno será "2200"
Se o XML 2230 é pertencente a um Trabalhador Sem Vinculo (2300) 
O retorno será "2300"

@Return	cTipoTrab - Indica se o XML pertence a um trabalhador com vinculo ou sem vinculo

@Author	Henrique Pereira
@Since		01/12/2017
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function Vld261CvSv( cCabecIdeVinc )

Local cTipoTrab as character

Default cCabecIdeVinc	:= "cCabecIdeVinc"

cTipoTrab	:= ""

If !Empty( FTafGetVal( cCabecIdeVinc +"/codCateg", "C", .F., , .F. ) ) 
	// Significa que o XML 2230 é referente a um trabalhador 2300
	cTipoTrab := "2300"
Else
	// Significa que o XML 2230 é referente a um trabalhador 2200
	cTipoTrab := "2200"
EndIf

Return( cTipoTrab )
//-----------------------------------------------------------------------	
/*/{Protheus.doc} TAFA261Op
Verifica se existe uma termino de afastamento e posiciona no registro conforme a seleção
feita pelo usuario na tela

Como o Array aOpcoes é dinâmico utilizo a função TafRetOpc para definir 
um número para	 cada uma das opções possíveis, retornando o número 
correspondente a opção selecionada.

cOption -> Tipo de opção selecionada pelo usuário na tela
		   1 = Visualização
		   2 = Validação
		   3 = Geração de XML
/*/
//-----------------------------------------------------------------------		 
Function TAFA261Op(cOption)

Local aAreaCM6 	:= CM6->(getArea())
Local nCM6RecnoT	:= 0
Local nCM6RecnoI	:= 0
Local nOpcRet	   	:= 0
Local cChave		:= ""
Local cXmlRec 	:= ""
Local cCM6FuncOri	:=	""

Default cOption	:= ''

If TafColumnPos( "CM6_XMLREC" )
	cXmlRec 	:= CM6->CM6_XMLREC
EndIf

If cXmlRec <> "COMP" .AND. cXmlRec <> ""

	cChave      := CM6->(CM6_FILIAL + CM6_FUNC + DTOS(CM6_DTAFAS))
	cXmlRec     := CM6->CM6_XMLREC
	cCM6FuncOri := CM6->CM6_FUNC
	nRecnoOri   := CM6->( Recno() )
	
	DbCloseArea("CM6")
	DbSelectArea("CM6")

	CM6->( DBSetOrder( 10 ) )
	CM6->(DbGoTop())
	
	//Se ja estou posicionado no inicio, só preciso buscar o término
	If cXmlRec == "INIC"
		
		//Guardo o recno do inicio
		nCM6RecnoI	:= nRecnoOri
		
		//Verifica as opções possíveis
		If CM6->( MsSeek( cChave + "TERM") ) 
			
			While CM6->(!Eof())
				
				If !Empty(CM6->CM6_DTFAFA) .AND. CM6->CM6_EVENTO == "F"
					nCM6RecnoT	:= CM6->( Recno() )
				EndIf		
		
				CM6->(DbSkip())
			EndDo
						
		EndIf
	EndIf
	
	//Se ja estou posicionado no termino, só preciso buscar o inicio
	If cXmlRec == "TERM"
		//Guardo o recno do termino
		nCM6RecnoT	:= nRecnoOri

		If CM6->( MsSeek( cChave + "INIC") ) 
			
			While CM6->(!Eof())
				
				If Empty(CM6->CM6_DTFAFA) .AND.  CM6->CM6_EVENTO == "I" .AND. CM6->CM6_FUNC == cCM6FuncOri 
					nCM6RecnoI	:= CM6->( Recno() )
				EndIf			
		
				CM6->(DbSkip())
			EndDo
						
		EndIf
	EndIf
	
	//Se encontrar um término crio a tela
	If nCM6RecnoT <> 0 .AND. nCM6RecnoI <> 0
		nOpcRet := TAFA261Screen(cOption)
	EndIf
	
	If nOpcRet == 0  //Se não existir Termino  
	
		//Retorno para a area corrente pois não existe registro de término 
		RestArea(aAreaCM6)
		
	ElseIf nOpcRet == 1 //"Inicio de Afastamento"
		
		//Posiciono no Inicio de Afastamento
		CM6->( DBGoTo( nCM6RecnoI ) )
	
	ElseIf nOpcRet == 2 //"Término do Afastamento"
	
		//Posiciono no Término do Afastamento
		CM6->( DBGoTo( nCM6RecnoT ) )
	EndIf

EndIf	

If cOption == '1' .AND. nOpcRet <> -1
	FWExecView(STR0059,"TAFA261", MODEL_OPERATION_VIEW,, {|| .T. } )
ElseIf cOption == '2' .AND. nOpcRet <> -1 //Geração de XML
	TAF261Xml( "CM6", CM6->( Recno() ))
ElseIf cOption == '3' .AND. nOpcRet <> -1 // Validação de registro
	Taf261Vld( "CM6", CM6->( Recno() ))
EndIf
	
Return 

//-----------------------------------------------------------------------	
/*/{Protheus.doc} TAFA261Screen
Cria tela com opções em um Radio para o usuário selecionar
aOpcoes - Array com as opções que serão apresentadas para o usuário

@Param
cTpTela - Uitlizado para definir o tamanho e o formato da tela a ser construida
cTpOper -> Tipo de Tela que contém as opções.
	   1 -> VIS
	   2 -> VLD
	   3 -> XML
	   
	  "" -> Inclusão do Evento do Trabalhador	 
cTitulo - Titulo da tela
cMens   - Mensagem da tela
@Author Vitor Siqueira
@Since 12/05/2018
@Version 1.0
/*/
//----------------------------------------------------------------------------
Static Function TAFA261Screen(cTpOper)

Local oDlg			:= Nil
Local oRadio		:= Nil
Local oTBok		:= Nil
Local oTBSair		:= Nil
Local cTexto		:= ""
Local nOpc			:= 0
Local nLinFrom  	:= 0
Local nColFrom  	:= 0
Local nLinBtOk  	:= 0
Local nColBtOk  	:= 0
Local nLinBtSair	:= 0
Local nColBtSair	:= 0
Local nLinToMult	:= 0
Local nColToMult	:= 0
Local nLinFrMult	:= 0
Local nColFrMult	:= 0
Local cTitulo	    := ""
Local cMens		:= STR0055 //Selecione a operação desejada:
Local aOpcoes		:= {}
Local oTMultiget	:= Nil 
Local oFont1	  	:= TFont():New( "MS Sans SerIf",0,-14,,.F.,0,,700,.F.,.F.,,,,,, )
Local oSay1		:= Nil

Default cTpOper	:= '1'
 
nLinTo     := 680
nColTo     := 1192
nLinFrom   := 428
nColFrom   := 741
nLinBtSair := 100
nColBtSair := 130
nLinBtOk   := 100
nColBtOK   := 058
nSayCol    := 055
nLinToMult := 92
nColToMult := 01
nLinFrMult := 260
nColFrMult := 52
	
If cTpOper == '1'
	cTitulo	   := STR0059 //"Visualização do Registro"
	nOperation := MODEL_OPERATION_VIEW
ElseIf cTpOper == '2'
	cTitulo	   := STR0058 //"Validação do Registro"
ElseIf cTpOper == '3'
	cTitulo	   := STR0057 //"Geração do XML"
EndIf

aAdd(aOpcoes, STR0056) //"Início do Afastamento" 
aAdd(aOpcoes, STR0011) //"Término do Afastamento" 

//Monta a tela com as opções possíveis
DEFINE DIALOG oDlg TITLE cTitulo FROM nLinFrom,nColFrom TO nLinTo,nColTo PIXEL  
		
oRadio := TRadMenu():New (30,25,aOpcoes,,oDlg,,,,,,,,150,32,,,,.T.)    
oRadio:bSetGet := {|u|Iif (PCount()==0,nOpc, nOpc := TAFA261ROpc(aOpcoes,u))}	  

oSay1		:= TSay():New( 012,nSayCol,{||cMens},oDlg,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,168,010)				
oTBok		:= TButton():New( nLinBtOk  , nColBtOk, "Confirmar",oDlg,{||oDlg:End()},37,12,,,.F.,.T.,.F.,,.F.,,,.F. )   
oTBSair	:= TButton():New( nLinBtSair, nColBtSair, "Sair",oDlg,{||nOpc:=-1,oDlg:End()}, 37,12,,,.F.,.T.,.F.,,.F.,,,.F. )  
		
ACTIVATE DIALOG oDlg CENTERED 

Return nOpc

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA261ROpc
Retorna o número da opção selecionada pelo usuário 

Como o Array aOpcoes é dinâmico utilizo a função TafRetOpc para definir 
um número para	 cada uma das opções possíveis, retornando o número 
correspondente a opção selecionada.

aOpcoes -> Array com as opções disponíveis na Tela
nOpc 	 -> Opção selecionada
cTpTela -> Tipo de Tela que contém as opções.
	   2 -> XML
	   3 -> VLD
	  "" -> Inclusão do Evento do Trabalhador	
@Return nOpc

@Author Vitor Siqueira
@Since 12/05/2018
@Version 1.0
/*/
//-----------------------------------------------------------------------
Static Function TAFA261ROpc( aOpcoes, nOpc )

Local nOpcRet 	:= -1
Local cTpEvento	:= aOpcoes[nOpc]

Default aOpcoes	:= {}
Default nOpc	:= 1	

If cTpEvento $  "Início do Afastamento"  //Inicio de Afastamento Temporário
	nOpcRet := 1
ElseIf cTpEvento $ "Término do Afastamento" //Término de Afastamento Temporário
	nOpcRet := 2
EndIf

Return nOpcRet
//-----------------------------------------------------------------------
