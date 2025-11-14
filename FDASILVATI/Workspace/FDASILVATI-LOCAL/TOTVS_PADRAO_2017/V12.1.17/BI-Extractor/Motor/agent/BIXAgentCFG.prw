#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#include "BIXDefs.ch"
#INCLUDE "BIXAGENTCFG.CH"

Static aTables

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOpenAgnt
Define a estrutura da tabela de configuração do Agent e realiza a abertura e ajustes na estrutura do arquivo.

@author  Helio Leal
@since   22/09/2015
/*/
//-------------------------------------------------------------------
Function BIXOpenAgnt()
	Local oAgent 	:= Nil
	Local nTable	:= 1

	If ( aTables == Nil )
		//-------------------------------------------------------------------
		// Lista de tabelas do Agent.
		//-------------------------------------------------------------------
		aTables := {}

		//-------------------------------------------------------------------
		// Cria a tabela de configurações do Agent.
		//-------------------------------------------------------------------
		oAgent := TBITable():New( "HYM", "HYM" )

		oAgent:AddField( TBIField():New( "HYM_USER" 	, "C" ,50 	,0)	)
		oAgent:AddField( TBIField():New( "HYM_PWD" 		, "C" ,200	,0)	)
		oAgent:AddField( TBIField():New( "HYM_PRJ"  	, "C" ,200	,0)	) // Número do Projeto.
		oAgent:AddField( TBIField():New( "HYM_PRO"  	, "C" ,200	,0)	) // Número do Process ID.
		oAgent:AddField( TBIField():New( "HYM_GRF"  	, "C" ,200	,0)	) // Nome do Graph a ser executado.
		oAgent:AddField( TBIField():New( "HYM_QTDUP" 	, "N" ,02 	,0)	)
		oAgent:AddField( TBIField():New( "HYM_SECUP"	, "N" ,02 	,0)	)
		oAgent:AddField( TBIField():New( "HYM_ACTIV"  	, "L" ,01 	,0)	)
		oAgent:addIndex( TBIIndex():New( "HYM1"		, {"HYM_USER"}, .T.) )

		aAdd( aTables, oAgent )
	EndIf

	//-------------------------------------------------------------------
	// Abre a tabela.
	//-------------------------------------------------------------------
	For nTable := 1 To Len( aTables )
		If !( aTables[nTable]:lIsOpen() )
			aTables[nTable]:bLogger( {|x| BIXSysOut("BIXOpenAgnt", aTables[nTable]:cTablename() + " " + x, INFO )} )
			aTables[nTable]:ChkStruct()
			aTables[nTable]:lPack()
			aTables[nTable]:lOpen()
		EndIf
	Next nTable
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAgentCFG
Inicia a tela configuração do Agent

@author  Helio Leal
@since   22/09/2015
/*/
//-------------------------------------------------------------------
Function BIXAgentCFG()
	Local aButtons := {}

	If BIXIsTSA( cEmpAnt )
		//----------------------------------------------------------------
		// Inicia/Atualiza as tabelas referentes ao Agent.
		//----------------------------------------------------------------
		BIXOpenAgnt()
		
		//----------------------------------------------------------------
		// Habilita/Desabilita botoões da tela.
		//----------------------------------------------------------------
		aButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil}}

		//----------------------------------------------------------------
		// Execução direto a tela de alteração dos parâmetros.
		//----------------------------------------------------------------
		FWExecView( STR0001, 'BIXAgentCFG', MODEL_OPERATION_UPDATE, , , , , aButtons ) // "Configuração de parâmetros"
	Else
		MsgInfo(STR0022, STR0021) // "Não existe licença disponível para TOTVS SMART ANALYTICS" ### "Atenção"
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Define os menus que terão no sistema.

@return aRotina array que retorna o menu.

@author  Helio Leal
@since   22/09/2015
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE STR0002	ACTION 'VIEWDEF.BIXAgentCFG' OPERATION 4 ACCESS 0 // "Alterar"
	ADD OPTION aRotina TITLE STR0002	ACTION 'VIEWDEF.BIXAgentCFG' OPERATION 4 ACCESS 0 // "Alterar"
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Define o modelo de dados do perfil de extração.
  
@return oModel Modelo de dados do perfil de extração. 

@author  Helio Leal
@since   22/09/2015
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel			:= MPFormModel():New( "BIXAgentCFG", /*bPreValidacao*/, /*bPosValidacao*/, {|oModel| BIXCommit( oModel ) }/*bCommit*/, /*bCancel*/ )
	Local oMainStruct 		:= Nil
	Local oAreaStruct		:= Nil
	Local oFactStruct		:= Nil
	Local oDimensionStruct	:= Nil

	//-------------------------------------------------------------------
	// Estrutura principal.
	//-------------------------------------------------------------------
	oMainStruct := FWFormModelStruct():New()
	oMainStruct:AddTable("HYM",{"HYM_USER"}, "AGENT")
	oMainStruct:AddIndex(1,"01","HYM_USER", STR0003, "" , "" , .T. ) // "Usuário"

	//-------------------------------------------------------------------
	// Configurações genéricas.
	//-------------------------------------------------------------------
	oMainStruct:AddField(STR0012, STR0013, "HYM_ACTIV", "L" ,01 , 0 , {||.T.}/*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, /*bInit*/, /*lKey*/, /*lNoUpd*/,/*lVirtual*/) // "Ativar processo do Agent" // "Ativo"

	//-------------------------------------------------------------------
	// Adiciona campos de credenciais
	//-------------------------------------------------------------------
	oMainStruct:AddField(STR0003		, STR0003, "HYM_USER"	, "C" ,50  , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Usuário"
	oMainStruct:AddField(STR0004		, STR0004, "HYM_PWD"	, "C" ,200 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Senha"
	oMainStruct:AddField(STR0005		, STR0005, "HYM_PRJ"	, "C" ,200 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Projeto" // "Projeto"
	oMainStruct:AddField(STR0019		, STR0019, "HYM_PRO"	, "C" ,200 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // ""Número do Processo" // ""Número do Processo"
	oMainStruct:AddField(STR0020		, STR0020, "HYM_GRF"	, "C" ,200 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, /*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Graph" // "Graph"

	//-------------------------------------------------------------------
	// Adiciona campos de tentativa de upload.
	//-------------------------------------------------------------------
	oMainStruct:AddField(STR0007		, STR0008, "HYM_QTDUP"	, "N" ,02 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, {||10}/*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Quantidade" // "Quantidade de tentativas"
	oMainStruct:AddField(STR0009		, STR0010, "HYM_SECUP"	, "N" ,02 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/ , .F./*lObrigat*/, {||60}/*bInit*/,/*lKey*/, /*lNoUpd*/, /*lVirtual*/) // "Segundos" // "Segundos a esperar para próxima tentativa"

	oMainStruct:SetProperty( "HYM_USER", MODEL_FIELD_VALID, FwBuildFeature(1,"Eval( {|x,y,z| ExistChav('HYM', x:GetValue('HYM_USER') ) },a,b,c )") )
	oMainStruct:Activate()

	//-------------------------------------------------------------------
	// Estrutura do modelos de dados. 
	//-------------------------------------------------------------------
	oModel:AddFields( "MODEL_MAIN", /*cOwner*/, oMainStruct, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/)

    //-------------------------------------------------------------------
	// Chave primária da tabela principal do modelo. 
	//-------------------------------------------------------------------
	oModel:SetPrimaryKey( { "HYM_USER" } ) 
	
	//-------------------------------------------------------------------
	// Descrição dos modelos de dados.
	//-------------------------------------------------------------------
	oModel:SetDescription( "AGENT" )

	//-------------------------------------------------------------------
	// Carga dos grids na ativação do modelo de dados.
	//-------------------------------------------------------------------
	oModel:SetActivate( { |oModel| oModel:lModify := .F. } )
Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProfile
Define a interface do perfil de extração.
  
@return oView Interface do perfil de extração. 

@author  Helio Leal
@since   22/09/2015
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView 				:= FWFormView():New()
	Local oModel 				:= FWLoadModel( "BIXAgentCFG" )
	Local oMainStruct	   		:= oModel:GetModel("MODEL_MAIN"):GetStruct()
	Local oViewMainStruct	:= Nil

	//-------------------------------------------------------------------
	// Campos genéricos.
	//-------------------------------------------------------------------
	oViewMainStruct	:= FWFormViewStruct():New()
	oViewMainStruct:AddField("HYM_ACTIV"   	,"1", oMainStruct:GetProperty("HYM_ACTIV"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_ACTIV" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"L" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)

	//-------------------------------------------------------------------
	// Estrutura principal, Campos de credenciais.
	//-------------------------------------------------------------------
	oViewMainStruct:AddField("HYM_USER"   	,"2", oMainStruct:GetProperty("HYM_USER"  ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_USER" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HYM_PWD"    	,"3", oMainStruct:GetProperty("HYM_PWD"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_PWD" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" , "@*"/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HYM_PRJ"    	,"4", oMainStruct:GetProperty("HYM_PRJ"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_PRJ" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HYM_PRO"    	,"5", oMainStruct:GetProperty("HYM_PRO"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_PRO" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HYM_GRF"    	,"6", oMainStruct:GetProperty("HYM_GRF"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_GRF" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"C" ,/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)

	//-------------------------------------------------------------------
	// Campos de Upload.
	//-------------------------------------------------------------------
	oViewMainStruct:AddField("HYM_QTDUP"   	,"7", oMainStruct:GetProperty("HYM_QTDUP"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_QTDUP" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"N" ,"@E 99"/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)
	oViewMainStruct:AddField("HYM_SECUP"    ,"8", oMainStruct:GetProperty("HYM_SECUP"   ,MODEL_FIELD_TITULO)	, oMainStruct:GetProperty("HYM_SECUP" 	,MODEL_FIELD_TOOLTIP), /*aHelp*/ ,"N" ,"@E 99"/*cPicture*/,/*bPictVar*/,/*cLookUp*/,/*lCanChange*/,/*cFolder*/,/*cGroup*/,/*aComboValues*/,/*nMaxLenCombo*/,/*cIniBrow*/)	

	//-------------------------------------------------------------------
	// Cria os grupos para agrupamentos de campos.
	//-------------------------------------------------------------------
	oViewMainStruct:AddGroup( 'configuracoes'	, STR0016	, 'TELA', 2 ) // "Configurações"
	oViewMainStruct:AddGroup( 'credenciais'		, STR0014	, 'TELA', 2 ) // "Credenciais"
	oViewMainStruct:AddGroup( 'upload'			, STR0015	, 'TELA', 2 ) // "Tentativas de Upload"

	//-------------------------------------------------------------------
	// Adiciona campos nos grupos.
	//-------------------------------------------------------------------
	oViewMainStruct:SetProperty('HYM_ACTIV'		, MVC_VIEW_GROUP_NUMBER	, 'configuracoes' )

	oViewMainStruct:SetProperty('HYM_USER'		, MVC_VIEW_GROUP_NUMBER	, 'credenciais' )
	oViewMainStruct:SetProperty('HYM_PWD'		, MVC_VIEW_GROUP_NUMBER	, 'credenciais' )
	oViewMainStruct:SetProperty('HYM_PRJ'		, MVC_VIEW_GROUP_NUMBER	, 'credenciais' )
	oViewMainStruct:SetProperty('HYM_PRO'		, MVC_VIEW_GROUP_NUMBER	, 'credenciais' )
	oViewMainStruct:SetProperty('HYM_GRF'		, MVC_VIEW_GROUP_NUMBER	, 'credenciais' )

	oViewMainStruct:SetProperty('HYM_QTDUP'		, MVC_VIEW_GROUP_NUMBER	, 'upload' )
	oViewMainStruct:SetProperty('HYM_SECUP'		, MVC_VIEW_GROUP_NUMBER	, 'upload' )

	//-------------------------------------------------------------------
	// Modelo utilizado pela camada de visualização.
	//-------------------------------------------------------------------
	oViewMainStruct:Activate()

	//-------------------------------------------------------------------
	// Modelo utilizado pela camada de visualização.
	//-------------------------------------------------------------------
	oView:SetModel( oModel )

	//-------------------------------------------------------------------
	// Estrutura da camada de visualização.
	//-------------------------------------------------------------------
	oView:AddField('VIEW_MAIN' , oViewMainStruct,'MODEL_MAIN' )

	//-------------------------------------------------------------------
	// Definição da tela para a disposição dos componentes.
	//-------------------------------------------------------------------
	oView:CreateHorizontalBox( 'BOX_MAIN', 100)

	//-------------------------------------------------------------------
	// Posicionamento dos componentes em tela.
	//-------------------------------------------------------------------
	oView:SetOwnerView('VIEW_MAIN','BOX_MAIN')

 	//-------------------------------------------------------------------
	// Ação do botão confirmar.
	//-------------------------------------------------------------------
    oView:SetCloseOnOk( { || .F. } )

	oView:AddUserButton(STR0037,"MAGIC_BMP",{|oView| BIXCallAgent(oView)}, STR0038) // 'Processo do Agent' ### "Rodar o processo do Agent de forma direta."
	oView:AddUserButton(STR0039,"MAGIC_BMP",{|oModel| CallTestConnection( oModel )}, STR0039) // 'Testar conexão'	
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAgntVal
Recupera valor das condigurações do Agent.
  
@return oView Interface do perfil de extração. 

@author  Helio Leal
@since   24/09/2015
/*/
//-------------------------------------------------------------------
Function BIXAgntVal( cFld, cType, uDefault )
	Local uValue 	:= Nil
	Local nPos		:= 0

	Default cFld		:= ""
	Default cType 		:= "C"
	Default uDefault	:= Nil 

	//----------------------------------------------------------------
	// Inicia/Abre as tabelas referentes ao Agent.
	//----------------------------------------------------------------
	BIXOpenAgnt()
	//-------------------------------------------------------------------
	// Abre tabela de configuração do Agent.
	//-------------------------------------------------------------------
	dbSelectArea("HYM")
	HYM->( dbSetOrder(1) )
	//-------------------------------------------------------------------
	// Posiciona no início da tabela.
	//-------------------------------------------------------------------
	HYM->( dbGoTop() )
	nPos := FieldPos( HYM->( cFld ) )

	//-------------------------------------------------------------------
	// Verifica se o campo passado como parâmetro existe.
	//-------------------------------------------------------------------
	If nPos > 0
		//-------------------------------------------------------------------
		// Verifica se existe configuração para o TOTVS SMART ANALYTITCS.
		//-------------------------------------------------------------------
		If HYM->( !Eof() )
			Do Case
				//-------------------------------------------------------------------
				// Caso seja String utiliza o trim( limpar espaços ).
				//-------------------------------------------------------------------		
				Case cType == "C"
					uValue := AllTrim( xBIConvTo( cType, HYM->( FieldGet( nPos ) ) ) )
				OtherWise
					uValue := xBIConvTo( cType, HYM->( FieldGet( nPos ) ) )
			EndCase
		EndIf
		//-------------------------------------------------------------------
		// Verifica se deve assumir o valor padrão.
		//-------------------------------------------------------------------	
		If ( uValue == Nil .And. ! ( uDefault == Nil ) )
			uValue := xBIConvTo( cType, uDefault )
		EndIf
	Else
		BIXSysOut( "BIXAgntVal", STR0017 +  cFld + STR0018, ERROR ) // " Campo " // " não existe "
	EndIf
Return uValue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCommit
Valida configurações digitadas.

@author  Helio Leal
@since   25/09/2015
/*/
//-------------------------------------------------------------------
Function BIXCommit( oModel )
	Local cCrypt	:= ""
	Local cPwd		:= oModel:GetValue( 'MODEL_MAIN', 'HYM_PWD' ) // Recebe o campo de senha.
	Local lCommit := .F.
	Local cBDPwd	:= BIXAgntVal( 'HYM_PWD', 'C' ) // Recebe o valor do campo de senha.

	//-------------------------------------------------------------------
	// Verifica se o campo de senha foi alterado. Caso não, não criptografa o campo.
	//-------------------------------------------------------------------
	If Upper( AllTrim( cBDPwd ) ) != Upper( AllTrim( cPwd ) )

		//-------------------------------------------------------------------
		// Efetua criptografia da senha.
		//-------------------------------------------------------------------
		cCrypt := cBICripto( cPwd, 60 )

		//-------------------------------------------------------------------
		// Muda o valor do campo de senhna dinamicamente.
		//-------------------------------------------------------------------
		oModel:LoadValue( 'MODEL_MAIN', 'HYM_PWD', cCrypt )
	EndIf

	//-------------------------------------------------------------------
	// Efetua commit do modelo na base de dados.
	//-------------------------------------------------------------------
	lCommit := FWFormCommit( oModel )
Return lCommit

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCallAgent
Chama o processo do Agent diretamente.

@author  Helio Leal
@since   12/02/2016
/*/
//-------------------------------------------------------------------
Function BIXCallAgent(oView)
	Local cRet := STR0040 //"O processo não pôde ser iniciado."
	
	//-------------------------------------------------------------------
	// Inicia o processo do Agent TSA.
	//-------------------------------------------------------------------
	//StartJob( "BIXCtlAgent", GetEnvServer(), .F., cEmpAnt, cFilAnt, .T. )
	
	
	//-------------------------------------------------------------------
	// Este tratamento deve ser utilizado enquanto o binário do robo 
	// estiver desatualizado.
	//-------------------------------------------------------------------
	If GetBuild() < "7.00.131227A-20150909 NG"
		cRet += chr(13)+chr(10)+ STR0041 // "Para execução deste processo, é necessário que o binário seja atualizado."  
	EndIf
	ApMsgAlert(cRet) 
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTestConnection
Efetua testes das informações passadas na tela de configuração.

@author  Helio Leal
@since   27/04/2016
/*/
//-------------------------------------------------------------------
Function BIXTestConnection()
	Local cProject	:= ""
	Local cSST 	:= ""
	Local cToken 	:= ""
	Local cMsg 	:= ""
	
	//----------------------------------------------------------------
	// Informado valor 4 para colocar no gauge pois iremos testar 
	// usuário/senha, geração de token, projeto e processo.
	//----------------------------------------------------------------
	ProcRegua( 4 )

	IncProc( STR0031 ) // "Verificando Usuário e Senha."
	//-------------------------------------------------------------------
	// Efetua login no GoodData.
	//-------------------------------------------------------------------
	cSST := BIXLogin()

	If !Empty( cSST )
		cMsg += "1 - Ok: " + STR0024 + LF // "Login efetuado com sucesso no GoodData."
		
		IncProc( STR0032 ) // "Efetuando geração de token."
		//-------------------------------------------------------------------
		// Gera token temporário para verificar projeto e processo.
		//-------------------------------------------------------------------
		cToken := BIXSetToken( cSST )

		If !Empty( cToken )
			IncProc( STR0033 ) // "Verificando Projeto."
			//-------------------------------------------------------------------
			// Verifica se o projeto informado é valido.
			//-------------------------------------------------------------------
			lOk := BIXChkProject( cToken )

			If lOk
				cMsg += "2 - Ok: " + STR0025 + LF // "Projeto informado é válido."
				
				IncProc( STR0034 ) // "Verificando Processo."
				//-------------------------------------------------------------------
				// Verifica se o processo informado é valido.
				//-------------------------------------------------------------------
				lOk := BIXChkProcess( cToken )

				If lOk
					cMsg += "3 - Ok: " + STR0026 + LF // "Processo informado é válido."
				Else
					cMsg += "3 - " + STR0023 + ": " + STR0028 + LF // "Erro" ### "Processo inválido."
				EndIf				
			Else
				cMsg += "2 - " + STR0023 + ": " + STR0027 + LF // "Erro" ### "Projeto inválido."
			EndIf
		Else
			cMsg += "2 - " + STR0023 + ": " + STR0029 + LF // "Erro" ### "Erro ao gerar token, favor entrar em contato com o administrador do sistema."
		EndIf
	Else
		cMsg += "1 - " + STR0023 + ": " + STR0030 + LF // "Falha de Login."
	EndIf

	//-------------------------------------------------------------------
	// Mostra mensagens na tela de uma única vez.
	//-------------------------------------------------------------------
	MsgAlert( cMsg, STR0021 ) // "Atenção"
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} CallTestConnection
Chama a função que testa conexão.

@author  Helio Leal
@since   28/04/2016
/*/
//-------------------------------------------------------------------
Static Function CallTestConnection( oModel )
	//-------------------------------------------------------------------
	// Executa o teste de conexão.
	//-------------------------------------------------------------------
	Processa({|| BIXTestConnection() }, STR0036, STR0035, .F.) // "Testando conexão" ### "Processando, por favor aguarde..."
Return Nil