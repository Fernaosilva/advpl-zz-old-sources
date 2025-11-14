#include "apvt100.ch"
                                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALUACD04     ³ Autor ³ Alex Borges       ³ Data ³ 16/05/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Projeto A017/15. CHAMADO 344948. Atualiza a capacidade do  ³±±
±±³          ³ endereço de acordo com o produto X Capacidade Pallet do    ³±±
±±³          ³ endereço                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUACD04(cAlmo,cEndereco,nQtPallet)        

aArea    := GetArea()
aAreaSBE := SBE->(GetArea())
cDesEnd  := GETMV("CE_DESEND") //Desconsidera endereço

dbSelectArea("SBE")
dbSetOrder(1)
If dbSeek(xFilial("SBE")+cAlmo+cEndereco)
	If !(Alltrim(cEndereco) $ cDesEnd)
		If SBE->BE_A_CPALL > 0
			
			nQCapTotal := nQtPallet * SBE->BE_A_CPALL  //Capacidade Total de acordo com o produto
			
			If SBE->BE_STATUS = '2' .AND. SBE->BE_ENDEXCL = '0'// OCUPADO e EXCLUSIVIDADE NAO
				
				nSaldoRua := 0
				
				If (Select("TSBF") <> 0 )
					dbSelectArea ("TSBF")
					TSBF->(dbCloseArea())
				Endif
				
				cQuery := "SELECT SUM(BF_QUANT) SALDO "
				cQuery += "  FROM " +Retsqlname("SBF")
				cQuery += " WHERE BF_FILIAL = '"+xFilial("SBF")+"' " 
				cQuery += "   AND BF_LOCAL = '"+cAlmo+"' " 
				cQuery += "   AND BF_LOCALIZ = '"+cEndereco+"' "
				cQuery += "   AND BF_QUANT > 0 " 
				cQuery += "   AND D_E_L_E_T_ <> '*' "
				
				memowrite("ALUACD04.SQL",cQuery)
					
				cQuery  := ChangeQuery(cQuery) 
							
				DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TSBF", .F.)       
				DBSelectArea("TSBF")
				TSBF->(DBGotop())
				While !TSBF->(EOF())
					nSaldoRua := TSBF->SALDO
					TSBF->(dbSkip())	
				EndDo
				
				If nQCapTotal >= nSaldoRua
					If 	SBE->(Reclock("SBE",.F.))
						SBE->BE_CAPACID := nQCapTotal
						SBE->(msUnlock())
					EndIf	
				Else
					If 	SBE->(Reclock("SBE",.F.))
						SBE->BE_CAPACID := nSaldoRua
						SBE->(msUnlock())
					EndIf	
				EndIf
					
			Else
				If 	SBE->(Reclock("SBE",.F.))
					SBE->BE_CAPACID := nQCapTotal
					SBE->(msUnlock())
				EndIf
			EndIf
			
		Else
			VTALERT("A capacidade de pallet nao esta cadastrado no endereço "+Alltrim(cEndereco)+"!" )
	        RestArea(aArea)
			RestArea(aAreaSBE)
			Return .F.	
		EndIf
	EndIf
Else
	Return .F.
EndIf

RestArea(aArea)
RestArea(aAreaSBE)

Return .T.