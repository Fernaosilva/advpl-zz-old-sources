#INCLUDE "PROTHEUS.CH"
#INCLUDE "CNTA150.CH"
#INCLUDE "ApWizard.ch"

//Situacoes de contrato
#DEFINE DEF_SCANC "01" //Cancelado
#DEFINE DEF_SELAB "02" //Em Elaboracao
#DEFINE DEF_SEMIT "03" //Emitido
#DEFINE DEF_SAPRO "04" //Em Aprovacao
#DEFINE DEF_SVIGE "05" //Vigente
#DEFINE DEF_SPARA "06" //Paralisado
#DEFINE DEF_SSPAR "07" //Sol Fina.
#DEFINE DEF_SFINA "08" //Finalizado
#DEFINE DEF_SREVS "09" //Revisao
#DEFINE DEF_SREVD "10"//Revisado

//Tipos de Revisao
#DEFINE DEF_ADITI "1" //Aditivo
#DEFINE DEF_REAJU "2" //Reajuste
#DEFINE DEF_REALI "3" //Realinhamento
#DEFINE DEF_READQ "4" //Readequacao
#DEFINE DEF_PARAL "5" //Paralisacao
#DEFINE DEF_REINI "6" //Reinicio
#DEFINE DEF_CLAUS "7" //Alteracao de Clausula    
#DEFINE DEF_CRCTB "8" //Cronograma Contabil
#DEFINE DEF_INDIC "9" //Indice
#DEFINE DEF_FORNE "A" //Fornecedor

//Transacoes
#DEFINE DEF_TRAAPR "030"//AprovaГЦo de revisoes

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    ЁCN150VdAprЁ Autor Ё Marcelo Custodio      Ё Data Ё20.04.2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Valida data de aprovacao                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CN150VdApr(dExp01,dExp02,cExp03,nExp04)                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CN150VdApr                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ -dExp01 - Data de aprovacao                                Ё╠╠
╠╠Ё          Ё -dExp02 - Data de inicio do reajuste                       Ё╠╠
╠╠Ё          Ё -cExp03 - Codigo do indice                                 Ё╠╠
╠╠Ё          Ё -nExp04 - Valor do indice - referencia                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function CN150VdApr(dDataApr,dReaj,cIndc,nVlInd)
Local lRet := .T.
Local nUsrVldInd := 0 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Data de aprovacao deve ser maior que a data de inicioЁ
//Ё do reajuste                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If dDataApr < dReaj .And. !Empty(dDataApr) .And. !Empty(dReaj)
	Aviso("CNTA150",OemtoAnsi(STR0012),{"OK"})//"A data de referЙncia deve igual ou posterior a data de inМcio do reajuste."
	lRet := .F.
EndIf

If lRet
	
	If ExistBlock("CN150IND")
		nUsrVldInd := ExecBlock("CN150IND",.f.,.f.,{dDataApr,cIndc,nVlInd})
		If ValType(nUsrVldInd) == "N"
			nVlInd := nUsrVldInd
		Else
			lRet := .F.
		EndIf
	Else
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona indice do contrato                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If Posicione("CN6",1,xFilial("CN6")+cIndc,"CN6_TIPO") == "1"//Diario
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Seleciona historico do indice diario                 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("CN7")
			dbSetOrder(1)
			If !dbSeek(xFilial("CN7")+cIndc+DTOS(dDataApr))
				Aviso("CNTA150",OemToAnsi(STR0014),{"OK"})//"NЦo hА histСrico para o Мndice do contrato na data de referЙncia informada."
				lRet := .F.
			Else
				nVlInd := CN7->CN7_VLREAL
			EndIf
		Else
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Seleciona historico do indice mensal                 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("CN7")
			dbSetOrder(2)
			If !dbSeek(xFilial("CN7")+cIndc+strzero(Month(dDataApr),2)+"/"+strzero(Year(dDataApr),4))
				Aviso("CNTA150",OemToAnsi(STR0014),{"OK"})//"NЦo hА histСrico para o Мndice do contrato na data de referЙncia informada."
				lRet := .F.
			Else
				nVlInd := CN7->CN7_VLREAL
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    ЁCN150Reaj Ё Autor Ё Marcelo Custodio      Ё Data Ё20.04.2006Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Executa reajuste do contrato                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CN150Reaj(cExp01,cExp02,cExp03,lExp04)                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CN150VdApr                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ -cExp01 - Codigo do contrato                               Ё╠╠
╠╠Ё          Ё -cExp02 - Codigo da revisao                                Ё╠╠
╠╠Ё          Ё -cExp03 - Codigo da revisao de origem                      Ё╠╠
╠╠Ё          Ё -lExp04 - Medicao eventual S/N                             Ё╠╠
╠╠Ё          Ё -lExp05 - Cronograma ContАbil S/N                          Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function CN150Reaj(cContra,cRevisa,cORev,lMedeve,dReaj,dAprov,nVlInd,lFisico,lFixo,lContab)
Local aArea := GetArea()
Local nx := 0
Local ny := 0
Local lRet := .T.
Local cQuery := ""  

//Itens das planilha
Local nVlTot   := 0 //Valor total antes do reajuste
Local nVlDesc  := 0 //Valor do desconto antes do reajuste
Local nReajTot := 0 //Rejuste do item
Local nReajUnt := 0 //Reajuste do valor unitario
Local nMReajUnt:= 0 //Reajuste do valor unitario da Medicao
Local nReajDsc := 0 //Reajuste do desconto
Local lCopia   := .F.

//Planilhas
Local nReajPl  := 0 //Total de reajuste da planilha
Local nMaxItem := 0 //Armazena sequencia dos itens das planilhas
Local nItMed   := 0 //Armazena quantidade a ser recebida
Local nPlani   := 0
Local nPlItm   := 0
Local nPosNumP := 0
Local nPosItPla:= 0

Local aCopIt   := {} //Itens que serao copiados
Local aItAtd   := {} //Itens nao recebidos
Local aItDpl   := {} //Armazena itens duplicados

//Cronogramas
Local aCrons   := {} //Armazenas parcelas medidas e reajustadas
Local nPosCron := 0
Local cCondQu  := ""

//Medicao
Local nReajMed := 0
Local nPosPlan := 0
Local nPosIt   := 0

//Contrato
Local nReajCotr:= 0 //Total de reajuste do contrato
Local nReajSald:= 0 //Total de reajuste do saldo    
Local nReajSld := 0 //Saldo do item da planilha      

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Parametro que informa se havera reajuste das medicoesЁ
//Ё dentro do periodo de pesquisa                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local lReajMed  := (GetNewPar( "MV_CNREAJM", "S" ) == "S")
Local lCNRevMd  := SuperGetMV("MV_CNREVMD",.F.,.T.)
Local lCn150Pla :=ExistBlock("CN150PLA")
Local lCn150Cro :=ExistBlock("CN150CRO")    
Local lCn150ItPl:=ExistBlock("CN150ITPL")   
Local nNewInd   := 0

ProcRegua(10)
IncProc( STR0015 )//"Calculando Reajuste" 

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona no contrato                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("CN9")
dbSetOrder(1)
If dbSeek(xFilial("CN9")+cContra+cRevisa)  
	//здддддддддддддддддддддддддддддддд©
	//ЁIdentifica especie do contrato  Ё
	//Ё1 - Compra                      Ё
	//Ё2 - Venda                       Ё
	//юдддддддддддддддддддддддддддддддды
	cEspCtr := CN9->CN9_ESPCTR
	
	If !Empty(dAprov)
		IncProc( STR0016 )//"Verificando mediГУes do perМodo"
		               
		If lReajMed
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Retorna total dos itens medidos mas nao recebidos    Ё
			//Ё antes da data de inicio do reajuste                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cQuery := "SELECT CNE.CNE_NUMERO, CNE.CNE_ITEM, CNE.CNE_QUANT "
			cQuery += "  FROM "+RetSQLName("CNE")+" CNE,"+RetSQLName("CND")+" CND"
			cQuery += " WHERE CNE.CNE_FILIAL = '"+xFilial("CNE")+"'"
			cQuery += "   AND CND.CND_FILIAL = '"+xFilial("CND")+"'"
			cQuery += "   AND CNE.CNE_CONTRA = '"+cContra+"'"
			cQuery += "   AND CNE.CNE_REVISA = '"+If(lCNRevMd,cRevisa,cORev)+"'"
			cQuery += "   AND CND.CND_DTFIM  < '"+DTOS(dReaj)+"'"    
			cQuery += "   AND "
			cQuery += "     (SELECT SUM(SC7.C7_QUJE) AS C7_QUJE "
			cQuery += "        FROM "+RetSQLName("SC7")+" SC7 "
			cQuery += "       WHERE SC7.C7_MEDICAO = CND.CND_NUMMED "
			cQuery += "         AND SC7.D_E_L_E_T_ = ' ') = 0 "
			cQuery += "   AND CNE.CNE_CONTRA = CND.CND_CONTRA "
			cQuery += "   AND CNE.CNE_REVISA = CND.CND_REVISA "
			cQuery += "   AND CNE.CNE_NUMMED = CND.CND_NUMMED "
			cQuery += "   AND CNE.D_E_L_E_T_ = '' "
			cQuery += "   AND CND.D_E_L_E_T_ = '' "
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCND",.F.,.T.)
			
			While !TRBCND->(Eof())
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Preenche array com os itens medidos que ainda nao    Ё
				//Ё possuem entrada                                      Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nx := aScan(aItAtd,{|x| x[1,1] = TRBCND->CNE_NUMERO})
				If nx == 0
					aAdd(aItAtd,{})
				EndIf
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Estrutura do aItAtd                                  Ё
				//Ё aItAtd[x][1] - Numero da planilha                    Ё
				//Ё aItAtd[x][2] - Item da medicao                       Ё
				//Ё aItAtd[x][3] - Quantidade medida                     Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aAdd(aItAtd[len(aItAtd)],{TRBCND->CNE_NUMERO,TRBCND->CNE_ITEM,TRBCND->CNE_QUANT})
				TRBCND->(dbSkip())
			EndDo
			
			TRBCND->(dbCloseArea())
		EndIf

		If lFixo
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Seleciona planilhas que permitem reajuste            Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cQuery := "SELECT CNA.CNA_NUMERO,CNA.CNA_FLREAJ,CNA.R_E_C_N_O_ as RECNO "
			cQuery += "  FROM "+RetSQLName("CNA")+" CNA "
			cQuery += " WHERE CNA.CNA_FILIAL  = '"+xFilial("CNA")+"'"
			cQuery += "   AND CNA.CNA_CONTRA  = '"+cContra+"'"
			cQuery += "   AND CNA.CNA_REVISA  = '"+cRevisa+"'"
			cQuery += "   AND CNA.D_E_L_E_T_ <> '*'"
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB150CNA",.F.,.T.)
			
			While !TRB150CNA->(Eof())
				IncProc( STR0017+ TRB150CNA->CNA_NUMERO )//"Verificando planilha "
				
				If lCn150Pla
					nNewInd := ExecBlock("CN150PLA",.F.,.F.,{TRB150CNA->RECNO,dAprov})
					If ValType(nNewInd) == "N"
						nVlInd := nNewInd
					EndIf
				EndIf
				
				If TRB150CNA->CNA_FLREAJ == '1'
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Seleciona itens das planilhas que tenham sido        Ё
					//Ё adicionados antes da data de inicio do reajuste      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					cQuery := "SELECT CNB.CNB_ITEM,CNB.R_E_C_N_O_ as RECNO "
					cQuery += "  FROM "+RetSQLName("CNB")+" CNB "
					cQuery += " WHERE CNB.CNB_FILIAL  = '"+xFilial("CNB")+"'"
					cQuery += "   AND CNB.CNB_CONTRA  = '"+cContra+"'"
					cQuery += "   AND CNB.CNB_REVISA  = '"+cRevisa+"'"
					cQuery += "   AND CNB.CNB_NUMERO  = '"+TRB150CNA->CNA_NUMERO+"'"
					cQuery += "   AND CNB.D_E_L_E_T_  <> '*'"
					
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCNB",.F.,.T.)
					
					nMaxItem := TRBCNB->CNB_ITEM
					nSldNRej := 0
					
					While !TRBCNB->(Eof())
						dbSelectArea("CNB")
						dbGoTo(TRBCNB->RECNO)   
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁPonto de entrada para alterar o valor do indice de reajuste do contrato,          |
						//Ёbaseando-se pelos itens da planilha.                                              |
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If lCn150ItPl
							nNewInd := ExecBlock("CN150ITPL",.F.,.F.,{dAprov,nVlInd})
							If ValType(nNewInd) == "N"
								nVlInd := nNewInd
							EndIf
						EndIf
						
						lCopia := .F.
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Verifica se ha saldo para o item, itens sem saldo    Ё
						//Ё nao serao reajustados pois ja estao relacionados     Ё
						//Ё com as medicoes,pedidos de compra e notas de entrada Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If CNB->CNB_SLDREC > 0
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Verifica se o item possui valores a serem recebidos  Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nPlani := aScan(aItAtd,{|x| x[1,1] == CNB->CNB_NUMERO})
							If nPlani > 0
								nPlItm := aScan(aItAtd[nPlani],{|x| x[2] == CNB->CNB_ITEM})
								If nPlItm > 0
									nItMed := aItAtd[nPlani,nPlItm,3]
								Else
									nItMed := 0
								EndIf
							Else
								nItMed := 0
							EndIf
							
							If lReajMed
								lCopia := (CNB->CNB_SLDREC < CNB_QUANT .Or. nItMed > 0)
							else
								lCopia := (CNB->CNB_SLDMED < CNB->CNB_QUANT .And. CNB->CNB_SLDMED > 0)
							EndIf
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Verifica se ha itens recebidos, caso exista saldo    Ё
							//Ё recebido sera gerado uma copia do item na planilha   Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If lCopia
							
								If  (CNB->CNB_SLDREC-nItMed) > 0
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Preenche array com os itens que serao copiados       Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
									aAdd(aCopIt,Array(CNB->(FCount())))
									For nx:=1 to CNB->(FCount())
										aCopIt[len(aCopIt),nx] := CNB->(FieldGet(nx))
									Next
									
									If lReajMed
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Atualiza valores do item que sera copiado            Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
										aCopIt[len(aCopIt),CNB->(FieldPos("CNB_QUANT"))]  := CNB->CNB_SLDREC-nItMed
										aCopIt[len(aCopIt),CNB->(FieldPos("CNB_SLDREC"))] := CNB->CNB_SLDREC-nItMed
										
										RecLock("CNB",.F.)   
											CNB->CNB_QUANT -= CNB->CNB_SLDREC-nItMed  //Soma itens recebidos ou que ainda serao recebidos
											CNB->CNB_VLTOT := CNB->CNB_QUANT*CNB->CNB_VLUNIT
											CNB->CNB_VLDESC:= (CNB->CNB_VLTOT*CNB->CNB_DESC)/100
											CNB->CNB_SLDMED:= 0  //Zera saldo
											CNB->CNB_SLDREC:= nItMed
											CNB->CNB_QTDMED:= CNB->CNB_QUANT
										MsUnlock()
									Else
										//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
										//Ё Atualiza valores do item que sera copiado            Ё
										//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
										aCopIt[len(aCopIt),CNB->(FieldPos("CNB_QUANT"))]  := CNB->CNB_SLDMED
										aCopIt[len(aCopIt),CNB->(FieldPos("CNB_SLDREC"))] := CNB->CNB_SLDMED
										
										RecLock("CNB",.F.)  
											CNB->CNB_QUANT -= CNB->CNB_SLDMED//Soma itens recebidos ou que ainda serao recebidos
											CNB->CNB_VLTOT := CNB->CNB_QUANT*CNB->CNB_VLUNIT
											CNB->CNB_VLDESC:= (CNB->CNB_VLTOT*CNB->CNB_DESC)/100
											CNB->CNB_SLDREC-= CNB->CNB_SLDMED
											CNB->CNB_SLDMED:= 0//Zera saldo
											CNB->CNB_QTDMED:= CNB->CNB_QUANT
										MsUnlock()
									EndIf
								EndIf
							ElseIf CNB->CNB_SLDMED > 0
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Calcula e soma reajuste do item                      Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nReajTot := (CNB->CNB_VLTOT*nVlInd)/100
								nReajUnt := (CNB->CNB_VLUNIT*nVlInd)/100
								nReajDsc := (CNB->CNB_VLDESC*nVlInd)/100  

								RecLock("CNB",.F.) 				
									CNB->CNB_VLTOT += nReajTot
									CNB->CNB_VLUNIT+= nReajUnt
									CNB->CNB_VLDESC+= nReajDsc
								MsUnlock()
								   
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Soma total do reajuste da planilha                   Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nReajPl += (nReajTot-nReajDsc)	 												
							EndIf
						EndIf
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Verifica ordem dos itens para permitir inclusao na   Ё
						//Ё sequencia                                            Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If nMaxItem < CNB->CNB_ITEM
							nMaxItem := CNB->CNB_ITEM
						EndIf
							
						nMaxItem := Soma1(nMaxItem)
												
						RecLock("CNB",.F.) 	
							CNB->CNB_ITMDST := nMaxItem
						MsUnlock()

							
						TRBCNB->(dbSkip())
					EndDo
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica se ha itens a serem copiados                Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If len(aCopIt) > 0
						IncProc( STR0018 )//"Gerando itens reajustados"
						nPosNumP  := CNB->(FieldPos("CNB_NUMERO"))
						nPosItPla := CNB->(FieldPos("CNB_ITEM"))
						For nx:=1 to len(aCopIt)
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Armazena itens duplicados, com a origem e o destino  Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If aScan(aItDpl,{|x| x[1,1] == aCopIt[nx,nPosNumP]}) == 0
								aAdd(aItDpl,{})
							EndIf
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Estrutura do aItDpl                                  Ё
							//Ё aItDpl[x,1] - Numero da Planilha                     Ё
							//Ё aItDpl[x,2] - Item Original                          Ё
							//Ё aItDpl[x,3] - Item de destino                        Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							aAdd(aItDpl[len(aItDpl)],{aCopIt[nx,nPosNumP],aCopIt[nx,nPosItPla],nMaxItem})
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Gera copia do item                                   Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							RecLock("CNB",.T.)
								For nY := 1 to FCount()
									FieldPut(ny,aCopIt[nx,ny])
								Next nY
								
								nReajUnt := (CNB->CNB_VLUNIT*nVlInd)/100
								nVlTot   := CNB->CNB_QUANT*CNB->CNB_VLUNIT    //Valor total dos itens antes do reajuste
								nVlDesc  := (nVlTot*CNB->CNB_DESC)/100        //Valor do desconto sem reajuste
								
								CNB->CNB_ITEM	  := nMaxItem
								CNB->CNB_VLUNIT += nReajUnt
								CNB->CNB_VLTOT  := CNB->CNB_QUANT*CNB->CNB_VLUNIT
								CNB->CNB_VLDESC := (CNB_VLTOT*CNB->CNB_DESC)/100
								CNB->CNB_QTDMED := CNB->CNB_QUANT-CNB->CNB_SLDMED
							MsUnlock()
													                                                                                                 			
							nReajTot := CNB->CNB_VLTOT-nVlTot
							nReajDsc := CNB->CNB_VLDESC-nVlDesc
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Soma reajuste da planilha                            Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nReajPl  += nReajTot-nReajDsc
						Next nx
						
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Limpa array de copias                                Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						aCopIt := {}
					EndIf
					
					TRBCNB->(dbCloseArea())
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Aplica reajuste ao cabecalho da planilha             Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					dbSelectArea("CNA")
					dbGoTo(TRB150CNA->RECNO)
					RecLock("CNA",.F.)
						CNA->CNA_VLTOT += nReajPl
						CNA->CNA_SALDO += (CNA_SALDO*nVlInd)/100
					MsUnlock()
		
					nReajSald += CNA->CNA_SALDO
					
					If lReajMed
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Seleciona medicoes nao zeradas e nao recebidas       Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cQuery := "SELECT CND.R_E_C_N_O_ as RECNO,CND.CND_NUMMED "
						cQuery += "  FROM "+RetSQLName("CND")+" CND "
						cQuery += " WHERE CND.CND_FILIAL = '"+xFilial("CND")+"'"
						cQuery += "   AND CND.CND_DTFIM >= '"+DTOS(dReaj)+"'"
						cQuery += "   AND CND.CND_DTFIM <= '"+DTOS(dAprov)+"'"
						cQuery += "   AND CND.CND_NUMERO = '"+CNA->CNA_NUMERO+"'"
						cQuery += "   AND CND.CND_CONTRA = '"+cContra+"'"
						cQuery += "   AND CND.CND_REVISA = '"+If(lCNRevMd,cRevisa,cORev)+"'"
						cQuery += "   AND CND.CND_ZERO   = '2'"
						cQuery += "   AND "
						If cEspCtr=="1"
							cQuery += "   (SELECT SUM(SC7.C7_QUJE) AS C7_QUJE "
							cQuery += "      FROM "+RetSQLName("SC7")+" SC7 "
							cQuery += "     WHERE SC7.C7_MEDICAO = CND.CND_NUMMED "
							cQuery += "       AND SC7.D_E_L_E_T_ = ' ') = 0 "
							cQuery += " AND "
						EndIf
						cQuery += "CND.D_E_L_E_T_ = ' '"
						
						cQuery := ChangeQuery(cQuery)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCND",.F.,.T.)
						
						While !TRBCND->(Eof())
							IncProc( STR0019 + TRBCND->CND_NUMMED )//"Verificando mediГЦo "
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Seleciona itens da medicao                           Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							cQuery := "SELECT CNE.R_E_C_N_O_ as RECNO, CNE.CNE_PEDIDO "
							cQuery += "  FROM "+RetSQLName("CNE")+" CNE "
							cQuery += " WHERE CNE.CNE_FILIAL = '"+xFilial("CNE")+"'"
							cQuery += "   AND CNE.CNE_CONTRA = '"+cContra+"'"
							cQuery += "   AND CNE.CNE_REVISA = '"+If(lCNRevMd,cRevisa,cORev)+"'"
							cQuery += "   AND CNE.CNE_NUMMED = '"+TRBCND->CND_NUMMED+"'"
							cQuery += "   AND CNE.D_E_L_E_T_ = ' '"
							
							cQuery := ChangeQuery(cQuery)
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMPCNE",.F.,.T.)
							
							IncProc( STR0020 + TMPCNE->CNE_PEDIDO  )//"Estornando Pedido de Compra "
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Estorna pedido de compra da medicao                  Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды   
							If cEspCtr=="1"
								MSExecAuto({|v,x,y,z,w| MATA120(v,x,y,z,w)},1,{{"C7_NUM",TMPCNE->CNE_PEDIDO,NIL}},{},5,.F.)
	                        Else
								MSExecAuto({|x,y,z| Mata410(x,y,z)},{{"C5_NUM",TMPCNE->CNE_PEDIDO,NIL}},{},5)     
							EndIf
							
							dbSelectArea("CNE")
							While !TMPCNE->(Eof())
								CNE->(dbGoTo(TMPCNE->RECNO))
								
								nMReajUnt := (CNE->CNE_VLUNIT*nVlInd)/100								
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Verifica se o item foi duplicado na planilha         Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
								nPosPlan := nPosIt := 0
								nPosPlan := ascan(aItDpl,{|x| x[1,1] = CNE->CNE_NUMERO})
								If nPosPlan > 0
									nPosIt := ascan(aItDpl[nPosPlan],{|x| x[2] = CNE->CNE_ITEM})
								EndIf
								
								RecLock("CNE",.F.)
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Altera item da medicao de acordo com a copia gerada  Ё
									//Ё na planilha                                          Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
									If nPosIt > 0
										CNE->CNE_ITEM := aItDpl[nPosPlan,nPosIt,3]
									EndIf
								
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Aplica reajuste no item da medicao                   Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
									CNE->CNE_VLUNIT += nMReajUnt
									CNE->CNE_VLTOT  += nMReajUnt*CNE->CNE_QUANT
									CNE->CNE_VLDESC += (CNE->CNE_VLTOT*CNE->CNE_PDESC)/100
								MsUnlock()
								TMPCNE->(dbSkip())
							EndDo
							TMPCNE->(dbCloseArea())
							
							dbSelectArea("CND")
							dbGoto(TRBCND->RECNO)
							
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Calcula e aplica reajuste na medicao                 Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							nReajMed := (CND->CND_VLTOT*nVlInd)/100
							RecLock("CND",.F.)
								CND->CND_VLREAJ += nReajMed
								CND->CND_VLTOT  += nReajMed
								If !lMedeve
									CND->CND_VLPREV += nReajMed
								EndIf
							msUnlock()
							
							CNB->(FKCommit())
							CND->(FKCommit())
							CNE->(FKCommit())  
							
							CNB->(dbCommit())
							CND->(dbCommit())
							CNE->(dbCommit())	
							
						   IncProc( STR0021 )//"Gerando Pedido de Compra"
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Gera novo pedido de compra para a medicao            Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							CN120GrvPed(TRBCND->CND_NUMMED,cRevisa,,,cContra)
							
							If !lMedeve
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Armazena parcela do cronograma e valor de reajuste   Ё
								//Ё                                                      Ё
								//Ё Estrutura do aCrons:                                 Ё
								//Ё aCrons[x,1] - Numero do cronograma                   Ё
								//Ё aCrons[x,2] - Competencia da parcela                 Ё
								//Ё aCrons[x,3] - Valor do reajuste                      Ё
								//| aCrons[x,4] - Quantidade de Parcelas Reajustadas     |
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
								If (nPosCron := aScan(aCrons,{|x| x[1] == CNA->CNA_CRONOG .AND. x[2] == CND->CND_COMPET})) > 0
									//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
									//Ё Soma valor do reajuste, ja que uma parcela pode ser  Ё
									//Ё medida mais de uma vez                               Ё
									//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
									aCrons[nPosCron,3] += nReajMed
									aCrons[nPosCron,4] += 1     
								Else
									aAdd(aCrons,{CNA->CNA_CRONOG,CND->CND_COMPET,nReajMed,1})
								EndIf
							EndIf
							
							TRBCND->(dbSkip())
						EndDo
						
						TRBCND->(dbCloseArea())
					EndIf
					
					//здддддддддддддддддддддддддддддддддддддд;дддддддддддддддд©
					//Ё Soma reajuste do contrato                            Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					nReajCotr += nReajPl
					
					nReajPl := 0   
				Else
					dbSelectArea("CNA")
					dbGoTo(TRB150CNA->RECNO)
					nReajSald += CNA->CNA_SALDO
				EndIf
				
				TRB150CNA->(dbSkip())
			EndDo
			TRB150CNA->(dbCloseArea())
			
			IncProc( STR0022 )//"Atualizando saldo do contrato"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza reajuste do contrato                        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			RecLock("CN9",.F.)
				CN9->CN9_VLREAJ += nReajCotr
				CN9->CN9_VLATU  += nReajCotr
				CN9->CN9_SALDO  := nReajSald
			MsUnlock()
		Else
			nReajCotr := (CN9->CN9_SALDO*nVlInd)/100

			IncProc( STR0022 )//"Atualizando saldo do contrato"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza reajuste do contrato                        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			RecLock("CN9",.F.)
				CN9->CN9_VLREAJ += nReajCotr
				CN9->CN9_VLATU  += nReajCotr
				CN9->CN9_SALDO  += nReajCotr//(CN9->CN9_SALDO*nVlInd)/100
			MsUnlock()
		EndIf

		
		If !lMedeve
			IncProc( STR0023 )//"Verificando reajuste dos cronogramas"
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Filtra cronogramas com saldo maior que zero, e que   Ё
			//Ё pertencam a planilhas reajustadas                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cQuery := "SELECT CNF.R_E_C_N_O_ AS RECNO "
			cQuery += "  FROM "+RetSQLName("CNF")+" CNF, "+RetSQLName("CNA")+" CNA "
			cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
			cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
			cQuery += "   AND CNF.CNF_REVISA = '"+cRevisa+"'"
			cQuery += "   AND CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
			cQuery += "   AND CNA.CNA_FLREAJ = '1' "
			cQuery += "   AND CNF.CNF_SALDO  > 0   "
			cQuery += "   AND CNF.CNF_CONTRA = CNA.CNA_CONTRA "
			cQuery += "   AND CNF.CNF_REVISA = CNA.CNA_REVISA "
			cQuery += "   AND CNF.CNF_NUMERO = CNA.CNA_CRONOG "
			cQuery += "   AND CNF.D_E_L_E_T_ = '' "
			cQuery += "   AND CNA.D_E_L_E_T_ = '' "
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB150CNF",.F.,.T.)
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Executa reajuste das parcelas dos cronogramas        Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("CNF")
			While !TRB150CNF->(Eof())
				dbGoto(TRB150CNF->RECNO)

				If lCn150Cro
					nNewInd := ExecBlock("CN150CRO",.F.,.F.,{cContra,cRevisa,CNF->CNF_NUMERO,dAprov})
					If ValType(nNewInd) == "N"
						nVlInd := nNewInd
					EndIf
				EndIf

				RecLock("CNF",.F.)
					CNF->CNF_VLPREV += (CNF->CNF_SALDO*nVlInd)/100//(CNF->CNF_VLPREV*nVlInd)/100
					CNF->CNF_SALDO  += (CNF->CNF_SALDO*nVlInd)/100
				MsUnlock()
				
				TRB150CNF->(dbSkip())
			EndDo
			TRB150CNF->(dbCloseArea())
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se existem parcelas medidas que serao       Ё
			//Ё reajustadas de acordo com as medicoes                Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If len(aCrons) > 0 .And. lReajMed
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Monta query de acorodo com o array de cronogramas    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cQuery := "SELECT CNF.R_E_C_N_O_ AS RECNO "
				cQuery += "  FROM "+RetSQLName("CNF")+" CNF "
				cQuery += " WHERE CNF.CNF_FILIAL = '"+xFilial("CNF")+"'"
				cQuery += "   AND CNF.CNF_CONTRA = '"+cContra+"'"
				cQuery += "   AND CNF.CNF_REVISA = '"+cRevisa+"'"
				cQuery += "   AND "
				
				cCondQu := ""
				
				For nx := 1 to len(aCrons)
					cCondQu += "(CNF.CNF_NUMERO = '"+aCrons[nx,1]+"' AND CNF.CNF_COMPET = '"+aCrons[nx,2]+"')"
					If nx != len(aCrons)
						cCondQu += " OR "
					EndIf
				Next
				cQuery += "("+cCondQu+") AND "
				cQuery += "CNF.D_E_L_E_T_ = ''"
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB150CNF",.F.,.T.)
				
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Varre as parcelas que serao reajustadas              Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea("CNF")
				while !TRB150CNF->(Eof())
					dbGoto(TRB150CNF->RECNO)
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Verifica posicao no array e executa reajuste da      Ё
					//Ё parcela de acordo com a medicao reajustada           Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If (nPosCron := aScan(aCrons,{|x| x[1] == CNF->CNF_NUMERO .AND. x[2] == CNF->CNF_COMPET})) > 0
						RecLock("CNF",.F.)
							If CNF->CNF_VLREAL <> 0  // Soma reajuste somente se a parcela jА tenha sido medida
								CNF->CNF_VLREAL += aCrons[nPosCron,3] / aCrons[nPosCron,4]
								CNF->CNF_VLPREV += aCrons[nPosCron,3] / aCrons[nPosCron,4]
							EndIf
						MsUnlock()
					EndIf
					TRBCNF->(dbSkip())
				EndDo
				TRBCNF->(dbCloseArea())
			EndIf
		EndIf              
		
		If lContab
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Executa reajuste das parcelas dos cronogramas contАbil    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
			CN150AtuCtb(cContra,cRevisa,nVlInd,lReajMed)
		EndIf		
	Else
		lRet := .F.
	EndIf
EndIf

If lRet .And. lFisico .And. len(aItDpl) > 0
	CNA->(FkCommit())
	CNB->(FkCommit())
	CNF->(FkCommit())
	CNS->(FkCommit())
	CN150AtuFsc(cContra,cORev,cRevisa,aItDpl)
EndIf   

CNA->(dbCommit())
CNB->(dbCommit())
CNF->(dbCommit())
CNS->(dbCommit())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё PE apСs aprovaГЦo da RevisЦo de Reajuste do contrato       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ExistBlock("CN150REJ")
	ExecBlock("CN150REJ",.F.,.F.,{cContra,cRevisa,cORev,lMedeve,dReaj,dAprov,nVlInd,lFisico,lFixo,lContab})
EndIf

RestArea(aArea)
Return lRet

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    ЁCN150AtuFscЁ Autor Ё Marcelo Custodio      Ё Data Ё28.08.2006Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Atualiza o cronograma fisico quando houver novos itens      Ё╠╠
╠╠Ё          Ё no contrato                                                 Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CN150AtuFsc(cExp01,cExp02,cExp03,aExp04)                    Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CNTA150                                                     Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ -cExp01 - Codigo do contrato                                Ё╠╠
╠╠Ё          Ё -cExp02 - Codigo da revisao de origem                       Ё╠╠
╠╠Ё          Ё -cExp03 - Codigo da revisao                                 Ё╠╠
╠╠Ё          Ё -aExp04 - Array contendo as origens e destinos dos itens    Ё╠╠
╠╠Ё          Ё           duplicador por planilha                           Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Function CN150AtuFsc(cContra,cRevisa,cNRevisa,aItDpl)       
Local cQuery    := ""
Local cCronog   := ""
Local cFilCNS   := xFilial("CNS")
Local cFilCNA   := xFilial("CNA")
Local cPlan     := ""
Local nx,ny

//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Varre as planilhas                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nx:=1 to len(aItDpl)
	If len(aItDpl[nx]) > 0//Verifica se existem itens duplicados
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Seleciona codigo da planilha do primeiro item       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cPlan := aItDpl[nx,1,1]
		dbSelectArea("CNA")
		dbSetOrder(1)
		dbSeek(cFilCNA+cContra+cRevisa+cPlan)
 	    cCronog := CNA->CNA_CRONOG

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Varre os itens                                      Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For ny:=1 to len(aItDpl[nx])
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa as parcelas do item de origem              Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cQuery := "SELECT CNS.*,CNS.R_E_C_N_O_ as RECNO "
			cQuery += "  FROM "+RetSQLName("CNS")+" CNS "
			cQuery += " WHERE CNS.CNS_FILIAL  = '"+cFilCNS+"'"
			cQuery += "   AND CNS.CNS_PLANI   = '"+cPlan+"'"
			cQuery += "   AND CNS.CNS_CRONOG  = '"+cCronog+"'"
			cQuery += "   AND CNS.CNS_CONTRA  = '"+cContra+"'"
			cQuery += "   AND CNS.CNS_REVISA  = '"+cNRevisa+"'"
			cQuery += "   AND CNS.CNS_ITEM    = '"+aItDpl[nx,ny,2]+"'"
			cQuery += "   AND CNS.D_E_L_E_T_ = ' '"
			
			cAliasCNS := GetNextAlias()
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNS,.F.,.T.)
			
			dbSelectArea("CNS")
			While !(cAliasCNS)->(Eof())
				dbGoTo((cAliasCNS)->RECNO)
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Exclui o saldo do item de origem                    Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
				RecLock("CNS",.F.)
					CNS->CNS_PRVQTD := CNS->CNS_RLZQTD 
					CNS->CNS_SLDQTD := 0          
					CNS->CNS_ITOR   := aItDpl[nx,ny,3]  
				MsUnlock()
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Inclui novo item com o saldo restante               Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
				RecLock("CNS",.T.)
					CNS->CNS_FILIAL := cFilCNS
					CNS->CNS_CONTRA := cContra
					CNS->CNS_REVISA := cNRevisa
					CNS->CNS_CRONOG := cCronog
					CNS->CNS_PARCEL := (cAliasCNS)->CNS_PARCEL
					CNS->CNS_PLANI  := cPlan
					CNS->CNS_ITEM   := aItDpl[nx,ny,3]
					CNS->CNS_PRVQTD := (cAliasCNS)->CNS_SLDQTD
					CNS->CNS_SLDQTD := (cAliasCNS)->CNS_SLDQTD
					CNS->CNS_RLZQTD := 0 
				MsUnlock()
				(cAliasCNS)->(dbSkip())
			EndDo
			
			(cAliasCNS)->(dbCloseArea())
		Next
	EndIf
Next

Return 

/*
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤ao    ЁCN150AtuCtbЁ Autor Ё Aline Sebrian         Ё Data Ё28.08.2009Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤ao Ё Executa reajuste no cronograma contАbil					   Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CN150AtuCtb(cExp01,cExp02,nExp03,lExp04)    		          Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CNTA150                                                     Ё╠╠
╠╠цддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ -cExp01 - Codigo do contrato                                Ё╠╠
╠╠Ё          Ё -cExp02 - Codigo da revisao 			                       Ё╠╠
╠╠Ё          Ё -nExp03 - Valor do indice - referencia                      Ё╠╠
╠╠Ё          Ё -lExp04 - Informa se havera reajuste das medicoesЁ 		   Ё╠╠
╠╠Ё          Ё           dentro do periodo de pesquisa                     Ё╠╠
╠╠юддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/                    
Function CN150AtuCtb(cContra,cRevisa,nVlInd,lReajMed)	 
Local cQuery     := ""    

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Filtra cronogramas com saldo maior que zero, e que   Ё
//Ё pertencam a planilhas reajustadas                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
cQuery := "SELECT CNW.R_E_C_N_O_ AS RECNO "
cQuery += "  FROM "+ RetSQLName("CNW")+" CNW, "+RetSQLName("CNA")+" CNA "
cQuery += " WHERE CNW.CNW_FILIAL = '"+xFilial("CNW")+"'"
cQuery += "   AND CNW.CNW_CONTRA = '"+cContra +"'"
cQuery += "   AND CNW.CNW_REVISA = '"+cRevisa +"'"
cQuery += "   AND CNA.CNA_FILIAL = '"+xFilial("CNA")+"'"
cQuery += "   AND CNA.CNA_FLREAJ = '1' "
cQuery += "   AND CNW.CNW_CONTRA = CNA.CNA_CONTRA "
cQuery += "   AND CNW.CNW_REVISA = CNA.CNA_REVISA "
cQuery += "   AND CNW.CNW_NUMERO = CNA.CNA_CRONCT "
cQuery += "   AND CNW.D_E_L_E_T_ = '' "
cQuery += "   AND CNA.D_E_L_E_T_ = '' "
			
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCNW",.F.,.T.)
	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Executa reajuste das parcelas dos cronogramas        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("CNW")
While !TRBCNW->(Eof())
	dbGoto(TRBCNW->RECNO)

	RecLock("CNW",.F.)
		CNW->CNW_VLPREV += (CNW->CNW_VLPREV*nVlInd)/100
	MsUnlock()
				
	TRBCNW->(dbSkip())
EndDo
TRBCNW->(dbCloseArea())
Return