#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FWMsgRun
Verifica se um campo possui inicializador padrão.

@param cCpo   Campo para pesquisa do inicializador padrao
@param cAlias Tabela para pesquisa do campo

@author Bruno Lopes Malafaia
@since 19/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ExistIni(cCpo, cAlias)

	Local aFields := {}
	
	Local lRet := .F.

	Local nAscan := 0

	Default cAlias := Alias()

	aFields := FieldList( cAlias )

	If ( nAscan := aScan( aFields, {|x| AllTrim(x[SD_FFIELD]) == AllTrim(cCpo) } ) ) > 0
		lRet := !Empty(aFields[nAscan][SD_FINITPAD])
	EndIf

Return(lRet)