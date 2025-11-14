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
Function TAFA050()          

Private oBrw	as object

oBrw	:=	FWmBrowse():New()

//O fonte TAFA050, consta no pacote liberado pelo TAF, para atender ao dicionario da versao 11.80            
//Por conta das modificacoes sofridas para atender ao Esocial, devemos proteger o fonte, para que os usuarios
//que o utulizem na versão 11.80, nao sejam atingidos pelas modifcacoes recentes     

/*
Leandro Prado - 20/06/2014
Inicialmente essa verificação foi feita verificando se o campo C1E_ATIVO existia na base de dados,
já que esse campo passou a existir a partir das modificações para atender o eSocial.
Porém, se o usuário entra no sistema a partir do SIGAMDI e troca para o módulo 84 (TAF), ocorria
errorlog, devido ao fato de no momento que se acessa os menus não podermos acessar a SX3.
Como nesse momento só é possível acessar SX6, verificamos então a existencia do parametro
MV_TAFTALI que também surgiu a partir do eSocial.
*/             
           
Static lFieldC1E := Iif(SuperGetMV("MV_TAFTALI", .T., Nil) <> .F., .T., .F.)

oBrw:SetDescription( STR0001 ) //Complemento do Cadastro de Estabelecimentos
oBrw:SetAlias( 'C1E' )
oBrw:SetMenuDef( 'TAFA050' ) 

If lFieldC1E

	oBrw:SetFilterDefault( "C1E_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	oBrw:AddLegend( "C1E_EVENTO == 'I' ", "GREEN", STR0013 ) //'Registro Incluido'
	oBrw:AddLegend( "C1E_EVENTO == 'A' ", "YELLOW", STR0014 ) //'Registro Alterado'
	oBrw:AddLegend( "C1E_EVENTO == 'E' ", "RED", STR0015 ) //"Registro Excluido"

EndIf

oBrw:Activate()  

Return ( Nil ) 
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

If lFieldC1E
	aFuncao := { { "" , "TAF050Xml",  "1" },  { "" , "Taf050Vld" , "2" }, { "" , "xFunHisAlt( 'C1E' , 'TAFA050' )", "3" } }
	
	lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )
	
	If lMenuDif
		ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA050' OPERATION 2 ACCESS 0
	Else
		aRotina	:=	xFunMnuTAF( "TAFA050" , , aFuncao)
	EndIf
Else
	aRotina	:=	xFunMnuTAF( "TAFA050")
EndIf

Return aRotina 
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
Local oStruT07	as object
Local oStruT08	as object
Local oModel		as object

oStruC1E	:=	FWFormStruct( 1, "C1E" )
oStruC1F	:=	FWFormStruct( 1, "C1F" )
oStruCR9	:=	Nil
oStruCRM	:=	Nil
oStruCUW	:=	Nil
oStruCZR	:=	Nil
oStruT07	:=	Nil
oStruT08	:=	Nil
oModel		:=	Nil

If lFieldC1E

	oStruCR9 := FWFormStruct( 1, 'CR9' )
	oStruCRM := FWFormStruct( 1, 'CRM' ) 
	oStruCUW := FWFormStruct( 1, 'CUW' )
	oStruCZR := FWFormStruct( 1, 'CZR' )
	oStruT07 := FWFormStruct( 1, 'T07' )
	oStruT08 := FWFormStruct( 1, 'T08' )

	oModel := MPFormModel():New( "TAFA050",, { |oModel| ValidModel( oModel ) }, { |oModel| SaveModel( oModel ) } )

	lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
	
	If lVldModel
		oStruC1E:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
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
	
	oModel:AddGrid( 'MODEL_T07', 'MODEL_C1E', oStruT07 )
	oModel:GetModel( 'MODEL_T07' ):SetOptional( .T. )
	oModel:GetModel( 'MODEL_T07' ):SetUniqueLine( { 'T07_PBALVO' } )
	
	oModel:AddGrid( 'MODEL_T08', 'MODEL_C1E', oStruT08 )
	oModel:GetModel( 'MODEL_T08' ):SetOptional( .T. )
	oModel:GetModel( 'MODEL_T08' ):SetUniqueLine( { 'T08_SUBTET' } )

	oModel:SetRelation( 'MODEL_CR9', { { 'CR9_FILIAL', 'xFilial( "CR9" )' }, { 'CR9_ID', "C1E_ID" }, { 'CR9_VERSAO', "C1E_VERSAO" }, { 'CR9_ATIVO', "C1E_ATIVO" } }, CR9->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_C1F', { { 'C1F_FILIAL', 'xFilial( "C1F" )' }, { 'C1F_ID', "C1E_ID" }, { 'C1F_VERSAO', "C1E_VERSAO" }, { 'C1F_ATIVO', "C1E_ATIVO" } }, C1F->( IndexKey( 1 ) ) ) 
	oModel:SetRelation( 'MODEL_CUW', { { 'CUW_FILIAL', 'xFilial( "CUW" )' }, { 'CUW_ID', "C1E_ID" }, { 'CUW_VERSAO', "C1E_VERSAO" }, { 'CUW_ATIVO', "C1E_ATIVO" } }, CUW->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_CZR', { { 'CZR_FILIAL', 'xFilial( "CZR" )' }, { 'CZR_ID', "C1E_ID" }, { 'CZR_VERSAO', "C1E_VERSAO" }, { 'CZR_ATIVO', "C1E_ATIVO" } }, CZR->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_CRM', { { 'CRM_FILIAL', 'xFilial( "CRM" )' }, { 'CRM_ID', "C1E_ID" }, { 'CRM_VERSAO', "C1E_VERSAO" } }, CRM->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_T07', { { 'T07_FILIAL', 'xFilial( "T07" )' }, { 'T07_ID', "C1E_ID" }, { 'T07_VERSAO', "C1E_VERSAO" } }, T07->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_T08', { { 'T08_FILIAL', 'xFilial( "T08" )' }, { 'T08_ID', "C1E_ID" }, { 'T08_VERSAO', "C1E_VERSAO" } }, T08->( IndexKey( 1 ) ) )
	
Else

	oModel 	:= 	MPFormModel():New( 'TAFA050' )
	
	oModel:AddFields('MODEL_C1E', /*cOwner*/, oStruC1E)
	oModel:AddGrid('MODEL_C1F', 'MODEL_C1E', oStruC1F)
	oModel:GetModel( 'MODEL_C1F' ):SetOptional( .T. )
	oModel:GetModel( 'MODEL_C1F' ):SetUniqueLine( { 'C1F_UFST', 'C1F_IEST' , 'C1F_VALIDA' } )
	
	oModel:SetRelation( 'MODEL_C1F', { { 'C1F_FILIAL', 'xFilial( "C1F" )' } , { 'C1F_ID' , "C1E_ID" } }, C1F->( IndexKey( 1 ) ) )
	oModel:GetModel( 'MODEL_C1E' ):SetPrimaryKey( { "C1E_CODFIL" , "C1E_DTINI" , "C1E_DTFIN" } )

EndIF

Return ( oModel )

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
Local oStruC1E	as object
Local oStruC1F	as object
Local oStruC1Ea	as object
Local oStruC1Eb	as object
Local oStruC1Ec	as object
Local oStruC1Ed	as object
Local oStruC1Ee	as object
Local oStruC1Ef	as object
Local oStruC1Eg	as object
Local oStruCUW	as object
Local oStruCR9	as object
Local oStruCRM	as object
Local oStruT07	as object
Local oStruT08	as object
Local oStruCZR	as object
Local oView		as object
Local cCmpFil		as character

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
oStruCRM	:=	Nil
oStruT07	:=	Nil
oStruT08	:=	Nil
oStruCZR	:=	FWFormStruct( 2, "CZR" )
oView		:=	FWFormView():New()
cCmpFil	:=	""

oStruC1E :RemoveField("CE1_IDTENT")
oStruCR9 :RemoveField("CR9_VERSAO")
oStruCR9 :RemoveField("CR9_ATIVO")
oStruC1F :RemoveField("C1F_ATIVO")
oStruCUW :RemoveField("CUW_ATIVO")
oStruCZR :RemoveField("CZR_ID")
oStruCZR :RemoveField("CZR_IDOBRI")
oStruCZR :RemoveField("CZR_ATIVO")

oView:SetModel( oModel )

If lFieldC1E

	oStruCRM  := FWFormStruct( 2, 'CRM' )
	oStruT07  := FWFormStruct( 2, 'T07' )
	oStruT08  := FWFormStruct( 2, 'T08' )
	
	cCmpFil := 'C1E_ID|C1E_VERSAO|C1E_FILTAF|C1E_CODFIL|C1E_CODFEB|C1E_DTINI|C1E_DTFIN|C1E_NOME|C1E_CLAFIS|C1E_DCLAFI|C1E_NATJUR|C1E_DNATJU|C1E_INCOOP|C1E_INCONS|C1E_DESFOL|C1E_REGELT|C1E_MTBRUB|C1E_SIAFI|C1E_ISEMUL|C1E_CRT|C1E_VERANT|'

	If TAFColumnPos( "C1E_MATRIZ" )
		cCmpFil += "C1E_MATRIZ|"
	EndIf

	oStruC1Ea := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informacoes do Estabelecimento

	If TAFColumnPos( "C1E_MATRIZ" )
		oStruC1Ea:SetProperty( "C1E_MATRIZ", MVC_VIEW_ORDEM, "06" )
	EndIf

	cCmpFil := 'C1E_NOMCNT|C1E_CPFCNT|C1E_DDDFON|C1E_FONCNT|C1E_DDDCEL|C1E_CELCNT|C1E_EMAIL|'
	oStruC1Eb := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Contato do Estabelecimento
	
	cCmpFil := 'C1E_FAP|C1E_PRFFAP|C1E_DPRFFA|'
	oStruC1Ec := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder FAP
	                                      
	cCmpFil := 'C1E_SIGMIN|C1E_NRCERT|C1E_DTEMCE|C1E_DTVCCE|C1E_NRPRRE|C1E_DTPRRE|C1E_DTDOU|C1E_PAGDOU|'
	oStruC1Ed := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Dados de Isencao
		                                      
	cCmpFil := 'C1E_SITESP|C1E_SITPF|'
	oStruC1Ee := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações Complementares
		                                      
	cCmpFil := 'C1E_RPPS|C1E_UF|C1E_DUF|C1E_CODMUN|C1E_DCODMU|'
	oStruC1Ef := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Informações RPPS
	
	cCmpFil := 'C1E_PROTUL|'
	oStruC1Eg := FwFormStruct( 2, 'C1E', {|x| AllTrim( x ) + "|" $ cCmpFil } ) //Campos do folder Protocolo de Transmissão
	
	oView:AddField( 'VIEW_C1Ea', oStruC1Ea, 'MODEL_C1E' )
	oView:AddField( 'VIEW_C1Eb', oStruC1Eb, 'MODEL_C1E' )
	oView:AddField( 'VIEW_C1Ec', oStruC1Ec, 'MODEL_C1E' )
	oView:AddField( 'VIEW_C1Ed', oStruC1Ed, 'MODEL_C1E' )
	oView:AddField( 'VIEW_C1Ee', oStruC1Ee, 'MODEL_C1E' )
	oView:AddField( 'VIEW_C1Ef', oStruC1Ef, 'MODEL_C1E' )
	oView:AddField( 'VIEW_C1Eg', oStruC1Eg, 'MODEL_C1E' )

	oView:AddGrid( 'VIEW_C1F', oStruC1F, 'MODEL_C1F' )
	oView:EnableTitleView( 'VIEW_C1F', STR0002 ) //Cadastro de Inscrição do Estabelecimento Substituto
		
	oView:AddGrid( 'VIEW_CUW', oStruCUW, 'MODEL_CUW' )
	oView:EnableTitleView( 'VIEW_CUW', "SCP" ) //SCP
		
	oView:AddGrid( 'VIEW_CRM', oStruCRM, 'MODEL_CRM' )
	oView:EnableTitleView( 'VIEW_CRM', STR0011 ) //Informações da Software House
	
	oView:AddGrid( 'VIEW_T07', oStruT07, 'MODEL_T07' )
	oView:EnableTitleView( 'VIEW_T07', STR0019 ) //Informações das Alíquotas do Ente Federativo
			
	oView:AddGrid( 'VIEW_T08', oStruT08, 'MODEL_T08' )
	oView:EnableTitleView( 'VIEW_T08', STR0020) //Informações dos Limites remuneratórios do Ente Federativo
	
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
	
	oView:AddSheet( 'FOLDER2', 'ABA01', STR0007 ) //"Informações FAP"
	oView:CreateHorizontalBox( 'C1Ec', 100,,, 'FOLDER2', 'ABA01' )
	
	oView:AddSheet( 'FOLDER2', 'ABA02', STR0008 ) //"Dados de Isenção"
	oView:CreateHorizontalBox( 'C1Ed', 100,,, 'FOLDER2', 'ABA02' )
	
	oView:AddSheet( 'FOLDER2', 'ABA03', STR0011 ) //"Informações da Software House"
	oView:CreateHorizontalBox( 'CRM', 100,,, 'FOLDER2', 'ABA03' )
	
	oView:AddSheet( 'FOLDER2', 'ABA04', STR0017 ) //"Informações Complementares"
	oView:CreateHorizontalBox( 'C1Ee', 100,,, 'FOLDER2', 'ABA04' )
	
	oView:AddSheet( 'FOLDER2', 'ABA05', STR0018 ) //"Informações RPPS"
	oView:CreateHorizontalBox( 'C1Ef', 32,,, 'FOLDER2', 'ABA05' )
	oView:CreateHorizontalBox( 'PAINEL_T07', 34,,, 'FOLDER2', 'ABA05' )
	oView:CreateHorizontalBox( 'PAINEL_T08', 34,,, 'FOLDER2', 'ABA05' )
	
	//Aba03
	oView:CreateHorizontalBox( 'C1Eg', 100,,, 'FOLDER_GERAL', 'ABA03' )
	
	//Aba06
	oView:AddGrid( 'VIEW_CR9', oStruCR9, 'MODEL_CR9' )
	
	//Aba07
	oView:AddGrid( 'VIEW_CZR', oStruCZR, 'MODEL_CZR' )

	oView:SetOwnerView( 'VIEW_C1Ea' , 'C1Ea')
	oView:SetOwnerView( 'VIEW_C1Eb' , 'C1Eb')
	oView:SetOwnerView( 'VIEW_C1Ec' , 'C1Ec')
	oView:SetOwnerView( 'VIEW_C1Ed' , 'C1Ed')
	oView:SetOwnerView( 'VIEW_C1Ee' , 'C1Ee')
	oView:SetOwnerView( 'VIEW_C1Ef' , 'C1Ef')
	oView:SetOwnerView( 'VIEW_C1Eg' , 'C1Eg')
	oView:SetOwnerView( 'VIEW_CRM'  , 'CRM')
	oView:SetOwnerView( 'VIEW_CZR'  , 'CZR')
	oView:SetOwnerView( 'VIEW_CR9'  , 'CR9')
	
	//oView:SetOwnerView( 'VIEW_CR9' , 'PAINEL_FOLDER1_INFERIOR1' )
	oView:SetOwnerView( 'VIEW_C1F' , 'PAINEL_FOLDER1_INFERIOR2' ) 
	oView:SetOwnerView( 'VIEW_CUW' , 'PAINEL_FOLDER1_INFERIOR3' )
	//oView:SetOwnerView( 'VIEW_CZR' , 'PAINEL_FOLDER1_INFERIOR4' )
	oView:SetOwnerView( 'VIEW_T07' , 'PAINEL_T07' )
	oView:SetOwnerView( 'VIEW_T08' , 'PAINEL_T08' )
		
	lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )
	
	If !lMenuDif
		xFunRmFStr( oStruC1Ea, "C1E" )   
	EndIf
	
Else
	
	oView:AddField( 'VIEW_C1E', oStruC1E, 'MODEL_C1E' )
	oView:EnableTitleView( 'VIEW_C1E', STR0001 ) //Complemento do Cadastro de Estabelecimentos
	
	oView:AddGrid ( 'VIEW_C1F', oStruC1F, 'MODEL_C1F' )
	oView:EnableTitleView( 'VIEW_C1F', STR0002 ) //Cadastro de Inscrição do Estabelecimento Substituto
	
	oView:CreateHorizontalBox( 'FIELDSC1E', 65 )
	oView:CreateHorizontalBox( 'GRIDC1F', 35 )
	oView:SetOwnerView( 'VIEW_C1E', 'FIELDSC1E' )
	oView:SetOwnerView( 'VIEW_C1F', 'GRIDC1F' )

EndIf	

Return oView  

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
Local nlI			as numeric
Local nlJ			as numeric
Local aIncons		as array
Local aRules		as array
Local aChave		as array
Local aTel			as array
Local lRet			as logical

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
nlI			:=	0
nlJ			:=	0
aIncons	:=	{}
aRules		:=	{}
aChave		:=	{}
aTel		:=	{}
lRet		:=	.F.

oDados		:=	oXML
lVldModel	:=	.T. //Caso a chamada seja via integração, seto a variável de controle de validação como .T.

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
		
Begin Transaction	
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'C1E', 7, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA050', cCmpsNoUpd, 2 )		    	      				     		    	      	    		    		    		    		    																					
																
			//Carrego array com os campos De/Para de gravacao das informacoess
			aRules := TAF050Rul( cTagOper )								                
	        		
			//Quando se tratar de uma Exclusao direta apenas preciso realizar 
			//o Commit(), nao eh necessaria nenhuma manutencao nas informacoes
			If nOpc <> 5 
			   	oModel:LoadValue( "MODEL_C1E", "C1E_FILTAF", C1E->C1E_FILTAF )
				oModel:LoadValue( "MODEL_C1E", "C1E_CODFIL", C1E->C1E_CODFIL )															
	            			
				//Rodo o aRules para gravar as informacoes
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_C1E", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
				Next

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

					oModel:LoadValue( "MODEL_CRM", "CRM_CNPJ"  , FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/cnpjSoftHouse", "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CRM", "CRM_NOME"  , FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/nmRazao"        , "C", .F., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CRM", "CRM_CONTAT", FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/nmCtt"      , "C", .F., @aIncons, .F. ) )

					aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/telefone" , {3,12} )
 					oModel:LoadValue( "MODEL_CRM", "CRM_DDD"   , FTafGetVal( aTel[1], "C", .T., @aIncons, .F. ) )
 					oModel:LoadValue( "MODEL_CRM", "CRM_FONE"  , FTafGetVal( aTel[2], "C", .T., @aIncons, .F. ) )

 					oModel:LoadValue( "MODEL_CRM", "CRM_MUN", FTafGetVal( FGetIdInt( "uf", "codMunicipio",;
 					                                                                  cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/uf",;
 					                                                                  cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/codMunicipio"), "C", .T., @aIncons, .F. ) )

 					oModel:LoadValue( "MODEL_CRM", "CRM_UF",  FTafGetVal( FGetIdInt( "uf"          , "",;
 					                                                                  cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/uf")          , "C", .T., @aIncons, .F. ) )

 					oModel:LoadValue( "MODEL_CRM", "CRM_MAIL", FTafGetVal( cCabec + cTagOper + "/infoCadastro/softwareHouse[" + cValToChar(nlJ)+ "]/email", "C", .F., @aIncons, .F. ) )

					nlJ ++

				EndDo

			EndIf

			//Efetiva a operacao desejada
			FWFormCommit( oModel )	 
			lRet := .T.							 			   
	
		oModel:DeActivate()		         			    								 				
	EndIf                                                                           	
End Transaction  	

//Zerando os arrays e os Objetos utilizados no processamento
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil    

oModel     := Nil
      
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
Static Function TAF050Rul( cTagOper )

Local cCabec	as character
Local aRull	as array
Local aTel		as array
Local lIncAlt	as logical

cCabec		:=	"/eSocial/evtInfoEmpregador/infoEmpregador"
aRull		:=	{}
aTel		:=	{}
lIncAlt	:=	.F.

If cTagOper ==  "/inclusao"
    
	Aadd( aRull, { "C1E_DTINI", cCabec + cTagOper + "/idePeriodo/iniValid", "C", .F. } )   //dtiniValid
	Aadd( aRull, { "C1E_DTFIN", cCabec + cTagOper + "/idePeriodo/fimValid", "C", .F. } )   //dtfimValid    	
	lIncAlt := .T.	                       
	
ElseIf cTagOper ==  "/alteracao"
	Aadd( aRull, { "C1E_DTINI", cCabec + cTagOper + "/novaValidade/dtiniValid", "C", .F. } ) //dtiniValid
	Aadd( aRull, { "C1E_DTFIN", cCabec + cTagOper + "/novaValidade/dtfimValid", "C", .F. } ) //dtfimValid    			
	lIncAlt := .T.   
	
ElseIf cTagOper ==  "/exclusao"
	Aadd( aRull, { "C1E_DTINI", cCabec + cTagOper + "/idePeriodo/dtiniValid", "C", .F. } ) //dtiniValid
	Aadd( aRull, { "C1E_DTFIN", cCabec + cTagOper + "/idePeriodo/dtfimValid", "C", .F. } ) //dtfimValid    				
	
EndIf

//Campos apenas para inclusao / exclusao
If lIncAlt      

	Aadd( aRull, { "C1E_NOME", cCabec + cTagOper + "/infoCadastro/nmRazao", "C", .F. } ) //nmRazao"
	Aadd( aRull, { "C1E_CLAFIS", +;
					FGetIdInt( "classTrib", , +;
					cCabec + cTagOper + "/infoCadastro/classTrib" ), "C", .T. } ) //classTrib

	Aadd( aRull, { "C1E_NATJUR", FGetIdInt( "natJurid", , cCabec + cTagOper + "/infoCadastro/natJurid" ), "C", .T. } ) //natJurid
	Aadd( aRull, { "C1E_CNAE"  , cCabec + cTagOper + "/infoCadastro/cnaePreponderante"                        , "C", .F. } ) //cnaePreponderante
	Aadd( aRull, { "C1E_INCOOP", cCabec + cTagOper + "/infoCadastro/indCoop"                           , "C", .F. } ) //indCoop
	Aadd( aRull, { "C1E_INCONS", cCabec + cTagOper + "/infoCadastro/indConstr"                           , "C", .F. } ) //indConstr
	
	Aadd( aRull, { "C1E_ALIRAT", cCabec + cTagOper + "/infoCadastro/aliqRat/aliqRat"        , "N", .F. } ) //aliqRat
	Aadd( aRull, { "C1E_FAP   ", cCabec + cTagOper + "/infoCadastro/aliqRat/fap"            , "N", .F. } ) //fap
	Aadd( aRull, { "C1E_AJURAT", cCabec + cTagOper + "/infoCadastro/aliqRat/aliqRatAjustada", "N", .F. } ) //aliqRatAjustada
	
	Aadd( aRull, { "C1E_PRFRAT", +;
	               FGetIdInt( "tpProc", "nrProc", +;
				   cCabec + cTagOper + "/infoCadastro/aliqRat/procAdmJudRat/tpProc", +;
	               cCabec + cTagOper + "/infoCadastro/aliqRat/procAdmJudRat/nrProc" ), "C", .T. } ) //tpProc + nrProc
	
	Aadd( aRull,  { "C1E_PRFFAP", +;
					 FGetIdInt( "tpProc", "nrProc", +;
					 cCabec + cTagOper + "/infoCadastro/aliqRat/procAdmJudFap/tpProc", +;
					 cCabec + cTagOper + "/infoCadastro/aliqRat/procAdmJudFap/nrProc" ), "C", .T. } ) //tpProc + nrProc
									
	Aadd( aRull,  { "C1E_SIGMIN", cCabec + cTagOper + "/infoCadastro/dadosIsencao/siglaMin"            , "C", .F. } ) //siglaMin
	Aadd( aRull,  { "C1E_NRCERT", cCabec + cTagOper + "/infoCadastro/dadosIsencao/nrCertif"       , "C", .F. } ) //nrCertif
	Aadd( aRull,  { "C1E_DTEMCE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtEmisCertif", "D", .F. } ) //dtEmisCertif
	Aadd( aRull,  { "C1E_DTVCCE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtVencCertif" , "D", .F. } ) //dtVencCertif
	Aadd( aRull,  { "C1E_NRPRRE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/nrProtRenov"     , "C", .F. } ) //nrProtRenov
	Aadd( aRull,  { "C1E_DTPRRE", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtProtRenov"     , "D", .F. } ) //dtProtRenov
	Aadd( aRull,  { "C1E_DTDOU ", cCabec + cTagOper + "/infoCadastro/dadosIsencao/dtDou"               , "D", .F. } ) //dtDou
	Aadd( aRull,  { "C1E_PAGDOU", cCabec + cTagOper + "/infoCadastro/dadosIsencao/pagDou"              , "C", .F. } ) //pagDou
	
	Aadd( aRull,  { "C1E_NOMCNT", cCabec + cTagOper + "/infoCadastro/contato/nmCtt", "C", .F. } ) //nmCtt
	Aadd( aRull,  { "C1E_CPFCNT", cCabec + cTagOper + "/infoCadastro/contato/cpfCtt" , "C", .F. } ) //cpfCtt

	aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/contato/foneFixo", {3,12} )
	Aadd( aRull,  { "C1E_DDDFON", aTel[1], "C", .T. } ) //foneFixo
	Aadd( aRull,  { "C1E_FONCNT", aTel[2], "C", .T. } ) //foneFixo

	aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/contato/foneCel", {3,12} )
	Aadd( aRull,  { "C1E_DDDCEL", aTel[1], "C", .T. } ) //foneCel
	Aadd( aRull,  { "C1E_CELCNT", aTel[2], "C", .T. } ) //foneCel

	aTel := xTafSplit( cCabec + cTagOper + "/infoCadastro/contato/fax", {3,12} )
	Aadd( aRull,  { "C1E_DDDFAX", aTel[1], "C", .T. } ) //fax
	Aadd( aRull,  { "C1E_FAXCNT", aTel[2], "C", .T. } ) //fax

	Aadd( aRull,  { "C1E_EMAIL" , cCabec + cTagOper + "/infoCadastro/contato/email"      , "C", .F. } ) //email

	Aadd( aRull,  { "C1E_ISEMUL", cCabec + cTagOper + "/infoCadastro/infoOrgInternacional/indAcordoIsenMulta", "C", .F. } ) //indAcordoIsenMulta

	Aadd( aRull,  { "C1E_SOCOST", xFunTrcSN( TAFExisTag( cCabec + cTagOper + "/infoCadastro/infoComplementares/indSocioOstensivo" ), 2) , "C", .T. } ) //indSocioOstensivo
	Aadd( aRull,  { "C1E_SITESP", cCabec + cTagOper + "/infoCadastro/infoComplementares/indSitPJ"                             , "C", .F. } ) //indSitPJ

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
		Help( ,, STR0028,, STR0029 + AllTrim( xFunID2Cd( CUW->CUW_ID, "C1E", 2 ) ), 1, 0 ) //##"Atenção!" ##"Esta Filial não pode ser excluÍda porque está relacionada como SCP da Filial "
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

Local aModels	as array

aModels	:=	{}

Begin Transaction

	aAdd(aModels, {'MODEL_C1E', 1} )
	aAdd(aModels, {'MODEL_CR9', 2} )
	aAdd(aModels, {'MODEL_C1F', 2} )
	aAdd(aModels, {'MODEL_CUW', 2} )
	aAdd(aModels, {'MODEL_CZR', 2} )
	aAdd(aModels, {'MODEL_CRM', 2} )
	aAdd(aModels, {'MODEL_T07', 2} )
	aAdd(aModels, {'MODEL_T08', 2} )
	
	IntESocial(oModel, aModels, 5)
				
End Transaction 


Return ( .T. )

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

DBSelectArea("T07")
CRM->(DBSetOrder(1))

DBSelectArea("T08")
CRM->(DBSetOrder(1))

DBSelectArea("C93")
C93->(DBSetOrder(5))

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
		cXml +=					xTafTag("fimValid",cDtFin)
	EndIf
	cXml +=					"</idePeriodo>"
	cXml +=					"<infoCadastro>"
	cXml +=						xTafTag("nmRazao",C1E->C1E_NOME)
	cXml +=						xTafTag("classTrib",Posicione("C8D",1,xFilial("C8D") + C1E->C1E_CLAFIS,"C8D_CODIGO"))
	If ! Empty(C1E->C1E_NATJUR)
		cXml +=					xTafTag("natJurid",Posicione("C8P",1,xFilial("C8P") + C1E->C1E_NATJUR,"C8P_CODIGO"))
	EndIf
	If ! Empty(C1E->C1E_INCOOP)
		cXml +=					xTafTag("indCoop",C1E->C1E_INCOOP)
	EndIf
	If ! Empty(C1E->C1E_INCONS)
		cXml +=					xTafTag("indConstr",C1E->C1E_INCONS)
	EndIf
	cXml +=						xTafTag("indDesFolha",C1E->C1E_DESFOL)
	cXml +=						xTafTag("indOptRegEletron",C1E->C1E_REGELT)
	cXml +=						xTafTag("multTabRubricas",xFunTrcSN(C1E->C1E_MTBRUB,1))
	If ! Empty(C1E->C1E_SIAFI)
		cXml +=					xTafTag("nrSiafi",C1E->C1E_SIAFI)
	EndIf
	If ! Empty(C1E->C1E_FAP)
		cXml +=						"<infoFap>"
		cXml +=							xTafTag("fap",C1E->C1E_FAP, PesqPict("C1E","C1E_FAP") )
	
		If C93->(MsSeek(xFilial("C93") + C1E->C1E_PRFFAP))
			cXml +=							"<procAdmJudFap>"
				cXml +=							xTafTag("tpProc",Iif(C93->C93_TPPROC == "A", "1", "2"))
				cXml +=							xTafTag("nrProc",C93->C93_NRPROC)
			cXml +=							"</procAdmJudFap>"
		EndIf
		cXml +=						"</infoFap>"
	EndIf
	If ! Empty(C1E->C1E_SIGMIN) .or. ! Empty(C1E->C1E_NRCERT) .or. ! Empty(C1E->C1E_DTEMCE) .or. ! Empty(C1E->C1E_DTVCCE) .or. ! Empty(C1E->C1E_NRPRRE) .or. ! Empty(C1E->C1E_DTPRRE) .or. ! Empty(C1E->C1E_DTDOU) .or. ! Empty(C1E->C1E_PAGDOU)
		cXml +=						"<dadosIsencao>"
		cXml +=							xTafTag("siglaMin",C1E->C1E_SIGMIN)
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
			If ! Empty(CRM->CRM_MAIL)
				cXml +=				xTafTag("email",CRM->CRM_MAIL)
			EndIf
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
	If ! Empty(C1E->C1E_RPPS)
		cXml +=						"<infoRPPS>"
		cXml +=							xTafTag("indRPPS",xFunTrcSN(C1E->C1E_RPPS,1))
		If ! Empty(C1E->C1E_UF)
			cXml +=							"<infEnteFed>"
			cXml +=								xTafTag("ufEnteFed",Posicione("C09",3,xFilial("C09")+C1E->C1E_UF,"C09_UF"))

			If C07->(MsSeek(xFilial("C07")+C1E->C1E_CODMUN))
				If C09->(MsSeek(xFilial("C09")+C07->C07_UF))					
					cXml +=						xTafTag("codMunic",(C09->C09_CODIGO+C07->C07_CODIGO),,.T.)
				EndIf
			EndIf	
						
			If T07->(MsSeek(xFilial("T07") + (cAlias)->( &( cAlias + "_ID") + &( cAlias + "_VERSAO" ) ) ) )

				While T07->(!Eof()) .and. T07->(T07_FILIAL + T07_ID + T07_VERSAO) == xFilial("T07") + (cAlias)->( &( cAlias + "_ID" ) + &( cAlias + "_VERSAO" ) )
					
					cXml +=							"<aliqEnteFed>"
					cXml +=							xTafTag("tpPublAlvo",T07->T07_PBALVO)
					If ! Empty(T07->T07_SEGDIF)
						cXml +=						xTafTag("descSegDif",T07->T07_SEGDIF)
					EndIf
					cXml +=								"<perc>"
					cXml +=									xTafTag("percSeg",T07->T07_ALQSEG)
					cXml +=									xTafTag("percEnte",T07->T07_ALQNOR)
					cXml +=									xTafTag("percSupl",T07->T07_ALQSUP)
					cXml +=								"</perc>"
					cXml +=							"</aliqEnteFed>"
					
					T07->(DBSkip())
				EndDo
			Else
				cXml +=								"<aliqEnteFed>"
					cXml +=								"<tpPublAlvo></tpPublAlvo>"
					cXml +=								"<perc>"
					cXml +=									"<percSeg></percSeg>"
					cXml +=									"<percEnte></percEnte>"
					cXml +=									"<percSupl></percSupl>"
					cXml +=								"</perc>"
				cXml +=								"</aliqEnteFed>"		

			EndIf
			
			If T08->(MsSeek(xFilial("T08") + (cAlias)->( &( cAlias + "_ID") + &( cAlias + "_VERSAO" ) ) ) )

				While T08->(!Eof()) .and. T08->(T08_FILIAL + T08_ID + T08_VERSAO) == xFilial("T08") + (cAlias)->( &( cAlias + "_ID" ) + &( cAlias + "_VERSAO" ) )
			
					cXml +=						"<limitesRem>"
					cXml +=							xTafTag("ideSubteto",T08->T08_SUBTET)
					cXml +=							xTafTag("valSubteto",T08->T08_VALSUB)
					cXml +=							xTafTag("idMaior",T08->T08_IDMAI )
					cXml +=						"</limitesRem>"
					
					T08->(DBSkip())
				EndDo
			Else
					cXml +=						"<limitesRem>"
					cXml +=							"<ideSubteto></ideSubteto>"
					cXml +=							"<valSubteto></valSubteto>"
					cXml +=							"<idMaior></idMaior>"
					cXml +=						"</limitesRem>"

			EndIf
			cXml +=							"</infEnteFed>"
		EndIf
		cXml +=						"</infoRPPS>"
	EndIf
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
/*/ {Protheus.doc} Taf050Vld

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
Local cDtIni		as character
Local cDtFin		as character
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
cDtIni		:=	""
cDtFin		:=	""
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
	cDtIni:= STOD(Substr(C1E->C1E_DTINI,3,4)+ Substr(C1E->C1E_DTINI,1,2)+"01")
	cDtFin:= STOD(Substr(C1E->C1E_DTFIN,3,4)+ Substr(C1E->C1E_DTFIN,1,2)+"01")
	
	If !Empty( C1E->C1E_DTFIN )
		If cDtFin <= cDtIni                     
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
					aAdd( aLogErro, { "CUW_CODSCP", cLogErro, "C1E", nRecno } )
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