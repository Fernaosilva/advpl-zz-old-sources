#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

Function _dumpbank()
Return

//WSRESTFUL Bank DESCRIPTION "API para retornar lista de bancos" PATH "/first/api/v1/bank" // "API para gerenciamento de recursos"
//
//WSDATA name AS STRING OPTIONAL
//WSDATA order AS STRING OPTIONAL
//WSDATA max as STRING OPTIONAL
//WSDATA page as STRING OPTIONAL
//
//WSMETHOD GET DESCRIPTION "Retorna os bancos" ; //"Cria um novo recurso (Role)"
//				WSSYNTAX "/bank/* || /bank?"
//
//END WSRESTFUL
//
//WSMETHOD GET WSRECEIVE name,order,max,page WSSERVICE Bank
//Local lRet := .F.
//Local nLen := Len(::AURLPARMS) //Os parâmetros de url
//Local lNotFirst := .F.
//Local cTmp
//Local cSelect
//Local cOrderBy
//Local nTop
//Local nPage
//Local nOffset
//Local nCount
//Local oErr
//
//::SetContentType("application/json") //Seta o contenttype
//
//#IFDEF TOP
//
//TRY
//	/*If !SmVldOrder(::order, {"BANK", "AGENCY", "DVAGENCY", "ACCOUNT", "NAME", "DVACCOUNT"}, .F.)
//		THROW "Invalid order '" + ::order + "'"
//	EndIf*/
//	
//	SmRestVldBasic(self)
//	
//	cTmp    := GetNextAlias()
//
//	cSelect  := "SELECT"
//	cQuery   := ""
//	cOrderBy := ""
//	
//	
//	If !Empty(::page)
//		nPage := Val(::page)
//	EndIf
//
//	If Empty(npage)
//		nPage := 1
//	Endif
//
//	If !Empty(::max)
//		nTop := Val(::max)
//		nOffset := (nPage - 1) * nTop
//		nTop := nTop +  nOffset
//		cSelect += " TOP " + cvaltochar(nTop)
//	Else
//		nTop := 0
//		nOffset := 0
//	EndIf
//	
//	cQuery  += " A6_BANCO AS BANK,"
//	cQuery  += " A6_AGENCIA AS AGENCY,"
//	cQuery  += " A6_DVAGE AS DVAGENCY,"
//	cQuery  += " A6_CONTA AS ACCOUNT,"	
//	cQuery  += " A6_NOME AS NAME,"
//	cQuery  += " A6_DVCTA AS DVACCOUNT FROM SA6"	
//	cQuery  += 		" WHERE SA6.D_E_L_E_T_  = ' ' AND SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
//	
//	if nLen > 2
//		cQuery += " And A6_BANCO = '" + ::AURLPARMS[1] + "'"
//		cQuery += " And A6_AGENCIA = '" + ::AURLPARMS[2] + "'"
//		cQuery += " And A6_CONTA = '" + ::AURLPARMS[3] + "'"
//
//		cTmp := SmRestUnique(self, {|| GetJson(self)}, cSelect, cQuery, cOrderBy)
//		lRet := !Empty(cTmp)
//	Else
//		if nLen > 0
//			cQuery += " And A6_BANCO = '" + ::AURLPARMS[1] + "'"
//		EndIf
//		if nLen > 1
//			cQuery += " And A6_AGENCIA = '" + ::AURLPARMS[2] + "'"
//		EndIf
//		lRet := .T.
//		
//		If !Empty(::name)
//			cQuery += " AND A6_NOME LIKE '%" + SmVldSqlPar(::name) + "%'"
//		EndIf
//		
//		if !(empty(::order))
//			cOrderBy += " ORDER BY " + ::order
//		endif
//		
//		cTmp := SmRestSet(self, {|| GetJson(self)}, cSelect, cQuery, cOrderBy, nOffset, nTop)
//	EndIf
//	
//CATCH TO oErr
//	SmIntError(@oErr, @lRet)
//ENDTRY
//
//If Select(cTmp) > 0
//	(cTmp)->(dbCloseArea())
//EndIf
//
//
//#ELSE
//	SetRestFault(500, "Not implemented for non SQL environments", .T.)
//#ENDIF
//
//Return lRet
//
//Static Function GetJson(self)
//
//Local cJson := '{'
//
//cJson += '"bank":' + SmTrimJson(BANK)
//cJson += ',"agency":' + SmTrimJson(AGENCY)
//cJson += ',"dvagency":' + SmTrimJson(DVAGENCY)
//cJson += ',"account":' + SmTrimJson(ACCOUNT)
//cJson += ',"dvaccount":' + SmTrimJson(DVACCOUNT)
//cJson += ',"name":' + SmTrimJson(NAME)
//cJson += '}'
//
//::SetResponse(cJson)
//Return cJson