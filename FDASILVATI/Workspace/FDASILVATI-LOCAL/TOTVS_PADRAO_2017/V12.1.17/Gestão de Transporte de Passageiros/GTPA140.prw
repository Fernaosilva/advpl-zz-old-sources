#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GTPA140.CH"
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA140()
Cadastro de Custos -   GIM
 
@sample		GTPA140()
 
@return		oBrowse  Retorna o Cadastro de Custos de Viagens
 
@author		Gislaine Sabino - Consultir
@since		30/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GTPA140()

Local oBrowse

//Private cCadastro	:= STR0001 //"Cadastro de Custos"
Private aRotina 	:= MenuDef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GIM')
oBrowse:SetDescription(STR0001) //"Cadastro de Custos"
oBrowse:Activate()

Return oBrowse
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample		ModelDef()
 
@return		oModel - Objeto do Modelo de Dados
 
@author		Gislaine Sabino - Consultir
@since		30/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel
Local oStru		:= FWFormStruct(1,'GIM')

oModel := MPFormModel():New('GTPA140',{|| PreValMod (oModel)}, {||VldMod(oModel)})
oModel:AddFields( 'GIMMASTER', /*cOwner*/, oStru )
oModel:SetPrimaryKey( { "GIM_FILIAL", "GIM_COD"})
oModel:SetDescription(STR0001) 

Return oModel
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição do interface 
 
@sample		ViewDef()
 
@return		oView  Retorna a View
 
@author		Gislaine Sabino	- Consultir
@since		30/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oModel	:= FWLoadModel( 'GTPA140' )
Local oStru		:= FWFormStruct( 2, 'GIM' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW', oStru, 'GIMMASTER' )
oView:CreateHorizontalBox( 'TELA', 100 )
oView:SetOwnerView( 'VIEW', 'TELA' )

Return oView
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
 
@sample		MenuDef()
 
@return		aRotina  Retorna as opções do Menu
 
@author		Gislaine Sabino - Consultir
@since		30/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()

Local aRotina	:= {}

ADD OPTION aRotina TITLE STR0002      ACTION 'VIEWDEF.GTPA140' OPERATION 2 ACCESS 0 // #Visualizar
ADD OPTION aRotina TITLE STR0003 	  ACTION 'VIEWDEF.GTPA140' OPERATION 3 ACCESS 0 // #Incluir
ADD OPTION aRotina TITLE STR0004 	  ACTION 'VIEWDEF.GTPA140' OPERATION 4 ACCESS 0 // #Alterar
ADD OPTION aRotina TITLE STR0005 	  ACTION 'VIEWDEF.GTPA140' OPERATION 5 ACCESS 0 // #Excluir
ADD OPTION aRotina TITLE STR0006 	  ACTION 'VIEWDEF.GTPA140' OPERATION 8 ACCESS 0 // #Imprimir
ADD OPTION aRotina TITLE STR0007 	  ACTION 'VIEWDEF.GTPA140' OPERATION 9 ACCESS 0 // #Copiar

Return aRotina
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PreValMod(oModel)
Pré-Validação do Modelo de dados
 
@sample		PreValMod(oModel)
 
@param		oModel  Modelo de Dados
 
@return		lRet  Retorna a pré-validação do Modelo
 
@author		Gislaine Sabino - Consultir
@since		30/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function PreValMod(oModel)

Local aArea			:= GetArea()
Local aAreaGIO		:= GIO->(GetArea())
Local nOperation	:= oModel:GetOperation()
Local lRet 			:= .T.
Local cAliasGIO := ""
Local cCusto 

DbSelectArea("GIO")		// Viagens Especiais/Custos

cCusto	:= oModel:GetValue('GIMMASTER','GIM_COD')

cAliasGIO := GetNextAlias()

BeginSql  Alias cAliasGIO
	SELECT  GIO_CUSTO
	FROM   %Table:GIO% GIO
	WHERE
	GIO.GIO_FILIAL =  %xFilial:GIO% AND
	GIO.GIO_CUSTO  =  %Exp:cCusto% AND
	GIO.%NotDel%
EndSql
		
DbSelectArea(cAliasGIO)
(cAliasGIO)->(DbGoTop())

If nOperation == MODEL_OPERATION_DELETE
	If (!(cAliasGIO)->(EOF()))		
		Help( ,, 'Help',"GTPA140",STR0009 , 1, 0 )//Não poderá excluir esse Custo pois,o mesmo está sendo usado por Viagens Especiais.
		lRet := .F.
	Endif
Endif

RestArea(aArea)
RestArea(aAreaGIO)

Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldMod(oModel)
Validação do Modelo de dados
 
@sample		VldMod(oModel)
 
@param		oModel  Modelo de Dados
 
@return		lRet  Retorna a validação do Modelo
 
@author		Gislaine Sabino - Consultir
@since		30/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function VldMod(oModel)

Local aArea			:= GetArea()
Local aAreaGIO		:= GIO->(GetArea())
Local nOperation	:= oModel:GetOperation()
Local lRet 			:= .T.
Local cAliasGIO := ""
Local cCusto 

DbSelectArea("GIO")		// Viagens Especiais/Custos

cCusto	:= oModel:GetValue('GIMMASTER','GIM_COD')

cAliasGIO := GetNextAlias()

BeginSql  Alias cAliasGIO
	SELECT  GIO_CUSTO
	FROM   %Table:GIO% GIO
	WHERE
	GIO.GIO_FILIAL =  %xFilial:GIO% AND
	GIO.GIO_CUSTO  =  %Exp:cCusto% AND
	GIO.%NotDel%
EndSql
		
DbSelectArea(cAliasGIO)
(cAliasGIO)->(DbGoTop())


If nOperation == MODEL_OPERATION_DELETE
	If (!(cAliasGIO)->(EOF()))		
		Help( ,, 'Help',"GTPA140",STR0009 , 1, 0 )//Não poderá excluir esse Custo pois,o mesmo está sendo usado por Viagens Especiais.
		lRet := .F.
	Endif
Endif

RestArea(aArea)
RestArea(aAreaGIO)

Return lRet





