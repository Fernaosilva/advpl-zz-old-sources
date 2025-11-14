#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SmSetGrdOrd
Muda a ordem dos campos da Grid. Só funciona se for trazer campos questão mais a frente para o início

@param oStru: Estrutura de campos da grid
@param uPos: Posição de referência (numérica ou o nome do campo)
@param aFields: Campos a reposicionar
@param lBefore: Determina se campos é posicionado antes ou depois da referência

@return nil
@author thiago.santos
@since 14/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmSetGrdOrd(oStru, uPos, aFields, lBefore)
Local nPos       := IIF(ValType(uPos) = "N", uPos, aScan (oStru:aFields,{|x| x[1]==uPos }))
Local aOrdem     := Array(Len(aFields))
Local cOrdem2    := ""
Local nI         := 0
Local nJ         := 0
Local cField
Local cHeader
Default lBefore  := .F.

aOrdem[1] := oStru:GetProperty( oStru:aFields[nPos][1] , MVC_VIEW_ORDEM)

If !lBefore
	aOrdem[1] := soma1(aOrdem[1])
EndIf
	
For nI := 1 To Len(aFields)
	If ValType(aFields[nI]) == "C"
		cField := aFields[nI]
		cHeader := nil
	Else
		cField := aFields[nI, 1]
		cHeader := aFields[nI, 2]
	EndIf
	oStru:SetProperty( cField, MVC_VIEW_ORDEM, aOrdem[nI])
	If Valtype(cHeader) == "C"
		oStru:SetProperty( cField, MVC_VIEW_TITULO, cHeader)
	EndIf
	If nI < Len(aFields)
		aOrdem[nI+1] := soma1(aOrdem[nI], Len(aOrdem[nI]))
	EndIf
Next

For nI := 1 To Len(oStru:aFields)
	If aScan(aFields, {|uItem| IIF(ValType(uItem) == "A", ;
									uItem[1] == oStru:aFields[nI][1] ;
								,	uItem == oStru:aFields[nI][1])}) == 0
		cOrdem2 := oStru:GetProperty( oStru:aFields[nI][1] , MVC_VIEW_ORDEM)
		If cOrdem2 >= aOrdem[1]
			For nJ := 1 To Len(aFields)
				cOrdem2 := soma1(cOrdem2, Len(cOrdem2))
			End
			oStru:SetProperty( oStru:aFields[nI][1] , MVC_VIEW_ORDEM   , cOrdem2 )
		EndIf
	EndIf
Next
Return