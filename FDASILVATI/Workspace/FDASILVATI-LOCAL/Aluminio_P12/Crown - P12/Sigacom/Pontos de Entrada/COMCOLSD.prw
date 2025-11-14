#include 'protheus.ch'
#include 'parmtype.ch'
#Include 'Protheus.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : COMCOLSD
// Param         : 
// Return        : 
// Ponto Entrada : COMCOLSD
// Menu          : 
// Obs           : ponto de entrada utilizado para verificar os campos alterados na tabela SDT 
//               : depois da gravação do vínculo de documento no Monitor do TOTVS Colaboração.
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 04/05/15 | eduardo.hubsch    | Ponto de entrada COMCOLSD                   | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
User Function COMCOLSD()

	U_F0100302()

Return
