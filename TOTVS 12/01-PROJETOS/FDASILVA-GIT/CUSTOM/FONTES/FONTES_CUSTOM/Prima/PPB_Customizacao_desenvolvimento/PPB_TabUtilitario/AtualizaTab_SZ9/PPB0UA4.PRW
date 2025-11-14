#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPB0UA4
NITERE

@param: Nil
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

Imprta dados para tabela SZ9



------------------------------------------------------------------------------------------ **/
User Function PPB0UA4()

// Popula Campos 



Local aArea   																						:= GetArea()
Local lRetorno																						:= .F.
Local nLko																										:= 0	
Private cNomeTabelatemp													:= ""				// sera utilizada para gurdar nome real da tabela cAlias10TabResultado para efeito de exclusão
Private	a15Dicionario															:= {}				// Dicionario de Dados da Função. Informa detalhes do campo
Private nQtdocorrencia														:= 0	
Private lRetorno01																	:= .T.				// Ira sinalizar se encontros registros em processos de saida. Não encontrando considere que a tabela temporaria esta fechada
Private lRetorno02																	:= .T.				// Ira sinalizar se encontros registros em processos de Entrada. Não encontrando considere que a tabela temporaria esta fechada
Private a30PROCESSO_PARAMETRO							:= {}				// Ira carregar PARAMETROS DO PROCESSO	
Private cPPB0UA41																				:= ""   	//  - Tipos de material a ser considerado
Private cPPB0UA42																				:= ""   	//  - SB9 Armazens a ser considerado
Private dPPB0UA43																				:= NIL   	//  - SB9 - Data fechamento a ser considerada

Private nB9QINI		                   := 0  			// Somatoria Qtde inicial no mes      
Private nB9VINI1	                   := 0  			// Somatoria Sal.ini.do mes em valor  
Private CIDFUNCPPB																		:= "PPB0UA4-PPB_Modelo Insumos"
Private aCampos																					:= {}				// Campo: MODELO E DESCRIÇÃO DO MODELO
Private Lk1Next 																				:= 0

//            Z9_MODELO  ,     Z9_MODAPL

MsgInfo("20190315. Sera iniciado processo para popular Tabela SZ9-Insumos exigidos")






// AADD(aCampos,  {"01                          ,"02                            ,03                           ,04          ,05                    ,06            ,07                     ,08                           ,09
// AADD(aCampos,  {"Z9_PPBA10"                  ,"Z9_PPBA12"                    ,"Z9_PPBA14"                  ,"Z9_PPBA16" ,"Z9_PPBA18"           ,"Z9_PPBA20"   ,"Z9_PPBA22"            ,"Z9_PPBA24"                  ,"Z9_PPBA26"  } )
// AADD(aCampos,  {"Códigos Produto Incentivado","Descrição Produto Incentivado","Modelos Produto Incentivado","PPB Classe","Descrição PPB Classe","Portaria PPB","Codigo insumo exigido","Descrição do Insumo Exigido","Código do  Serviço "  } )
AADD(aCampos,     {"GCT121N12001X1","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","NITS-121CP","503","Conjunto tela sensível ao toque e controladora de touchscreen","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GIT080N12002X3","Impressora térmica","TG 2480","101","Impressora Térmica Opren Frame","Portaria Interministerial MDIC/MCT nº 158, de 22.06.2011","PICEPTN12010X8","Placa controladora impressora","PSTEPCN12015X7"  } )
AADD(aCampos,     {"GIT080N12002X3","Impressora térmica","TG 2480","101","Impressora Térmica Opren Frame","Portaria Interministerial MDIC/MCT nº 158, de 22.06.2011","PICEKEN12044X0","Mecanismo de Impressão","___"  } )
AADD(aCampos,     {"PICEPTN12013X3","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","NTC100-R","501","Placa Controladora Touchscreen (PCT)","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"PICEPTN12012X1","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","NTC 100-S","501","Placa Controladora Touchscreen (PCT)","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"GTM101N12056X7","Terminal de auto-atendimento para uso não bancário","TMF 101","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12056X7","Terminal de auto-atendimento para uso não bancário","TMF 101","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INPTMBN12013X3","PLACA MOTHERBOARD  ","___"  } )
AADD(aCampos,     {"GTM101N12056X7","Terminal de auto-atendimento para uso não bancário","TMF 101","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12056X7","Terminal de auto-atendimento para uso não bancário","TMF 101","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12056X7","Terminal de auto-atendimento para uso não bancário","TMF 101","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INMPXXI42003X5","Mecanismo de Impressão","___"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INPTMBN12013X3","PLACA MOTHERBOARD  ","___"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12011X0","Placa controladora impressora ","PSTEPCN12012X1"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12055X5","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INMPXXI42003X5","Mecanismo de Impressão","___"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INPTMBN12013X3","PLACA MOTHERBOARD  ","___"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12011X0","Placa controladora impressora ","PSTEPCN12012X1"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12064X3","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INMPXXI42003X5","Mecanismo de Impressão","___"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPDN12001X1 ","Placa drive gaveta ","PSTEPCN12056X0"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12051X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INMPXXI42003X5","Mecanismo de Impressão","___"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INPTMBN12013X3","PLACA MOTHERBOARD  ","___"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12011X0","Placa controladora impressora ","PSTEPCN12012X1"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12061X6","Terminal de auto-atendimento para uso não bancário","TMF 101 / I","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GTM101N12058X0","Terminal de auto-atendimento para uso não bancário","TMF-1510","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12058X0","Terminal de auto-atendimento para uso não bancário","TMF-1510","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INPTMBN12013X3","PLACA MOTHERBOARD  ","___"  } )
AADD(aCampos,     {"GTM101N12058X0","Terminal de auto-atendimento para uso não bancário","TMF-1510","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GTM101N12058X0","Terminal de auto-atendimento para uso não bancário","TMF-1510","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12058X0","Terminal de auto-atendimento para uso não bancário","TMF-1510","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12058X0","Terminal de auto-atendimento para uso não bancário","TMF-1510","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GTM101N12059X2","Terminal de auto-atendimento para uso não bancário","TMF-1520","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INCBFON12002X3","Cabo de Alimentação","___"  } )
AADD(aCampos,     {"GTM101N12059X2","Terminal de auto-atendimento para uso não bancário","TMF-1520","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","INPTMBN12013X3","PLACA MOTHERBOARD  ","___"  } )
AADD(aCampos,     {"GTM101N12059X2","Terminal de auto-atendimento para uso não bancário","TMF-1520","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GTM101N12059X2","Terminal de auto-atendimento para uso não bancário","TMF-1520","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GTM101N12059X2","Terminal de auto-atendimento para uso não bancário","TMF-1520","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICEFON12038X9","FONTE MOKO","PSTEPCN12074X6"  } )
AADD(aCampos,     {"GTM101N12059X2","Terminal de auto-atendimento para uso não bancário","TMF-1520","302","Terminal de auto atendimento não bancário","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","PICOKCN12402X0","TRANSFORMADOR FONTE","PSTEPCN12073X4"  } )
AADD(aCampos,     {"GOP170N12001X1","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12043X8","Fonte DC/DC 24/12","PSTEPCN12080X9"  } )
AADD(aCampos,     {"GOP170N12001X1","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOP170N12001X1","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPIN12004X7","Placa Inversora","PSTEPCN12020X4"  } )
AADD(aCampos,     {"GOP170N12001X1","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GOP170N12001X1","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12078X0","Placa de Vídeo","PSTEPCN12083X4"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12014X5","Fonte de Alimentação 12VDC","___"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12015X7","Fonte Alimentação","PSTEPCN12058X3"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPIN12004X7","Placa Inversora","PSTEPCN12020X4"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12021X8","Placa Controladora","PSTEPCN12052X2"  } )
AADD(aCampos,     {"GOP170N12002X3","Monitor policromático com tela de cristal liquido","TMI-1720S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12078X0","Placa de Vídeo","PSTEPCN12083X4"  } )
AADD(aCampos,     {"GOS080N12001X1","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GOS080N12001X1","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12008X4","Placa Controle OSD Capacitivo","PSTEPCN12017X9"  } )
AADD(aCampos,     {"GOS080N12001X1","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GOS080N12001X1","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GOS080N12001X1","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GOS080N12001X1","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICOCNN12006X0","Teclado Silkado","PSTEPLN12040X2"  } )
AADD(aCampos,     {"GOS080N12002X3","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GOS080N12002X3","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12008X4","Placa Controle OSD Capacitivo","PSTEPCN12017X9"  } )
AADD(aCampos,     {"GOS080N12002X3","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GOS080N12002X3","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GOS080N12002X3","Monitor policromático com tela de cristal liquido","TMI 0820S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICOCNN12006X0","Teclado Silkado","PSTEPLN12040X2"  } )
AADD(aCampos,     {"GOS080N12003X5","Monitor policromático com tela de cristal liquido","TMI 0830S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GOS080N12003X5","Monitor policromático com tela de cristal liquido","TMI 0830S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GOS080N12003X5","Monitor policromático com tela de cristal liquido","TMI 0830S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GOS080N12003X5","Monitor policromático com tela de cristal liquido","TMI 0830S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICOCNN12006X0","Teclado Silkado","PSTEPLN12040X2"  } )
AADD(aCampos,     {"GOS080N12007X4","Monitor policromático com tela de cristal liquido","TMI 0840","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GOS080N12007X4","Monitor policromático com tela de cristal liquido","TMI 0840","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GOS080N12007X4","Monitor policromático com tela de cristal liquido","TMI 0840","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GOS080N12007X4","Monitor policromático com tela de cristal liquido","TMI 0840","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GOS080N12007X4","Monitor policromático com tela de cristal liquido","TMI 0840","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GOS080N12007X4","Monitor policromático com tela de cristal liquido","TMI 0840","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12008X4","FRONTAL PLASTICO TAMPOGRAFADO","PSTEPLN12015X7"  } )
AADD(aCampos,     {"GOS150N12010X8","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEAUN12001X1","PLACA USB","PSMTPCN12002X3"  } )
AADD(aCampos,     {"GOS150N12010X8","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"GOS150N12010X8","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12060X6","PLACA VIDEO","PSTEPCN12053X4"  } )
AADD(aCampos,     {"GOS150N12010X8","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12030X4","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12030X4","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GOS150N12030X4","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12078X0","Placa de Vídeo","PSTEPCN12083X4"  } )
AADD(aCampos,     {"GOS150N12033X0","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12015X7","Fonte Alimentação","PSTEPCN12058X3"  } )
AADD(aCampos,     {"GOS150N12033X0","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12014X5","Fonte de Alimentação 12VDC","___"  } )
AADD(aCampos,     {"GOS150N12033X0","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12033X0","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GOS150N12033X0","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12078X0","Placa de Vídeo","PSTEPCN12083X4"  } )
AADD(aCampos,     {"GOS150N12034X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GOS150N12034X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12034X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"GOS150N12034X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12060X6","PLACA VIDEO","PSTEPCN12053X4"  } )
AADD(aCampos,     {"GOS150N12054X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12015X7","Fonte Alimentação","PSTEPCN12058X3"  } )
AADD(aCampos,     {"GOS150N12054X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12054X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GOS150N12054X1","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12078X0","Placa de Vídeo","PSTEPCN12083X4"  } )
AADD(aCampos,     {"GOS150N12055X3","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12055X3","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12078X0","Placa de Vídeo","PSTEPCN12083X4"  } )
AADD(aCampos,     {"GOS150N12058X9","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GOS150N12058X9","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS150N12058X9","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"GOS150N12058X9","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12060X6","PLACA VIDEO","PSTEPCN12053X4"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12015X7","Fonte Alimentação","PSTEPCN12058X3"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12034X3","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPIN12001X1","Placa Inversora","PSTEPCN12005X9"  } )
AADD(aCampos,     {"GOS156N12002X3","Monitor policromático com tela de cristal liquido","TMI 1560","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12021X8","Placa Controladora","PSTEPCN12052X2"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12014X5","Fonte de Alimentação 12VDC","___"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12015X7","Fonte Alimentação","PSTEPCN12058X3"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEAUN12001X1","PLACA USB","PSMTPCN12002X3"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPIN12004X7","Placa Inversora","PSTEPCN12020X4"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12060X6","PLACA VIDEO","PSTEPCN12053X4"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12048X4","PLACA VIDEO","PSTEPCN12039X9"  } )
AADD(aCampos,     {"GOS170N12004X7","Monitor policromático com tela de cristal liquido","TMI 1700S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMCHN12004X7","Retrabalho Chassi","PSTEMEN12004X7"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12029X2","Fonte de Alimentação ","___"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12021X8","Placa Controladora","PSTEPCN12052X2"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12073X1","Placa de vídeo","PSTEPCN12076X1"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12074X3","Placa EDP","PSTEPCN12077X3"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12075X5","Placa Controle","PSTEPCN12078X5"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMPMN12012X3","Base Pedestal","PSTEMEN12018X2"  } )
AADD(aCampos,     {"GPP156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12040X4","Tampografia","PSTEPLN12045X3"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12029X2","Fonte Alimentação","__"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12021X8","Placa Controladora","PSTEPCN12052X2"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12073X1","Placa de vídeo","PSTEPCN12076X1"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12074X3","Placa EDP","PSTEPCN12077X3"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12075X5","Placa Controle","PSTEPCN12078X5"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12040X4","Tampografia","PSTEPLN12045X3"  } )
AADD(aCampos,     {"GPP156N12003X5","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12041X6 ","Tampografia","PSTEPLN12046X5"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12029X2","Fonte de Alimentação ","___"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12021X8","Placa Controladora","PSTEPCN12052X2"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12031X8","Placa Controladora Touch","PSTEPCN12079X7"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12073X1","Placa de vídeo","PSTEPCN12076X1"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12074X3","Placa EDP","PSTEPCN12077X3"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12075X5","Placa Controle","PSTEPCN12078X5"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMPMN12012X3","Base Pedestal","PSTEMEN12018X2"  } )
AADD(aCampos,     {"GPP156N12005X9","Monitor policromático com tela de cristal liquido","ISM-1560E","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12041X6 ","Tampografia","PSTEPLN12046X5"  } )
AADD(aCampos,     {"GPS080N12002X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GPS080N12002X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12002X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12002X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12002X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12008X4","FRONTAL PLASTICO TAMPOGRAFADO","PSTEPLN12015X7"  } )
AADD(aCampos,     {"GPS080N12003X5","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12003X5","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12003X5","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12008X4","FRONTAL PLASTICO TAMPOGRAFADO","PSTEPLN12015X7"  } )
AADD(aCampos,     {"GPS080N12003X5","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12013X3         ","Tampografia","PSTEPLN12018X2"  } )
AADD(aCampos,     {"GPS080N12004X7","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12004X7","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GPS080N12004X7","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12004X7","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12004X7","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMFRN12006X0    ","Tampografia","PSRTPLN12004X7"  } )
AADD(aCampos,     {"GPS080N12008X4","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12008X4","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12008X4","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12008X4","Monitor policromático com tela de cristal liquido","ISM 0810S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12008X4","FRONTAL PLASTICO TAMPOGRAFADO","PSTEPLN12015X7"  } )
AADD(aCampos,     {"GPS080N12011X0","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12011X0","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GPS080N12011X0","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12008X4","Placa Controle OSD Capacitivo","PSTEPCN12017X9"  } )
AADD(aCampos,     {"GPS080N12011X0","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12011X0","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GPS080N12011X0","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12013X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12013X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GPS080N12013X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GPS080N12013X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12013X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12013X3","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12008X4","FRONTAL PLASTICO TAMPOGRAFADO","PSTEPLN12015X7"  } )
AADD(aCampos,     {"GPS080N12014X5","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12014X5","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","INFOALN12028X0","Fonte Alimentação","___"  } )
AADD(aCampos,     {"GPS080N12014X5","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12014X5","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GPS080N12014X5","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS080N12014X5","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMFRN12006X0    ","Tampografia","PSRTPLN12004X7"  } )
AADD(aCampos,     {"GPS080N12020X8","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS080N12020X8","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12009X6","Placa Controle OSD Capacitivo","PSTEPCN12019X2"  } )
AADD(aCampos,     {"GPS080N12020X8","Monitor policromático com tela de cristal liquido","ISM 0820S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12042X3","Placa de vídeo","PSTEPCN12018X0"  } )
AADD(aCampos,     {"GPS150N12009X8","Monitor policromático com tela de cristal liquido","ISM-1520","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12006X0","Fonte Alimentação","PSTEPCN12022X8"  } )
AADD(aCampos,     {"GPS150N12009X8","Monitor policromático com tela de cristal liquido","ISM-1520","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GPS150N12009X8","Monitor policromático com tela de cristal liquido","ISM-1520","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPIN12003X5","Placa Inversora","PSTEPCN12008X4"  } )
AADD(aCampos,     {"GPS150N12009X8","Monitor policromático com tela de cristal liquido","ISM-1520","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12013X3","Placa controladora Touch","PSTEPCN12014X5"  } )
AADD(aCampos,     {"GPS150N12009X8","Monitor policromático com tela de cristal liquido","ISM-1520","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12067X3       ","Placa Controle","PSTEPCN12075X8"  } )
AADD(aCampos,     {"GPS150N12009X8","Monitor policromático com tela de cristal liquido","ISM-1520","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12028X0","Tampografia","PSTEPLN12042X6"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12011X0","Fonte Alimentação","PSTEPCN12050X9"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICECMN12001X1","Placa Bypass",""  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPIN12001X1","Placa Inversora","PSTEPCN12005X9"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12021X8","Placa Controladora","PSTEPCN12052X2"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12069X2","Placa de vídeo","PSTEPCN12001X1"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12067X3       ","Placa Controle","PSTEPCN12075X8"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMFRN12011X1","Retrabalho Frontal","PSTEPLN12047X7"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMPMN12012X3","Base Pedestal","PSTEMEN12018X2"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12029X2","Tampografia","PSTEXXN12007X2"  } )
AADD(aCampos,     {"GPS156N12002X3","Monitor policromático com tela de cristal liquido","ISM-1560S","201","Monitor de Vídeo LCD Desktop","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12040X4","Tampografia","PSTEPLN12045X3"  } )
AADD(aCampos,     {"OSW150N1N004X7","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12006X0","Fonte Alimentação","PSTEPCN12022X8"  } )
AADD(aCampos,     {"OSW150N1N004X7","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"OSW150N1N004X7","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"OSW150N1N004X7","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12060X6","PLACA VIDEO","PSTEPCN12053X4"  } )
AADD(aCampos,     {"OSW150N1N006X2","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEFON12006X0","Fonte Alimentação","PSTEPCN12022X8"  } )
AADD(aCampos,     {"OSW150N1N006X2","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPCN12006X0","Placa Controle Remoto ","PSTEPCN12009X6"  } )
AADD(aCampos,     {"OSW150N1N006X2","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPTN12012X1","Placa controladora Touch","PSTEPCN12013X3"  } )
AADD(aCampos,     {"OSW150N1N006X2","Monitor policromático com tela de cristal liquido","TMI-1500S","202","Monitor de Vídeo LCD Open Frame","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPVN12060X6","PLACA VIDEO","PSTEPCN12053X4"  } )
AADD(aCampos,     {"GTISOEN12001X1","Aparelho para autenticação e transmissão de documento fiscal eletrônico, baseado em técnica digital","NSAT - 4200","301","Terminal SAT Fiscal","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICEPPN12001X1","Placa SAT","PSTEPCN12060X7"  } )
AADD(aCampos,     {"GTISOEN12001X1","Aparelho para autenticação e transmissão de documento fiscal eletrônico, baseado em técnica digital","NSAT - 4200","301","Terminal SAT Fiscal","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","PICMTGN12025X5","Tampografia","PSTEPLN12036X5"  } )
AADD(aCampos,     {"GFAFONN12004X7","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12058X3"  } )
AADD(aCampos,     {"GFAFONN12004X7","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12059X5"  } )
AADD(aCampos,     {"GFAFONN12009X6","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12068X5"  } )
AADD(aCampos,     {"GFAFONN12009X6","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12081X0"  } )
AADD(aCampos,     {"GFAFONN12009X6","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12082X2"  } )
AADD(aCampos,     {"GFAFONN12027X0","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D01","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12068X5"  } )
AADD(aCampos,     {"GFAFONN12027X0","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D01","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12081X0"  } )
AADD(aCampos,     {"GFAFONN12027X0","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-D01","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTIC nº 382, de 14.02.2013","","","PSTEPCN12082X2"  } )
AADD(aCampos,     {"GFAFONN12023X3","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-L00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","","PSTEPCN12022X8"  } )
AADD(aCampos,     {"GFAFONN12012X1","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-Z00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","","PSTEPCN12055X8"  } )
AADD(aCampos,     {"GFAFONN12006X0","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-Z00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","","PSTEPCN12055X8"  } )
AADD(aCampos,     {"GFAFONN12021X8","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-Z00","401","Conversor Estático AC-DC","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","","PSTEPCN12055X8"  } )
AADD(aCampos,     {"GFAFONN12024X5","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-G01","401","Conversor Estático AC-DC"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","INCBALN12053X6","",""  } )
AADD(aCampos,     {"GFAFONN12024X5","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital ","NPS-G01","401","Conversor Estático AC-DC"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","","","PSTEPCN12084X6"  } )
AADD(aCampos,     {"GFAFONN12025X7","Conversor estático de corrente contínua (fonte de alimentação), baseado em técnica digital","NPS-G02","402","Conversor Estático DC-DC"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","INCBALI42057X4","",""  } )
AADD(aCampos,     {"GFAFONN12025X7","Conversor estático de corrente contínua (fonte de alimentação), baseado em técnica digital","NPS-G02","402","Conversor Estático DC-DC"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","","","PSTEPCN12085X8"  } )
										 							

dBSelectArea("SZ9")
dbGotop()
For Lk1Next := 1 To Len(aCampos)
				// Verifica se campo tem conteudo
				If !Empty(AllTrim(aCampos[Lk1Next][01]))  // Z9_MODELO
      dBSelectArea("SZ9")
						Reclock("SZ9",.T.)

// AADD(aCampos,  {"01                          ,"02                            ,03                           ,04          ,05                    ,06            ,07                     ,08                           ,09
// AADD(aCampos,  {"Z9_PPBA10"                  ,"Z9_PPBA12"                    ,"Z9_PPBA14"                  ,"Z9_PPBA16" ,"Z9_PPBA18"           ,"Z9_PPBA20"   ,"Z9_PPBA22"            ,"Z9_PPBA24"                  ,"Z9_PPBA26"  } )


						Z9_FILIAL	:= XfILIAL("SZ9")
						SZ9->Z9_PPBA10	:= AllTrim(aCampos[Lk1Next][01]) 	  //  OK-Códigos Produto Incentivado
						SZ9->Z9_PPBA12	:= AllTrim(aCampos[Lk1Next][02]) 	  //  OK-Descrição Produto Incentivado
						SZ9->Z9_PPBA14	:= AllTrim(aCampos[Lk1Next][03]) 	  //  OK-Modelos
						SZ9->Z9_PPBA16	:= AllTrim(aCampos[Lk1Next][04]) 	  //  OK-PPB Classe
			//	SZ9->Z9_PPBA18	:= AllTrim(aCampos[Lk1Next][05]) 	  //  Descrição PPB Classe
						SZ9->Z9_PPBA20	:= AllTrim(aCampos[Lk1Next][06]) 	  //  OK-Portaria PPB
						SZ9->Z9_PPBA22	:= AllTrim(aCampos[Lk1Next][07]) 	  //  OK-Codigo insumo exigido
			   SZ9->Z9_PPBA24	:= AllTrim(aCampos[Lk1Next][08]) 	  //  Descrição do Insumo Exigido
						SZ9->Z9_PPBA26	:= AllTrim(aCampos[Lk1Next][09]) 	  //  OK-Código do  Serviço

						SZ9->Z9_PPBA30	:= Ctod(AllTrim("01/01/2018")) 	  //  OK-Data Inicio
						SZ9->Z9_PPBA32	:= Ctod(AllTrim("31/12/2018")) 	  //  OK-Data Fim						

						MsUnlock()
				Endif		
						
Next Lk1Next


MsgInfo("Processo Atualização Insumos exigidos Concluido com Suceso")
Return(Nil)






