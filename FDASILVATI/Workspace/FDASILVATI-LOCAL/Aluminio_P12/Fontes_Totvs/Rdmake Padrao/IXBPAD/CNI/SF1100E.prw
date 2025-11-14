/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma    SF1100E  บAutor  ณMicrosiga           บ Data ณ  10/13/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function SF1100E()
Local aArea := GetArea()        
Local _cAreaSD1 := SD1->(GetArea())
Local _cAreaSF1 := SF1->(GetArea())
Local nX	  := 0
Local lPrjCni    := FindFunction("ValidaCNI") .And. ValidaCNI()

If lPrjCni
	//Exclui Log do Processo -> Inclusao Pre Nota	
	For nX := 1 to Len(aCols)
	
//		AtuHistCOI( xfilial("SC7") , aCols[nX][27] ) Rodrigo 
		AtuHistCOI( xfilial("SC7") , aCols[nX][21] )
		
		
	Next
EndIf
            
/* Rodrigo
IF  !IsInCallStack("U_SIESBA01") .and.  !IsInCallStack("U_SICFGA01") //Rotina ESB Rotina CARGA
	SZZ->(dbSetOrder(1))
	IF SZZ->(dbSeek(XFilial("SZZ")+"MATA103"))
		MsgRun('Enviando pacote para ESB. Aguarde...',, {|| U_SIESBA24(5) } )
	ENDIF
ENDIF */


// Exclusใo de ativos
If FindFunction("U_SICOMA37")
	U_SICOMA37()
Endif

RestArea(aArea)      
RestArea(_cAreaSD1)
RestArea(_cAreaSF1)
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
Local aComa080  := {}

cSC7Qry := " SELECT SC7.*  FROM " + RetSqlTab("SC7") 
cSC7Qry += " WHERE  SC7.C7_FILIAL   = '" + cFilSC7 + "' "
cSC7Qry += " AND    SC7.C7_NUM      = '" + cNumSC7 + "' "
cSC7Qry += " AND    SC7.D_E_L_E_T_ <> '*'  " 
cSC7Qry := ChangeQuery( cSC7Qry )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSC7Qry),cAliasNew,.F.,.T.)                  

if (cAliasNew)->( !eof() )
	
    while (cAliasNew)->(!Eof())  
		aComa080 := {(cAliasNew)->C7_NUM,(cAliasNew)->C7_ITEM,(SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+IIf(SF1->F1_FORMUL=="S","S"," "))}	
		COMA080("COH",aComa080,"COH_DTHLPN","COH_ULPN",.T.,/*cUser */,"COH_PNCHAV")

		/* Rodrigo 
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
			//Tabela SF1 ja esa posicionada no registro desejado
			aComa080 := {(cNewAlias)->C1_PEDIDO,(cNewAlias)->C1_ITEMPED, (SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+IIf(SF1->F1_FORMUL=="S","S"," "))}	
			COMA080("COH",aComa080,"COH_DTHLPN","COH_ULPN",.T.,/*cUser * /,"COH_PNCHAV")
			
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_PNCHAV","COI_UCLS", .T.,/*cUser* /,"COI_PNCHAV")
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHLPN","COI_ULPN", .T.,/*cUser* /,"COI_PNCHAV")
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHATS","COI_UATS", .T.,/*cUser* /,"COI_PNCHAV")		
			COMA080((cNewAlias)->C1_NUM, (cNewAlias)->C1_ITEM,"COI_DTHCLS","COI_UCLS", .T.,/*cUser* /,"COI_PNCHAV")  	
		
			(cNewAlias)->(dbSkip())
		End              
							
		(cNewAlias)->( dbCloseArea() ) */
	
		
		(cAliasNew)->(dbSkip())
	End           
	
EndIf

(cAliasNew)->( dbCloseArea() )
		
Return 		
