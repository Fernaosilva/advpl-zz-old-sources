#include "BIXDefs.ch"
#include "bixwithoutconcept.ch"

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
function BIXTipoRequisicao(aParam)

return BIXWithoutConcept(aParam,"HQD")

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
function BIXPrestadorServico(aParam)

return BIXWithoutConcept(aParam,"HQQ")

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
function BIXTpCustoTreinamento(aParam)

return BIXWithoutConcept(aParam,"HQS")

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
function BIXMotTreinamento(aParam)

return BIXWithoutConcept(aParam,"HQR")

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
function BIXBolsaEstudo(aParam)

return BIXWithoutConcept(aParam,"HQA")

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
function BIXLocalidade(aParam)

return BIXWithoutConcept(aParam,"HQO")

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
function BIXULotacao(aParam)

return BIXWithoutConcept(aParam,"HQT")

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
function BIXPlanLotacao(aParam)

return BIXWithoutConcept(aParam,"HQP")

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
function BIXPlanoCentroCusto(aParam)

return BIXWithoutConcept(aParam,"HKF")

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
function BIXGrpMaquina(aParam)

return BIXWithoutConcept(aParam,"HJY")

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
function BIXTipoMotivo(aParam)

return BIXWithoutConcept(aParam,"HG7")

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
function BIXProduto(aParam)
	
return BIXWithoutConcept(aParam,"HJ3")	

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
function BIXPlanoContas(aParam)

return BIXWithoutConcept(aParam,"HK5")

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
function BIXGGFPrevisto(aParam)

return BIXWithoutConcept(aParam,"HLT")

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
function BIXGGFCarteira(aParam)

return BIXWithoutConcept(aParam,"HLW")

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
function BIXGGFRealizado(aParam)

return BIXWithoutConcept(aParam,"HKY")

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
function BIXPlanejador(aParam)

return BIXWithoutConcept(aParam,"HJX") 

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
function BIXNivelHierarquico(aParam)

return BIXWithoutConcept(aParam,"HG5")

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
function BIXReferencia(aParam)

return BIXWithoutConcept(aParam,"HJH") 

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
function BIXTpMaoObra(aParam)

return BIXWithoutConcept(aParam,"HGH")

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
function BIXLinProducao(aParam)

return BIXWithoutConcept(aParam,"HGG") 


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
function BIXProjeto(aParam)

return BIXWithoutConcept(aParam,"HQ9")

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
function BIXCenContabil(aParam)

return BIXWithoutConcept(aParam,"HGY")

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
function BIXCenOrcam(aParam)

return BIXWithoutConcept(aParam,"HGZ")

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
function BIXUnOrcam(aParam)

return BIXWithoutConcept(aParam,"HQ1")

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
function BIXSequenciaOrcam(aParam)

return BIXWithoutConcept(aParam,"HQ6")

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
function BIXVersaoOrcam(aParam)

return BIXWithoutConcept(aParam,"HQ7") 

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
function BIXImpAcompanhamento(aParam)

return BIXWithoutConcept(aParam,"HQK")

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
function BIXCanalVenda(aParam)

return BIXWithoutConcept(aParam,"HGA")

//-------------------------------------------------------------------
/*/{Protheus.doc}  BIXRota
Extrator para a dimensão Rota (Inexistente no Protheus)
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
function BIXRota(aParam)

return BIXWithoutConcept(aParam,"HGI")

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
function BIXItinerario(aParam)

return BIXWithoutConcept(aParam,"HGQ")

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
function BIXPontoControle(aParam)

return BIXWithoutConcept(aParam,"HGS")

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
function BIXClasDespesa(aParam)

return BIXWithoutConcept(aParam,"HGO")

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
function BIXTrechoControle(aParam)

return BIXWithoutConcept(aParam,"HGT")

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
function BIXExpLeadTime(aParam)

return BIXWithoutConcept(aParam,"HQ4")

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
function BIXCriticidade(aParam)

return BIXWithoutConcept(aParam,"HGF")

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
function BIXNatCompra(aParam)

return BIXWithoutConcept(aParam,"HQH")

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
function BIXTipoEvento(aParam)

return BIXWithoutConcept(aParam,"HQN")  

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
function BIXTreTC(aParam)

return BIXWithoutConcept(aParam,"HQV")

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
function BIXInadimplencia(aParam)

return BIXWithoutConcept(aParam,"HHE")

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
function BIXMatricula(aParam)

return BIXWithoutConcept(aParam,"HHF")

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
function BIXTurmaProf(aParam)

return BIXWithoutConcept(aParam,"HHG")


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
function BIXAluno(aParam)

return BIXWithoutConcept(aParam,"HH0")  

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
function BIXCampus(aParam)

return BIXWithoutConcept(aParam,"HH4")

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
function BIXCEduc(aParam)

return BIXWithoutConcept(aParam,"HH5")   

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
function BIXDisciplina(aParam)

return BIXWithoutConcept(aParam,"HH7")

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
function BIXGrdCurricular(aParam)

return BIXWithoutConcept(aParam,"HH8")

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
function BIXHabilitacao(aParam)

return BIXWithoutConcept(aParam,"HHV")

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
function BIXInstEnsino(aParam)

return BIXWithoutConcept(aParam,"HHI")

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
function BIXNvlEnsino(aParam)

return BIXWithoutConcept(aParam,"HH2")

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
function BIXPerLetivo(aParam)

return BIXWithoutConcept(aParam,"HH6")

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
function BIXProfessor(aParam)

return BIXWithoutConcept(aParam,"HH3")     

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
function BIXServico(aParam)

return BIXWithoutConcept(aParam,"HHD")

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
function BIXSitMatricula(aParam)

return BIXWithoutConcept(aParam,"HHH")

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
function BIXTitulacao(aParam)

return BIXWithoutConcept(aParam,"HH9")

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
function BIXTAula(aParam)

return BIXWithoutConcept(aParam,"HHC")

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
	method BIXADVPL()
	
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
	SysOut("BIXWithoutConcept", cDestAlias + "" + STR0001) 					// - Sem conceito na linha Protheus
	BIXSetLog( EVENT_RUNNING, cDestAlias,,,,, cDestAlias + "" + STR0001 ) // - Sem conceito na linha Protheus  
	 
	::BIXProcess(aClone(aParam), nil, cDestAlias, .T.)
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