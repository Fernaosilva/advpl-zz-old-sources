#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AVALCOPC  ºAutor  ³Microsiga           º Data ³  06/27/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE para deletar o pedido de compra                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function AVALCOPC()
Local cNumPed := ''
Local cProd := ''
Local cQtde := '' 
Local cContr:= ''
Local cQuery := ''
Local lPrjCni    := FindFunction("ValidaCNI") .And. ValidaCNI() 

If lPrjCni
	cNumPed := SC7->C7_NUM      
	cProd := SC7->C7_PRODUTO
	cQtde := SC7->C7_QUANT   
	cContr:= SC8->C8_XGCT
	cQuery := ''
	IF !EMPTY(cContr) 
		// deleta pedido compra
		cArqTrb	:= CriaTrab( nil, .F. )  
		cQuery := "SELECT R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("SC7")+" SC7 "
		cQuery += " WHERE SC7.C7_FILIAL = '"+xFilial("SC7")+"' "
		cQuery += "   AND SC7.C7_NUM = '"+cNumPed+"' "
		cQuery += "   AND SC7.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )
		
		While !(cArqTrb)->(Eof())	
			SC7->(dbGoTo((cArqTrb)->RECNO))

			AtuHistCOI()			
			
			Reclock("SC7",.F.)  
				SC7->(DbDelete())
			SC7->(MsUnlock())
			(cArqTrb)->(dbSkip())
		EndDo
		(cArqTrb)->( dbCloseArea() )      
		
		//desamarra com a cotacao
		dbSelectArea("SC8")
		cArqTrb	:= CriaTrab( nil, .F. )  
		cQuery := "SELECT R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("SC8")+" SC8 "
		cQuery += " WHERE SC8.C8_FILIAL = '"+xFilial("SC8")+"' "
		cQuery += "   AND SC8.C8_XGCT = '"+cContr+"' "
		cQuery += "   AND SC8.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )
		
		While !(cArqTrb)->(Eof())	
			SC8->(dbGoTo((cArqTrb)->RECNO))
			Reclock("SC8",.F.)  
				SC8->C8_NUMPED := 'XXXXXX'
				SC8->C8_ITEMPED := 'XXXX'    
			SC8->(MsUnlock())
			(cArqTrb)->(dbSkip())
		EndDo
		
		(cArqTrb)->( dbCloseArea() ) 
		
		// desamarra SCR - doc bloqueados
		cArqTrb	:= CriaTrab( nil, .F. )  
		cQuery := "SELECT R_E_C_N_O_ as RECNO "
		cQuery += "  FROM "+RetSQLName("SCR")+" SCR "
		cQuery += " WHERE SCR.CR_FILIAL = '"+xFilial("SCR")+"' "
		cQuery += "   AND SCR.CR_NUM = '"+cNumPed+"' "
		cQuery += "   AND SCR.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .T., .T. )
		
		While !(cArqTrb)->(Eof())	
			SCR->(dbGoTo((cArqTrb)->RECNO))
			Reclock("SCR",.F.)  
				SCR->(DbDelete())
			SCR->(MsUnlock())
			(cArqTrb)->(dbSkip())
		EndDo
		(cArqTrb)->( dbCloseArea() )    

		DbSelectArea("SB2")
		DbSetOrder(1)
		If dbseek((XFilial("SB2")+cProd)) 
			Reclock("SB2",.F.)  
				SB2->B2_SALPEDI := (SB2->B2_SALPEDI - cQtde)
			SB2->(MsUnlock())	 
		Endif
	Endif	
EndIf
		         
		
// Lançamento dos movimentos orçamentarios - GAP091
MsgRun("Atualizando Movimentos do PC "+SC7->C7_NUM,"",{|| U_SICOMA11({3,SC7->C7_NUM,1}) })

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AtuHistCOIºAutor  ³Microsiga           º Data ³  20/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Localiza SCs  que geraram linha de pedido                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AtuHistCOI()
Local cQrySC, cTpCto, cNewAlias := "TRB_SC"
Local aComa080 := {}

if !Empty(SC7->C7_CODED) //Pedido de Edital pode ser proveniente de varias SC1s
	cTpCto  := GETMV("MV_TPSCCT")  // FSW - TIPO DE SC ADITIVO CONTRATO		
			                                
	cQrySC := " SELECT SC1.* FROM " + RetSqlTab("SC1") 
	cQrySC += " WHERE SC1.C1_CODED   = '" + SC7->C7_CODED + "' "
	cQrySC += " AND   SC1.C1_NUMPR   = '" + SC7->C7_NUMPR + "' "
	cQrySC += " AND   SC1.C1_PRODUTO = '" + SC7->C7_PRODUTO + "' "
	cQrySC += " AND   SC1.C1_XTIPOSC <> '"+ cTpCto    + "' AND SC1.D_E_L_E_T_ <> '*'  " // FSW - TIPO DE SC ADITIVO CONTRATO
Else                                                 
	cQrySC := " SELECT SC1.* FROM " + RetSqlTab("SC1") 
	cQrySC += " WHERE SC1.C1_NUM   = '" + SC7->C7_NUMSC + "' "
	cQrySC += " AND   SC1.C1_ITEM   = '" + SC7->C7_ITEMSC + "' "
	cQrySC += " AND   SC1.C1_PRODUTO = '" + SC7->C7_PRODUTO + "' "
	cQrySC += " AND   SC1.D_E_L_E_T_ <> '*'  " 
EndIf

cQrySC := ChangeQuery( cQrySC )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySC),cNewAlias,.F.,.T.)                  
					  
while (cNewAlias)->( !eof() )
	aComa080 := {(cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,(cNewAlias)->C1_FORNECE, (cNewAlias)->C1_LOJA}
	COMA080("COK",aComa080,"COK_DTHPED","COK_UPED",.T.,/*cUser*/,"COK_DOCPED")
//	COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHPED","COI_UPED",.T.,/*cUser*/,"COI_DOCPED") //Caio.Santos - FSW - 28/02/2012 - Estorno de log PC
	(cNewAlias)->(dbSkip())
End              
					
(cNewAlias)->( dbCloseArea() )   		

Return 		
