#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL definePrice DESCRIPTION "Exemplo de rest de ação" PATH "/first/api/v1/definePrice" MODULE "000" 
	WSDATA idUrlparam as string OPTIONAL
	WSDATA defaultPricetable as string OPTIONAL
	WSDATA priceTable as string OPTIONAL
	WSDATA quantity as string OPTIONAL
	WSDATA personId as string

	WSMETHOD GET DESCRIPTION "Define o preço do produto, baseado nas informações recebidas" PATH "{idUrlparam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET PATHPARAM productId WSREST definePrice


Return SmActionREST(self, "product", {|| GetPrice(self) }, .F.)

Static Function GetPrice(self)
Local nPrice    := 0
Local lRet      := .T.

Begin sequence

	If Empty(::personid)
		Help(2,"PERSONID","personid é obrigatório","")
		BREAK
	EndIf

	If Empty(::PriceTable) .And. Empty(::defaultPriceTable)
		Help(2,"PRICETABLE","Pelo menos um dos dois parâmetros deve ser informado: priceTable ou defaultPriceTable","")
		BREAK
	EndIf

	If Empty(::quantity)
		::quantity := 0
	Else
		::quantity := Val(::quantity)
	EndIf

	If Empty(nPrice)
		nPrice := SmTabPrVen(::PriceTable, ::idUrlparam, ::quantity, ::personId,,,,,, Empty(::defaultPriceTable))
	Endif

	If !Empty(::defaultPriceTable)
		nPrice := SmTabPrVen(::defaultPriceTable, ::idUrlparam, ::quantity, ::personId,,,,,, .T.)
	EndIf

	SmRESTResponse('{"price":' + SmTrimJson(nPrice) + '}')
Recover
	lRet := .F.
End Sequence

Return lRet