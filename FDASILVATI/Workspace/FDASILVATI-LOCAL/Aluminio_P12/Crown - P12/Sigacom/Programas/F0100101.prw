#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : F0100101
// Param  : aCores
// Return : aCorRet
// Ponto Entrada : COMXACOR
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 10/06/14 | eduardo.hubsch    | Manipula o array com as regras para         | 365934
//          | TOTVS             | apresentação das cores dos status na Mbrowse|         
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
USER Function F0100101(aCores)
	Local aArea		:= GetArea()
	Local aCorRet	:={}
	Local nX		:= 0

	aAdd(aCorRet,{'DS_XINCONS == "S"','BR_MARROM'})
	aAdd(aCorRet,{'DS_XINCONS == "N"','BR_BRANCO'})
	For nx:=1 to Len(aCores)
		aAdd(aCorRet, aCores[nx])
	Next nX

	RestArea(aArea)
Return aCorRet

