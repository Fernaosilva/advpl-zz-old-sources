#INCLUDE 'TOTVS.CH'
#INCLUDE 'FWMVCDEF.CH'   
#INCLUDE 'LJLOGSIACPLU.CH'


//--------------------------------------------------------
/*/{Protheus.doc} LjLogSIACPLU
Rotina de visualizacao de logs de pacotes de produtos
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Function LjLogSIACPLU()

Local oBrowse	:= Nil
Local lExistMBK := AliasIndic("MBK")	// Verifica se a tabela MBK existe
	
If lExistMBK
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("MBK")
	
	//Definicao das rotinas padroes
	oBrowse:SetMenuDef("LjLogSIACPLU")
	
	//Legendas do MBrowse
	oBrowse:AddLegend("MBK_CODRET = '0' " 	, "GREEN"	, STR0002)	//"Importado Com Sucesso"
	oBrowse:AddLegend("MBK_CODRET = '5' "	, "YELLOW"	, STR0003)	//"Senha Inválida"
	oBrowse:AddLegend("MBK_CODRET = '9' " 	, "RED"		, STR0004)	//"Erro Web Service"
	oBrowse:AddLegend("MBK_CODRET = '10'" 	, "ORANGE"	, STR0005)	//"Erro Banco de Dados"
	oBrowse:AddLegend("MBK_CODRET = '21'"	, "BLUE"	, STR0006)	//"codTributação Externa não encontrado"
	oBrowse:AddLegend("MBK_CODRET = '22'"	, "BLACK"	, STR0007)	//"idTributacao não encontrado"
	oBrowse:AddLegend("MBK_CODRET = '23'"	, "WHITE"	, STR0008)	//"percImposto não confere"
	oBrowse:AddLegend("MBK_CODRET = '24'"	, "PINK"	, STR0009)	//"Grp.Emp e/ou Cód.Filial inválida"
	
	//Titulo do MBrowse
	oBrowse:SetDescription(STR0010)	//"Log de Exportação de Produtos (SIAC)"
	
	//Ativacao do MBrowse
	oBrowse:Activate()
Else
	MsgAlert(STR0001) //"Tabela MBK não existe. Por favor, execute o UPDINTSIAC"
EndIf

ModelDef()
ViewDef()

Return Nil
      

//--------------------------------------------------------
/*/{Protheus.doc} LjLogSIACPLU
Operacoes do menu
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Static Function MenuDef()
Return FwMVCMenu("LjLogSIACPLU")
             
    
//--------------------------------------------------------
/*/{Protheus.doc} LjLogSIACPLU
Model da tabela MER
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Static Function ModelDef()
Local oStruMBK := FWFormStruct( 1, 'MBK' )				// Objeto de estrutura da tabela MBK
Local oModel

oModel := MPFormModel():New('LjLogSIACPLU')

//adiciona enchoice
oModel:AddFields( 'MBKMASTER', /*cOwner*/, oStruMBK)

//Titulo da Enchoice
oModel:SetDescription(STR0010)	//"Log de Exportação de Produtos (SIAC)"

oModel:GetModel( 'MBKMASTER' ):SetDescription(STR0010)	//"Log de Exportação de Produtos (SIAC)"

Return oModel
         
      
//--------------------------------------------------------
/*/{Protheus.doc} ViewDef
View da tabela MER
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Static Function ViewDef()
Local oModel	:= FWLoadModel("LjLogSIACPLU")	// Objeto model
Local oStruMBK	:= FWFormStruct( 2, 'MBK' )		// Objeto de estrutura da MBK
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_MBK', oStruMBK, 'MBKMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_MBK', 'TELA' )

Return oView
