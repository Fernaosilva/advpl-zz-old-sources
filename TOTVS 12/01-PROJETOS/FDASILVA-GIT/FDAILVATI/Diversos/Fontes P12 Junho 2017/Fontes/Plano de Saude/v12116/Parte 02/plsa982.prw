
#Include "PLSMGER.CH"
#Include "PROTHEUS.CH"

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA982CalЁ Autor Ё Thiago Machado Correa Ё Data Ё 24.08.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Validacoes antes de Calcular o Auto-Gerado                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё AP                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function Plsa982Cal

Local cOperad := ""
Local cAno    := ""
Local cMes    := ""
Local cRdaIni := ""
Local cRdaFim := "" 
Local cModali := ""
Local cSequen := ""
LOCAL dDataDe := ctod("")
LOCAL dDataAte:= ctod("")
LOCAL nArred  := "1"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se os SXs estao atualizados...                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
If (BD7->(FieldPos("BD7_PERBLQ")) == 0) .or. (BD7->(FieldPos("BD7_SEQBLQ")) == 0) .or. (BD7->(FieldPos("BD7_PERDES")) == 0) .or.;
   (BD7->(FieldPos("BD7_SEQDES")) == 0) .or. (BD7->(FieldPos("BD7_BLQAUG")) == 0) .or. (BD7->(FieldPos("BD7_PGTBLQ")) == 0) .or.;
   (BD7->(FieldPos("BD7_PGTDES")) == 0) .or. (BD7->(FieldPos("BD7_OBRPGT")) == 0) .or. (BD6->(FieldPos("BD6_LOTEAG")) == 0) .or.;
   (BD7->(FieldPos("BD7_LOTEAG")) == 0)
	MsgAlert("Dicionario de Dados desatualizado. Verifique!")
	Return
Endif     

AjustaSX1()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza as variaveis do pergunte...                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
If !Pergunte("PLA982")
	Return
EndIf   

cOperad := mv_par01
cAno    := mv_par02
cMes    := mv_par03
cRdaIni := mv_par04
cRdaFim := mv_par05
cModali := mv_par06
dDataDe := mv_par07
dDataAte:= mv_par08
nArred  := mv_par09
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida o pergunte...													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   

If Len(alltrim(cAno)) == 0
	MsgAlert("Informe o Ano!")
	Return
Endif

If Len(alltrim(cMes)) == 0
	MsgAlert("Informe o Mes!")
	Return
Endif

If Len(alltrim(cRdaIni+cRdaFim)) == 0
	MsgAlert("Informe a Rda!")
	Return
Endif

If Len(alltrim(cModali)) == 0
	MsgAlert("Informe a Modalidade!")
	Return
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Valida Sequencial...													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
cSQL := " SELECT MAX(BYM_SEQUEN) MAX FROM " + RetSqlName("BYM")
cSQL += " WHERE BYM_FILIAL = '" + xFilial("BYM") + "' AND "
cSQL +=       " BYM_COMPET = '" + cAno + cMes + "' AND "
cSQL += " D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TRBBYM")

If TRBBYM->MAX == "99"
	MsgAlert("Limite de Lotes de Auto-Gerados esgotado para esta competencia.") 
    TRBBYM->(DbCloseArea())
	Return
Else
	cSequen := strzero((val(TRBBYM->MAX)+1),2)
Endif

TRBBYM->(DbCloseArea())

If MsgYesNo("Confirma geracao do Lote de Auto-Gerados?")
	
	RptStatus( {|| PLSA983Cal(cOperad,cAno,cMes,cRdaIni,cRdaFim,cModali,cSequen,dDataDe,dDataAte,nArred) },"Lote de Auto-Gerado","Processando...")

Endif

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA983CalЁ Autor Ё Thiago Machado Correa Ё Data Ё 24.08.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Calcula o Auto-Gerado                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё AP                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSA983Cal(cOperad,cAno,cMes,cRdaIni,cRdaFim,cModali,cSequen,dDataDe,dDataAte,nArred)

Local cQuery1 := ""
Local cQuery2 := ""
Local cSql    := ""
Local cCodRda := ""
Local cCodEsp := ""
Local cCodSol := ""
Local cChave  := ""
Local cChaBD6 := ""
Local nQtdCon := 0
Local nTmp    := 0
Local nQtdMax := 0
Local nPos    := 0
Local nReg    := 0
Local nCt1    := 0
Local nCt2    := 0
Local nTotRda := 0
Local nNiveis := 0
Local nQtdSob := 0
Local nFor    := 0   
Local nDifere := 0
Local nQtdBlq := 0
Local nQtdDes := 0            
Local nTipoAG := 0
Local aRetQ   := {}
Local aProc   := {}
Local aReg    := {}
Local aProRes := {}
Local aPresta := {} 
Local aAGNive := {}
Local aCopRes := {}
Local lContin := .T.
Local lBD7	  := .T.
Local lAchou  := .T.                   
Local lGrava  := .T.
Local cCodCon := GetNewPar("MV_PLSCDCO",'')

aRetQ := PLSRQCon("BD6_CODPAD","BD6_CODPRO")

cQuery1 := aRetQ[1]
cQuery2 := aRetQ[2]

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena arquivos...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BYM->(DbSetOrder(1)) //Lote de Auto-Gerado
BMY->(DbSetOrder(1)) //Regras de Auto-Gerado x Especialidade
BD6->(DbSetOrder(1)) //Itens das Contas
BD7->(DbSetOrder(1)) //Itens de Pagamento das Contas
BAU->(DbSetOrder(1)) //Rda
BT5->(DbSetOrder(1)) //Contrato
BI3->(DbSetOrder(1)) //Produto
BB0->(DbSetOrder(4)) // Profissional da Saude

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona registros para regua...										 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
cSQL := " SELECT COUNT(*) QTD FROM " + RetSqlName("BBF")
cSQL += " WHERE BBF_FILIAL = '"  + xFilial("BBF") + "' AND "
cSQL +=       " BBF_CODINT =  '" + cOperad + "' AND "
cSQL +=       " BBF_CODIGO >= '" + cRdaIni + "' AND "
cSQL +=       " BBF_CODIGO <= '" + cRdaFim + "' AND "
cSQL += " D_E_L_E_T_ <> '*' "
PLSQuery(cSQL,"TRBBBF")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Prepara Regua...    			                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(TRBBBF->QTD)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha Temporario...    			                                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
TRBBBF->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona todas Rda X Especialidade da Operadora...						 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
cSQL := " SELECT BBF_CODIGO, BBF_CDESP FROM " + RetSqlName("BBF")
cSQL += " WHERE BBF_FILIAL = '"  + xFilial("BBF") + "' AND "
cSQL +=       " BBF_CODINT =  '" + cOperad + "' AND "
cSQL +=       " BBF_CODIGO >= '" + cRdaIni + "' AND "
cSQL +=       " BBF_CODIGO <= '" + cRdaFim + "' AND "
cSQL += " D_E_L_E_T_ <> '*' "
cSQL += " ORDER BY BBF_CODIGO "
PLSQuery(cSQL,"TRBBBF")

While TRBBBF->(!Eof())
	
	aProc   := {}
	aReg    := {}
   	cCodRDA := TRBBBF->BBF_CODIGO
    cCodEsp := TRBBBF->BBF_CDESP

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Incrementa Regua...			                                          Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	IncRegua()

	nPos := Ascan(aPresta, cCodRda)
	
	If nPos == 0
		aadd(aPresta,cCodRda)
	Endif

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona BAU...													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	BAU->(DbSetOrder(1))
    If ! BAU->(DbSeek(xFilial("BAU")+cCodRda))
    	TRBBBF->(DbSkip())
    	Loop		    	
    Endif          
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica RDA parametrizada para nao ser tratada no auto-gerado       Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
    If  BAU->(FieldPos("BAU_AUTGER")) > 0 .and. BAU->BAU_AUTGER == "0"
    	TRBBBF->(DbSkip())
    	Loop		    	
    Endif          
    
	BAU->(DbSetOrder(5))

  	cCodSol := BAU->BAU_CODBB0
    		    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciona todas as regras de Auto-Gerado para a Especialidade...		 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
    If BMY->(DbSeek(xFilial("BMY")+cOperad+cCodEsp))

		nQtdCon := 0        

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica o nro de consultas da Rda naquela Especialidade...		 	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_CODPLA, BD6_QTDPRO FROM " + RetSqlName("BD6")
		cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
		cSQL +=       " BD6_CODOPE = '" + cOperad + "' AND "
		cSQL +=       " BD6_CODESP = '" + cCodEsp + "' AND "
		cSQL +=       " BD6_OPERDA = '" + cOperad + "' AND "
		cSQL +=       " BD6_CODRDA = '" + cCodRDA + "' AND "
		cSQL +=       " BD6_MESPAG = '" + cMes    + "' AND "
		cSQL +=       " BD6_ANOPAG = '" + cAno    + "' AND "
		cSQL +=       " BD6_DATPRO >= '"+dtos(dDataDe)+"'  AND "
		cSQL +=       "	BD6_DATPRO <= '"+dtos(dDataAte)+"' AND "
		cSQL +=       " BD6_LOTEAG = '        ' AND "
		cSQL +=       " BD6_OPELOT = '    ' AND "
		cSQL +=       " BD6_FASE = '3' AND "
		cSQL +=       " BD6_SITUAC = '1' AND "
		cSQL += cQuery1 + " AND " + cQuery2 + " AND "
		cSQL += " D_E_L_E_T_ <> '*' "
		cSQL += " ORDER BY BD6_DATPRO "
		PLSQuery(cSQL,"TRBBD6")

		While TRBBD6->(!Eof()) 
		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica Modalidade de Cobranca...									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BT5->(DbSeek(xFilial("BT5")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON)))
				
				If BT5->BT5_INTERC == "1"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Intercambio...														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If ! ("IN" $ cModali)
						TRBBD6->(DbSkip())
						Loop
					Endif
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pessoa Juridica...													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BI3->(DbSeek(xFilial("BI3")+TRBBD6->(BD6_OPEUSR+BD6_CODPLA)))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBBD6->(DbSkip())
						Loop
					Endif
				Endif
				
			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pessoa Fisica...													 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If BI3->(DbSeek(xFilial("BI3")+TRBBD6->(BD6_OPEUSR+BD6_CODPLA)))
					
					If alltrim(BI3->BI3_MODPAG) == "1"
						If ! ("PP" $ cModali)
							TRBBD6->(DbSkip())
							Loop
						Endif
					Else
						If ! ("CO" $ cModali)
							TRBBD6->(DbSkip())
							Loop
						Endif
					Endif
					
				Else
					TRBBD6->(DbSkip())
					Loop
				Endif
			Endif
        

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Marca consulta como lida...											 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		    If ! BD6->(DbSeek(xFilial("BD6")+TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		    	TRBBD6->(DbSkip())
		    	Loop		    	
		    Else
				BD6->(RecLock("BD6",.F.))
				BD6->BD6_LOTEAG := cSequen+cAno+cMes
				BD6->(MsUnlock())								
		    Endif

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acumula total de Consultas...										 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			nQtdCon += TRBBD6->BD6_QTDPRO

			TRBBD6->(DbSkip())
		EndDo        

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha Temporario...													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
        TRBBD6->(DbCloseArea())

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica exames auto-gerados...					 					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_CODPLA, R_E_C_N_O_ REG FROM " + RetSqlName("BD6")
		cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
		cSQL +=       " BD6_CODOPE = '" + cOperad + "' AND "
		cSQL +=       " BD6_CODESP = '" + cCodEsp + "' AND "
		cSQL +=       " BD6_OPERDA = '" + cOperad + "' AND "
		cSQL +=       " BD6_CDPFSO = '" + cCodSol + "' AND "
		cSQL +=       " BD6_MESPAG = '" + cMes    + "' AND "
		cSQL +=       " BD6_ANOPAG = '" + cAno    + "' AND "
		cSQL +=       " BD6_DATPRO >= '"+dtos(dDataDe)+"'  AND "
		cSQL +=       " BD6_DATPRO <= '"+dtos(dDataAte)+"' AND "
		cSQL +=       " BD6_OPELOT = '    ' AND "
		cSQL +=       " BD6_FASE = '3' AND "
		cSQL +=       " BD6_SITUAC = '1' AND "
		cSQL += " (NOT(" + cQuery1 + " AND " + cQuery2 + ")) AND "
		cSQL += " D_E_L_E_T_ <> '*' "
		PLSQuery(cSQL,"TRBPRO")

		While TRBPRO->(!Eof())        

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica Modalidade de Cobranca...									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BT5->(DbSeek(xFilial("BT5")+TRBPRO->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON)))
				
				If BT5->BT5_INTERC == "1"
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Intercambio...														 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If ! ("IN" $ cModali)
						TRBPRO->(DbSkip())
						Loop
					Endif
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Pessoa Juridica...													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BI3->(DbSeek(xFilial("BI3")+TRBPRO->(BD6_OPEUSR+BD6_CODPLA)))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBPRO->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBPRO->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBPRO->(DbSkip())
						Loop
					Endif
				Endif
				
			Else
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pessoa Fisica...													 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If BI3->(DbSeek(xFilial("BI3")+TRBPRO->(BD6_OPEUSR+BD6_CODPLA)))
					
					If alltrim(BI3->BI3_MODPAG) == "1"
						If ! ("PP" $ cModali)
							TRBPRO->(DbSkip())
							Loop
						Endif
					Else
						If ! ("CO" $ cModali)
							TRBPRO->(DbSkip())
							Loop
						Endif
					Endif
					
				Else
					TRBPRO->(DbSkip())
					Loop
				Endif
			Endif
   
            If ExistBlock("PLS982IG")
               If ! ExecBlock("PLS982IG",.F.,.F.,{TRBPRO->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN),TRBPRO->(BD6_CODPLA),TRBPRO->(BD6_CODPAD+BD6_CODPRO)})
                  TRBPRO->(DbSkip())
                  Loop            
               Endif
            Endif
               
			lGrava := .F.
			cChave := (xFilial("BD7") + TRBPRO->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))

			BD7->(DbSeek(cChave))

			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChave
				
				If ((BD7->BD7_BLOPAG <> "1") .and. (BD7->BD7_FASE == "3") .and. (BD7->BD7_SITUAC == "1") .and. (BD7->BD7_LOTEAG == Space(8)))
				
//					If BB0->(DbSeek(xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA+BD7_CODOPE)))
						If BAU->(DbSeek(xFilial("BAU")+BAU->BAU_CODBB0))
							If BAU->BAU_CODIGO == cCodRda

								lGrava := .T.

								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Marca exame como lido...											 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
								BD7->(RecLock("BD7",.F.))
								BD7->BD7_LOTEAG := cSequen+cAno+cMes
								BD7->(MsUnlock())								

							Endif	
						Endif	
//					Endif
					
			    Endif
			    
				BD7->(DbSkip())
			EndDo

			If lGrava
				aadd(aProc,{TRBPRO->BD6_CODPAD, TRBPRO->BD6_CODPRO, TRBPRO->BD6_QTDPRO })
				aadd(aReg,{ len(aProc), TRBPRO->(REG) })
			Endif
			
			TRBPRO->(DbSkip())
	    EndDo

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Fecha Temporario...													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
        TRBPRO->(DbCloseArea())

    Else
		TRBBBF->(DbSkip())
		Loop
    Endif
   
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria array agrupando os procedimentos...								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	aProRes := {}
	
	For nTmp := 1 to Len(aProc)
	
		nPos := Ascan(aProRes, {|x| x[1] = aProc[nTmp][1] .And. x[2] = aProc[nTmp][2] })
		
		If nPos > 0
			aProRes[nPos][3] += aProc[nTmp][3]
		Else
	    	aadd(aProRes,{})
	    	aProRes[Len(aProRes)] := aClone(aProc[nTmp])
	    Endif
	    
	Next

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se os procedimentos possuem regra cadastrada...				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
   	For nTmp := 1 to Len(aProRes)
   	
		aAGNive := PLSEspNiv(aProRes[nTmp][1])
		nNiveis := (aAGNive[1]+1)
		lAchou  := .F.
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca conforme o nivel do procedimento cadastrado na regra...			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		For nFor := 1 To nNiveis
		
			If nFor == 1
		    	If BMY->(DbSeek(xFilial("BMY")+cOperad+cCodEsp+aProRes[nTmp][1]+aProRes[nTmp][2]))
		    		If BMY->BMY_NIVEL == strzero(nNiveis,1)
			    		lAchou  := .T.                      
			    		nTipoAG := val(BMY->BMY_ACAO)
			    	Endif	
				Endif
			Else
				If ! lAchou
			    	If BMY->(DbSeek(xFilial("BMY")+cOperad+cCodEsp+aProRes[nTmp][1]+Substr(aProRes[nTmp][2],aAGNive[2,(nFor-1),1],aAGNive[2,(nFor-1),2])))
			    		If aAGNive[2,(nFor-1),3] == BMY->BMY_NIVEL
				    		lAchou  := .T.
				    		nTipoAG := val(BMY->BMY_ACAO)
				    	Endif	
					Endif
				Endif	
			Endif
			
		Next

    	If lAchou

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Calcula o nro maximo de exames...										 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			nQtdMax := ((BMY->BMY_PERCEN/100)*(nQtdCon))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Trata arredondamento                                                     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
            Do Case
               Case nArred == 1 // arredondamento padrao
		            nQtdMax := round(nQtdMax,0) 
               Case nArred == 2 // arredonda para cima
			        If  nQtdMax > int(nQtdMax)
			            nQtdMax := int(nQtdMax) + 1
			        Else
			            nQtdMax := int(nQtdMax)
			        Endif
               Case nArred == 3 // arredonda para baixo
		            nQtdMax := int(nQtdMax) 
            EndCase

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Calcula a Diferenca...													 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			If aProRes[nTmp][3] > nQtdMax
				nDifere := aProRes[nTmp][3] - nQtdMax
				If nDifere < 0.5
					nDifere := 0
				Endif
			Else
				nDifere := nQtdMax - aProRes[nTmp][3]
				If nDifere < 0.5
					nDifere := 0
				Endif
			Endif	
            
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se a diferenca eh valida...									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
 			If nDifere > 0
 			
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Verifica se ultrapassou o Limite...										 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
				If aProRes[nTmp][3] > nQtdMax
	
					lContin := .T.
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Calcula a quantidade a descontar...										 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		            nDifere := aProRes[nTmp][3] - nQtdMax
		            nDifere := round(nDifere,0)
		            
					While lContin

						nPos := Ascan(aProc, {|x| x[1] = aProRes[nTmp][1] .And. x[2] = aProRes[nTmp][2] })

						If nPos <> 0
							
							If round(aProc[nPos][3],0) <= nDifere
								
								lBD7 := .T.
								
								While lBD7
								
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Procura proximo registro...												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									nReg := Ascan(aReg, {|x| x[1] = nPos })
                                    
                                    If nReg == 0
                                    	lBD7 := .F.
                                    Else
                                    
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Posiciona BD6...														 Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
										BD6->(DbGoTo(aReg[nReg][2]))
										
										cChaBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
										BD7->(DbSeek(cChaBD6))
										
										While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==cChaBD6 .and. ! BD7->(Eof())
                                        
											If BD7->BD7_LOTEAG == (cSequen+cAno+cMes)
												
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//Ё Grava historico - BYN...												 Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												BYN->(RecLock("BYN",.T.))
												BYN->BYN_FILIAL := xFilial("BYN")
												BYN->BYN_CODOPE := BD7->BD7_CODOPE
												BYN->BYN_CODLDP := BD7->BD7_CODLDP
												BYN->BYN_CODPEG := BD7->BD7_CODPEG
												BYN->BYN_NUMERO := BD7->BD7_NUMERO
												BYN->BYN_ORIMOV := BD7->BD7_ORIMOV
												BYN->BYN_SEQUEN := BD7->BD7_SEQUEN
												BYN->BYN_BLOPAG := BD7->BD7_BLOPAG
												BYN->BYN_PERBLQ := BD7->BD7_PERBLQ
												BYN->BYN_SEQBLQ := BD7->BD7_SEQBLQ
												BYN->BYN_PERDES := BD7->BD7_PERDES
												BYN->BYN_SEQDES := BD7->BD7_SEQDES
												BYN->BYN_BLQAUG := BD7->BD7_BLQAUG
												BYN->BYN_OBRPGT := BD7->BD7_OBRPGT
												BYN->BYN_BLQORI := cAno + cMes
												BYN->BYN_BLQSEQ := cSequen
												BYN->BYN_DESORI := Space(6)
												BYN->BYN_DESSEQ := Space(2)
												BYN->(MsUnlock())								
												
												//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
												//Ё Glosa a Nota...															 Ё
												//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
												BD7->(RecLock("BD7",.F.))
												BD7->BD7_BLOPAG := "1"
												BD7->BD7_VLRBLO := BD7->BD7_VLRPAG
												BD7->BD7_VLRPAG := 0.00
												BD7->BD7_PERBLQ := cAno + cMes
												BD7->BD7_SEQBLQ := cSequen
												If nTipoAG == 1
													BD7->BD7_BLQAUG := "2"
												Else
													BD7->BD7_BLQAUG := "1"
												Endif	
												BD7->(MsUnlock())								
											
											Endif
												
											//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
											//Ё Alimenta controle...													 Ё
											//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
											aReg[nReg][1] := 0
											
											
										    BD7->(DbSkip())
										EndDo
								    Endif

								EndDo
                                
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Acumula totalizador...												 	 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nQtdBlq += aProc[nPos][3]
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Desfaz controle...													 	 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								lBD7 := .T.
								
								While lBD7
									
									nReg := Ascan(aReg, {|x| x[1] = 0 })
									
									If nReg <> 0
										aReg[nReg][1] := nPos
									Else
										lBD7 := .F.
									Endif
									
								EndDo	

								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Atualiza valor da diferenca...											 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nDifere := (nDifere - aProc[nPos][3])
								
							Endif

							aProc[nPos][1] := "XX"
							
						Else
							lContin := .F.
						Endif
		            
					EndDo

					lContin := .T.

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Desfaz controle criado anteriormente...									 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
					While lContin
						
						nPos := Ascan(aProc, {|x| x[1] = "XX" })

						If nPos <> 0
							aProc[nPos][1] := aProRes[nTmp][1]
						Else
							lContin := .F.
						Endif
							
					EndDo
	
				Else

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Calcula a quantidade a recuperar...										 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		            nDifere := nQtdMax - aProRes[nTmp][3]
		            nDifere := round(nDifere,0)

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica procedimentos glosados pela rotina do AG...				 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
					cSQL := " SELECT BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO FROM " + RetSqlName("BD7") 
					cSQL += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
					cSQL +=       " BD7_CODOPE = '" + cOperad + "' AND "
					cSQL +=       " BD7_CDPFPR = '" + cCodSol + "' AND "
					cSQL +=       " BD7_CODRDA = '" + cCodRda + "' AND "
					cSQL +=       " BD7_CODESP = '" + cCodEsp + "' AND "
					cSQL +=       " BD7_CODPAD = '" + aProRes[nTmp][1] + "' AND "
					cSQL +=       " BD7_CODPRO = '" + aProRes[nTmp][2] + "' AND "
					cSQL +=       " BD7_OPELOT = '    ' AND "
					cSQL +=       " BD7_BLOPAG = '1' AND "
					cSQL +=       " BD7_BLQAUG = '1' AND "
					cSQL += " D_E_L_E_T_ <> '*' "
					cSQL += " GROUP BY BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO "
					PLSQuery(cSQL,"TRBPRO")
					
					While TRBPRO->(!Eof())        
					    
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Posiciona BD6...														 Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						BD6->(DbSeek(xFilial("BD6")+TRBPRO->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)))

						If round(BD6->BD6_QTDPRO,0) <= nDifere

							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Posiciona BD7...														 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							BD7->(DbSeek(xFilial("BD7")+TRBPRO->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)))
							
							While (BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==TRBPRO->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)) .and. ! BD7->(Eof())
							
								If (BD7->BD7_CDPFPR == cCodSol) .and. (BD7->BD7_CODESP == cCodEsp) .and. (BD7->BD7_CODRDA == cCodRda)
								
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Grava historico - BYN...												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									BYN->(RecLock("BYN",.T.))  
									BYN->BYN_FILIAL := xFilial("BYN")
									BYN->BYN_CODOPE := BD7->BD7_CODOPE
									BYN->BYN_CODLDP := BD7->BD7_CODLDP
									BYN->BYN_CODPEG := BD7->BD7_CODPEG
									BYN->BYN_NUMERO := BD7->BD7_NUMERO
									BYN->BYN_ORIMOV := BD7->BD7_ORIMOV
									BYN->BYN_SEQUEN := BD7->BD7_SEQUEN
									BYN->BYN_BLOPAG := BD7->BD7_BLOPAG
									BYN->BYN_PERBLQ := BD7->BD7_PERBLQ
									BYN->BYN_SEQBLQ := BD7->BD7_SEQBLQ
									BYN->BYN_PERDES := BD7->BD7_PERDES
									BYN->BYN_SEQDES := BD7->BD7_SEQDES
									BYN->BYN_BLQAUG := BD7->BD7_BLQAUG
									BYN->BYN_OBRPGT := BD7->BD7_OBRPGT
									BYN->BYN_BLQORI := BD7->BD7_PERBLQ
									BYN->BYN_BLQSEQ := BD7->BD7_SEQBLQ
									BYN->BYN_DESORI := cAno + cMes
									BYN->BYN_DESSEQ := cSequen
									BYN->(MsUnlock())								
									
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Reativa a Nota...														 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									BD7->(RecLock("BD7",.F.))
									BD7->BD7_BLOPAG := "0"
									BD7->BD7_VLRPAG := BD7->BD7_VLRBLO
									BD7->BD7_VLRBLO := 0.00
									BD7->BD7_PERDES := cAno + cMes
									BD7->BD7_SEQDES := cSequen
									BD7->BD7_OBRPGT := "1"
									BD7->(MsUnlock())								
									
                                Endif
                                
								BD7->(DbSkip())
							EndDo
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Atualiza valor da diferenca...											 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nDifere := (nDifere - BD6->BD6_QTDPRO)

							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Acumula totalizador...												 	 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nQtdDes += BD6->BD6_QTDPRO
							
						Endif								
						
						TRBPRO->(DbSkip())
				    EndDo
		
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Fecha Temporario...													 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			        TRBPRO->(DbCloseArea())
					
				Endif
				
			Endif
			
	   	Endif
	   	
   	Next
   	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica os Exames nao solicitados no mes...						 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	aCopRes := aClone(aProRes)
	aProc   := {} 
	aProRes := {}
	aReg    := {}

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica procedimentos glosados pela rotina do AG...				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	cSQL := " SELECT BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO, R_E_C_N_O_ FROM " + RetSqlName("BD7") 
	cSQL += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
	cSQL +=       " BD7_CODOPE = '" + cOperad + "' AND "
	cSQL +=       " BD7_CDPFPR = '" + cCodSol + "' AND "
	cSQL +=       " BD7_CODRDA = '" + cCodRda + "' AND "
	cSQL +=       " BD7_CODESP = '" + cCodEsp + "' AND "
	cSQL +=       " BD7_OPELOT = '    ' AND "
	cSQL +=       " BD7_BLOPAG = '1' AND "
	cSQL +=       " BD7_BLQAUG = '1' AND "
	cSQL += " D_E_L_E_T_ <> '*' "
	cSQL += " ORDER BY BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO "
	PLSQuery(cSQL,"TRBPRO")

	While TRBPRO->(!Eof())

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BD6...														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BD6->(DbSeek(xFilial("BD6")+TRBPRO->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)))

		aadd(aProc,{BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_QTDPRO })

		cChave := TRBPRO->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava aReg...														 	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While TRBPRO->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==cChave .and. TRBPRO->(!Eof())

			aadd(aReg,{ len(aProc), TRBPRO->R_E_C_N_O_ })

			TRBPRO->(DbSkip())
		EndDo
		
    EndDo

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha Temporario...													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
    TRBPRO->(DbCloseArea())
    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria array agrupando os procedimentos...								 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	aProRes := {}
	
	For nTmp := 1 to Len(aProc)
	    
		nPos := Ascan(aCopRes, {|x| x[1] = aProc[nTmp][1] .And. x[2] = aProc[nTmp][2] })

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Serao analisados somente os procedimentos nao analisados anteriormente...Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		If nPos == 0
		
			nPos := Ascan(aProRes, {|x| x[1] = aProc[nTmp][1] .And. x[2] = aProc[nTmp][2] })
			
			If nPos > 0
				aProRes[nPos][3] += aProc[nTmp][3]
			Else
		    	aadd(aProRes,{})
		    	aProRes[Len(aProRes)] := aClone(aProc[nTmp])
		    Endif
		    
	    Endif
	    
	Next

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se os procedimentos possuem regra cadastrada...				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
   	For nTmp := 1 to Len(aProRes)
   	
		aAGNive := PLSEspNiv(aProRes[nTmp][1])
		nNiveis := (aAGNive[1]+1)
		lAchou  := .F.
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca conforme o nivel do procedimento cadastrado na regra...			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		For nFor := 1 To nNiveis
		
			If nFor == 1
		    	If BMY->(DbSeek(xFilial("BMY")+cOperad+cCodEsp+aProRes[nTmp][1]+aProRes[nTmp][2]))
		    		If BMY->BMY_NIVEL == strzero(nNiveis,1)
			    		lAchou := .T.
			    	Endif	
				Endif
			Else
				If ! lAchou
			    	If BMY->(DbSeek(xFilial("BMY")+cOperad+cCodEsp+aProRes[nTmp][1]+Substr(aProRes[nTmp][2],aAGNive[2,(nFor-1),1],aAGNive[2,(nFor-1),2])))
			    		If aAGNive[2,(nFor-1),3] == BMY->BMY_NIVEL
				    		lAchou := .T.
				    	Endif	
					Endif
				Endif	
			Endif
			
		Next

    	If lAchou

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Calcula o nro maximo de exames...										 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			nQtdMax := ((BMY->BMY_PERCEN/100)*(nQtdCon))
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Trata arredondamento                                                     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
            Do Case
               Case nArred == 1 // arredondamento padrao
		            nQtdMax := round(nQtdMax,0) 
               Case nArred == 2 // arredonda para cima
			        If  nQtdMax > int(nQtdMax)
			            nQtdMax := int(nQtdMax) + 1
			        Else
			            nQtdMax := int(nQtdMax)
			        Endif
               Case nArred == 3 // arredonda para baixo
		            nQtdMax := int(nQtdMax) 
            EndCase

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Calcula a quantidade a recuperar...										 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			nDifere := nQtdMax
            nDifere := round(nDifere,0)            
			
			If nDifere < 0.5
				nDifere := 0
			Endif

 			If nDifere > 0
 			
 				lContin := .T.

				While lContin

					nPos := Ascan(aProc, {|x| x[1] = aProRes[nTmp][1] .And. x[2] = aProRes[nTmp][2] })

					If nPos <> 0
						
						If round(aProc[nPos][3],0) <= nDifere
							
							lBD7 := .T.
							
							While lBD7
							
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Procura proximo registro...												 Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nReg := Ascan(aReg, {|x| x[1] = nPos })
                                    
                                If nReg == 0
                                  	lBD7 := .F.
                                Else
                                    
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Posiciona BD7...														 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									BD7->(DbGoTo(aReg[nReg][2]))
									
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Grava historico - BYN...												 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									BYN->(RecLock("BYN",.T.))  
									BYN->BYN_FILIAL := xFilial("BYN")
									BYN->BYN_CODOPE := BD7->BD7_CODOPE
									BYN->BYN_CODLDP := BD7->BD7_CODLDP
									BYN->BYN_CODPEG := BD7->BD7_CODPEG
									BYN->BYN_NUMERO := BD7->BD7_NUMERO
									BYN->BYN_ORIMOV := BD7->BD7_ORIMOV
									BYN->BYN_SEQUEN := BD7->BD7_SEQUEN
									BYN->BYN_BLOPAG := BD7->BD7_BLOPAG
									BYN->BYN_PERBLQ := BD7->BD7_PERBLQ
									BYN->BYN_SEQBLQ := BD7->BD7_SEQBLQ
									BYN->BYN_PERDES := BD7->BD7_PERDES
									BYN->BYN_SEQDES := BD7->BD7_SEQDES
									BYN->BYN_BLQAUG := BD7->BD7_BLQAUG
									BYN->BYN_OBRPGT := BD7->BD7_OBRPGT
									BYN->BYN_BLQORI := BD7->BD7_PERBLQ
									BYN->BYN_BLQSEQ := BD7->BD7_SEQBLQ
									BYN->BYN_DESORI := cAno + cMes
									BYN->BYN_DESSEQ := cSequen
									BYN->(MsUnlock())									
									
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Reativa a Nota...														 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									BD7->(RecLock("BD7",.F.))
									BD7->BD7_BLOPAG := "0"
									BD7->BD7_VLRPAG := BD7->BD7_VLRBLO
									BD7->BD7_VLRBLO := 0.00
									BD7->BD7_PERDES := cAno + cMes
									BD7->BD7_SEQDES := cSequen
									BD7->BD7_OBRPGT := "1"
									BD7->(MsUnlock())

									//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Alimenta controle...													 Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
									aReg[nReg][1] := 0
									
							    Endif

							EndDo
                                
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Acumula totalizador...												 	 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nQtdDes += aProc[nPos][3]
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Desfaz controle...													 	 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							lBD7 := .T.
							
							While lBD7
								
								nReg := Ascan(aReg, {|x| x[1] = 0 })
								
								If nReg <> 0
									aReg[nReg][1] := nPos
								Else
									lBD7 := .F.
								Endif
								
							EndDo	

							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Atualiza valor da diferenca...											 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nDifere := (nDifere - aProc[nPos][3])
							
						Endif

						aProc[nPos][1] := "XX"
						
					Else
						lContin := .F.
					Endif
	            
				EndDo

				lContin := .T.

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Desfaz controle criado anteriormente...									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
				While lContin
					
					nPos := Ascan(aProc, {|x| x[1] = "XX" })

					If nPos <> 0
						aProc[nPos][1] := aProRes[nTmp][1]
					Else
						lContin := .F.
					Endif
						
				EndDo
 				
            Endif
            
        Endif

	Next

	TRBBBF->(DbSkip())
EndDo   

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha Temporario...													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
TRBBBF->(DbCloseArea())

nTotRda := Len(aPresta)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava o Lote...															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BYM->(RecLock("BYM",.T.))
BYM->BYM_FILIAL := xFilial("BYM")
BYM->BYM_CODOPE := cOperad
BYM->BYM_COMPET := cAno + cMes
BYM->BYM_SEQUEN := cSequen
BYM->BYM_USUARI := Upper(PLRETOPE())
BYM->BYM_DATA   := Date()
BYM->BYM_HORA   := Time()
BYM->BYM_ESTTRB := GetComputerName()
BYM->BYM_QTDRDA := nTotRda
BYM->BYM_QTDBLQ := nQtdBlq
BYM->BYM_QTDDES := nQtdDes
BYM->(MsUnlock())

Return

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммямммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAjustaSX1 ╨Autor  ЁThiago Machado Correa╨ Data Ё  24/08/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммомммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCria o pergunte padrao                                       ╨╠╠
╠╠лммммммммммьммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                          ╨╠╠
╠╠хммммммммммоммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function AjustaSX1()

Local aRegs	:=	{}

SX1->(DbSetOrder(1))
If SX1->(DbSeek("PLA982    07"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif   

SX1->(DbSetOrder(1))
If SX1->(DbSeek("PLA982    08"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif   

SX1->(dbSetOrder(1))
If SX1->(msSeek("PLA982    01"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif

SX1->(dbSetOrder(1))
If SX1->(msSeek("PLA982    01"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif 

SX1->(dbSetOrder(1))
If SX1->(msSeek("PLA982    04"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif 

SX1->(dbSetOrder(1))
If SX1->(msSeek("PLA982    05"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif 

SX1->(dbSetOrder(1))
If SX1->(msSeek("PLA982    06"))
   SX1->(RecLock("SX1",.F.))
   SX1->(DbDelete())
   SX1->(MsUnLock())
Endif 

aadd(aRegs,{"PLA982","01","Operadora"     ,"","","mv_ch1","C", 4,0,0,"G",'ExistCpo("BA0")',"mv_par01",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","B89PLS","","",""})
aadd(aRegs,{"PLA982","02","Ano"           ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA982","03","Mes"           ,"","","mv_ch3","C", 2,0,0,"G","","mv_par03",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA982","04","Rda Inicial"   ,"","","mv_ch4","C", 6,0,0,"G","","mv_par04",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","BAUPLS","","",""})
aadd(aRegs,{"PLA982","05","Rda Final"     ,"","","mv_ch5","C", 6,0,0,"G","","mv_par05",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","BAUPLS","","",""})
aadd(aRegs,{"PLA982","06","Modalidade"    ,"","","mv_ch6","C", 9,0,0,"G","","mv_par06",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","BYVPLS","","",""})
aadd(aRegs,{"PLA982","07","Dt.Atend.De?"  ,"","","mv_ch7","D", 8,0,0,"G","","mv_par07",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA982","08","Dt.Atend.Ate?" ,"","","mv_ch8","D", 8,0,0,"G","","mv_par08",""      ,"","","","",""         ,"","","","",""          ,"","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA982","09","Arredond. Qtd?","","","mv_ch8","N", 1,0,0,"C","","mv_par09","PadrЦo","","","","","Para cima","","","","","Para baixo","","","","","","","","","","","","","","",""})

PlsVldPerg( aRegs )

Return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁPLSA982ExcЁ Autor Ё Thiago Machado Correa Ё Data Ё 25.08.04 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao para exclusao dos arquivos relacionados ao processo Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё AP                                                         Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSA982Exc(nRecno)

Local cSql    := "" 
Local cCompet := ""
Local cSequen := ""
Local cOperad := ""  
Local cQuery  := ""
Local cChave  := ""    
Local cChaYN  := ""
Local nBlqQtd := 0
Local nDesQtd := 0
Local nReg    := 0
Local lCnt    := .T.      
Local lDelBYN := .F.
Local cBD7    := RetSqlName("BD7")
Local cBYM    := RetSqlName("BYM")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem...                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
MsProcTXT("Excluindo...")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona BYM...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BYM->(DbGoTo(nRecno))

cCompet := BYM->BYM_COMPET
cSequen := BYM->BYM_SEQUEN
cOperad := BYM->BYM_CODOPE
nBlqQtd := BYM->BYM_QTDBLQ
nDesQtd := BYM->BYM_QTDDES

If (nBlqQtd+nDesQtd) > 0

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se eh a ultima competencia...									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	cSql := " SELECT MAX(BYM_COMPET) MAX FROM " + cBYM
	cSql += " WHERE BYM_FILIAL = '" + xFilial("BYM") + "' AND "
	cSql +=       " BYM_CODOPE = '" + cOperad + "' AND "
	cSql += " D_E_L_E_T_ <> '*' "
	
	PLSQuery(cSQL,"TRB")
	
	If BYM->BYM_COMPET <> TRB->MAX
		TRB->(DbCloseArea())
		MsgAlert("Somente o ultimo Lote pode ser excluido!")
		Return
	Endif
	
	TRB->(DbCloseArea())
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se eh o ultimo sequencial...									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	cSql := " SELECT MAX(BYM_SEQUEN) MAX FROM " + cBYM
	cSql += " WHERE BYM_FILIAL = '" + xFilial("BYM") + "' AND "
	cSql +=       " BYM_CODOPE = '" + cOperad + "' AND "
	cSql +=       " BYM_COMPET = '" + cCompet + "' AND "
	cSql += " D_E_L_E_T_ <> '*' "
	
	PLSQuery(cSQL,"TRB")
	
	If BYM->BYM_SEQUEN <> TRB->MAX
		TRB->(DbCloseArea())
		MsgAlert("Somente o ultimo Lote pode ser excluido!")
		Return
	Endif
	
	TRB->(DbCloseArea())
	
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ordena arquivos...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BD6->(DbSetOrder(1))
BD7->(DbSetOrder(1))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz validacoes...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
If ! LoteAGLiberado(cOperad,cCompet,cSequen)
	MsgAlert("Pagamento ja realizado. Lote nao pode ser excluido.")
	Return
Endif	

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca registros...														 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
cSql := " SELECT BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_PERBLQ, BD7_SEQBLQ, BD7_PERDES, BD7_SEQDES FROM " + cBD7
cSql += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
cSql +=       " BD7_CODOPE = '" + cOperad + "' AND "
cSql += " ( ( BD7_PERBLQ = '" + cCompet+ "' AND BD7_SEQBLQ = '" + cSequen + "' ) OR "
cSql += "   ( BD7_PERDES = '" + cCompet+ "' AND BD7_SEQDES = '" + cSequen + "' ) ) AND "
cSql += " D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TRBBD7")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Deleta regristros...													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
While TRBBD7->(!Eof())

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona BD7...														 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
	lCnt := BD7->(DbSeek(xFilial("BD7")+TRBBD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)))

	While lCnt
	
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona BYN...														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		cChaYN := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_PERBLQ+BD7_SEQBLQ+BD7_PERDES+BD7_SEQDES)
		
		If BYN->(DbSeek(xFilial("BYN")+cChaYN))
			
			lDelBYN := .F.
			nReg    := BD7->(Recno())
			cChave  := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Restaura BD7...														 	 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			While BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==cChave .and. !TRBBD7->(Eof())
			
				If ( BD7->BD7_PERBLQ = cCompet .and. BD7->BD7_SEQBLQ = cSequen ) .or. ;
				   ( BD7->BD7_PERDES = cCompet .and. BD7->BD7_SEQDES = cSequen ) 
		
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_PERBLQ := BYN->BYN_PERBLQ
					BD7->BD7_SEQBLQ := BYN->BYN_SEQBLQ
					BD7->BD7_PERDES := BYN->BYN_PERDES
					BD7->BD7_SEQDES := BYN->BYN_SEQDES
					BD7->BD7_BLQAUG := BYN->BYN_BLQAUG
					BD7->BD7_OBRPGT := BYN->BYN_OBRPGT
					If BYN->BYN_BLOPAG == "0" .and. BD7->BD7_BLOPAG == "1"
						BD7->BD7_VLRPAG := BD7->BD7_VLRBLO
						BD7->BD7_VLRBLO := 0.00
					Else
						If BYN->BYN_BLOPAG == "1" .and. BD7->BD7_BLOPAG == "0"
							BD7->BD7_VLRBLO := BD7->BD7_VLRPAG
							BD7->BD7_VLRPAG := 0.00
						Endif
					Endif	
					BD7->BD7_BLOPAG := BYN->BYN_BLOPAG
					BD7->(MsUnlock())
					
					lDelBYN := .T.
					
				Endif
				
				BD7->(DbSkip())
            EndDo             
            
            BD7->(DbGoTo(nReg))
            
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Exclui BYN...														 	 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
			If lDelBYN
				BYN->(DbSeek(xFilial("BYN")+cChaYN))
			    While BYN->(BYN_CODOPE+BYN_CODLDP+BYN_CODPEG+BYN_NUMERO+BYN_ORIMOV+BYN_SEQUEN+BYN_BLQORI+BYN_BLQSEQ+BYN_DESORI+BYN_DESSEQ)==cChaYN .and. ! BYN->(Eof())
			
					BYN->(RecLock("BYN"))
					BYN->(DbDelete())
					BYN->(MsUnlock())
			
			    	BYN->(DbSkip())
			    EndDo
			Else
		    	lCnt := .F.
			Endif
	    Else
	    	lCnt := .F.
	    Endif
	
	EndDo

	TRBBD7->(DbSkip())		
EndDo

TRBBD7->(DbCloseArea())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desmarca as consultas...											 	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
cQuery := " UPDATE " + RetSqlName("BD6") + " SET BD6_LOTEAG = '        ' " 
cQuery += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cQuery +=       "	BD6_CODOPE = '" + cOperad + "' AND "
cQuery +=       "	BD6_LOTEAG = '" + cSequen + cCompet + "' AND "
cQuery += " D_E_L_E_T_ <> '*' "
TcSqlExec(cQuery)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Desmarca as consultas...											 	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
cQuery := " UPDATE " + RetSqlName("BD7") + " SET BD7_LOTEAG = '        ' " 
cQuery += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
cQuery +=       "	BD7_CODOPE = '" + cOperad + "' AND "
cQuery +=       "	BD7_LOTEAG = '" + cSequen + cCompet + "' AND "
cQuery += " D_E_L_E_T_ <> '*' "
TcSqlExec(cQuery)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exclui BYM...														 	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
BYM->(RecLock("BYM"))
BYM->(DbDelete())
BYM->(MsUnlock())

Return .T.

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    ЁLoteAGLiberadoЁ Autor Ё Thiago Machado Correa Ё Data Ё 25.08.04 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Funcao para verificar se o lote pode ser excluido              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё AP                                                             Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function LoteAGLiberado(cOperad,cCompet,cSequen)

Local cSql := ""
Local lRet := .T.
Local cBD7 := RetSqlName("BD7")

cSql := " SELECT COUNT(*) QTD FROM " + cBD7
cSql += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
cSql +=       " BD7_CODOPE = '" + cOperad + "' AND "
cSql += " ( ( BD7_PERBLQ = '" + cCompet+ "' AND BD7_SEQBLQ = '" + cSequen + "' AND BD7_PGTBLQ <> '    ') OR "
cSql += "   ( BD7_PERDES = '" + cCompet+ "' AND BD7_SEQDES = '" + cSequen + "' AND BD7_PGTDES <> '    ') ) AND "
cSql += " D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TRB")

If TRB->QTD > 0
	lRet := .F.
Endif

TRB->(DbCloseArea())


Return lRet
