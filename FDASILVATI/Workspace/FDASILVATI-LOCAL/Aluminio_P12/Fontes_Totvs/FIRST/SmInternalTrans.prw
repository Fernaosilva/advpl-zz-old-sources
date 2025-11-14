#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL internaltransEnc DESCRIPTION "Servico Rest de Movimentacao" PATH "/first/api/v1/internaltransEnc" MODULE "003" 
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL

	WSMETHOD PUT DESCRIPTION "Metodo Encerramento" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD PUT PATHPARAM idUrlParam WSREST internaltransEnc

Return SmActionREST(self, "internaltrans", {|| M3M040Enc("SD3",,6) }, .F. /*Nao precisa do conteudo/corpo*/)

WSRESTFUL internaltransEst DESCRIPTION "Servico Rest de Movimentacao" PATH "/first/api/v1/internaltransEst" MODULE "003" 
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL

	WSMETHOD PUT DESCRIPTION "Metodo Estorno" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD PUT PATHPARAM idUrlParam WSREST internaltransEst

Return SmActionREST(self, "internaltrans", {|| M3M040Est("SD3",,5) }, .F. /*Nao precisa do conteudo/corpo*/)