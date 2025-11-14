#include 'protheus.ch'
#include 'parmtype.ch'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : A140IGRV
// Param         : 
// Return        : 
// Ponto Entrada : A140IGRV
// Menu          : 
// Obs           : Observacoes cDoc,cSerie,cCodigo,cLoja,oXml
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 18/05/15 | eduardo.hubsch    | Ponto de entrada após a gravação dos XMLs   | 365934
//          | TOTVS             | nas tab. SDS e SDT                          | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function A140IGRV()

	u_F0100201(PARAMIXB)
	u_F0100106(PARAMIXB)
	
return