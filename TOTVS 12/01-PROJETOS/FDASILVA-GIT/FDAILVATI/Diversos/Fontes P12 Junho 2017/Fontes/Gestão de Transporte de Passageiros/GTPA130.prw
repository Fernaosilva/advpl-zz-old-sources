#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GTPA130.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA130()
Cadastro de Comissões de Agências

@sample GTPA130()

@return oBrowse  Retorna o Cadastro de Comissões de Agências

@author Gislaine Sabino - Consultir
@since 03/04/2014
@version P12		
/*/
//-------------------------------------------------------------------
Function GTPA130()

Local oBrowse

Private aRotina := MenuDef()
Private cCadastro:=STR0003 			//Comissões de Agências

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GI6')
oBrowse:SetDescription(cCadastro)	//Comissões de Agências
oBrowse:Activate()

Return oBrowse


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados

@sample ModelDef()

@return oModel  Retorna o Modelo de Dados

@author Gislaine Sabino - Consultir
@since 01/04/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
		
Local oStruCab 	:= FWFormStruct( 1,"GI6" )
Local oStruItem := FWFormStruct( 1,"GI9" )
Local oModel 

oModel := MPFormModel():New('GTPA130',,)
oModel:AddFields('GI6MASTER',/*cPai*/,oStruCab)
	
oModel:AddGrid( 'GI9DETAIL', 'GI6MASTER', oStruItem ,{| oModelGrid, nLine, cAction,cField | GTPrVLin(oModelGrid, nLine, cAction,cField, oModel) }  , { |oModelGrid| TPVLinGr(oModelGrid)})

// Adiciona Relacionamento
oModel:SetRelation( 'GI9DETAIL', { { 'GI9_FILIAL', 'xFilial( "GI9" )' }, { 'GI9_AGENCI', 'GI6_CODIGO' } }, GI9->(IndexKey(1)))
oModel:SetPrimaryKey({"GI6_FILIAL","GI6_CODIGO"})

// Adiciona Descrição
oModel:SetDescription(cCadastro) 
oModel:GetModel('GI6MASTER'):SetDescription(cCadastro) 

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface

@sample	ViewDef()

@return oView  Retorna o Objeto da View

@author Gislaine Sabino - Consultir
@since 01/04/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel := FWLoadModel('GTPA130')
Local oStruCab 	:= FWFormStruct(2,'GI6')
Local oStruItem := FWFormStruct(2,'GI9')
Local oView
Local nValTotal :=0

oView := FWFormView():New()
oView:SetModel(oModel)

oStruCab:SetProperty( '*' , MVC_VIEW_CANCHANGE ,.F.)	//Não permite a alteração dos campos do cabeçalho
oView:SetDescription(STR0004)							//Agências
oView:AddField('VIEW_GI6',oStruCab,'GI6MASTER')
oView:AddGrid('VIEW_GI9',oStruItem,'GI9DETAIL')
oView:AddIncrementField('VIEW_GI9','GI9_ITEM')		//Acresce em um cada ítem adicionado
oView:CreateHorizontalBox('SUPERIOR',40)
oView:CreateHorizontalBox('INFERIOR',60)
oView:SetOwnerView('VIEW_GI6','SUPERIOR')
oView:SetOwnerView('VIEW_GI9','INFERIOR')
	
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu

@sample MenuDef()

@return aRotina  Array com as opções do menu

@author Gislaine Sabino - Consultir
@since 01/04/2014
@version P12		
/*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}

ADD OPTION aRotina TITLE STR0010 	ACTION 'VIEWDEF.GTPA130' OPERATION 1 ACCESS 0 //Pesquisar
ADD OPTION aRotina TITLE STR0001 	ACTION 'VIEWDEF.GTPA130' OPERATION 2 ACCESS 0 //Visualizar
ADD OPTION aRotina TITLE STR0002 	ACTION 'VIEWDEF.GTPA130' OPERATION 4 ACCESS 0 //Alterar

Return aRotina    


//-------------------------------------------------------------------
/*/{Protheus.doc} TPVLinGr(oModelGrid)
Valida linha do Grid

@sample TPVLinGr(oModelGrid)

@param oModelGrid - Recebe a Grid do Modelo de dados

@return lRet Retorna o resultado da validação da Linha do Grid

@author Gislaine Sabino - Consultir
@since 01/04/2014
@version P12
/*/
//-------------------------------------------------------------------
Static Function TPVLinGr(oModelGrid)

Local dDtInVi := CTOD("  /  /    ") 
Local dDtFiVi := CTOD("  /  /    ") 
Local nA := 0
Local nX := 0
Local lRet := .T.
Local cAgencia := oModelGrid:GetValue('GI9_AGENCI') 
Local cAliasGIC := ""
Local aBilhetes := {}
Local cWhere := ""

cAliasGIC := GetNextAlias()

For nA := 1 To oModelGrid:Length()

	oModelGrid:GoLine(nA)
	
	If !oModelGrid:IsDeleted()
	
		dDtInVi := oModelGrid:GetValue('GI9_VIGINI')
		dDtFiVi := oModelGrid:GetValue('GI9_VIGFIM')
		
		For nX := 1 To oModelGrid:Length()
		
			oModelGrid:GoLine(nX)
			
			If !oModelGrid:IsDeleted()	
			
				If dDtFiVi < dDtInVi  .AND. !EMPTY(dDtFiVi)
					Help(,,"Help", "GTPA130", STR0006 , 1,0  )//Data Final não pode ser menor que Data Inicial
					lRet := .F.
				EndIf
					
				If EMPTY(oModelGrid:GetValue('GI9_VIGFIM')) .AND. oModelGrid:GetValue('GI9_VIGINI') < dDtFiVi
					Help(,,"Help", "GTPA130", STR0011 , 1,0  )//Não é permitido incluir novo ítem pois, existe uma vigência em branco.
					lRet := .F.
				EndIf					
					
				If nA <> nX
											
					If oModelGrid:GetValue('GI9_VIGINI') >= dDtInVi  .AND. oModelGrid:GetValue('GI9_VIGINI') <= dDtFiVi ;
							.OR. oModelGrid:GetValue('GI9_VIGFIM') <= dDtFiVi .AND. oModelGrid:GetValue('GI9_VIGFIM') >= dDtInVi
						Help(,,"Help", "GTPA130", STR0007 , 1,0  )//Não é permitido periodo de Vigências Sobrepostos
						lRet := .F.
					EndIf
						
					If EMPTY(oModelGrid:GetValue('GI9_VIGFIM')) .AND. EMPTY(dDtFiVi)
						Help(,,"Help", "GTPA130", STR0008 , 1,0  )//Não é permitido mais de um periodo com data final em branco
						lRet := .F.
					EndIf
					
				EndIf
			EndIf
			
		Next nX
	EndIf
Next nA

Return lRet


//-----------------------------------------------------------------------
/*/{Protheus.doc} GTPrVLin(oModelGrid, nLine, cAction,cField, oModel)
Pré Validação de linha

@sample GTPrVLin(oModelGrid, nLine, cAction,cField, oModel)

@param 	oModelGrid -  Modelo de Grid 
	   	nLine      -  número da linha
	   	cAction    -  Ação Executada
	   	cField     -  Campo que executa a ação
		oModel     -  Modelo de dados
		 
@return lRet      Retorna o resultado da Pré Validação da Linha

@author Gislaine Sabino - Consultir
@since 01/04/2014
@version P12
/*/
//-----------------------------------------------------------------------
Static Function GTPrVLin(oModelGrid, nLine, cAction,cField, oModel)

Local lRet := .T.
Local nOperation := oModel:GetOperation()
Local cAliasDGIC := ""
Local cAliasGIC  := ""
Local nX := 0
Local nI := 0
Local dDtInVi := CTOD("  /  /    ") 
Local dDtFiVi := CTOD("  /  /    ")
Local cAgencia := oModelGrid:GetValue('GI9_AGENCI')
Local cItem

cAliasDGIC := GetNextAlias()
cAliasGIC  := GetNextAlias() 

If cAction == "DELETE" .AND. !oModelGrid:IsInserted() .AND. nOperation == 4

	If !oModelGrid:IsDeleted()
		
		dDtInVi := oModelGrid:GetValue('GI9_VIGINI')
		dDtFiVi := oModelGrid:GetValue('GI9_VIGFIM')
		cItem   := oModelGrid:GetValue('GI9_ITEM')
				
		If EMPTY(dDtFiVi)
			cWhere := "%%"
		Else
			cWhere := "%GIC.GIC_DTVIAG <= '"+DTOS(dDtFiVi)+"' AND%"
		EndIf
								
		If Select(cAliasDGIC) <> 0
			DbSelectArea(cAliasDGIC)
			DBCloseArea()
		EndIf
				
		   //Query para buscar os ítens que já foram calculados comissão
		BeginSql  Alias cAliasDGIC
			SELECT  GIC.GIC_AGENCI, GIC.GIC_DTVIAG, GIC.GIC_NUMCOM, GIC.GIC_ITEM
						
			FROM   %Table:GIC% GIC
								
			WHERE   GIC.GIC_FILIAL =  %xFilial:GIC%  AND
			GIC.GIC_AGENCI =  %Exp:cAgencia% AND
			GIC.GIC_DTVIAG >= %Exp:dDtInVi% AND
			GIC.GIC_ITECOM = %Exp:cItem% AND
			%Exp:cWhere%
			GIC.GIC_NUMCOM <> ' ' AND
			GIC.%NotDel%
		EndSql
					
		DbSelectArea(cAliasDGIC)
		(cAliasDGIC)->(DbGoTop())
				
		If (!(cAliasDGIC)->(EOF()))
			Help(,,"Help", "GTPA130", STR0009 , 1,0  )//Não é possível deletar períodos que possuem comissões apuradas
			Return .F.
		EndIf

	EndIf
ElseIf cAction == "CANSETVALUE" .AND. !oModelGrid:IsInserted() .AND. nOperation == 4

	If !oModelGrid:IsDeleted()
	
		dDtInVi := oModelGrid:GetValue('GI9_VIGINI')
		dDtFiVi := oModelGrid:GetValue('GI9_VIGFIM')
		cItem   := oModelGrid:GetValue('GI9_ITEM')
	
		If EMPTY(dDtFiVi)
			cWhere := "%%"
		Else
			cWhere := "%GIC.GIC_DTVIAG <= '"+DTOS(dDtFiVi)+"' AND%"
		EndIf
								
		If Select(cAliasGIC) <> 0
			DbSelectArea(cAliasGIC)
			DBCloseArea()
		EndIf
				
		//Query para buscar os ítens que já foram calculados comissão
		BeginSql  Alias cAliasGIC
			SELECT  GIC.GIC_AGENCI, GIC.GIC_DTVIAG, GIC.GIC_NUMCOM
						
			FROM   %Table:GIC% GIC
								
			WHERE   GIC.GIC_FILIAL =  %xFilial:GIC%  AND
			GIC.GIC_AGENCI =  %Exp:cAgencia% AND
			GIC.GIC_DTVIAG >= %Exp:dDtInVi% AND
			GIC.GIC_ITECOM = %Exp:cItem% AND
			%Exp:cWhere%
			GIC.GIC_NUMCOM <> ' ' AND
			GIC.%NotDel%
		EndSql
					
		DbSelectArea(cAliasGIC)
		(cAliasGIC)->(DbGoTop())
				
		If (!(cAliasGIC)->(EOF()))
			Help(,,"Help", "GTPA130", STR0005 , 1,0  )//Não é possível alterar períodos que possuem comissões apuradas
			lRet := .F.
		EndIf
	EndIf
Endif


Return lRet