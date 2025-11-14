#include "BIXDefs.ch"
#include "bixshowext.ch"

user function BIXShowExt(cBIXTab, cDataDe, cDataAte)
	local aParam
	local aTables := {}
	local nPos
	local bShowExt
	private __bixdebug := .T.

	aParam := {cDataDe, cDataAte}
	aTables := aClone( BIXGetDimensao() )
	aEval( BIXGetFato(), {|x|, aAdd( aTables, aClone( x ) ) } )
	nPos := aScan( aTables, {|x| x[1] == allTrim( cBIXTab) } )

	if nPos > 0
		bShowExt := &( "{|x| " + aTables[nPos][2] + "(x)}" )
		eval( bShowExt, aParam )
	else
		apMsgStop( STR0001 + "" + cBIXTab + "" + STR0002) //Extrator da Tabela // não localizado
	endif

return