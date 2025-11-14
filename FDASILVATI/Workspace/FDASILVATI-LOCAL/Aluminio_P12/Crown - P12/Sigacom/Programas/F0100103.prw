#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : F0100103
// Param  : aRotina
// Return : aRotina
// Ponto Entrada : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 08/05/15 | eduardo.hubsch    | Manipula menus do TOTVS Colaboração         | 365934
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
USER Function F0100103( aRotina )
	Local aArea	:= GetArea()
	Local aRet	:= {}
	Local nX	:= 0

	For nX:= 1 to Len(aRotina)
		If (AllTrim(Str(aRotina[nX][4])) $ "1235").Or.("VINC" $ Upper(aRotina[nX][2]))
			Loop
		EndIf  	
		aRotina[nX][2] := "U_F0100105('" + aRotina[nX][2] + "')" 
	next nX

	RestArea(aArea)
Return aRotina
