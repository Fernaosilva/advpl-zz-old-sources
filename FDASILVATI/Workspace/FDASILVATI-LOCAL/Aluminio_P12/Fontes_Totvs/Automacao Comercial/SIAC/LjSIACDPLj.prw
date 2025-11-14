#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LJSIACDPLJ.CH"


//----------------------------------------------------------------------------
/*/{Protheus.doc} LjSIACDPLj
Função responsável pelo cadastro da tabela De/Para Empresa/Filial x Loja(SIAC)
@author  Vendas & CRM
@version P11.5
@since   17/09/2012
@obs     Cada Empresa/Unidade de Negócio, utilizará um Web Service diferente
/*/
//-----------------------------------------------------------------------------
Function LJSIACDPLJ()

Local oBrw
Local lMultEmp := .F.	//utiliza todos os grupos de empresas ou somente o atual

DbSelectArea("MBM")
MBM->( DbGoTop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a tabela estiver vazia, sugerimos o cadastro		|
//³automatico de todos os Grupos de Empresas e Filiais	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MBM->( Eof() )
	If MsgYesNo( STR0002, STR0001 )
	//Realizar o preenchimento automatico dos campos Código Empresa e Código Filial?" #"De/Para Empresa/Filial x SIAC Loja"

		lMultEmp := MsgYesNo( STR0003,STR0001 )
		//Utilizar todos os Grupos de Empresas ou somente o atual?" #"De/Para Empresa/Filial x SIAC Loja"
                                                                    
		LjLoadDP(lMultEmp)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do MBrowse³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrw := FWMBrowse():New()

oBrw:SetAlias( "MBM" )

//seta as opcoes Visualizar/Incluir/Alterar/Excluir
oBrw:SetMenuDef("LJSIACDPLJ")

//definimos as legendas do MBrowse
oBrw:AddLegend( "!Empty(MBM_LJSIAC) .AND. !Empty(MBM_IPWS)", "GREEN"	, STR0004 ) //"Configurado"
oBrw:AddLegend( " Empty(MBM_LJSIAC) .OR.   Empty(MBM_IPWS)", "YELLOW"	, STR0005 ) //"Não Configurado"

//titulo do MBrowse
oBrw:SetDescription( STR0001 ) //"De/Para Empresa/Filial x SIAC Loja"

//ativa o mBrowse
oBrw:Activate()

ModelDef()

ViewDef()


Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Define as rotinas padrões do MBrowse
@author  Vendas & CRM
@version P11.5
@since   17/09/2012
@return	 aRotina com as funções padroes
@obs	 As funções padrões são: Visualizar/Incluir/Alterar e Excluir
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Return FwMVCMenu("LJSIACDPLJ")


//-------------------------------------------------------------------
/*/{Protheus.doc} Model
Define o objeto que contém a regra de négocio da aplicação
@author  Vendas & CRM
@version P11.5
@since   17/09/2012
@return	 oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruZA2 	:=	FWFormStruct (1, "MBM")
Local oModel

//o terceiro parametro indica a funcao responsavel pela validacao "TudoOk"
oModel	:=	MPFormModel():New('LJSIACDPLJ', ,{ |oModel| LjSiacDPOk( oModel ) })

oModel:AddFields('MBMMASTER',,oStruZA2)
//titulo da Enchoice
oModel:SetDescription(STR0001) //"De/Para Empresa/Filial x SIAC Loja"
oModel:GetModel('MBMMASTER'):SetDescription(STR0001) //"De/Para Empresa/Filial x SIAC Loja"
oModel:SetPrimaryKey( { "MBM_LJSIAC" } )

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Define o objeto responsavel pela construção da interface gráfica
@author  Vendas & CRM
@version P11.5
@since   17/09/2012
@return	 oView
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel	:=	FWLoadModel ("LJSIACDPLJ")
Local oStru		:=	FWFormStruct (2, "MBM")
Local oView

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criamos dois agrupamentos: Protheus / SIAC	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oStru:AddGroup( 'Group01', 'Protheus'	, '', 2 )
oStru:AddGroup( 'Group02', 'SIAC'		, '', 2 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³separamos os campos entre os dois agrupamentos, sendo|
//³- campos referentes ao Protheus						³
//³- campos referentes ao SIAC							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//PROTHEUSÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oStru:SetProperty( 'MBM_CODEMP', MVC_VIEW_GROUP_NUMBER, 'Group01' )
oStru:SetProperty( 'MBM_DSCEMP', MVC_VIEW_GROUP_NUMBER, 'Group01' )
oStru:SetProperty( 'MBM_CODFIL', MVC_VIEW_GROUP_NUMBER, 'Group01' )
oStru:SetProperty( 'MBM_DSCFIL', MVC_VIEW_GROUP_NUMBER, 'Group01' )
//SIACÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
oStru:SetProperty( 'MBM_LJSIAC', MVC_VIEW_GROUP_NUMBER, 'Group02' )
oStru:SetProperty( 'MBM_IPWS'  , MVC_VIEW_GROUP_NUMBER, 'Group02' )


oView	:=	FWFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_MBM",oStru,"MBMMASTER")
oView:CreateHorizontalBox("TELA",100)
oView:SetOwnerView("VIEW_MBM","TELA")

Return oView


//---------------------------------------------------------------------------------
/*/{Protheus.doc} LjLoadDP
Efetua o cadastro automático dos campos _CODEMP e _CODFIL
@param   lMultEmp	Indica se cadastra todos os grupos de empresas
@author  Vendas & CRM   
@version P11.5
@since   17/09/2012
@return	 Nil
@obs	 Para realizar o cadastro automático, a tabela não pode ter nenhum registro
/*/
//---------------------------------------------------------------------------------
Static Function LjLoadDP(lMultEmp)

Local nI	:= 0	//contador
Local aSM0	:= {}	//array com todas as informacoes de Grupo de Empresas e Filiais

Default lMultEmp := .F.

//alimentamos aSM0 com todas as informacoes de Grupos de Empresas e Filiais
aSM0 := FWLoadSM0()

For nI := 1 to Len(aSM0)

	//se o preenchimento da tabela for exclusivo, verificamos se o grupo de empresas eh igual ao atual
	If !lMultEmp
		If cEmpAnt <> aSM0[nI][1]
			Loop
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizamos a gravacao da tabela DePara³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("MBM", .T.)
		Replace MBM_FILIAL with xFilial("MBM")
		Replace MBM_CODEMP with aSM0[nI][1]
		Replace MBM_CODFIL with aSM0[nI][2]
	MBM->( MsUnlock() )

Next nI

Return Nil


//---------------------------------------------------------------------------------
/*/{Protheus.doc} LjSiacDPOk
Efetua a validação "TudoOk" quando o usuário efetuar a confirmacao de Inclusão ou Alteração.
@param   oModel
@author  Vendas & CRM   
@version P11.5
@since   17/09/2012
@return	 lRet
/*/
//---------------------------------------------------------------------------------
Static Function LjSIACDPOK(oModel)

Local lRet		:= .T.
Local nOpc		:= 0	//identificacao da operacao (antiga nOpc)
Local cCodEmp	:= ""	//conteudo do campo MBM_CODEMP
Local cCodFil	:= ""	//conteudo do campo MBM_CODFIL

nOpc	:= oModel:GetOperation()
cCodEmp	:= oModel:GetValue( 'MBMMASTER', 'MBM_CODEMP')
cCodFil	:= oModel:GetValue( 'MBMMASTER', 'MBM_CODFIL')

If nOpc = MODEL_OPERATION_INSERT .OR. nOpc = MODEL_OPERATION_UPDATE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Como a validacao nao eh executada quando o valor do campo		|
	//| eh igual ao Inicializador Padrao, utilizamos a Validacao TudoOk |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !( ExistChav("MBM", cCodEmp + cCodFil, 1, "LJSIACDP") )
		lRet := .F.
	EndIf

EndIf

Return lRet
