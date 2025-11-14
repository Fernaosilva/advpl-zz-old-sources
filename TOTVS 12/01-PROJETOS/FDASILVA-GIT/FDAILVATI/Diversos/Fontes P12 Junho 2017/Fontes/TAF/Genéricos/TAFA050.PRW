#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA050.CH" 

//-------------------------------------------------------------------
/*{Protheus.doc} TAFA050    

Complemento do Cadastro de Estabelecimentos
Cadastro de Inscrição do Estabelecimento Substituto 

@author Marcio Nunes 
@since 16/07/2012
@version 1.0
*/
//-------------------------------------------------------------------
Function TAFA050( lLoad )

Private oBrw	as object

oBrw	:=	FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Complemento do Cadastro de Estabelecimentos
oBrw:SetAlias( "C1E" )
oBrw:SetMenuDef( "TAFA050" )
oBrw:SetFilterDefault( "C1E_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:AddLegend( "C1E_EVENTO == 'I' ", "GREEN", STR0013 ) //"Registro Incluído"
oBrw:AddLegend( "C1E_EVENTO == 'A' ", "YELLOW", STR0014 ) //"Registro Alterado"
oBrw:AddLegend( "C1E_EVENTO == 'E' ", "RED", STR0015 ) //"Registro Excluído"

oBrw:Activate()

Return()

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef                

Funcao generica MVC com as opcoes de menu

@author Marcio Nunes
@since 16/07/2012
@version 1.0
*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao	as array
Local aRotina	as array

aFuncao	:=	{}
aRotina	:=	{}

aFuncao := {	{ "", "TAF050Xml", "1" },;
				{ "", "Taf050Vld", "2" },;
				{ "", "xFunHisAlt( 'C1E', 'TAFA050' )", "3" },;
				{ "", "TAFXmlLote( 'C1E', 'S-1000', 'evtInfoEmpregador', 'TAF050Xml' )", "5" },;
				{ STR0030, "MsgRun( '" + STR0036 + "', '" + STR0030 + "', { || A050Am1x1() } )",, 3 } } //##"Processando..." ##"Amarração Automática 1 x 1"

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0031 Action "VIEWDEF.TAFA050" OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina := xFunMnuTAF( "TAFA050",, aFuncao )
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Marcio Nunes
@since 16/07/2012
@version 1.0
*/

//-------------------------------------------------------------------
Static Function ModelDef()  

Local oStruC1E	as object
Local oStruC1F	as object
Local oStruCR9	as object
Local oStruCRM	as object
Local oStruCUW	as object
Local oStruCZR	as object
Local oModel		as object

oStruC1E	:=	FWFormStruct( 1, "C1E" )
oStruC1F	:=	FWFormStruct( 1, "C1F" )
oStruCR9	:=	FWFormStruct( 1, "CR9" )
oStruCRM	:=	FWFormStruct( 1, "CRM" ) 
oStruCUW	:=	FWFormStruct( 1, "CUW" )
oStruCZR	:=	FWFormStruct( 1, "CZR" )

oModel		:=	MPFormModel():New( "TAFA050",, { |oModel| ValidModel( oModel ) }, { |oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC1E:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

//Campo é obrigatório porém na C1E não pode receber obrigatoriedade
If TAFColumnPos("C1E_ENTEDU")
	oStruC1E:SetProperty( "C1E_ENTEDU", MODEL_FIELD_OBRIGAT,.F.)
EndIf

oModel:AddFields( 'MODEL_C1E', /*cOwner*/, oStruC1E )
oModel:GetModel( 'MODEL_C1E' ):SetPrimaryKey( { "C1E_CODFIL" } )

oModel:AddGrid( 'MODEL_CR9', 'MODEL_C1E', oStruCR9 )
oModel:GetModel( 'MODEL_CR9' ):SetOptional( .T. )
oModel:GetModel( 'MODEL_CR9' ):SetUniqueLine( { 'CR9_CODFIL' } )

oModel:AddGrid( 'MODEL_C1F', 'MODEL_C1E', oStruC1F )
oModel:GetModel( 'MODEL_C1F' ):SetOptional( .T. )
oModel:GetModel( 'MODEL_C1F' ):SetUniqueLine( { 'C1F_UFST', 'C1F_IEST' , 'C1F_VALIDA' } )

oModel:AddGrid( 'MODEL_CUW', 'MODEL_C1E', oStruCUW )
oModel:GetModel( 'MODEL_CUW' ):SetOptional( .T. )
oModel:GetModel( 'MODEL_CUW' ):SetUniqueLine( { 'CUW_CODSCP' } )

oModel:AddGrid( 'MODEL_CZR', 'MODEL_C1E', oStruCZR )
oModel:GetModel( 'MODEL_CZR' ):SetOptional( .T. )
oModel:GetModel( 'MODEL_CZR' ):SetUniqueLine( { 'CZR_IDOBRI' } )

oModel:AddGrid( 'MODEL_CRM', 'MODEL_C1E', oStruCRM )
oModel:GetModel( 'MODEL_CRM' ):SetOptional( .T. )
oModel:GetModel( 'MODEL_CRM' ):SetUniqueLine( { 'CRM_CNPJ' } )

oModel:SetRelation( 'MODEL_C1F', { { 'C1F_FILIAL', 'xFilial( "C1F" )' }, { 'C1F_ID', "C1E_ID" }, { 'C1F_VERSAO', "C1E_VERSAO" }, { 'C1F_ATIVO', "C1E_ATIVO" } }, C1F->( IndexKey( 1 ) ) )
oModel:SetRelation( 'MODEL_CUW', { { 'CUW_FILIAL', 'xFilial( "CUW" )' }, { 'CUW_ID', "C1E_ID" }, { 'CUW_VERSAO', "C1E_VERSAO" }, { 'CUW_ATIVO', "C1E_ATIVO" } }, CUW->( IndexKey( 1 ) ) )
oModel:SetRelation( 'MODEL_CR9', { { 'CR9_FILIAL', 'xFilial( "CR9" )' }, { 'CR9_ID', "C1E_ID" }, { 'CR9_VERSAO', "C1E_VERSAO" }, { 'CR9_ATIVO', "C1E_ATIVO" } }, CR9->( IndexKey( 1 ) ) )
oModel:SetRelation( 'MODEL_CRM', { { 'CRM_FILIAL', 'xFilial( "CRM" )' }, { 'CRM_ID', "C1E_ID" }, { 'CRM_VERSAO', "C1E_VERSAO" } }, CRM->( IndexKey( 1 ) ) )
oModel:SetRelation( 'MODEL_CZR', { { 'CZR_FILIAL', 'xFilial( "CZR" )' }, { 'CZR_ID', "C1E_ID" }, { 'CZR_VERSAO', "C1E_VERSAO" }, { 'CZR_ATIVO', "C1E_ATIVO" } }, CZR->( IndexKey( 1 ) ) )

Return( oModel )

//-------------------------------------------------------------------
/* {Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Marcio Nunes
@since 16/07/2012
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel		as object
Local oStruC1E		as object
Local oStruC1F		as object
Local oStruC1Ea		as object
Local oStruC1Eb		as object
Local oStruC1Ed		as object
Local oStruC1Ee		as object
Local oStruC1Ef		as object
Local oStruC1Eg		as object
Local oStruCUW		as object
Local oStruCR9		as object
Local oStruCRM		as object
Local oStruCZR		as object
Local oView			as object
Local cCmpFil		as character
Local lFieldNrInsc	as logical

oModel		:=	FWLoadModel( "TAFA050" )
oStruC1E	:=	FWFormStruct( 2, "C1E" )
oStruC1F	:=	FWFormStruct( 2, "C1F" )
oStruC1Ea	:=	Nil
oStruC1Eb	:=	Nil
oStruC1Ec	:=	Nil
oStruC1Ed	:=	Nil
oStruC1Ee	:=	Nil
oStruC1Ef	:=	Nil
oStruC1Eg	:=	Nil
oStruCUW	:=	FWFormStruct( 2, "CUW" )
oStruCR9	:=	FWFormStruct( 2, "CR9" )
oStruCRM	:=	FWFormStruct( 2, "CRM" )
oStruCZR	:=	FWFormStruct( 2, "CZR" )
oView		:=	FWFormView():New()
cCmpFil		 :=	""
lFieldNrInsc := .F.

oStruC1E:RemoveField( "C1E_IDTENT" )
oStruCR9:RemoveField( "CR9_VERSAO" )
oStruCR9:RemoveField( "CR9_ATIVO" )
oStruC1F:RemoveField( "C1F_ATIVO" )
oStruCUW:RemoveField( "CUW_ATIVO" )
oStruCZR:RemoveField( "CZR_ID" )
oStruCZR:RemoveField( "CZR_IDOBRI" )
oStruCZR:RemoveField( "CZR_ATIVO" )

oView:SetModel( oModel )

cCmpFil := "C1E_ID|C1E_VERSAO|C1E_FILTAF|C1E_CODFIL|C1E_CODFEB|C1E_DTINI|C1E_DTFIN|C1E_NOME|C1E_CLAFIS|C1E_DCLAFI|C1E_NATJUR|C1E_DNATJU|C1E_INCOOP|C1E_INCONS|C1E_DESFOL|C1E_REGELT|C1E_ISEMUL|C1E_MTBRUB|C1E_INDETT|C1E_NRETT|C1E_CRT|C1E_VERANT|C1E_CDINAN|"

If TAFColumnPos( "C1E_MATRIZ" )
	cCmpFil += "C1E_MATRIZ|"
EndIf

//GetSx3Cache no campo C1E_NRINSC pois é um campo virtual, portanto não posso usar TAFColumnPos
If GetSx3Cache("C1E_NRINSC","X3_TAMANHO") <> Nil
	cCmpFil += "C1E_NRINSC|"
	lFieldNrInsc := .T.
EndIf

If TAFColumnPos( "C1E_ENTEDU" )
	cCmpFil += "C1E_ENTEDU|"
EndIf

If TAFColumnPos( "C1E_SEGMEN" )
	cCmpFil += "C1E_SEGMEN|"
EndIf

oStruC1Ea := FWFormStruct( 2, "C1E", { |x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações do Estabelecimento

If TAFColumnPos( "C1E_MATRIZ" )
	oStruC1Ea:SetProperty( "C1E_MATRIZ", MVC_VIEW_ORDEM, "06" )
EndIf

If lFieldNrInsc
	oStruC1Ea:SetProperty( "C1E_NRINSC", MVC_VIEW_ORDEM, "07" )
EndIf

cCmpFil := 'C1E_NOMCNT|C1E_CPFCNT|C1E_DDDFON|C1E_FONCNT|C1E_DDDCEL|C1E_CELCNT|C1E_EMAIL|'
oStruC1Eb := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Contato do Estabelecimento

cCmpFil := 'C1E_SIGMIN|C1E_NRCERT|C1E_DTEMCE|C1E_DTVCCE|C1E_NRPRRE|C1E_DTPRRE|C1E_DTDOU|C1E_PAGDOU|'
oStruC1Ed := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Dados de Isencao

cCmpFil := 'C1E_SIAFI|C1E_EFR|C1E_CPNJER|C1E_NMENTE|C1E_UF|C1E_DUF|C1E_CODMUN|C1E_DCODMU|C1E_RPPS|C1E_SUBTET|C1E_VLRSUB|'
oStruC1Eh := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações de Órgãos Públicos

cCmpFil := 'C1E_SITESP|C1E_SITPF|'
oStruC1Ee := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações Complementares


cCmpFil := 'C1E_PROTUL|'
oStruC1Eg := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Protocolo de Transmissão

oView:AddField( 'VIEW_C1Ea', oStruC1Ea, 'MODEL_C1E' )
oView:AddField( 'VIEW_C1Eb', oStruC1Eb, 'MODEL_C1E' )
oView:AddField( 'VIEW_C1Ed', oStruC1Ed, 'MODEL_C1E' )
oView:AddField( 'VIEW_C1Ee', oStruC1Ee, 'MODEL_C1E' )
oView:AddField( 'VIEW_C1Eg', oStruC1Eg, 'MODEL_C1E' )
oView:AddField( 'VIEW_C1Eh', oStruC1Eh, 'MODEL_C1E' )

oView:AddGrid( 'VIEW_C1F', oStruC1F, 'MODEL_C1F' )
oView:EnableTitleView( 'VIEW_C1F', STR0002 ) //Cadastro de Inscrição do Estabelecimento Substituto

oView:AddGrid( 'VIEW_CUW', oStruCUW, 'MODEL_CUW' )
oView:EnableTitleView( 'VIEW_CUW', "SCP" ) //SCP

oView:AddGrid( 'VIEW_CRM', oStruCRM, 'MODEL_CRM' )
oView:EnableTitleView( 'VIEW_CRM', STR0011 ) //Informações da Software House

oView:CreateHorizontalBox( 'PAINEL_ABAS', 100 )

oView:CreateFolder( 'FOLDER_GERAL', 'PAINEL_ABAS' )

oView:AddSheet( 'FOLDER_GERAL', 'ABA01', STR0003 ) //"Complemento do Estabelecimento"
oView:AddSheet( 'FOLDER_GERAL', 'ABA02', STR0004 ) //"e-Social" 
oView:AddSheet( 'FOLDER_GERAL', 'ABA03', STR0021 ) //"Protocolo de Transmissão" 

//Aba01
oView:CreateHorizontalBox( 'PAINEL_FOLDER1_SUPERIOR' , 45,,, 'FOLDER_GERAL', 'ABA01' )
oView:CreateHorizontalBox( 'PAINEL_FOLDER1_INFERIOR2', 27,,, 'FOLDER_GERAL', 'ABA01' )
oView:CreateHorizontalBox( 'PAINEL_FOLDER1_INFERIOR3', 28,,, 'FOLDER_GERAL', 'ABA01' )

oView:CreateFolder( 'FOLDER1', 'PAINEL_FOLDER1_SUPERIOR' )

oView:AddSheet( 'FOLDER1', 'ABA01', STR0005 ) //"Informações do Estabelecimento"
oView:CreateHorizontalBox( 'C1Ea', 100,,, 'FOLDER1', 'ABA01' )

oView:AddSheet( 'FOLDER1', 'ABA02', STR0006 ) //"Contato do Estabelecimento"
oView:CreateHorizontalBox( 'C1Eb', 100,,, 'FOLDER1', 'ABA02' )

oView:AddSheet( 'FOLDER1', 'ABA06', STR0012 ) //"Outras Filiais"
oView:CreateHorizontalBox( 'CR9', 100,,, 'FOLDER1', 'ABA06' )

oView:AddSheet( 'FOLDER1', 'ABA07', STR0022 ) //"Obrigações Fiscais"
oView:CreateHorizontalBox( 'CZR', 100,,, 'FOLDER1', 'ABA07' )

//Aba02
oView:CreateHorizontalBox( 'PAINEL_FOLDER2', 100,,, 'FOLDER_GERAL', 'ABA02' )
oView:CreateFolder( 'FOLDER2', 'PAINEL_FOLDER2' )

oView:AddSheet( 'FOLDER2', 'ABA02', STR0008 ) //"Dados de Isenção"
oView:CreateHorizontalBox( 'C1Ed', 100,,, 'FOLDER2', 'ABA02' )

oView:AddSheet( 'FOLDER2', 'ABA03', STR0037 ) //"Informações de Órgãos Públicos"
oView:CreateHorizontalBox( 'C1Eh', 100,,, 'FOLDER2', 'ABA03' )

oView:AddSheet( 'FOLDER2', 'ABA04', STR0011 ) //"Informações da Software House"
oView:CreateHorizontalBox( 'CRM', 100,,,  'FOLDER2', 'ABA04' )

oView:AddSheet( 'FOLDER2', 'ABA05', STR0017 ) //"Informações Complementares"
oView:CreateHorizontalBox( 'C1Ee', 100,,, 'FOLDER2', 'ABA05' )

//Aba03
oView:CreateHorizontalBox( 'C1Eg', 100,,, 'FOLDER_GERAL', 'ABA03' )

//Aba06
oView:AddGrid( 'VIEW_CR9', oStruCR9, 'MODEL_CR9' )

//Aba07
oView:AddGrid( 'VIEW_CZR', oStruCZR, 'MODEL_CZR' )

oView:SetOwnerView( 'VIEW_C1Ea' , 'C1Ea')
oView:SetOwnerView( 'VIEW_C1Eb' , 'C1Eb')
oView:SetOwnerView( 'VIEW_C1Ed' , 'C1Ed')
oView:SetOwnerView( 'VIEW_C1Ee' , 'C1Ee')
oView:SetOwnerView( 'VIEW_C1Eg' , 'C1Eg')
oView:SetOwnerView( 'VIEW_C1Eh' , 'C1Eh')
oView:SetOwnerView( 'VIEW_CRM'  , 'CRM')
oView:SetOwnerView( 'VIEW_CZR'  , 'CZR')
oView:SetOwnerView( 'VIEW_CR9'  , 'CR9')

//oView:SetOwnerView( 'VIEW_CR9' , 'PAINEL_FOLDER1_INFERIOR1' )
oView:SetOwnerView( 'VIEW_C1F' , 'PAINEL_FOLDER1_INFERIOR2' ) 
oView:SetOwnerView( 'VIEW_CUW' , 'PAINEL_FOLDER1_INFERIOR3' )
//oView:SetOwnerView( 'VIEW_CZR' , 'PAINEL_FOLDER1_INFERIOR4' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr( oStruC1Ea, "C1E" )   
EndIf

Return( oView )

//-------------------------------------------------------------------
/*
{Protheus.doc} TAF050Grv    
Funcao de gravacao para atender o registro S-1000 (Informacoes do Estabelecimento )

@parametros:                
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
@since 23/09/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function TAF050Grv( cLayout, nOpc, cFilEv, oXML )

Local oModel		as object
Local cCmpsNoUpd	as character
Local cCabec		as character
Local cCRMPath	as character
Local cInconMsg	as character
Local cEnter	 	as character
Local cMensagem	as character
Local cDataIni	as character
Local cDataFim	as character
Local nlI			as numeric
Local nlJ			as numeric
Local nIndex		as numeric
Local aIncons		as array
Local aRules		as array
Local aChave		as array
Local aTel			as array
Local aNewData   	as array
Local lRet			as logical
Local nSeqErrGrv	as numeric

Private oDados	as object
Private lVldModel	as logical

Default cLayout	:=	""
Default nOpc		:=	1
Default cFilEv	:=	""
Default oXML		:=	Nil

oModel		:=	Nil
cCmpsNoUpd	:=	"|C1E_FILIAL|C1E_ID|C1E_VERSAO|C1E_FILTAF|C1E_CODFIL|C1E_DTINI|C1E_DTFIN|C1E_VERANT|C1E_PROTPN|C1E_EVENTO|C1E_STATUS|C1E_ATIVO|"
cCabec		:=	"/eSocial/evtInfoEmpregador/infoEmpregador"
cCRMPath	:=	""
cEnter		:=	Chr(13) + Chr(10)
cMensagem	:=	""
nlI			:=	0
nlJ			:=	0
aIncons	:=	{}
aRules		:=	{}
aChave		:=	{}
aTel		:=	{}
aNewData	:=	{}
lRet		:=	.F.
cInconMsg	:=	""
cDataIni	:= 	""
cDataFim	:=	""
nSeqErrGrv	:= 0
nIndex 	:= 7

oDados		:=	oXML
lVldModel	:=	.T. //Caso a chamada seja via integração, seto a variável de controle de validação como .T.

// Variável que indica se o ambiente é válido para o eSocial
If !TafVldAmb("2")
	cMensagem := STR0025 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	//Para o cadastro de complemento de empresa a chave de busca         
	//de informacoes na tabela eh o codigo da filial, nao se considera a 
	//data inicial e final constante no layout do E-Social               
	Aadd( aChave, { "C", "C1E_CODFIL", cFilEv, .T. } )
	
	//Para o registro S-1000 nao existe o conceito de inclusao, o usuario    
	//deve incluir manualmente um cadastro na tabela de complemento de       
	//empresa onde indica a relacao De/Para das informacoes, abaixo eu indico
	//qual sera as TAGS que serao utilizadas para busca das informacoes      
	If nOpc == 3
		cTagOper := "/inclusao"  
		
	ElseIf nOpc == 4 
		cTagOper := "/alteracao"    
		
	ElseIf nOpc == 5 
		cTagOper := "/exclusao"     
		
	EndIf
	
	If nOpc == 4
	
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )			
			cDataIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
			cDataIni := TAF050Format(cDataIni)	
		EndIf
		
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid"   )
			cDataFim := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
			cDataFim := TAF050Format(cDataFim)
		EndIf
			
	EndIf

	If Empty(AllTrim(cDataIni))
		If oDados:XPathHasNode( cCabec + cTagOper + "/idePeriodo/iniValid"   )
			cDataIni := FTafGetVal( cCabec + cTagOper + "/idePeriodo/iniValid", 'C', .F., @aIncons, .F., '', '' )
			cDataIni := TAF050Format(cDataIni)
		EndIf

		If oDados:XPathHasNode( cCabec + cTagOper + "/idePeriodo/fimValid"   )
			cDataFim := FTafGetVal( cCabec + cTagOper + "/idePeriodo/fimValid", 'C', .F., @aIncons, .F., '', '' )
			cDataFim := TAF050Format(cDataFim)
		EndIf
	EndIf
	

	If nOpc == 4
	
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )			
			cDataIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
			cDataIni := TAF050Format(cDataIni)	
		EndIf
		
		If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid"   )
			cDataFim := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
			cDataFim := TAF050Format(cDataFim)
		EndIf
			
	EndIf
	
	Begin Transaction	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao para validar se a operacao desejada pode ser realizada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FTafVldOpe( 'C1E',nIndex, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA050', cCmpsNoUpd, 2, .T., aNewData )			    	      				     		    	      	    		    		    		    		    																																			                
		        		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
				//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc <> 5 
													
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Carrego array com os campos De/Para de gravacao das informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aRules := TAF050Rul( cTagOper, @cInconMsg, @nSeqErrGrv )	
				
				   	oModel:LoadValue( "MODEL_C1E", "C1E_FILTAF", C1E->C1E_FILTAF )
					oModel:LoadValue( "MODEL_C1E", "C1E_CODFIL", C1E->C1E_CODFIL )	
					If !Empty(cDataIni)
						oModel:LoadValue( "MODEL_C1E", "C1E_DTINI", cDataIni )	
					EndIf
					If !Empty(cDataFim)
						oModel:LoadValue( "MODEL_C1E", "C1E_DTFIN", cDataFim )	
					EndIf														
		            			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Rodo o aRules para gravar as informacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aRules )                 					
					 	oModel:LoadValue( "MODEL_C1E", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
					Next
	
					/*----------------------------------------------------------
							Informações do registro Filho CRM
					----------------------------------------------------------*/
					//Quando se trata de uma alteracao, deleto todas as linhas do Grid
					cCRMPath := cCabec + cTagOper + "/infoCadastro/softwareHouse[1]"
	
					If nOpc == 4 .and. oDados:XPathHasNode( cCRMPath )
						For nlJ := 1 to oModel:GetModel( "MODEL_CRM" ):Length()
							oModel:GetModel( "MODEL_CRM" ):GoLine(nlJ)
							oModel:GetModel( "MODEL_CRM" ):DeleteLine()
						Next nlJ
					EndIf
	
					//Rodo o XML parseado para gravar as novas informacoes no GRID
					nlJ := 1
					While oDados:XPathHasNode(cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]" )
	
						If nOpc == 4 .or. nlJ > 1
							oModel:GetModel( "MODEL_CRM" ):lValid:= .T.
							oModel:GetModel( "MODEL_CRM" ):AddLine()
						EndIf
	
						if oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/cnpjSoftHouse" )
							oModel:LoadValue( "MODEL_CRM", "CRM_CNPJ"  , FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/cnpjSoftHouse"	, "C", .F., @aIncons, .F. ) )
	 					EndIf
	 					
	 					if oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/nmRazao"  )
							oModel:LoadValue( "MODEL_CRM", "CRM_NOME"  , FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/nmRazao"      	, "C", .F., @aIncons, .F. ) )
	 					EndIF
	 					
	 					if oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/nmCont"  )
							oModel:LoadValue( "MODEL_CRM", "CRM_CONTAT", FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/nmCont"     		, "C", .F., @aIncons, .F. ) )
						EndIf
		
						if oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/telefone"  )
							aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/telefone" , {3,12} )

	 						oModel:LoadValue( "MODEL_CRM", "CRM_DDD"   , FTafGetVal( aTel[1], "C", .T., @aIncons, .F. ) )
	 						oModel:LoadValue( "MODEL_CRM", "CRM_FONE"  , FTafGetVal( aTel[2], "C", .T., @aIncons, .F. ) )
	 					EndIf
	 					
	 					if oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/email"  )
	 						oModel:LoadValue( "MODEL_CRM", "CRM_MAIL"  , FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/email"              , "C", .F., @aIncons, .F. ) )
						EndIf	
							
						nlJ ++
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
				EndIf 							 			   
		
			oModel:DeActivate()		         			    								 				
		EndIf                                                                           	
	End Transaction  	
	
	//Zerando os arrays e os Objetos utilizados no processamento
	aSize( aRules, 0 ) 
	aRules     := Nil
	
	aSize( aChave, 0 ) 
	aChave     := Nil    
	
	oModel     := Nil
EndIf
      
Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF050Rul           

Regras para gravacao das informacoes do registro S-1000 do E-Social

@Param
cTagOper - Qual a estrutura de Tags que serao lidas para
gravacao das informacoes

@Return	
aRull  - Regras para a gravacao das informacoes

@author Rodrigo Aguilar
@since 23/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF050Rul( cTagOper, cInconMsg, nSeqErrGrv )

Local cCabec	as character
Local aRull	as array
Local aTel		as array
Local lIncAlt	as logical
Local nSeqErrGrv	as numeric
Local cInconMsg  	as character

cCabec		:=	"/eSocial/evtInfoEmpregador/infoEmpregador"
aRull		:=	{}
aTel		:=	{}
lIncAlt	:= .F.
nSeqErrGrv	:= 0
cInconMsg	:= ""

//Campos apenas para inclusao / alteracao
If cTagOper ==  "/inclusao" .OR. cTagOper ==  "/alteracao" 	

	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/nmRazao"   )
		Aadd( aRull, { "C1E_NOME"  , cCabec + cTagOper + "/infoCadastro/nmRazao"		    					   , "C", .F. } ) //nmRazao"
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/classTrib" )
		Aadd( aRull, { "C1E_CLAFIS", FGetIdInt( "classTrib"  , , cCabec + cTagOper + "/infoCadastro/classTrib",,,,@cInconMsg, @nSeqErrGrv)   , "C", .T. } ) //classTrib
	EndIf

	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/natJurid"  )	
		Aadd( aRull, { "C1E_NATJUR", FGetIdInt( "natJuridica", , cCabec + cTagOper + "/infoCadastro/natJurid",,,,@cInconMsg, @nSeqErrGrv)    , "C", .T. } ) //natJurid
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/indCoop"   )	
		Aadd( aRull, { "C1E_INCOOP", cCabec + cTagOper + "/infoCadastro/indCoop"                                   , "C", .F. } ) //indCoop
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/indConstr" )	
		Aadd( aRull, { "C1E_INCONS", cCabec + cTagOper + "/infoCadastro/indConstr"                                 , "C", .F. } ) //indConstr
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/indDesFolha" )	
		Aadd( aRull, { "C1E_DESFOL", cCabec + cTagOper + "/infoCadastro/indDesFolha"                               , "C", .F. } ) //indDesFolha
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/indOptRegEletron"   )	
		Aadd( aRull, { "C1E_REGELT", cCabec + cTagOper + "/infoCadastro/indOptRegEletron"			               , "C", .F. } ) //indOptRegEletron
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/multTabRubricas"   )	
		Aadd( aRull, { "C1E_MTBRUB", xFunTrcSN(cCabec + cTagOper + "/infoCadastro/multTabRubricas" ,2)             , "C", .T. } ) //multTabRubricas
	EndIf
		
	If TAFColumnPos("C1E_ENTEDU") .And. oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/indEntEd"   )	
		Aadd( aRull, { "C1E_ENTEDU", xFunTrcSN(TAFExisTag(cCabec + cTagOper + "/infoCadastro/indEntEd"),4)   		, "C", .T. } ) //indEntEd
	Endif 
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/indEtt" )	
		Aadd( aRull, { "C1E_INDETT", xFunTrcSN(TAFExisTag(cCabec + cTagOper + "/infoCadastro/indEtt"),2)	    	, "C", .T. } ) //indConstr
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/nrRegEtt" )	
		Aadd( aRull, { "C1E_NRETT", cCabec + cTagOper + "/infoCadastro/nrRegEtt"                                , "C", .F. } ) //indDesFolha
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/ideMinLei"    )	
		Aadd( aRull, { "C1E_SIGMIN", cCabec + cTagOper + "/infoCadastro/dadosIsencao/ideMinLei"            	   , "C", .F. } ) //ideMinLei
	EndIf
	
	If oDados:XPathHasNode(  cCabec + cTagOper + "/infoCadastro/dadosIsencao/nrCertif"     )	
		Aadd( aRull, { "C1E_NRCERT", cCabec + cTagOper + "/infoCadastro/dadosIsencao/nrCertif"       			   , "C", .F. } ) //nrCertif
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtEmisCertif"   )	
		Aadd( aRull, { "C1E_DTEMCE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtEmisCertif"				   , "D", .F. } ) //dtEmisCertif
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtVencCertif"    )	
		Aadd( aRull, { "C1E_DTVCCE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtVencCertif" 			   , "D", .F. } ) //dtVencCertif
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/nrProtRenov"   )	
		Aadd( aRull, { "C1E_NRPRRE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/nrProtRenov"     			   , "C", .F. } ) //nrProtRenov
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtProtRenov"   )	
		Aadd( aRull, { "C1E_DTPRRE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtProtRenov"   			   , "D", .F. } ) //dtProtRenov
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtDou"    )	
		Aadd( aRull, { "C1E_DTDOU ", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtDou"        		   	   , "D", .F. } ) //dtDou
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/dadosIsencao/pagDou"   )	
		Aadd( aRull, { "C1E_PAGDOU", cCabec + cTagOper + "/infoCadastro/dadosIsencao/pagDou"       		       , "C", .F. } ) //pagDou
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/contato/nmCtt"   )	
		Aadd( aRull, { "C1E_NOMCNT", cCabec + cTagOper + "/infoCadastro/contato/nmCtt"							   , "C", .F. } ) //nmCtt
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/contato/cpfCtt"  )	
		Aadd( aRull, { "C1E_CPFCNT", cCabec + cTagOper + "/infoCadastro/contato/cpfCtt" 						       , "C", .F. } ) //cpfCtt
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/contato/foneFixo"   )	
		aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/contato/foneFixo", {3,12} )
		Aadd( aRull, { "C1E_DDDFON", aTel[1]																	   		   	, "C", .T. } ) //foneFixo
		Aadd( aRull, { "C1E_FONCNT", aTel[2]																	  		    , "C", .T. } ) //foneFixo
	EndiF
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/contato/foneCel"   )	
		aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/contato/foneCel", {3,12} )
		Aadd( aRull, { "C1E_DDDCEL", aTel[1]																	 		     , "C", .T. } ) //foneCel
		Aadd( aRull, { "C1E_CELCNT", aTel[2]																	      	     , "C", .T. } ) //foneCel
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/contato/email"  )	
		Aadd( aRull, { "C1E_EMAIL" , cCabec + cTagOper + "/infoCadastro/contato/email"      						  , "C", .F. } ) //email
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/nrSiafi"   )	
		Aadd( aRull, { "C1E_SIAFI", cCabec + cTagOper + "/infoCadastro/infoOP/nrSiafi"              		  		  , "C", .F. } ) //nrSiafi
	Endif 
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEFR/ideEFR"  ) //ideEFR"
		Aadd( aRull, { "C1E_EFR", +;
				xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/infoCadastro/infoOP/infoEFR/ideEFR" ) ,2), "C", .T. } )
	Endif 
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEFR/cnpjEFR"   )	
		Aadd( aRull, { "C1E_CPNJER", cCabec + cTagOper + "/infoCadastro/infoOP/infoEFR/cnpjEFR"      			   	  , "C", .F. } ) //cnpjEFR
	Endif 
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/nmEnte"   )	
		Aadd( aRull, { "C1E_NMENTE", cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/nmEnte"          			  , "C", .F. } ) //nmEnte
	Endif
		
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/uf"	)
		aAdd( aRull, { "C1E_UF", FGetIdInt( "uf", "",cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/uf",,,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //uf
	EndIf
		
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/uf") .OR. oDados:XPathHasNode(cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/codMunic") //codMunic
		aAdd( aRull, { "C1E_CODMUN", FGetIdInt( "codMunic", "uf", cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/uf",;
																		  cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/codMunic",,,@cInconMsg, @nSeqErrGrv), "C", .T. } )
	EndIf
			
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/indRPPS"  )	//indRPPS
		Aadd( aRull, { "C1E_RPPS", +;
				xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/indRPPS"  ) ,2), "C", .T. } ) 
	Endif
		
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/subteto"   )	
		Aadd( aRull, { "C1E_SUBTET", cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/subteto"          		  , "C", .F. } ) //subteto
	Endif
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/vrSubteto"   )	
		Aadd( aRull, { "C1E_VLRSUB", cCabec + cTagOper + "/infoCadastro/infoOP/infoEnte/vrSubteto"                 , "N", .F. } ) //vrSubteto
	Endif
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoOrgInternacional/indAcordoIsenMulta"   )	
		Aadd( aRull, { "C1E_ISEMUL", cCabec + cTagOper + "/infoCadastro/infoOrgInternacional/indAcordoIsenMulta"   , "C", .F. } ) //indAcordoIsenMulta
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoComplementares/situacaoPJ/indSitPJ"   )	
		Aadd( aRull, { "C1E_SITESP", cCabec + cTagOper + "/infoCadastro/infoComplementares/situacaoPJ/indSitPJ"    , "C", .F. } ) //indSitPJ
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/infoCadastro/infoComplementares/situacaoPF/indSitPF"   )	
		Aadd( aRull, { "C1E_SITPF" , cCabec + cTagOper + "/infoCadastro/infoComplementares/situacaoPF/indSitPF"    , "C", .F. } ) //indSitPF
	EndIF
											
EndIf

Return ( aRull )          

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidModel

Função de validação da inclusão dos dados, no momento da gravação do modelo.

@Param		oModel - Modelo de dados

@Return	lRet - Indica se o modelo é válido para gravação

@Author	Felipe C. Seolin
@Since		28/03/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function ValidModel( oModel )

Local oModelC1E	as object
Local cID			as character
Local nOperation	as numeric
Local aAreaCUW	as array
Local lRet			as logical

oModelC1E	:=	oModel:GetModel( "MODEL_C1E" )
cID			:=	""
nOperation	:=	oModel:GetOperation()
aAreaCUW	:=	CUW->( GetArea() )
lRet		:=	.T.

If nOperation == MODEL_OPERATION_DELETE
	cID := oModelC1E:GetValue( "C1E_ID" )

	DBSelectArea( "CUW" )
	CUW->( DBSetOrder( 2 ) )
	If CUW->( MsSeek( xFilial( "CUW" ) + cID ) ) .and. CUW->CUW_ID <> cID
		lRet := .F.
		Help( ,, STR0028,, STR0029 + AllTrim( xFunID2Cd( CUW->CUW_ID, "C1E", 2 ) ), 1, 0 ) //##"Atenção!" ##"Esta Filial não pode ser excluída porque está relacionada como SCP da Filial"
	EndIf
EndIf

RestArea( aAreaCUW )

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 24/09/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento	 := ""  
Local cChvRegAnt := ""
Local nOperation := oModel:GetOperation()

Local aGrava     	:= {}
Local aGravaCRM  	:= {}

Local oModelC1E  	:= Nil
Local oModelCRM  	:= Nil
Local nC1E			:= 0
Local nCRM			:= 0

Local lRetorno		:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_C1E', 'C1E_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C1E->( DbSetOrder( 5 ) )
	    If C1E->( MsSeek( xFilial( 'C1E' ) + FwFldGet('C1E_ID')+ '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If C1E->C1E_STATUS == "4" 
				
				    
				oModelC1E := oModel:GetModel( 'MODEL_C1E' )   
				oModelCRM := oModel:GetModel( 'MODEL_CRM' )
				oModelCUW := oModel:GetModel( 'MODEL_CUW' )   
				oModelCR9 := oModel:GetModel( 'MODEL_CR9' )   
				oModelC1F := oModel:GetModel( 'MODEL_C1F' )   
				oModelCZR := oModel:GetModel( 'MODEL_CZR' )   

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    	:= oModelC1E:GetValue( "C1E_VERSAO" )				
				cProtocolo	:= oModelC1E:GetValue( "C1E_PROTUL" )				
				cEvento	 	:= oModelC1E:GetValue( "C1E_EVENTO" )	
				
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E" 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else 
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas na tela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC1E := 1 to Len( oModelC1E:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelC1E:aDataModel[ 1, nC1E, 1 ], oModelC1E:aDataModel[ 1, nC1E, 2 ] } )
					Next nC1E	       						
					

					For nCRM := 1 To oModel:GetModel( 'MODEL_CRM' ):Length()   
						oModel:GetModel( 'MODEL_CRM' ):GoLine(nCRM)
						If !oModel:GetModel( 'MODEL_CRM' ):IsDeleted() .And. !oModel:GetModel( 'MODEL_CRM' ):IsEmpty()
							aAdd(aGravaCRM,{oModelCRM:GetValue('CRM_CNPJ'),;
							                oModelCRM:GetValue('CRM_NOME'),;
							                oModelCRM:GetValue('CRM_CONTAT'),;
							                oModelCRM:GetValue('CRM_DDD'),;
							                oModelCRM:GetValue('CRM_FONE'),;
							                oModelCRM:GetValue('CRM_MAIL')})
						EndIf
					Next nCRM

										
		        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt('C1E','2',.F.,FwFldGet("C1E_DTFIN"),FwFldGet("C1E_DTINI"),C1E->C1E_DTINI)
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model³
					//³como Inclusao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 ) 	
					oModel:Activate()		
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento o usuario ja fez as modificacoes que          ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,³
					//³nao devem ser consideradas agora                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC1E := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C1E", aGrava[ nC1E, 1 ], aGrava[ nC1E, 2 ] )
					Next nC1E
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nC1E := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_C1E", aGrava[ nC1E, 1 ], aGrava[ nC1E, 2 ] )
					Next nC1E
					
					For nCRM := 1 To Len( aGravaCRM )
						If nCRM > 1
							oModel:GetModel( 'MODEL_CRM' ):AddLine()
						EndIf

						oModel:LoadValue( 'MODEL_CRM', 'CRM_CNPJ'  , aGravaCRM[nCRM][1] )
						oModel:LoadValue( 'MODEL_CRM', 'CRM_NOME'  , aGravaCRM[nCRM][2] )
						oModel:LoadValue( 'MODEL_CRM', 'CRM_CONTAT', aGravaCRM[nCRM][3] )
						oModel:LoadValue( 'MODEL_CRM', 'CRM_DDD'   , aGravaCRM[nCRM][4] )
						oModel:LoadValue( 'MODEL_CRM', 'CRM_FONE'  , aGravaCRM[nCRM][5] )
						oModel:LoadValue( 'MODEL_CRM', 'CRM_MAIL'  , aGravaCRM[nCRM][6] )

		           Next nCRM
		           		    	           
		           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_C1E', 'C1E_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_C1E', 'C1E_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_C1E', 'C1E_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_C1E', 'C1E_PROTUL', "" )									          				
					
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( 'MODEL_C1E', 'C1E_EVENTO', "E" )
					ElseIf cEvento == "E"
						oModel:LoadValue( 'MODEL_C1E', 'C1E_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_C1E', 'C1E_EVENTO', "A" )
					EndIf   					
						FwFormCommit( oModel )
				EndIF
			
			Elseif C1E->C1E_STATUS == "2"
				//Não é possível alterar um registro com aguardando validação
				TAFMsgVldOp(oModel,"2")
				lRetorno := .F. 
			
			Else
		        	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda, gravo sua chave³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := C1E->( C1E_ID + C1E_VERANT )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C1E->C1E_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
								cChvRegAnt := ""
						EndIf
					Else
						oModel:LoadValue( "MODEL_C1E", "C1E_EVENTO", "A" )
					EndIf
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsavel por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( "C1E", " " )
					FwFormCommit( oModel )			
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³...de um registro com status de alterado/excluido³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
						If C1E->C1E_EVENTO == "A" .or. C1E->C1E_EVENTO == "E"			
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Funcao para setar o registro anterior como Ativo³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							TAFRastro( "C1E", 2, cChvRegAnt, .T. )		
						EndIf
	
					EndIf
	
				EndIf
	
			EndIf 
	
		EndIf
	
	EndIf				
			
End Transaction 

Return( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF050Xml
Funcao de geracao do XML para atender o registro S-1000
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author Felipe C. Seolin
@since 18/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF050Xml( cAlias, nRecno, nOpc, lJob )

Local cXml			as character
Local cLayout		as character
Local cReg			as character
Local cEvento		as character
Local cDtIni		as character
Local cDtFin		as character
Local cId			as character
Local cVerAnt		as character
Local cCodMun		as character
Local cXmlIERF	as character
Local cXmlIEnt	as character
Local aAreaC1E	as array

Default lJob	:=	.F.

cXml		:=	""
cLayout	:=	"1000"
cReg		:=	"InfoEmpregador"
cEvento	:=	""
cDtIni		:=	""
cDtFin		:=	""
cId			:=	""
cVerAnt	:=	""
aAreaC1E	:=	{}

DBSelectArea("CRM")
CRM->(DBSetOrder(1))

If C1E->C1E_EVENTO $ "I|A"
	If C1E->C1E_EVENTO == "A"
	 	cEvento := "alteracao"
		cId := C1E->C1E_ID 
		cVerAnt := C1E->C1E_VERANT
		
		BeginSql alias 'C1ETEMP'
			SELECT C1E.C1E_DTINI,C1E.C1E_DTFIN
			FROM %table:C1E% C1E
			WHERE C1E.C1E_FILIAL= %xfilial:C1E% AND
			C1E.C1E_ID = %exp:cId% AND C1E.C1E_VERSAO = %exp:cVerAnt% AND 
			C1E.%notDel%
		EndSql  

		cDtIni := Iif(Empty(('C1ETEMP')->C1E_DTINI), "", Substr(('C1ETEMP')->C1E_DTINI,3,4) +"-"+ Substr(('C1ETEMP')->C1E_DTINI,1,2))	//Faço o Iif pois se a data estiver vazia a string recebia '  -  '
		cDtFin	:= Iif(Empty(('C1ETEMP')->C1E_DTFIN), "", Substr(('C1ETEMP')->C1E_DTFIN,3,4) +"-"+ Substr(('C1ETEMP')->C1E_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  '
		
		('C1ETEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"
		cDtIni	:= Iif(Empty(C1E->C1E_DTINI), "", Substr(C1E->C1E_DTINI,3,4) +"-"+ Substr(C1E->C1E_DTINI,1,2))	//Faço o Iif pois se a data estiver vazia a string recebia '  -  '
		cDtFin	:= Iif(Empty(C1E->C1E_DTFIN), "", Substr(C1E->C1E_DTFIN,3,4) +"-"+ Substr(C1E->C1E_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  '
	EndIf

	cXml +=			"<infoEmpregador>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<idePeriodo>"
	cXml +=						xTafTag("iniValid",cDtIni)
	If ! Empty(cDtFin)
		cXml +=					xTafTag("fimValid",cDtFin,,.T.)
	EndIf
	cXml +=					"</idePeriodo>"
	cXml +=					"<infoCadastro>"
	cXml +=						xTafTag("nmRazao",C1E->C1E_NOME)
	cXml +=						xTafTag("classTrib",Posicione("C8D",1,xFilial("C8D") + C1E->C1E_CLAFIS,"C8D_CODIGO"))
	cXml +=						xTafTag("natJurid",Posicione("C8P",1,xFilial("C8P") + C1E->C1E_NATJUR,"C8P_CODIGO"),,.T.)
	cXml +=						xTafTag("indCoop",C1E->C1E_INCOOP,,.T.)
	cXml +=						xTafTag("indConstr",C1E->C1E_INCONS,,.T.)
	cXml +=						xTafTag("indDesFolha",C1E->C1E_DESFOL)
	cXml +=						xTafTag("indOptRegEletron",C1E->C1E_REGELT)
	cXml +=						xTafTag("multTabRubricas",xFunTrcSN(C1E->C1E_MTBRUB,1))
	If TAFColumnPos("C1E_ENTEDU")
		cXml +=					xTafTag("indEntEd",xFunTrcSN(C1E->C1E_ENTEDU,3),,.T.)
	Endif
	cXml +=						xTafTag("indEtt",xFunTrcSN(C1E->C1E_INDETT,1))
	cXml +=						xTafTag("nrRegEtt",C1E->C1E_NRETT,,.T.)


	If ! Empty(C1E->C1E_SIGMIN) .or. ! Empty(C1E->C1E_NRCERT) .or. ! Empty(C1E->C1E_DTEMCE) .or. ! Empty(C1E->C1E_DTVCCE) .or. ! Empty(C1E->C1E_NRPRRE) .or. ! Empty(C1E->C1E_DTPRRE) .or. ! Empty(C1E->C1E_DTDOU) .or. ! Empty(C1E->C1E_PAGDOU)
		cXml +=						"<dadosIsencao>"
		cXml +=							xTafTag("ideMinLei",C1E->C1E_SIGMIN)
		cXml +=							xTafTag("nrCertif",C1E->C1E_NRCERT)
		cXml +=							xTafTag("dtEmisCertif",C1E->C1E_DTEMCE)
		cXml +=							xTafTag("dtVencCertif",C1E->C1E_DTVCCE)
		If ! Empty(C1E->C1E_NRPRRE)
			cXml +=						xTafTag("nrProtRenov",C1E->C1E_NRPRRE)
		EndIf
		If ! Empty(C1E->C1E_DTPRRE)
			cXml +=						xTafTag("dtProtRenov",C1E->C1E_DTPRRE)
		EndIf
		If ! Empty(C1E->C1E_DTDOU)
			cXml +=						xTafTag("dtDou",C1E->C1E_DTDOU)
		EndIf
		If ! Empty(C1E->C1E_PAGDOU)
			cXml +=						xTafTag("pagDou",C1E->C1E_PAGDOU)
		EndIf
		cXml +=						"</dadosIsencao>"
	EndIf
	
	cXml +=						"<contato>"
	cXml +=							xTafTag("nmCtt",C1E->C1E_NOMCNT)
	cXml +=							xTafTag("cpfCtt",C1E->C1E_CPFCNT)
	cXml +=							xTafTag("foneFixo",Alltrim(C1E->C1E_DDDFON) + Alltrim(C1E->C1E_FONCNT),,.T.)
	cXml +=							xTafTag("foneCel",Alltrim(C1E->C1E_DDDCEL) + Alltrim(C1E->C1E_CELCNT),,.T.)
	cXml +=							xTafTag("email",C1E->C1E_EMAIL,,.T.)
	cXml +=						"</contato>"

	cCodMun := Posicione("C07",3, xFilial("C07")+C1E->C1E_CODMUN,"C07_CODIGO")

	xTafTagGroup("infoEFR"			,{{"ideEFR"		,xFunTrcSN(C1E->C1E_EFR,1)									,,.F.};
										, {"cnpjEFR"		,C1E->C1E_CPNJER												,,.T.}};
										, @cXmlIERF)									
										
	xTafTagGroup("infoEnte"			,{{"nmEnte"		,C1E->C1E_NMENTE												,,.F.};
										, {"uf"			,Posicione("C09",3,xFilial("C09")+C1E->C1E_UF,"C09_UF")	,,.F.};
										, {"codMunic"		,IIf(!Empty(cCodMun),C09->C09_CODIGO + cCodMun,"")		,,.T.};
										, {"indRPPS"		,xFunTrcSN(C1E->C1E_RPPS,1)									,,.T.};
										, {"subteto"		,C1E->C1E_SUBTET												,,.T.};
										, {"vrSubteto"	,C1E->C1E_VLRSUB												,,.T.}};
										, @cXmlIEnt)
															
	xTafTagGroup("infoOp"			,{{"nfSiafi"		,C1E->C1E_SIAFI												,,.F.}};
										, @cXml,{{"infoEFR",cXmlIERF,0},{"infoEnte",cXmlIEnt,0}})		 

	If ! Empty(C1E->C1E_ISEMUL)
		cXml +=						"<infoOrgInternacional>"
		cXml +=							xTafTag("indAcordoIsenMulta",C1E->C1E_ISEMUL)
		cXml +=						"</infoOrgInternacional>"
	EndIf

	If CRM->(MsSeek(xFilial("CRM") + (cAlias)->( &( cAlias + "_ID") + &( cAlias + "_VERSAO" ) ) ) )

		While CRM->(!Eof()) .and. CRM->(CRM_FILIAL + CRM_ID + CRM_VERSAO) == xFilial("CRM") + (cAlias)->( &( cAlias + "_ID" ) + &( cAlias + "_VERSAO" ) )
			cXml +=				"<softwareHouse>"
			cXml +=					xTafTag("cnpjSoftHouse",CRM->CRM_CNPJ)
			cXml +=					xTafTag("nmRazao",CRM->CRM_NOME)
			cXml +=					xTafTag("nmCont",CRM->CRM_CONTAT)
			cXml +=					xTafTag("telefone",Alltrim(CRM->CRM_DDD) + Alltrim(CRM->CRM_FONE))
			cXml +=					xTafTag("email",CRM->CRM_MAIL,,.T.)
			cXml +=				"</softwareHouse>"

			CRM->(DBSkip())
		EndDo

	EndIf

	cXml +=						"<infoComplementares>"
	If ! Empty(C1E->C1E_SITESP)
		cXml +=							"<situacaoPJ>"
		cXml +=								xTafTag("indSitPJ",C1E->C1E_SITESP)
		cXml +=							"</situacaoPJ>"
	EndIf
	If ! Empty(C1E->C1E_SITPF)
		cXml +=							"<situacaoPF>"
		cXml +=								xTafTag("indSitPF",C1E->C1E_SITPF)
		cXml +=							"</situacaoPF>"
	EndIf
	cXml +=						"</infoComplementares>"
	
	cXml +=					"</infoCadastro>"

	If C1E->C1E_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",Iif(Empty(C1E->C1E_DTINI), "", Substr(C1E->C1E_DTINI,3,4) +"-"+ Substr(C1E->C1E_DTINI,1,2)))
		If ! Empty(C1E->C1E_DTFIN)
			cXml +=				xTafTag("fimValid",Substr(C1E->C1E_DTFIN,3,4) +"-"+ Substr(C1E->C1E_DTFIN,1,2))
		EndIf
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoEmpregador>"

ElseIf C1E->C1E_EVENTO == "E"
	cXml +=			"<infoEmpregador>"
	cXml +=				"<exclusao>"
	cXml +=					"<idePeriodo>"
	cXml +=						xTafTag("iniValid",Iif(Empty(C1E->C1E_DTINI), "", Substr(C1E->C1E_DTINI,3,4) +"-"+ Substr(C1E->C1E_DTINI,1,2)))
	If ! Empty(C1E->C1E_DTFIN)
		cXml +=					xTafTag("fimValid",Substr(C1E->C1E_DTFIN,3,4) +"-"+ Substr(C1E->C1E_DTFIN,1,2))
	EndIF
	cXml +=					"</idePeriodo>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoEmpregador>"
EndIf

//Estrutura do cabecalho
cXml := xTafCabXml(cXml,"C1E",cLayout,cReg)

//Executa gravacao do registro
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf050Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
para geracao do XML

@Param
cAlias -> Alias da Tabela
nRecno -> Recno do Registro corrente
nOpc   -> Operacao a ser realizada
lJob   -> Job / Aplicacao

@return ( T. )

@author Rodrigo Aguilar
@since 07/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf050Vld( cAlias, nRecno, nOpc, lJob )

Local cChave		as character
Local cLogErro	as character
Local cCGC			as character
Local cTpInscr	as character
Local dDtIni		as date
Local dDtFin		as date
Local aLogErro	as array
Local aCampos		as array
Local lTAFFIS		as logical
Local lTAFESoc	as logical
Local lTAFECF		as logical

Default lJob	:=	.F.

cChave		:=	""
cLogErro	:=	""
cCGC		:=	AllTrim( SM0->M0_CGC )
cTpInscr	:=	Iif( Len( cCGC ) == 14, "1", "2" )
dDtIni		:=	cToD("  /  /  ")
dDtFin		:=	cToD("  /  /  ")
aLogErro	:=	{}
aCampos	:=	{} //{ Campo do registro filho / consulta padrão, opção de validação, opção do combo ( opcional ) }

//Parâmetros que definem o escopo da funcionalidade do produto
lTAFFIS	:=	.F.
lTAFESoc	:=	.F.
lTAFECF	:=	.F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C1E->( Recno() )

If !C1E->C1E_STATUS $ ( " |1" )       
	AADD(aLogErro,{ "C1E_ID", "000305", "C1E", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	/*-->>>REGRAS EXCLUIDAS DEVIDO O USO DO COMPLEMENTO DE EMPRESA NO ECF

	//REGRA_INFO_EMP_PERIODO_CONFLITANTE
	xVldRegra( "C1E", "REGRA_INFO_EMP_PERIODO_CONFLITANTE", @aLogErro, , "C1E" )
	      
	//Validacao da data inicial      
	If Empty( C1E->C1E_DTINI )                                            
		Aadd( aLogErro, { "C1E_DTINI", "000009", "C1E", nRecno } ) //000009 - Data Inconsistente ou Vazia
	EndIf
	*/
	
	//Validacao se a Data Final (Período final) é maior que a Data Inicial (Período inicial)
	dDtIni:= STOD(Substr(C1E->C1E_DTINI,3,4)+ Substr(C1E->C1E_DTINI,1,2)+"01")
	dDtFin:= STOD(Substr(C1E->C1E_DTFIN,3,4)+ Substr(C1E->C1E_DTFIN,1,2)+"01")
	
	If !Empty( C1E->C1E_DTFIN )
		If dDtFin <= dDtIni                    
			Aadd( aLogErro, { "C1E_DTFIN", "000294", "C1E", nRecno } ) //000294 - A Data Final ( Se Informada ) deve ser posterior a Data Inicial
		EndIf 
	EndIf

	/*-->>>REGRAS EXCLUIDAS DEVIDO O USO DO COMPLEMENTO DE EMPRESA NO ECF
	If Empty( C1E->C1E_NOME )
		Aadd( aLogErro, { "C1E_NOME", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	EndIf 


	//Valida se a classificacao tributaria existe
	aCampos := {} 
	cChave  := C1E->C1E_CLAFIS 
	
	If Empty( C1E->C1E_CLAFIS )
		Aadd( aLogErro, { "C1E_CLAFIS", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If xValRegTab( "C8D", cChave, 1, aCampos, @aLogErro, cTod( "01/" + Substr( C1E->C1E_DTINI, 1, 2 ) + "/" + Substr( C1E->C1E_DTINI, 3, 4 ) ), { "C1E", "C1E_CLAFIS", nRecno } )
		
			//REGRA_INFO_EMP_VALIDA_CLASSTRIB_BASE_ALCANTARA
			If Alltrim( C8D->C8D_CODIGO ) == "70"
				If cTpInscr == "1"
					If Substr( Alltrim( SM0->M0_CGC ), 1, 8 ) <>  "07752497"
						Aadd( aLogErro, { "C1E_CLAFIS", "000302", "C1E", nRecno } ) //000302 - A classificação tributária 70 ( Base Alcântara ) somente pode ser utilizada se o tipo de inscrição for CNPJ e o número da inscrição iniciar com 07752497.
					EndIf
				EndIf
			EndIf     	
			
		EndIf
	EndIf


	//Natureza Juridica
	If cTpInscr <> "1" .and. !Empty( C1E->C1E_NATJUR )
		Aadd( aLogErro, { "C1E_NATJUR", "000344", "C1E", nRecno } ) //"O preenchimento do campo é exclusivo para empregador PJ."
	
	ElseIf cTpInscr == "1"
		xValRegTab( "C8P", C1E->C1E_NATJUR, 1, {}, @aLogErro, cTod( "01/" + Substr( C1E->C1E_DTINI, 1, 2 ) + "/" + Substr( C1E->C1E_DTINI, 3, 4 ) ), { "C1E", "C1E_NATJUR", nRecno } )
	EndIf
	
	//Valida indicador de Cooperativa
	If Empty( C1E->C1E_INCOOP )
		Aadd( aLogErro, { "C1E_INCOOP", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If !( C1E->C1E_INCOOP $ ( "0|1|2|3" ) )
			Aadd( aLogErro, { "C1E_INCOOP", "000296", "C1E", nRecno } ) //000296 - O Indicativo de Cooperativa não pode ser diferentes de ( 0, 1, 2, 3 ).
		EndIf
	EndIf
	
	//Valida indicador de Costrutora 
	If Empty( C1E->C1E_INCONS )
		Aadd( aLogErro, { "C1E_INCONS", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If !( C1E->C1E_INCONS $ ( "0|1" ) )
			Aadd( aLogErro, { "C1E_INCONS", "000297", "C1E", nRecno} ) //000297 - O Indicativo de Construtora não pode ser diferentes de ( 0, 1 ).
		EndIf
	EndIf
	
	//Valida Indicativo de Desoneração da Folha
	If Empty( C1E->C1E_DESFOL )
		Aadd( aLogErro, { "C1E_DESFOL", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If !( C1E->C1E_DESFOL $ ( "0|1|2" ) )
			Aadd( aLogErro, { "C1E_DESFOL", "000006", "C1E", nRecno} ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
		EndIf
	EndIf
	
	//Valida Registro Eletrônico de Empregados
	If Empty( C1E->C1E_REGELT )
		Aadd( aLogErro, { "C1E_REGELT", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If !( C1E->C1E_REGELT $ ( "0|1" ) )
			Aadd( aLogErro, { "C1E_REGELT", "000006", "C1E", nRecno} ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
		EndIf
	EndIf
	
	//Valida Tabelas de Rúbricas
	If Empty( C1E->C1E_MTBRUB )
		Aadd( aLogErro, { "C1E_MTBRUB", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If !( C1E->C1E_MTBRUB $ ( "0|1" ) )
			Aadd( aLogErro, { "C1E_MTBRUB", "000006", "C1E", nRecno} ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
		EndIf
	EndIf
	
	//Valida Número SIAFI
	If Alltrim( C8D->C8D_CODIGO ) == "85"
		If ! Empty( C1E->C1E_SITPF )
			Aadd( aLogErro, { "C1E_SITPF", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
		Else
	EndIf
	
	//Processo FAP
	If !Empty( C1E->C1E_PRFFAP ) 
		aCampos := {} 
		cChave  := C1E->C1E_PRFFAP + "1" //Para tabelas do E-Social verifico se o registro eh ativo
		xValRegTab( "C93", cChave, 5, aCampos, @aLogErro, cTod( "01/" + Substr( C1E->C1E_DTINI, 1, 2 ) + "/" + Substr( C1E->C1E_DTINI, 3, 4 ) ), { "C1E", "C1E_PRFFAP", nRecno } )
	EndIf   
	
	//Iden.Min/Lei
	If !Empty( C1E->C1E_SIGMIN )  
		If !( Alltrim( C1E->C1E_SIGMIN ) $ ( "CNAS|MEC|MS|MDS|LEI" ) )
			Aadd( aLogErro, { "C1E_SIGMIN", "000299", "C1E", nRecno } ) //000299 -  O Ministério / Lei que concedeu o certificado não pode ser diferente de ( CNAS, MEC, MS, MDS, LEI )
		EndIf
	EndIf
	
	//Nome do Contato
	If Empty( C1E->C1E_NOMCNT )
		Aadd( aLogErro, { "C1E_NOMCNT", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	EndIf
	
	//CPF do Contato
	If Empty( C1E->C1E_CPFCNT )
		Aadd( aLogErro, { "C1E_CPFCNT", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
	Else
		If !CGC( C1E->C1E_CPFCNT ,,.F.)
			Aadd( aLogErro, { "C1E_CPFCNT", "000005", "C1E", nRecno } ) //000005 - CPF/CNPJ Inconsistente
		EndIf
	EndIf
	
	//Fone Fixo
	If Empty( C1E->( C1E_DDDFON + C1E_FONCNT ) )
		Aadd( aLogErro, { "C1E_FONCNT", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML	
	EndIf
	
	//Fone Celular
	If Empty( C1E->( C1E_DDDCEL + C1E_CELCNT ) )
		Aadd( aLogErro, { "C1E_CELCNT", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML	
	EndIf
	                                    
	//Fax
	If Empty( C1E->( C1E_DDDFAX + C1E_FAXCNT ) )
		Aadd( aLogErro, { "C1E_FAXCNT", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML	
	EndIf
	
	//Informações de RPPS
	If ! Empty( C1E->C1E_RPPS )
		If !( C1E->C1E_RPPS $ ( "1|2" ) )
			Aadd( aLogErro, { "C1E_RPPS", "000006", "C1E", nRecno} ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
		EndIf
	EndIf
	
	//UF Ente Federativo
	If Empty(C1E->C1E_UF)
		Aadd( aLogErro, { "C1E->C1E_UF", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML	
	Else 
		aCampos := {}
		cChave  := C1E->C1E_UF
		xValRegTab( "C09", cChave, 3, aCampos, @aLogErro, cTod( "01/" + Substr( C1E->C1E_DTINI, 1, 2 ) + "/" + Substr( C1E->C1E_DTINI, 3, 4 ) ), { "C1E", "C1E_UF", nRecno } )
	EndIf

	//Municipio Ente Federativo
	If !Empty( C1E->C1E_MUN )
		aCampos := {}
		cChave  := C1E->C1E_MUN
		xValRegTab( "C07", cChave, 3, aCampos, @aLogErro, cTod( "01/" + Substr( C1E->C1E_DTINI, 1, 2 ) + "/" + Substr( C1E->C1E_DTINI, 3, 4 ) ), { "C1E", "C1E_MUN", nRecno } )
	EndIf
	
	                                                         
	//REGRA_VALIDA_EMAIL 
	If !Empty( C1E->C1E_EMAIL  )
		If ! xVldMail( C1E->C1E_EMAIL ) 
			Aadd( aLogErro, { "C1E_EMAIL", "000595", "C1E", nRecno } ) //000595 - Formato de e-mail não é válido.
		Endif	
	EndIf
	
	*/  
	
	/*-->>>REGRAS EXCLUIDAS DEVIDO O USO DO COMPLEMENTO DE EMPRESA NO ECF
	//----------------------------
	// Valido a Grid SoftwareHouse
	//----------------------------	
	DBSelectArea("CMR")
	CMR->( DBSetOrder(1) )
	If CMR->( MSSeek( xFilial("CMR") + C1E->C1E_ID + C1E->C1E_VERSAO ) )
		While CMR->(!Eof()) .and. CMR->(CMR_FILIAL + CMR_ID + CMR_VERSAO) == xFilial("CMR") + C1E->C1E_ID + C1E->C1E_VERSAO
			//CNPJ da SoftwareHouse
			If Empty(CRM->CRM_CNPJ)
				AADD(aLogErro,{"CRM_CNPJ","000010","CRM",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
						
			//Nome
			If Empty(CRM->CRM_NOME)
				AADD(aLogErro,{"CRM_NOME","000010","CRM",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
					
			//Contato	
			If Empty(CRM->CRM_CONTAT)
				AADD(aLogErro,{"CRM_CONTAT","000010","CRM",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
			
			//DDD
			If Empty(CRM->CRM_DDD)
				AADD(aLogErro,{"CRM_DDD","000010","CRM",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
			
			//Telefone
			If Empty(CRM->CRM_FONE)
				AADD(aLogErro,{"CRM_FONE","000010","CRM",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf

			CMR->(DBSkip())
		EndDo
	EndIf
	
	//-------------------------------------------
	// Valido a Grid Alíquotas do Ente Federativo
	//-------------------------------------------
	DBSelectArea("T07")
	T07->( DBSetOrder(1) )
	If T07->( MSSeek( xFilial("T07") + C1E->C1E_ID + C1E->C1E_VERSAO ) )
		While T07->(!Eof()) .and. T07->(T07_FILIAL + T07_ID + T07_VERSAO) == xFilial("T07") + C1E->C1E_ID + C1E->C1E_VERSAO
			
			//Tipo do Público Alvo
			If Empty( T07->T07_PBALVO )
				Aadd( aLogErro, { "T07_PBALVO", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
			Else
				If !( T07->T07_PBALVO $ ( "1|2|3|4|5|6" ) )
					Aadd( aLogErro, { "T07_PBALVO", "000006", "C1E", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
				EndIf
			EndIf
			
			//Descrição do Segurados Diferenciados
			If	T07->T07_PBALVO == "6" 
				If Empty(T07->T07_SEGDIF)
					AADD(aLogErro,{"T07_SEGDIF","000010","T07",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
				EndIf
			EndIf	
			
			//Alíquota Segurado
			If Empty(T07->T07_ALQSEG)
				AADD(aLogErro,{"T07_ALQSEG","000010","T07",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
				
			//Alíquota Normal	
			If Empty(T07->T07_ALQNOR)
				AADD(aLogErro,{"T07_ALQNOR","000010","T07",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
			
			//Alíquota Suplementar	
			If Empty(T07->T07_ALQSUP)
				AADD(aLogErro,{"T07_ALQSUP","000010","T07",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
			
			
			T07->(DBSkip())
		EndDo
	EndIf
	
	//--------------------------------------------------------
	// Valido a Grid Limites Remuneratórios do Ente Federativo
	//--------------------------------------------------------
	DBSelectArea("T08")
	T08->( DBSetOrder(1) )
	If T08->( MSSeek( xFilial("T08") + C1E->C1E_ID + C1E->C1E_VERSAO ) )
		While T08->(!Eof()) .and. T08->(T08_FILIAL + T08_ID + T08_VERSAO) == xFilial("T08") + C1E->C1E_ID + C1E->C1E_VERSAO
			//Identificação de subTeto
			If Empty( T08->T08_SUBTET )
				Aadd( aLogErro, { "T08_SUBTET", "000295", "C1E", nRecno } ) //000295 - Informação obrigatória para geração do arquivo XML
			Else
				If !( T08->T08_SUBTET $ ( "1|2|3|4" ) )
					Aadd( aLogErro, { "T08_SUBTET", "000006", "C1E", nRecno } ) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis" 
				EndIf
			EndIf
			
			//Valor subTeto
			If Empty(T08->T08_VALSUB)
				AADD(aLogErro,{"T08_VALSUB","000010","T08",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf
			
			//Idade Maior	
			If Empty(T08->T08_IDMAI )
				AADD(aLogErro,{"T08_IDMAI","000010","T08",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio."
			EndIf

			T08->(DBSkip())
		EndDo
	EndIf
	*/
	
	//Valida a Sessão dadosIsencao
	If !Empty(C1E->C1E_SIGMIN) .OR. !Empty(C1E->C1E_NRCERT) .OR. !Empty(C1E->C1E_DTEMCE) .OR. !Empty(C1E->C1E_DTVCCE) 
		If Empty(C1E->C1E_SIGMIN)
			aAdd( aLogErro, { "C1E_SIGMIN", "000658", "C1E", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C1E->C1E_NRCERT)
			aAdd( aLogErro, { "C1E_NRCERT", "000658", "C1E", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C1E->C1E_DTEMCE)
			aAdd( aLogErro, { "C1E_DTEMCE", "000658", "C1E", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf
		If Empty(C1E->C1E_DTVCCE)
			aAdd( aLogErro, { "C1E_DTVCCE", "000658", "C1E", nRecno } ) //Campo Inconsistente ou Vazio
		EndIf

	EndIf

	If TAFColumnPos( "C1E_MATRIZ" )
		//Valida se a Filial pode ser configurada como Matriz
		If C1E->C1E_MATRIZ
			VldMatriz( C1E->C1E_FILTAF, @cLogErro )
			If !Empty( cLogErro )
				aAdd( aLogErro, { "C1E_MATRIZ", cLogErro, "C1E", nRecno } )
			EndIf
		EndIf

		//Valida se a Filial pode ser configurada como SCP
		DBSelectArea( "CUW" )
		CUW->( DBSetOrder( 1 ) )
		CUW->( DBGoTop() )
		cLogErro := ""
		If CUW->( MsSeek( xFilial( "CUW" ) + C1E->C1E_ID ) )
			While CUW->( !Eof() ) .and. C1E->C1E_ID == CUW->CUW_ID
				VldFilSCP( CUW->CUW_ID, CUW->CUW_CODSCP, @cLogErro )
				If !Empty( cLogErro )
					aAdd( aLogErro, { "CUW_CODSCP", cLogErro, "CUW", CUW->( Recno() ) } )
				EndIf
				CUW->( DBSkip() )
			EndDo
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aLogErro ) > 0	
		RecLock( "C1E", .F. )
	    	C1E->C1E_STATUS := "1" 
	    MsUnlock()    
	Else
		RecLock( "C1E", .F. )
	    	C1E->C1E_STATUS := "0" 
	    MsUnlock()        
	EndIf  
EndIf
	
//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr( aLogErro )
EndIf	

Return( aLogErro )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafVldMatz

Função para validar se a Filial pode ser configurada como Matriz.

@Author	David Costa
@Since		16/02/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function TafVldMatz()

Local cLogErro	as character
Local lMatriz		as logical

cLogErro	:=	""
lMatriz	:=	.T.

If M->C1E_MATRIZ
	lMatriz := VldMatriz( M->C1E_FILTAF, @cLogErro )
	If !Empty( cLogErro )
		MsgAlert( xValStrEr( cLogErro ), STR0028 ) //"Atenção!"
	EndIf
EndIf

Return( lMatriz )

//-------------------------------------------------------------------
/*/{Protheus.doc} VldMatriz

Função interna para validar se a Filial pode ser configurada como Matriz.

@Param	cCodFilial	- Código da Filial que será validada
		cLogErro	- Log de erros da validação

@Author	David Costa
@Since		23/02/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function VldMatriz( cCodFilial, cLogErro )

Local cAliasQry	as character
Local cSelect		as character
Local cFrom		as character
Local cWhere		as character
Local lMatriz		as logical

cAliasQry	:=	GetNextAlias()
cSelect	:=	""
cFrom		:=	""
cWhere		:=	""
lMatriz	:=	.T.

//Verifica se a Filial é uma SCP
If FilialSCP( cCodFilial, cCodFilial )
	lMatriz := .F.
	cLogErro := "000893" //"Esta filial é uma SCP e por isso não pode ser parametrizada como matriz."
Else
	//Verifica no banco se na empresa já existe uma filial cadastrada como matriz
	//-------------------------------------------------------
	cSelect	:= " C1E_FILTAF "

	cFrom		:= RetSqlName( "C1E" ) + " C1E "

	cWhere		:= "    C1E_MATRIZ = 'T' "
	cWhere		+= "AND C1E_FILTAF <> '" + cCodFilial + "' "
	cWhere		+= "AND C1E_FILTAF LIKE '" + GetCodEmp( cCodFilial ) + "%' "
	cWhere		+= "AND C1E.D_E_L_E_T_ = '' "

	cSelect	:= "%" + cSelect + "%"
	cFrom		:= "%" + cFrom + "%"
	cWhere		:= "%" + cWhere + "%"

	BeginSql Alias cAliasQry
		SELECT
			%Exp:cSelect%
		FROM
			%Exp:cFrom%
		WHERE
			%Exp:cWhere%
	EndSql

	//-------------------------------------------------------
	DBSelectArea( cAliasQry )
	While ( cAliasQry )->( !Eof() )
		lMatriz := .F.
		cLogErro := "000894" //"Já existe uma Filial cadastrada como Matriz e só é permitida uma Filial Matriz por empresa."
		Exit
	EndDo
	( cAliasQry )->( DBCloseArea() )
EndIf

Return( lMatriz )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafVldSCP

Função para validar se a Filial pode ser configurada como SCP.

@Author	David Costa
@Since		17/02/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function TafVldSCP()

Local cLogErro	as character
Local lSCP			as logical

cLogErro	:=	""
lSCP		:=	.T.

If !Empty( M->CUW_CODSCP )
	lSCP := VldFilSCP( M->C1E_ID, M->CUW_CODSCP, @cLogErro )
	If !Empty( cLogErro )
		MsgAlert( xValStrEr( cLogErro ), STR0028 ) //"Atenção!"
	EndIf
EndIf

Return( lSCP )

//-------------------------------------------------------------------
/*/{Protheus.doc} VldFilSCP

Função interna para validar se a Filial pode ser configurada como SCP.

@Param	cCodFilial	- Código da Filial Ostensiva
		cCodFilSCP	- Código da Filial SCP
		cLogErro	- Log de erros da validação

@Author	David Costa
@Since		24/02/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function VldFilSCP( cCodFilial, cCodFilSCP, cLogErro )

Local lSCP			as logical
Local lMesmaEmp	as logical
Local lSCPMatriz	as logical

lSCP		:=	.T.
lMesmaEmp	:=	.T.
lSCPMatriz	:=	.F.

If cCodFilSCP == cCodFilial
	lSCP := .F.
	cLogErro := "000898" //"Esta filial não pode ser associada como SCP dela mesma."
ElseIf FilialSCP( cCodFilSCP, cCodFilial )
	lSCP := .F.
	cLogErro := "000895" //"Esta filial já está configurada como SCP de outra filial."
ElseIf FilOstensi( cCodFilSCP )
	lSCP := .F.
	cLogErro := "000899" //"Uma filial sócio ostensivo não pode ser associada como filial SCP."
ElseIf FilialSCP( cCodFilial, cCodFilial )
	lSCP := .F.
	cLogErro := "000900" //"Uma filial SCP não pode ser sócio ostensivo de outra filial SCP."
Else
	VldEmpMatz( cCodFilial, cCodFilSCP, @lMesmaEmp, @lSCPMatriz )

	If !lMesmaEmp
		lSCP := .F.
		cLogErro := "000896" //"A filial SCP precisa ser da mesma empresa da filial do sócio ostensivo."
	ElseIf lSCPMatriz
		lSCP := .F.
		cLogErro := "000897" //"A filial matriz não pode ser relacionada como SCP."
	EndIf
EndIf

Return( lSCP )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodEmp

Retorna o código da Empresa da Filial.

@Param		cCodFilial - Código da Filial

@Return	cEmp - Código da Empresa

@Author	David Costa
@Since		17/02/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function GetCodEmp( cCodFilial )

Local cEmp	as character

cEmp	:=	""

DBSelectArea( "XX8" )
XX8->( DBSetOrder( 1 ) )
XX8->( DBGoTop() )
While XX8->( !Eof() )
	If StrTran( XX8->( XX8_EMPR + XX8_UNID + XX8_CODIGO ), " ", "" ) == StrTran( cCodFilial, " ", "" )
		cEmp := AllTrim( XX8->XX8_EMPR )
		Exit
	EndIf
	XX8->( DBSkip() )
EndDo

Return( cEmp )

//-------------------------------------------------------------------
/*/{Protheus.doc} FilialSCP

Verifica se a Filial é uma SCP.

@Param	cCodFilSCP	- Código da Filial SCP
		cCodFilial	- Código da Filial Ostensiva

@Author	David Costa
@Since		17/02/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function FilialSCP( cCodFilSCP, cCodFilial )

Local cAliasQry	as character
Local cSelect		as character
Local cFrom		as character
Local cWhere		as character
Local lSCP			as logical

Default cCodFilial	:=	Space( 1 )

cAliasQry	:=	GetNextAlias()
cSelect	:=	""
cFrom		:=	""
cWhere		:=	""
lSCP		:=	.F.

cSelect	:= " CUW_CODSCP "

cFrom		:= RetSqlName( "CUW" ) + " CUW "

cWhere		:= "    CUW_CODSCP = '" + cCodFilSCP + "' "
cWhere		+= "AND CUW.D_E_L_E_T_ = '' "
cWhere		+= "AND CUW_ID <> '" + cCodFilial + "' "

cSelect	:= "%" + cSelect + "%"
cFrom		:= "%" + cFrom + "%"
cWhere		:= "%" + cWhere + "%"

BeginSql Alias cAliasQry
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
EndSql

//-------------------------------------------------------
DBSelectArea( cAliasQry )
While ( cAliasQry )->( !Eof() )
	lSCP := .T.
	Exit
EndDo
( cAliasQry )->( DBCloseArea() )

Return( lSCP )

//-------------------------------------------------------------------
/*/{Protheus.doc} VldEmpMatz

Valida se a Filial é da mesma empresa e se a SCP é Matriz.

@Param	cCodFilial	- Código da Filial
		cCodFilSCP	- Código da Filial SCP
		lMesmaEmp	- Retorna .T. se as Filiais forem da mesma Empresa
		lSCPMatriz	- Retorna .T. se a SCP for uma Filial Matriz

@Author	David Costa
@Since		02/03/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function VldEmpMatz( cCodFilial, cCodFilSCP, lMesmaEmp, lSCPMatriz )

Local cAliasQry	as character
Local cSelect		as character
Local cFrom		as character
Local cWhere		as character

cAliasQry	:=	GetNextAlias()
cSelect	:=	""
cFrom		:=	""
cWhere		:=	""

cSelect	:= " C1E.C1E_FILTAF FIL_OSTENS, C1E2.C1E_FILTAF FIL_SCP, C1E2.C1E_MATRIZ SCP_MATRIZ "

cFrom		:= RetSqlName( "C1E" ) + " C1E, " + RetSqlName( "C1E" ) + " C1E2 "

cWhere		:= "    C1E.C1E_ID = '" + cCodFilial + "' "
cWhere		+= "AND C1E.D_E_L_E_T_ = '' "
cWhere		+= "AND C1E2.C1E_ID = '" + cCodFilSCP + "' "
cWhere		+= "AND C1E2.D_E_L_E_T_ = '' "

cSelect	:= "%" + cSelect + "%"
cFrom		:= "%" + cFrom + "%"
cWhere		:= "%" + cWhere + "%"

BeginSql Alias cAliasQry
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
EndSql

DBSelectArea( cAliasQry )
While ( cAliasQry )->( !Eof() )
	//Valida se as Filiais são da mesma Empresa
	lMesmaEmp := Iif( ( GetCodEmp( ( cAliasQry )->FIL_OSTENS ) == GetCodEmp( ( cAliasQry )->FIL_SCP ) ), .T., .F. )

	//Valida se a Filial SCP é uma Filial Matriz
	lSCPMatriz := Iif( ( ( cAliasQry )->SCP_MATRIZ $ "T" ), .T., .F. )

	( cAliasQry )->( DBSkip() )
EndDo
( cAliasQry )->( DBCloseArea() )

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} FilOstensi

Verifica se a Filial é uma Filial Sócio Ostensivo.

@Param cCodFilial - Código da Filial Ostensiva

@Author	David Costa
@Since		02/03/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Static Function FilOstensi( cCodFilial )

Local cAliasQry	as character
Local cSelect		as character
Local cFrom		as character
Local cWhere		as character
Local lOstensivo	as logical

cAliasQry	:=	GetNextAlias()
cSelect	:=	""
cFrom		:=	""
cWhere		:=	""
lOstensivo	:=	.F.

cSelect	:= " CUW_CODSCP "

cFrom		:= RetSqlName( "CUW" ) + " CUW "

cWhere		:= "    CUW.D_E_L_E_T_ = '' "
cWhere		+= "AND CUW_ID = '" + cCodFilial + "' "

cSelect	:= "%" + cSelect + "%"
cFrom		:= "%" + cFrom + "%"
cWhere		:= "%" + cWhere + "%"

BeginSql Alias cAliasQry
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%Exp:cWhere%
EndSql

//-------------------------------------------------------
DBSelectArea( cAliasQry )
While ( cAliasQry )->( !Eof() )
	lOstensivo := .T.
	Exit
EndDo
( cAliasQry )->( DBCloseArea() )

Return( lOstensivo )

//-------------------------------------------------------------------
/*/{Protheus.doc} A050Am1x1

Descrição da função...

@Author	Gustavo G. Rueda
@Since		05/09/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function A050Am1x1( cAlias, nRecno, nOpc, lAutomato, lSubstituir )

Local nX		as numeric
Local aSM0		as array
Local aGrvC1E	as array
Local lInsert	as logical

Default cAlias		:=	""
Default nRecno		:=	0
Default nOpc			:=	0
Default lAutomato		:=	.F.
Default lSubstituir	:=	.F.

nX			:=	0
aSM0		:=	{}
aGrvC1E	:=	{}
lInsert	:=	.T.

If lAutomato .or. MsgYesNo( STR0032, STR0033 ) //##"Confirma o processamento automático de amarração 1 x 1 das Filiais desta Empresa para o TAF?" ##"Confirmação..."
	DBSelectArea( "C1E" )
	DBSetOrder( 3 )

	aSM0 := FWLoadSM0( .T. )

	For nX := 1 to Len( aSM0 )
		lInsert := .T.

		If aSM0[nX,SM0_GRPEMP] == cEmpAnt .and. aSM0[nX,SM0_USEROK] .and. ( ValType( aSM0[nX,SM0_EMPOK] ) == "U" .or. aSM0[nX,SM0_EMPOK] )
			If C1E->( MsSeek( xFilial( "C1E" ) + PadR( aSM0[nX,SM0_CODFIL], FWGETTAMFILIAL ) ) )
				If !lAutomato
					If MsgYesNo( STR0034 + " [" + cEmpAnt + " / " + aSM0[nX,SM0_CODFIL] + "]; " + STR0035, STR0033 ) //##"Já existe um complemento para a Empresa/Filial" ##"Deseja realmente substituir as informações já cadastradas? Será criado um novo registro com o mínimo de informações em substituição a este!" ##"Confirmação..."
						RecLock( "C1E", .F. )
						C1E->( DBDelete(), MsUnLock(), DBCommit() )
					Else
						lInsert := .F.
					EndIf
				Else
					If lSubstituir
						RecLock( "C1E", .F. )
						C1E->( DBDelete(), MsUnLock(), DBCommit() )
					Else
						lInsert := .F.
					EndIf
				EndIf
			EndIf

			If lInsert
				aGrvC1E := {	{ "C1E_FILTAF", aSM0[nX,SM0_CODFIL] },;
								{ "C1E_CODFIL", cEmpAnt + aSM0[nX,SM0_CODFIL] } }
				A050Insert( .F., "", "", "", { aGrvC1E } )
			EndIf
		EndIf
	Next nX
EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} A050Insert

Função utilizada para INSERT na C1E via Model.

@Param	lJob		-	Flag de chamada via JOB
		cEmp		-	Código da Empresa
		cFil		-	Código da Filial
		cSemaforo	-	Semáforo para tratar acesso exclusivo ao ambiente
		aGrv		-	Array com as informações a serem inseridas

@Author	Gustavo G. Rueda
@Since		05/09/2016
@Version	1.0
/*/
//-------------------------------------------------------------------
Function A050Insert( lJob, cEmp, cFil, cSemaforo, aGrv )

Local oModelC1E	as object
Local nX			as numeric
Local nY			as numeric
Local nErase		as numeric
Local nHandle		as numeric

oModelC1E	:=	Nil
nX			:=	0
nY			:=	0
nErase		:=	0
nHandle	:=	0

If lJob
	ConOut( "TAFA050:A050Insert(I): " + DToS( Date() ) + " " + Time() + " -> " + "Processando atualização <Amarração dos Estabelecimentos> [ " + cEmp + "/" + cFil + " ]" )

	If File( cSemaforo )
		FErase( cSemaforo )
	EndIf

	nHandle := FCreate( cSemaforo )

	//Redefino o ambiente para a empresa passada como parâmetro
	RPCClearEnv()
	RPCSetType( 3 )
	RPCSetEnv( cEmp, cFil,,, "TAF" )
EndIf

oModelC1E := FWLoadModel( "TAFA050" )
oModelC1E:SetOperation( MODEL_OPERATION_INSERT )
oModelC1E:Activate()

For nX := 1 to Len( aGrv )
	For nY := 1 to Len( aGrv[nX] )
		oModelC1E:LoadValue( "MODEL_C1E", aGrv[nX,nY,1], aGrv[nX,nY,2] )
	Next nY
Next nX

FWFormCommit( oModelC1E )
oModelC1E:DeActivate()

If lJob
	FClose( nHandle )
	nErase := FErase( cSemaforo )
	ConOut( "TAFA050:A050Insert(F): " + DToS( Date() ) + " " + Time() + " -> " + "Processando atualização <Amarração dos Estabelecimentos> [ " + cEmp + "/" + cFil + " ] - (" + StrZero( Len( aGrv ), 3 ) + ") REGISTROS" )
EndIf

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF050Format

Formata os campos de data ini e fim do registro S-1000

@Param cValorXml - Valor a ser formatado
@Return cFormatValue - Valor já formatado

@author Evandro dos Santos
@since 12/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TAF050Format(cValorXml)

	Local cFormatValue, cRet := ''

	cFormatValue := StrTran( StrTran( cValorXml, "-", "" ), "/", "")
	cRet := Substr(cFormatValue, 5, 2) + Substr(cFormatValue, 1,4)

Return( cRet )
