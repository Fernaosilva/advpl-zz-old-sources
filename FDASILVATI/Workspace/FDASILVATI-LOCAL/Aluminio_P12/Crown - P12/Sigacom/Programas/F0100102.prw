#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : F0100102
// Param  : aCores
// Return : aRet
// Ponto Entrada : COMXLEG
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 10/06/14 | eduardo.hubsch    | Manipula o array com as descrições das      | 365934
//          | TOTVS             | legendas dos registros                      |         
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
USER Function F0100102(aCores)
	Local aArea	:= GetArea()
	Local aRet	:= {}
	Local nX	:= 0
	aAdd(aRet,{'BR_MARROM',"Documento específico com inconsistência"})
	aAdd(aRet,{'BR_BRANCO',"Documento específico validado"})

	For nX := 1 to Len(aCores)
		aAdd(aRet, aCores[nX])
	Next nX

	RestArea(aArea)
Return aRet
