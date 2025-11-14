#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³MT1220GRV ³AUTOR: ³Michele Silva          ³DATA: ³ 26/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ PE que grava o numero da PAR da SC nos pedidos de compra   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada pela rotina MATA121 / MATA120                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Compras - Crown Alumínio		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador   ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³226406 ³ Chamado para atualizar o numero da   ³±±
±±³               ³        ³       ³ PAR no pedido de compra.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³18/07/13³275364 ³ PROJETO A009/13 SEA - Atualiza todos ³±±
±±³               ³        ³       ³ os itens do Pedido		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³30/04/15³320980 ³ Nao executa quando for Autorizacao de³±±
±±³               ³        ³       ³ os Entrega				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Amanda Silva   ³20/07/2017³ 364791 ³ Chamado para liberação do comprador preencher ³±±
±±³               ³        ³       ³observação no pedido de compra, quando vem da SC         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT120FIM()

Local _aAreaAnt := GetArea()
Local _aAreaSC1 := SC1->(GetArea())
Local _aAreaSC7 := SC7->(GetArea())
Local nOpcao    := PARAMIXB[1]   // Opção Escolhida pelo usuario
Local cNumPC    := PARAMIXB[2]   // Numero do Pedido de Compras
Local nOpcA     := PARAMIXB[3]   // Indica se a ação foi Cancelada = 0  ou Confirmada = 1.

If nOpcA == 1
	
	If FUNNAME() = "EICPO400"

		dbSelectArea("SC1")
		dbSetOrder(1)
		If dbSeek(xFilial("SC1")+SW0->W0_C1_NUM+SW1->W1_POSICAO)
			If Reclock("SC7",.F.)
				SC7->C7_PARNUM := SC1->C1_PARNUM
				//SC7->C7_OBS    := SC1->C1_OBS
				MsUnlock()
			EndIf
		EndIf
		
	ElseIf Alltrim(FUNNAME()) <> "MATA122" //Felipe - 30/04/15 - Nao executa qdo for AE
		
		//Felipe - 18/07/13 - Atualiza todos os itens do PC
		dbSelectArea("SC7")
		dbSetOrder(1)
		dbSeek( xFilial("SC7") + cNumPC )
		While SC7->(!Eof()) .AND. SC7->C7_FILIAL + Alltrim(SC7->C7_NUM) == xFilial("SC7") + Alltrim(cNumPC) 
	
			dbSelectArea("SC1")
			dbSetOrder(1)
			If dbSeek( xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC )
			
				If Reclock("SC7",.F.)
					SC7->C7_PARNUM := SC1->C1_PARNUM
					//SC7->C7_OBS    := SC1->C1_OBS
					SC7->(MsUnlock())
				EndIf
			
			Endif
		
			dbSelectArea("SC7")
			SC7->(dbSkip())
		
		End
	
	EndIf

EndIf

RestArea(_aAreaSC1)
RestArea(_aAreaSC7)
RestArea(_aAreaAnt)

Return