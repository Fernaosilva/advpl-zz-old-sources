#include "BIXDefs.ch"
#include "bixwithoutconcept.ch"
 
//-------------------------------------------------------------------
// O modelo de criação das entidades sem conceito foi alterado, e com 
// isso não é necessário criar uma função específica para cada entidade.
// A execução das entidades sem conceito é feita diretamente pelo
// motor, a partir das informações passadas pelas funções de modelagem.
// Com isto, este fonte não deve receber alterações.
//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXWithoutConcept
Extrator para uma dimensão ou fato Inexistente no Protheus. Deverá ser gerado um
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI TEAM
@version P11 
@since   21/01/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
@param cDestAlias, area de dados no Stage 	
/*/
//-------------------------------------------------------------------
function BIXWithoutConcept(aParam,cDestAlias)
	
	BIXWithoutConcept():BIXWithoutConcept(aParam,cDestAlias)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXWithoutConcept
Extrator para uma dimensão ou fato Inexistente no Protheus. Deverá ser gerado um
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI TEAM
@version P11 
@since   21/01/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
@param cDestAlias, area de dados no Stage
/*/
//-------------------------------------------------------------------
Class BIXWithoutConcept from BIXProcess	
	method BIXWithoutConcept() constructor
	method BIXAdvpl()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXWithoutConcept
Extrator para uma dimensão ou fato Inexistente no Protheus. Deverá ser gerado um
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI TEAM
@version P11 
@since   21/01/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXWithoutConcept(aParam, cDestAlias) class BIXWithoutConcept
	BIXSysOut("BIXWithoutConcept", cDestAlias + "" + STR0001) 					// - Sem conceito na linha Protheus
	BIXLogAdd( EVENT_RUNNING, cDestAlias,,,,, cDestAlias + "" + STR0001 ) // - Sem conceito na linha Protheus  
	 
	::BIXProcess( aClone( aParam ), nil, cDestAlias, , .T.)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXADVPL
Responsável por iterar pelos registros recuperados do Protheus, criando um comando Insert e executando-o na
base do Stage

@protected
@author  BI TEAM
@version P11 
@since   21/01/2011
/*/
//-------------------------------------------------------------------
method BIXADVPL() class BIXWithoutConcept

return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoRequisicao
Extrator para a dimensão Tipo Requisição do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function BIXTipoRequisicao(aParam)
return // BIXWithoutConcept(aParam,"HQD")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrestadorServico
Extrator para a dimensão Prestador Serviço do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPrestadorServico(aParam)
return // BIXWithoutConcept(aParam,"HQQ")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpCustoTreinamento
Extrator para a dimensão Tipo Custo Treinamento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTpCustoTreinamento(aParam)
return // BIXWithoutConcept(aParam,"HQS")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMotTreinamento
Extrator para a dimensão Motivo Treinamento do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXMotTreinamento(aParam)
return // BIXWithoutConcept(aParam,"HQR")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBolsaEstudo
Extrator para a dimensão Bolsa de Estudo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXBolsaEstudo(aParam)
return // BIXWithoutConcept(aParam,"HQA")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLocalidade
Extrator para a dimensão Localidade do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXLocalidade(aParam)
return // BIXWithoutConcept(aParam,"HQO")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXULotacao
Extrator para a dimensão Unidade Lotação do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXULotacao(aParam)
return // BIXWithoutConcept(aParam,"HQT")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPlanLotacao
Extrator para a dimensão Plano Lotação do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPlanLotacao(aParam)
return // BIXWithoutConcept(aParam,"HQP")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPlanoCentroCusto
Extrator para a dimensão Plano Centro Custo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPlanoCentroCusto(aParam)
return // BIXWithoutConcept(aParam,"HKF")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrpMaquina
Extrator para a dimensão Grupo de Máquina do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   28/06/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXGrpMaquina(aParam)
return // BIXWithoutConcept(aParam,"HJY")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTipoMotivo
Extrator para a dimensão Tipo de Motivo do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   01/03/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTipoMotivo(aParam)
return // BIXWithoutConcept(aParam,"HG7")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProduto
Extrator para a dimensão Produto Comercial do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   18/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> Pesquisa De
	aParam[2] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXProduto(aParam)	
return // BIXWithoutConcept(aParam,"HJ3")	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPlanoContas
Extrator para a dimensão Plano de Contas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   11/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPlanoContas(aParam)
return // BIXWithoutConcept(aParam,"HK5")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGGFPrevisto
Extrator para a fato GGF - Previsto (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXGGFPrevisto(aParam)
return // BIXWithoutConcept(aParam,"HLT")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGGFCarteira
Extrator para a fato GGF - Carteira (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXGGFCarteira(aParam)
return // BIXWithoutConcept(aParam,"HLW")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGGFRealizado
Extrator para a fato GGF - Realizado (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXGGFRealizado(aParam)
return // BIXWithoutConcept(aParam,"HKY")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPlanejador
Extrator para a dimensão Planejador (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPlanejador(aParam)
return // BIXWithoutConcept(aParam,"HJX") 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNivelHierarquico
Extrator para a dimensão Nível Hieráquico (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXNivelHierarquico(aParam)
return // BIXWithoutConcept(aParam,"HG5")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXReferencia
Extrator para a dimensão Referência (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXReferencia(aParam)
return // BIXWithoutConcept(aParam,"HJH") 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXTpMaoObra
Extrator para a dimensão Tipo Mão de Obra (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTpMaoObra(aParam)
return // BIXWithoutConcept(aParam,"HGH")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLinProducao
Extrator para a dimensão Linha de Produção (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXLinProducao(aParam)
return // BIXWithoutConcept(aParam,"HGG") 


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXProjeto
Extrator para a dimensão Projeto (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXProjeto(aParam)
return // BIXWithoutConcept(aParam,"HQ9")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCenContabil
Extrator para a dimensão Cenário Contábil (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXCenContabil(aParam)
return // BIXWithoutConcept(aParam,"HGY")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCenOrcam
Extrator para a dimensão Cenário Orçamentário (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXCenOrcam(aParam)
return // BIXWithoutConcept(aParam,"HGZ")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUnOrcam
Extrator para a dimensão Unidade Orçamentária (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXUnOrcam(aParam)
return // BIXWithoutConcept(aParam,"HQ1")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSequenciaOrcam
Extrator para a dimensão Sequência Orçamento (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXSequenciaOrcam(aParam)
return // BIXWithoutConcept(aParam,"HQ6")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXVersaoOrcam
Extrator para a dimensão Versão Orçamento (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXVersaoOrcam(aParam)
return // BIXWithoutConcept(aParam,"HQ7") 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXImpAcompanhamento
Extrator para a fato Importação - Acompanhamento (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   04/02/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXImpAcompanhamento(aParam)
return // BIXWithoutConcept(aParam,"HQK")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXCanalVenda
Extrator para a dimensão Canal Venda (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXCanalVenda(aParam)
return // BIXWithoutConcept(aParam,"HGA")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXItinerario
Extrator para a dimensão Itinerário  (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXItinerario(aParam)
return // BIXWithoutConcept(aParam,"HGQ")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXPontoControle
Extrator para a dimensão Ponto Controle (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPontoControle(aParam)
return // BIXWithoutConcept(aParam,"HGS")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXClasDespesa
Extrator para a dimensão Classificação Despesa   (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXClasDespesa(aParam)
return // BIXWithoutConcept(aParam,"HGO")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXTrechoControle
Extrator para a dimensão Trecho Controle (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTrechoControle(aParam)
return // BIXWithoutConcept(aParam,"HGT")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXExpLeadTime
Extrator para a fato Exportação - Lead Time  (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXExpLeadTime(aParam)
return // BIXWithoutConcept(aParam,"HQ4")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXCriticidade
Extrator para a dimensão Criticidade (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXCriticidade(aParam)
return // BIXWithoutConcept(aParam,"HGF")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXNatCompra
Extrator para a dimensão Natureza Compra (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXNatCompra(aParam)
return // BIXWithoutConcept(aParam,"HQH")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXTipoEvento
Extrator para a dimensão Tipo Evento (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTipoEvento(aParam)
return // BIXWithoutConcept(aParam,"HQN")  

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXTreTC
Extrator para a fato Treinamentos por Tipo de Custo (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   10/09/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTreTC(aParam)
return // BIXWithoutConcept(aParam,"HQV")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXInadimplencia 
Extrator para a fato Inadimplencia (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXInadimplencia(aParam)
return // BIXWithoutConcept(aParam,"HHE")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXMatricula 
Extrator para a fato Matriculas (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXMatricula(aParam)
return // BIXWithoutConcept(aParam,"HHF")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXTurmaProf  
Extrator para a fato Turmas e Professores (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTurmaProf(aParam)
return // BIXWithoutConcept(aParam,"HHG")


//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXAluno  
Extrator para a Dimensão Aluno (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXAluno(aParam)
return // BIXWithoutConcept(aParam,"HH0")  

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXCampus  
Extrator para a Dimensão Campus (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXCampus(aParam)
return // BIXWithoutConcept(aParam,"HH4")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXCEduc  
Extrator para a Dimensão Curso Educacional (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXCEduc(aParam)
return // BIXWithoutConcept(aParam,"HH5")   

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXDisciplina  
Extrator para a Dimensão Disciplina (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXDisciplina(aParam)
return // BIXWithoutConcept(aParam,"HH7")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXGrdCurricular  
Extrator para a Dimensão Grade Curricular (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXGrdCurricular(aParam)
return // BIXWithoutConcept(aParam,"HH8")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXHabilitacao  
Extrator para a Dimensão Habilitação (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team
@version P11 
@since   01/08/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXHabilitacao(aParam)
return // BIXWithoutConcept(aParam,"HHV")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXInstEnsino  
Extrator para a Dimensão Instituição de Ensino (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXInstEnsino(aParam)
return // BIXWithoutConcept(aParam,"HHI")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXNvlEnsino  
Extrator para a Dimensão Nivel de Ensino (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXNvlEnsino(aParam)
return // BIXWithoutConcept(aParam,"HH2")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXPerLetivo  
Extrator para a Dimensão Período Letivo (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXPerLetivo(aParam)
return // BIXWithoutConcept(aParam,"HH6")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXProfessor  
Extrator para a Dimensão Professor (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXProfessor(aParam)
return // BIXWithoutConcept(aParam,"HH3")     

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXServico
Extrator para a Dimensão Serviço (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXServico(aParam)
return // BIXWithoutConcept(aParam,"HHD")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXSitMatricula  
Extrator para a Dimensão Situação Matricula (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXSitMatricula(aParam)
return // BIXWithoutConcept(aParam,"HHH")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXTitulacao  
Extrator para a Dimensão Titulação (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTitulacao(aParam)
return // BIXWithoutConcept(aParam,"HH9")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXTAula  
Extrator para a Dimensão Turno de Aula (Inexistente no Protheus)
registro vazio para a sinalização da inexistência do conceito no Microsiga Protheus.

@author  BI Team ~ Felipe Lopes
@version P11 
@since   20/02/2013
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utildizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Static Function  BIXTAula(aParam)
return //BIXWithoutConcept(aParam,"HHC")

//-------------------------------------------------------------------
// O modelo de criação das entidades sem conceito foi alterado, e com 
// isso não é necessário criar uma função específica para cada entidade.
// A execução das entidades sem conceito é feita diretamente pelo
// motor, a partir das informações passadas pelas funções de modelagem.
// Com isto, este fonte não deve receber alterações.
//-------------------------------------------------------------------
