#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : COMCOLRT
// Param         : 
// Return        : aRet
// Ponto Entrada : COMCOLRT
// Menu          : 
// Obs           : Altera o vetor aRotina da rotina COMXCOL
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 29/06/15 | eduardo.hubsch    | Ponto de entrada COMCOLRT                   | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function COMCOLRT()
	
	Local aRet := {}
	aRet := u_F0100103(PARAMIXB[1])
	
return aRet