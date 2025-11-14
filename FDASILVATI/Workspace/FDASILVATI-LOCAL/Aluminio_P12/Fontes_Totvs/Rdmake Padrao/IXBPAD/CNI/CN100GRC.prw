#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CN100GRC  ºAutor  ³Microsiga           º Data ³  06/20/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE apos gravacao do contrato                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CN100GRC()
Local cQuery := ''     
Local cFilSC8 := xFilial("SC8")        
Local lPrjCni    := FindFunction("PRJCNI") .Or. GetRpoRelease("R6")

If lPrjCni
	//Atualiza Cotacao - volta status para analise
	DbSelectArea("CN9")
	cCota:= CN9->CN9_XCOT
						
	dbSelectArea("SC8")
	cArqTrb	:= CriaTrab( nil, .F. )  
	cQuery := "SELECT R_E_C_N_O_ as RECNO "
	cQuery += "  FROM "+RetSQLName("SC8")+" SC8 "
	cQuery += " WHERE SC8.C8_FILIAL = '"+cFilSC8+"' "
	cQuery += "   AND SC8.C8_NUM = '"+cCota+"' "
	cQuery += "   AND SC8.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )

	While !(cArqTrb)->(Eof())	
		SC8->(dbGoTo((cArqTrb)->RECNO))
		Reclock("SC8",.F.)  
			SC8->C8_XGCT := ''
			SC8->C8_NUMPED := ''
			SC8->C8_ITEMPED := ''
		SC8->(MsUnlock())
		(cArqTrb)->(dbSkip())
	EndDo

	(cArqTrb)->( dbCloseArea() )      
EndIf

Return .T.