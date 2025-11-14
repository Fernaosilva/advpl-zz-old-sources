#include 'totvs.ch'
#include 'ISAMQry.ch'

CLASS SmQueryEntity
	DATA cTmp

	METHOD New() CONSTRUCTOR
	METHOD RegToJson()
	METHOD ValidNumber()
	METHOD ValidExpression()
	METHOD Execute()
	METHOD GetQuery()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS SmQueryEntity

Return

METHOD RegToJson(aStruct, cFields) CLASS SmQueryEntity
Default aStruct := (::cTmp)->(dbStruct())

Return SmReg2Json(::cTmp, aStruct, cFields)

METHOD ValidNumber(cNumber) CLASS SmQueryEntity

Return IsNumeric(cNumber) 

METHOD ValidExpression(cExpression, cRegExp) CLASS SmQueryEntity

Return U_REMatch(cRegExp, cExpression)

METHOD Execute() CLASS SmQueryEntity
Local cQuery := ::GetQuery()

If !Empty(self:cTmp)
	(::cTmp)->(dbCloseArea())
Endif
self:cTmp    := GetNextAlias()

Return dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .F., .T. )

METHOD GetQuery() CLASS SmQueryEntity
	THROW "Not implemented"
Return