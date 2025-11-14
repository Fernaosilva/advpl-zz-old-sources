#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------
/*/{Protheus.doc} FinancialCategoryParameters
Serviço para GET e PUT do grupo de pergunta M1A030

@sample		GET: http://localhost:8085/first/api/v1/FinancialCategoryParameters

@param		Nenhum
@Return		Nenhum

@author		Jonatas Martins
@since		07/12/2015
@version	11.8
/*/
//--------------------------------------------------------------------------------------------

WSRESTFUL FinancialCategoryParameters DESCRIPTION "Servico Rest da Categoria Financeira" PATH "/first/api/v1/FinancialCategoryParameters" MODULE "000" 
	WSDATA idUrlParam as string

	WSMETHOD GET DESCRIPTION "Metodo Consulta dos Parametros da Categoria Fianceira" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD PUT DESCRIPTION "Metodo de Atualizacao dos Parametros da Categoria Financeira" PATH "" ;
				PRODUCES APPLICATION_JSON
END WSRESTFUL

//PARAMETROS (GET)
WSMETHOD GET PATHPARAM idUrlParam WSREST FinancialCategoryParameters
Return SmActionREST(self, "", {|| SM1A030(,8) }, .F. /*Nao precisa do conteudo)*/)

//PARAMETROS (UPDATE)
WSMETHOD PUT PATHPARAM idUrlParam WSREST FinancialCategoryParameters
Return SmActionREST(self, "", {|| M1A030Put() }, .T. /*Precisa do conteudo/corpo*/)
