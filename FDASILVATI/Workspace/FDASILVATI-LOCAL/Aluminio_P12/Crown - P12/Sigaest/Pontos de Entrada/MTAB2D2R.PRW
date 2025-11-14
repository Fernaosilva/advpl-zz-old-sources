#INCLUDE "rwmake.ch"

// ########################################################################################################
// Projeto: A027/17 - Integracao dom sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : MTAB2D2R
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 08/03/18 | Luiz Cesar        | Cliente de Integracao com o Webservice da O2P - Clientes | 369903
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################


USER FUNCTION MTAB2D2R()
Local _aArea    := GetArea()
Local _cProd := ParamIXB[1]      
Local _cO2PFUN := SUPERGETMV("CE_O2PFUN",.T.,"U_CRC020,U_ALUACD05,U_ALUFAT62,U_ALUFAT86,U_CRC010,U_CRC030,U_CRC070") 
                                
// Evita redundancia de atualizacao do O2P 
if substr(_cProd,1,1)='4' .AND. !alltrim(funname())$_cO2PFUN 
   U_AlufatC8(,_cProd)              
endif   

Restarea(_aArea)
Return