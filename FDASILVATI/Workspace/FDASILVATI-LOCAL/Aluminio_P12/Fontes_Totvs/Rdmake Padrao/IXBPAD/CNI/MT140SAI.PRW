/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma    MT140SAI บAutor  ณMicrosiga           บ Data ณ  10/13/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MT140SAI()
Local aArea   := GetArea()
Local nOpc
Local nX	  := 0
Local lPrjCni    := FindFunction("ValidaCNI") .And. ValidaCNI()

If lPrjCni
	nOpc    := PARAMIXB[1]
	//Exclui Log do Processo -> Inclusao Pre Nota
	If nOpc == 5
	
		For nX := 1 to Len(aCols)
		
			AtuHistCOI(xFilial("SC7"), aCols[nX][20])			                                                    
			
		Next
		
	End If
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuHistCOIบAutor  ณMicrosiga           บ Data ณ  20/09/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLocaliza SCs  que geraram linha de pedido                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuHistCOI(cFilSC7, cNumSC7)
Local cSC7Qry, cQrySC, cTpCto
Local cNewAlias := "TRB_SC"
Local cAliasNew := "C7TRB"


cSC7Qry := " SELECT SC7.*  FROM " + RetSqlTab("SC7") 
cSC7Qry += " WHERE  SC7.C7_FILIAL   = '" + cFilSC7 + "' "
cSC7Qry += " AND    SC7.C7_NUM      = '" + cNumSC7 + "' "
cSC7Qry += " AND    SC7.D_E_L_E_T_ <> '*'  " 
cSC7Qry := ChangeQuery( cSC7Qry )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSC7Qry),cAliasNew,.F.,.T.)                  

if (cAliasNew)->( !eof() )
    
	While (cAliasNew)->( !eof() )   
		
		if !Empty((cAliasNew)->C7_CODED) //Pedido de Edital pode ser proveniente de varias SC1s
			cTpCto  := GETMV("MV_TPSCCT")  // FSW - TIPO DE SC ADITIVO CONTRATO		
					                                
			cQrySC := " SELECT SC1.* FROM " + RetSqlTab("SC1") 
			cQrySC += " WHERE SC1.C1_CODED   = '" + (cAliasNew)->C7_CODED + "' "
			cQrySC += " AND   SC1.C1_NUMPR   = '" + (cAliasNew)->C7_NUMPR + "' "
			cQrySC += " AND   SC1.C1_PRODUTO = '" + (cAliasNew)->C7_PRODUTO + "' "
			cQrySC += " AND   SC1.C1_XTIPOSC <> '"+ cTpCto    + "' AND SC1.D_E_L_E_T_ <> '*'  " // FSW - TIPO DE SC ADITIVO CONTRATO
		Else                                                 
			cQrySC := " SELECT SC1.* FROM " + RetSqlTab("SC1") 
			cQrySC += " WHERE SC1.C1_NUM   = '"   + (cAliasNew)->C7_NUMSC + "' "
			cQrySC += " AND   SC1.C1_ITEM   = '"  + (cAliasNew)->C7_ITEMSC + "' "
			cQrySC += " AND   SC1.C1_PRODUTO = '" + (cAliasNew)->C7_PRODUTO + "' "
			cQrySC += " AND   SC1.D_E_L_E_T_ <> '*'  " 
		EndIf
				
		cQrySC := ChangeQuery( cQrySC )
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySC),cNewAlias,.F.,.T.)                  
							  
		while (cNewAlias)->( !eof() )
	
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHATS","COI_UATS",.T.) //Caio.Santos - FSW - 08/03/2012 - Estorno de log atesto
				
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_PNCHAV","COI_ULPN", .T.)
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHLPN","COI_ULPN", .T.)
			
			(cNewAlias)->(dbSkip())
		End              
							
		(cNewAlias)->( dbCloseArea() )
		
		
		(cAliasNew)->(dbSkip())
	End
	
EndIf	

(cAliasNew)->( dbCloseArea() )
	
	
Return 		
