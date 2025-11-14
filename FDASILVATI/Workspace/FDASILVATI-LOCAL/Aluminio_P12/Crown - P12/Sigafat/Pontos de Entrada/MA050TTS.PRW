#INCLUDE "RWMAKE.CH"


// ##############################################################################################################
// Projeto: A027/17 - Integracao com sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : MA050TTS
// ---------+-------------------+----------------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                      | Chamado
// ---------+-------------------+----------------------------------------------------------------+---------------
// 01/01/18 | Luiz Cesar        | Cliente de Integracao com o Webservice da O2P - Transportadora | 369903
// ---------+-------------------+----------------------------------------------------------------+---------------
// 14/05/18 | Hélio Ferreira    | Melhoria na função de integração Protheus x O2P - Gravação     | 
//          |                   | do campo A4_MSEXT e reenvio de informações no caso de perda de | 
//          |                   | comunicação                                                    |
// ---------+-------------------+----------------------------------------------------------------+---------------
// ##############################################################################################################

User Function MA050TTS

IF INCLUI .OR.  ALTERA
    // Substituição da Função ALUFATC5() pela ENVIAO2P() para gravação do campo A4_MSEXP e reenvio de informações no caso de perda da comunicação
    // u_ALUFATC5( SA4->A4_COD )
	U_ENVIAO2P() 
ENDIF

Return( .T. )