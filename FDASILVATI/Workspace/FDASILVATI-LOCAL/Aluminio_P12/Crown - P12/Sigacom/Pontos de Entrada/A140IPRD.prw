#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : A140IPRD
// Param         : 
// Return        : cProdRet
// Ponto Entrada : A140IPRD
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 11/05/15 | eduardo.hubsch    | Descricao da funcao                         | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function A140IPRD()

	Local aArea	:= GetArea()
	Local cProdRet := ""
	cProdRet := U_F0100104(PARAMIXB)
	RestArea(aArea)

Return cProdRet