#INCLUDE "TOTVS.CH"
#INCLUDE "FWCOMMAND.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA721.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ GPEA721    ³ Autor ³ Rh - Inovacao           	      ³ Data ³ 21/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Cadastro de Contratos em MVC                                 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEA721()                                                 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³          ³    			³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEA721()


	Local cFiltraRh
	Local oMBrowse
	Private cFilSRA		:= xFilial("SRA")
	Private cMatSRA		:= GetMemVar( "RA_MAT" )
	Private cProcSRA	:= GetMemVar( "RA_PROCES" )
	Private dDataRGE	:= If(GetMemVar( "RA_ADMISSA" ) > dDataBase,GetMemVar( "RA_ADMISSA" ),dDataBase)
	Private nOpcMVC		:= 0
	Private aPerAtual	:= {}
	Private nSalAnt		:= 0.00
	
	//------------------------------------------
	//Busca o filtro a ser utilizado no Browse
	//------------------------------------------
	cFiltraRh := CHKRH("GPEA721","RGE","1")
	
	//Monta o Browse
	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias("RGE")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //'Cadastro de Historico de Contratos'
	oMBrowse:SetmenuDef( 'GPEA721' )
	oMBrowse:DisableDetails()
	oMBrowse:Activate()

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  RH - Inovacao    ³ Data ³21/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Criacao do Menu do Browse.                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA721                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE STR0007  ACTION "PESQBRW"     	OPERATION 1 ACCESS 0              	//'Pesquisar' 
	ADD OPTION aRotina TITLE STR0008  ACTION "GP721Mnt(4)" 	OPERATION 4 ACCESS 0				//'Manutencao'
	ADD OPTION aRotina TITLE STR0011  ACTION "GP721Mnt(5)" 	OPERATION 5 ACCESS 0				//'Excluir'
	ADD OPTION aRotina TITLE STR0012  ACTION "GP721Mnt(6)" 	OPERATION 4 ACCESS 0				//'Renovacao'
	ADD OPTION aRotina TITLE STR0019  ACTION "GP721Mnt(7)" 	OPERATION 6 ACCESS 0				//'Renov. Lote'
	ADD OPTION aRotina TITLE STR0020  ACTION "GP721Mnt(8)" 	OPERATION 6 ACCESS 0				//'Altera Lote'
										
Return aRotina


/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ModelDef 		³Autor³  RH - Inovacao    ³ Data ³21/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Regras de Modelagem da gravacao.                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA721                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ModelDef()
Local oStruRGE			:= FWFormStruct( 1, 'RGE')
Local oStruRHV		
Local oModel			:= MPFormModel():New("GPEA721",,{|oModel| GP721TudoOK(oModel) },{|oModel| GP721COMMIT(oModel)}) // oModel := MPFormModel():New( <cSource> , <{bBeforeModel}>, <{bAfterModel}>, <{bCommit}>, <{bCancel}> ) ;;
Local aStruRGE			:= {}
Local nA				:= 0
Local bBlockActivate	:= { |oModel| Gp721Activate(oModel) }

If ValType("nOpcMVC") == "U"
	nOpcMVC := 3
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicoes do modelo de dados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Adiciona ao modelo uma estrutura de formulário de edição por fields
oModel:AddFields( 'RGEMASTER',, oStruRGE)

If nOpcMVC <> 3
	oStruRHV:= FWFormStruct( 1, 'RHV')

	// Adiciona ao modelo uma estrutura de formulário de edição por grid
	oModel:AddGrid( 'RHVDETAIL', 'RGEMASTER', oStruRHV,;
	 { |oModelGrid, nLine, cAction, cField| GP721LPRE(oModelGrid, nLine, cAction, cField) })
	 
	// Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation( 'RHVDETAIL', { {  'RHV_FILIAL', 'RGE->RGE_FILIAL' } , { 'RHV_MAT','RGE->RGE_MAT' } } , RHV->( IndexKey( 2 ) ) )

//	oModel:GetModel( 'RHVDETAIL' ):SetOnlyView( .T. )
//	oModel:GetModel( 'RHVDETAIL' ):SetOnlyQuery( .T. )
		
	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription( 'Histórico de Contratos' )
	
	// Adiciona a descricao do Componente do Modelo de Dados
	oModel:GetModel( 'RGEMASTER' ):SetDescription( STR0015 )	// 'Dados do Historico de Contrato'
	oModel:GetModel( 'RHVDETAIL' ):SetDescription( STR0023 )	// 'Histórico de Alteração/Renovação'

	oModel:GetModel( 'RHVDETAIL' ):SetNoInsertLine( .T. )
	
Endif

If nOpcMVC == 3
	
	oStruRGE:SetProperty( 'RGE_MAT'  	, MODEL_FIELD_INIT, FwBuildFeature(STRUCT_FEATURE_INIPAD, "cMatSRA" ) ) 
	oStruRGE:SetProperty( 'RGE_NOME'  	, MODEL_FIELD_INIT, FwBuildFeature(STRUCT_FEATURE_INIPAD, "cMatNome" ) ) 
	oStruRGE:SetProperty( 'RGE_DATAIN' 	, MODEL_FIELD_INIT, FwBuildFeature(STRUCT_FEATURE_INIPAD, "dDataRGE" ) ) 
	oStruRGE:SetProperty( 'RGE_MOVIM'	, MODEL_FIELD_INIT, FwBuildFeature(STRUCT_FEATURE_INIPAD, "'1'" ) ) 
	
Endif

oModel:SetDescription( OemToAnsi(STR0013) ) //"Cadastro de Historico de Contratos"
oModel:GetModel( "RGEMASTER" ):SetDescription( OemToAnsi(STR0015) ) //"Dados do Historico de Contratos" 

oModel:SetPrimaryKey({"RGE_MOVIM","DTOS(RGE_DTMOV)"})

oModel:SetActivate( bBlockActivate )

Return( oModel )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Gp721Activate³ Autor ³ RH - Inovacao      ³ Data ³ 14/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa o conteudo dos campos conforme a opcao do menu   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Gp721Activate(oModel)			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oExpO1 - objeto do Model principal                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nenhum                                       			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function Gp721Activate(oModel)
Local oModelRGE  := oModel:GetModel( 'RGEMASTER' )

If nOpcMVC == 4

	oModelRGE:LoadValue( 'RGE_DTMOV',Date() )
	oModelRGE:LoadValue( 'RGE_MOVIM','2' )

	// Guarda o salario atual para comparacao na gravacao e validacao da digitacao dos csmpos de Tipo e Data de Alteracao
	nSalAnt := FwFldGet( 'RGE_SANUAL' )
	
ElseIf nOpcMVC == 6

	oModelRGE:LoadValue( 'RGE_DTMOV',Date() )
	oModelRGE:LoadValue( 'RGE_DTREN',Date() )
	oModelRGE:LoadValue( 'RGE_MOVIM','3' )

Endif

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ViewDef  		³Autor³  RH - Inovacao    ³ Data ³21/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Regras de Interface com o Usuario                           ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA001AUS                                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ViewDef()
Local oModel 	:= FWLoadModel("GPEA721")
Local oView 	:= FWFormView():New()
Local oStruRGE 	:= FWFormStruct( 2, 'RGE' )
Local oStruRHV

If ValType("nOpcMVC") == "U"
	nOpcMVC := 3
Endif

// Cria a estrutura a ser usada na View
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_RGE', oStruRGE, 'RGEMASTER')

If nOpcMVC <> 3
	oStruRHV:= FWFormStruct( 2, 'RHV' )

	oStruRHV:RemoveField('RHV_MAT')
	oStruRHV:RemoveField('RHV_CAMPO')
	oStruRHV:RemoveField('RHV_CONTEU')
	
	//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
	oView:AddGrid(  'VIEW_RHV' , oStruRHV, 'RHVDETAIL'  )
	
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	
	oView:SetOwnerView( 'VIEW_RGE', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_RHV', 'INFERIOR' )
	
	// Criar novo botao na barra de botoes
	oView:AddUserButton( 'Exclui Itens', 'CLIPS', { |oView| GP721BUT() } )
	
	// Liga a identificacao do componente
	oView:EnableTitleView('VIEW_RHV',STR0023)	// 'Historico de Alteração/Renovação'
Else
	// Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox( 'SUPERIOR', 100 )
	oView:SetOwnerView( 'VIEW_RGE', 'SUPERIOR' )

Endif	

Return oView

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Gp721VldIni ³ Autor ³ RH - Inovacao         ³ Data ³ 02.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a data inicio do contrato  							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gp721VldIni()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEA721 - Localização Austrália                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp721VldIni()
/*
ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Verifica se a Data Inicio esta devidamente Preenchida³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF Empty(M->RGE_DATAIN)
	MsgStop(STR0016) // "Data Inicio deve ser preenchida"
	Return(.F.)
EndIF

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Gp721VldFim ³ Autor ³ RH - Inovacao         ³ Data ³ 02.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a data inicio do contrato  							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gp721VldFim()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEA721 - Localização Austrália                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp721VldFim()
Local cTipo	:= fDescRCC("S003",M->RGE_TIPOCO,1,3,70,1)
Local lRet	:= .T.

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Verifica se a Data Inicio esta devidamente Preenchida³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If cTipo == "1"	.And. Empty(FwFldGet( 'RGE_DATAFI' ))	//  Tipo Contrato Determinado
	MsgStop(STR0017) // "Data Final deve ser preenchida"
	lRet := .F.
ElseIf !Empty(FwFldGet( 'RGE_DATAFI' ))

	If FwFldGet( 'RGE_DATAFI' ) <= FwFldGet( 'RGE_DATAIN' )
		MsgStop(STR0018) // "Data Final deve ser maior que a Inicial"
		lRet := .F.
	Endif
	
	If nOpcMVC == 6
		If !GP721VldDias(FwFldGet( 'RGE_DATAFI' ) - FwFldGet( 'RGE_DTREN' ) ) 
			lRet := .F.		
		Endif
	Else
		If !GP721VldDias(FwFldGet( 'RGE_DATAFI' ) - FwFldGet( 'RGE_DATAIN' ) )
			lRet := .F.
		Endif
	Endif
EndIF

If !lRet
	Help( ,, 'Help',, STR0028 , 1, 0 )	// 'Data Final de contrato invalida, verifique Tabela de Tipos de Contratos.'
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Gp721IniMov  ³ Autor ³ RH - Inovacao         ³ Data ³ 02.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa o campo RGE_MOVIM									 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gp721IniMov                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEA721 - Localização Austrália                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GP721IniMov()
Local aArea 	:= GetArea()
Local cRet 		:= "2"

// Se for inclusao e nao existir registros do funcionario eh contrato novo
If nOpcMVC == 3
	RGE->(dbSetOrder(1))
	If !RGE->( dbSeek ( SRA->RA_FILIAL + SRA->RA_MAT ) )
		cRet := "1"
	Endif
ElseIf nOpcMVC == 4
	cRet := "2"
ElseIf nOpcMVC == 6
	cRet := "3"
Endif

RestArea(aArea)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GP721VldDias ³ Autor ³ RH - Inovacao         ³ Data ³ 02.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se o conteudo esta conforme o numero de dias da tabela ³±±
±±³          ³ S003 - Tipos de Contratos                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GP721VldDias(cConteudo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - numerico com o conteudo a ser comparado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEA721 - Localização Austrália                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GP721VldDias(nConteudo,cCodTipo)
Local aArea := GetArea()
Local nMin	:= 0
Local nMax	:= 0
Local lRet	:= .F.
Default nConteudo	:= &(ReadVar())
Default cCodTipo	:= M->RGE_TIPOCO

nMin := Val(fDescRCC("S003",cCodTipo,1,3,58,4))
nMax := Val(fDescRCC("S003",cCodTipo,1,3,62,4))

If nConteudo >= nMin .And. nConteudo <= nMax
	lRet := .T.
Endif

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Gp721When   ³ Autor ³ RH - Inovacao         ³ Data ³ 02.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Habilita os campos especificos conforme a opcao do menu       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gp721When()			                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEA721 - Localização Austrália                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp721When()
Local lRet			:= .F.
Local cCampo		:= SubStr(UPPER(AllTrim(ReadVar())),4)

If nOpcMVC == 6 
	If	cCampo $ "RGE_DTREN,RGE_DIAREN,RGE_MOTREN,RGE_DATAFI"
		lRet := .T.
	Endif
Else
	If nOpcMVC <> 1 .And. !(cCampo $ "RGE_DTREN,RGE_DIAREN,RGE_MOTREN")
		lRet := .T.
	Endif
	If nOpcMVC <> 3 .And. cCampo $ "RGE_DATAIN,RGE_DATAFI,RGE_TIPOCO"
		lRet := .F.
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GP721Mnt    ³ Autor ³ RH - Inovacao         ³ Data ³ 02.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializa o controle do Menu e executa a opcao selecionada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GP721Mnt(nOpc)				                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc - numero com o numero da opcao do menu                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEA721 - Localização Austrália                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GP721Mnt(nOpc)
Local bCampo:= {|nCPO| Field(nCPO) }
Local nI	:= 0

nOpcMVC := nOpc

// Posiciona no funcionario corrente
If nOpcMVC <> 3 .And.	nOpcMVC <> 7 .And. nOpcMVC <> 8 // Diferente de Inclusao , Renovacao Lote, Alteracao Lote

	dbSelectArea("SRA")
	SRA->( dbSetOrder( 1 ) ) 
	SRA->( dbSeek( RGE->RGE_FILIAL + RGE->RGE_MAT ) )

	// Carrega o conteudo dos campos em variaveis para serem utilizadas nas funcoes existentes
	FOR ni := 1 TO SRA->(FCount())
		M->&(EVAL(bCampo,ni)) := FieldGet(ni)
	NEXT ni

	// Variaveis utilizadas no controle das informacoes do funcionario
	cFilSRA		:= SRA->RA_FILIAL
	cMatSRA		:= SRA->RA_MAT
	cProcSRA	:= SRA->RA_PROCES
	dDataRGE	:= If(SRA->RA_ADMISSA > dDataBase,SRA->RA_ADMISSA,dDataBase)
	aPerAtual	:= {}

	dbSelectArea("RGE")
	
	//------------------------------------------
	//Busca o Periodo em aberto
	//------------------------------------------
	fGetPerAtual( @aPerAtual, xFilial("RCH",cFilSRA), cProcSRA, fGetRotOrdinar()  )
	//Retorno do Array aPerAtual
	// RCH_PER		- Codigo do Periodo
	// RCH_NUMPAG	- Numero de Pagamento/Semana
	// RCH_ROTEIR	- Codigo do Roteiro
	// RCH_MES		- Mes de Referencia
	// RCH_ANO		- Ano de Referncia
	// RCH_DTINI	- Data Inicial do Periodo
	// RCH_DTFIM	- Data Final do Periodo
	// RCH_PROCES	- Numero do Processo

Endif
	
If ( nOpcMVC == 1 ) // Visualizar

	// Chama a funcao de visualizacao do historico do contrato
	FWExecView( STR0009 ,'GPEA721', nOpcMVC, , { ||lRet:=.T., lRet} )	// "Historico de Contrato

// Verifica se as opcoes de Visualizacao,Inclusao,Alteracao,Renovacao foram selecionada para execucao em MVC
ElseIf nOpcMVC == 3	// Inclusao

	// Chama a funcao de inclusao do historico do contrato
	FWExecView( STR0009 ,'GPEA721', 3, , { ||lRet:=.T., lRet} )	// "Historico de Contratos"

ElseIf ( nOpcMVC == 4 .Or. nOpcMVC == 6 ) // Visualizar ou Alterar ou Renovar

	// Chama a funcao de Alteracao ou Renovacao do historico do contrato
	FWExecView( STR0009 ,'GPEA721', 4, , { ||lRet:=.T., lRet} )	// "Historico de Contratos"

ElseIf nOpcMVC == 5 // Excluir

	// Chama a funcao de exclusao do historico do contrato
	FWExecView(STR0009 ,'GPEA721', 5, , { ||lRet:=.T., lRet} )	// "Historico de Contratos"

ElseIf nOpcMVC == 7	// Renovacao em Lote
	GP721Renova()
	
ElseIf nOpcMVC == 8 // Alteracao em Lote
	GP721Altera()
	
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721COMMIT³ Autor ³ RH - Inovacao        ³ Data ³ 06/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as informacoes na opcao do cadastro                   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExpO1 := objeto o mdelo atual         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³True 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721COMMIT(oModel)
Local aRHVCpos		:= RGE->(dbStruct())
Local nA			:= 0
Local cSeq			:= "000000"
Local nSalario 		:= 0
Local cAliasNext	:= ""
Local cQryWhere		:= ""
Local lAtuRHV 		:= .T.
Default oModel := Nil

Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza Gravação na Tabela RGE e RHV                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If nOpcMVC == 3	// Inclusao

		If FWFormCommit( oModel )

            RecLock( "RGE" , .F.)
				RGE_NUMID	:= DTOS(Date())+SubStr(Time(),1,8)
			MsUnLock()

			DbSelectArea("RHV")
			DbSetOrder(1)

			For nA := 1 to Len(aRHVCpos)
				// Na inclusao desconsidera os campos abaixo
				If !(AllTrim(aRHVCpos [ nA , 1 ]) $ "RGE_FILIAL,RGE_MAT,RGE_NUMID,RGE_DTREN,RGE_DIAREN,RGE_MOTREN,RGE_DTMOV")
					
					cConteudo := ""
					If !(GetSx3Cache( Upper( AllTrim(aRHVCpos [ nA , 1 ]) ) , "X3_TIPO" ) == "M")

						cConteudo := oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ]))
						If ValType(cConteudo) == "D"
							cConteudo  := DTOC( cConteudo )
						ElseIf ValType(cConteudo) == "N"
							cConteudo  := STR( cConteudo )
						ElseIf ValType(cConteudo) == "L"
							cConteudo  := If(cConteudo,".T.",".F.")
						Endif	 

					Else
						If !Empty(oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ])))
							cConteudo := STR0024	// "Visualize o campo Memo"
						Endif
					Endif
                    
					RecLock("RHV",.T.)
					RHV_FILIAL	:= cFilSRA
					RHV_MAT		:= cMatSRA
					RHV_SEQ		:= "0001" + GetSx3Cache( Upper( AllTrim(aRHVCpos [ nA , 1 ]) ) , "X3_ORDEM" )
					RHV_DATA	:= oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV')
					RHV_CAMPO	:= AllTrim(aRHVCpos [ nA , 1 ])
					RHV_CONTEU	:= cConteudo
					If GetSx3Cache( Upper( AllTrim(aRHVCpos [ nA , 1 ]) ) , "X3_TIPO" ) == "M"
						RHV_COMPSF	:= oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ]))
					Endif
				   	RHV->(MsUnlock())
				Endif
			Next

			// Atualiza os campos de Salario, 			
			// Categoria igual a "Trabalhador por Hora" ou "Estagiário por Hora" (Salário Anual  / 12 meses) / Horas Trabalhadas no Mês
			// (RGE_SANUAL / 12             ) / RGE_HRSMES
			//
			// Categoria igual a "Trabalhador por Mês", "Estagiário por Mês" e  "Trabalhador por Comissão" (Salário Anual  / 12 meses)
			// (RGE_SANUAL / 12             )
			
			M->RA_SALARIO := RGE->RGE_SANUAL / 12
			
			If RGE->RGE_CATFUN $ "H,G"	// H-Horista , G-Estagiario Horista
				M->RA_SALARIO := Round( M->RA_SALARIO / RGE->RGE_HRSMES , 2)
			Else
				M->RA_SALARIO := Round( M->RA_SALARIO, 2)
			Endif

			M->RA_TIPOALT	:= RGE->RGE_TIPSAL
			M->RA_DATAALT	:= RGE->RGE_DTMOV
			M->RA_CATFUNC	:= RGE->RGE_CATFUN
			M->RA_TIPOPGT	:= RGE->RGE_FREQPG
			M->RA_HRSMES	:= RGE->RGE_HRSMES
			M->RA_HRSEMAN	:= RGE->RGE_HRSSEM

		EndIf
	ElseIf nOpcMVC == 4	.Or. nOpcMVC == 6 // Manutencao ou Renovacao

			cSeq		:= "0001"
			cAliasNext	:= GetNextAlias()
			cQryWhere	:= "%RHV_FILIAL = '" + RGE->RGE_FILIAL + "' AND RHV_MAT = '" + RGE->RGE_MAT + "'"
			cQryWhere   += " AND RHV.D_E_L_E_T_ = ' ' %"
			//-- Busca a ultima sequencia do funcionario para acrescentar mais um numero e gravar
			BeginSql alias cAliasNext
				SELECT MAX(RHV_SEQ) AS SEQ
				FROM %table:RHV% RHV
				WHERE %exp:cQryWhere%
			EndSql
			
			//-- Seleciona a ultima sequencia
			Dbselectarea(cAliasNext)
			If !(cAliasNext)->(eof())

				// Guarda a ultima sequencia para comparacao
				cSeqAtu := SubStr( (cAliasNext)->(SEQ) , 1, 4)

				// Adiciona um numero na ultima sequencia
				cSeq := Soma1( SubStr( (cAliasNext)->(SEQ), 1, 4))

			Endif
			dbCloseArea()

			DbSelectArea("RHV")
			DbSetOrder(3)

			For nA := 1 to Len(aRHVCpos)
				// Na Manutencao desconsidera os campos abaixo
				If ( nOpcMVC == 4 .And. !(AllTrim(aRHVCpos [ nA , 1 ]) $ "RGE_FILIAL,RGE_MAT,RGE_NUMID,RGE_DTREN,RGE_DIAREN,RGE_MOTREN,RGE_DTMOV")) .Or.;
					( nOpcMVC == 6 .And. !(AllTrim(aRHVCpos [ nA , 1 ]) $ "RGE_FILIAL,RGE_MAT,RGE_NUMID,RGE_DTMOV")) 
					
					If oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ])) <> RGE->(FieldGet( FieldPos( UPPER(AllTrim(aRHVCpos[ nA , 1] ) ) ) ))
					
						cConteudo	:= ""
						lAtuRHV		:= .F.

						If !(GetSx3Cache( Upper( AllTrim(aRHVCpos [ nA , 1 ]) ) , "X3_TIPO" ) == "M")
	
							cConteudo := oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ]))
							If ValType(cConteudo) == "D"
								cConteudo  := DTOC( cConteudo )
							ElseIf ValType(cConteudo) == "N"
								cConteudo  := STR( cConteudo )
							ElseIf ValType(cConteudo) == "L"
								cConteudo  := If(cConteudo,".T.",".F.")
							Endif	 
	
						Else
							If !Empty(oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ])))
								cConteudo := STR0024 // "Visualize o campo Memo"
							Endif
						Endif
	                    
						RHV->(DbSetOrder(3))
						If RHV->( dbSeek( cFilSRA + cMatSRA + Padr(aRHVCpos [ nA , 1 ],10) + cSeqAtu ))
							If AllTrim(RHV->RHV_CONTEU) <> cConteudo
								lAtuRHV := .T.
							Endif
						Else
							lAtuRHV := .T.
						Endif

						If	lAtuRHV
							RecLock("RHV",.T.)
							RHV_FILIAL	:= cFilSRA
							RHV_MAT		:= cMatSRA
							RHV_SEQ		:= cSeq + GetSx3Cache( Upper( AllTrim(aRHVCpos [ nA , 1 ]) ) , "X3_ORDEM" )
							RHV_DATA	:= oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV')
							RHV_CAMPO	:= AllTrim(aRHVCpos [ nA , 1 ])
							RHV_CONTEU	:= cConteudo
							If GetSx3Cache( Upper( AllTrim(aRHVCpos [ nA , 1 ]) ) , "X3_TIPO" ) == "M"
								RHV_COMPSF	:= oModel:GetValue( 'RGEMASTER', AllTrim(aRHVCpos [ nA , 1 ]))
							Endif
						   	RHV->(MsUnlock())
						Endif
					Endif
				Endif
			Next


			If FWFormCommit( oModel )

	            // Gravacao da tabela RGE com os itens do periodo em aberto
	            // Caso o periodo atual esteja em branco ou estiver dentro do periodo grava as informacoes na tabela RGE
				If (Empty( aPerAtual [ 1 , 6 ]) .And. Empty( aPerAtual [ 1 , 7 ] )) .Or. ;
					oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV') >= aPerAtual [ 1 , 6 ] .And. oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV') <= aPerAtual [ 1 , 7 ]

		            RecLock( "RGE" , .F.)
					RGE_NUMID	:= DTOS(Date())+SubStr(Time(),1,8)
					MsUnLock()		

				
					// Atualiza os campos de Salario, 			
					// Categoria igual a "Trabalhador por Hora" ou "Estagiário por Hora" (Salário Anual  / 12 meses) / Horas Trabalhadas no Mês
					// (RGE_SANUAL / 12             ) / RGE_HRSMES
					//
					// Categoria igual a "Trabalhador por Mês", "Estagiário por Mês" e  "Trabalhador por Comissão" (Salário Anual  / 12 meses)
					// (RGE_SANUAL / 12             )
					
					If oModel:GetValue( 'RGEMASTER', 'RGE_CATFUN') $ "H,G"	// H-Horista , G-Estagiario Horista
						nSalario := Round( ( oModel:GetValue( 'RGEMASTER', 'RGE_SANUAL') /12 ) / oModel:GetValue( 'RGEMASTER', 'RGE_HRSMES') , 2)
					Else
						nSalario := Round( oModel:GetValue( 'RGEMASTER', 'RGE_SANUAL') / 12 , 2)
					Endif
		
					IF !( SRA->RA_SALARIO == nSalario .And. SRA->RA_TIPOALT == oModel:GetValue( 'RGEMASTER', 'RGE_TIPSAL') )
		
						/*/
						ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						³Grava as Informacoes no SR3 e SR7                       	 ³
						ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
						fGravaSr3(GetMemVar( "RA_DATAALT" ),GetMemVar("RA_TIPOALT"),GetMemVar("RA_SALARIO"))
		
						/*/
						ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						³Grava as Informacoes no SR9 - Historico de Alteracoes     	 ³
						ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
						If SRA->RA_DATAALT <> oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV')
							fGravaSr9( 'RA_DATAALT', oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV') , SRA->RA_DATAALT )
						Endif
						If SRA->RA_TIPOALT <> oModel:GetValue( 'RGEMASTER', 'RGE_TIPSAL')
							fGravaSr9( 'RA_TIPOALT', oModel:GetValue( 'RGEMASTER', 'RGE_TIPSAL'), SRA->RA_TIPOALT )
						Endif
						If SRA->RA_CATFUNC <> oModel:GetValue( 'RGEMASTER', 'RGE_CATFUN')
							fGravaSr9( 'RA_CATFUNC', oModel:GetValue( 'RGEMASTER', 'RGE_CATFUN'), SRA->RA_CATFUNC )
						Endif
						If SRA->RA_TIPOPGT <> oModel:GetValue( 'RGEMASTER', 'RGE_FREQPG')
							fGravaSr9( 'RA_TIPOPGT', oModel:GetValue( 'RGEMASTER', 'RGE_FREQPG'), SRA->RA_TIPOPGT )
						Endif
						If SRA->RA_HRSMES <> oModel:GetValue( 'RGEMASTER', 'RGE_HRSMES')
							fGravaSr9( 'RA_HRSMES', oModel:GetValue( 'RGEMASTER', 'RGE_HRSMES'), SRA->RA_HRSMES )
						Endif
						If SRA->RA_HRSEMAN <> oModel:GetValue( 'RGEMASTER', 'RGE_HRSSEM')
							fGravaSr9( 'RA_HRSEMAN', oModel:GetValue( 'RGEMASTER', 'RGE_HRSSEM'), SRA->RA_HRSEMAN )
						Endif
	
						RecLock( "SRA" , .F. )
		
						SRA->RA_TIPOALT	:= oModel:GetValue( 'RGEMASTER', 'RGE_TIPSAL')
						SRA->RA_DATAALT	:= oModel:GetValue( 'RGEMASTER', 'RGE_DTMOV')
						SRA->RA_SALARIO	:= nSalario
						SRA->RA_CATFUNC	:= oModel:GetValue( 'RGEMASTER', 'RGE_CATFUN')
						SRA->RA_TIPOPGT	:= oModel:GetValue( 'RGEMASTER', 'RGE_FREQPG')
						SRA->RA_HRSMES	:= oModel:GetValue( 'RGEMASTER', 'RGE_HRSMES')
						SRA->RA_HRSEMAN	:= oModel:GetValue( 'RGEMASTER', 'RGE_HRSSEM')
						
						MsUnLock()
		
					EndIF
				Endif
			Endif
	ElseIf nOpcMVC == 5	// Exclusao

		// Exclui os itens dos contratos
		dbSelectArea("RHV")
		If RHV->( dbSeek ( RGE->RGE_FILIAL + RGE->RGE_MAT ) )
			While RHV->(!Eof()) .And. RGE->RGE_FILIAL + RGE->RGE_MAT == RHV->RHV_FILIAL + RHV->RHV_MAT
				RecLock( "RHV", .F.)
				dbDelete()
				MsUnLock()
				RHV->(dbSkip())
			Enddo
		Endif
	
		// Exclui Cabecalho dos contratos
		dbSelectArea("RGE")
		RecLock("RGE",.F.)
		dbDelete()
		MsUnLock()
	
	Endif

End Transaction

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721IniCpo³ Autor ³ RH - Inovacao        ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa o conteudo dos campos conforme o tipo            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721IniCpo(nTipo)			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nExpN1 - Numero identificando o tipo 1-IniPad 2-Picture     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpC1 - caracter com o conteudo de retorno 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721IniCpo(nTipo)
Local cRet		:= ""
Local cTpCpo	:= ""
Local cPictCpo	:= ""

Default nTipo := 1

If !INCLUI

	If nTipo == 1 
  		cRet := GetSx3Cache( Upper( AllTrim( RHV->RHV_CAMPO ) ) , "X3_TITENG" )
	ElseIf nTipo == 2

		// Faz tratamento da apresentacao do conteudo dos campos conforme o seu tipo
		If !Empty(RHV->RHV_CAMPO)
	  		cTpCpo		:= GetSx3Cache( Upper( AllTrim( RHV->RHV_CAMPO ) ) , "X3_TIPO" )
	  		cPictCpo	:= GetSx3Cache( Upper( AllTrim( RHV->RHV_CAMPO ) ) , "X3_PICTURE" )
	  		nTamCpo		:= GetSx3Cache( Upper( AllTrim( RHV->RHV_CAMPO ) ) , "X3_TAMANHO" )
			
			If ValType( cTpCpo ) <> "U"
				If cTpCpo $ "C,D"
					If !Empty(GetSx3Cache( Upper( AllTrim( RHV->RHV_CAMPO ) ) , "X3_CBOX" ))
						cRet := GP721Combo(AllTrim( RHV->RHV_CAMPO ),AllTrim(RHV->RHV_CONTEU))[Val(RHV->RHV_CONTEU)]
					Else
						cRet := AllTrim(RHV->RHV_CONTEU)
					Endif
		  		ElseIf cTpCpo == "N"
 					cRet := AllTrim(TransForm(Val(RHV->RHV_CONTEU),cPictCpo))
				ElseIf cTpCpo == "L"
					cRet := If(RHV->RHV_CONTEU == ".T.",STR0025,STR0026) // "Verdadeiro" ### "Falso"
				ElseIf cTpCpo == "M"
					cRet := STR0024 // "<Visualizar o campo Memo>"
		  		Endif
			Endif
			
		Endif	

	Endif
	
Endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721TudoOK³ Autor ³ RH - Inovacao        ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realizada a validacao do cadastro de Contratos              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721TudoOk(oModel)			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oExpO1 - objeto do modelo atual                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpL1 - Logico definindo se a validacao foi ok 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721TudoOK(oModel)
Local lRet		:= .T.

If nOpcMVC == 3 .Or. nOpcMVC == 4
	// Valida se o tipo de contrato for determindado e se a data final do contrato foi digitada
	If fDescRCC("S003",FwFldGet( 'RGE_TIPOCO' ),1,3,70,1) == '1' .And. ;
		( Empty( FwFldGet( 'RGE_DATAFI' ) ) .Or. FwFldGet( 'RGE_DATAFI' ) < FwFldGet( 'RGE_DATAIN' ) )
		Help( ,, 'Help',, STR0027 , 1, 0 )	// 'Para contrato tipo Determinado é obrigatório o preenchimento da Data Final.'
		lRet := .F.
	EndIf

	// Valida se a data final do contrato esta dentro dos limites estabelecidos na tabela S003
	If !Empty( FwFldGet( 'RGE_DATAFI' )  )
		If nOpcMVC == 3 .And. !GP721VldDias(FwFldGet( 'RGE_DATAFI' ) - FwFldGet( 'RGE_DATAIN' ) + 1)
			Help( ,, 'Help',, STR0028 , 1, 0 )	// 'Data Final de contrato invalida, verifique Tabela de Tipos de Contratos.'
			lRet := .F.
		Endif
		If FwFldGet( 'RGE_DATAFI' ) <= FwFldGet( 'RGE_DATAIN' )
			Help( ,, 'Help',, STR0029, 1, 0 )	// 'Data Final menor que a Data Inicial, verifique o intervalo corretamente.'
			lRet := .F.
		Endif
	Endif

	If !Empty( FwFldGet( 'RGE_VCTEXP' ) ) .And. !Gp721VldDt( FwFldGet( 'RGE_VCTEXP' ) ) 
		Help( ,, 'Help',, STR0030 , 1, 0 )	// "Data da 1a.Experiencia invalida, favor verificar o intervalo das datas do contrato."
		lRet := .F.
	Endif

	If !Empty( FwFldGet( 'RGE_VCTEX2' ) ) .And. !Gp721VldDt( FwFldGet( 'RGE_VCTEX2' ) )
		Help( ,, 'Help',, STR0031 , 1, 0 ) // 'Data da 2a.Experiencia invalida, favor verificar o intervalo das datas do contrato.'
		lRet := .F.
	Endif

	If !Empty( FwFldGet( 'RGE_VCTEX2' ) ) .And. ;
		!Empty( FwFldGet( 'RGE_VCTEXP' ) ) .And. ;
		FwFldGet( 'RGE_VCTEX2' ) <= FwFldGet( 'RGE_VCTEXP' )
		Help( ,, 'Help',, STR0032 	, 1, 0 ) // "Data da 2a.Experiencia menor/igual que a data da 1a.Experiencia."
		lRet := .F.
	Endif

	If FwFldGet( 'RGE_SANUAL' ) == 0.00 .And. !( FwFldGet( 'RGE_CATFUN' ) $ "C,T" )
		Help( ,, 'Help',, STR0033 , 1, 0 )	// 'O Salario devera ser preenchido para o tipo de categoria informada.'
		lRet := .F.
	Endif

	If FwFldGet( 'RGE_SANUAL' ) <> nSalAnt .And. Empty( FwFldGet( 'RGE_TIPSAL' ) ) 
		Help( ,, 'Help',, STR0034 , 1, 0 )	// 'O campo Tipo de Alteração Salarial deve ser preenchido.'
		lRet := .F.
	Endif

ElseIf nOpcMVC == 6
	If !Empty( FwFldGet( 'RGE_DTREN' ) ) .And. !Gp721VldDt( FwFldGet( 'RGE_DTREN' ) )
		Help( ,, 'Help',, STR0035 , 1, 0 )	// 'Data de renovacao invalida, favor verificar o intervalo das datas do contrato.'
		lRet := .F.
	Endif

	If FwFldGet( 'RGE_DIAREN' ) > 0 .And. !GP721VldDias(FwFldGet( 'RGE_DIAREN' ))
		Help( ,, 'Help',, STR0036, 1, 0 )	// 'Numero de dias de renovacao invalido, verifique Tabela de Tipos de Contratos.'
		lRet := .F.
	Endif

Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Gp721VldDt ³ Autor ³ RH - Inovacao        ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realizada a validacao do data final com a data inicial      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Gp721VldDt(dConteudo)			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oExpD1 - Data com o conteudo a ser validado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpL1 - Logico definindo se a validacao foi ok 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function Gp721VldDt(dConteudo)
Local lRet	:= .F.
Default dConteudo := &(ReadVar())

If dConteudo >= FwFldGet( 'RGE_DATAIN' ) 
	If !Empty(FwFldGet( 'RGE_DATAFI' )) .And. AllTrim(ReadVar()) <> "M->RGE_DTREN" .And. AllTrim(ReadVar()) <> "M->RGE_VCTEXP"
		If dConteudo <= FwFldGet( 'RGE_DATAFI' )
			lRet := .T.
		Endif
	Else
		lRet := .T.
	Endif
Endif	

If !lRet
	MsgAlert(STR0042,STR0021)	// 'Data Invalida, favor verificar o intervalo das datas do contrato.' ### 'Atencao'
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Gp721DtnDias³ Autor ³ RH - Inovacao       ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realizada a validacao do numero minino de dias de contrato  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Gp721DtnDias()				         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpL1 - Logico definindo se a validacao foi ok 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                            
Function Gp721DtnDias()
Local aArea := GetArea()
Local lRet := .T.

If FDescRCC("S003",FwFldGet( 'RGE_TIPOCO' ) ,1,3,70,1) == '1' .And. ;
	Val(FDescRCC("S003",FwFldGet( 'RGE_TIPOCO' ) ,1,3,54,4)) <= 1
	lRet := .F.
Endif

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Gp721VldSal ³ Autor ³ RH - Inovacao       ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realizada a inicilizacao do campo Motivo de Alt.Salario  	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Gp721VldSal()					         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpL1 - Logico definindo se a validacao foi ok 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function Gp721VldSal()
Local oModel	:= FWModelActive()
Local oModelRGE := oModel:GetModel( 'RGEMASTER' )

If FwFldGet( 'RGE_SANUAL' ) <> nSalAnt
	oModelRGE:LoadValue( 'RGE_TIPSAL',Space(TAMSX3('RGE_TIPSAL')[1]) )
Endif
	
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721LPRE   ³ Autor ³ RH - Inovacao       ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realizada a validacao da delecao dos itens da tabela RHV 	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721LPRE(oModelGrid, nLinha, cAcao, cCampo )				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - objeto do modelo atual                              ³±±
±±³          ³ExpN1 - Numero de linha do Grid                             ³±±
±±³          ³ExpC1 - TIpo da Acao a ser analisada                        ³±±
±±³          ³ExpC2 - Nome do campo a ser analisado                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpL1 - Logico definindo se a validacao foi ok 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GP721LPRE( oModelGrid, nLinha, cAcao, cCampo )
Local lRet   := .T.
Local oModel     := oModelGrid:GetModel()

// Valida se pode ou nao deletar uma linha do Grid
If cAcao == 'DELETE' 

	// Verifica se a data está inferior a data final do periodo em aberto
	If oModel:GetValue( 'RHVDETAIL', 'RHV_DATA') <= aPerAtual [ 1 , 7 ]
		lRet := .F.
		Help( ,, 'Help',, STR0037, 1, 0 )	// 'Nao permitido apagar lançamentos do periodo em aberto ou anteriores.'
	Endif

	// Verifica se eh a primeira sequencia e nao deixa excluir
	If SubStr( oModel:GetValue( 'RHVDETAIL', 'RHV_SEQ'), 1 , 4)  == '0001'
		lRet := .F.
		Help( ,, 'Help',, STR0038 , 1, 0 ) // 'Nao permitido apagar lançamentos iniciais do contrato.'
	Endif

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721Combo  ³ Autor ³ RH - Inovacao       ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega o conteudo do X3_CBOX para pesquisar a descricao 	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721Combo(cCampo,cCombo)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - caracter com o conteudo do campo a ser pesquisado   ³±±
±±³          ³ExpC2 - caracter com o numero do combo a ser utilizado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cExpA1 - array com o conteudo do combobox 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721Combo(cCampo,cCombo)
Local aArea    := GetArea()
Local cBox     := ""
Local aBox     := {}
Local nPosicao1:= 0
Local nPosicao2:= 0
Local cElem1 	:= cElem2:= ""

dbSelectArea("SX3")
dbSetOrder(2)
If ( MsSeek(cCampo) )
	If __LANGUAGE == "PORTUGUESE"
		cBox  := SX3->X3_CBOX
	ElseIf __LANGUAGE == "SPANISH"
		cBox  := SX3->X3_CBOXSPA
	ElseIf __LANGUAGE == "ENGLISH"
		cBox  := SX3->X3_CBOXENG
	EndIf
	While ( !Empty(cBox) )
		nPosicao1   := At(";",cBox)
		If ( nPosicao1 == 0 )
			nPosicao1 := Len(cBox)+1
		EndIf
		nPosicao2   := At("=",cBox)
		cElem1 := SubStr(cBox,1,nPosicao2-1)
		cElem2 := SubStr(cBox,nPosicao2+1,nPosicao1-nPosicao2-1)
		aadd(aBox,cElem1+' - '+cElem2,cElem1)
		cBox := SubStr(cBox,nPosicao1+1)
	EndDo
EndIf
dbSelectArea("SX3")
dbSetOrder(1)

RestArea(aArea)
Return(aBox)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721Renova ³ Autor ³ RH - Inovacao       ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Renovacao dos contratos conforme parametros 	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721Renova()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                      				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721Renova()
	
	Pergunte("GPA721REN", .F.)
	
	TNewProcess():New("GPA721REN", STR0039, {|oSelf| GP721RenProcess(oSelf)}, STR0040, "GPA721REN", NIL, NIL, NIL, NIL, .T., .F.)	//"Renovacao em Lote" ### "Esta rotina realiza a Renovacao dos Contratos em Lote!"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721RenProcess³ Autor ³ RH - Inovacao    ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Renovacao dos contratos conforme parametros 	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721RenProcess(oProcess)									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - objeto que sera atualizado o progresso             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                      				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GP721RenProcess(oProcess)   
Local aArea		:= GetArea()
Local nOldSet	:= SetVarNameLen(255)
Local nCount	:= 0
Local nA		:= 0
Local cAliasRGE	:= ""
Local cAliasNext:= ""
Local cQryWhere	:= ""
Local cSeq		:= "000000"

Private aRetLog  := {}

// colocar a query aqui
cAliasRGE := GetNextAlias()	
		
//--Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
MakeSqlExpr("GPA721REN")

cWhere := "%"	// + MV_PAR01 + " AND " + MV_PAR02 + " AND RGE.RGE_DATAFI <= '" + DTOS(MV_PAR03) + "' AND RGE.D_E_L_E_T_ = ' ' %"
If !Empty(MV_PAR01)
	cWhere += MV_PAR01
Endif
If !Empty(MV_PAR02)
	If !Empty(MV_PAR01)
		cWhere += ' AND '
	Endif
	cWhere += MV_PAR02
Endif
If !Empty(MV_PAR03)
	If !Empty(MV_PAR01) .Or. !Empty(MV_PAR02)
		cWhere += ' AND '
	Endif
	cWhere += "RGE.RGE_DATAFI <= '" + DTOS(MV_PAR03) + "'"
Endif
If !Empty(MV_PAR04)
	If !Empty(MV_PAR01) .OR. !Empty(MV_PAR02) .OR. !Empty(MV_PAR03)
		cWhere += ' AND '
	Endif
	cWhere += "RGE.RGE_DATAIN <= '" + DTOS(MV_PAR04) + "'"
Endif
If !Empty(MV_PAR01) .OR. !Empty(MV_PAR02) .OR. !Empty(MV_PAR03) .OR. !Empty(MV_PAR04)
	cWhere += ' AND '
Endif
cWhere += " RGE.D_E_L_E_T_ = ' ' %"

BeginSql alias cAliasRGE
   	SELECT RGE.*,RGE.R_E_C_N_O_ AS RECNO
	FROM %table:RGE% RGE
	WHERE %exp:cWhere%
	ORDER BY RGE_DATAFI,RGE_DTMOV DESC
EndSql

//getlastquery()[2]

oProcess:SetRegua1(1)
oProcess:SaveLog(STR0041)	//"Inicio de processamento"

Begin Transaction
	
	While (cAliasRGE)->(!Eof())

		If (oProcess:lEnd)
			Break
		EndIf

		SRA->( dbSetOrder( 1 ) ) 
		SRA->( dbSeek( (caliasRGE)->(RGE_FILIAL) + (caliasRGE)->(RGE_MAT) ) )

		If mv_par06 == 2	// No. de Dias de Renovacao do parametro
			If !GP721VldDias( mv_par07, (caliasRGE)->(RGE_TIPOCO) )
				oProcess:SaveLog(STR0043 + (caliasRGE)->(RGE_FILIAL) + "-" + (caliasRGE)->(RGE_MAT)+ "-" + SRA->RA_NOME) // "Contrato nao atualizado "
				(cAliasRGE)->(dbSkip())
				Loop
			Endif
		Endif

		aPerAtual	:= {}
		//-----------------------------------------------------------
		//Busca o Periodo em aberto conforme processo do funcionario
		//-----------------------------------------------------------
		fGetPerAtual( @aPerAtual, xFilial("RCH",(caliasRGE)->(RGE_FILIAL)), SRA->RA_PROCES, fGetRotOrdinar()  )
		//Retorno do Array aPerAtual
		// RCH_PER		- Codigo do Periodo
		// RCH_NUMPAG	- Numero de Pagamento/Semana
		// RCH_ROTEIR	- Codigo do Roteiro
		// RCH_MES		- Mes de Referencia
		// RCH_ANO		- Ano de Referncia
		// RCH_DTINI	- Data Inicial do Periodo
		// RCH_DTFIM	- Data Final do Periodo
		// RCH_PROCES	- Numero do Processo
			
		oProcess:IncRegua1(Str(nCount++))
		oProcess:SetRegua2(0)
		oProcess:IncRegua2( (caliasRGE)->(RGE_FILIAL) + "-" + (caliasRGE)->(RGE_MAT)+ "-" + SRA->RA_NOME)
	
		cSeq		:= "0001"
		cAliasNext	:= GetNextAlias()
		cQryWhere	:= "%RHV_FILIAL = '" + (cAliasRGE)->RGE_FILIAL + "' AND RHV_MAT = '" + (cAliasRGE)->RGE_MAT + "'"
		cQryWhere   += " AND RHV.D_E_L_E_T_ = ' ' %"	
		//-- Busca a ultima sequencia do funcionario para acrescentar mais um numero e gravar
		BeginSql alias cAliasNext
			SELECT MAX(RHV_SEQ) AS SEQ
			FROM %table:RHV% RHV
			WHERE %exp:cQryWhere%
		EndSql
		
		//-- Seleciona a uiltima sequencia
		Dbselectarea(cAliasNext)
		If !(cAliasNext)->(eof())
	
			// Guarda a ultima sequencia para comparacao
			cSeqAtu := SubStr( (cAliasNext)->(SEQ) , 1, 4)
	
			// Adiciona um numero na ultima sequencia
			cSeq := Soma1( SubStr( (cAliasNext)->(SEQ), 1, 4))
	
		Endif
		dbCloseArea()
	
		dbSelectArea(cAliasRGE)
				
		DbSelectArea("RHV")
		DbSetOrder(3)
	
		// Campo Data de Renovacao
		RecLock("RHV",.T.)
		RHV_FILIAL	:= (cAliasRGE)->RGE_FILIAL
		RHV_MAT		:= (cAliasRGE)->RGE_MAT
		RHV_SEQ		:= cSeq + GetSx3Cache( 'RGE_DTREN' , "X3_ORDEM" )
		RHV_DATA	:= mv_par04
		RHV_CAMPO	:= 'RGE_DTREN'
		RHV_CONTEU	:= DTOC(mv_par04)
	   	RHV->(MsUnlock())
	
		// Campo Motivo da Renovacao
		RecLock("RHV",.T.)
		RHV_FILIAL	:= (cAliasRGE)->RGE_FILIAL
		RHV_MAT		:= (cAliasRGE)->RGE_MAT
		RHV_SEQ		:= cSeq + GetSx3Cache( 'RGE_MOTREN' , "X3_ORDEM" )
		RHV_DATA	:= mv_par04
		RHV_CAMPO	:= 'RGE_MOTREN'
		RHV_CONTEU	:= mv_par05
	   	RHV->(MsUnlock())
	
		// Dias de Renovacao
		RecLock("RHV",.T.)
		RHV_FILIAL	:= (cAliasRGE)->RGE_FILIAL
		RHV_MAT		:= (cAliasRGE)->RGE_MAT
		RHV_SEQ		:= cSeq + GetSx3Cache( 'RGE_DIAREN' , "X3_ORDEM" )
		RHV_DATA	:= mv_par04
		RHV_CAMPO	:= 'RGE_DIAREN'
		If mv_par06 == 1	// No. de Dias de renovacao do Tipo de Contrato atual
			RHV_CONTEU	:= fDescRCC("S003",(cAliasRGE)->RGE_TIPOCO,1,3,54,4)
		Else	// No. de Dias de Renovacao do parametro
			RHV_CONTEU	:= AllTrim(Str(mv_par07))
		Endif
	   	RHV->(MsUnlock())
	
		// Data final do contrato conforme dias de renovacao
		RecLock("RHV",.T.)
		RHV_FILIAL	:= (cAliasRGE)->RGE_FILIAL
		RHV_MAT		:= (cAliasRGE)->RGE_MAT
		RHV_SEQ		:= cSeq + GetSx3Cache( 'RGE_DATAFI' , "X3_ORDEM" )
		RHV_DATA	:= mv_par04
		RHV_CAMPO	:= 'RGE_DATAFI'
		If mv_par06 == 1	// No. de Dias de renovacao do Tipo de Contrato atual
			RHV_CONTEU	:= DTOC(mv_par04 + Val(fDescRCC("S003",(cAliasRGE)->RGE_TIPOCO,1,3,54,4)))
		Else	// No. de Dias de Renovacao do parametro
			RHV_CONTEU	:= DTOC(mv_par04 + mv_par07)
		Endif
	   	RHV->(MsUnlock())
	
		// Gravacao da tabela RGE com os itens do periodo em aberto
		// Caso o periodo atual esteja em branco ou estiver dentro do periodo grava as informacoes na tabela RGE
		If (Empty( aPerAtual [ 1 , 6 ]) .And. Empty( aPerAtual [ 1 , 7 ] )) .Or. ;
			mv_par04 >= aPerAtual [ 1 , 6 ] .And. mv_par04 <= aPerAtual [ 1 , 7 ]
	
			RGE->( dbGoTo( (cAliasRGE)->RECNO ) )
	        RecLock( "RGE" , .F.)
			RGE_DTMOV	:= mv_par04
			RGE_DTREN	:= mv_par04
			RGE_MOTREN	:= mv_par05	
			RGE_MOVIM	:= "3"
						
			If mv_par06 == 1	// No. de Dias de renovacao do Tipo de Contrato atual
				RGE_DATAFI	:= mv_par04 + Val(fDescRCC("S003",(cAliasRGE)->RGE_TIPOCO,1,3,54,4))
			Else	// No. de Dias de Renovacao do parametro
				RGE_DATAFI	:= mv_par04 + mv_par07
			Endif
	
			If mv_par06 == 1	// No. de Dias de renovacao do Tipo de Contrato atual
				RGE_DIAREN	:= Val(fDescRCC("S003",(cAliasRGE)->RGE_TIPOCO,1,3,54,4))
			Else	// No. de Dias de Renovacao do parametro
				RGE_DIAREN	:= mv_par07
			Endif	
		
			RGE_NUMID	:= DTOS(Date())+SubStr(Time(),1,8)
			MsUnLock()		
	    Endif
	
		(cAliasRGE)->(dbSkip())
	
	Enddo	

End Transaction

oProcess:IncRegua1("")

SetVarNameLen(nOldSet)			

If !oProcess:lEnd
	Aviso(STR0044, STR0045 , {"Ok"})		//"Renovacao de Contrato" ### "Fim do processamento!"
	oProcess:SaveLog(STR0045)			//"Fim do processamento"
Else
	Aviso(STR0044, STR0046, {"Ok"})		//"Renovacao de Contrato" ### "Processamento cancelado pelo usuario!"
	oProcess:SaveLog(STR0046)			//"Processamento cancelado pelo usuario!"
EndIf
	
RestArea(aArea)

Return .T.                                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721Altera ³ Autor ³ RH - Inovacao       ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Alteracao em Lote 							 	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721Altera()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                      				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721Altera()
	
	Pergunte("GPA721ALT", .F.)
	
	TNewProcess():New("GPA721ALT", STR0047, {|oSelf| GP721AltProcess(oSelf)}, STR0048, "GPA721ALT", NIL, NIL, NIL, NIL, .T., .F.)	//"Alteracao em Lote" ### "Esta rotina realiza a Alteracao dos Contratos em Lote!"

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721AltProcess³ Autor ³ RH - Inovacao    ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Renovacao dos contratos conforme parametros 	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721AltProcess(oProcess)									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - objeto que sera atualizado o progresso             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                      				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function GP721AltProcess(oProcess)   
Local aArea		:= GetArea()
Local nOldSet	:= SetVarNameLen(255)
Local nCount	:= 0
Local nA		:= 0
Local cAliasRGE	:= ""
Local cAliasNext:= ""
Local cQryWhere	:= ""
Local cSeq		:= "000000"
Local cTpCpo 	:= ""
Local cGrvCpo 	:= ""

Private aRetLog  := {}

// colocar a query aqui
cAliasRGE := GetNextAlias()	
		
//--Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
MakeSqlExpr("GPA721ALT")

cWhere := "%"
If !Empty(MV_PAR01)
	cWhere += MV_PAR01
Endif
If !Empty(MV_PAR02)
	If !Empty(MV_PAR01)
		cWhere += ' AND '
	Endif
	cWhere += MV_PAR02
Endif
If !Empty(MV_PAR01) .OR. !Empty(MV_PAR02)
	cWhere += ' AND '
Endif
cWhere += " RGE.D_E_L_E_T_ = ' ' %"

BeginSql alias cAliasRGE
   	SELECT RGE.*,RGE.R_E_C_N_O_ AS RECNO
	FROM %table:RGE% RGE
	WHERE %exp:cWhere%
	ORDER BY RGE_DATAFI,RGE_DTMOV DESC
EndSql

oProcess:SetRegua1(1)
oProcess:SaveLog(STR0041)	//"Inicio de processamento"

Begin Transaction
	
	While (cAliasRGE)->(!Eof())

		If (oProcess:lEnd)
			Break
		EndIf

		SRA->( dbSetOrder( 1 ) ) 
		SRA->( dbSeek( (caliasRGE)->(RGE_FILIAL) + (caliasRGE)->(RGE_MAT) ) )

		aPerAtual	:= {}
		//-----------------------------------------------------------
		//Busca o Periodo em aberto conforme processo do funcionario
		//-----------------------------------------------------------
		fGetPerAtual( @aPerAtual, xFilial("RCH",(caliasRGE)->(RGE_FILIAL)), SRA->RA_PROCES, fGetRotOrdinar()  )
		//Retorno do Array aPerAtual
		// RCH_PER		- Codigo do Periodo
		// RCH_NUMPAG	- Numero de Pagamento/Semana
		// RCH_ROTEIR	- Codigo do Roteiro
		// RCH_MES		- Mes de Referencia
		// RCH_ANO		- Ano de Referncia
		// RCH_DTINI	- Data Inicial do Periodo
		// RCH_DTFIM	- Data Final do Periodo
		// RCH_PROCES	- Numero do Processo
			
		oProcess:IncRegua1(Str(nCount++))
		oProcess:SetRegua2(0)
		oProcess:IncRegua2( (caliasRGE)->(RGE_FILIAL) + "-" + (caliasRGE)->(RGE_MAT)+ "-" + SRA->RA_NOME)
	
		cSeq		:= "0001"
		cAliasNext	:= GetNextAlias()
		cQryWhere	:= "%RHV_FILIAL = '" + (cAliasRGE)->RGE_FILIAL + "' AND RHV_MAT = '" + (cAliasRGE)->RGE_MAT + "'"
		cQryWhere   += " AND RHV.D_E_L_E_T_ = ' ' %"
		//-- Busca a ultima sequencia do funcionario para acrescentar mais um numero e gravar
		BeginSql alias cAliasNext
			SELECT MAX(RHV_SEQ) AS SEQ
			FROM %table:RHV% RHV
			WHERE %exp:cQryWhere%
		EndSql
		
		//-- Seleciona a ultima sequencia
		Dbselectarea(cAliasNext)
		If !(cAliasNext)->(eof())
	
			// Guarda a ultima sequencia para comparacao
			cSeqAtu := SubStr( (cAliasNext)->(SEQ) , 1, 4)
	
			// Adiciona um numero na ultima sequencia
			cSeq := Soma1( SubStr( (cAliasNext)->(SEQ), 1, 4))
	
		Endif
		dbCloseArea()
	
		dbSelectArea(cAliasRGE)
				
		DbSelectArea("RHV")
		DbSetOrder(3)
	
		// Campo Data de Renovacao
		RecLock("RHV",.T.)
		RHV_FILIAL	:= (cAliasRGE)->RGE_FILIAL
		RHV_MAT		:= (cAliasRGE)->RGE_MAT
		RHV_SEQ		:= cSeq + GetSx3Cache( mv_par03 , "X3_ORDEM" )
		RHV_DATA	:= mv_par05
		RHV_CAMPO	:= mv_par03
		RHV_CONTEU	:= mv_par04
	   	RHV->(MsUnlock())
	
		// Gravacao da tabela RGE com os itens do periodo em aberto
		// Caso o periodo atual esteja em branco ou estiver dentro do periodo grava as informacoes na tabela RGE
		If (Empty( aPerAtual [ 1 , 6 ]) .And. Empty( aPerAtual [ 1 , 7 ] )) .Or. ;
			mv_par05 >= aPerAtual [ 1 , 6 ] .And. mv_par05 <= aPerAtual [ 1 , 7 ]

			cTpCpo 		:= GetSx3Cache( Upper( AllTrim( mv_par03 ) ) , "X3_TIPO" )
			cGrvCpo 	:= AllTrim(mv_par04)
			If cTpCpo $ "D"
				cGrvCpo := CTOD(AllTrim(mv_par04))
	  		ElseIf cTpCpo == "N"
				cGrvCpo := Val(AllTrim(mv_par04))
	  		Endif

			RGE->( dbGoTo( (cAliasRGE)->RECNO ) )
	        RecLock( "RGE" , .F.)
			RGE_DTMOV	:= mv_par05
			RGE_MOVIM	:= "2"
			RGE_NUMID	:= DTOS(Date())+SubStr(Time(),1,8)

			FieldPut( FieldPos( mv_par03 ), cGrvCpo )

			MsUnLock()		
	    Endif
	
		(cAliasRGE)->(dbSkip())
	
	Enddo	

End Transaction

oProcess:IncRegua1("")

SetVarNameLen(nOldSet)			

If !oProcess:lEnd
	Aviso(STR0047, STR0045, {"Ok"})		//"Alteracao em Lote" ### "Fim do processamento!"
	oProcess:SaveLog(STR0045)			//"Fim do processamento"
Else
	Aviso(STR0047, STR0046, {"Ok"})		//"Alteracao em Lote" ### "Processamento cancelado pelo usuario!"
	oProcess:SaveLog(STR0046)			//"Processamento cancelado pelo usuario!"
EndIf
	
RestArea(aArea)

Return .T.                                     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GP721VCPO 	 ³ Autor ³ RH - Inovacao    ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida campos do pergunte da opcao de Alteracao em Lote  	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GP721VCPO()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Retorno da validacao (verdadeiro/Falso) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GP721VCPO()
Local aArea	:= GetArea()
Local lRet	:= .F.
Local aCampos := {"RGE_FILIAL","RGE_MAT","RGE_MOVIM","RGE_DTMOV","RGE_NUMID"}

SX3->( dbSetOrder( 2 ) )
If SX3->( dbSeek( AllTrim( &(ReadVar()) ) )) .And. aScan(aCampos,{ |x| x == AllTrim( &(ReadVar()) ) } ) == 0
	lRet := .T.
Endif
SX3->( dbSetOrder( 1 ) )

RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³GPCRTLoad 	 ³ Autor ³ RH - Inovacao    ³ Data ³ 09/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os dados do contrato atual do funcionario 	  	  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³GPCRTLoad(aCampos,dData, cFilSRA,cMatSRA,cProcesso)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³        			  									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - Retorno da validacao (verdadeiro/Falso) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³GPEA721										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function GPCrtLoad( aCampos, dData, cFilSRA, cMatSRA, cProcesso)
Local lRet		:= .F.
Local aArea			:= GetArea()
Local aPerAtual		:= {}
Local cAliasNext	:= GetNextAlias()
Local cQryWhere		:= ""

Default dData		:= CTOD(" / / ")
Default cFilSRA		:= SRA->RA_FILIAL
Default cMatSRA 	:= SRA->RA_MAT
Default cProcesso 	:= SRA->RA_PROCES

aCampos := {}

cQryWhere	:= "%RHV_FILIAL = '" + 	cFilSRA + "' AND RHV_MAT = '" + cMatSRA

If Empty(dData)
	//-----------------------------------------------------------
	//Busca o Periodo em aberto conforme processo do funcionario
	//-----------------------------------------------------------
	fGetPerAtual( @aPerAtual, xFilial("RCH",cFilSRA), cProcesso, fGetRotOrdinar()  )
	cQryWhere	+= "' AND RHV_DATA <= '" + DTOS(aPerAtual [ 1 , 7 ])
Else
	cQryWhere	+= "' AND RHV_DATA <= '" + DTOS(dData)
Endif

cQryWhere   += "' AND RHV.D_E_L_E_T_ = ' ' %"

//-- Busca a ultima sequencia do funcionario para acrescentar mais um numero e gravar
BeginSql alias cAliasNext
	SELECT RHV.* 
	FROM %table:RHV% RHV
	WHERE %exp:cQryWhere%
	ORDER BY RHV_CAMPO,RHV_DATA DESC
EndSql

//-- Seleciona os ultimnos registros
Dbselectarea(cAliasNext)
While !(cAliasNext)->(Eof())

	cConteudo	:= AllTrim((cAliasNext)->RHV_CONTEU)
	cTpCpo		:= GetSx3Cache( Upper( AllTrim((cAliasNext)->RHV_CAMPO) ) , "X3_TIPO" )

	If cTpCpo $ "D"
		cConteudo := CTOD(AllTrim(cConteudo))
	ElseIf cTpCpo == "N"
		cConteudo := Val(AllTrim(cConteudo))
	ElseIf cTpCpo == "M"
		cConteudo := (cAliasNext)->RHV_COMPSF
	Endif

	If aScan(aCampos,{ |x| x[1] == AllTrim((cAliasNext)->RHV_CAMPO) } ) == 0
		aAdd( aCampos, { AllTrim((cAliasNext)->RHV_CAMPO), cConteudo } )
	Endif

	(cAliasNext)->(dbSkip())	

Enddo
(cAliasNext)->(dbCloseArea())

If Len(aCampos) > 0
	lRet := .T.
Endif

RestArea(aArea)
Return lRet