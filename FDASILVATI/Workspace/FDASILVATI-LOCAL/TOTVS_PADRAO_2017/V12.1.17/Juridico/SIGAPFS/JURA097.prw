#INCLUDE "JURA097.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA097
Vencimentos do Contrato (fixo)

@author Fabio Crespo Arruda
@since 26/05/09
@version 1.0
/*/

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Faz a inclusão das parcelas para WO e se o tipo de faturamento cria 
parcelas automaticas e não esta encerrado, criar a próxima parcela

@author Fabio Crespo Arruda
@since 26/09/09
@version 1.0

@obs 

/*/
//-------------------------------------------------------------------
Static Function JURA097WO( oModel )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Faz a correção dos valores das parcelas pela tabela de conversão ou índice de correção

@author Fabio Crespo Arruda
@since 26/09/09
@version 1.0

@obs 

/*/
//-------------------------------------------------------------------
Static Function JURA097CORVAL( oModel )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Faz a correção do valor base considerando a quantidade de casos pela faixa de faturamento

@author Fabio Crespo Arruda
@since 26/09/09
@version 1.0

@obs 

/*/
//-------------------------------------------------------------------
Static Function JURA097QTDCAS( oModel )

Return NIL
