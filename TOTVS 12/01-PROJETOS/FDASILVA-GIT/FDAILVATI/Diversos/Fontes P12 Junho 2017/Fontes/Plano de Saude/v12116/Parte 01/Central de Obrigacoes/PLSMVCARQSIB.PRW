#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

#DEFINE PDTE_VALID     "1" // Pendente Validação
#DEFINE VALIDO         "2" // Valido
#DEFINE INVALIDO       "3" // Inválido
#DEFINE ENV_ANS        "4" // Enviado ANS
#DEFINE CRIT_ANS       "5" // Criticado ANS
#DEFINE ACAT_ANS       "6" // Acatado ANS
#DEFINE CANCELADO      "7" // Cancelado

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCARQSIB

Manutencao de Produtos no nucleo de informacoes e obrigacoes

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSARQSIB(cTipo)

Local oBrowse	:= Nil

If cTipo == "2" //Sib

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B3R')
	oBrowse:SetDescription("Arquivos SIB") //Produtos 
	oBrowse:SetMenuDef( 'PLSMVCARQSIB' )
	oBrowse:SetProfileID( '1' )
	oBrowse:ForceQuitButton()
	oBrowse:DisableDetails()
	oBrowse:SetWalkthru(.F.)
	oBrowse:SetAmbiente(.F.)
	oBrowse:Activate()
Else
	Alert("Operação não disponível para este tipo de obrigação.")
EndIf

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title 'Visulizar' 					Action 'VIEWDEF.PLSMVCARQSIB'	OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Excluir' 					Action 'PLEXARQSIB'	OPERATION 5 ACCESS 0

Return aRotina
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para o conjunto B3R e B3X

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()

// Cria as estruturas a serem usadas no Modelo de Dados
Local oStruB3R 		:= FWFormStruct( 1, 'B3R' )
Local oStruB3X 		:= FWFormStruct( 1, 'B3X' )
Local oStruB3F 		:= FWFormStruct( 1, 'B3F' )
Local oModel // Modelo de dados construído

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'PLSMVCARQSIB' )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B3RMASTER', /*cOwner*/ , oStruB3R )
// Adiciona ao modelo componente de grid
oModel:AddGrid( 'B3XDETAIL', 'B3RMASTER', oStruB3X )
oModel:AddGrid( 'B3FDETAIL', 'B3RMASTER', oStruB3F )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3XDETAIL',  { 	{ 'B3X_FILIAL', 'xFilial( "B3X" )' },;
											{ 'B3X_ARQUIV' , 'B3R_ARQUIV' };
					}, B3X->( IndexKey( 4 ) ) )
					
// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'B3FDETAIL',  { 	{ 'B3F_FILIAL', 'xFilial( "B3F" )' },;
											{ 'B3F_ORICRI' , '"B3R"' },;
											{ 'B3F_CHVORI' , 'B3R->(Recno())' };
					}, B3F->( IndexKey( 1 ) ) )
					
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Arquivos' )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B3RMASTER' ):SetDescription( "Arquivos" )
oModel:GetModel( 'B3XDETAIL' ):SetDescription( "Movimentações" )
oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Críticas Proces" )

oModel:GetModel( 'B3RMASTER' ):SetOnlyView(.T.)
oModel:GetModel( 'B3XDETAIL' ):SetOnlyView(.T.)
oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)

oModel:SetPrimaryKey({})

// Retorna o Modelo de dados	
Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para o conjunto B3R e B3X

@return oView	objeto view criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oModel := FWLoadModel( 'PLSMVCARQSIB' )
// Cria as estruturas a serem usadas na View
Local oStruB3R 			:= FWFormStruct( 2, 'B3R' )
Local oStruB3X 			:= FWFormStruct( 2, 'B3X' )
Local oStruB3F 			:= FWFormStruct( 2, 'B3F' )

// Interface de visualização construída
Local oView

oView := FWFormView():New()

// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )

// Adiciona na nossa View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B3R', oStruB3R, 'B3RMASTER' )

//Adiciona na nossa View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_B3X', oStruB3X, 'B3XDETAIL' )
oView:AddGrid( 'VIEW_B3F', oStruB3F, 'B3FDETAIL' )

// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 40 )
oView:CreateHorizontalBox( 'INFERIOR', 60 )

//Cria as Folders
oView:CreateFolder( 'PASTA_INFERIOR' ,'INFERIOR' )

//Cria as pastas
oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_MOVI'    , "Movimentações" ) //'Config. Impressão TISS'
oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_CRIT'    , "Críticas Proces" ) //'Etapa'

oView:CreateVerticalBox( 'BOX_MOVI', 100,,, 'PASTA_INFERIOR', 'ABA_MOVI' )
oView:CreateVerticalBox( 'BOX_CRIT', 100,,, 'PASTA_INFERIOR', 'ABA_CRIT' )

// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B3R', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_B3X', 'BOX_MOVI' )
oView:SetOwnerView( 'VIEW_B3F', 'BOX_CRIT' )

//Insiro descrições nas views
oView:EnableTitleView( 'VIEW_B3R', "Arquivos" )
oView:EnableTitleView( 'VIEW_B3X', "Movimentações" )
oView:EnableTitleView( 'VIEW_B3F', "Crit. Proces" )

// Retorna o objeto de View criado
Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLEXARQSIB

Definicao do modelo MVC para o conjunto B3R e B3X

@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLEXARQSIB()

If ApMsgNoYes ("Deseja excluir este arquivo da Central de Obrigações" ,"Central de Obrigações")
	If PodeExcluir(B3R->B3R_ARQUIV)
		BEGIN TRANSACTION
		
		B3X->(DbSetOrder(4)) //B3X_FILIAL+B3X_ARQUIV+B3X_OPERA
			
		While B3X->(MsSeek(xFilial("B3X")+AllTrim(B3R->B3R_ARQUIV)))
			
			B3X->(Reclock("B3X",.F.))
				B3X->B3X_STATUS := PDTE_VALID 
				B3X->B3X_ARQUIV := "" 
			B3X->(MsUnlock())
			
			PLSIBVLOP(cEmpAnt,cFilAnt,{},DTOS(dDataBase),B3R->B3R_CODOPE,;
						cEmpAnt,Nil,"1",{},B3X->(RECNO()) )
			
			B3X->(DbSkip())
		EndDo
		//Limpo as críticas
		cSql := " DELETE FROM " + RetSqlName('B3F') 
		cSql += " WHERE "
		cSql += "	B3F_FILIAL = '" + xFilial('B3F') + "' "
		cSql += "	AND B3F_ORICRI = 'B3R' "
		cSql += "	AND B3F_CHVORI = '"+ PADL(AllTrim(Str(B3R->(Recno()))),10) + "'"
		
		nRet := TCSQLEXEC(cSql)
		If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE"
			nRet := TCSQLEXEC("COMMIT")
		Endif
			
		
		Reclock("B3R",.F.)
			B3R->(DbDelete()) 
		MsUnlock()
		
		END TRANSACTION
	Else
		Alert("Este arquivo não pode ser excluido pois já foi importado o arquivo retorno.")
	EndIf
		
EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLEXARQSIB


@return oModel	objeto model criado

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PodeExcluir(cArq)
Local lRet := .T.

cSql := "SELECT count(1) TOTAL"
cSql += " FROM " + RetSqlName("B3X") + " "
cSql += " WHERE "
cSql += " B3X_FILIAL = '" + xFilial("B3X") + "' "
cSql += " AND B3X_ARQUIV = '"+ cArq +"'"
cSql += " AND B3X_STATUS IN ('"+CRIT_ANS+"','"+ACAT_ANS+"')

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBARQ",.F.,.T.)

lRet := TRBARQ->TOTAL == 0

TRBARQ->(dbCloseArea()) 

Return lRet