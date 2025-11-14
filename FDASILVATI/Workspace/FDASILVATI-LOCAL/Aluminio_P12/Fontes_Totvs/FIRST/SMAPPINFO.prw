#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//APPINFO

WSRESTFUL APPINFO DESCRIPTION "API para retornar pedidos em aberto" PATH "/first/api/v1/appInfo" MODULE "000"

WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Informações sobre os apps" ;
				WSSYNTAX "/APPINFO/* || /APPINFO?"

END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page WSSERVICE APPINFO 
#IFDEF TOP
Local lRet := .F.
Local oErr
Local cTmp

TRY
	::SetContentType("application/json") //Seta o contenttype

	If Select("SYSTEM_APPINFO") == 0 .And. !TCCanOpen("SYSTEM_APPINFO")
		SMTHROW TYPE "NOTFOUND" ERROR "Não encontrado"
	EndIf

	lRet := GetInfo(self, @cTmp)

CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

If Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf

Return lRet

Static Function GetInfo(self, cTmp)
Local lRet := .T.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local lNotFirst := .F.
Local cSellers
Local cStatus
Local cSelect
Local cOrderBy
Local nTop
Local nPage
Local nOffset
Local nCount

	cSelect  := "SELECT"
	cQuery   := ""
	cOrderBy := ""
	If !Empty(::page)
		nPage := Val(::page)
	EndIf

	If Empty(npage)
		nPage := 1
	Endif

	If !Empty(::max)
		nTop := Val(::max)
		nOffset := (nPage - 1) * nTop
		nTop := nTop +  nOffset
		cSelect += " TOP " + cvaltochar(nTop)
	Else
		nTop := 0
		nOffset := 0
	EndIf

	cQuery += " APPNAME, LASTUPDDT LASTUPDATE FROM SYSTEM_APPINFO WHERE D_E_L_E_T_ = ''"

	If !Empty(::order)
		cOrderBy := " ORDER BY " + ::order
	EndIf
	cTmp := SmRestSet(self, {|| GetJson(self) }, cSelect, cQuery, cOrderBy, nOffset, nTop)

	If Select(cTmp) > 0
		(cTmp)->(dbCloseArea())
	EndIf
#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF

Return lRet

Static Function GetJson(self)
Local cJson := '{'

cJson += '"appName":' + SmTrimJson(appName)
cJson += ',"lastUpdate":' + SmTrimJson(lastUpdate)
cJson += "}"

::SetResponse(cJson)

Return cJson