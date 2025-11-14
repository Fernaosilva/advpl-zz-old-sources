#Include 'Protheus.ch'
#INCLUDE "CTBA040A.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBA040A
Funcao de integracao para envio e recebimento do
cadastro de item contabil utilizando o conceito de mensagem unica.

@author  Diego Rodolfo dos Santos
@version P12.1.8
@since   18/09/2015

/*/
//------------------------------------------------------------------------------------
Function CTBA040A()
Local aEaiRet	:= {}

aEaiRet:= FwIntegDef( 'CTBA040A', , , , 'CTBA040A' )	

If !aEaiRet[1]
	Help(" ",1,"HELP","Erro EAI",STR0001,3,1) //"Problemas na integração EAI, Transação não executada."
	DisarmTransaction()
EndIf	
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Função para a interação com EAI  

@author  Diego Rodolfo dos Santos
@version P12.1.8
@since   18/09/2015

/*/
//------------------------------------------------------------------------------------
STATIC FUNCTION IntegDef( cXml, nType, cTypeMsg, cVersion )  
	Local aRet := {}
	aRet:= CTBI040A( cXml, nType, cTypeMsg, cVersion )
Return aRet
