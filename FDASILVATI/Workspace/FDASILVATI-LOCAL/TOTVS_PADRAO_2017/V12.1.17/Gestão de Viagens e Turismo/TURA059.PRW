#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "TURA059.CH"

Static _cNumId
Static _cIdItem
Static _cNumSeq

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA059

Registro de Cartos dos Clientes e Fornecedores
 
@author Serviços
@since 10/06/15
@version P12

@return	Nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TURA059(cNumId,cIdItem,cNumSeq)
Local oBrowse		:= Nil
Local cExpFiltro	:= ""
Local aAreaBKP	:= GetArea()
Local aRotBkp		:= aClone(aRotina)
Default cNumId	:= ""
Default cIdItem	:= ""
Default cNumSeq	:= ""

_cNumId	:= cNumId
_cIdItem	:= cIdItem
_cNumSeq	:= cNumSeq

aRotina := {}

oBrowse := FwMBrowse():New()
oBrowse:SetAlias("G4D")
oBrowse:SetMenudef('TURA059')
oBrowse:SetDescription( OEmToAnsi( STR0001 ) ) //'Cartoes de Clientes e Fornecedores' 
oBrowse:SetFilterDefault('G4D_NUMID == "' + cNumId + '" .And. G4D_IDITEM == "' + cIdItem + '" .And. G4D_NUMSEQ == "' + cNumSeq + '"')
oBrowse:Activate()

RestArea(aAreaBKP)
aRotina := AClone(aRotBkp)

_cNumId	:= ""
_cIdItem	:= ""
_cNumSeq	:= ""

Return(Nil)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Criacao do MenuDef

@sample 	Menudef() 
@param		Nenhum
@return	 	aMenu, Array, Opção para seleção no Menu
@since		10/06/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

AAdd(aRotina,{ STR0002 , 'PesqBrw'       	 , 0 , 1, 0, .T. } ) // "Pesquisar"
AAdd(aRotina,{ STR0003 , 'VIEWDEF.TURA059'   , 0 , 2, 0, .T. } ) // "Visualizar"
AAdd(aRotina,{ STR0004 , 'VIEWDEF.TURA059'   , 0 , 3, 0, .T. } ) // "Incluir"
AAdd(aRotina,{ STR0005 , 'VIEWDEF.TURA059'   , 0 , 4, 0, .T. } ) // 'Alterar'
AAdd(aRotina,{ STR0006 , 'VIEWDEF.TURA059'   , 0 , 5, 0, .T. } ) // "Excluir"

Return(aRotina)

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
	Criacao do ModelDef

@sample 	Modeldef() 
@param		Nenhum
@since		10/06/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
Local oModel  := Nil
Local oStrG4D := FWFormStruct(1,'G4D')

oStrG4D:SetProperty('G4D_NUMID'		,MODEL_FIELD_INIT		,{|| Ta059Get("_cNumId") 	})
oStrG4D:SetProperty('G4D_IDITEM'	,MODEL_FIELD_INIT		,{|| Ta059Get("_cIdItem") 	})
oStrG4D:SetProperty('G4D_NUMSEQ'	,MODEL_FIELD_INIT		,{|| Ta059Get("_cNumSeq") 	})


//Inicializa o modelo
oModel := MPFormModel():New('TURA059',,,)
oModel:SetDescription( STR0001 ) //'Cartoes de Clientes e Fornecedores'
oModel:AddFields('G4D_FIELDS',,oStrG4D)
oModel:SetActivate()

Return(oModel)

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
	Criacao da ViewDef

@sample 	Viewdef() 
@param		Nenhum
@since		10/06/2015       
@version	P12   
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()
Local oView   := Nil
Local oModel  := ModelDef()
Local oStrG4D := FWFormStruct(2,'G4D')

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField('G4D_FIELDS',oStrG4D,'G4D_FIELDS')
oView:CreateHorizontalBox('GERAL',100)
oView:SetOwnerView('G4D_FIELDS','GERAL')

Return(oView)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Ta059Get()
	Retorno das Variáveis do R.V.

@param		Nenhum      
@version	P12   
/*/
//------------------------------------------------------------------------------
Function Ta059Get(cVar)
Return	&(cVar)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tura59Seq()
	Retorno Da Sequencia do Cartao

@param		Nenhum      
@version	P12   
/*/
//------------------------------------------------------------------------------
Function Tura59Seq()
Local aAreaBkp	:= GetArea()
Local cAliasTemp	:= GetNextAlias()
Local cSeq			:= "01"

BeginSql Alias cAliasTemp
	SELECT G4D_SEQ
	FROM %table:G4D% G4D
	WHERE 
	G4D.G4D_FILIAL = %xFilial:G4D% 
	AND G4D.%NotDel%
	AND G4D_NUMID = %exp:_cNumId% AND G4D_IDITEM = %exp:_cIdItem% AND G4D_NUMSEQ = %exp:_cNumSeq%
	ORDER BY G4D_SEQ DESC
EndSql

If (cAliasTemp)->(!Eof())
	cSeq := Iif(Empty((cAliasTemp)->G4D_SEQ),"01",Soma1((cAliasTemp)->G4D_SEQ))
EndIf

(cAliasTemp)->(dbCloseArea())

RestArea(aAreaBkp)

Return	cSeq