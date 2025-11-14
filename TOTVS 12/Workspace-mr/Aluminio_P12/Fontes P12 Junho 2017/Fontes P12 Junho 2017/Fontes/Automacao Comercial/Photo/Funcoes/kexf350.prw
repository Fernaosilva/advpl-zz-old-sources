#INCLUDE "RWMAKE.CH" 
#INCLUDE "KEXF350.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³KEXF350    ³ Autor ³ Danilo Calil          ³ Data ³ 09/05/06 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Verifica se pode excluir o produto. A verificacao eh feita   ³ ±± 
±±³			 ³ no PA1 e PA2. O ponto eh executado na chamada do LJ110Deleta ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±± 
±±³Parametros³ Nenhum                                                       ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±± 
±±³Retorno   ³ ExpL1 = retorno do ponto de entrada                    		³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ KRMS     											        ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Chamada  ³ Ponto de entrada(KEXF350)  							        ³ ±±
±±ºÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº ±±
±±º                         ATUALIZACOES SOFRIDAS                         	º ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº ±±
±±º Analista ³ Data   ³ BOPS ³          Motivo da Alteracao           	    º ±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº ±±
±±ºDanilo C. ³10.05.06³097836³Inclusao do ponto de entrada KEXF350na chama-º ±±
±±º          ³        ³      ³da do Lj110Deleta do fonte LOJA110. Verifica  º ±±
±±º          ³        |      |se existe movimentos para o PRODUTO no PA1 e  º ±±
±±º          ³        |      |PA2.                                          º ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function KEXF350() 

Local aArea       := GetArea()								// Area
Local aAreaPA1    := PA1->(GetArea())						// Area do PA1
Local aAreaPA2    := PA2->(GetArea())						// Area do PA2
Local lRet	   	  := .T.									// Retorno do PE
Local cArquivo	  := ""										// Arquivo
Local cChave	  := ""										// Chave
Local cQuery	  := ""										// Query
Local nIndex	  := 0										// Index
Local lQuery      := .F.									// Verifica se eh TOP
Local cAlias	  := ""										// Alias

#IFDEF TOP    
	lFitTop := .T.
	If TcSrvType() <> "AS/400"
		lQuery  := .T.			                 	
	EndIf
#ENDIF               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para TOP³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
    
	cAlias	  := "KEXF350"
	cQuery    := "SELECT PA1.PA1_ENVELO,PA1.R_E_C_N_O_ PA1RECNO,"
	cQuery    += "PA2.PA2_ENVELO,PA2.R_E_C_N_O_ PA2RECNO "
	cQuery    += "FROM "+RetSqlName("PA1")+" PA1, "
	cQuery    += RetSqlName("PA2")+" PA2 "					
	cQuery    += "WHERE PA2.PA2_FILIAL='"+xFilial("PA2")+"' AND "
	cQuery    += "PA2.PA2_PRODUT='"+SB1->B1_COD+"' AND "
	cQuery    += "PA1.PA1_FILIAL ='"+xFilial("PA1")+"' AND "
	cQuery    += "PA1.PA1_ENVELO = PA2.PA2_ENVELO AND "					
	cQuery    += "PA1.PA1_FLGSTA = 'C'"						

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	DbSelectArea(cAlias)
	If !EOF()	
		lRet := .F.
		//"O produto"+" tem movimento em envelopes. Não poderá ser excluído"+"ATENCAO"
		MsgInfo(STR0002 + AllTrim(SB1->B1_COD) + STR0003 , STR0001)		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha a area ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	DbCloseArea()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para DBF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("PA2")
	cArquivo :=	CriaTrab(,.F.)
	cChave := "PA2->PA2_FILIAL + PA2->PA2_ENVELO"
	cQuery := "'" + xFilial("PA2") + "' == PA2_FILIAL .AND."
	cQuery += " PA2_PRODUT == '" + SB1->B1_COD + "'"
	IndRegua("PA2",cArquivo,cChave,,cQuery)
	
	nIndex := RetIndex("PA2")
	DbSetIndex(cArquivo+OrdBagExt())
	DbSetOrder(nIndex+1)
	MsSeek(xFilial("PA2"), .T.)
	If EOF()
	   lRet  := .T.
	Else
	    While !EOF() .AND. lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apos achar o produto no PA2, verifica no PA1 se o   ³
			//³envelope esta cancelado. Se estiver, podera excluir.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("PA1")
			DbSetOrder(1)
			If MsSeek(xFilial("PA1") + PA2->PA2_ENVELO)
				If PA1->PA1_FLGSTA == "C"
					lRet := .T.
					PA2->(dbSkip())
					Loop
				Else
					lRet := .F.
					//"O produto"+" tem movimento em envelopes. Não poderá ser excluído"+"ATENCAO"
					MsgInfo(STR0002 + AllTrim(SB1->B1_COD) + STR0003 , STR0001)
				EndIf
		    EndIf
		End
	EndIf
	
	DbSelectArea("PA2")
	RetIndex("PA2")
	FErase(cArquivo+OrdBagExt())
EndIf

RestArea(aAreaPA1)
RestArea(aAreaPA2)
RestArea(aArea)
	
Return lRet