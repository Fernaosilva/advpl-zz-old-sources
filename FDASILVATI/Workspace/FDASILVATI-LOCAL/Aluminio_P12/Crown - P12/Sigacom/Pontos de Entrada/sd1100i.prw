#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SD1100I  ³ Autor ³ Nilza                 ³ Data ³ 25.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que atualiza o arq. de divergencias SZD.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCOM                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nilza       ³21.05.99³ Retirado todo o tratamento referente  esta      ³±±
±±³            ³        ³ no parametro MV_ETQDEV e foi gravado pelo       ³±±
±±³            ³        ³ petr29. Somente quando for devolucao.           ³±±
±±³Nilza       ³18.06.99³ Incluido a gravacao dos campos F2_NFCONHE       ³±±
±±³            ³        ³ e F2_DTCONHE quando for tes de frete.           ³±±
±±³Serafini    ³30/07/99³ Na CRW ja tinha o arquivo SZ1, mudei para SZD   ³±±
±±³Luis I.     ³19/08/99³Inclusao campo zd_crwcp/c7_crwcp - Corporativo/  ³±±
±±³            ³        ³Planta - CRW                                     ³±±
±±³Serafini    ³25/08/99³ Gera RM no local 06 se TES=096 (transferencia   ³±±
±±³            ³        ³ para galpao) Especifico Crown Cabreuva          ³±±
±±³A.Marion    ³27/12/99³ Alterado para gravar o campo ZD_ITEMNF          ³±±
±±³A.Marion    ³04/05/00³ Alterado para gravar o campo ZD_VALOR           ³±±
±±³A.Marion    ³11/05/00³ Alterado para gravar o campo ZD_SOLICIT         ³±±
±±³A.Marion    ³11/10/00³ Rotina de inspecao de materiais criticos.       ³±±
±±³A.Marion    ³10/11/00³ Divergencia Condicao pagamento.                 ³±±
±±³A.Marion    ³22/01/03³ Tratamento qtd.entregue.                        ³±±
±±³KBugov      ³27/09/05³ Divergencia x Contrato de Parceria              ³±±
±±³Cristiane   ³09/02/06³ Linha 596-colocando para Total e nao quantidade ³±±
±±³Felipe      ³13/02/06³ Validacao do fornecedor da NF com fornecedor do ³±±
±±³			   ³        ³ PC, na rotina GrPedFrete()					  ³±±
±±³Marcos Cesar³16/02/06³ Gravar prefixo do titulo a pagar pelo parametro ³±±
±±³            |        | MV_2DUPREF na serie do ZD_SERIE                 ³±±
±±³Felipe	   ³10/03/06³ Tratamento para gerar OP automatica 005 atraves ³±±
±±³			   ³	    ³ do campo F4_CRWGEOP e nao mais pelo             ³±±
±±³			   ³	    ³ parametro MV_CRWTEOP.     					  ³±±
±±³Marion	   ³14/06/06³ Divergencia em Cond. Pagamento -> d1_item com   ³±±
±±³			   ³	    ³ 4 digitos.                					  ³±±
±±³Katia Bugov ³27/10/06³ Melhoria para gravar NCM/IPI      			  ³±±
±±³			   ³	    ³ atualizando cadastro de produto.                ³±±
±±³Katia Bugov ³13/12/06³ Solicitado para gerar divergencia considerando  ³±±
±±³			   ³	    ³ a data de digitacao e nao data de emissao NF.   ³±±
±±³Luiz Cesar  ³11/01/07³ Desabilitar aviso de material critico.          ³±±
±±³Alberto     ³17/08/07³ Inibida a gravacao do campo ZD_TIPO             ³±±
±±³Cristiane   ³11/10/07³ Alterar a descricao do produto do CIAP          ³±±
±±³Valdir      ³23/01/08³ Tratamento Deposito Fechado                     ³±±
±±³Alberto     ³16/09/08³ Alteracao no tratamento de divergencia para     ³±±
±±³			   ³	    ³ moedas em dolar. O sistema passou a considerar  ³±±
±±³			   ³	    ³ os campos padrao.                               ³±±
±±³Alberto     ³17/09/08³ Considerar o campo SC3->CRWDATL (data limite)   ³±±
±±³			   ³	    ³ para verificar se a nota deve gerar divergencia ³±±
±±³			   ³	    ³ de data do contrato.                            ³±±
±±³Luiz Cesar  ³29/01/09³ Gravar comprador nas divergencias               ³±±
±±³Luiz Cesar  ³21/09/09³ Substituir funcao Aviso por Alert ao Gerar OP   ³±±
±±³Luiz Cesar  ³30/03/10³ Projeto Importacao de latas                     ³±±
±±³Luiz Cesar  ³19/05/10³ Retirada restricao de PA para as importacoes    ³±±
±±³Allan Bonfim³18/06/10³ Gravar o valor - Diverg. 8 e 2 - Chamado 195853 ³±±
±±³J.Francisco ³20/01/11³ Gravar o data digitacao para Divergencia        ³±±
±±³			   ³	    ³ Igual a ZD_Diverg = 1 a 8        Chamado 201750 ³±±
±±³Michele     ³01/07/11³ ALTERACAO NO TRATAMENTO DA GRAVACAO DA DATABASE ³±±
±±³	           ³	    ³ NA TABELA SZD, PARA ZD_DTVENC  Chamado  214687  ³±±
±±³Alberto     ³28/07/11³ Chamada da funcao EST18I() para geracao de mov. ³±±
±±³			   ³	    ³ na tabela PBW-Movimento material embalagem.     ³±±
±±³			   ³	    ³ Chamado 213421 Projeto A016/08-Controle Mat.    ³±±
±±³			   ³	    ³ de Embalagem.                                   ³±±
±±³Luis Alberto³28/07/11³Projeto Controle Material Embalagem.             ³±±
±±³            ³        ³Chamado 213.421. Inclusao do parameto            ³±±
±±³            ³        ³CE_FLAGME para controlar se a filial vai         ³±±
±±³            ³        ³utilizar o novo procedimento de controle de      ³±±
±±³            ³        ³material de embalagem. Essa solicitacao foi      ³±±
±±³            ³        ³feita para que o projeto seja implantado         ³±±
±±³            ³        ³primeiro em Cabreuva e depois em Ponta Grossa    ³±±
±±³            ³        ³e Aruma.                                         ³±±
±±³Michele Silv³13/01/12³Correção referente a chamado 226990. Não permitir³±±
±±³            ³        ³vincular pedidos de frete bloqueados.            ³±±
±±³Michele Silv³09/02/12³Desvincular a atualiação de NCM pela entrada     ³±±
±±³            ³        ³da Nota Fiscal (MATA103)- Chamado 228200         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³10/10/12³Atualizar o campo F9_ITEMNF2 na inclusao da nota.³±±
±±³            ³        ³Chamado 206.519-Projeto SPED FISCAL              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/11/12³Projeto A017/12 - Mudanca na geracao de divergen.³±±
±±³            ³Chamado ³tipo 8 (Cond Pag) que passa ser gerada se o usuar³±±
±±³            ³258041  ³io diminuiu a data de vencimento na entrada da NF³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³19/03/13³Chamado 266146 - Ajuste da tela quando eh entrada³±±
±±³            ³		³de conhecimento de frete utilizando a biblioteca ³±±
±±³            ³		³Protheus.ch									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³25/03/13³Chamado 266567 - Gerar divergencia tipo 8 para NF³±±
±±³            ³  		³de conhecimento de frete.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³28/03/13³ PROJETO ARUMA TERESINA - CHAMADO 265299         ³±±
±±³            ³		³Ajuste do tamanho do nome das variaveis que sal- ³±±
±±³            ³		³vam as areas pois nao estavam reposicionando     ³±±
±±³            ³		³corretamente								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Claudio MRC ³17/04/13³Incluso carga no novo campo ZD_A_RSPNF           ³±±
±±³            ³		³Chamado 267889									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³17/04/13³Chamado 268517 - Ajuste na gravacao do campo com-³±±
±±³            ³		³prador qdo a divergencia for sem PC (tipo 8)     ³±±
±±³            ³        ³Chamado 268648 - Ajuste na gravacao do campo va- ³±±
±±³            ³		³lor qdo a divergencia for por cond pagto (tipo 8)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³18/04/13³Incluso tratamento para executar a chamada do    ³±±
±±³            ³		³pedido de compra quando o ct-e for gerado pelo   ³±±
±±³            ³		³Totvs Colaboracao. Chamado 259985                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³21/05/13³Chamado 270761 - Ajuste na gravacao do campo va- ³±±
±±³            ³		³lor qdo a divergencia for do tipo 7 (data)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³07/07/13³PROJETO A009/13 SEA - Chamado 275364   		  ³±±
±±³            ³		³ Grava o grupo de aprovacao no SZD				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³12/07/13³Chamado 270743 -Projeto EFD PISCOFINS            ³±±
±±³            ³		³Gravar o valor majorado da COFINS para importacoes±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³11/04/14³Chamado 294626 - Desconsiderar a Quantidade      ³±±
±±³            ³		³Entregue do campo Customizado C7_QENTREG.         ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³06/06/14³Chamado 296131. Otimização do fluxo de divergencia±±
±±³            ³		³Problema encontrado durante os testes, nao gera  ³±±
±±³            ³		³divergencia de quantidade.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³24/06/14³Pedidos com Condicao de Pagamento diferente      ³±±
±±³            ³        ³Chamado: 299432                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³01/07/14³Chamado 300065. Correção do problema de geracao de±±
±±³            ³		³divergencia de quantidade pois estava gerando SZD³±±
±±³            ³		³onde o D1_QUANT = SALDO do pedido de compra      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³07/07/14³Inclui o Campo de descricao que vem do pedido de ³±±
±±³            ³        ³compra Chamado: 300082                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes³18/08/14³Inclui no Campo Moeda do pedido de compra  os  ³±±
±±³            ³        ³ dados da Moeda do PC  Chamado: 294070.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³16/10/14³nao gera divergencia para nota tipo C, CH: 306999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³16/10/14³ correcao do tipo de nota que nao gera           ³±±
±±³            ³        ³ divergencia   CH:                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³21/11/14³Chamado 279402 -Projeto SIGAGFE                  ³±±
±±³            ³		³Gravar o centro de custo qdo se tratar de um     ³±±
±±³            ³		³CTe gerado pelo SIGAGFE                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³21/11/14³Chamado 279402 -Projeto SIGAGFE                  ³±±
±±³            ³		³Nao executar getgrpap qdo estiver sendo chamado  ³±±
±±³            ³	    ³SIGAGFE.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³21/11/14³Chamado 279402 -Projeto SIGAGFE                  ³±±
±±³            ³	    ³Incluida divergencia para cte gerado pelo        ³±±
±±³            ³	    ³SIGAGFE e que tenha sido aprovado manualmente    ³±±
±±³            ³	    ³no SIGAGFE.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³06/02/15³Chamado 314711. Para divergencia de conhecimento ³±±
±±³            ³        ³de frete o grupo de aprovação será do pedido de  ³±±
±±³            ³        ³compra do item frete e nao do produto da NF do   ³±±
±±³            ³        ³conhecimento de frete.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³20/03/15³ VINCULA MESMO COM PEDIDO ENCERRADO E GERA       ³±±
±±³            ³        ³ DIVERGENCIA, CH:  317556                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³25/08/15³Chamado 328604. Correção do Grupo de aprovação p/³±±
±±³            ³        ³divergencia "9" qdo a NF tem pedido de compra.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³28/08/15³Chamado 330039. Correção na divergencia qdo é    ³±±
±±³            ³        ³CT-e pelo GFE.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³01/10/15³Chamado 329077 - Gera divergencia caso emissao da³±±
±±³            ³		³NF seja anterior a emissao do PC/AE       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³14/10/15³Chamado 329077 - Nao gerar divergencia A se a es-³±±
±±³            ³		³pecie da NF for CT (conhecimento de transporte)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³04/01/16³ NAO GERA DIVERGENCIA QUANDO FOR NOTA DE         ³±±
±±³            ³        ³ COMPLEMENTO GERADA PELO SIGAEIC, CH: 338300     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Luiz Cesar  ³23/02/16³ Criar nova opção de Geração de Ordem de Produção³±±
±±³            ³        ³ através da TM 017 CH: 341902                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Bruno Silva ³03/08/16³351663³ Alterado para as Div 8,9 e A gerarem um   ±±
±±³            ³		³      ³ item de divergencia por nota e nao por    ±±
±±³            ³		³      ³ item                                      ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³09/08/16³ Retira a soma do valor de cofins majorada no    ³±±
±±³            ³        ³ custo da nota, CH: 344164                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³28/11/16³ Nao repetir divergencia por quantidade ch 355513³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EDUARDO TOTV³06/01/17³359059 ³ATUALIZAÇÃO DE STATUS NA TABELA SDS      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³31/01/17³ Ajuste divergencia 359826                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³11/04/17³362640 ³Alteracao da data de emissao para data   ³±±
±±³            ³        ³       ³de aprovacao de pedido em nivel 2        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Amanda Silva³16/11/17³371530 ³Inclusao Conta Contabil SD1              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SD1100I()

Local _nJ := 0

SetPrvt("CCRWPED,CCRWITEM,CCRWALIAS,NCRWORDER,NCRWRECNO,_nOrdSE4")
SetPrvt("_nRecSE4,_nOrdSC7,_nRecSC7,_nOrdSC1,_nRecSC1,_nOrdSD1,_cContaPrd")
SetPrvt("_nRecSD1,AREAANTE,LPRIM,CRWGERADIV,CCRWSOLICIT,CCRWDIASPC")
SetPrvt("CCRWDIASNF,CCRWSTR,CTESNDIV,CCRWPAR,CCRWXXX,STATUS")
SetPrvt("NOPC,NCRWDIF,NCRWOPC,NCRWPERC,TOTALDP,NREG")
SetPrvt("NCRWI,CTESFRETE,CNFSAIDA,CCRWP01,CCRWP02,CCRWP03")
SetPrvt("CCRWP04,CCRWMOT,CCRWRESP,CCRWLOTE,_nRecSA2,_nOrdSA2")

_cGrpApr := ""
cCRWPed  := SPACE(06)
cCRWItem := SPACE(04)
cCRWAlias := Alias()
nCRWOrder := IndexOrd()
//nCRWRecno := Recno()

DbSelectArea("SE4")
_nOrdSE4 := SE4->(IndexOrd())
_nRecSE4 := SE4->(Recno())

DbSelectArea("SA2")
_nOrdSA2 := SA2->(IndexOrd())
_nRecSA2 := SA2->(Recno())

DbSelectArea("SC7")
_nOrdSC7 := SC7->(IndexOrd())
_nRecSC7 := SC7->(Recno())

DbSelectArea("SC1")
_nOrdSC1 := SC1->(IndexOrd())
_nRecSC1 := SC1->(Recno())

DbSelectArea("SD1")
_nOrdSD1 := SD1->(IndexOrd())
_nRecSD1 := SD1->(Recno())
AreaAnte := Alias()

lPrim    := .t.
CRWgeradiv := .T.
cCRWSolicit := ""
cCRWDiasPC  := ""
cCRWDiasNF  := ""
cCRWStr := "0123456789"
cTESndiv := GETMV("MV_TESNDIV")
cCRWPAR  := " "
_aTabDiv := {}
_cFlagME  := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)

//Felipe - 09/11/2012 - Flag de geracao de divergencia - Se usuario diminuiu a data de vencimento do titulo na aba impostos a variavel vem como .T.
Default _lDiminuiuDtVenc := .F.
Default _aParcANFe := {}

// ricardo lima - 24/06/14
Default _lDifCondVenc := .F.


//PROJETO: TOTVS COLABORCAÇÃO
//CHAMADO: 359059
//USUARIO: EDUARDO HUBSCH (TOTVS SP)
//DESCRIC: ATUALIZAÇÃO DE STATUS NA TABELA SDS
//FSW - ATUALIZAÇÃO DE STATUS NA TABELA SDS
U_F0100305()


DbSelectArea("SX5")
DbSeek( xFilial("SX5")+GetMv("MV_TABDIV"))
While xFilial("SX5")+GetMv("MV_TABDIV") == X5_FILIAL+X5_TABELA
	AADD(_aTabDiv, {Alltrim(X5_CHAVE),Alltrim(X5_DESCRI)} )
	DbSkip()
Enddo

dbSelectArea("SD1")
dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA)

DbSelectArea("SC7")
DbSetOrder(1)
If DbSeek(xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC) .AND. !Empty(SD1->D1_PEDIDO)
	_cGrpApr := SC7->C7_APROV
	If SC7->C7_TIPO == 1
		DbSelectArea("SC1")
		DbSetOrder(1)
		If DbSeek(xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC)
			cCRWSolicit := Alltrim(UsrRetName(SC1->C1_USER)) //cCRWSolicit := SC1->C1_SOLICIT
		Endif
	ElseIf SC7->C7_TIPO == 2
		DbSelectArea("SC3")
		DbSetOrder(1)
		If DbSeek(xFilial("SC3") + SC7->C7_NUMSC + SC7->C7_ITEMSC)
			cCRWSolicit := Alltrim(UsrRetName(SC3->C3_USER)) //cCRWSolicit := SC7->C7_CRWSOLI
		Endif
	Endif
Else
	cCRWSolicit := Alltrim(cUserName)
Endif

dbSelectArea("SF4")
dbSeek(xFilial()+SD1->D1_TES)
_cGerOp := F4_CRWGEOP  // *** Felipe em 10/03/06
// Ricardo Lima - 16/10/2014
If SF4->F4_DUPLIC == 'S' .and. !SD1->D1_TIPO $ "D|B"

	If SD1->D1_TES $ cTESndiv // trata TES que nao geram divergencias
		ccrwxxx := ""
	Else

		If Empty(SD1->D1_PEDIDO)

			IF ALLTRIM(FUNNAME()) $ "MATA116/COMXCOL" //Alberto-18/04/13-Executar quando for chamado pelo Totvs Colaboracao
				Status := .T.
				If RecLock("SD1",.F.)
					SD1->D1_DIVERG := ""
					SD1->(MsUnlock())
				Endif

				//Felipe - 19/03/13 - Substituicao dos comandos de tela conforme include Protheus.CH
				DEFINE MSDIALOG oDlg2 Title "PEDIDO DE COMPRA" from 00,00 TO 200,250 pixel
				@ 022,010 Say "Pedido de Compra..: " Size 50,07 Of oDlg2 Pixel
				@ 022,070 Msget cCRWPed F3("SC7") Size 20,07 of oDlg2 Pixel //VALID MONTAF3()
				@ 042,010 Say "Item..............: " Size 50,07 Of oDlg2 pixel
				@ 042,070 Msget cCRWItem Size 50,07 Of oDlg2 pixel
				DEFINE SBUTTON FROM 065,090 TYPE 1 ACTION GrPedFrete() ENABLE OF oDlg2
				ACTIVATE MSDIALOG oDlg2 CENTER

			Endif

			If CRWgeradiv .AND. !ALLTRIM(FUNNAME()) $ "GFEA065/GFEA066/GFEA118"  //Alberto - 21/11/14-Projeto GFE- Nao executar se estiver sendo chamado pelo SIGAGFE pois nao existe pedido de compra no GFE
				//******** 5a. Posicao - Sem Pedido de Compra
				If Empty(SD1->D1_PEDIDO) .or. SD1->D1_PEDIDO=='000000' .and. SD1->D1_CONHEC = ' ' // RICARDO LIMA - 04/01/16
					RecLock("SD1",.f.)
					Replace D1_DIVERG with Left(D1_DIVERG,4)+"S"
					SD1->(MsUnlock())
					RecLock("SZD",.t.)
					Replace ZD_FILIAL  with xFilial()
					Replace ZD_NUM     with SD1->D1_DOC
					Replace ZD_SERIE   with SD1->D1_SERIE
					Replace ZD_FORNECE with SD1->D1_FORNECE
					Replace ZD_LOJA    with SD1->D1_LOJA
					Replace ZD_NREDUZ  with SA2->A2_NOME
					Replace ZD_DIVERG  with "5"
					Replace ZD_TES     with SD1->D1_TES
					Replace ZD_PEDIDO  with SD1->D1_PEDIDO
					Replace ZD_ITEMPC  with SD1->D1_ITEMPC
					Replace ZD_PRODUTO with SD1->D1_COD
					Replace ZD_DESCRI  WITH SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
					Replace ZD_CRWCP   with SC7->C7_CRWCP   && Luis I.   19/08/99
					Replace ZD_ITEMNF  with SD1->D1_ITEM    && A. Marion 27/12/99
					Replace ZD_VALOR   with SD1->D1_TOTAL   && A. Marion 04/05/00
					Replace ZD_SOLICIT with cCRWSolicit     && A. Marion 11/05/00
					Replace SZD->ZD_DTVENC  with SD1->D1_DTDIGIT   //J.Francisco - 20/01/11
					//Felipe - 17/04/13 - Nao grava o comprador pois nao tem PC
					//Replace ZD_COMPRAD with SC7->C7_COMPRAD  // Luiz Cesar - 29/01/2009 - Acrescimo do Comprador
					Replace ZD_COMPRAD with ""
					Replace ZD_A_RSPNF with SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
					Replace ZD_A_GAPR  with U_GetGrpAp(SD1->D1_PARNUM,SD1->D1_CC,SD1->D1_COD) //Felipe - 07/07/13 - Grupo de Aprovacao
					SZD->(MsUnlock())
				Endif

			Endif

			//******** 8a. Posicao - Condicao de Pagamento
			// Felipe em 09/11/12 - Divergencia por condicao de pagamento eh considerada se o usuario diminuir a data de vencimento do titulo na aba duplicatas
			If _lDiminuiuDtVenc

				//Atualiza campo no SD1
				RecLock("SD1",.f.)
				SD1->D1_DIVERG := Left(SD1->D1_DIVERG,7)+"S"
				SD1->(MsUnlock())

				For _nJ:=1 To Len(_aParcANFe)

					//Cria registro na tabela de divergencia
					dbSelectArea("SZD")  //Bruno Silva ³03/08/16³ Chamado 351663
					dbSetOrder(5)  //Bruno Silva ³03/08/16³ Chamado 351663
					dbSeek(xFilial("SZD")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PEDIDO+"8") //Bruno Silva ³03/08/16³ Chamado 351663
					If !found()  //Bruno Silva ³03/08/16³ Chamado 351663
						RecLock("SZD",.T.)
						SZD->ZD_FILIAL  := SZD->(xFilial())
						SZD->ZD_NUM     := SD1->D1_DOC
						SZD->ZD_SERIE   := SD1->D1_SERIE
						SZD->ZD_ITEMNF  := SD1->D1_ITEM
						SZD->ZD_FORNECE := SD1->D1_FORNECE
						SZD->ZD_LOJA    := SD1->D1_LOJA
						SZD->ZD_NREDUZ  := SA2->A2_NOME
						SZD->ZD_DIVERG  := "8"
						SZD->ZD_TES     := SD1->D1_TES
						SZD->ZD_PEDIDO  := SD1->D1_PEDIDO
						SZD->ZD_ITEMPC  := SD1->D1_ITEMPC
						SZD->ZD_PRODUTO := SD1->D1_COD
						SZD->ZD_DESCRI  := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
						SZD->ZD_CRWCP   := SC7->C7_CRWCP
						SZD->ZD_ITEMNF  := SD1->D1_ITEM
						SZD->ZD_SOLICIT := cCRWSolicit
			    		SZD->ZD_DTVENC  := SD1->D1_DTDIGIT
						//Felipe - 17/04/13 - Como a divergencia eh por condicao de pagamento grava com valor 0 para nao baixar a alcado do aprovador
						//SZD->ZD_VALOR := SD1->D1_TOTAL
						SZD->ZD_VALOR   := 0
						SZD->ZD_COMPRAD := SC7->C7_COMPRAD
						SZD->ZD_PARCELA := _aParcANFe[_nJ]
						SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
						SZD->ZD_A_GAPR  := U_GetGrpAp(SD1->D1_PARNUM,SD1->D1_CC,SD1->D1_COD) //Felipe - 07/07/13 - Grupo de Aprovacao
						SZD->(MsUnlock())
					EndIf

				Next

				//Limpa o array para nao duplicar os registros no SZD em casos de NF com mais de 1 item
				_aParcANFe := {}

			Endif

			//******** 9a. Posicao - Pedidos com Condicao de Pagamento diferente
			// Ricardo Lima - 24/06/14
			if _lDifCondVenc = .T.

				//Atualiza campo no SD1
				RecLock("SD1",.f.)
				SD1->D1_DIVERG := Left(SD1->D1_DIVERG,8)+"S"
				SD1->(MsUnlock())

				//Cria registro na tabela de divergencia
				dbSelectArea("SZD") //Bruno Silva ³03/08/16³ Chamado 351663
				dbSetOrder(5) //Bruno Silva ³03/08/16³ Chamado 351663
				dbSeek(xFilial("SZD")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PEDIDO+"9")   //Bruno Silva ³03/08/16³ Chamado 351663
				If !found() //Bruno Silva ³03/08/16³ Chamado 351663
					RecLock("SZD",.T.)
					 SZD->ZD_FILIAL  := SZD->(xFilial())
					 SZD->ZD_NUM     := SD1->D1_DOC
					 SZD->ZD_SERIE   := SD1->D1_SERIE
					 SZD->ZD_ITEMNF  := SD1->D1_ITEM
					 SZD->ZD_FORNECE := SD1->D1_FORNECE
					 SZD->ZD_LOJA    := SD1->D1_LOJA
					 SZD->ZD_NREDUZ  := SA2->A2_NOME
					 SZD->ZD_DIVERG  := "9"
					 SZD->ZD_TES     := SD1->D1_TES
					 SZD->ZD_PEDIDO  := SD1->D1_PEDIDO
					 SZD->ZD_ITEMPC  := SD1->D1_ITEMPC
					 SZD->ZD_PRODUTO := SD1->D1_COD
					 SZD->ZD_DESCRI  := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
					 SZD->ZD_CRWCP   := SC7->C7_CRWCP
					 SZD->ZD_ITEMNF  := SD1->D1_ITEM
					 SZD->ZD_SOLICIT := cCRWSolicit
		    		 SZD->ZD_DTVENC  := SD1->D1_DTDIGIT
					 SZD->ZD_VALOR   := 0
					 SZD->ZD_COMPRAD := SC7->C7_COMPRAD
					 //SZD->ZD_PARCELA := _aParcANFe[_nJ]
					 SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
					 SZD->ZD_A_GAPR  := U_GetGrpAp(SD1->D1_PARNUM,SD1->D1_CC,SD1->D1_COD) //Felipe - 07/07/13 - Grupo de Aprovacao
					SZD->(MsUnlock())
				EndIf
			endif

			// RICARDO LIMA - 20/03/15
			//Alex Borges 03/07/2014 - Chamado 300065 - Buscar a quantidade entregue atraves da tabela SD1.
			IF CRWgeradiv .AND. !ALLTRIM(FUNNAME()) $ "GFEA065/GFEA066/GFEA118" .and. !Empty(SD1->D1_PEDIDO)
				If (Select("TRBD1") <> 0 )
		    		dbSelectArea ("TRBD1")
        			TRBD1->(dbCloseArea ())
	      		Endif

				_cQuery := "SELECT SUM(D1_TOTAL) QENTREG "
    	 		_cQuery += "  FROM " + RetSqlName("SD1")
   				_cQuery += " WHERE D1_FILIAL  = '"+xFilial("SD1")+"'
     			_cQuery += "   AND D1_PEDIDO  = '" + cCRWPed + "'
	     		_cQuery += "   AND D1_ITEMPC  = '" + cCRWItem +"'
    	 	  	_cQuery += "   AND R_E_C_N_O_ <> '"+cValToChar(SD1->(Recno()))+"' " // Ignora o registro da NF corrente.
        	    _cQuery += "   AND D_E_L_E_T_ <> '*' "
				_cQuery  := ChangeQuery(_cQuery)

		      	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBD1", .F., .F. )
		        nQtdEntreg := 0

	    	  	DbSelectArea("TRBD1")
	      		Do While !Eof()
					nQtdEntreg := TRBD1->QENTREG
					TRBD1->(dbSkip())
				EndDo

				// Saldo do Pedido de Compra
				nSaldoPC := SC7->C7_QUANT - nQtdEntreg

				//Verifica se a quantidade da Nota é maior que o saldo do Pedido de Compra.
				IF SD1->D1_QUANT > nSaldoPc
					nCRWDif := SD1->D1_TOTAL - (nSaldoPC)

                    // Luiz Cesar - chamado 359826 - 31/01/2017
                    If Select("TRBSZD") > 0
	                   TRBSZD->(dbCloseArea())
                    EndIf
                             
					_cEOL    := CHR(13)+CHR(10)
                    
					_cQuery := " SELECT * FROM " + RetSqlName("SZD") + " " +_cEol
					_cQuery += " WHERE D_E_L_E_T_ <> '*' " + _cEol
					_cQuery += "  AND ZD_FILIAL  = '" + xFilial("SZD") + "'" + _cEol
					_cQuery += "  AND ZD_PEDIDO  = '" + SD1->D1_PEDIDO  + "'" + _cEol
					_cQuery += "  AND ZD_PRODUTO = '" + SD1->D1_COD     + "'" + _cEol
					_cQuery += "  AND ZD_ITEMPC  = '" + SD1->D1_ITEMPC  + "'" + _cEol
					_cQuery += "  AND ZD_DIVERG  = '1' " + _cEol
 
                    _cQuery := ChangeQuery(_cQuery)
                    MemoWrite("\SYSTEM\QUERY\SD1100I.SQL",_cQuery)
                    dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBSZD",.T.,.T.)

                    TRBSZD->(dbGoTop())
                    IF TRBSZD->(eof())

                    // Luiz Cesar - chamado 359826 - 31/01/2017
                       dbSelectArea("SD1")
					   RecLock("SD1",.f.)
					   Replace D1_DIVERG with "S"+Right(D1_DIVERG,9)
					   SD1->(MsUnlock())
					   //Cria registro na tabela de divergencia
					   dbSelectArea("SZD")  // Luiz Cesar ³18/11/16³ Chamado 355513
					  // dbSetOrder(5)  //Luiz Cesar  ³18/11/16³ Chamado 355513
					  // if !dbSeek(xFilial("SZD")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PEDIDO+"1") //Luiz Cesar ³18/11/16³ Chamado 355513
					      RecLock("SZD",.t.)

					      Replace ZD_FILIAL  with xFilial("SZD")
					      Replace ZD_NUM     with SD1->D1_DOC
					      Replace ZD_SERIE   with SD1->D1_SERIE
					      Replace ZD_FORNECE with SD1->D1_FORNECE
					      Replace ZD_LOJA    with SD1->D1_LOJA
					      Replace ZD_NREDUZ  with SA2->A2_NOME
					      Replace ZD_DIVERG  with "1"
					      Replace ZD_TES     with SD1->D1_TES
					      Replace ZD_PEDIDO  with SD1->D1_PEDIDO
					      Replace ZD_ITEMPC  with SD1->D1_ITEMPC
					      Replace ZD_PRODUTO with SD1->D1_COD
					      Replace ZD_DESCRI  WITH SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
					      Replace ZD_CRWCP   with SC7->C7_CRWCP             && Luis I.   19/08/99
					      Replace ZD_ITEMNF  with SD1->D1_ITEM              && A. Marion 27/12/99
					      Replace ZD_VALOR   with SD1->D1_VUNIT             && A. Marion 04/05/00
					      Replace ZD_SOLICIT with cCRWSolicit               && A. Marion 11/05/00
					      Replace SZD->ZD_DTVENC with SD1->D1_DTDIGIT   //J.Francisco - 20/01/11
					      Replace ZD_COMPRAD with SC7->C7_COMPRAD
					      Replace ZD_A_RSPNF with SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
					      Replace ZD_A_GAPR  with U_GetGrpAp(SD1->D1_PARNUM,SD1->D1_CC,SD1->D1_COD) //Felipe - 07/07/13 - Grupo de Aprovacao
					      SZD->(MsUnlock())
					Endif
	                TRBSZD->(dbCloseArea())
				Endif
			ENDIF

		Else

			//******** 1a. Posicao - Quantidade
			//Alex Borges 03/07/2014 - Chamado 300065 - Buscar a quantidade entregue atraves da tabela SD1.
			If (Select("TRBD1") <> 0 )
	    		dbSelectArea ("TRBD1")
        		TRBD1->(dbCloseArea ())
	      	Endif

			_cQuery := "SELECT SUM(D1_QUANT) QENTREG "
     		_cQuery += "  FROM " + RetSqlName("SD1")
   			_cQuery += " WHERE D1_FILIAL  = '"+xFilial("SD1")+"'
     		_cQuery += "   AND D1_PEDIDO  = '"+SC7->C7_NUM+"'
     		_cQuery += "   AND D1_ITEMPC  = '"+SC7->C7_ITEM+"'
     	  	_cQuery += "   AND R_E_C_N_O_ <> '"+cValToChar(SD1->(Recno()))+"' " // Ignora o registro da NF corrente.
            _cQuery += "   AND D_E_L_E_T_ <> '*' "
			_cQuery  := ChangeQuery(_cQuery)

	      	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBD1", .F., .F. )
	        nQtdEntreg := 0

	      	DbSelectArea("TRBD1")
	      	Do While !Eof()
				nQtdEntreg := TRBD1->QENTREG
				TRBD1->(dbSkip())
			EndDo

			// Saldo do Pedido de Compra
			nSaldoPC := SC7->C7_QUANT - nQtdEntreg

			//Verifica se a quantidade da Nota é maior que o saldo do Pedido de Compra.
			IF SD1->D1_QUANT > nSaldoPc
				nCRWDif := SD1->D1_QUANT - (nSaldoPC)

				RecLock("SD1",.f.)
				Replace D1_DIVERG with "S"+Right(D1_DIVERG,9)
				SD1->(MsUnlock())
				RecLock("SZD",.t.)
				Replace ZD_FILIAL  with xFilial()
				Replace ZD_NUM     with SD1->D1_DOC
				Replace ZD_SERIE   with SD1->D1_SERIE
				Replace ZD_FORNECE with SD1->D1_FORNECE
				Replace ZD_LOJA    with SD1->D1_LOJA
				Replace ZD_NREDUZ  with SA2->A2_NOME
				Replace ZD_DIVERG  with "1"
				Replace ZD_TES     with SD1->D1_TES
				Replace ZD_PEDIDO  with SD1->D1_PEDIDO
				Replace ZD_ITEMPC  with SD1->D1_ITEMPC
				Replace ZD_PRODUTO with SD1->D1_COD
				Replace ZD_DESCRI  WITH SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
				Replace ZD_CRWCP   with SC7->C7_CRWCP             && Luis I.   19/08/99
				Replace ZD_ITEMNF  with SD1->D1_ITEM              && A. Marion 27/12/99
				Replace ZD_VALOR   with (nCRWDif * SD1->D1_VUNIT) && A. Marion 04/05/00
				Replace ZD_QTDENTT with nQtdEntreg + SD1->D1_QUANT // Ricardo Lima - 11/04/17
				Replace ZD_SOLICIT with cCRWSolicit               && A. Marion 11/05/00
				Replace SZD->ZD_DTVENC with SD1->D1_DTDIGIT   //J.Francisco - 20/01/11
				Replace ZD_COMPRAD with SC7->C7_COMPRAD
				Replace ZD_A_RSPNF with SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
				Replace ZD_A_GAPR  with _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
				SZD->(MsUnlock())
			Endif

			//******** 2a. Posicao - Preco Unitario
			If SC7->C7_TIPO == 1 // Katia 09/2005 - Divergencia Contrato x NF

				//Alberto - 16/09/2008 - Considerar os campos de moeda padrao
				If SC7->C7_MOEDA <> 1 // Se o pedido nao for em reais
					_nTaxaMoeda := RecMoeda(SD1->D1_EMISSAO-1,SC7->C7_MOEDA)
					_nUnitMoeda := SD1->D1_VUNIT /  _nTaxaMoeda
					If _nUnitMoeda > SC7->C7_PRECO
						nCRWDif := _nUnitMoeda - SC7->C7_PRECO
						nCRWPerc := ROUND((((_nUnitMoeda/SC7->C7_PRECO)-1)*100),2)
						If (ROUND((nCRWDif*SD1->D1_QUANT),2) > 150.00) .or. (nCRWPerc > 5.00)
							RecLock("SD1",.f.)
							Replace D1_DIVERG with Left(D1_DIVERG,1)+"S"
							SD1->(MsUnlock())
							RecLock("SZD",.t.)
							Replace ZD_FILIAL  with xFilial()
							Replace ZD_NUM     with SD1->D1_DOC
							Replace ZD_SERIE   with SD1->D1_SERIE
							Replace ZD_FORNECE with SD1->D1_FORNECE
							Replace ZD_LOJA    with SD1->D1_LOJA
							Replace ZD_NREDUZ  with SA2->A2_NOME
							Replace ZD_DIVERG  with "2"
							Replace ZD_TES     with SD1->D1_TES
							Replace ZD_PEDIDO  with SD1->D1_PEDIDO
							Replace ZD_ITEMPC  with SD1->D1_ITEMPC
							Replace ZD_PRODUTO with SD1->D1_COD
							Replace ZD_DESCRI  WITH SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
							Replace ZD_CRWCP   with SC7->C7_CRWCP                               && Luis I.   19/08/99
							Replace ZD_ITEMNF  with SD1->D1_ITEM                                && A. Marion 27/12/99
			    			Replace SZD->ZD_DTVENC with SD1->D1_DTDIGIT   //J.Francisco - 20/01/11
							If EMPTY (_nTaxaMoeda)
								Replace ZD_VALOR   with ((nCRWDif*SD1->D1_CRWCOTA) * SD1->D1_QUANT) && A. Marion 04/05/00
							Else
								Replace ZD_VALOR   with ((nCRWDif*_nTaxaMoeda) * SD1->D1_QUANT)
							EndIf
							//Adriano Guedes em 18/07/2014	chamado 294070
							Replace ZD_MOEDAPC with SC7->C7_MOEDA
							Replace ZD_SOLICIT with cCRWSolicit                                 && A. Marion 11/05/00
						    Replace ZD_COMPRAD with SC7->C7_COMPRAD					    // Luiz Cesar - 29/01/2009 - Acrescimo do Comprador
							Replace ZD_A_RSPNF with SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
							Replace ZD_A_GAPR  with _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
							SZD->(MsUnlock())
						Endif
					EndIf
				Else
					//Trata valor unitario maior que o PC
        		  	If SD1->D1_VUNIT > SC7->C7_PRECO
						nCRWDif := SD1->D1_VUNIT - SC7->C7_PRECO
				     	nCRWPerc := ROUND((((SD1->D1_VUNIT/SC7->C7_PRECO)-1)*100),2)
						If (ROUND(((nCRWDif*SD1->D1_QUANT)/SD1->D1_CRWCOTA),2) > 150.00) .or. (nCRWPerc > 5.00)
						    RecLock("SD1",.f.)
						    Replace D1_DIVERG with Left(D1_DIVERG,1)+"S"
						    SD1->(MsUnlock())
						    RecLock("SZD",.t.)
						    Replace ZD_FILIAL  with xFilial()
						    Replace ZD_NUM     with SD1->D1_DOC
						    Replace ZD_SERIE   with SD1->D1_SERIE
						    Replace ZD_FORNECE with SD1->D1_FORNECE
						    Replace ZD_LOJA    with SD1->D1_LOJA
					    	Replace ZD_NREDUZ  with SA2->A2_NOME
						    Replace ZD_DIVERG  with "2"
						    Replace ZD_TES     with SD1->D1_TES
						    Replace ZD_PEDIDO  with SD1->D1_PEDIDO
					    	Replace ZD_ITEMPC  with SD1->D1_ITEMPC
						    Replace ZD_PRODUTO with SD1->D1_COD
						    Replace ZD_DESCRI  WITH SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
						    Replace ZD_CRWCP   with SC7->C7_CRWCP             && Luis I.   19/08/99
						    Replace ZD_ITEMNF  with SD1->D1_ITEM              && A. Marion 27/12/99
					    	Replace ZD_VALOR   with (nCRWDif * SD1->D1_QUANT) && A. Marion 04/05/00
						    Replace ZD_SOLICIT with cCRWSolicit               && A. Marion 11/05/00
					    	Replace SZD->ZD_DTVENC with SD1->D1_DTDIGIT   //J.Francisco - 20/01/11
						    Replace ZD_COMPRAD with SC7->C7_COMPRAD 	  //Luiz Cesar - 29/01/2009 - Acrescimo do Comprador
							Replace ZD_A_RSPNF with SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
							Replace ZD_A_GAPR  with _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
						    SZD->(MsUnlock())
						Endif
					Endif
				Endif

			Else // Katia 09/2005 - Divergencia Contrato x NF

			   _nPerLim := 0
			   _dDataI  := ctod('  /  /  ')
			   _dDataF  := ctod('  /  /  ')
               _cArea := GetArea()

       	       DbSelectArea("SC3")
			   If DbSeek(xFilial("SC3")+sc7->c7_numsc+sc7->c7_itemsc)
			      _nPerLim := SC3->C3_CRWSALL  // Percentual limite de tolerancia
			      _dDataI  := SC3->C3_DATPRI
			      _dDataF  := SC3->C3_CRWDATL //Alberto - 17/09/08
			   Endif

			   RestArea(_cArea)

				//Alberto - 16/09/2008 - Considerar os campos de moeda padrao *
        	   	If SC7->C7_MOEDA <> 1 // Se o pedido nao for em reais
					_nTaxaMoeda := RecMoeda(SD1->D1_EMISSAO-1,SC7->C7_MOEDA)
                  	_nUnitMoeda := SD1->D1_VUNIT /  _nTaxaMoeda
					If _nUnitMoeda > SC7->C7_PRECO

						nCRWDif := _nUnitMoeda - SC7->C7_PRECO
						nCRWPerc := ROUND((((_nUnitMoeda/SC7->C7_PRECO)-1)*100),2)

						If nCRWPerc > _nPerLim
							RecLock("SD1",.f.)
							SD1->D1_DIVERG := Left(D1_DIVERG,1)+"S"
							SD1->(MsUnlock())
							RecLock("SZD",.t.)
							SZD->ZD_FILIAL := xFilial("SZD")
							SZD->ZD_NUM    := SD1->D1_DOC
							SZD->ZD_SERIE  := SD1->D1_SERIE
							SZD->ZD_FORNECE:= SD1->D1_FORNECE
							SZD->ZD_LOJA   := SD1->D1_LOJA
							SZD->ZD_NREDUZ := SA2->A2_NOME
							SZD->ZD_TES    := SD1->D1_TES
							SZD->ZD_DIVERG := Alltrim(_aTabDiv[2][1])
							SZD->ZD_PEDIDO := SD1->D1_PEDIDO
							SZD->ZD_ITEMPC := SD1->D1_ITEMPC
							SZD->ZD_PRODUTO:= SD1->D1_COD
							SZD->ZD_DESCRI := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
							SZD->ZD_CRWCP  := SC7->C7_CRWCP                               && Luis I.   19/08/99
							SZD->ZD_ITEMNF := SD1->D1_ITEM                                && A. Marion 27/12/99
				    		SZD->ZD_DTVENC := SD1->D1_DTDIGIT  //J.Francisco - 20/01/11
							If EMPTY (_nTaxaMoeda)
								ZD_VALOR := ((nCRWDif*SD1->D1_CRWCOTA) * SD1->D1_QUANT) && A. Marion 04/05/00
							Else
								Replace ZD_VALOR   with ((nCRWDif*_nTaxaMoeda) * SD1->D1_QUANT)
						    EndIf
						    //Adriano Guedes em 18/08/2014  chamado 294070
						    SZD->ZD_MOEDAPC :=  SC7->C7_MOEDA
						    //--------------------------------------------
							SZD->ZD_SOLICIT := cCRWSolicit                                 && A. Marion 11/05/00
						    SZD->ZD_COMPRAD := SC7->C7_COMPRAD 					    // Luiz Cesar - 29/01/2009 - Acrescimo do Comprador
							SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
							SZD->ZD_A_GAPR  := _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
							SZD->(MsUnlock())
						Endif
					EndIf

				Else
				//Trata valor unitario maior que o PC

					If SD1->D1_VUNIT > SC7->C7_PRECO

						nCRWDif  := SD1->D1_VUNIT - SC7->C7_PRECO
						nCRWPerc := ROUND((((SD1->D1_VUNIT/SC7->C7_PRECO)-1)*100),2)
						If nCRWPerc > _nPerLim
						    RecLock("SD1",.f.)
						    SD1->D1_DIVERG := Left(D1_DIVERG,1)+"S"
						    SD1->(MsUnlock())
						    RecLock("SZD",.t.)
						    SZD->ZD_FILIAL := xFilial("SZD")
						    SZD->ZD_NUM    := SD1->D1_DOC
						    SZD->ZD_SERIE  := SD1->D1_SERIE
						    SZD->ZD_FORNECE:= SD1->D1_FORNECE
						    SZD->ZD_LOJA   := SD1->D1_LOJA
					    	SZD->ZD_NREDUZ := SA2->A2_NOME
							SZD->ZD_TES    := SD1->D1_TES
						    SZD->ZD_DIVERG := Alltrim(_aTabDiv[2][1])
						    SZD->ZD_PEDIDO := SD1->D1_PEDIDO
						    SZD->ZD_ITEMPC := SD1->D1_ITEMPC
						    SZD->ZD_PRODUTO:= SD1->D1_COD
						    SZD->ZD_DESCRI := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
						    SZD->ZD_CRWCP  := SC7->C7_CRWCP             && Luis I.   19/08/99
					    	SZD->ZD_ITEMNF := SD1->D1_ITEM              && A. Marion 27/12/99
						    SZD->ZD_VALOR  := (nCRWDif * SD1->D1_QUANT) && A. Marion 04/05/00
						    SZD->ZD_SOLICIT:= cCRWSolicit               && A. Marion 11/05/00
				    		SZD->ZD_DTVENC := SD1->D1_DTDIGIT    //J.Francisco - 20/01/11
						    SZD->ZD_COMPRAD := SC7->C7_COMPRAD 	//Luiz Cesar - 29/01/2009 - Acrescimo do Comprador
							SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
							SZD->ZD_A_GAPR  := _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
					    	SZD->(MsUnlock())
						Endif

					Endif

				Endif

				//Katia (JMJ) - Utilizar data de digitacao para gerar a divergencia 13/12/06 *
				If SD1->D1_EMISSAO < _dDataI .or. SD1->D1_EMISSAO > _dDataF
					RecLock("SD1",.f.)
				  	SD1->D1_DIVERG := Left(D1_DIVERG,6)+"S"
				  	SD1->(MsUnlock())
				  	RecLock("SZD",.t.)
				  	SZD->ZD_FILIAL := xFilial("SZD")
				  	SZD->ZD_NUM    := SD1->D1_DOC
				  	SZD->ZD_SERIE  := SD1->D1_SERIE
				  	SZD->ZD_FORNECE:= SD1->D1_FORNECE
			      	SZD->ZD_LOJA   := SD1->D1_LOJA
				  	SZD->ZD_NREDUZ := SA2->A2_NOME
			      	SZD->ZD_TES    := SD1->D1_TES
				  	SZD->ZD_DIVERG := Alltrim(_aTabDiv[7][1])
				  	SZD->ZD_PEDIDO := SD1->D1_PEDIDO
				  	SZD->ZD_ITEMPC := SD1->D1_ITEMPC
				  	SZD->ZD_PRODUTO:= SD1->D1_COD
				  	SZD->ZD_DESCRI := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
				  	SZD->ZD_CRWCP  := SC7->C7_CRWCP   && Luis I.   19/08/99
				  	SZD->ZD_ITEMNF := SD1->D1_ITEM    && A. Marion 27/12/99
					//Felipe - 21/05/13 - Como a divergencia eh por data grava com valor 0 para nao baixar a alcado do aprovador
				  	//SZD->ZD_VALOR := SD1->D1_TOTAL   && A. Marion 04/05/00
					SZD->ZD_VALOR   := 0
				  	SZD->ZD_SOLICIT := cCRWSolicit     && A. Marion 11/05/00
	    		    SZD->ZD_DTVENC  := SD1->D1_DTDIGIT
					SZD->ZD_COMPRAD := SC7->C7_COMPRAD				  				  // Luiz Cesar - 29/01/2009 - Acrescimo do Comprador
					SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
					SZD->ZD_A_GAPR  := _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
				  	SZD->(MsUnlock())
				Endif

			Endif

			//******** 8a. Posicao - Condicao de Pagamento
			// Felipe em 09/11/12 - Divergencia por condicao de pagamento eh considerada se o usuario diminuir a data de vencimento do titulo na aba duplicatas
			If _lDiminuiuDtVenc

				//Atualiza campo no SD1
				RecLock("SD1",.f.)
				SD1->D1_DIVERG := Left(SD1->D1_DIVERG,7)+"S"
				SD1->(MsUnlock())

				For _nJ:=1 To Len(_aParcANFe)

					//Cria registro na tabela de divergencia
					dbSelectArea("SZD") //Bruno Silva ³03/08/16³ Chamado 351663
					dbSetOrder(5) //Bruno Silva ³03/08/16³ Chamado 351663
					dbSeek(xFilial("SZD")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PEDIDO+"8")   //Bruno Silva ³03/08/16³ Chamado 351663
					If !found() //Bruno Silva ³03/08/16³ Chamado 351663
						RecLock("SZD",.T.)
						SZD->ZD_FILIAL  := SZD->(xFilial())
						SZD->ZD_NUM     := SD1->D1_DOC
						SZD->ZD_SERIE   := SD1->D1_SERIE
						SZD->ZD_ITEMNF  := SD1->D1_ITEM
						SZD->ZD_FORNECE := SD1->D1_FORNECE
						SZD->ZD_LOJA    := SD1->D1_LOJA
						SZD->ZD_NREDUZ  := SA2->A2_NOME
						SZD->ZD_DIVERG  := "8"
						SZD->ZD_TES     := SD1->D1_TES
						SZD->ZD_PEDIDO  := SD1->D1_PEDIDO
						SZD->ZD_ITEMPC  := SD1->D1_ITEMPC
						SZD->ZD_PRODUTO := SD1->D1_COD
						SZD->ZD_DESCRI  := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
						SZD->ZD_CRWCP   := SC7->C7_CRWCP
						SZD->ZD_ITEMNF  := SD1->D1_ITEM
						SZD->ZD_SOLICIT := cCRWSolicit
		   		 		SZD->ZD_DTVENC  := SD1->D1_DTDIGIT
						//Felipe - 17/04/13 - Como a divergencia eh por condicao de pagamento grava com valor 0 para nao baixar a alcado do aprovador
						//SZD->ZD_VALOR := SD1->D1_TOTAL
						SZD->ZD_VALOR   := 0
						SZD->ZD_COMPRAD := SC7->C7_COMPRAD
						SZD->ZD_PARCELA := _aParcANFe[_nJ]
						SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
						SZD->ZD_A_GAPR  := _cGrpApr //Felipe - 07/07/13 - Grupo de Aprovacao
						SZD->(MsUnlock())
					EndIf
				Next

				//Limpa o array para nao duplicar os registros no SZD em casos de NF com mais de 1 item
				_aParcANFe := {}

			Endif

			//******** 9a. Posicao - Pedidos com Condicao de Pagamento diferente
			// Ricardo Lima - 24/06/14
			if _lDifCondVenc = .T.

				//Atualiza campo no SD1
				RecLock("SD1",.f.)
				SD1->D1_DIVERG := Left(SD1->D1_DIVERG,8)+"S"
				SD1->(MsUnlock())

				//Cria registro na tabela de divergencia
				dbSelectArea("SZD") //Bruno Silva ³03/08/16³ Chamado 351663
				dbSetOrder(5) //Bruno Silva ³03/08/16³ Chamado 351663
				dbSeek(xFilial("SZD")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PEDIDO+"9")  //Bruno Silva ³03/08/16³ Chamado 351663
				If !found() //Bruno Silva ³03/08/16³ Chamado 351663
					RecLock("SZD",.T.)
					 SZD->ZD_FILIAL  := SZD->(xFilial())
					 SZD->ZD_NUM     := SD1->D1_DOC
					 SZD->ZD_SERIE   := SD1->D1_SERIE
					 SZD->ZD_ITEMNF  := SD1->D1_ITEM
					 SZD->ZD_FORNECE := SD1->D1_FORNECE
					 SZD->ZD_LOJA    := SD1->D1_LOJA
					 SZD->ZD_NREDUZ  := SA2->A2_NOME
					 SZD->ZD_DIVERG  := "9"
					 SZD->ZD_TES     := SD1->D1_TES
					 SZD->ZD_PEDIDO  := SD1->D1_PEDIDO
					 SZD->ZD_ITEMPC  := SD1->D1_ITEMPC
					 SZD->ZD_PRODUTO := SD1->D1_COD
					 SZD->ZD_DESCRI  := SC7->C7_DESCRI  // RICARDO LIMA - 07/07/14
					 SZD->ZD_CRWCP   := SC7->C7_CRWCP
					 SZD->ZD_ITEMNF  := SD1->D1_ITEM
					 SZD->ZD_SOLICIT := cCRWSolicit
		    		 SZD->ZD_DTVENC  := SD1->D1_DTDIGIT
					 SZD->ZD_VALOR   := 0
					 SZD->ZD_COMPRAD := SC7->C7_COMPRAD
					 //SZD->ZD_PARCELA := _aParcANFe[_nJ]
					 SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF //chamado 267889 - incluso por claudio rocha 17/04/2013
					 //SZD->ZD_A_GAPR  := U_GetGrpAp(SD1->D1_PARNUM,SD1->D1_CC,SD1->D1_COD) //Alex Borges - 25/08/15 - Chamado 328604
					 SZD->ZD_A_GAPR  := _cGrpApr //Alex Borges - 25/08/15 - Chamado 328604
					SZD->(MsUnlock())
				Endif
			endif

			//Felipe - 01/10/15 - Chamado 329077 - Gera divergencia caso emissao da NF seja anterior a emissao do PC/AE
			// Ricardo Lima - 11/04/17
			If (Select("TRBSCR") <> 0 )
	    		dbSelectArea ("TRBSCR")
        		TRBSCR->(dbCloseArea ())
	      	Endif

			_cQuery := " SELECT * FROM " + RetSqlName("SCR") + " " 
			_cQuery += " WHERE CR_NUM = '" + SC7->C7_NUM + "' " 
			_cQuery += " AND CR_NIVEL = '02' AND CR_STATUS = '03' "
			_cQuery += " AND CR_FILIAL = '" + xFilial("SC7") + "' AND D_E_L_E_T_ = ' ' "
			_cQuery := ChangeQuery(_cQuery)

	      	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSCR", .F., .F. )
			
			If Alltrim(FUNNAME()) <> "MATA116" .AND. STOD(TRBSCR->CR_DATALIB) > SD1->D1_EMISSAO .AND. SUBSTR(ALLTRIM(SF1->F1_ESPECIE),1,2) <> "CT"

				//Atualiza campo no SD1
				RecLock("SD1",.f.)
				SD1->D1_DIVERG := Left(SD1->D1_DIVERG,9)+"S"
				SD1->(MsUnlock())

				//Cria registro na tabela de divergencia
				dbSelectArea("SZD") //Bruno Silva ³03/08/16³ Chamado 351663
				dbSetOrder(5) //Bruno Silva ³03/08/16³ Chamado 351663
				dbSeek(xFilial("SZD")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PEDIDO+"A")  //Bruno Silva ³03/08/16³ Chamado 351663
				If !found() //Bruno Silva ³03/08/16³ Chamado 351663
					RecLock("SZD",.T.)
					SZD->ZD_FILIAL  := SZD->(xFilial())
					SZD->ZD_NUM     := SD1->D1_DOC
					SZD->ZD_SERIE   := SD1->D1_SERIE
					SZD->ZD_ITEMNF  := SD1->D1_ITEM
					SZD->ZD_FORNECE := SD1->D1_FORNECE
					SZD->ZD_LOJA    := SD1->D1_LOJA
					SZD->ZD_NREDUZ  := SA2->A2_NOME
					SZD->ZD_DIVERG  := "A"
					SZD->ZD_TES     := SD1->D1_TES
					SZD->ZD_PEDIDO  := SD1->D1_PEDIDO
					SZD->ZD_ITEMPC  := SD1->D1_ITEMPC
					SZD->ZD_PRODUTO := SD1->D1_COD
					SZD->ZD_DESCRI  := SC7->C7_DESCRI
					SZD->ZD_CRWCP   := SC7->C7_CRWCP
					SZD->ZD_ITEMNF  := SD1->D1_ITEM
					SZD->ZD_SOLICIT := cCRWSolicit
	    			SZD->ZD_DTVENC  := SD1->D1_DTDIGIT
					SZD->ZD_VALOR   := 0
					SZD->ZD_COMPRAD := SC7->C7_COMPRAD
					SZD->ZD_A_RSPNF := SD1->D1_A_RSPNF
					SZD->ZD_A_GAPR  := _cGrpApr
					SZD->(MsUnlock())
			   	EndIf
			EndIf

		Endif

	Endif
Endif


*------------------------------------------------*
* Alberto - 28/07/11 - Projeto Controle Mat.Embalagem  *
*------------------------------------------------*
If _cFlagME = "S"  .AND. !SF4->F4_A_MOVEM $ " /1" ///Alberto - 28/07/11 - Projeto controle Mat.Embalagem
    //Verifica se o codigo do produto consta na tabela PBZ- Kit Material Embalagem
	PBZ->(DbGOTOP())
	_lMatEmb =.f.
	While !PBZ->(Eof())  .and. !_lMatEmb
	   If PBZ->(PBZ_A_PAL) = SD1->D1_COD
		  _lMatEmb =.t.
	   Endif
	   If PBZ->(PBZ_A_FOL) = SD1->D1_COD
		  _lMatEmb =.t.
	   Endif
	   If PBZ->(PBZ_A_QUA) = SD1->D1_COD
		  _lMatEmb =.t.
	   Endif
   	   PBZ->(DbSkip())
    End

    If _lMatEmb  //Se encontrou o codigo como material de embalagem

		_cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
		_cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
		//Tipos de movimento. 1=Nao se aplica;2=Entrada Crown;3=Entrada Crown Saida Cliente;4=Saida Crown Entrada Cliente;5=Saida Crown
		If SF4->F4_A_MOVEM == '2'
   			U_EST18I("PBW",0,3,"SD1","E",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,_cCodCli,_cLojCli,SD1->D1_QUANT,"1","NF "+SD1->D1_DOC)
		Elseif SF4->F4_A_MOVEM == '3'
			//Se for um retorno de armazem externo atualiza a localicazao 2-paletizado senao atualiza a localizacao 1-Livre ref. ao mat.embalagem
            IF SD1->D1_TIPO ='B' .AND. !EMPTY(SA1->A1_DEPFECH) .AND. EMPTY(SA1->A1_A_FATUR)
			   	U_EST18I("PBW",0,3,"SD1","E",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,_cCodCli,_cLojCli,SD1->D1_QUANT,"2","NF "+SD1->D1_DOC)
		    Else
			   	U_EST18I("PBW",0,3,"SD1","E",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,_cCodCli,_cLojCli,SD1->D1_QUANT,"1","NF "+SD1->D1_DOC)
		    Endif
	   		U_EST18I("PBW",0,3,"SD1","S",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_QUANT,"2","NF "+SD1->D1_DOC)
		Elseif SF4->F4_A_MOVEM == '4'
	  		U_EST18I("PBW",0,3,"SD1","S",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,_cCodCli,_cLojCli,SD1->D1_QUANT,"2","NF "+SD1->D1_DOC)
		   	U_EST18I("PBW",0,3,"SD1","E",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_QUANT,"2","NF "+SD1->D1_DOC)
//		Elseif SF4->F4_A_MOVEM == '5'
//   			U_EST18I("PBW",0,3,"SD1","S",SD1->D1_COD,SD1->D1_SERIE,SD1->D1_DOC,SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_QUANT,"2","NF "+SD1->D1_DOC)
		Endif
	Endif
Endif
*-------------------------------------------------------------*
* Alberto - 31/05/11 - Fim alteracao Projeto Controle Mat.Embalagem  *
*-------------------------------------------------------------*



//******************************************************************************
//*Caso seja devolucao gera op automatica tm 005 ** Felipe Geraldo ** 23/12/04 *
//******************************************************************************
// Rotina alterada por Felipe em 10/03/2006

*-----------------------------------------------------------------------------*
* Projeto Custos - Katia Cilene Cruz Bugov - 05/06/07                         *
*-----------------------------------------------------------------------------*

If (SD1->D1_TIPO $ "D/B" .AND. SB1->B1_TIPO = "PA")

   If SD1->D1_TIPO = "B" .and. SA1->(DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA ) .and. !Empty(A1_DEPFECH)) .and. !l103Auto  //Exclui caso nao seja uma nota na rotina automatica
      // Valdir INNTECNET
      //EXCLUSAO DA ETIQUETA NO DEPOSITO ON SITE
	  //CB0->(DbSetOrder(10)) //Alex Borges - 23/02/2018 - Chamado 362811
	  dbOrderNickName("CB0NFSAI")
	  If CB0->(dbSeek(xFilial("CB0")+SD1->(D1_NFORI+D1_SERIORI+SD1->D1_FORNECE+SD1->D1_LOJA))) //+_cNunNf+_cSerNf))
	     PB5->(DbSetOrder(2)) //INDICE 2-PB5_CODONS+PB5_NFORI+PB5_SERORI+PB5_CODETI+PB5_CODPRO
		 If (PB5->(DbSeek(xFilial("PB5")+SD1->(D1_FORNECE+D1_LOJA+D1_NFORI+D1_SERIORI))))  //2-PB5_CODONS+PB5_NFORI+PB5_SERORI+PB5_CODETI+PB5_CODPRO
		    While !PB5->(Eof()) .And. xFilial("PB5")+SD1->(D1_FORNECE+D1_LOJA+D1_NFORI+D1_SERIORI)==PB5->(PB5_FILIAL+PB5_CODONS+PB5_NFORI+PB5_SERORI) .and. PB5->PB5_STATUS="T"
			   //EXCLUSAO SOMENTE SEM MOVIMENTACAO DA ETIQUETA STATUS DE TRANSITO
			   PB6->(DbSetOrder(2))
			   If !PB6->(DbSeek(xFilial("PB6")+SD1->D1_NFORI+SD1->D1_FORNECE+SD1->D1_LOJA+PB5->PB5_CODETI+PB5->PB5_CODPRO))
    		      PB5->(RecLock("PB5",.F.))
   			      PB5->(Dbdelete())
			      PB5->(MsUnLock())
			      PB5->(DbSkip())
               Endif
		    End
		 EndIf
	  Endif
   Endif

	If _cGerOp = "2"

		_aMATA250 := {}
		_cDoc     := ' '
		lMSErroAuto := .F.
		_numOP := GetNumSc2()  //GetSX8Num("SC2","C2_NUM")

		aMata650 := {{"C2_NUM"      ,_numOP          ,NIL},;
					{"C2_FILIAL"   ,xFilial("SC2")   ,NIL},;
					{"C2_ITEM"     ,"01"             ,NIL},;
					{"C2_SEQUEN"   ,"001"            ,NIL},;
					{"C2_PRODUTO"  ,SD1->D1_COD      ,NIL},;
					{"C2_LOCAL"    ,"01"             ,NIL},;
					{"C2_CLINHA"   ,"1"              ,NIL},;
					{"C2_CTURNO"   ,"A"              ,NIL},;
					{"C2_QUANT"    ,SD1->D1_QUANT    ,NIL},;
					{"C2_UM"       ,"MI"             ,NIL},;
					{"C2_DATPRI"   ,dDataBase        ,NIL},;
					{"C2_DATPRF"   ,dDataBase        ,NIL},;
					{"C2_EMISSAO"  ,dDataBase        ,NIL},;
					{"C2_TPOP"     ,"F"              ,NIL},;
					{"C2_REVISAO"  ,"001"            ,NIL},;
					{"C2_CRWTM"    ,"015"            ,NIL},;
					{"AUTEXPLODE"  ,"S"              ,NIL}}

		//MsExecAuto({|x|mata650(x)},aMata650)
		msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)

		If lMSErroAuto

			Aviso("Erro","Falha na geracao da OP de sucata , verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})

        Else

    		DbSelectArea("SD1")
	    	If Reclock("SD1",.f.)
		       SD1->D1_OP := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
     	  	   MsUnlock()
	     	EndIf

        	If RecLock("SBF",.T.)
        		SBF->BF_FILIAL  := xFilial("SBF")
	        	SBF->BF_PRODUTO := SD1->D1_COD
        		SBF->BF_LOCAL   := GETMV("MV_ALMOSUC")
	        	SBF->BF_LOCALIZ := GETMV("MV_LOCASUC")
    	    	SBF->BF_QUANT   := SD1->D1_QUANT
    	    	MsUnlock()
	       Endif

			// Luiz Cesar - 21/09/2009 - Substituida funcao aviso por Alert devido erro gerado em MSEXECAUTO
      		Alert("Atencao Gerada a OP "+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))

    	EndIf

	Endif

// Luiz Cesar - 30/03/2010 - Projeto importacao de latas
//elseif (SD1->D1_TIPO $ "N" .AND. SB1->B1_TIPO = "PA") .AND. _cGerOp = "4"

// Luiz Cesar - 19/05/2010 - Retirada restricao de PA
elseif SD1->D1_TIPO $ "N"  .AND. _cGerOp = "4"

	// BUSCA PELO COMPONENTE
    SG1->(dbsetorder(2))
    SG1->(dbseek(xfilial("SG1")+SD1->D1_COD))

	_aMATA250 := {}
	_cDoc     := ' '
	lMSErroAuto := .F.
	_numOP := GetNumSc2()  //GetSX8Num("SC2","C2_NUM")

	aMata650 := {{"C2_NUM"      ,_numOP          ,NIL},;
				{"C2_FILIAL"   ,xFilial("SC2")   ,NIL},;
				{"C2_ITEM"     ,"01"             ,NIL},;
				{"C2_SEQUEN"   ,"001"            ,NIL},;
				{"C2_PRODUTO"  ,SG1->G1_COD      ,NIL},;
				{"C2_LOCAL"    ,"01"             ,NIL},;
				{"C2_CLINHA"   ,"1"              ,NIL},;
				{"C2_CTURNO"   ,"A"              ,NIL},;
				{"C2_QUANT"    ,SD1->D1_QUANT    ,NIL},;
				{"C2_UM"       ,"MI"             ,NIL},;
				{"C2_DATPRI"   ,dDataBase        ,NIL},;
				{"C2_DATPRF"   ,dDataBase        ,NIL},;
				{"C2_EMISSAO"  ,dDataBase        ,NIL},;
				{"C2_TPOP"     ,"F"              ,NIL},;
				{"C2_REVISAO"  ,"001"            ,NIL},;
				{"C2_CRWTM"    ,"016"            ,NIL},;
				{"AUTEXPLODE"  ,"S"              ,NIL}}

	//MsExecAuto({|x|mata650(x)},aMata650)
	msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)

	If lMSErroAuto

		Aviso("Erro","Falha na geracao da OP de importacao, verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})

    Else

    	DbSelectArea("SD1")
	   	If Reclock("SD1",.f.)
		    SD1->D1_OP := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
			MsUnlock()
		EndIf

		Alert("Atencao Gerada a OP "+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))

  EndIf
    // Luiz Cesar 23/02/2016 - Chamado 341902 - criar nova opção para a TM - 018 - Opção 5
elseif SD1->D1_TIPO $ "N"  .AND. _cGerOp = "5"

	_aMATA250 := {}
	_cDoc     := ' '
	lMSErroAuto := .F.
	_numOP := GetNumSc2()  //GetSX8Num("SC2","C2_NUM")

	aMata650 := {{"C2_NUM"      ,_numOP          ,NIL},;
				{"C2_FILIAL"   ,xFilial("SC2")   ,NIL},;
				{"C2_ITEM"     ,"01"             ,NIL},;
				{"C2_SEQUEN"   ,"001"            ,NIL},;
				{"C2_PRODUTO"  ,SD1->D1_COD      ,NIL},;
				{"C2_LOCAL"    ,"01"             ,NIL},;
				{"C2_CLINHA"   ,"1"              ,NIL},;
				{"C2_CTURNO"   ,"A"              ,NIL},;
				{"C2_QUANT"    ,SD1->D1_QUANT    ,NIL},;
				{"C2_UM"       ,"MI"             ,NIL},;
				{"C2_DATPRI"   ,dDataBase        ,NIL},;
				{"C2_DATPRF"   ,dDataBase        ,NIL},;
				{"C2_EMISSAO"  ,dDataBase        ,NIL},;
				{"C2_TPOP"     ,"F"              ,NIL},;
				{"C2_REVISAO"  ,"001"            ,NIL},;
				{"C2_CRWTM"    ,"017"            ,NIL},;
				{"AUTEXPLODE"  ,"S"              ,NIL}}

	//MsExecAuto({|x|mata650(x)},aMata650)
	msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)

   If lMSErroAuto

		Aviso("Erro","Falha na geracao da OP de transferencia, verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})
        mostraerro()
   Else

    	DbSelectArea("SD1")
	   	If Reclock("SD1",.f.)
		    SD1->D1_OP := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
			MsUnlock()
		EndIf

		Alert("Atencao Gerada a OP "+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN))

   EndIf

EndIf

*-----------------------------------------------------------------------------*

cTesFrete := GetMV("MV_TESFRET")
cNFSaida:=" "
If SD1->D1_TES $ cTesFrete
	cNFSaida := SD1->D1_NFSAIDA
	dbSelectArea("SF2")
	dbSetOrder(1)
	If dbSeek(xFilial()+cNFSaida)
		RecLock("SF2",.f.)
		Replace F2_NFCONHE with SD1->D1_DOC
		Replace F2_DTCONHE with SD1->D1_EMISSAO
		MsUnlock()
	Endif
	dbSelectArea("SD1")
Endif

//************************************************************************
//*Rotina de Inspecao de materiais critcos ** Adriano Marion ** 11/10/00 *
//************************************************************************
IF ALLTRIM(FUNNAME()) == "MATA103"

	cCRWP01  := "S"
	cCRWP02  := "S"
	cCRWP03  := "S"
	cCRWP04  := "S"
	cCRWMot  := Space(70)
	cCRWResp := "               "
	cCRWLote := Space(30)
	Status   := .t.

	//Cristiane - 11/10/07
    If !Empty(SD1->D1_CODCIAP)
		dbSelectArea('SF9')
		dbSetOrder(1)
		If MsSeek(xFilial("SF9")+SD1->D1_CODCIAP)
			RecLock("SF9",.f.)
			SF9->F9_DESCRI := SD1->D1_CDESCRI
			SF9->F9_ITEMNF2:= SF9->F9_ITEMNFE  //Alberto - 10/10/2012 - Projeto SPED FISCAL chamado 206519
			MsUnlock()
		Endif
    Endif

Endif

//Alberto - 12/07/13- Grava aliquota majorada da COFINS
If SF4->F4_MALQCOF >0
   If RecLock("SD1",.F.)
      SD1->D1_VALCMAJ := ROUND(D1_BASIMP5 * (SF4->F4_MALQCOF/100),2)
	  // SD1->D1_CUSTO   := D1_CUSTO + SD1->D1_VALCMAJ // Ricardo Lima - 09/08/16
	  MsUnlock()
   Endif
Endif

//Alberto - 21/11/14-Gravar centro de custo quando for um cte gerado pelo SIGAGFE
If funname()$ "GFEA065/GFEA066/GFEA118"
	_cDoc    := SD1->D1_DOC
	_cSerie  := SD1->D1_SERIE
	_cFornece:=SD1->D1_FORNECE
    _cLoja   := SD1->D1_LOJA
	_cCcGFE  := " "

	_cQuery  := "SELECT D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,GU3_CDEMIT,GU3_NMFAN,GU3_CDERP,GW4_NRDC,GW4_SERDC,GW1_NRROM,GWN_CDTPOP,GV4_A_PROD,GV4_A_CC,GV4_DSTPOP,GW3_SIT,GW3_MOTAPR,GW3_USUAPR,GW3_MOTBLQ,GW3_EMISDF,GW3_SERDF,GW3_NRDF,GW3_CDREM,GW3_CDDEST FROM " + RetSqlName("GU3") +" GU3, "+ RetSqlName("GW4") +" GW4, "+ RetSqlName("GW1") +" GW1, "+RetSqlName("GWN") +" GWN, "+RetSqlName("GV4") +" GV4, "+RetSqlName("SD1") +" SD1, " +RetSqlName("GW3") +" GW3 "
	_cQuery  += " WHERE D1_FILIAL = '" + xFilial("SD1") + "'"
    IF SM0->M0_CODIGO ='01'
		_cQuery  += " AND   D1_FILIAL = GU3_FILIAL"
    Endif
	_cQuery  += " AND   D1_DOC= '"+ _cDoc+"'"
	_cQuery  += " AND   D1_SERIE= '"+ _cSerie+"'"
	_cQuery  += " AND   D1_FORNECE= '"+ _cFornece+"'"
	_cQuery  += " AND   D1_FORNECE= GU3_CDERP"
	_cQuery  += " AND   GU3_FORN = '1' "
	_cQuery  += " AND   D1_FILIAL= GW4_FILIAL "
	_cQuery  += " AND   D1_DOC   = GW4_NRDF "
	_cQuery  += " AND   D1_SERIE = GW4_SERDF "
	_cQuery  += " AND   GU3_CDEMIT= GW4_EMISDF "
	_cQuery  += " AND   GW4_FILIAL= GW1_FILIAL "
	_cQuery  += " AND   GW4_NRDC  = GW1_NRDC "
	_cQuery  += " AND   GW1_FILIAL= GWN_FILIAL "
	_cQuery  += " AND   GW1_NRROM = GWN_NRROM "
	_cQuery  += " AND   GWN_CDTPOP= GV4_CDTPOP "
	_cQuery  += " AND   GW4_FILIAL= GW3_FILIAL "
	_cQuery  += " AND   GW4_NRDF  = GW3_NRDF "
	_cQuery  += " AND   GW4_SERDF = GW3_SERDF "
	_cQuery  += " AND   GW3_EMISDF= GW3_EMISDF "
	_cQuery  += " AND   SD1.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GU3.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GW1.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GWN.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GV4.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   GW3.D_E_L_E_T_ = ' '"

	memowrite("GFEASD1.SQL",_cQuery)

	_cQuery  := ChangeQuery(_cQuery)

	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBGFE", .F., .F. )
	//	TcSetField("TRBSZR","ZR_DATADE"   ,"D",08,0)
	//	TcSetField("TRBSZR","ZR_DATAATE"  ,"D",08,0)

	DbSelectArea("TRBGFE")
	Dbgotop()

    //Preencher o centro de custo se a conta contabil do produto exigir
    _cAtuCC := GetAdvFVal("CT1","CT1_ACCUST",XFILIAL("CT1")+SB1->B1_CONTA,1,"")
	If !empty(TRBGFE->GV4_A_CC )  .AND. _cAtuCC ='1'
		_cCcGFE := TRBGFE->GV4_A_CC
	Endif

    //Identifica municipio do remetente e do destinatario
    _cCidRem:= GetAdvFVal("GU3","GU3_NRCID",XFILIAL("GU3")+TRBGFE->GW3_CDREM,1,"") //Identifica o municipio do remetente
    _cNomCiRem:= ALLTRIM(GetAdvFVal("GU7","GU7_NMCID",XFILIAL("GU7")+_cCidRem,1,"")) //Identifica a descricao do municipio do remetente
    _cCidDes:= GetAdvFVal("GU3","GU3_NRCID",XFILIAL("GU3")+TRBGFE->GW3_CDDEST,1,"") //Identifica o municipio do destinatario
    _cNomCiDes:= ALLTRIM(GetAdvFVal("GU7","GU7_NMCID",XFILIAL("GU7")+_cCidDes,1,"")) //Identifica a descricao do municipio do destinatario

	_cContaPrd := POSICIONE("SB1",1,xFilial("SB1")+GV4_A_PROD,"B1_CTA_ITC")
    RecLock("SD1",.F.)
	D1_CC:= _cCcGFE
	// Alterado por Amanda Silva em 16/11/2017 | Chamado: 371530
	D1_CONTA := _cContaPrd
    D1_CDESCRI:="Frete "+ALLTRIM(TRBGFE->GV4_DSTPOP)+" origem: "+_cNomCiRem+" destino: "+_cNomCiDes
	MsUnlock()

    //Localiza tabela de calculo do frete pelo numero do romaneio
	DbSelectArea("GW3")
	Dbsetorder(10)
	Dbseek(xfilial("GW3")+GW3_EMISDF+GW3_SERDF+GW3_NRDF)

	DbSelectArea("GWF")
	Dbsetorder(4)
	Dbseek(xfilial("GWF")+TRBGFE->GW1_NRROM)

    _nValFrete:=0
	DbSelectArea("GWI")
	Dbsetorder(1)
	Dbseek(xfilial("GWI")+GWF->GWF_NRCALC)
	While !eof() .and. GWI_FILIAL+GWI->GWI_NRCALC = XFILIAL("GWI")+GWF->GWF_NRCALC
	    _nValFrete+=GWI->GWI_VLFRET
       dbskip()
	Enddo

    //Alberto - 21/11/14- projeto SIGAGFE -Incluida divergencia para cte aprovado manualmente pelo SIGAGFE
    If TRBGFE->GW3_SIT ='4' .AND. _nValFrete <> SD1->D1_TOTAL

				RecLock("SD1",.f.)
				Replace D1_DIVERG with "S"+Right(D1_DIVERG,8)
				SD1->(MsUnlock())
				RecLock("SZD",.t.)
				Replace ZD_FILIAL  with xFilial()
				Replace ZD_NUM     with SD1->D1_DOC
				Replace ZD_SERIE   with SD1->D1_SERIE
				Replace ZD_FORNECE with SD1->D1_FORNECE
				Replace ZD_LOJA    with SD1->D1_LOJA
				Replace ZD_NREDUZ  with SA2->A2_NOME
				Replace ZD_DIVERG  with "2"
				Replace ZD_TES     with SD1->D1_TES
//				Replace ZD_PEDIDO  with SD1->D1_PEDIDO
//				Replace ZD_ITEMPC  with SD1->D1_ITEMPC
				Replace ZD_PRODUTO with SD1->D1_COD
//				Replace ZD_CRWCP   with SC7->C7_CRWCP
				Replace ZD_ITEMNF  with SD1->D1_ITEM
				Replace ZD_VALOR   with SD1->D1_TOTAL - _nValFrete
				Replace ZD_SOLICIT with TRBGFE->GW3_USUAPR // CRWSolicit
				Replace SZD->ZD_DTVENC with SD1->D1_DTDIGIT
//				Replace ZD_COMPRAD with SC7->C7_COMPRAD
				Replace ZD_A_RSPNF with SD1->D1_A_RSPNF
				Replace ZD_A_GAPR  with U_GetGrpAp(SD1->D1_PARNUM,SD1->D1_CC,SD1->D1_COD) //Felipe - 07/07/13 - Grupo de Aprovacao
				Replace ZD_SOLUCAO with GW3->GW3_MOTAPR

				SZD->(MsUnlock())
    Endif

	DbSelectArea("TRBGFE")
	DbCloseArea()

Endif

DbSelectArea("SC1")
DbSetOrder(_nOrdSC1)
DbGoTo(_nRecSC1)

DbSelectArea("SC7")
DbSetOrder(_nOrdSC7)
DbGoTo(_nRecSC7)

DbSelectArea("SE4")
DbSetOrder(_nOrdSE4)
DbGoTo(_nRecSE4)

DbSelectArea("SA2")
DbSetOrder(_nOrdSA2)
DbGoTo(_nRecSA2)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
//DbGoTo(nCRWRecno)

dbSelectArea(AreaAnte)

Return



Static Function GrMatCrit()
If RecLock("SD1",.f.)
	SD1->D1_CRWP01  := cCRWP01
	SD1->D1_CRWP02  := cCRWP02
	SD1->D1_CRWP03  := cCRWP03
	SD1->D1_CRWP04  := cCRWP04
	SD1->D1_CRWMOTI := cCRWMot
	SD1->D1_CRWRESP := cCRWResp
	SD1->D1_LOTEFOR := cCRWLote
	MsUnlock()
Endif
Close(oDlg1)
Return


Static Function GrPedFrete()
DbSelectArea("SC7")
DbSetOrder(1)
If DbSeek(xFilial("SC7") + cCRWPed + cCRWItem)
	nCRWDif := SD1->D1_TOTAL - (SC7->C7_TOTAL-SC7->C7_QUJE)// Alex Borges Chamado 294626
	//nCRWDif := SD1->D1_TOTAL - (SC7->C7_TOTAL-SC7->C7_QENTREG)		//Cristiane 09/02/06
	If SD1->D1_FORNECE + SD1->D1_LOJA <> SC7->C7_FORNECE + SC7->C7_LOJA // Felipe em 13/02/06 -> Chamado No.20590
		Alert("O fornecedor do PC selecionado e diferente da NF digitada!!")
		Return .f.
	ElseIf SC7->C7_CONAPRO == "B"
		Alert("PC Bloqueado. Favor verificar!")      //Chamado 226990 -> 13/01/2012
	//	CRWgeradiv := .T. 							//Chamado 226990 -> 13/01/2012
		Return .f. 									//Chamado 226990 -> 13/01/2012
	//ElseIf SC7->C7_QENTREG >= SC7->C7_TOTAL  // Alex Borges Chamado 294626
	ElseIf SC7->C7_QUJE >= SC7->C7_TOTAL
		Alert("Pedido Encerrado, Será Gerado Divergencia!")
		CRWgeradiv := .T.
		// RICARDO LIMA - 20/03/15
		If RecLock("SD1",.F.)
			SD1->D1_PEDIDO := cCRWPed
			SD1->D1_ITEMPC := cCRWItem
			MsUnlock()
		Endif
		If RecLock("SC7",.F.)
			SC7->C7_QUJE := SC7->C7_QUJE + SD1->D1_TOTAL
			MsUnlock()
		Endif
		//
	ElseIf nCRWDif > 0.01
		Alert("PC com saldo insuficiente.")
		CRWgeradiv := .T.
		// Grava pedido nos itens da nf.
		If RecLock("SD1",.F.)
			SD1->D1_PEDIDO := cCRWPed
			SD1->D1_ITEMPC := cCRWItem
			MsUnlock()
		Endif
		// Encerrar o PC de frete
		If RecLock("SC7",.F.)
			SC7->C7_QUJE    := SC7->C7_QUJE + SD1->D1_TOTAL 			//Cristiane 09/02/06
			//SC7->C7_QENTREG := SC7->C7_QENTREG + SD1->D1_TOTAL 		//Cristiane 09/02/06  // Alex Borges Chamado 294626
			SC7->C7_ENCER   := "E"
			MsUnlock()
		Endif
	Else
		// Grava pedido nos itens da nf.
		If RecLock("SD1",.F.)
			SD1->D1_PEDIDO := cCRWPed
			SD1->D1_ITEMPC := cCRWItem
			MsUnlock()
		Endif
		// Encerrar o PC de frete
		If RecLock("SC7",.F.)
			SC7->C7_QUJE := SC7->C7_QUJE + SD1->D1_TOTAL				//Cristiane 09/02/06
			//SC7->C7_QENTREG := SC7->C7_QENTREG + SD1->D1_TOTAL			//Cristiane 09/02/06 // Alex Borges Chamado 294626
			MsUnlock()
		Endif
		If SC7->C7_QUJE >= SC7->C7_TOTAL
			If RecLock("SC7",.F.)
				SC7->C7_ENCER := "E"
				MsUnlock()
			Endif
		Endif
		CRWgeradiv := .F.
	Endif
	Close(oDlg2)
Else
	Alert("Pedido nao Encontrado")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetGrpAp ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca e retorna o grupo de aprovacao da divergencia sem PC ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function GetGrpAp(_cParNum,_cCC,_cCodProd)

Local _aAntAtu := GetArea()
Local _aAntZZA  := ZZA->(GetArea())
Local _aAntCTT  := CTT->(GetArea())
Local _aAntSBM  := SBM->(GetArea())
Local _aAntSB1  := SB1->(GetArea())
Local _aAntSC7  := SC7->(GetArea())
Local _cGrpSX6  := GetNewPar("MV_PCAPROV","000001")
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)
Local _cGrpProd := ""
Local _cRetGrp  := ""

If !Empty(_cParNum) //Grupo de aprovacao pela PAR

	//Posiciona no cadastro da PAR
	dbSelectArea("ZZA")
	dbSetOrder(1)
	If dbSeek( xFilial("ZZA") + Alltrim(_cParNum) )
		_cRetGrp := Alltrim(ZZA->ZZA_A_GAPR)
	EndIf

ElseIf !Empty(_cCC) //Grupo de aprovacao pelo centro de custo

	//Posiciona no cadastro do centro de custo
	dbSelectArea("CTT")
	dbSetOrder(1)
	If dbSeek( xFilial("CTT") + _cCC )
		_cRetGrp := Alltrim(CTT->CTT_A_GAPR)
	EndIf

ElseIf !Empty(_cCodProd) //Grupo de aprovacao pelo grupo de produto

	//Posiciona no cadastro do grupo do produto
	_cGrpProd := Posicione("SB1" , 1 , xFilial("SB1") + _cCodProd , "B1_GRUPO" )
	dbSelectArea("SBM")
	dbSetOrder(1)
	If dbSeek( xFilial("SBM") + _cGrpProd )
		_cRetGrp := Alltrim(SBM->BM_A_GAPR)
	EndIf

EndIf

If Empty(_cRetGrp)
	_cRetGrp := GetNewPar("MV_PCAPROV","000001") //Grupo de aprovacao padrao
	//Se o controle de alcada esta habilitado
	If _lContAlc
		MsgInfo( "Falha ao localizar o grupo de aprovação. Verifique a divergência pois não será enviado para aprovação via Workflow!!!" , "Sem aprovador" )
	EndIf
EndIf


//Alex Borges - 06/02/15 - Chamado 314711
// Se for divergencia de conhecimento de frete o grupo de aprovação tera que ser do pedido de compra de frete.
If ALLTRIM(FUNNAME()) $ "MATA116"
	DbSelectArea("SC7")
	DbSetOrder(1)
	If DbSeek(xFilial("SC7") + cCRWPed + cCRWItem)
		_cRetGrp := SC7->C7_APROV
	EndIf
EndIf

RestArea(_aAntSC7)
RestArea(_aAntZZA)
RestArea(_aAntCTT)
RestArea(_aAntSBM)
RestArea(_aAntSB1)
RestArea(_aAntAtu)

Return _cRetGrp
