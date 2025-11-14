#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA423.CH'
#DEFINE CRLF Chr(13)+Chr(10)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA423
Informações das contribuições sociais por trabalhador - S-5001

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA423()

Local oBrw := FwMBrowse():New()

//Função que indica se o ambiente é válido para o eSocial 2.3
If TafAtualizado()
	oBrw:SetDescription(STR0001)  //"Informações das contribuições sociais por trabalhador"
	oBrw:SetAlias( 'T2M')
	oBrw:SetMenuDef( 'TAFA423' )

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T2M","TAFA423","S-5001"))
	Else
		oBrw:SetFilterDefault( "T2M_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	EndIf

	oBrw:AddLegend( "T2M_EVENTO == 'I' ", "GREEN"  , STR0025 ) //"Registro Incluído"
	oBrw:AddLegend( "T2M_EVENTO == 'A' ", "YELLOW" , STR0026 ) //"Registro Alterado"	
	oBrw:AddLegend( "T2M_EVENTO == 'E' ", "RED"    , STR0027 ) //"Registro Excluído"
	
	oBrw:Activate()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()

Local aRotina as array
Local aFuncao	as array

aRotina := {}
aFuncao := {}

Aadd( aFuncao, { "" , "TAF423Xml" , "1" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T2M' , 'TAFA423' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'T2M', 'S-5001' , 'evtBasesTrab' , 'TAF423Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T2M' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA423' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA423" , , aFuncao)
	
	nPosDel	:=	aScan( aRotina , { | aX | AllTrim( aX[ 1 ] ) == "Exibir Histórico de Alterações" } )
	If nPosDel > 0
		aDel( aRotina , nPosDel )
		aSize( aRotina , Len( aRotina ) - 1 )
	EndIf
			
EndIf      
                                                           
Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	

Local oStruT2M as object
Local oStruT2N as object
Local oStruT2O as object
Local oStruT2P as object
Local oStruT2Q as object
Local oStruT2R as object
Local oStruT2S as object
Local oModel   as object

oStruT2M := FWFormStruct( 1, 'T2M' )
oStruT2N := FWFormStruct( 1, 'T2N' )
oStruT2O := FWFormStruct( 1, 'T2O' )
oStruT2P := FWFormStruct( 1, 'T2P' )
oStruT2Q := FWFormStruct( 1, 'T2Q' )
oStruT2R := FWFormStruct( 1, 'T2R' )
oStruT2S := FWFormStruct( 1, 'T2S' )
oModel   := MPFormModel():New('TAFA423',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT2M:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT2N:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
	oStruT2O:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 
	oStruT2P:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 
	oStruT2Q:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 
	oStruT2R:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 
	oStruT2S:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_T2M', /*cOwner*/, oStruT2M)

// PROCESSOS JUDICIAIS DO TRABALHADOR
oModel:AddGrid("MODEL_T2N","MODEL_T2M",oStruT2N)
oModel:GetModel("MODEL_T2N"):SetOptional(.T.)
oModel:GetModel("MODEL_T2N"):SetUniqueLine({"T2N_IDPROC"})
oModel:GetModel('MODEL_T2N'):SetMaxLine(99)

// CÁLCULO DA CONTRIBUIÇÃO PREV. DO SEGURADO
oModel:AddGrid("MODEL_T2O","MODEL_T2M",oStruT2O)
oModel:GetModel("MODEL_T2O"):SetOptional(.T.)
oModel:GetModel("MODEL_T2O"):SetUniqueLine({"T2O_IDCODR"})
oModel:GetModel('MODEL_T2O'):SetMaxLine(9)

// IDENTIFICAÇÃO DO ESTABELECIMENTO
oModel:AddGrid("MODEL_T2P","MODEL_T2M",oStruT2P)
oModel:GetModel("MODEL_T2P"):SetOptional(.T.)
oModel:GetModel("MODEL_T2P"):SetUniqueLine({"T2P_ESTABE","T2P_LOTACA"})
oModel:GetModel('MODEL_T2P'):SetMaxLine(99)

// INFORMAÇÕES DA CATEG. DO TRABALHADOR E TIPO DE INCIDÊNCIA
oModel:AddGrid("MODEL_T2Q","MODEL_T2P",oStruT2Q)        
oModel:GetModel("MODEL_T2Q"):SetOptional(.T.)
oModel:GetModel("MODEL_T2Q"):SetUniqueLine({"T2Q_MATRIC","T2Q_CODCAT"})
oModel:GetModel('MODEL_T2Q'):SetMaxLine(10)

// INFORMAÇÂO DE BASE DE CÁLCULO CONTRIBUIÇÃO SOCIAL
oModel:AddGrid("MODEL_T2R","MODEL_T2Q",oStruT2R)
oModel:GetModel("MODEL_T2R"):SetOptional(.T.)
oModel:GetModel("MODEL_T2R"):SetUniqueLine( {"T2R_INDDEC","T2R_TPVLR"} )
oModel:GetModel('MODEL_T2R'):SetMaxLine(99)

// CÁLCULO DAS CONTRIBUIÇÕES SOCIAIS
oModel:AddGrid("MODEL_T2S","MODEL_T2Q",oStruT2S)
oModel:GetModel("MODEL_T2S"):SetOptional(.T.)
oModel:GetModel("MODEL_T2S"):SetUniqueLine({"T2S_IDCODR"})
oModel:GetModel('MODEL_T2S'):SetMaxLine(2)

// RELATIONS 
oModel:SetRelation("MODEL_T2N", {{"T2N_FILIAL","xFilial('T2N')"}, {"T2N_ID","T2M_ID"}, {"T2N_VERSAO","T2M_VERSAO"} },T2N->(IndexKey(1)) )

oModel:SetRelation("MODEL_T2O", {{"T2O_FILIAL","xFilial('T2O')"}, {"T2O_ID","T2M_ID"}, {"T2O_VERSAO","T2M_VERSAO"} },T2O->(IndexKey(1)) )
oModel:SetRelation("MODEL_T2P", {{"T2P_FILIAL","xFilial('T2P')"}, {"T2P_ID","T2M_ID"}, {"T2P_VERSAO","T2M_VERSAO"} },T2P->(IndexKey(1)) )

oModel:SetRelation("MODEL_T2Q", {{"T2Q_FILIAL","xFilial('T2Q')"}, {"T2Q_ID","T2M_ID"}, {"T2Q_VERSAO","T2M_VERSAO"}, {"T2Q_ESTABE","T2P_ESTABE"}, {"T2Q_LOTACA","T2P_LOTACA"}},T2Q->(IndexKey(1)) )

oModel:SetRelation("MODEL_T2R", {{"T2R_FILIAL","xFilial('T2R')"}, {"T2R_ID","T2M_ID"}, {"T2R_VERSAO","T2M_VERSAO"}, {"T2R_ESTABE","T2P_ESTABE"}, {"T2R_LOTACA","T2P_LOTACA"}, {"T2R_MATRIC","T2Q_MATRIC"},{"T2R_CODCAT","T2Q_CODCAT"} },T2R->(IndexKey(1)) )
oModel:SetRelation("MODEL_T2S", {{"T2S_FILIAL","xFilial('T2S')"}, {"T2S_ID","T2M_ID"}, {"T2S_VERSAO","T2M_VERSAO"}, {"T2S_ESTABE","T2P_ESTABE"}, {"T2S_LOTACA","T2P_LOTACA"}, {"T2S_MATRIC","T2Q_MATRIC"},{"T2S_CODCAT","T2Q_CODCAT"} },T2S->(IndexKey(1)) )                                                                                                                                                                               

oModel:GetModel('MODEL_T2M'):SetPrimaryKey({'T2M_INDAPU', 'T2M_PERAPU', 'T2M_CPFTRB'})

Return oModel             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oStruT2Ma as object
Local oStruT2Mb as object
Local oStruT2Mc	as object
Local oModel	as object
Local oStruT2M 	as object
Local oStruT2N 	as object
Local oStruT2O 	as object
Local oStruT2P 	as object
Local oStruT2Q 	as object
Local oStruT2R 	as object
Local oStruT2S 	as object
Local oView		as object
Local cCmpFil	as char

oStruT2Ma 	:= Nil
oStruT2Mb 	:= Nil
oStruT2Mc	:= Nil
oModel		:= FWLoadModel( 'TAFA423' )
oStruT2N 	:= FWFormStruct( 2, 'T2N' )
oStruT2O 	:= FWFormStruct( 2, 'T2O' )
oStruT2P 	:= FWFormStruct( 2, 'T2P' )
oStruT2Q 	:= FWFormStruct( 2, 'T2Q' )
oStruT2R 	:= FWFormStruct( 2, 'T2R' )
oStruT2S 	:= FWFormStruct( 2, 'T2S' )
oView		:= FWFormView():New()
cCmpFil	:= ''

oView:SetModel( oModel )
oView:SetContinuousForm(.T.)

// Campos do folder Identificação do Evento
cCmpFil := 'T2M_ID|T2M_NRRECI|T2M_INDAPU|T2M_PERAPU|'
oStruT2Ma := FwFormStruct( 2, 'T2M', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder Trabalhador
cCmpFil := 'T2M_CPFTRB|'
oStruT2Mb := FwFormStruct( 2, 'T2M', {|x| AllTrim( x ) + "|" $ cCmpFil } )

// Campos do folder do número do ultimo protocolo
cCmpFil := 'T2M_PROTUL|
oStruT2Mc := FwFormStruct( 2, 'T2M', {|x| AllTrim( x ) + "|" $ cCmpFil } )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT2Mc,"T2M")
EndIf

/*--------------------------------------------------------------------------------------------
									Esrutura da View
---------------------------------------------------------------------------------------------*/
oView:AddField( 'VIEW_T2Ma', oStruT2Ma, 'MODEL_T2M' )
oView:EnableTitleView( 'VIEW_T2Ma', STR0017 ) //Identificação do Evento

oView:AddField( 'VIEW_T2Mb', oStruT2Mb, 'MODEL_T2M' )
oView:EnableTitleView( 'VIEW_T2Mb', STR0018 ) //Trabalhador 

oView:AddField( 'VIEW_T2Mc', oStruT2Mc, 'MODEL_T2M' )

If FindFunction("TafNmFolder")
	oView:EnableTitleView( 'VIEW_T2Mc', TafNmFolder("recibo",1) ) // "Recibo da última Transmissão"
Else
	oView:EnableTitleView( 'VIEW_T2Mc', STR0008 ) //Protocolo da última Transmissão
EndIf 

oView:AddGrid("VIEW_T2N",oStruT2N,"MODEL_T2N")
oView:EnableTitleView("VIEW_T2N",STR0002) //Processos Judiciais do Trabalhador

oView:AddGrid("VIEW_T2O",oStruT2O,"MODEL_T2O")
oView:EnableTitleView("VIEW_T2O",STR0003) //Cálculo da Contribuição Prev. do Segurado

oView:AddGrid("VIEW_T2P",oStruT2P,"MODEL_T2P")
oView:EnableTitleView("VIEW_T2P",STR0004) //Identificação do Estabelecimento

oView:AddGrid("VIEW_T2Q",oStruT2Q,"MODEL_T2Q")
oView:EnableTitleView("VIEW_T2Q",STR0019)  //Inf. Categ. do Trab. e Tipos de Incidências

oView:AddGrid("VIEW_T2R",oStruT2R,"MODEL_T2R")
oView:EnableTitleView("VIEW_T2R",STR0022)  //Bases de Cálculo, Descontos e Deduções de Contribuição Social

oView:AddGrid("VIEW_T2S",oStruT2S,"MODEL_T2S")
oView:EnableTitleView("VIEW_T2S",STR0023) // Cálculo das Contribuições Sociais Devidas a Outras Entidades e Fundos.


/*-----------------------------------------------------------------------------------
								Estrutura do Folder
-------------------------------------------------------------------------------------*/
oView:CreateHorizontalBox( 'PAINEL_SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL_SUPERIOR' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA01', STR0009 )   //"Informações da Contribuições Sociais"
oView:CreateHorizontalBox( 'T2Ma'	,  012,,, 'FOLDER_SUPERIOR', 'ABA01' )

If FindFunction("TafNmFolder")
	oView:AddSheet('FOLDER_SUPERIOR' ,"ABA02", TafNmFolder("recibo") )   //"Numero do Recibo"
Else
	oView:AddSheet( 'FOLDER_SUPERIOR','ABA02', STR0010 )   //"Protocolo de Transmissão"
EndIf

oView:CreateHorizontalBox( 'PAINEL_PRINCIPAL', 	088,,, 'FOLDER_SUPERIOR', 'ABA01' )
oView:CreateHorizontalBox( 'T2Mc', 				100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:CreateFolder( 'FOLDER_PRINCIPAL', 'PAINEL_PRINCIPAL' )

oView:AddSheet( 'FOLDER_PRINCIPAL', 'ABA01', STR0015 ) //"Identificação do Trabalhador"
oView:AddSheet( 'FOLDER_PRINCIPAL', 'ABA02', STR0012 ) //"Inf. Cálculo da Contribuição Prev." 
oView:AddSheet( 'FOLDER_PRINCIPAL', 'ABA03', STR0024 ) //"Inf. Bases e Valores das Contribuições Sociais"

oView:CreateHorizontalBox( 'T2Mb'					,  012,,, 'FOLDER_PRINCIPAL', 'ABA01' )
oView:CreateHorizontalBox( 'T2N'					,  088,,, 'FOLDER_PRINCIPAL', 'ABA01' )

oView:CreateHorizontalBox( 'T2O'					,  100,,, 'FOLDER_PRINCIPAL', 'ABA02' )

oView:CreateHorizontalBox( 'T2P'					,  025,,, 'FOLDER_PRINCIPAL', 'ABA03' )
oView:CreateHorizontalBox( 'T2Q'					,  025,,, 'FOLDER_PRINCIPAL', 'ABA03' )
oView:CreateHorizontalBox( 'PANINEL_INFO_CALC'	,  050,,, 'FOLDER_PRINCIPAL', 'ABA03' )

oView:CreateFolder( 'FOLDER_INFO_CALC', 'PANINEL_INFO_CALC' )

oView:AddSheet( 'FOLDER_INFO_CALC', 'ABA01', STR0021 )   //Inf. de Base de Cálculo Contrib. Social
oView:AddSheet( 'FOLDER_INFO_CALC', 'ABA02', STR0007 )   //Cálculo das Contribuições Sociais 

oView:CreateHorizontalBox( 'T2R'	,  100,,, 'FOLDER_INFO_CALC', 'ABA01' )
oView:CreateHorizontalBox( 'T2S'	,  100,,, 'FOLDER_INFO_CALC', 'ABA02' )

oView:SetOwnerView('VIEW_T2Ma'	, 'T2Ma')
oView:SetOwnerView('VIEW_T2Mb'	, 'T2Mb')
oView:SetOwnerView('VIEW_T2Mc'	, 'T2Mc')
oView:SetOwnerView("VIEW_T2N"	, "T2N")
oView:SetOwnerView("VIEW_T2O"	, "T2O")
oView:SetOwnerView("VIEW_T2P"	, "T2P")
oView:SetOwnerView("VIEW_T2S"	, "T2S")
oView:SetOwnerView("VIEW_T2Q"	, "T2Q")
oView:SetOwnerView("VIEW_T2R"	, "T2R")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT2Ma, 'T2M')
	xFunRmFStr(@oStruT2Mb, 'T2M')
	xFunRmFStr(@oStruT2Mc, 'T2M')	
	oStruT2N:RemoveField('T2N_IDSUSP')
EndIf

Return oView
///-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@author Daniel Schmidt
@since 29/05/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel as object)

Local nOperation 	as numeric
Local lRetorno		as logical 

lRetorno	  	:= .T. 
nOperation    	:= oModel:GetOperation()


Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_T2M', 'T2M_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE
		TAFAltStat( 'T2M', " " ) 
		FwFormCommit( oModel )				
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		oModel:DeActivate()
		oModel:SetOperation( 5 ) 	
		oModel:Activate()

		FwFormCommit( oModel )
	EndIf
End Transaction      	
		
If !lRetorno 
	// Define a mensagem de erro que será exibida após o Return do SaveModel
	TAFMsgDel(oModel,.T.)
EndIf


Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF423Grv    

Funcao de gravacao para atender o registro S-5001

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

@author Daniel Schmidt
@since 29/05/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF423Grv( cLayout as char, nOpc as numeric, cFilEv as char, oXML as object)

Local cCmpsNoUpd	as char
Local cCabec		as char
Local cIdFunc		as char
Local cIdProc		as char
Local cInconMsg		as char
Local cString		as char
Local cTpInsc  		as char
Local cNrInsc  		as char			
Local cIdEstab 		as char
Local nI			as numeric
Local nJ			as numeric
Local nlA			as numeric
Local nSeqErrGrv	as numeric
Local lRet			as logical
Local oModel		as object
Local aIncons		as array
Local aRules		as array
Local aChave		as array

cCmpsNoUpd 		:= "|T2M_FILIAL|T2M_ID|T2M_VERSAO|T2M_PROTUL|T2M_EVENTO|T2M_STATUS|T2M_ATIVO|"
cInconMsg		:= ""
cCabec 	  		:= "/eSocial/evtBasesTrab/"
cIdFunc     	:= ""
cIdProc			:= ""
cMensagem		:= ""
cString			:= ""
cTpInsc  		:= ""
cNrInsc  		:= ""			
cIdEstab 		:= ""
cEnter	  		:= Chr(13) + Chr(10)
nSeqErrGrv		:= 0
nI          	:= 0
nJ				:= 0
nlA				:= 0
lRet       		:= .F.
aIncons    	 	:= {}
aRules      	:= {}
aChave     		:= {}
oModel      	:= Nil

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados    := {}

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

cPeriodo  := FTafGetVal(  cCabec + "ideEvento/perApur", "C", .F., @aIncons, .F. )
  
Aadd( aChave, { "C", "T2M_INDAPU", cCabec + "ideEvento/indApuracao"							  , .F. } )

If At("-", cPeriodo) > 0
	Aadd( aChave, {"C", "T2M_PERAPU", StrTran(cPeriodo, "-", "" ),.T.} )
Else
	Aadd( aChave, {"C", "T2M_PERAPU", cPeriodo  , .T.} ) 
EndIf

Aadd( aChave, { "C", "T2M_CPFTRB", FTafGetVal(cCabec + "ideTrabalhador/cpfTrab", "C", .F.,, .F. ), .T. } )
	
Begin Transaction
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'T2M', 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA423', cCmpsNoUpd )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF423Rul()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5

			oModel:LoadValue( "MODEL_T2M", "T2M_FILIAL", T2M->T2M_FILIAL )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 to Len( aRules )
			 	oModel:LoadValue( "MODEL_T2M", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
			Next nI
			
			/*----------------------------------------
			T2N - Informações sobre processos judiciais do trabalhador
			------------------------------------------*/
							
			nT2N := 1
			cT2NPath := cCabec + "ideTrabalhador/procJudTrab[" + CVALTOCHAR(nT2N) + "]"
							
			If nOpc == 4 .And. oDados:XPathHasNode( cT2NPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_T2N' ):Length()
					oModel:GetModel( 'MODEL_T2N' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T2N' ):DeleteLine()
				Next nJ
			EndIf
		
			nT2N := 1
			While oDados:XPathHasNode(cT2NPath)
						
				oModel:GetModel( 'MODEL_T2N' ):LVALID	:= .T.					
		       
				If nOpc == 4 .Or. nT2N > 1
					oModel:GetModel( 'MODEL_T2N' ):AddLine()
			    EndIf			
								
				//oModel:LoadValue( "MODEL_T2N", "T2N_IDPROC",  FGetIdInt( "", "nrProcJud",, cCabec + "ideTrabalhador/procJudTrab[" + CVALTOCHAR(nT2N) + "]/nrProcJud",,,@cInconMsg, @nSeqErrGrv))
				//oModel:LoadValue( "MODEL_T2N", "T2N_CODSUS", FTafGetVal( cCabec + "ideTrabalhador/procJudTrab[" + CVALTOCHAR(nT2N) + "]/codSusp" , "C", .F., @aIncons, .F.) )
				
				If oDados:XPathHasNode(cT2NPath)
					cIdProc := FGetIdInt( "nrProcJ", , cT2NPath + "/nrProcJud",,,,@cInconMsg, @nSeqErrGrv)
					oModel:LoadValue("MODEL_T2N", "T2N_IDPROC", cIdProc )												
				EndIf
				
				If !Empty(cIdProc)
					If oDados:XPathHasNode(cT2NPath + "/codSusp" )
						oModel:LoadValue("MODEL_T2N", "T2N_IDSUSP", FGetIdInt( "codSusp","",FTafGetVal( cT2NPath + "/codSusp", "C", .F., @aIncons, .F. ),cIdProc,.F.,,@cInconMsg, @nSeqErrGrv) )							
					EndIf
				EndIf
				
								
				nT2N++
				cT2NPath := cCabec + "ideTrabalhador/procJudTrab[" + CVALTOCHAR(nT2N) + "]"
			EndDo
			
			/*----------------------------------------
			T2O - Cálculo da contribuição previdenciária do segurado
			------------------------------------------*/
							
			nT2O := 1
			cT2OPath := cCabec + "infoCpCalc[" + CVALTOCHAR(nT2O) + "]"
							
			If nOpc == 4 .And. oDados:XPathHasNode( cT2OPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_T2O' ):Length()
					oModel:GetModel( 'MODEL_T2O' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T2O' ):DeleteLine()
				Next nJ
			EndIf
		
			nT2O := 1
			While oDados:XPathHasNode(cT2OPath)
						
				oModel:GetModel( 'MODEL_T2O' ):LVALID	:= .T.					
		       
				If nOpc == 4 .Or. nT2O > 1
					oModel:GetModel( 'MODEL_T2O' ):AddLine()
			    EndIf			

			    oModel:LoadValue( "MODEL_T2O", "T2O_IDCODR", FGetIdInt( "tpCR", "", cT2OPath + "/tpCR",,,,@cInconMsg, @nSeqErrGrv)	)																																																						
				oModel:LoadValue( "MODEL_T2O", "T2O_VRCPSE", FTafGetVal( cT2OPath + "/vrCpSeg"        , "N", .F., @aIncons, .T. )	)
				oModel:LoadValue( "MODEL_T2O", "T2O_VRDESC", FTafGetVal( cT2OPath + "/vrDescSeg"      , "N", .F., @aIncons, .T. ) 	)
				
				nT2O++
				cT2OPath := cCabec + "infoCpCalc[" + CVALTOCHAR(nT2O) + "]"
			EndDo


			/*----------------------------------------
			T2P - Identificação do Estabelecimento ou Obra de Construção Civil e da Lotação Tributária.
			------------------------------------------*/

			nT2P := 1
			cT2PPath := cCabec + "infoCp/ideEstabLot[" + CVALTOCHAR(nT2P) + "]"
							
			If nOpc == 4 .And. oDados:XPathHasNode( cT2PPath )
				For nJ := 1 to oModel:GetModel( 'MODEL_T2P' ):Length()
					oModel:GetModel( 'MODEL_T2P' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T2P' ):DeleteLine()
				Next nJ
			EndIf
		
			nT2P := 1
			While oDados:XPathHasNode(cT2PPath)
						
				oModel:GetModel( 'MODEL_T2P' ):LVALID	:= .T.					
		       
				If nOpc == 4 .Or. nT2P > 1
					oModel:GetModel( 'MODEL_T2P' ):AddLine()
			    EndIf	
			    
			    cTpInsc  := FTafGetVal(cT2PPath + "/tpInsc", "C", .F.,, .F. )
				cNrInsc  := FTafGetVal(cT2PPath + "/nrInsc", "C", .F.,, .F. )
				
				If Len(cNrInsc) < 14
					cNrInsc := '0' + cNrInsc
				EndIf
				
				cIdEstab :=	Posicione("C92", 6, xFilial("C92") + cTpInsc + Padr( cNrInsc, TamSx3("C92_NRINSC")[1] ) + "1","C92_ID")				
				
				oModel:LoadValue( "MODEL_T2P", "T2P_ESTABE", cIdEstab	)	
				oModel:LoadValue( "MODEL_T2P", "T2P_LOTACA", FGetIdInt( "codLotacao",		"", cT2PPath + "/codLotacao",,,,@cInconMsg, @nSeqErrGrv)	)	
														
				/*----------------------------------------
				T2Q - Informações relativas à matrícula e categoria do trabalhador e tipos de incidências.
				------------------------------------------*/
				
				nT2Q := 1
				cT2QPath := cT2PPath + "/infoCategIncid[" + CVALTOCHAR(nT2Q) + "]"
								
				If nOpc == 4 .And. oDados:XPathHasNode( cT2QPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_T2Q' ):Length()
						oModel:GetModel( 'MODEL_T2Q' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_T2Q' ):DeleteLine()
					Next nJ
				EndIf
			
				nT2Q := 1
				While oDados:XPathHasNode(cT2QPath)
							
					oModel:GetModel( 'MODEL_T2Q' ):LVALID	:= .T.					
			       
					If nOpc == 4 .Or. nT2Q > 1
						oModel:GetModel( 'MODEL_T2Q' ):AddLine()
				    EndIf			
									
					oModel:LoadValue( "MODEL_T2Q", "T2Q_MATRIC"	, FTafGetVal( cT2QPath + "/matricula"	, "C", .F., @aIncons, .T.))																		
					oModel:LoadValue( "MODEL_T2Q", "T2Q_CODCAT" , FGetIdInt( "codCateg", "", cT2QPath + "/codCateg",,,,@cInconMsg, @nSeqErrGrv))
					
					if oDados:XPathHasNode( cT2QPath + "/indSimples" )
					oModel:LoadValue( "MODEL_T2Q", "T2Q_INDCON"	, FTafGetVal( cT2QPath + "/indSimples"	, "C", .F., @aIncons, .T.))
					endif

					/*----------------------------------------
					T2R - Informações sobre bases de cálculo, descontos e deduções de contribuições
					------------------------------------------*/

					nT2R := 1
					cT2RPath := cT2QPath + "/infoBaseCS[" + CVALTOCHAR(nT2R) + "]"
									
					If nOpc == 4 .And. oDados:XPathHasNode( cT2RPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_T2R' ):Length()
							oModel:GetModel( 'MODEL_T2R' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_T2R' ):DeleteLine()
						Next nJ
					EndIf
				
					nT2R := 1
					While oDados:XPathHasNode(cT2RPath)
								
						oModel:GetModel( 'MODEL_T2R' ):LVALID	:= .T.					
				       
						If nOpc == 4 .Or. nT2R > 1
							oModel:GetModel( 'MODEL_T2R' ):AddLine()
					    EndIf			

						oModel:LoadValue( "MODEL_T2R", "T2R_INDDEC",	FTafGetVal( cT2RPath + "/ind13"	, "C", .F.	, @aIncons, .T.))
						oModel:LoadValue( "MODEL_T2R", "T2R_TPVLR",		FGetIdInt( "", "tpValor", "" , cT2RPath + "/tpValor" ,,,@cInconMsg, @nSeqErrGrv))
						oModel:LoadValue( "MODEL_T2R", "T2R_VALOR", 	FTafGetVal( cT2RPath + "/valor"	, "N", .F.	, @aIncons, .T.))

						nT2R++
						cT2RPath := cT2QPath + "/infoBaseCS[" + CVALTOCHAR(nT2R) + "]"
					EndDo


					/*----------------------------------------
					T2S - Cálculo das contribuições sociais devidas a Outras Entidades e Fundos.
					------------------------------------------*/
					nT2S := 1
					cT2SPath := cT2QPath + "/calcTerc[" + CVALTOCHAR(nT2S) + "]"
										
					If nOpc == 4 .And. oDados:XPathHasNode( cT2SPath )
						For nJ := 1 to oModel:GetModel( 'MODEL_T2S' ):Length()
							oModel:GetModel( 'MODEL_T2S' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_T2S' ):DeleteLine()
						Next nJ
					EndIf
					
					nT2S := 1
					While oDados:XPathHasNode(cT2SPath)
									
						oModel:GetModel( 'MODEL_T2S' ):LVALID	:= .T.					
					       
						If nOpc == 4 .Or. nT2S > 1
							oModel:GetModel( 'MODEL_T2S' ):AddLine()
					    EndIf			
							
						oModel:LoadValue( "MODEL_T2S", "T2S_IDCODR",	FGetIdInt( "tpCR", "", cT2SPath + "/tpCR",,,,@cInconMsg, @nSeqErrGrv)	)				
						oModel:LoadValue( "MODEL_T2S", "T2S_VLRCON",	FTafGetVal( cT2SPath + "/vrCsSegTerc"        	 , "N", .F., @aIncons, .T. ))																				
						oModel:LoadValue( "MODEL_T2S", "T2S_VLRDES", 	FTafGetVal( cT2SPath + "/vrDescTerc"   			 , "N", .F., @aIncons, .T. ))
							
						nT2S++
						cT2SPath := cT2QPath + "/calcTerc[" + CVALTOCHAR(nT2S) + "]"
					EndDo

					nT2Q++
					cT2QPath := cT2PPath + "/infoCategIncid[" + CVALTOCHAR(nT2Q) + "]"
				EndDo
				
				nT2P++
				cT2PPath := cCabec + "infoCp/ideEstabLot[" + CVALTOCHAR(nT2P) + "]"
			EndDo
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetiva a operacao desejada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(cInconMsg)
			If TafFormCommit( oModel )
				Aadd(aIncons, "ERRO19")
				cString += "- Totalizador aIncons ERRO19 - " + CRLF
				conout( "- totalizador aIncons ERRO19 -" )

				for nlA := 1 to Len( aIncons )
					if len( aIncons[nlA] ) >= 1
						cString += "- Totalizador aIncons  - " + aIncons[nlA] + CRLF
						conout( "- totalizador aIncons - " + aIncons[nlA] + " - " )
					endif
				next nlA
			Else
				lRet := .T.
			EndIf	 
		Else
			Aadd(aIncons, cInconMsg)
			cString += "| Totalizador aIncons | " + cInconMsg + CRLF
			conout( "| totalizador aIncons | " + cInconMsg )

			for nlA := 1 to Len( aIncons )
				if len( aIncons[nlA] ) >= 1
					cString += "| Totalizador aIncons | " + aIncons[nlA] + CRLF
					conout( "| totalizador aIncons | " + aIncons[nlA] + " | ")
				endif
			next nlA
		EndIf
		if !empty(cString)
			MakeDir( GetSrvProfString("rootpath","") + "\profile\" ) 
			MemoWrite(GetSrvProfString("rootpath","") + "\profile\" + "logtot-" + strtran(dtoc( date() ),"/","") + "-" + strtran(time(),":","") + ".txt", cString )
		endif
		oModel:DeActivate()
	Endif
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF423Rul

Regras para gravacao das informacoes do registro S-5001 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF423Rul()

Local aRull		as array
Local cCabec		as char
Local cIdFunc		as char
Local cPeriodo	as char

aRull		:= {}
cCabec 	:= "/eSocial/evtBasesTrab/"
cIdFunc	:= ""
cPeriodo 	:= FTafGetVal(cCabec + "ideEvento/perApur", "C", .F.,, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd( aRull, {"T2M_INDAPU",FTafGetVal(cCabec + "ideEvento/indApuracao", "C", .F.,, .F. ), "C", .T.} )

If At("-", cPeriodo) > 0
	Aadd( aRull, {"T2M_PERAPU", StrTran(cPeriodo, "-", "" ) ,"C",.T.} )	
Else
	Aadd( aRull, {"T2M_PERAPU", cPeriodo ,"C", .T.} )		
EndIf
Aadd( aRull, {"T2M_NRRECI",  FTafGetVal(cCabec + "ideEvento/nrRecArqBase", "C", .F.,, .F. ), "C", .T. } )
Aadd( aRull, {"T2M_CPFTRB",  FTafGetVal(cCabec + "ideTrabalhador/cpfTrab", "C", .F.,, .F. ), "C", .T. } )


Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF423Xml
Funcao de geracao do XML para atender o registro S-5001
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-5001

@author Daniel Schmidt
@since 29/05/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF423Xml(cAlias as char, nRecno as numeric, nOpc as numeric, lJob as logical)

Local cXml		 	as char
Local cLayout	 	as char
Local cReg		 	as char
Local cCodSusp	as char
Local aMensal	 	as array

cXml		 	:= ""
cLayout	 	:= "5001"
cReg		 	:= "BasesTrab"
cCodSusp		:= ""
aMensal	 	:= {}

Default cAlias := "T2M"
	
DBSelectArea("C1G")
C1G->(DbSetOrder(8))

DBSelectArea("T2N")  
T2N->( DbSetOrder( 1 ) )	   

DBSelectArea("T2O")  
T2O->( DbSetOrder( 1 ) )	   

DBSelectArea("T2Q")  
T2Q->( DbSetOrder( 1 ) )	   

DBSelectArea("T2P")  
T2P->( DbSetOrder( 1 ) )	   

DBSelectArea("T2R")  
T2R->( DbSetOrder( 1 ) )	   

DBSelectArea("T2S")  
T2S->( DbSetOrder( 1 ) )	   


AADD(aMensal,T2M->T2M_NRRECI) 
AADD(aMensal,T2M->T2M_INDAPU) 


If Len(Alltrim(T2M->T2M_PERAPU)) <= 4
	AADD(aMensal,T2M->T2M_PERAPU)  
Else
	AADD(aMensal,substr(T2M->T2M_PERAPU, 1, 4) + '-' + substr(T2M->T2M_PERAPU, 5, 2) )
EndIf   
	  

cXml +=	"<ideTrabalhador>"
cXml +=		xTafTag("cpfTrab",T2M->T2M_CPFTRB)

                      
If T2N->( MsSeek( xFilial("T2N")+T2M->(T2M_ID+T2M_VERSAO) ) )    				
	While !T2N->(Eof()) .And. AllTrim(T2N->(T2N_ID+T2N_VERSAO)) == AllTrim(T2M->(T2M_ID+T2M_VERSAO))	 
	
		cXml +=	"<procJudTrab>"
		

		C1G->(MsSeek(xFilial("C1G") + T2N->T2N_IDPROC + "1"))
		cXml +=		xTafTag("nrProcJud",C1G->C1G_NUMPRO)
	
		cCodSusp    := Posicione("T5L",1,xFilial("T5L")+T2N->T2N_IDSUSP,"T5L_CODSUS")
       If !Empty(cCodSusp) 
       	cXml += xTafTag("codSusp", Alltrim(cCodSusp)) 
       EndIf
       cXml +=	"</procJudTrab>"
		
							
		T2N->(DbSkip())
	EndDo
EndIf		

cXml +=	"</ideTrabalhador>"
                        
If T2O->( MsSeek( xFilial("T2O")+T2M->(T2M_ID+T2M_VERSAO) ) )    				
	While !T2O->(Eof()) .And. AllTrim(T2O->(T2O_ID+T2O_VERSAO)) == AllTrim(T2M->(T2M_ID+T2M_VERSAO))	
	 
		cXml +=	"<infoCpCalc>"
		cXml +=		xTafTag("tpCR",POSICIONE("C6R",3, xFilial("C6R")+T2O->T2O_IDCODR,"C6R_CODIGO"))
		cXml +=		xTafTag("vrCpSeg",T2O->T2O_VRCPSE)
		cXml +=		xTafTag("vrDescSeg",T2O->T2O_VRDESC)
		cXml +=	"</infoCpCalc>"
							
	T2O->(DbSkip())
	EndDo
EndIf	
	
cXml +=	"<infoCp>"

If T2P->( MsSeek( xFilial("T2P")+T2M->(T2M_ID+T2M_VERSAO) ) )    				
	While !T2P->(Eof()) .And. AllTrim(T2P->(T2P_ID+T2P_VERSAO)) == AllTrim(T2M->(T2M_ID+T2M_VERSAO))	

		cXml +=	"<ideEstabLot>"
		
		cXml +=		xTafTag("tpInsc",POSICIONE("C92",1, xFilial("C92")+T2P->T2P_ESTABE,"C92_TPINSC"))
		cXml +=		xTafTag("nrInsc",POSICIONE("C92",1, xFilial("C92")+T2P->T2P_ESTABE,"C92_NRINSC"))
		cXml +=		xTafTag("codLotacao",Posicione("C99",4,xFilial("C99") + T2P->T2P_LOTACA + '1',"C99_CODIGO"))

		If T2Q->( MsSeek( xFilial("T2Q")+T2P->( T2P_ID+T2P_VERSAO+T2P_ESTABE+T2P_LOTACA ) ) )    				
			While !T2Q->(Eof()) .And. AllTrim( T2Q->( T2Q_ID+T2Q_VERSAO+T2Q_ESTABE+T2Q_LOTACA ) ) == AllTrim( T2P->( T2P_ID+T2P_VERSAO+T2P_ESTABE+T2P_LOTACAO ) )	
		
				cXml +=	"<infoCategIncid>"
				cXml +=		xTafTag("matricula",T2Q->T2Q_MATRIC,,.T.)
				cXml += 		xTafTag("codCateg",POSICIONE("C87",1, xFilial("C87")+T2Q->T2Q_CODCAT,"C87_CODIGO"))
				cXml +=		xTafTag("indSimples",T2Q->T2Q_INDCON,,.T.)
				
				If T2R->( MsSeek( xFilial("T2R")+T2Q->(T2Q_ID+T2Q_VERSAO+T2Q_ESTABE+T2Q_LOTACA+T2Q_MATRIC+T2Q_CODCAT) ) )    				
					While !T2R->(Eof()) .And. AllTrim(T2R->(T2R_ID+T2R_VERSAO+T2R_ESTABE+T2R_LOTACA+T2R_MATRIC+T2R_CODCAT)) == AllTrim(T2Q->(T2Q_ID+T2Q_VERSAO+T2Q_ESTABE+T2Q_LOTACA+T2Q_MATRIC+T2Q_CODCAT))	
						
						cXml +=	"<infoBaseCS>"
						cXml +=		xTafTag("ind13",T2R->T2R_INDDEC)
						cXml +=		xTafTag("tpValor",POSICIONE("T2T",3, xFilial("T2T")+T2R->T2R_TPVLR,"T2T_CODIGO"))
						cXml +=		xTafTag("valor",T2R->T2R_VALOR )							
						cXml +=	"</infoBaseCS>"
			
						T2R->(DbSkip())
					EndDo
				EndIf
			
				If T2S->( MsSeek( xFilial("T2S")+T2Q->(T2Q_ID+T2Q_VERSAO+T2Q_ESTABE+T2Q_LOTACA+T2Q_MATRIC+T2Q_CODCAT) ) )    				
					While !T2S->(Eof()) .And. AllTrim(T2S->(T2S_ID+T2S_VERSAO+T2S_ESTABE+T2S_LOTACA+T2S_MATRIC+T2S_CODCAT)) == AllTrim(T2Q->(T2Q_ID+T2Q_VERSAO+T2Q_ESTABE+T2Q_LOTACA+T2Q_MATRIC+T2Q_CODCAT))	
				
						cXml +=	"<calcTerc>"
						cXml +=		xTafTag("tpCR",POSICIONE("C6R",3, xFilial("C6R")+T2S->T2S_IDCODR,"C6R_CODIGO"))
						cXml +=		xTafTag("vrCsSegTerc",T2S->T2S_VLRCON)
						cXml +=		xTafTag("vrDescTerc",T2S->T2S_VLRDES)
						cXml +=	"</calcTerc>"
				
						T2S->(DbSkip())
					EndDo
				EndIf
					
				cXml +=	"</infoCategIncid>"
				
				T2Q->(DbSkip())
			EndDo
		EndIf
		
		cXml +=	"</ideEstabLot>"

		T2P->(DbSkip())
	EndDo
EndIf

cXml +=	"</infoCp>"


C1G->(DbCloseArea())
T2N->(DbCloseArea())
T2O->(DbCloseArea())
T2P->(DbCloseArea())
T2Q->(DbCloseArea())
T2R->(DbCloseArea())
T2S->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T0G",cLayout,cReg,aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return( cXml )   
