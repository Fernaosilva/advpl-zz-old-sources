#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#include "PLSMGER.CH"
#include "PLSMCCR.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ PLSA447  บ Autor ณEverton M. Fernandesบ Data ณ  03/05/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Fun็ใo voltada para Cadastro de Vers๕es da TISS            ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA447                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSA447()
Local oBrowse

If !FWAliasInDic("BVV", .F.)
	MsgAlert("Para esta funcionalidade ้ necessแrio executar os procedimentos referente ao chamado: THQGIW")
	Return()
EndIf

//retorno do F3 da fun็ใo PLS505TAG
PRIVATE cTagXML := ""
PRIVATE cCamTag := ""
//retorno do F3 da fun็ใo PL505LEXP
PRIVATE cDADEXP := ""
// Instanciamento da Classe de Browse
oBrowse := FWMBrowse():New()
// Defini็ใo da tabela do Browse
oBrowse:SetAlias('BVV')

// Titulo da Browse
oBrowse:SetDescription( 'Vers๕es TISS' )

// Ativa็ใo da Classe
oBrowse:Activate()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ModelDef บ Autor ณBruno Iserhardt     บ Data ณ  02/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o modelo de dados da aplica็ใo                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA448                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruBVV := FWFormStruct( 1, 'BVV', /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruBVP := FWFormStruct( 1, 'BVP' ) //Variaveis TISS
Local oStruBVR := FWFormStruct( 1, 'BVR' ) //Valida็ใo das Transa็๕es TISS
// Modelo de dados construํdo
Local oModel   := MPFormModel():New('PLSA447', /*bPreValidacao*/, {|oModel| Pls447Cmt(oModel)}/*bPosValidacao*/, , /*bCancel*/ ) //
// Adiciona ao modelo uma estrutura de formulแrio de edi็ใo por campo
oModel:AddFields( 'BVVMASTER', /*cOwner*/, oStruBVV, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
// Adiciona ao modelo uma componente de grid
oModel:AddGrid( 'BVPDETAIL', 'BVVMASTER', oStruBVP )

oModel:AddGrid( 'BVRDETAIL', 'BVVMASTER', oStruBVR )

// Faz relacionamento entre os componentes do model
oModel:SetRelation( 'BVPDETAIL', {	{ 'BVP_FILIAL'	, 'xFilial( "BVP" )'	},;
       								{ 'BVP_TISVER'	, 'BVV_TISVER' 		} }, BVP->( IndexKey( 1 ) ) )

oModel:SetRelation( 'BVRDETAIL', {	{ 'BVR_FILIAL'	, 'xFilial( "BVR" )'	},;
       								{ 'BVR_TISVER'	, 'BVV_TISVER' 		} }, BVR->( IndexKey( 1 ) ) )

oModel:SetPrimaryKey( {"BVV_FILIAL", "BVV_TISVER"} )

// Adiciona a descricao do Modelo de Dados
oModel:GetModel( 'BVVMASTER' ):SetDescription( 'Vers๕es TISS' )
oModel:GetModel( 'BVPDETAIL' ):SetDescription( 'Variแveis' )
oModel:GetModel( 'BVRDETAIL' ):SetDescription( 'Valida็ใo das Transa็๕es' )

//BVP nใo ้ obrigatoria
oModel:GetModel('BVPDETAIL'):SetOptional(.T.)
oModel:GetModel('BVRDETAIL'):SetOptional(.T.)
Return oModel

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MenuDef  บ Autor ณEverton M. Fernandesบ Data ณ  02/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o menu da aplica็ใo                                 ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA448                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()
Local aRotina := {}
ADD OPTION aRotina Title 'Visualizar'			Action 'VIEWDEF.PLSA447' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir' 				Action 'VIEWDEF.PLSA447' OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar' 				Action 'VIEWDEF.PLSA447' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir' 				Action 'VIEWDEF.PLSA447' OPERATION 5 ACCESS 0
ADD OPTION aRotina Title 'Imprimir' 			Action 'VIEWDEF.PLSA447' OPERATION 8 ACCESS 0
ADD OPTION aRotina TITLE '(re)Carregar Versao' 	Action "PRECVER" OPERATION 10 ACCESS 0

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ViewDef  บ Autor ณEverton M. Fernandesบ Data ณ  02/08/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Define o modelo de dados da aplica็ใo                      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSA448                                                    ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oStruBVV := FWFormStruct( 2, 'BVV' )
Local oStruBVP := FWFormStruct( 2, 'BVP' ) //Variแveis
Local oStruBVR := FWFormStruct( 2, 'BVR' ) //Valida็ใo das Transa็๕es

// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'PLSA447' )

Local oView
//Retira o campo c๓digo da tela
oStruBVP:RemoveField('BVP_TISVER')
oStruBVR:RemoveField('BVR_TISVER')

oModel:SetPrimaryKey( {"BVV_FILIAL", "BVV_TISVER"} )

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados serแ utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_BVV', oStruBVV, 'BVVMASTER' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados)
oView:AddGrid( 'VIEW_BVP', oStruBVP, 'BVPDETAIL' )
oView:AddGrid( 'VIEW_BVR', oStruBVR, 'BVRDETAIL' )

//Nao deixa duplicar o campo BTD_CAMPO
oModel:GetModel( 'BVPDETAIL' ):SetUniqueLine( { 'BVP_NOMVAR', 'BVP_TISVER'  } )
oModel:GetModel( 'BVRDETAIL' ):SetUniqueLine( { 'BVR_TRANS' , 'BVR_TISVER'  } )

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 20 )
oView:CreateHorizontalBox( 'INFERIOR', 80 )

//Cria as Folders
oView:CreateFolder( 'PASTA_INFERIOR' ,'INFERIOR' )

//Cria as pastas
oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_VARIAVEIS'    , "Variแveis" ) //'Variแveis'
oView:AddSheet( 'PASTA_INFERIOR'    , 'ABA_TRANSACOES'    , "Valida็ใo das Transa็๕es" ) //'Valida็ใo das Transa็๕es'

oView:CreateVerticalBox( 'BOX_VARIAVEIS',  100,,, 'PASTA_INFERIOR', 'ABA_VARIAVEIS' )
oView:CreateVerticalBox( 'BOX_TRANSACOES', 100,,, 'PASTA_INFERIOR', 'ABA_TRANSACOES' )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_BVV', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_BVP', 'BOX_VARIAVEIS' )
oView:SetOwnerView( 'VIEW_BVR', 'BOX_TRANSACOES' )

// Retorna o objeto de View criado
Return oView



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Funcao   ณPLS447CMT Autor ณRog้rio Tabosa      บ Data ณ  31/01/2014   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Tratamentos e processamento no Commit                      ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLS447CMT(oModel)
Local aArea 	:= getArea()
Local cTisVer	:= oModel:GetValue('BVVMASTER','BVV_TISVER') //Pego a versใo atribuida
Local cVerCopy 	:= BVV->BVV_TISVER
Local oObj := fwviewactive()

// Primeiro eu gravo o formulario
//FwFormCommit(oModel)
// verifico se existe o Alias de express๕es das criticas e se a opera็ao ้ altera็ao ou inclusใo
If !PLSALIASEXI("BVN") .OR. oObj:GetBrowseOpc() <> 6
	Return(.T.)
EndIf

If oObj:GetBrowseOpc() == 6
	DbSelectArea("BVN")
	BVN->(DbSetOrder(1))
	If !MsSeek(xFilial("BVN") + cTisVer) .AND. MsSeek(xFilial("BVN") + cVerCopy) // Verifico se existe alguma valida็ao jแ cadastrada na nova versใo se nใo nao preciso gravar novamente
		If MsgYesNo("Deseja copiar as valida็oes/express๕es (BVN) das criticas de XML de importa็ใo de Guias para essa versใo?" )
			PlsCpyVTis("BVN", "BVN_TISVER", cVerCopy, cTisVer, 1)
		EndIf
	EndIf
	RestArea(aArea)
EndIf
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Funcao   ณPlsCpyVTis Autor ณRog้rio Tabosa      บ Data ณ  31/01/2014  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Tratamentos e processamento no Commit                      ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PlsCpyVTis(cAliUso, cCpoVer, cVCopy, cNewVer, nInd)
Local aArea	:= getArea()
Local aHeadA	:= {}
Local aColsA	:= {}
Local aTrabA	:= {}
Local nI		:= 0
Local nC		:= 0

If !Empty(cVCopy)

	dbSelectArea(cAliUso)
	HS_BDados(cAliUso, @aHeadA, @aColsA, @nC, 1, , "BVN->BVN_TISVER == '" + cVCopy + "'",,,"ALL",,,,,,,,,,,,,,,,,,,,.T.)

	If !Empty(aColsA)
		For nI := 1 to Len(aColsA)
			RecLock(cAliUso, .T.)
				HS_GRVCPO(cAliUso, aColsA, aHeadA, nI)
				&(cAliUso + "_FILIAL") 	:= xFilial(cAliUso)
				&(cCpoVer) 				:= cNewVer
			MsUnlock()
		Next nI
	EndIf
EndIf
RestArea(aArea)
Return                                                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Funcao   ณPRECVER Autor ณDaher			        บ Data ณ  05/08/2014  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Carregar as tabelas envolvidas com tiss			          ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PRECVER()
           
LOCAL cCodOpe  := PlsIntPAd()
LOCAL cTissVer := ""
                 
If SX2->(MsSeek("BVN")) .AND. !("BVN_TISVER" $ SX2->X2_UNICO)
  MsgStop("ษ necessแria a aplica็ใo do compatibilizador UPDPLSBC para executar esta rotina")
  return
Endif
   
If !SX2->(MsSeek("B4D")) 
  MsgStop("ษ necessแria a aplica็ใo do compatibilizador UPDPLSDO para executar esta rotina")
  return
Endif
                                                             
fCriaSX1("PRECVER447")
Pergunte("PRECVER447",.T.)
If Len(alltrim(strtran(mv_par01,' ',''))) >= 7 .OR. Len(alltrim(strtran(mv_par01,' ',''))) != 7  
	If mv_par01 != "3.02.00"   
		MsgAlert("Obrigatorio o preenchimento da versao tiss 3.02.00")
		return
	Else
		cTissVer := mv_par01	
	EndIf	 
//MsgAlert("Obrigatorio o preenchimento da versao tiss no padrao X.XX.XX")
Endif                  


If  !MsgYesNo("ATENวรO! Deseja REALMENTE carregar as configura็๕es para versao tiss "+cTissVer+" ?" + CHR(13)+CHR(10) +;
  			  "Efetue um backup das tabelas BVN,BVP,BVV,BVR,B7C,B7B,B7A e BTU antes de continuar.","Recarregar Versao") 
  return
Endif
		
__xFAtuGCS(cTissVer)
__xFAtuDP()
__xFAtuGAn(cCodOpe,cTissVer)
__xFAtuImp(cCodOpe,cTissVer)

MsgInfo("Tabela carregadas com sucesso!")
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Funcao   fCriaSX1 Autor ณDaher			        บ Data ณ  05/08/2014  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Carregar as tabelas envolvidas com tiss			          ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fCriaSX1(cPerg)

LOCAL aNewSx1Stru := { 	;
							  		'X1_GRUPO  ', ;
							  		'X1_ORDEM  ', ;
							  		'X1_PERGUNT', ;
							  		'X1_PERSPA ', ;
							  		'X1_PERENG ', ;
							  		'X1_VARIAVL', ;
							  		'X1_TIPO   ', ;
							  		'X1_TAMANHO', ;
							  		'X1_DECIMAL', ;
							  		'X1_PRESEL ', ;
							  		'X1_GSC    ', ;
							  		'X1_VALID  ', ;
							  		'X1_VAR01  ', ;
							  		'X1_DEF01  ', ;
							  		'X1_DEFSPA1', ;
							  		'X1_DEFENG1', ;
							  		'X1_CNT01  ', ;
							  		'X1_VAR02  ', ;
							  		'X1_DEF02  ', ;
							  		'X1_DEFSPA2', ;
							  		'X1_DEFENG2', ;
							  		'X1_CNT02  ', ;
							  		'X1_VAR03  ', ;
							  		'X1_DEF03  ', ;
							  		'X1_DEFSPA3', ;
							  		'X1_DEFENG3', ;
							  		'X1_CNT03  ', ;
							  		'X1_VAR04  ', ;
							  		'X1_DEF04  ', ;
							  		'X1_DEFSPA4', ;
							  		'X1_DEFENG4', ;
							  		'X1_CNT04  ', ;
							  		'X1_VAR05  ', ;
							  		'X1_DEF05  ', ;
							  		'X1_DEFSPA5', ;
							  		'X1_DEFENG5', ;
							  		'X1_CNT05  ', ;
							  		'X1_F3     ', ;
							  		'X1_PYME   ', ;
							  		'X1_GRPSXG ', ;
							  		'X1_HELP'   , ;
							  		'X1_PICTURE'}
Local aRegs	:=	{}
aadd(aRegs,{cPerg,"01",'Versao?',"","","mv_ch1","C", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","!.!!.!!",""})

PlsVldPerg(aRegs,aNewSx1Stru)

Return
