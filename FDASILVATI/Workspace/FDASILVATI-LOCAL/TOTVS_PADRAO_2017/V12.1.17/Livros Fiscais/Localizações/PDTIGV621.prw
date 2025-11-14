#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PDTIGV621 ³ Autor ³		Luis Enríquez  	³ Data ³ 13/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa permite  la importación de detalles  retenciones  ³±±
±±³          ³ que le hubieran realizado los Agentes de Retención.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PDT0621.INI - PERU                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PDTIGV621()
	Local aArea   := GetArea()
	Local cQuery  := ""
	Local nInd    := 0
	Local aSelFil := {}
	      
	If Select("TMPRET") > 0
		TMPRET->(DbClosearea())
	EndIf 
	
	For nInd:=1 TO Len(aFilsCalc)
		If aFilsCalc[nInd][1] 
			aAdd(aSelFil,aFilsCalc[nInd][2])
		EndIf		
	Next	
	
	If ( TcSrvType() <> "AS/400" )
		cQuery += "SELECT SA1.A1_CGC, SEL.EL_PREFIXO, SEL.EL_EMISSAO, SEL.EL_VALOR, SFE.FE_NROCERT, SFE.FE_EMISSAO, SFE.FE_RETENC, SF2.F2_ESPECIE, SFE.FE_SERIE, SFE.FE_NFISCAL "
		cQuery += " FROM "
		cQuery += RetSqlName("SEL") + " SEL "	// Recibos de cobranza
		cQuery += " INNER JOIN " 
		cQuery += RetSqlName("SFE") + " SFE "  	// Retenciones de impuesto
		cQuery += " ON FE_FILIAL " + GetRngFil(aSelFil,"SFE") + " AND SEL.EL_RECIBO = SFE.FE_RECIBO"
		cQuery += " INNER JOIN " 
		cQuery += RetSqlName("SF2") + " SF2 "  	// Encabezado de documentos de salida	
		cQuery += " ON FE_FILIAL "+GetRngFil(aSelFil,"SFE")+" AND SFE.FE_NFISCAL = SF2.F2_DOC AND SFE.FE_SERIE = SF2.F2_SERIE"
		cQuery += " INNER JOIN " 
		cQuery += RetSqlName("SA1") + " SA1 "  // Clientes	
		cQuery += " ON SEL.EL_CLIORIG = SA1.A1_COD  AND SEL.EL_LOJORIG = SA1.A1_LOJA "	
		cQuery += " WHERE "
		cQuery += " SEL.EL_FILIAL " + GetRngFil(aSelFil,"SEL")
		cQuery += " AND SFE.FE_FILIAL " + GetRngFil(aSelFil,"SFE")
		cQuery += " AND SEL.EL_TIPODOC='RI'"
		cQuery += "	AND SEL.EL_EMISSAO BETWEEN '" + Dtos(MV_PAR01) + "' AND '" + Dtos(MV_PAR02) + "'"
		cQuery += " AND SEL.D_E_L_E_T_='' AND SFE.D_E_L_E_T_='' AND SF2.D_E_L_E_T_='' AND SA1.D_E_L_E_T_=''"
		
		cQuery := ChangeQuery( cQuery )
			
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPRET",.T.,.T.)    
	EndIf    
	
	RestArea(aArea) 
Return