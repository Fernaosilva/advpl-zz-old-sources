#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : COMXLEG
// Param         : PARAMIXB[1] - Array contendo as legendas padrão do monitor TOTVS Colaboração.           
// Return        : aRet
// Ponto Entrada : COMXLEG
// Menu          : 
// Obs           : Ponto de Entrada utilizado no monitor TOTVS Colaboração para manipular o 
//               : array com as descrições das legendas dos registros.
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 10/06/14 | eduardo.hubsch    | Ponto de entrada COMCOLSD                   | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function COMXLEG()
	Local aArea		:= GetArea()
	Local aCores	:= Paramixb[1]
	Local aRet		:= {}
	
	aRet			:= u_F0100102(aCores)
	
	RestArea(aArea)
return aRet