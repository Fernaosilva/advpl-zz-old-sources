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

//            Z8_MODELO  ,     Z8_MODAPL

MsgInfo("20190301_Reload. Sera iniciado processo para popular campos  Z8_MODELO  ,Z8_MODAPL")


// DESATIVADO EM 25/02/2019
// AADD(aCampos, { "Modelos","Descrição (Aplicação)"   })
/*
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
*/




// 															Z8_MODELO					Z8_MODAPL     Z8_PORTNI 	        
// 																	01	           02             03                 04                 05                 06                        07                08         09
AADD(aCampos, {"Modelos"," Descrição","Portaria Nitere","Portaria PPB","2º Portaria PPB","Descrição (Aplicação)","IPI Incentivado","% IPI","Observação	"})
AADD(aCampos, {"NSAT-4200","Aparelho para autenticação e transmissão de documento fiscal eletrônico, baseado em técnica digital","78, de 22/01/2016 DOU 25/01/2016","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Autenticador e transmissor de cupons fiscais","","","	"   })
AADD(aCampos, {"NMB001","Circuito impresso com componentes elétricos e eletrônicos montado do tipo placa mãe (“motherboard”)","1146, de 16/12/2015 DOU 17/12/2015","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Motherboard","","","	"   })
AADD(aCampos, {"NMB002","Circuito impresso com componentes elétricos e eletrônicos montado do tipo placa mãe (“motherboard”)","1146, de 16/12/2015 DOU 17/12/2015","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Motherboard","","","	"   })
AADD(aCampos, {"NTC 100-C","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","1139, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Controladora tela sensível ao toque tecnologia resistiva","","","	"   })
AADD(aCampos, {"NTC 100-P","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","1139, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Controladora tela sensível ao toque  tecnologia capacitiva projetada","","","	"   })
AADD(aCampos, {"NTC 100-S","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","1139, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Controladora tela sensível ao toque  tecnologia  SAW","","","	"   })
AADD(aCampos, {"NTC100-R","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","1139, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Controladora tela sensível ao toque  tecnologia  resistiva","","","	"   })
AADD(aCampos, {"NXC328056","Circuito impresso com componentes elétricos e eletrônicos, montados, para monitor de vídeo, com função de controle de tela sensível a toque","1139, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCT nº 214, de 20.11.2006","","Placa Controladora tela sensível ao toque  tecnologia capacitiva projetada","","","	"   })
AADD(aCampos, {"NPS-A00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCT nº 177, de 28.08.2008","Carregador de Notebook","","","	"   })
AADD(aCampos, {"NPS-B00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCTIC nº 69, de 11.10.2017","All in One","","","	"   })
AADD(aCampos, {"NPS-C00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCTIC nº 35, de 07.02.2013","Fonte de alimentação para terminais de transferencia eletrônica de débito e crédito","","","	"   })
AADD(aCampos, {"NPS-D00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCTIC nº 41, de 14.02.2013","Fonte de alimentação para terminais de automação bancária (ATM)","","","	"   })
AADD(aCampos, {"NPS-D01","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCTIC nº 41, de 14.02.2013","Fonte de alimentação para terminais de automação bancária (ATM)","","","	"   })
AADD(aCampos, {"NPS-E00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCTI nº 296 de 11.09.2015","Fonte de alimentação para tablet","","","	"   })
AADD(aCampos, {"NPS-F00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Portaria Interministerial MDIC/MCTI nº 149, de 26.06.2012","Fonte de alimentação para celular","","","	"   })
AADD(aCampos, {"NPS-G00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","Fonte alimentação para Desktop PC","","","	"   })
AADD(aCampos, {"NPS-G01","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","Fonte alimentação para Desktop PC","","","	"   })
////   ERRO AADD(aCampos, {"NPS-H00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","",""Produtos de Informática Sem PPB Específico"","","","	"   })
AADD(aCampos, {"NPS-I00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), basedo em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para sistemas de iluminação","","","	"   })
AADD(aCampos, {"NPS-J00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para equipamento médico","","","	"   })
AADD(aCampos, {"NPS-K00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para equipamentos de segurança","","","	"   })
AADD(aCampos, {"NPS-L00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação pata equipamento de acesso","","","	"   })
AADD(aCampos, {"NPS-M00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para relógio eletrônico de ponto","","","	"   })
AADD(aCampos, {"NPS-N00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para central de alarme","","","	"   })
AADD(aCampos, {"NPS-O00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para balaça eletrônica","","","	"   })
AADD(aCampos, {"NPS-P00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para automação comercial","","","	"   })
AADD(aCampos, {"NPS-Q00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para terminal de auto atendimento","","","	"   })
AADD(aCampos, {"NPS-R00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para servidor de mídia","","","	"   })
AADD(aCampos, {"NPS-S00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para servidor de dados","","","	"   })
AADD(aCampos, {"NPS-T00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para equipamento eletro médico","","","	"   })
AADD(aCampos, {"NPS-U00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fontede alimentação para respirador pulmonar","","","	"   })
AADD(aCampos, {"NPS-V00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para painel digital sinalização","","","	"   })
AADD(aCampos, {"NPS-W00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para monitor de sinal biologicos","","","	"   })
AADD(aCampos, {"NPS-X00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para impressora impacto","","","	"   })
AADD(aCampos, {"NPS-Y00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para impressora tinta","","","	"   })
AADD(aCampos, {"NPS-Z00","Conversor estático de corrente alternada para corrente contínua (fonte de alimentação), baseado em técnica digital","219, de 10/04/2015 DOU 13/04/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Fonte de alimentação para impressora termica","","","	"   })
AADD(aCampos, {"NTP Q3X","Impressora térmica","1229, de 12/11/2014 DOU 13/11/2014","Portaria Interministerial MDIC/MCT nº 158, de 22.06.2011","","Impressora térmica Q3X","","","	"   })
AADD(aCampos, {"TG 2480","Impressora térmica","1229, de 12/11/2014 DOU 13/11/2014","Portaria Interministerial MDIC/MCT nº 158, de 22.06.2011","","Impressora térmica TG2480","","","	"   })
AADD(aCampos, {"EPD001","Conversor estático de corrente contínua (fonte de alimentação), baseado em técnica digital","67, de 21/01/2016 DOU 22/01/2016","Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Conversor DC/DC","","","	"   })
AADD(aCampos, {"EPD002","Conversor estático de corrente contínua (fonte de alimentação), baseado em técnica digital","67, de 21/01/2016 DOU 22/01/2016","Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","Conversor DC/DC","","","	"   })
AADD(aCampos, {"NPS-G02","Conversor estático de corrente contínua (fonte de alimentação), baseado em técnica digital","67, de 21/01/2016 DOU 22/01/2016","Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012"," Portaria Interministerial MDIC/MCTI nº 270, de 29.11.2012","Fonte de alimentação para desktop Pc","","","	"   })
AADD(aCampos, {"CW0800S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monito LCD 8 POL, envolvido com uma carcaça plástica. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB.","","","	"   })
AADD(aCampos, {"ISM 0800S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB.","","","	"   })
AADD(aCampos, {"ISM 0810S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB.","","","	"   })
AADD(aCampos, {"ISM 0820","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB.","","","	"   })
AADD(aCampos, {"ISM 0820S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB.","","","	"   })
AADD(aCampos, {"ISM 0830S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monito LCD 8 POL. Opcionalmente comercializado com tela sensível ao toque, opcional entrada de video analógica (VGA). Fonte de alimentação externa. Cabo AC. Cabo USB.","","","	"   })
AADD(aCampos, {"ISM 1210S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor LCD 12,1 Pol, acabamento plástico ABS. Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade, leitor de cartão e display de cliente opcionais. Fonte de alimentação integrada","","","	"   })
AADD(aCampos, {"ISM 1500S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor LCD 15 Pol acabamento plastico ABS.Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade, leitor de cartão e display de cliente opcionais. Fonte de alimentação.","","","	"   })
AADD(aCampos, {"ISM-1510","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 15 Pol, TST resistica 5 fios sem display de clientes","","","	"   })
AADD(aCampos, {"ISM-1520","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 15 Pol, TST resistica 5 fios com display de clientes","","","	"   })
AADD(aCampos, {"ISM-1560E","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 15.6 pol, tecnologia TST PCAP (capacitiva projetada)","","","	"   })
AADD(aCampos, {"ISM 1560S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 15.6 pol, tecnologia TST PCAP (capacitiva projetada) fonte externa","","","	"   })
AADD(aCampos, {"TMI 0700","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 7 Pol, TST resistiva 5 fios","","","	"   })
AADD(aCampos, {"TMI 0800S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor LCD 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"TMI 0810S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"TMI 0820S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"TMI 0830S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 8 Pol open-frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"TMI 0840","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 8 Pol, TST resistiva 5 fios","","","	"   })
AADD(aCampos, {"TMI 1040S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor LCD 10,4 pol open frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"TMI 1210S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor LCD 12,1 Pol,  Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade e/ou vidro vandálico.","","","	"   })
AADD(aCampos, {"TMI 1500S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor LCD 15 Pol open-frame. Opcionalmente comercializado com tela sensilvel ao toque. Entrada vídeo analógica (VGA), opcionalmente vídeo composto. Opcionamente comercializado com tela de privacidade e/ou vidro vandalicos.","","","	"   })
AADD(aCampos, {"TMI 1560","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 15.6 Pol, tecnologia TST PCAP (capacitiva projetada)","","","	"   })
AADD(aCampos, {"TMI 1700S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 17 POL  Open-Frame. Opcionalmente comercializado com tela sensível ao toque, entrada de vído composto, tela de privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"TMI 1720S","Monitor policromático com tela de cristal liquido","333, de 18/05/2012 DOU 21/05/2012","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Monitor 17 POL com ou sem tela sensível ao toque, opcionalmente comercializado com tela privacidade e/ou vidro vandálico","","","	"   })
AADD(aCampos, {"ARIS G0-P","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 18.5 Pol, com microcomputador, tela sensível ao toque, impressora termica","","","	"   })
AADD(aCampos, {"ARIS G2","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 15.6 Pol, com microcomputador, tela sensível ao toque, impressora termica","","","	"   })
AADD(aCampos, {"D32I","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 32 Pol, tela sensível ao toque","","","	"   })
AADD(aCampos, {"TAN15-01","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 15 Pol, com microcomputador, tela sensível ao toque, impressora termica","","","	"   })
AADD(aCampos, {"TMF 101","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, fonte de alimentação, cabo AC","","","	"   })
AADD(aCampos, {"TMF 101/B","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol,placa mãe, tela sensível ao toque, leitor biometrico","","","	"   })
AADD(aCampos, {"TMF 101/C","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol,placa mãe, tela sensível ao toque, leitor de cartão magnético","","","	"   })
AADD(aCampos, {"TMF 101/D","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, display de cliente, fonte de alimentação, cabo AC","","","	"   })
AADD(aCampos, {"TMF 101/I","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque,impressora termica.","","","	"   })
AADD(aCampos, {"TMF 101/IB","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, impressora térmica, leitor biométrico","","","	"   })
AADD(aCampos, {"TMF 101/IBL","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, impressora térmica, leitor biométrico, monitor 8 Pol externo","","","	"   })
AADD(aCampos, {"TMF 101/IC","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, impressora térmica, cartão magnético","","","	"   })
AADD(aCampos, {"TMF 101/IL","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, impressora térmica, monitor externo de 8 Pol","","","	"   })
AADD(aCampos, {"TMF 101/IS","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, impressora térmica, leito de código de barras multifeixe","","","	"   })
AADD(aCampos, {"TMF 101/L","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 10.1 Pol, placa mãe, tela sensível ao toque, monitor externo de 8 Pol","","","	"   })
AADD(aCampos, {"TMF 1510","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento não bancário 15 Pol tecnologia TST resistica 5 fios sem display de cliente","","","	"   })
AADD(aCampos, {"TMF-1520","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento não bancário 15 Pol tecnologia TST resistica 5 fios com display de cliente","","","	"   })
AADD(aCampos, {"TNA 156","Terminal de auto-atendimento para uso não bancário","573, de 09/08/2012 DOU 10/08/2012","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto atendimento 15.6 Pol, tela sensível ao toque, teclado anti-vandálico PinPad","","","	"   })
AADD(aCampos, {"ARIS G0-B","Terminal de autoatendimento bancário","1140, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal com monitor de 18.5 Pol com tela sensível ao toque, unidade de processamento (CPU) nacional, gabinete metálico e/ou plástico nacional, impressora nacional, monitor de vídeo samsung ou LG","","","	"   })
AADD(aCampos, {"ARIS G0-P","Terminal de autoatendimento bancário","1140, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto-atendimento com monitor de 18.5 Pol com tela sensível ao toque, unidade de processamento (CPU) nacional, gabinete metálico nacional, impressora térmica nacional, monitor de vídeo","","","	"   })
AADD(aCampos, {"ARIS G2","Terminal de autoatendimento bancário","1140, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de auto-atendimento com monitor de 15.6 Pol com tela sensível ao toque, unidade de processamento (CPU) nacional, gabinete metálico nacional, impressora térmica nacional, monitor de vídeo","","","	"   })
AADD(aCampos, {"ARIS MIRA 18","Terminal de autoatendimento bancário","1140, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal com monitor de 18.5 Pol com tela sensível ao toque, unidade de processamento (CPU) nacional, gabinete metálico e/ou plástico nacional, impressora nacional, monitor de vídeo nacional e pin-pad nacional","","","	"   })
AADD(aCampos, {"ARIS MIRA P","Terminal de autoatendimento bancário","1140, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal com monitor de 18.5 Pol com tela sensível ao toque, unidade de processamento (CPU) nacional, gabinete metálico e/ou plástico nacional, impressora nacional, monitor de vídeo nacional e pin-pad nacional","","","	"   })
AADD(aCampos, {"DISPLAY DIGITAL D32I","Terminal de autoatendimento bancário","1140, de 04/11/2013 DOU 05/11/2013","Portaria Interministerial MDIC/MCTI nº 382, de 30.12.2013","","Terminal de autoatendimento com LCD 32 POL, tela sensível ao toque","","","	"   })
AADD(aCampos, {"NITS-084CP","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 8.4 Pol tecnologia capacitiva projetada(PCAP), placa controladora montada. Interface de comunicação: USB, RS232, RS232 TTL, PS2, I2C. Opcionalmente comercializado com cabo de dados interno ou externo","","","	"   })
AADD(aCampos, {"NITS-121CP","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 12,1 Pol tecnologia capacitiva projetada(PCAP), placa controladora montada. Interface de comunicação: USB, RS232, RS232 TTL, PS2, I2C. Opcionalmente comercializado com cabo de dados interno ou externo","","","	"   })
AADD(aCampos, {"NITS-150CP","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 15 Pol tecnologia capacitiva projetada(PCAP), placa controladora montada, cabo USB","","","	"   })
AADD(aCampos, {"NITS-156CP","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 15.6 Pol tecnologia capacitiva projetada(PCAP), placa controladora montada. Interface de comunicação: USB, RS232, RS232 TTL, PS2, I2C. Opcionalmente comercializado com cabo de dados interno ou externo","","","	"   })
AADD(aCampos, {"NTK 1560W-R5","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto controladora TST Widescreen 15.6 Pol Resistivo 5 fios, cabo USB","","","	"   })
AADD(aCampos, {"NTK-101-R5","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto controladora TST 10.1 POL Resistivo 5 fios, cabo USB","","","	"   })
AADD(aCampos, {"NTK-1500-R5","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 15 Pol  tecnologia resistiva 5 fios, com controladora e cabo USB","","","	"   })
AADD(aCampos, {"NTK-1500-SAW","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 15 Pol tecnologia SAW, placa controladora e cabo USB","","","	"   })
AADD(aCampos, {"NTK-1500S-R5","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto tela sensível ao toque 15 Pol tecnologia resistiva 5 fios, placa controladora e cabo USB","","","	"   })
AADD(aCampos, {"NTK-1850W-R5","Unidade de entrada tipo tela sensível ao toque (touchscreen) para superposição em monitor de vídeo, apresentada com placa controladora e cabo de dados","412, de 12/06/2015 DOU 15/06/2015","Portaria Interministerial MDIC/MCTI nº 317, de 25.09.2015","","Conjunto controladora TST Widescreen 18.5 Pol Resistivo 5 fios","","","	"   })

										 							

dBSelectArea("SZ8")
dbGotop()
For Lk1Next := 1 To Len(aCampos)
				// Verifica se campo tem conteudo
				If !Empty(AllTrim(aCampos[Lk1Next][01]))  // Z8_MODELO
					//														1																				2																										3																																4																													5																																6																																					7																													8																					9	
				// AADD(aCampos, {"Z8_MODELO - Modelos","Z8_MODAPL -  Descrição","Z8_PORTNI  - Portaria Nitere","Z8_POPPB   - Portaria PPB","Z8_POPPB2  - 2º Portaria PPB","Z8_DESCPI - Descrição (Aplicação)","Z8_IPIINC-IPI Incentivado","Z8_IPIVAL - % IPI","Observação	"   })

      dBSelectArea("SZ8")
						Reclock("SZ8",.T.)
						Z8_FILIAL	:= XfILIAL("SZ8")
						SZ8->Z8_MODELO		:= AllTrim(aCampos[Lk1Next][01]) 	  //  - Modelos","
						SZ8->	Z8_MODAPL	:= AllTrim(aCampos[Lk1Next][02]) 	  //  -  Descrição","
						SZ8->Z8_PORTNI		:= AllTrim(aCampos[Lk1Next][03]) 	  //   - Portaria Nitere","
						SZ8->Z8_POPPB			:= AllTrim(aCampos[Lk1Next][04]) 	  //    - Portaria PPB","
						SZ8->Z8_POPPB2		:= AllTrim(aCampos[Lk1Next][05]) 	  //   - 2º Portaria PPB","
						SZ8->Z8_DESCPI		:= AllTrim(aCampos[Lk1Next][06]) 	  //  - Descrição (Aplicação)","
						SZ8->Z8_IPIINC		:= AllTrim(aCampos[Lk1Next][07]) 	  // -IPI Incentivado","
						SZ8->Z8_IPIVAL		:= Val(AllTrim(aCampos[Lk1Next][08]))  	  //  - % IPI","
						SZ8->Z8_OBS					:= AllTrim(aCampos[Lk1Next][09]) 	  // 	Observação	"   })
						MsUnlock()
				Endif		
						
Next Lk1Next


MsgInfo("Processo Concluido com Suceso")
Return(Nil)










Static Function Fun848ClasseProcessa()

Local  aCampos																					:= {}				// Campo: MODELO E DESCRIÇÃO DO MODELO

AADD(aCampos, {"Modelos","PPB Classe"})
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
										If Upper(AllTrim(aCampos[Lk1Next][02]))  $ SZ8->Z8_MODELO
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










				
				
