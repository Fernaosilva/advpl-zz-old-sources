#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL Pricetable DESCRIPTION "first" PATH "/first/api/v1/Pricetable" MODULE "000" 
	WSDATA model as string
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL

	WSMETHOD GET DESCRIPTION "GET" WSSYNTAX "/first/api/v1/Pricetable/* || /first/api/v1/Pricetable?";
		PRODUCES APPLICATION_JSON
	
	WSMETHOD POST DESCRIPTION "POST" PATH "";
		PRODUCES APPLICATION_JSON

	WSMETHOD PUT DESCRIPTION "PUT" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "DELETE" PATH "{model}/{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE Pricetable

Return SmFApiGet(self, "Pricetable")

WSMETHOD POST WSREST Pricetable

Return SmFApiMVC(self, "post", "Pricetable")

WSMETHOD PUT PATHPARAM idUrlParam WSREST Pricetable
Local lRet := .F.

If ::idUrlparam == "001" .Or. ::idUrlparam == "002" .or. ::idUrlparam == "003"
	SmRestfault(400, "As tabelas 001, 002 e 003 são os preços padrão dos produtos e devem ser alteradas pelo cadastro de produto (salePrice1, salePrice2 e salePrice3)")
Else
	lRet := SmFApiMVC(self, "put", "Pricetable")
EndIf

Return lRet

WSMETHOD DELETE PATHPARAM idUrlParam WSREST Pricetable
Local lRet := .F.

If ::idUrlparam == "001" .Or. ::idUrlparam == "002" .or. ::idUrlparam == "003"
	SmRestfault(400, "As tabelas 001, 002 e 003 são os preços padrão dos produtos e não permitem deleção")
Else
	lRet := SmFApiMVC(self, "delete", "Pricetable")
EndIf

Return lRet