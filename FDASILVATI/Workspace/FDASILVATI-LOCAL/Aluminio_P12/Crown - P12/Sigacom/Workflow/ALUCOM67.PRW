#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM67³ Autor ³ Alex Borges           ³ Data ³ 26/04/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Envia WF para para gerencia suprimentos sobre a cotacao.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/16 . CHAMADO 346533                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³08/06/16³348606 ³Correção do valor do bloqueio e inclu-³±±
±±³               ³        ³       ³sao do nome do fornecedor no email.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³15/01/18³362811 ³Protheus 12. Mudança chamada de função³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM67(cNumCot)

Local nValCot     := 0
Local nValCotGer  := GETMV("CE_NVLCOT")
Local CMailGer    := GETMV("CE_MAILGSU")
//Local aArea       := GetArea()
//Local aAreaSC8    := SC8->(GetArea())

Private cEOL      := CHR(13)+CHR(10)

dbSelectArea("SC8")
dbSetorder(1)
dbSeek(xFilial("SC8")+cNumCot)  // Posiciona a Cotação

If (Select("TSC8") <> 0 )
	dbSelectArea ("TSC8")
	TSC8->(dbCloseArea())
Endif

/*cQuery := " SELECT ROUND(SUM( CASE WHEN C8_MOEDA > '1' " +cEOL
cQuery += "                 THEN (C8_TOTAL+C8_VALIPI+C8_VALICM)* C8_TXMOEDA " +cEOL
cQuery += "                 ELSE (C8_TOTAL+C8_VALIPI+C8_VALICM) END),2) TOTAL " +cEOL
cQuery += "   FROM " +Retsqlname("SC8")+" " +cEOL
cQuery += "  WHERE C8_FILIAL = '"+xFilial("SC8")+"' " +cEOL
cQuery += "    AND C8_NUM    = '"+SC8->C8_NUM+"' " +cEOL
cQuery += "    AND D_E_L_E_T_ <> '*' "   */ // Alex Borges - 08/06/16 - Chamado 348606

cQuery := "SELECT MIN(TOTAL) TOTAL" +cEOL
cQuery += "  FROM ( SELECT C8_FORNECE , " +cEOL
cQuery += "                ROUND(SUM( CASE WHEN C8_MOEDA > '1' THEN (C8_TOTAL+C8_VALIPI)* (CASE WHEN C8_TXMOEDA > 0 THEN C8_TXMOEDA ELSE 1 END) ELSE (C8_TOTAL+C8_VALIPI) END),2) TOTAL " +cEOL 
cQuery += "           FROM " +Retsqlname("SC8")+" " +cEOL
cQuery += "          WHERE C8_FILIAL = '"+xFilial("SC8")+"' " +cEOL
cQuery += "            AND C8_NUM    = '"+SC8->C8_NUM+"' " +cEOL
cQuery += "            AND D_E_L_E_T_ <> '*' " +cEOL
cQuery += "         GROUP BY C8_FORNECE ) " +cEOL

memowrite("ALUCOM67_VLR.SQL",cQuery)
			
//cQuery  := ChangeQuery(cQuery) 
			
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TSC8", .F.)       
DBSelectArea("TSC8")
TSC8->(DBGotop())
While !TSC8->(EOF())
	nValCot := TSC8->TOTAL
	TSC8->(dbSkip())
EndDo

If nValCot >= nValCotGer
	
	// Alex Borges - 08/06/16 - Chamado 348606
    cNomeForn := Alltrim(GetAdvFVal("SA2","A2_NREDUZ",XFILIAL("SA2")+SC8->C8_FORNECE+SC8->C8_LOJA,1,""))+" - "+ Alltrim(GetAdvFVal("SA2","A2_NOME",XFILIAL("SA2")+SC8->C8_FORNECE+SC8->C8_LOJA,1,""))
	
	_cMensag := "Foi inserido uma cotação no valor de R$ "+Alltrim(Transform(nValCot,X3Picture("C8_TOTAL")))+" pelo comprador "+Alltrim(UsrFullName(SC8->C8_USER))+".<br><br>"
	_cMensag += "A cotação precisa ser analisada via Protheus. <br><br>"
	_cMensag += "Empresa/Filial: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL+" - "+AllTrim(SM0->M0_FILIAL)+"<br><br>"
	//_cMensag += "Num. Cotação: "+SC8->C8_NUM // Alex Borges - 08/06/16 - Chamado 348606
	_cMensag += "Num. Cotação: "+Alltrim(SC8->C8_NUM) + " Fornecedor: "+cNomeForn+"<br><br>"
	
	Processa({||U_EnviaEml( CMailGer, , "Liberação Cotação "+SM0->M0_CODIGO+"-"+SM0->M0_CODFIL+" "+Alltrim(SC8->C8_NUM), _cMensag ,, .F. )}, "Envio de E-Mail", "Enviando email para gerencia de suprimentos...")
	
	//MsgAlert("Foi enviado email para "+Alltrim(CMailGer)+" solicitando a análise da Cotação!")  // Alex Borges - 15/01/18 - Chamado 362811
	MsgInfo("Foi enviado email para "+Alltrim(CMailGer)+" solicitando a análise da Cotação!","Aviso")
	
EndIf
      
//RestArea(aAreaSC8)
//RestArea(aArea)

Return