////////////////
// Versao 001 //
////////////////

#include "protheus.ch"

Function VEICLSAX()
Return()

/*/{Protheus.doc} DMSXmlHelper

	@author       Vinicius Gati
	@since        29/05/2015
	@description  Classe criada para ajudar a coletar dados em XMls sem que errorlogs sejam exibidos

/*/
CLASS DMS_XmlHelper
	Data oXml

	Method New() CONSTRUCTOR
	METHOD GetValue()
ENDCLASS

/*/{Protheus.doc} DMS_XmlHelper

	@author       Vinicius Gati
	@since        29/05/2015
	@description  Construtor base
	@parameter oXmlObj , Objeto xml criado usando XmlParseFile

/*/
METHOD New(oXmlObj) CLASS DMS_XmlHelper
	::oXml := oXmlObj
Return SELF

/*/{Protheus.doc} GetValue

	@author       Vinicius Gati
	@since        29/05/2015
	@description  Usado para colher os dados de um objeto xml porem é feita checagem de existencia para cada nó
	@parameter    oXmlObj , Objeto xml criado usando XmlParseFile

/*/
Method GetValue(cTagTree, iDefault) CLASS DMS_XmlHelper
	Local   nIdx     := 1
	Local   oXmlAt   := nil
	DEFAULT iDefault := ""
	oXmlAt           := Self:oXml
	aTags            := STRTOKARR(cTagTree, ":")

	for nIdx:= 1 to LEN(aTags)
		cTag := aTags[nIdx]
		if UPPER(cTag) != "TEXT"
			oXmlAt := XmlChildEx(oXmlAt, UPPER(cTag))
			if VALTYPE( oXmlAt ) == "U"
				return iDefault // tag não encontrada
			EndIf
		else
			return oXmlAt:Text
		EndIf
	next
Return oXmlAt