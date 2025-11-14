#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPB0UA2
NITERE

VALIDADO / LIBERADO PARA USO



@param: Nil
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

TABELA 3 - EXEMPLO DE PLANILHA DE ESTOQUE
1. Estoques de produtos acabados em 31/12/2017 e 31/12/2018.


B1_YDESFA9    B1_PPB13,C,5 Classe PPB
B1_DESCF09


Atualiza tabela SB1 Campos:
B1_PPB12   -  PPB Modelo   a partir da tabela SZ8 campo Z8_MODELO. Procura a incidencia do campo  Z8_MODELO na tabela SB5  campo B5_CEME

Caso encontre o campo B5_PPBVALI tera valor de S


------------------------------------------------------------------------------------------ **/
User Function PPB0UA2()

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
Private cPPB0UA21																				:= ""   	//  - Tipos de material a ser considerado
Private cPPB0UA22																				:= ""   	//  - SB9 Armazens a ser considerado
Private dPPB0UA23																				:= NIL   	//  - SB9 - Data fechamento a ser considerada

Private nB9QINI		                   := 0  			// Somatoria Qtde inicial no mes      
Private nB9VINI1	                   := 0  			// Somatoria Sal.ini.do mes em valor  
Private CIDFUNCPPB																		:= "PPB0UA2-PPB_Tab3_Produto_Estoque"
Private aCampos																					:= {}				// Campo: MODELO E DESCRIÇÃO DO MODELO
Private Lk1Next 																				:= 0

//            Z8_MODELO  ,     Z8_MODAPL

MsgInfo("20190301_1347h. Atualiza B1_PPB12   -  PPB Modelo   a partir da tabela SZ8 campo Z8_MODELO. Procura a incidencia do campo  Z8_MODELO na tabela SB5  campo B5_CEME")


// Retira / limpa campos 
dBSelectArea('SB5')
dbSetOrder(1)
dbGotop()
While !eof()
						Reclock("SB5",.F.)
						SB5->B5_PPBVALI := ""
						MsUnlock()
						dbSkip()
Enddo
dBSelectArea('SB5')
dbGotop()						

dBSelectArea('SZ8')
dbGotop()
While !eof()
						dBSelectArea('SB5')
						dbSetOrder(1)
						dbGotop()
						While !eof()
												If !Upper(AllTrim(SZ8->Z8_MODELO))  $ Upper(AllTrim(SB5->B5_CEME))
															dBSelectArea('SB5')
															DBsKIP()
															Loop
												Endif
												// Localizou. Posiciona Tabela SB1 e atualiza campo B1_PPB12   -  PPB Modelo
												dBSelectArea('SB1')
												dbSetOrder(1)
												dbGotop()
												If dbSeek(xFilial("SB1")	+ SB5->B5_COD)
														Reclock("SB1",.F.)
														SB1->B1_PPB12		:= Upper(AllTrim(SZ8->Z8_MODELO))
														SB1->B1_PPB10 	:= "020"		// 1=Não Participa PPB;2=Produto Incentivado;3=Insumo Incentivado                                                                  
														MsUnlock()													// MOVO MODELO   CAMPO B1_PPB10    -  010=Produto Não Incentivado;020=Produto Incentivado;030=Insumo Exigido ,040=Insumo não exigido 
														
														// Atualiza campo B5_PPBVALI tera valor de S
														dBSelectArea('SB5')
														Reclock("SB5",.F.)
														SB5->B5_PPBVALI := "S"
														MsUnlock()
														
												Else
															MsgStop("Não foi possivel localizar SB5->B5_COD " + SB5->B5_COD +  " Na tabela SB1. Codigo não sera tratado ")	
												Endif

												dBSelectArea('SB5')			
												dbSkip()
						Enddo
						dBSelectArea('SZ8')						
						dbSkip()
Enddo




Fun848ClasseProcessa()






MsgInfo("Processamento Concluido")						
Return()



















Static Function Fun848ClasseProcessa()

Local  aCampos																					:= {}				// Campo: MODELO E DESCRIÇÃO DO MODELO

//AADD(aCampos, {"Modelos","PPB Classe"})
AADD(aCampos, {"NSAT - 4200","301"})
AADD(aCampos, {"NMB001","601"})
AADD(aCampos, {"NMB002","601"})
AADD(aCampos, {"NTC 100-C","501"})
AADD(aCampos, {"NTC 100-P","501"})
AADD(aCampos, {"NTC 100-S","501"})
AADD(aCampos, {"NTC100-R","501"})
AADD(aCampos, {"NXC328056","501"})
AADD(aCampos, {"NPS-A00","401"})
AADD(aCampos, {"NPS-B00","401"})
AADD(aCampos, {"NPS-C00","401"})
AADD(aCampos, {"NPS-D00","401"})
AADD(aCampos, {"NPS-D01","401"})
AADD(aCampos, {"NPS-E00","401"})
AADD(aCampos, {"NPS-F00","401"})
AADD(aCampos, {"NPS-G00","401"})
AADD(aCampos, {"NPS-G01","401"})
AADD(aCampos, {"NPS-H00","401"})
AADD(aCampos, {"NPS-I00","401"})
AADD(aCampos, {"NPS-J00","401"})
AADD(aCampos, {"NPS-K00","401"})
AADD(aCampos, {"NPS-L00","401"})
AADD(aCampos, {"NPS-M00","401"})
AADD(aCampos, {"NPS-N00","401"})
AADD(aCampos, {"NPS-O00","401"})
AADD(aCampos, {"NPS-P00","401"})
AADD(aCampos, {"NPS-Q00","401"})
AADD(aCampos, {"NPS-R00","401"})
AADD(aCampos, {"NPS-S00","401"})
AADD(aCampos, {"NPS-T00","401"})
AADD(aCampos, {"NPS-U00","401"})
AADD(aCampos, {"NPS-V00","401"})
AADD(aCampos, {"NPS-W00","401"})
AADD(aCampos, {"NPS-X00","401"})
AADD(aCampos, {"NPS-Y00","401"})
AADD(aCampos, {"NPS-Z00","401"})
AADD(aCampos, {"NTP Q3X","102"})
AADD(aCampos, {"TG 2480","101"})
AADD(aCampos, {"TG 2480H","101"})
AADD(aCampos, {"K80","101"})
AADD(aCampos, {"EPD001","402"})
AADD(aCampos, {"EPD002","402"})
AADD(aCampos, {"NPS-G02","402"})
AADD(aCampos, {"CW0800S","201"})
AADD(aCampos, {"ISM 0800S","201"})
AADD(aCampos, {"ISM 0810S","201"})
AADD(aCampos, {"ISM0820","201"})
AADD(aCampos, {"ISM 0820S","201"})
AADD(aCampos, {"ISM 0830S","201"})
AADD(aCampos, {"ISM-1210S","201"})
AADD(aCampos, {"ISM 1500S","201"})
AADD(aCampos, {"ISM-1510","201"})
AADD(aCampos, {"ISM-1520","201"})
AADD(aCampos, {"ISM-1560E","201"})
AADD(aCampos, {"ISM-1560S","201"})
AADD(aCampos, {"TMI 0700","202"})
AADD(aCampos, {"TMI-0800S","202"})
AADD(aCampos, {"TMI 0810S","202"})
AADD(aCampos, {"TMI 0820S","202"})
AADD(aCampos, {"TMI 0830S","202"})
AADD(aCampos, {"TMI 0840","202"})
AADD(aCampos, {"TMI-1040S","202"})
AADD(aCampos, {"TMI-1210S","202"})
AADD(aCampos, {"TMI-1500S","202"})
AADD(aCampos, {"TMI 1560","202"})
AADD(aCampos, {"TMI 1700S","202"})
AADD(aCampos, {"TMI-1720S","202"})
AADD(aCampos, {"D32I","302"})
AADD(aCampos, {"TAN15-01","302"})
AADD(aCampos, {"TMF 101","302"})
AADD(aCampos, {"TMF 101 / B","302"})
AADD(aCampos, {"TMF 101 / C","302"})
AADD(aCampos, {"TMF 101 / D","302"})
AADD(aCampos, {"TMF 101 / I","302"})
AADD(aCampos, {"TMF 101 / IB","302"})
AADD(aCampos, {"TMF 101/IBL","302"})
AADD(aCampos, {"TMF 101 / IC","302"})
AADD(aCampos, {"TMF 101 / IL","302"})
AADD(aCampos, {"TMF 101 / IS","302"})
AADD(aCampos, {"TMF 101 / L","302"})
AADD(aCampos, {"TMF-1510","302"})
AADD(aCampos, {"TMF-1520","302"})
AADD(aCampos, {"TNA 156","302"})
AADD(aCampos, {"NITS-084CP","503"})
AADD(aCampos, {"NITS-121CP","503"})
AADD(aCampos, {"NITS-150CP","503"})
AADD(aCampos, {"NITS-156CP","503"})
AADD(aCampos, {"NTK 1560W-R5","503"})
AADD(aCampos, {"NTK-101-R5","503"})
AADD(aCampos, {"NTK-1500-R5","503"})
AADD(aCampos, {"NTK-1500-SAW","503"})
AADD(aCampos, {"NTK-1500S-R5","503"})
AADD(aCampos, {"NTK-1850W-R5","503"})


dBSelectArea("SZ8")
dbGotop()
For Lk1Next := 1 To Len(aCampos)
				// Verifica se campo tem conteudo
    dBSelectArea("SZ8")
				dbGotop()
				While !eof()
										If Upper(AllTrim(aCampos[Lk1Next][01]))  $ SZ8->Z8_MODELO
      						dBSelectArea("SZ8")
												Reclock("SZ8",.F.)
												SZ8->Z8_CLASSE					:= AllTrim(aCampos[Lk1Next][02]) 	  // 	Observação	"   })
												MsUnlock()
												Exit
										Endif
										dBSelectArea("SZ8")
										dbSkip()
				Enddo
Next Lk1Next		

Return()
								
		
			
			
			
			
			
					
								
								
								
								
								
