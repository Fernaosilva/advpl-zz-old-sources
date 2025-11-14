#INCLUDE "sm4m010.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF da alteração do Pedido de Venda Parcialmente Faturado
@author Janaina Jesus
@since 06/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria a estrutura a ser usada na View
Local oView      := FWLoadView ( "SM4M010" )
Local oStruSC5   := oView:GetViewStruct("VIEW_SC5")
Local oStruTot   := oView:GetViewStruct("VIEW_SC5_TOT")
Local oStruDes   := oView:GetViewStruct("VIEW_SC5_DES")
Local oStruSC6   := oView:GetViewStruct("VIEW_SC6")
Local oStruSEA   := oView:GetViewStruct("VIEW_SEA")
Local oStruFIN   := oView:GetViewStruct("VIEW_SC5_FIN")

//Grid do Pedido de venda
oStruSC6:SetProperty( "C6_PRCUNI" , MVC_VIEW_CANCHANGE   , GETMV("MV_PVALTPR",.F.,"N") == "S" )

//Bloqueia alguns campos do cabeçalho que não devem ser alterados. 
BlockField(oStruSC5)	
//Todos os campos do financeiro e itens são read-only
oStruSEA:SetProperty( "*"          , MVC_VIEW_CANCHANGE, .F.)
oStruSEA:SetProperty( 'EA_VENCTO'  , MVC_VIEW_CANCHANGE, .T.)
oStruFin:SetProperty( 'FIN_COND'   , MVC_VIEW_CANCHANGE, .T.)
oStruFin:SetProperty( 'FIN_CODCAT' , MVC_VIEW_CANCHANGE, .T.)
oStruFin:SetProperty( 'FIN_MOEDA'  , MVC_VIEW_CANCHANGE, .T.)
oStruDes:SetProperty( "*"		   , MVC_VIEW_CANCHANGE, .F.)

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} BlockField
Desabilita o "Can Change" dos campos do cabeçalho
@author Felipe Leno
@since 01/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BlockField(oModel)
Local aBlockeds 	:= GetBlocked() //Campos da SC5 que não devem ser alterados
Local nI		:= 0

For nI := 1 To Len(aBlockeds)
	oModel:SetProperty(aBlockeds[nI], MVC_VIEW_CANCHANGE, .F. )
Next

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetBlocked
//Retorna campos da SC5 que não podem ser alterados;
//@author Felipe Leno
//@since 01/09/2012
//@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetBlocked(oModel)
Local aBlockeds := {}

Aadd(aBlockeds,"C5_NUM")
Aadd(aBlockeds,"C5_TIPO")
Aadd(aBlockeds,"C5_PESSOA")
Aadd(aBlockeds,"C5_TIPOCLI")
Aadd(aBlockeds,"C5_TABELA")
Aadd(aBlockeds,"C5_MOEDAPV")

IF ChkSellers({M->C5_VEND1})
	Aadd(aBlockeds,"C5_VEND1")
	Aadd(aBlockeds,"C5_COMIS1")
	Aadd(aBlockeds,"C5_PEMISS1")
	Aadd(aBlockeds,"C5_PBAIXA1")
EndIf

IF ChkSellers({M->C5_VEND2})
	Aadd(aBlockeds,"C5_VEND2")
	Aadd(aBlockeds,"C5_COMIS2")
	Aadd(aBlockeds,"C5_PEMISS2")
	Aadd(aBlockeds,"C5_PBAIXA2")
EndIf

IF ChkSellers({M->C5_VEND3})
	Aadd(aBlockeds,"C5_VEND3")
	Aadd(aBlockeds,"C5_COMIS3")
	Aadd(aBlockeds,"C5_PEMISS3")
	Aadd(aBlockeds,"C5_PBAIXA3")
EndIf

Return aBlockeds