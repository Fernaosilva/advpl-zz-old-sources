#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA484.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA484
Cadastro MVC de Convocação para Trabalho Intermitente S-2260
 
@author José Rimarachín Díaz
@since 31/10/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA484()

Local oBrw as object

// Função que indica se o ambiente é válido para o eSocial 2.3
If TafAtualizado()

	oBrw := FwMBrowse():New() 

	oBrw:SetDescription(STR0001) //"Convocação para Trabalho Intermitente"
	oBrw:SetAlias("T87")
	oBrw:SetMenuDef("TAFA484")
	oBrw:SetFilterDefault( "T87_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
	TafLegend(2,"T87",@oBrw)
	oBrw:Activate()

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author José Rimarachín Díaz
@since 31/10/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {} 
aRotina := {}

Aadd( aFuncao, { "" , "TAF484Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF484Vld" , "2" } ) 

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T87', 'TAFA484' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T87', 'TAFA484' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'T87', 'S-2260' , 'evtConvInterm' , 'TAF484Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T87' )" , "10" } )

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA484' OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA484", "T87" )
	EndIf
	
Else
	aRotina	:=	xFunMnuTAF( "TAFA484" , , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author José Rimarachín Díaz
@since 31/10/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruT87 as object
Local oModel   as object

oStruT87 := FwFormStruct(1,"T87")
oModel   := MpFormModel():New("TAFA484",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT87:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_T87",/*cOwner*/,oStruT87)
oModel:GetModel("MODEL_T87"):SetPrimaryKey({"T87_TRABAL","T87_CONVOC"}) //Definiçao da chave primaria/modelo


Return(oModel)

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author José Rimarachín Díaz
@since 31/10/2017
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel   	as object

Local oStruT87a	as object
Local oStruT87b	as object
Local oStruT87c	as object
Local oStruT87d 	as object
Local oStruT87e  	as object
Local oStruT87f  	as object

Local oView     	as object

Local cCmpFil 	as character
Local nI       	as numeric
Local aCmpGrp   	as array

Local cGrupo1		as character
Local cGrupo2		as character
Local cGrupo3 	as character
Local cGrupo4 	as character
Local cGrupo5 	as character
Local cGrupo6 	as character

oModel    := FWLoadModel("TAFA484")

oStruT87a  := Nil
oStruT87b  := Nil
oStruT87c  := Nil
oStruT87d  := Nil
oStruT87e  := Nil
oStruT87f  := Nil

oView     := FWFormView():New()

cCmpFil 	:= ""
nI       	:= 0
aCmpGrp   	:= {}

cGrupo1	:= ""
cGrupo2	:= ""
cGrupo3 	:= ""
cGrupo4 	:= ""
cGrupo5 	:= ""
cGrupo6 	:= ""

oView:SetModel(oModel)

//"Informações de Identificação do Trabalhador e do Vínculo"
cGrupo1  := 'T87_ID|T87_VERSAO|T87_VERANT|T87_PROTPN|T87_EVENTO|T87_ATIVO|T87_TRABAL|T87_DTRABA|'
cCmpFil   := cGrupo1 
oStruT87a := FwFormStruct( 2, 'T87', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Informações da convocação para trabalho intermitente"
cGrupo2  := 'T87_CONVOC|T87_DTINIP|T87_DTFIMP|'
If TafLayESoc("02_04_02")
	cGrupo2 += 'T87_DTPREV|'
EndIf
cCmpFil   := cGrupo2 
oStruT87b := FwFormStruct( 2, 'T87', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Informações da(s) jornada(s) diária(s) da prestação de trabalho intermitente"
cGrupo3  := 'T87_CODHOR|T87_DCODHO|T87_DTPJOR|'
cCmpFil   := cGrupo3 
oStruT87c := FwFormStruct( 2, 'T87', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Informações do local da prestação de trabalho intermitente"
cGrupo4  := 'T87_LOCTRB|'
cCmpFil   := cGrupo4 
oStruT87d := FwFormStruct( 2, 'T87', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Informações do local de trabalho intermitente"
cGrupo5  := 'T87_UF|T87_DUF|T87_MUN|T87_DMUN|T87_TPLOGR|T87_DTPLOG|T87_LOGRAD|T87_NRLOG|T87_COMLOG|T87_BAIRRO|T87_CEP|'
cCmpFil   := cGrupo5 
oStruT87e := FwFormStruct( 2, 'T87', {|x| AllTrim( x ) + "|" $ cCmpFil } )

//"Protocolo de Transmissão"
cGrupo6 := 'T87_PROTUL|'
cCmpFil   := cGrupo6
oStruT87f := FwFormStruct( 2, 'T87', {|x| AllTrim( x ) + "|" $ cCmpFil } )


/*--------------------------------------------------------------------------------------------
	    Grupo de campos da Convocação para Trabalho Intermitente
---------------------------------------------------------------------------------------------*/

oStruT87a:AddGroup( "GRP_IDENTIFICACAO", STR0007, "", 1 ) //"Informações de Identificação do Trabalhador e do Vínculo" 

aCmpGrp := StrToKArr(cGrupo1,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT87a:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_IDENTIFICACAO")
Next nI


oStruT87b:AddGroup( "GRP_CONVOCACAO", STR0008, "", 1 ) //"Informações da convocação para trabalho intermitente"

aCmpGrp := StrToKArr(cGrupo2,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT87b:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_CONVOCACAO")
Next nI

oStruT87c:AddGroup( "GRP_JORNADA", STR0009, "", 1 ) //"Informações da(s) jornada(s) diária(s) da prestação de trabalho intermitente"

aCmpGrp := StrToKArr(cGrupo3,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT87c:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_JORNADA")
Next nI


oStruT87d:AddGroup( "GRP_LOCALP", STR0010, "", 1 ) //"Informações do local da prestação de trabalho intermitente"

aCmpGrp := StrToKArr(cGrupo4,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT87d:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_LOCALP")
Next nI


oStruT87e:AddGroup( "GRP_LOCALT", STR0011, "", 1 ) //"Informações do local de trabalho intermitente"

aCmpGrp := StrToKArr(cGrupo5,"|")
For nI := 1 to Len(aCmpGrp)
	oStruT87e:SetProperty(aCmpGrp[nI],MVC_VIEW_GROUP_NUMBER,"GRP_LOCALT")
Next nI

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT87f,"T87")
EndIf

/*--------------------------------------------------------------------------------------------
									    Esrutura da View
---------------------------------------------------------------------------------------------*/

oView:AddField( 'VIEW_T87a', oStruT87a, 'MODEL_T87' )
oView:AddField( 'VIEW_T87b', oStruT87b, 'MODEL_T87' )
oView:AddField( 'VIEW_T87c', oStruT87c, 'MODEL_T87' )
oView:AddField( 'VIEW_T87d', oStruT87d, 'MODEL_T87' )
oView:AddField( 'VIEW_T87e', oStruT87e, 'MODEL_T87' )
oView:AddField( 'VIEW_T87f', oStruT87f, 'MODEL_T87' )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T87f', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"  
EndIf 

/*--------------------------------------------------------------------------------------------
								      Estrutura do Folder
---------------------------------------------------------------------------------------------*/

oView:CreateHorizontalBox("PAINEL_SUPERIOR",100)
oView:CreateFolder("FOLDER_SUPERIOR","PAINEL_SUPERIOR")

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0001 )   //"Convocação para Trabalho Intermitente"

If FindFunction("TafNmFolder")
	oView:AddSheet( 'FOLDER_SUPERIOR', "ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0012 )   //Protocolo de transmissão
EndIf 

oView:CreateHorizontalBox( 'T87a',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T87b',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T87c',  015,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T87d',  010,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T87e',  045,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T87f',  100,,, 'FOLDER_SUPERIOR', 'ABA02' ) // folder do _PROTUL

oView:SetOwnerView( "VIEW_T87a", "T87a")
oView:SetOwnerView( "VIEW_T87b", "T87b")
oView:SetOwnerView( "VIEW_T87c", "T87c")
oView:SetOwnerView( "VIEW_T87d", "T87d")
oView:SetOwnerView( "VIEW_T87e", "T87e")
oView:SetOwnerView( "VIEW_T87f", "T87f")

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

oStruT87a:RemoveField( "T87_ID" )

If !lMenuDif
	xFunRmFStr(@oStruT87a, 'T87')
	xFunRmFStr(@oStruT87b, 'T87')
	xFunRmFStr(@oStruT87c, 'T87')
	xFunRmFStr(@oStruT87d, 'T87')
	xFunRmFStr(@oStruT87e, 'T87')
	xFunRmFStr(@oStruT87f, 'T87')
	
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author José Rimarachín Díaz
@since 09/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento	 	as char

Local nOperation	as numeric
Local nlI, nlY   	as numeric

Local lRetorno	as logical
Local aGrava     	as array

Local oModelT87  	as object

Default oModel	:= Nil

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""

nOperation	:= oModel:GetOperation()
nlI			:= 0
nlY   		:= 0 

lRetorno	:= .T.
aGrava    	:= {}

oModelT87 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_T87', 'T87_VERSAO', xFunGetVer() )
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		T87->( DbSetOrder( 4 ) )
		If lGoExtemp .OR. T87->( MsSeek( xFilial( 'T87' ) + M->T87_ID + '1' ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido com sucesso    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If T87->T87_STATUS ==  "4"

				oModelT87 := oModel:GetModel( 'MODEL_T87' )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    	:= oModelT87:GetValue( "T87_VERSAO" )
				cProtocolo 	:= oModelT87:GetValue( "T87_PROTUL" )
				cEvento		:= oModelT87:GetValue( "T87_EVENTO" )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 to Len( oModelT87:aDataModel[ 1 ] )
					Aadd( aGrava, { oModelT87:aDataModel[ 1, nlI, 1 ], oModelT87:aDataModel[ 1, nlI, 2 ] } )
				Next nlI

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'T87', '2' )	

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
					oModel:LoadValue( 'MODEL_T87', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
				oModel:LoadValue( 'MODEL_T87', 'T87_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_T87', 'T87_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_T87', 'T87_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_T87', 'T87_PROTUL', "" )  

				oModel:LoadValue( "MODEL_T87", "T87_EVENTO", "A" )
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "T87"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T87', 'T87' )			
				Endif	

				FwFormCommit( oModel )
				TAFAltStat( 'T87', " " )

			ElseIf	T87->T87_STATUS == "2"
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf T87->T87_STATUS == "6"
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			ElseIf T87->T87_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"
				lRetorno:= .F.
			Else
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_T87', 'T87' )			
				Endif	
				
				FwFormCommit( oModel )
				TAFAltStat( 'T87', " " )
			EndIf
		EndIf

	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE

		cChvRegAnt := T87->(T87_ID + T87_VERANT)

		If !Empty( T87->T87_VERANT )
			
			TAFAltStat( 'T87', " " )
			FwFormCommit( oModel )
			
			If nOperation == MODEL_OPERATION_DELETE
				If T87->T87_EVENTO == "A" .Or. T87->T87_EVENTO == "E"
					TAFRastro( 'T87', 1, cChvRegAnt, .T. )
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

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF484Xml
Funcao de geracao do XML para atender o registro S-2260
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2260

@author José Rimarachín Díaz
@since 06/11/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF484Xml(cAlias,nRecno,nOpc,lJob,lAutomato,cFile)

Local cXml    as char
Local cLayout as char
Local cReg    as char

Default cAlias 	:= "T87"
Default lJob  	:= .F.
Default nRecno	:= 1
Default nOpc		:= 1
Default lAutomato	:= .F.
Default cFile		:= ""

cXml    := ""
cLayout := "2260"
cReg    := "ConvInterm"

DBSelectArea("C9V")
C9V->(DBSetOrder(2))

cXml +=	"<ideVinculo>"

If C9V->( MSSeek( xFilial("C9V") + T87->T87_TRABAL + "1" ) )
	cXml +=	xTafTag("cpfTrab"		,C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab"		,C9V->C9V_NIS)
	cXml +=	xTafTag("matricula"	,C9V->C9V_MATRIC)
EndIf

cXml +=	"</ideVinculo>"

cXml +=	"<infoConvInterm>"
cXml +=		xTafTag("codConv"	 	,T87->T87_CONVOC)
cXml +=		xTafTag("dtInicio"	,T87->T87_DTINIP)
cXml +=		xTafTag("dtFim"	 	,T87->T87_DTFIMP)
If TafLayESoc("02_04_02")
	cXml +=	xTafTag("dtPrevPgto"	,T87->T87_DTPREV)
EndIf

cXml +=		"<jornada>"
cXml += 			xTafTag("codHorContrat",POSICIONE("C90",1, xFilial("C90")+T87->T87_CODHOR,"C90_CODIGO"),,.T.)
cXml += 			xTafTag("dscJornada",T87->T87_DTPJOR,,.T.)
cXml +=		"</jornada>"

cXml +=		"<localTrab>"
cXml +=			xTafTag("indLocal",T87->T87_LOCTRB)

//A função FwCutOff, é usada para tratamento de caractere especial	
xTafTagGroup("localTrabInterm"	,{{"tpLograd"		,Posicione("C06",3,xFilial("C06")+T87->T87_TPLOGR,"C06_CESOCI"),,.F.};
									, {"dscLograd"	,FwCutOff(T87-> T87_LOGRAD, .T.)									,,.F.};
									, {"nrLograd"		,T87->T87_NRLOG 														,,.F.};
									, {"complem"		,FwCutOff(T87->T87_COMLOG, .T.)										,,.T.};
									, {"bairro"		,FwCutOff(T87->T87_BAIRRO, .T.)										,,.T.};
									, {"cep"			,T87->T87_CEP															,,.F.};
									, {"codMunic"		,POSICIONE("C07",3, xFilial("C07")+T87->T87_MUN,"C07_CODIGO")	,,.F.};
									, {"uf"			,POSICIONE("C09",3, xFilial("C09")+T87->T87_UF,"C09_UF")		,,.F.}};
									, @cXml)	
	
cXml +=		"</localTrab>"
	
cXml +=	"</infoConvInterm>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T87",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	If lAutomato
		xTafGerXml( cXml, cLayout,,, .F.,, @cFile )
	Else
		xTafGerXml( cXml, cLayout )
	EndIf
EndIf


Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF484Grv
Funcao de gravacao para atender o registro S-2260

@parametros:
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

@author José Rimarachín Díaz
@since 06/11/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF484Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd	as char
Local cChave		as char
Local cInconMsg  	as char
Local cCodEvent  	as char

Local nlI        	as numeric
Local nSeqErrGrv 	as numeric

Local lRet 		as logical

Local aIncons	 	as array
Local aRules 	 	as array
Local aChave  	as array

Local oModel  	as object

Private lVldModel	as logical
Private oDados   	as object

Default cLayout	:= ""
Default nOpc 		:= 1
Default cFilEv 	:= ""
Default oXML		:= Nil
Default cOwner	:= ""


cCmpsNoUpd	:= "|T87_FILIAL|T87_ID|T87_VERSAO|T87_VERANT|T87_PROTPN|T87_EVENTO|T87_STATUS|T87_ATIVO|"
cChave	 	:= ""
cInconMsg 	:= ""
cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nlI       	:= 0
nSeqErrGrv	:= 0

lRet 		:= .F.

aIncons	:= {}
aRules 	:= {}
aChave  	:= {}

oModel  	:= Nil

lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados 	:= oXML

Aadd( aChave, { "C", "T87_TRABAL", FGetIdInt("cpfTrab", "matricula","/eSocial/evtConvInterm/ideVinculo/cpfTrab",;
	"/eSocial/evtConvInterm/ideVinculo/matricula"), .T. } )
cChave := 	aChave[1,3]

Aadd( aChave, { "C", "T87_CONVOC", FTafGetVal( "/eSocial/evtConvInterm/infoConvInterm/codConv", "C", .F., @aIncons, .F. ), .T.}  )

cChave 	+= 	aChave[2,3]
nIndice 	:= 2

//Verifica se o evento ja existe na base
("T87")->( DbSetOrder( 2 ) )
If ("T87")->( MsSeek( xFilial("T87") + cChave +'1' ) )
	If !T87->T87_STATUS $ ( "2|6" )
		nOpc := 4
	EndIf
EndIf

Begin Transaction

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'T87', nIndice, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA484', cCmpsNoUpd,1 )


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF484Rul( cLayout, @cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5
			oModel:LoadValue( "MODEL_T87", "T87_FILIAL", T87->T87_FILIAL )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )
				oModel:LoadValue( "MODEL_T87", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			Next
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
	EndIf

End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules	:= Nil

aSize( aChave, 0 )
aChave	:= Nil
oModel	:= Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF484Rul
Regras para gravacao das informacoes do registro S-2260

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return
aRull  - Regras para a gravacao das informacoes

@author José Rimarachín Díaz
@since 31/102017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF484Rul( cTagOper, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )

Local aRull	as array

Default cTagOper 		:= ""
Default cInconMsg  	:= ""
Default nSeqErrGrv 	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""
 
aRull	:= {}

// Campos da tabela T87
If TafXNode( oDados, cCodEvent, cOwner,("matricula","/eSocial/evtConvInterm/ideVinculo/cpfTrab") ) .or. TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/ideVinculo/matricula") )
	Aadd( aRull, { "T87_TRABAL", FGetIdInt( "cpfTrab","matricula","/eSocial/evtConvInterm/ideVinculo/cpfTrab",;
		"/eSocial/evtConvInterm/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) 					
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/codConv") )
	Aadd( aRull, { "T87_CONVOC", "/eSocial/evtConvInterm/infoConvInterm/codConv", "C", .F. } )											
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/dtInicio") )
	Aadd( aRull, { "T87_DTINIP", "/eSocial/evtConvInterm/infoConvInterm/dtInicio", "D", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/dtFim") )
	Aadd( aRull, { "T87_DTFIMP", "/eSocial/evtConvInterm/infoConvInterm/dtFim", "D", .F. } )									
EndIf

If TafLayESoc("02_04_02")
	If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/dtPrevPgto") )
		Aadd( aRull, { "T87_DTPREV", "/eSocial/evtConvInterm/infoConvInterm/dtPrevPgto", "D", .F. } )									
	EndIf
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/jornada/codHorContrat") )
	Aadd( aRull, { "T87_CODHOR", FGetIdInt( "codHorContrat", "", "/eSocial/evtConvInterm/infoConvInterm/jornada/codHorContrat",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } )											
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/jornada/dscJornada") )
	Aadd( aRull, { "T87_DTPJOR",  "/eSocial/evtConvInterm/infoConvInterm/jornada/dscJornada", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/indLocal") )
	Aadd( aRull, { "T87_LOCTRB",  "/eSocial/evtConvInterm/infoConvInterm/localTrab/indLocal", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/tpLograd") )
	aAdd( aRull, { "T87_TPLOGR", FGetIdInt( "tpLograd", "","/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/tpLograd",,,,@cInconMsg, @nSeqErrGrv ), "C", .T. } ) 							
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/dscLograd") )
	Aadd( aRull, { "T87_LOGRAD",  "/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/dscLograd", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/nrLograd") )
	Aadd( aRull, { "T87_NRLOG",  "/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/nrLograd", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/complem") )
	Aadd( aRull, { "T87_COMLOG",  "/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/complem", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/bairro") )
	Aadd( aRull, { "T87_BAIRRO",  "/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/bairro", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("evtConvInterm","/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/cep") )
	Aadd( aRull, { "T87_CEP",  "/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/cep", "C", .F. } )									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("evtConvInterm","/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/uf") )
	Aadd( aRull,  { "T87_UF", FGetIdInt( "uf", "", "/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/uf",,,,@cInconMsg, @nSeqErrGrv) , "C", .T. } ) 									
EndIf

If TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/codMunic") )
	Aadd( aRull, {"T87_MUN", +; 
				FGetIdInt( "codMunic", "uf", +; 
				"/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/uf", +; 
				"/eSocial/evtConvInterm/infoConvInterm/localTrab/localTrabInterm/codMunic",,,@cInconMsg, @nSeqErrGrv), "C", .T. } )								
EndIf
	
Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF484Vld
Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author José Rimarachín Díaz
@since 06/11/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF484Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	as array
Local aCampos  	as array

Local cChave   	as char
Local cStatus   	as char
Local cDtDeslg  	as char
Local cTpAdm		as char

Local lValida   	as logical
Local dDtAdmis	as Data
Local dDtTransf	as Data

Default cAlias	:= ""
Default nRecno	:= 1
Default nOpc		:= 1
Default lJob		:= .F.

aLogErro	:= {}
aCampos  	:= {}

cChave   	:= ""
cStatus  	:= ""
cDtDeslg 	:= ""
cTpAdm		:= ""

lValida  	:= .F.
dDtAdmis	:= CtoD('//')
dDtTransf	:= CtoD('//')

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T87->( Recno() )

lValida := ( T87->T87_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T87", "000305", "T87", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	AADD(aCampos,{T87->T87_EVENTO,T87->T87_TRABAL,T87->T87_ID,T87->T87_VERANT})
	xVldRegra("T87","REGRA_RETIFICA_MESMO_VINCULO",@aLogErro,aCampos, "T87")
	
	aCampos 	:= {}
	aAdd(aCampos, {T87->T87_DTINIP, T87->T87_DTFIMP, T87->T87_FILIAL})
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aCampos, "T87")
	
	aCampos 	:= {}
	AADD(aCampos,{T87->T87_TRABAL,T87->T87_DTINIP})
	xVldRegra("T87","REGRA_EXISTE_VINCULO",@aLogErro,aCampos, "T87")
	xVldRegra("T87","REGRA_VINCULO_ATIVO_NA_DTEVENTO",@aLogErro,aCampos, "T87")

	/**********************************
	*******     ideVinculo      *******
	**********************************/
	//cpfTrab-nisTrab-matricula
	If Empty(T87->T87_TRABAL)
		aAdd(aLogErro,{"T87_TRABAL","000010","T87",nRecno}) //Campo Inconsistente ou Vazio
	Else

		aCampos := {}
		aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
		aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio
		aAdd(aCampos,{"C9V_MATRIC",3}) //Valida campo vazio
	
		cChave := T87->T87_TRABAL + "1"
		xValRegTab("C9V",cChave,2,aCampos,@aLogErro,, { "T87", "T87_TRABAL", nRecno } )

	EndIf
	
	/**********************************
	*******    infoConvInterm   *******
	**********************************/
	//codConv
	If Empty(T87->T87_CONVOC)
		aAdd(aLogErro,{"T87_CONVOC","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
	EndIf
	
	//Posiciono no trabalhador
	DBSelectArea("C9V")
	C9V->(DBSetOrder(2))
	C9V->( MSSeek( xFilial("C9V") + T87->T87_TRABAL + "1" ) )
	
	dDtAdmis 	:= CUP->CUP_DTADMI
	cTpAdm 	:= CUP->CUP_TPADMI
	dDtTransf 	:= CUP->CUP_DTINVI
			
	
	//dtInicio
	If Empty(T87->T87_DTINIP)
		aAdd(aLogErro,{"T87_DTINIP","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
	Else	
		If TafLayESoc("02_04_02")
			If !Empty(dDtAdmis) .And. cTpAdm == "1" 
				If !(T87->T87_DTINIP >= dDtAdmis)
					aAdd(aLogErro,{"T87_DTINIP","000716","C9V",nRecno}) //STR0716 - A data deve ser igual ou posterior a data de admissão do vínculo ao qual se refere o evento.
				EndIf
			Else 
				If !(T87->T87_DTINIP >= dDtTransf)
					aAdd(aLogErro,{"T87_DTINIP","000716","C9V",nRecno}) //STR0716 - A data deve ser igual ou posterior a data de transferencia do vínculo ao qual se refere o evento.
				EndIf
			EndIf 
		EndIf   
		
		If T87->T87_DTINIP < TAFGetIniNPeriod()
			aAdd( aLogErro, {"T87_DTINIP","001089","C9V",nRecno}) //STR01089 - "Deve ser uma data válida e igual ou posterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador no eSocial."
		EndIf
	EndIf
	
	//dtFim
	If Empty(T87->T87_DTFIMP)
		aAdd(aLogErro,{"T87_DTFIMP","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If T87-> T87_DTFIMP < T87->T87_DTINIP
			aAdd( aLogErro, {"T87_DTFIMP","001046","C9V",nRecno}) //STR1046 - Deve ser uma data valida e igual ou posterior a {dtInicio}.
		EndIf
	EndIf
	
	//dtPrevPgto
	If TafLayESoc("02_04_02")
		If Empty(T87->T87_DTPREV)
			aAdd(aLogErro,{"T87_DTPREV","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !Empty(dDtAdmis) .And. cTpAdm == "1" 
				If !(T87->T87_DTPREV >= dDtAdmis)
					aAdd(aLogErro,{"T87_DTPREV","000716","C9V",nRecno}) //STR0716 - A data deve ser igual ou posterior a data de admissão do vínculo ao qual se refere o evento.
				EndIf
			Else 
				If !(T87->T87_DTPREV >= dDtTransf)
					aAdd(aLogErro,{"T87_DTPREV","000716","C9V",nRecno}) //STR0716 - A data deve ser igual ou posterior a data de transferencia do vínculo ao qual se refere o evento.
				EndIf
			EndIf
		EndIf	
	EndIf
	
	/**********************************
	*********     jornada     *********
	**********************************/
	//codHorContrat
	If Empty(T87->T87_DTPJOR) .AND. Empty(T87->T87_CODHOR)
		aAdd(aLogErro,{"T87_DTPJOR","001048","T87",nRecno}) //STR1048 - O preenchimento é obrigatório se {dscJornada} não for preenchido.
	Else
		If !Empty(T87->T87_CODHOR)
			xValRegTab( "C90", T87->T87_CODHOR, 3, , @aLogErro, /*Data validacao periodo*/, { "T87", "T87_CODHOR", nRecno } )
		EndIf
	EndIf
	
	//dscJornada
	If Empty(T87->T87_CODHOR) .AND. Empty(T87->T87_DTPJOR)
		aAdd(aLogErro,{"T87_CODHOR","001047","T87",nRecno}) //STR1047 - O preenchimento é obrigatório se {codHorContrat} não for preenchido.
	EndIf
	
	/**********************************
	********     localTrab     ********
	**********************************/
	//indLocal
	If Empty(T87->T87_LOCTRB)
		aAdd(aLogErro,{"T87_LOCTRB","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
	Else
		If !(T87->T87_LOCTRB $ "0|1|2|")
			aAdd(aLogErro,{"T87_LOCTRB","000006","T87",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis."
		EndIf
	EndIf
	
	/***********************************
	********   localTrabInterm  ********
	***********************************/
	If !Empty(T87->T87_TPLOGR) .OR. !Empty(T87->T87_LOGRAD) .OR. !Empty(T87->T87_NRLOG ) .OR. !Empty(T87->T87_COMLOG) .OR. !Empty(T87->T87_BAIRRO) .OR.;
			!Empty(T87->T87_CEP) .OR. !Empty(T87->T87_MUN) .OR. !Empty(T87->T87_UF)
	 	
	 	//tpLograd
		If Empty(T87->T87_TPLOGR)
			aAdd(aLogErro,{"T87_TPLOGR","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C06", T87->T87_TPLOGR, 3, , @aLogErro, /*Data validacao periodo*/, { "T87", "T87_TPLOGR", nRecno } )
		EndIf
	    
		//dscLograd
		If Empty(T87->T87_LOGRAD)
			aAdd(aLogErro,{"T87_LOGRAD","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
	    
		//nrLograd
		If Empty(T87->T87_NRLOG)
			aAdd(aLogErro,{"T87_NRLOG","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		EndIf
	    
		//complem --> Sem validação
	    
	   	//bairro --> Sem validação
	    
		//cep
		If Empty(T87->T87_CEP)
			aAdd(aLogErro,{"T87_CEP","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		Else
			If !isNumeric(T87->T87_CEP)
				aAdd(aLogErro,{"T87_CEP","001088","T87",nRecno}) //STR1088 - "O CEP deve ser preenchido apenas com números."
			EndIf
		EndIf
	    
	 	//codMunic
		If Empty(T87->T87_MUN)
			aAdd(aLogErro,{"T87_MUN","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C07", T87->T87_MUN, 3, , @aLogErro, /*Data validacao periodo*/, { "T87", "T87_MUN", nRecno } )
		EndIf
	    
	   //uf
		If Empty(T87->T87_UF)
			aAdd(aLogErro,{"T87_UF","000010","T87",nRecno}) //STR0010 - Campo Inconsistente ou Vazio
		Else
			xValRegTab( "C09", T87->T87_UF, 3, , @aLogErro, /*Data validacao periodo*/, { "T87", "T87_UF", nRecno } )
		EndIf
	     
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	If RecLock("T87",.F.)
		T87->T87_STATUS := cStatus
		T87->(MsUnlock())
	EndIf

EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@author denis.oliveira
@since 29/06/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as character
Local cProtocolo 	as character
Local cVersao    	as character
Local cChvRegAnt 	as character
Local cEvento	 	as character

Local nOperation	as numeric
Local nlI, nlY   	as numeric

Local aGrava     	as array
Local oModelT87  	as object

Default oModel	:= Nil
Default nRecno	:= 0
Default lRotExc	:= .F.

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""

nOperation	:= oModel:GetOperation()
nlI			:= 0
nlY   		:= 0

aGrava    	:= {}
oModelT87 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("T87")->( DBGoTo( nRecno ) )

	oModelT87	:= oModel:GetModel( 'MODEL_T87' )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt   	:= oModelT87:GetValue( "T87_VERSAO" )
	cProtocolo	:= oModelT87:GetValue( "T87_PROTUL" )
	cEvento	:= oModelT87:GetValue( "T87_EVENTO" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento eu gravo as informacoes que foram carregadas       ³
	//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
	//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
	//³nao devem ser consideradas neste momento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelT87:aDataModel[ nlI ] )
			Aadd( aGrava, { oModelT87:aDataModel[ nlI, nlY, 1 ], oModelT87:aDataModel[ nlI, nlY, 2 ] } )
		Next
	Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seto o campo como Inativo e gravo a versao do novo registro³
	//³no registro anterior                                       ³
	//|                                                           |
	//|ATENCAO -> A alteracao destes campos deve sempre estar     |
	//|abaixo do Loop do For, pois devem substituir as informacoes|
	//|que foram armazenadas no Loop acima                        |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FAltRegAnt( 'T87', '2' )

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
		oModel:LoadValue( 'MODEL_T87', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
	oModel:LoadValue( 'MODEL_T87', 'T87_VERSAO', cVersao )
	oModel:LoadValue( 'MODEL_T87', 'T87_VERANT', cVerAnt )
	oModel:LoadValue( 'MODEL_T87', 'T87_PROTPN', cProtocolo )
	oModel:LoadValue( 'MODEL_T87', 'T87_PROTUL', "" )

	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T87", "T87_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T87", "T87_ATIVO" , "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T87', 'T87' )	
	EndIf

	FwFormCommit( oModel )	
	TAFAltStat( 'T87',"6" )

End Transaction

Return ( .T. )
