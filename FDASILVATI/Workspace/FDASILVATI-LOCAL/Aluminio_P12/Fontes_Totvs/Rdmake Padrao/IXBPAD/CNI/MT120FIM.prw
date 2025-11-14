/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma    MT120FIM บAutor  ณMicrosiga           บ Data ณ  10/13/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function MT120FIM()
Local aArea := GetArea()    
Local aAreaSC1 := GetArea("SC1")
Local cCot
Local lPrjCni    := FindFunction("ValidaCNI") .And. ValidaCNI()

If lPrjCni
	cCot := GetMv("MV_PCEXCOT",,"0")
	BeginSQL Alias "SC7TMP"
	SELECT SC7.*
	FROM %Table:SC7% SC7
	WHERE SC7.C7_FILIAL = %xFilial:SC7% AND SC7.C7_NUM = %Exp:SC7->C7_NUM% AND SC7.D_E_L_E_T_ = '*'
	EndSQL
	    
	SC7TMP->(dbGoTop())


	While !SC7TMP->(EOF())

		AtuHistCOI(SC7TMP->C7_CODED, SC7TMP->C7_NUMPR, SC7TMP->C7_PRODUTO, SC7TMP->C7_NUMSC, SC7TMP->C7_ITEMSC)		
			
		SC7TMP->(dbSkip())
	EndDo
	
	SC7TMP->(dbCloseArea())
EndIf

SC1->(dbSetOrder(aAreaSC1[2])) //restaura indice do SC1 anteriormente posicionado


// Lan็amento dos movimentos or็amentarios - GAP091
IF (ParamIXB[1] == 3 .or. ParamIXB[1] == 4) .and. ParamIXB[3] == 1
	MsgRun("Atualizando Movimentos do PC "+SC7->C7_NUM,"",{|| U_SICOMA11(ParamIXB) })
ENDIF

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

Static Function AtuHistCOI(cCodEd, cNumpr, cProd, cNumSc, cItemSc)
Local cQrySC, cTpCto, cNewAlias := "TRB_SC"


if !Empty(cCodEd) //Pedido gerado por edital provem de diversas SC1s		

	cTpCto  := GETMV("MV_TPSCCT")  // FSW - TIPO DE SC ADITIVO CONTRATO		
	
	cQrySC := " SELECT SC1.* FROM " + RetSqlTab("SC1") 
	cQrySC += " WHERE SC1.C1_CODED   = '" + cCodEd + "' "
	cQrySC += " AND   SC1.C1_NUMPR   = '" + cNumpr + "' "
	cQrySC += " AND   SC1.C1_PRODUTO = '" + cProd  + "' "
	cQrySC += " AND   SC1.C1_XTIPOSC <> '"+ cTpCto    + "' AND SC1.D_E_L_E_T_ <> '*'  " // FSW - TIPO DE SC ADITIVO CONTRATO
Else
	cQrySC := " SELECT SC1.* FROM " + RetSqlTab("SC1") 
	cQrySC += " WHERE SC1.C1_NUM   = '" + cNumSc  + "' "
	cQrySC += " AND   SC1.C1_ITEM    = '" + cItemSc + "' "
	cQrySC += " AND   SC1.C1_PRODUTO = '" + cProd  + "' "
	cQrySC += " AND   AND SC1.D_E_L_E_T_ <> '*'  " // FSW - TIPO DE SC ADITIVO CONTRATO
EndIf

cQrySC := ChangeQuery( cQrySC )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySC),cNewAlias,.F.,.T.)                  
					  
while (cNewAlias)->( !eof() )

	COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHPED","COI_UPED",.T.,/*cUser*/,"COI_DOCPED") //estorna inclusao pedido
	COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHLIB","COI_ULIB",.T.,/*cUser*/,"COI_DOCLIB") //estorna liberacao do pedido
			
	If COI->( dbSeek( xFilial("COI") + (cNewAlias)->C1_NUM + (cNewAlias)->C1_ITEM ) )
				
		If (!Empty(COI->COI_DOCCTR) .Or. !Empty(COI->COI_DOCEDT)) //Se o PC veio de medicao de contrato ou edital
				
			SC1->(dbSetOrder(1))

			If SC1->(dbSeek(xFilial("SC1") + (cNewAlias)->C1_NUM + (cNewAlias)->C1_ITEM))					
				RecLock("SC1",.F.)
				SC1->C1_QUJE := SC1->C1_QUANT //Nao reabre SC
				MsUnlock()
			EndIf
					
		ElseIf !Empty(COI->COI_DOCCOT) //Se o PC veio de cotacao e nao passou por medicao de contrato nem edital
	
			If cCot == "1" //Se restaura cotacao, so estorna log da analise da cotacao
				COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHANL","COI_UANL",.T.,/*cUser*/,"COI_DOCANL") //estorna analise cotacao
			Else //Se nao restaura cotacao ou se parametro nao existir, estorna todos os logs relacionados a cotacao
				COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHANL","COI_UANL",.T.,/*cUser*/,"COI_DOCANL") //estorna analise cotacao
				COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHATL","COI_UATL",.T.,/*cUser*/,"COI_DOCATL") //estorna atualizacao cotacao
				COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHCOT","COI_UCOT",.T.,/*cUser*/,"COI_DOCCOT") //estorna geracao cotacao
			EndIf
						
		EndIf
					
	EndIf
				
	(cNewAlias)->(dbSkip())
End              
					
(cNewAlias)->( dbCloseArea() )   		

Return 		
