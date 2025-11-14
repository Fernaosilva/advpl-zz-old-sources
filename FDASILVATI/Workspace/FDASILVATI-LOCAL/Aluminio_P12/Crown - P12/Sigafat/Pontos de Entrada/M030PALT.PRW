#INCLUDE "RWMAKE.CH"


// ########################################################################################################
// Projeto: A027/17 - Integracao dom sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : M030PALT
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 04/09/17 | Ricardo Lima      | Cliente de Integracao com o Webservice da O2P - Clientes | 369903
// ---------+-------------------+----------------------------------------------------------+---------------
// 14/05/18 | Helio Ferreira    | Melhoria processo envio clientes O2P                     | 
//          |                   | Reenvio de informações no caso de perda de               |
//          |                   | comunicação entre os sistemas                            |
// ---------+-------------------+----------------------------------------------------------+---------------

User Function M030PALT

if PARAMIXB[1] = 1

  //u_ALUFATC6( SA1->A1_COD )
    
   // Hélio Ferreira 14/05/2018 - Substituição da função ALUFATC6 pela ENVIAO2P para reenvio de informações no caso de perda de comunicação entre os sistemas
   U_ENVIAO2P()

endif

Return( .T. )