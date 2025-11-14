#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPB0UA3
NITERE

@param: Nil
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

TABELA 1 - EXEMPLO DE PLANILHA DE INSUMOS 
B1_PPB13     = A=Conjunto;B=Placas;C=Impressoras;D=Monitor





PPB0UA3


B5_PPBVALI,C,1

------------------------------------------------------------------------------------------ **/
User Function PPB0UA3()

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
Private cPPB0UA31																				:= ""   	//  - Tipos de material a ser considerado
Private cPPB0UA32																				:= ""   	//  - SB9 Armazens a ser considerado
Private dPPB0UA33																				:= NIL   	//  - SB9 - Data fechamento a ser considerada

Private nB9QINI		                   := 0  			// Somatoria Qtde inicial no mes      
Private nB9VINI1	                   := 0  			// Somatoria Sal.ini.do mes em valor  
Private CIDFUNCPPB																		:= "PPB0UA3-PPB_Tab3_Produto_Estoque"
Private aCampos																					:= {}				// Campo: MODELO E DESCRIÇÃO DO MODELO
Private Lk1Next 																				:= 0


MsgInfo("Sera iniciado processo para popular campos  B1_PPB13     = A=Conjunto;B=Placas;C=Impressoras;D=Monitor")

AADD(aCampos, { "D=Monitor","PSTEPCN12019X2"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12018X0"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12017X9"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12014X5"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12001X1"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12008X4"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12075X8"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12052X2"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12079X7"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12076X1"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12077X3"   })
AADD(aCampos, { "D=Monitor","PSTEPCN12078X5"   })

AADD(aCampos, { "C=Impressoras","PSTEPCN12015X7"   })
AADD(aCampos, { "C=Impressoras","INPTIMI42002X3"   })
AADD(aCampos, { "C=Impressoras","INPTIMI42003X5"   })

AADD(aCampos, { "B=Placas","PSTEPCN12014X5"   })
AADD(aCampos, { "B=Placas","PSTEPCN12013X3"   })

AADD(aCampos, { "A=Conjunto","PSTEPCN12079X7"   })


dBSelectArea("SB1")
dbSetOrder(1)
dbGotop()
For Lk1Next := 1 To Len(aCampos)
												dBSelectArea('SB1')
												dbSetOrder(1)
												dbGotop()
												If dbSeek(xFilial("SB1")	+ AllTrim( aCampos[Lk1Next][02]))
														Reclock("SB1",.F.)
														SB1->B1_PPB13		:= Substr(aCampos[Lk1Next][01],1,1)     // A=Conjunto;B=Placas;C=Impressoras;D=Monitor
														SB1->B1_PPB10 	:= "3"		// 1=Não Participa PPB;2=Produto Incentivado;3=Insumo Incentivado                                                                  
														MsUnlock()
												Else
												  MsgBox("SB1-. Não foi popssivel encontrar em SB1 codigo  " + AllTrim( aCampos[Lk1Next][02]) )
												Endif
Next Lk1Next



MsgInfo("Processo Concluido com Sucesso  -   TABELA 1 - EXEMPLO DE PLANILHA DE INSUMOS ")
Return(Nil)

