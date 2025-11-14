#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : COMXACOR
// Param         : PARAMIXB[1] - Array contendo as regras de legenda e cores padrão do monitor 
//               :               TOTVS Colaboração.
// Return        : aCores - Array contendo as regras de legenda e cores customizadas para o 
//               :          monitor TOTVS Colaboração.
// Ponto Entrada : COMXACOR
// Menu          : 
// Obs           : Ponto de Entrada utilizado no monitor TOTVS Colaboração para manipular o array 
//               : com as regras para apresentação das cores dos status na Mbrowse.
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 04/05/15 | eduardo.hubsch    | Ponto de entrada COMCOLSD                   | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function COMXACOR()
	Local aArea	:= GetArea()
	Local aCores := Paramixb[1]

	aCores := u_F0100101(aCores)

	RestArea(aArea)
return aCores