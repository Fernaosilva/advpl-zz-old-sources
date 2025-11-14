#include "apvt100.ch"
                                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALUACD03     ³ Autor ³ Alex Borges       ³ Data ³ 04/05/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Projeto A017/15. CHAMADO 344948. Atualiza a capacidade da  ³±±
±±³          ³ de acordo com o saldo da tabela SBF. Conhecido como        ³±±
±±³          ³ "FECHAMENTO DE RUA"                                        ³±±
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
User Function ALUACD03        

Private cMenTop  := "FECHAMENTO RUA"
Private cRua     := Space(TamSx3("BF_LOCALIZ")[1])
Private cAlmox   := "01"

While .t.
	
	VTCLEAR
	@ 0,0 VTSAY cMenTop
	@ 2,0 VTSAY 'Rua:'
	@ 3,0 VTGET cRua pict "@!" VALID VldRua(@cRua)
	VTREAD
	
	If VTLASTKEY()==27
		Exit
	EndIF
	If ! VTYesNo('Confirma o fechamento da rua '+Alltrim(cRua)+'?','Atencao',.t.)
		Loop
	EndIf
	
	VTMSG("Aguarde...",1)
	
	Begin Transaction
	
		If !FechaRua()
			DisarmTransaction()
			Break
		EndIf
	
	End Transaction
	
End

Return



Static Function VldRua(cRua)

If empty(cRua)
	Return .F.
EndIF

dbSelectArea("SBE")
dbSetOrder(1)
If dbSeek(xFilial("SBE")+cAlmox+cRua)
		
	DbSelectArea("SBF")
	DbSetOrder(1)
	If !SBF->(DbSeek(xFilial("SBF")+cAlmox+cRua))
		VTBEEP(2)
		VTALERT("A rua não possui saldo, portanto não precisa ser fechada!" ) 
		VtKeyboard(Chr(20))  
		Return .F.			
	Endif
Else
	VTBEEP(2)
	VTALERT("Rua inexistente!" ) 
	VtKeyboard(Chr(20))  
	Return .F.		
EndIf

Return .T.
        

Static Function FechaRua()

nSaldoRua := 0

dbSelectArea("SBE")
dbSetOrder(1)
If dbSeek(xFilial("SBE")+cAlmox+cRua)
		
	DbSelectArea("SBF")
	DbSetOrder(1)
	If SBF->(DbSeek(xFilial("SBF")+cAlmox+cRua))
		 
		If (Select("TSBF") <> 0 )
			dbSelectArea ("TSBF")
			TSBF->(dbCloseArea())
		Endif
		
		cQuery := "SELECT SUM(BF_QUANT) SALDO "
		cQuery += "  FROM " +Retsqlname("SBF")
		cQuery += " WHERE BF_FILIAL = '"+xFilial("SBF")+"' " 
		cQuery += "   AND BF_LOCAL = '"+cAlmox+"' " 
		cQuery += "   AND BF_LOCALIZ = '"+cRua+"' "
		cQuery += "   AND BF_QUANT > 0 " 
		cQuery += "   AND D_E_L_E_T_ <> '*' "
		
		memowrite("ALUACD03.SQL",cQuery)
			
		cQuery  := ChangeQuery(cQuery) 
					
		DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TSBF", .F.)       
		DBSelectArea("TSBF")
		TSBF->(DBGotop())
		While !TSBF->(EOF())
			nSaldoRua := TSBF->SALDO
			TSBF->(dbSkip())	
		EndDo
		
		
		If nSaldoRua > 0
			If 	SBE->(Reclock("SBE",.F.))
				SBE->BE_CAPACID := nSaldoRua
				SBE->(msUnlock())
			EndIf
		EndIf			
	Endif
EndIf



If SBF->BF_FILIAL = SBE->BE_FILIAL .AND. SBF->BF_LOCAL = SBE->BE_LOCAL .AND. SBF->BF_LOCALIZ = SBE->BE_LOCALIZ
	If SBE->BE_CAPACID <> nSaldoRua
		VTBEEP(2)
		VTALERT("Ainda existe a diferença da capacidade X Saldo Rua!" ) 
		VtKeyboard(Chr(20))  
		Return .F. 
	Else
		VTAlert("Fechamento Concluído!","Aviso",.t.,5000)
	EndIf		    
EndIf    
       
Return .T.