#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PPDT0697 ³ Autor ³		Bruno Schmidt  	³ Data ³ 13/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa permite a importacao dos detalhes dos comprovantes³±±
±±³          ³ de percepcao enrtegues.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PPDT0697 - PERU                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PDT0697()
Local aArea   := GetArea()
Local cQuery  := ""
Local nInd    := 0
Local aSelFil := {}
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha o arquivo temporario caso existir ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TMPORD") > 0
	TMPORD->(DbClosearea())
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtra as filias que serao processadas                                                                 ³
//³O array aFilsCalc eh gerado na execucao do MATA950 contendo as filiais selecionadas para processamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 TO Len(aFilsCalc)

	If aFilsCalc[nInd][1] 
		aAdd(aSelFil,aFilsCalc[nInd][2])
	EndIf
		
Next

If ( TcSrvType() <> "AS/400" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca pagamentos efetuados com retencao de imposto IGV tabela SFE/SF2/SA1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cQuery += "SELECT *
	cQuery += "FROM "
	cQuery += RetSqlName("SF2")+" SF2, "	// Cabecalho de NFE
	cQuery += "INNER JOIN " 
	cQuery += RetSqlName("SFE")+" SFE "  	// Retencoes de Impostos	
	cQuery += " ON FE_FILIAL "+GetRngFil(aSelFil,"SFE")+" AND FE_CLIENTE = F2_CLIENTE AND FE_NFISCAL = F2_DOC AND FE_SERIE = F2_SERIE AND"
	cQuery += " FE_ESPECIE = F2_ESPECIE AND FE_LOJCLI = F2_LOJA"
 	cQuery += " INNER JOIN " 
	cQuery += RetSqlName("SA1")+" SA1 "  // Clientes
	cQuery += " ON F2_CLIENTE =A1_COD  AND F2_LOJA = A1_LOJA  "
	cQuery += " WHERE "
	cQuery += " 	F2_FILIAL "+GetRngFil(aSelFil,"SF2")
	cQuery += "   AND A1_FILIAL "+GetRngFil(aSelFil,"SA1")
	cQuery += "   AND FE_FILIAL "+GetRngFil(aSelFil,"SFE")
	cQuery += "	AND FE_EMISSAO BETWEEN '"+Dtos(MV_PAR01)+"' AND '"+Dtos(MV_PAR02)+"' "
	cQuery += "   AND F2_EMISSAO BETWEEN '"+Dtos(MV_PAR01)+"' AND '"+Dtos(MV_PAR02)+"' "
	cQuery += "   AND SFE.D_E_L_E_T_='' AND SA1.D_E_L_E_T_='' AND SF2.D_E_L_E_T_=''"
	
	cQuery := ChangeQuery( cQuery )
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPORD",.T.,.T.)     

Endif    

RestArea(aArea)
 
Return




