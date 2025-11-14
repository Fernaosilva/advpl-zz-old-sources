
#include "PLSMGER.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA041 Ё Autor Ё Tulio Cesar          Ё Data Ё 22.07.2004 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Reprocessamento das guias baseado na curva de Gaus.        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Advanced Protheus                                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ Nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSA041

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aSays     := {}
Local aButtons  := {}
Local cPerg     := "PLS041"
Local cCadastro := "Processamento dos Descontos Baseado na Curva de Gauss"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta SX1 caso necessario...			                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AJUSTASX1()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aSays,"Realiza o processamento dos descontos nas produГУes ")
AADD(aSays,"com base as regras da Curva de Gauss.")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| PLSA041POR(cPerg),FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe janela de processamento                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
FormBatch( cCadastro, aSays, aButtons,, 160 )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da Rotina Principal...                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return           

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA041POR Ё Autor Ё Tulio Cesar       Ё Data Ё 22.07.2004 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Reprocessamento das guias baseado na curva de Gaus.        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Static Function PLSA041POR(cPerg)
MsAguarde({|| PLSA041PRO(cPerg) }, "Processando Curva de Gauss", "", .T.)
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё PLSA041PRO Ё Autor Ё Tulio Cesar       Ё Data Ё 22.07.2004 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Reprocessamento das guias baseado na curva de Gaus.        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSA041PRO(cPerg)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local cOperad    := ""
Local cAno       := ""
Local cMes       := ""
Local cRdaIni    := ""
Local cRdaFim    := ""
Local cModali    := ""
Local cCodEst 	 := ""
Local cNumCr  	 := ""
Local cCodSig 	 := ""
Local cCodOpe 	 := ""
Local cBD6Name   := ""
Local cBD7Name   := ""
Local cBGQName   := ""
Local cTmp		 := ""
Local nNewVlrPag := 0       
Local nNewVlrAnt := 0
Local nNewUS     := 0
Local nNotaCo    := 0
Local nIntern    := 0
Local nExecut    := 0
Local nTmp       := 0
Local lCancelar  := .F.     
Local lExclui    := .F.
Local lMsg       := .T.
Local cUnids     := GetNewPar("MV_PLSCCH","HM ,CH ") // Unidades de Saude consideradas
Local cCodPA     := GetNewPar("MV_PLSCDPA","2") 	 // Codigo do Local para Pronto-Atendimento
Local cLctAdi    := GetNewPar("MV_PLSLCAD","026") 	 // Codigo do Lancamento de Adicionais para Rda
Local cLctDes    := GetNewPar("MV_PLSLCDE","027") 	 // Codigo do Lancamento de Descontos para Rda

cTmp := "'"
For nTmp := 1 to Len(cUnids)
	If substr(cUnids,nTmp,1)==","
		cTmp += "','"
	Else
		cTmp += substr(cUnids,nTmp,1)
	Endif
Next
cTmp += "'"

cUnids := cTmp

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca dados dos parametros...                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)

cOperad := mv_par01
cAno    := mv_par02
cMes    := mv_par03
cRdaIni := mv_par04
cRdaFim := mv_par05
cModali := mv_par06
nNotaCo := mv_par07
nIntern := mv_par08
nExecut := mv_par09

If nExecut == 1
	lCancelar := .F.
Else
	lCancelar := .T.
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena arquivos														Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(DbSetOrder(2))
BSR->(DbSetOrder(1))
BAU->(DbSetOrder(1))
BB0->(DbSetOrder(1))
BR8->(DbSetOrder(1))
BT5->(DbSetOrder(1))
BI3->(DbSetOrder(1))
BB8->(DbSetOrder(1))

cBD6Name := RetSqlName("BD6") 
cBD7Name := RetSqlName("BD7")
cBGQName := RetSqlName("BGQ")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se ja foi processado...								    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! BSR->(DbSeek(xFilial("BSR")+cOperad+cAno+cMes))
	MsgAlert("Calculo para Gauss (BSR) nao encontrado!")
	Return
Endif

If ! MsgYesNo("Deseja " + IIF(lCancelar,"cancelar","realizar") + " o processamento?")
	Return
EndIf

If lCancelar
	
	lExclui := .F.    

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Para cada BSR, busco as guias...									Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL := " SELECT " + cBD7Name + ".R_E_C_N_O_ REG FROM " + cBD7Name
	cSQL += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
	cSQL +=       " BD7_CODOPE = '" + cOperad + "' AND "
	cSQL += 	  " BD7_MESPAG = '" + cMes + "' AND "
	cSQL += 	  " BD7_ANOPAG = '" + cAno + "' AND "
	cSQL += 	  " BD7_NUMLOT = '          ' AND "
	cSQL += 	  " (BD7_VLCGAN <> 0 OR BD7_USCGAN <> 0) AND "
	cSQL += cBD7Name + ".D_E_L_E_T_ <> '*' "
	cSQL += " ORDER BY BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV "

	PLSQuery(cSQL,"TRBBD7")

	While ! TRBBD7->(Eof())	

		lExclui := .T.
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BD7...													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD7->(DbGoTo(TRBBD7->REG))
		
		MsProcTxt("Processando Nota: " + BD7->BD7_CODLDP + "." + BD7->BD7_CODPEG + "." + BD7->BD7_NUMERO + "." + BD7->BD7_ORIMOV)
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza a guia com o valor antigo...                               Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD7->(RecLock("BD7",.F.))
		BD7->BD7_VLRPAG := BD7->BD7_VLCGAN
		BD7->BD7_COEFUT := BD7->BD7_USCGAN
		BD7->BD7_PDCGAU := 0
		BD7->BD7_USCGAN := 0
		BD7->BD7_VLCGAN := 0
		BD7->(MsUnLock())
		
		TRBBD7->(DbSkip())		
	EndDo

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha temporario...				                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TRBBD7->(DbCloseArea())

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Procura adicionais de PA...		                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cSQL := " SELECT " + cBGQName + ".R_E_C_N_O_ REG FROM " + cBGQName
	cSQL += " WHERE BGQ_FILIAL = '" + xFilial("BGQ") + "' AND "
	cSQL +=       " BGQ_CODOPE = '" + cOperad + "' AND "
	cSQL += 	  " BGQ_MES = '" + cMes + "' AND "
	cSQL += 	  " BGQ_ANO = '" + cAno + "' AND "
	cSQL += 	  " BGQ_LANAUT = '1' AND "
	cSQL += 	  " BGQ_NUMLOT = '          ' AND "
	cSQL += 	  " BGQ_CODLAN = '" + cLctDes + "' AND "
	cSQL += cBGQName + ".D_E_L_E_T_ <> '*' "
	cSQL += " ORDER BY BGQ_CODIGO, BGQ_CODSEQ "

	PLSQuery(cSQL,"TRBBGQ")

	While ! TRBBGQ->(Eof())	

		lExclui := .T.

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BGQ...													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BGQ->(DbGoTo(TRBBGQ->REG))

		MsProcTxt("Processando Debito: " + BGQ->BGQ_CODIGO+ "." +BGQ->BGQ_CODSEQ)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza a guia com o valor antigo...                               Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BGQ->(RecLock("BGQ"))
		BGQ->(DbDelete())
		BGQ->(MsUnLock())
		
		TRBBGQ->(DbSkip())		
	EndDo

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha temporario...				                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TRBBGQ->(DbCloseArea())

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Liga status como calculado...                                       Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! lExclui
		MsgAlert("Nenhum registro encontrado para os parametros informados.")
		lMsg := .F.
	Else

		While BSR->(BSR_FILIAL+BSR_CODOPE+BSR_ANO+BSR_MES)==(xFilial("BSR")+cOperad+cAno+cMes) .and. ! BSR->(Eof())
	
			MsProcTxt("Processando Gauss: " + BSR->BSR_CODESP+ "." +BSR->BSR_CODLOC)
	
			BSR->(RecLock("BSR",.F.))
			BSR->BSR_STATUS := "1" 
			BSR->(MsUnLock())
			
			BSR->(DbSkip())
		EndDo	
	
	Endif
	
Else

	While BSR->(BSR_FILIAL+BSR_CODOPE+BSR_ANO+BSR_MES)==(xFilial("BSR")+cOperad+cAno+cMes) .and. ! BSR->(Eof())
	
		MsProcTxt("Processando Gauss: " + BSR->BSR_CODESP+ "." +BSR->BSR_CODLOC)

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Liga status como processada...                                      Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BSR->(RecLock("BSR",.F.))
		BSR->BSR_STATUS := "2" 
		BSR->(MsUnLock())
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se houve desconto...                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BSR->BSR_DESCON == 0
			BSR->(DbSkip())
			Loop
		Endif

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica intervalo de RDAs...                                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If ((BSR->BSR_CODRDA < cRdaIni) .or. (BSR->BSR_CODRDA > cRdaFim))
			BSR->(DbSkip())
			Loop
		Endif

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se o local eh PA...	                                    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    	If BSR->BSR_CODLOC == cCodPA
			PLSA041DES(BSR->BSR_CODOPE,BSR->BSR_CODRDA,cAno,cMes,cLctAdi,cLctDes,BSR->BSR_DESCON)
			BSR->(DbSkip())
			Loop
    	Endif
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca dados da Rda...												Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If BAU->(DbSeek(xFilial("BAU")+BSR->BSR_CODRDA))
			If BB0->(DbSeek(xFilial("BAU")+BAU->BAU_CODBB0))
	        	cCodEst := BB0->BB0_ESTADO
	        	cNumCr  := BB0->BB0_NUMCR
	        	cCodSig := BB0->BB0_CODSIG
	        	cCodOpe := BB0->BB0_CODOPE
	        Else
				BSR->(DbSkip())
				Loop
	        Endif
		Else
			BSR->(DbSkip())
			Loop
		Endif
	
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Para cada BSR, busco as guias...									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cSQL := " SELECT BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_CODPLA, BD7_CODPAD, BD7_CODPRO, " + cBD7Name + ".R_E_C_N_O_ REG FROM " + cBD7Name + ", " + cBD6Name
		cSQL += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
		cSQL +=       " BD6_FILIAL = '" + xFilial("BD6") + "' AND "
		cSQL +=       " BD6_CODOPE = '" + cOperad + "' AND "
		cSQL +=       " BD6_OPERDA = '" + cOperad + "' AND "
		cSQL +=       " BD6_LOCREQ = '" + BSR->BSR_CODLOC + "' AND "
		cSQL += 	  " BD7_MESPAG = '" + cMes + "' AND "
		cSQL += 	  " BD7_ANOPAG = '" + cAno + "' AND "
		cSQL += 	  " BD7_NUMLOT = '          ' AND "
		cSQL += 	  " BD7_PDCGAU = 0 AND "
		cSQL +=       " BD7_SITUAC = '1' AND "
		cSQL += 	  " BD7_FASE = '3' AND "
		cSQL +=       " BD7_BLOPAG <> '1' AND "
		cSQL +=       " BD7_UNITDE IN (" + cUnids + ") AND "
		cSQL +=       " BD7_ESTPRE = '" + cCodEst + "' AND "
		cSQL +=       " BD7_REGPRE = '" + cNumCr + "' AND "
		cSQL +=       " BD7_SIGLA  = '" + cCodSig + "' AND "
		cSQL +=       " BD7_CODOPE = '"	 + cCodOpe + "' AND "
		cSQL +=       " BD7_CODESP = '" + BSR->BSR_CODESP + "' AND "
		cSQL +=       " BD7_CODOPE = BD6_CODOPE AND "
		cSQL +=       " BD7_CODLDP = BD6_CODLDP AND "
		cSQL +=       " BD7_CODPEG = BD6_CODPEG AND "
		cSQL +=       " BD7_NUMERO = BD6_NUMERO AND "
		cSQL +=       " BD7_ORIMOV = BD6_ORIMOV AND "
		cSQL +=       " BD7_SEQUEN = BD6_SEQUEN AND "
		
		If nNotaCo == 2
			cSQL +=   " BD6_GUIACO <> '1' AND "
		Endif
		If nIntern == 2
			cSQL +=   " BD6_ATEAMB = '1' AND "
		Endif
	
		cSQL += cBD7Name + ".D_E_L_E_T_ <> '*' AND "
		cSQL += cBD6Name + ".D_E_L_E_T_ <> '*' "
	
		PLSQuery(cSQL,"TRBBD7")
	
		While ! TRBBD7->(Eof())	
	
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se procedimento deve ser considerado...					 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BR8->(DbSeek(xFilial("BR8")+TRBBD7->(BD7_CODPAD+BD7_CODPRO)))
				If BR8->BR8_GAUSS == "0"
					TRBBD7->(DbSkip())
					Loop
				Endif
			Else          
				TRBBD7->(DbSkip())
				Loop
			Endif
	
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posiciona Usuario...												 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! BA1->(DbSeek(xFilial("BA1")+TRBBD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)))
				TRBBD7->(DbSkip())
				Loop
			Endif
	            
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica Modalidade de Cobranca...									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
				
				If BT5->BT5_INTERC == "1"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Intercambio...														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If ! ("IN" $ cModali)
						TRBBD7->(DbSkip())
						Loop
					Endif
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pessoa Juridica...														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BI3->(DbSeek(xFilial("BI3")+TRBBD7->(BD7_OPEUSR+BD7_CODPLA)))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBBD7->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBBD7->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBBD7->(DbSkip())
						Loop
					Endif
				Endif
				
			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pessoa Fisica...													 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If BI3->(DbSeek(xFilial("BI3")+TRBBD7->(BD7_OPEUSR+BD7_CODPLA)))
					
					If alltrim(BI3->BI3_MODPAG) == "1"
						If ! ("PP" $ cModali)
							TRBBD7->(DbSkip())
							Loop
						Endif
					Else
						If ! ("CO" $ cModali)
							TRBBD7->(DbSkip())
							Loop
						Endif
					Endif
					
				Else
					TRBBD7->(DbSkip())
					Loop
				Endif
			Endif
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Posiciona BD7...													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BD7->(DbGoTo(TRBBD7->REG))
	
			nNewUS     := BD7->BD7_COEFUT - ((BD7->BD7_COEFUT*BSR->BSR_DESCON)/100)
			nNewVlrAnt := BD7->BD7_VLRPAG
			nUSAnt     := BD7->BD7_COEFUT
			
			nNewVlrPag := nNewUS * BD7->BD7_REFTDE * BD7->BD7_FATMUL
			
			If BD7->BD7_DSCCLI > 0
				nNewVlrPag := (nNewVlrPag*BD7->BD7_DSCCLI)/100
			Endif
			
			If BD7->BD7_ACCCLI > 0
				nNewVlrPag := nNewVlrPag+((nNewVlrPag*BD7->BD7_ACCCLI)/100)
			Endif
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza a guia com o novo valor...                                 Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_VLRPAG := nNewVlrPag
			BD7->BD7_COEFUT := nNewUS
			BD7->BD7_PDCGAU := BSR->BSR_DESCON
			BD7->BD7_USCGAN := nUSAnt
			BD7->BD7_VLCGAN := nNewVlrAnt
			BD7->(MsUnLock())
	
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza valores em BD6...                                          Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			PLSTOTGUI(BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODOPE+BD7_NUMERO+BD7_ORIMOV))
	
			TRBBD7->(DbSkip())
		EndDo
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha temporario...				                                    Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		TRBBD7->(DbCloseArea())
						
		BSR->(DbSkip())
	EndDo

Endif									

If lMsg
	MsgInfo("Processamento concluido com sucesso")
Endif
  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da rotina principal...                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммямммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSA041DES╨Autor  ЁThiago Machado Correa╨ Data Ё  28/09/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммомммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCria Desconto para Rda                                       ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                          ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PLSA041DES(cCodOpe,cCodRda,cAno,cMes,cCodAdi,cCodDes,nVlrDes)

Local cCodSeq
Local nValor

BGQ->(DbSetOrder(4))
   
BGQ->(DbSeek(xFilial("BGQ")+cCodOpe+cCodRda+cAno+cMes+cCodAdi))   

While BGQ->(BGQ_FILIAL+BGQ_CODOPE+BGQ_CODIGO+BGQ_ANO+BGQ_MES+BGQ_CODLAN)==(xFilial("BGQ")+cCodOpe+cCodRda+cAno+cMes+cCodAdi) .and. ! BGQ->(Eof())

	If BGQ->BGQ_NUMLOT <> Space(10)
		BGQ->(DbSkip())
		Loop
	Endif

	cNomRda := BGQ->BGQ_NOME
	cCodSeq := BGQ->BGQ_CODSEQ
	nValor  := (BGQ->BGQ_VALOR*(nVlrDes/100))

	BGQ->(RecLock("BGQ",.T.))
	BGQ->BGQ_FILIAL := xFilial("BGQ")
	BGQ->BGQ_CODSEQ := GetSX8Num("BGQ","BGQ_CODSEQ")
	BGQ->BGQ_CODIGO := cCodRda
	BGQ->BGQ_NOME   := cNomRda
	BGQ->BGQ_ANO    := cAno
	BGQ->BGQ_MES    := cMes
	BGQ->BGQ_CODLAN := cCodDes
	BGQ->BGQ_VALOR  := nValor
	BGQ->BGQ_TIPO   := "1"
	BGQ->BGQ_INCIR  := "0"
	BGQ->BGQ_INCCSL := "0"
	BGQ->BGQ_INCCOF := "0"
	BGQ->BGQ_INCPIS := "0"
	BGQ->BGQ_INCINS := "0"
	BGQ->BGQ_INCIR  := "0"
	BGQ->BGQ_CODOPE := cCodOpe
	BGQ->BGQ_OBS    := "Desconto relativo ao adicional " + cCodSeq + ". Motivo: Curva de Gauss."
	BGQ->BGQ_LANAUT := "1"          
	BGQ->BGQ_INTERC := "0"
	BGQ->BGQ_CONMFT := "0"
	BGQ->(MsUnLock())  
	
	BGQ->(DbSkip())
EndDo
    
Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммямммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAJUSTASX1 ╨Autor  ЁThiago Machado Correa╨ Data Ё  28/09/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммомммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCria o pergunte padrao                                       ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                          ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AJUSTASX1()

Local aRegs	:=	{}

aadd(aRegs,{"PLS041","01","Operadora"        ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","B39",""})
aadd(aRegs,{"PLS041","02","Ano"              ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLS041","03","Mes"              ,"","","mv_ch3","C", 2,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLS041","04","Rda Inicial"      ,"","","mv_ch4","C", 6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","BAU",""})
aadd(aRegs,{"PLS041","05","Rda Final"        ,"","","mv_ch5","C", 6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","BAU",""})
aadd(aRegs,{"PLS041","06","Modalidade"       ,"","","mv_ch6","C", 9,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","BYV",""})
aadd(aRegs,{"PLS041","07","Cons. Notas em CO","","","mv_ch7","N", 1,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLS041","08","Cons. Internacoes","","","mv_ch8","N", 1,0,0,"C","","mv_par08","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLS041","09","Executar"         ,"","","mv_ch9","N", 1,0,0,"C","","mv_par09","Aplica Calculo","","","","","Cancela Calculo","","","","","","","","","","","","","","","","","","","",""})
  
PlsVldPerg( aRegs )


Return
