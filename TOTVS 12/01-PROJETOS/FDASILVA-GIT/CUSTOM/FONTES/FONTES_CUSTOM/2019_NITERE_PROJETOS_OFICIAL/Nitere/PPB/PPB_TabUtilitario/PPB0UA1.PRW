#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} PPB0UA1
NITERE

@param: Nil
@author: Prima - Paulo Melo
@since: 12/02/2019
@version:  1.1
@Uso: Prima Projetos - Direitos Reservados

TABELA 3 - EXEMPLO DE PLANILHA DE ESTOQUE
1. Estoques de produtos acabados em 31/12/2017 e 31/12/2018.





PPB0UA1




------------------------------------------------------------------------------------------ **/
User Function PPB0UA1()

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
Private cPPB0UA11																				:= ""   	//  - Tipos de material a ser considerado
Private cPPB0UA12																				:= ""   	//  - SB9 Armazens a ser considerado
Private dPPB0UA13																				:= NIL   	//  - SB9 - Data fechamento a ser considerada

Private nB9QINI		                   := 0  			// Somatoria Qtde inicial no mes      
Private nB9VINI1	                   := 0  			// Somatoria Sal.ini.do mes em valor  
Private CIDFUNCPPB																		:= "PPB0UA1-PPB_Tab3_Produto_Estoque"
Private aCampos																					:= {}				// Campo: MODELO E DESCRIÇÃO DO MODELO
Private Lk1Next 																				:= 0

//            ZZJ_MODELO  ,     ZZJ_MODAPL

MsgInfo("Sera iniciado processo para popular campos  ZZJ_MODELO  ,ZZJ_MODAPL")



// AADD(aCampos, { "Modelos","Descrição (Aplicação)"   })
AADD(aCampos, { "NSAT-4200","Autenticador e transmissor de cupons fiscais"   })
AADD(aCampos, { "NMB001","Placa Motherboard"   })
AADD(aCampos, { "NMB002","Placa Motherboard"   })
AADD(aCampos, { "NTC 100-C","Placa Controladora tela sensível ao toque tecnologia resistiva"   })
AADD(aCampos, { "NTC 100-P","Placa Controladora tela sensível ao toque  tecnologia capacitiva projetada"   })
AADD(aCampos, { "NTC 100-S","Placa Controladora tela sensível ao toque  tecnologia  SAW"   })
AADD(aCampos, { "NTC100-R","Placa Controladora tela sensível ao toque  tecnologia  resistiva"   })
AADD(aCampos, { "NXC328056","Placa Controladora tela sensível ao toque  tecnologia capacitiva projetada"   })
AADD(aCampos, { "NPS-A00","Carregador de Notebook"   })
AADD(aCampos, { "NPS-B00","All in One"   })
AADD(aCampos, { "NPS-C00","Fonte de alimentação para terminais de transferencia eletrônica de débito e crédito"   })
AADD(aCampos, { "NPS-D00","Fonte de alimentação para terminais de automação bancária (ATM)"   })
AADD(aCampos, { "NPS-D01","Fonte de alimentação para terminais de automação bancária (ATM)"   })
AADD(aCampos, { "NPS-E00","Fonte de alimentação para tablet"   })
AADD(aCampos, { "NPS-F00","Fonte de alimentação para celular"   })
AADD(aCampos, { "NPS-G00","Fonte alimentação para Desktop PC"   })
AADD(aCampos, { "NPS-G01","Fonte alimentação para Desktop PC"   })
AADD(aCampos, { "NPS-H00","Produtos de Informática Sem PPB Específico"   })
AADD(aCampos, { "NPS-I00","Fonte de alimentação para sistemas de iluminação"   })
AADD(aCampos, { "NPS-J00","Fonte de alimentação para equipamento médico"   })
AADD(aCampos, { "NPS-K00","Fonte de alimentação para equipamentos de segurança"   })
AADD(aCampos, { "NPS-L00","Fonte de alimentação pata equipamento de acesso"   })
AADD(aCampos, { "NPS-M00","Fonte de alimentação para relógio eletrônico de ponto"   })
AADD(aCampos, { "NPS-N00","Fonte de alimentação para central de alarme"   })
AADD(aCampos, { "NPS-O00","Fonte de alimentação para balaça eletrônica"   })
AADD(aCampos, { "NPS-P00","Fonte de alimentação para automação comercial"   })
AADD(aCampos, { "NPS-Q00","Fonte de alimentação para terminal de auto atendimento"   })
AADD(aCampos, { "NPS-R00","Fonte de alimentação para servidor de mídia"   })
AADD(aCampos, { "NPS-S00","Fonte de alimentação para servidor de dados"   })
AADD(aCampos, { "NPS-T00","Fonte de alimentação para equipamento eletro médico"   })
AADD(aCampos, { "NPS-U00","Fontede alimentação para respirador pulmonar"   })
AADD(aCampos, { "NPS-V00","Fonte de alimentação para painel digital sinalização"   })
AADD(aCampos, { "NPS-W00","Fonte de alimentação para monitor de sinal biologicos"   })
AADD(aCampos, { "NPS-X00","Fonte de alimentação para impressora impacto"   })
AADD(aCampos, { "NPS-Y00","Fonte de alimentação para impressora tinta"   })
AADD(aCampos, { "NPS-Z00","Fonte de alimentação para impressora termica"   })
AADD(aCampos, { "NTP Q3X","Impressora térmica Q3X"   })
AADD(aCampos, { "TG 2480","Impressora térmica TG2480"   })
AADD(aCampos, { "EPD001","Conversor DC/DC"   })
AADD(aCampos, { "EPD002","Conversor DC/DC"   })
AADD(aCampos, { "NPS-G02","Fonte de alimentação para desktop Pc"   })
AADD(aCampos, { "CW0800S","Monito LCD 8 POL, envolvido com uma carcaça plástica. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB."   })
AADD(aCampos, { "ISM 0800S","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB."   })
AADD(aCampos, { "ISM 0810S","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB."   })
AADD(aCampos, { "ISM 0820","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB."   })
AADD(aCampos, { "ISM 0820S","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB."   })
AADD(aCampos, { "ISM 0830S","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB."   })
AADD(aCampos, { "ISM 1210S","Monitor LCD 12,1 Pol, acabamento plástico ABS. Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade, leitor de cartão e display de cliente opcionais. Fonte de alimentação integrada"   })
AADD(aCampos, { "ISM 1500S","Monitor LCD 15 Pol acabamento plastico ABS.Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade, leitor de cartão e display de cliente opcionais. Fonte de alimentação."   })
AADD(aCampos, { "ISM-1510","Monitor 15 Pol, TST resistica 5 fios sem display de clientes"   })
AADD(aCampos, { "ISM-1520","Monitor 15 Pol, TST resistica 5 fios com display de clientes"   })
AADD(aCampos, { "ISM-1560E","Monitor 15.6 pol, tecnologia TST PCAP (capacitiva projetada)"   })
AADD(aCampos, { "ISM 1560S","Monitor 15.6 pol, tecnologia TST PCAP (capacitiva projetada) fonte externa"   })
AADD(aCampos, { "TMI 0700","Monitor 7 Pol, TST resistiva 5 fios"   })
AADD(aCampos, { "TMI 0800S","Monitor LCD 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "TMI 0810S","Monitor 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "TMI 0820S","Monitor 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "TMI 0830S","Monitor 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "TMI 0840","Monitor 8 Pol, TST resistiva 5 fios"   })
AADD(aCampos, { "TMI 1040S","Monitor LCD 10,4 pol open frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "TMI 1210S","Monitor LCD 12,1 Pol,  Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade e/ou vidro vandálico."   })
AADD(aCampos, { "TMI 1500S","Monitor LCD 15 Pol acabamento plastico ABS.Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade"   })
AADD(aCampos, { "TMI 1560","Monitor 15.6 Pol, tecnologia TST PCAP (capacitiva projetada)"   })
AADD(aCampos, { "TMI 1700S","Monitor 17 POL  Open-Frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "TMI 1720S","Monitor 17 POL com ou sem tela sensível ao toque, opcionalmente comercializado com tela privacidade e/ou vidro vandálico"   })
AADD(aCampos, { "ARIS G0-P",""   })
AADD(aCampos, { "ARIS G2",""   })
AADD(aCampos, { "D32I",""   })
AADD(aCampos, { "TAN15-01",""   })
AADD(aCampos, { "TMF 101",""   })
AADD(aCampos, { "TMF 101/B",""   })
AADD(aCampos, { "TMF 101/C",""   })
AADD(aCampos, { "TMF 101/D",""   })
AADD(aCampos, { "TMF 101/I",""   })
AADD(aCampos, { "TMF 101/IB",""   })
AADD(aCampos, { "TMF 101/IBL",""   })
AADD(aCampos, { "TMF 101/IC",""   })
AADD(aCampos, { "TMF 101/IL",""   })
AADD(aCampos, { "TMF 101/IS",""   })
AADD(aCampos, { "TMF 101/L",""   })
AADD(aCampos, { "TMF 1510",""   })
AADD(aCampos, { "TMF-1520",""   })
AADD(aCampos, { "TNA 156",""   })
AADD(aCampos, { "ARIS G0-B",""   })
AADD(aCampos, { "ARIS G0-P",""   })
AADD(aCampos, { "ARIS G2",""   })
AADD(aCampos, { "ARIS MIRA 18",""   })
AADD(aCampos, { "ARIS MIRA P",""   })
AADD(aCampos, { "DISPLAY DIGITAL D32I",""   })
AADD(aCampos, { "NITS-084CP",""   })
AADD(aCampos, { "NITS-121CP",""   })
AADD(aCampos, { "NITS-150CP",""   })
AADD(aCampos, { "NITS-156CP",""   })
AADD(aCampos, { "NTK 1560W-R5",""   })
AADD(aCampos, { "NTK-101-R5",""   })
AADD(aCampos, { "NTK-1500-R5",""   })
AADD(aCampos, { "NTK-1500-SAW",""   })
AADD(aCampos, { "NTK-1500S-R5",""   })
AADD(aCampos, { "NTK-1850W-R5",""   })


dBSelectArea('ZZJ')
dbGotop()
For Lk1Next := 1 To Len(aCampos)
				// Verifica se campo tem conteudo
				If Empty(AllTrim(aCampos[Lk1Next][01]))  // ZZJ_MODELO
							Loop
				Endif			

						Reclock("ZZJ",.T.)
						ZZJ_FILIAL	:= XfILIAL("ZZJ")
						ZZJ_MODELO	:= Upper(AllTrim(aCampos[Lk1Next][01])) 
						ZZJ_MODAPL	:= AllTrim(aCampos[Lk1Next][02]) 						
						MsUnlock()
						
Next Lk1Next


MsgInfo("Processo Concluido com Suceso")                                                        ¶
Return(Nil)

