#Include 'Protheus.ch'
#Include 'PLSDINTER.ch'
#Include 'TopConn.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSDINTER³ Autor ³Fábio S. dos Santos	³ Data ³01/04/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de arquivo CSV. DIOPS - Intercâmbio Eventual       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTVS - SIGAPLS			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSDINTER()
//Local nOpca			:= 0
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= STR0001 //"DIOPS Intercâmbio Eventual"

Private cPerg		:= "PLSDINTER"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,STR0002 ) //"Esta rotina efetua a exportacão do arquivo CSV da DIOPS - Intercâmbio Eventual."
aadd(aSays,STR0003 ) //"Antes de executar a rotina, informar os parâmetros."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| Processa( {|| Pergunte(cPerg,.F. ),DINTERPROC() }, STR0008,STR0009,.F. ) } } )//"Processando DIOPS - Intercâmbio Eventual"###"Buscando informações..."
Aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch(cCadastro,aSays,aButtons)

Return

//------------------------------------------------------------------
/*/{Protheus.doc} DINTERPROC

@description Processa o DIOPS 
@author Fábio Siqueira dos Santos
@since 13/02/2017
@version P12
@return Grava arquivo .CSV com as informações

/*/
//------------------------------------------------------------------
Static Function DINTERPROC()
Local cCabec		:= ""
Local cQuery		:= ""
Local cTipPre		:= GetMv("MV_PLSTPIN")
Local nCont			:= 0
Local aDadTit		:= {}
Local lBA3			:= .F.
Local nSaldo		:= 0
Local aAux			:= {}
Local aDados		:= {}
Local cCodPad := Subs(AllTrim(GetMv("MV_PLSCDCO")),1,2)
Local cCodPro := Subs(AllTrim(GetMv("MV_PLSCDCO")),3,16)
Local cCodOpePad	:= PlsIntPad()
Local cChave		:= ""
Local cCodOper		:= ""
Local cTpCob		:= ""
Local cValor		:= ""
Local cDtVencto		:= ""
Local cTipoReg		:= ""
If Empty(MV_PAR01) .Or. Empty(MV_PAR02) //.Or. Empty(MV_PAR03)
	MsgInfo(STR0004,STR0001) //"Parâmetros não informados, por favor informar!"#"DIOPS Intercâmbio Eventual"
Else
	FechaBatch()		
	If (MV_PAR02 == 1 .Or. MV_PAR02 == 3)//contas a receber#ambos	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara os Dados para contas a receber               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
		cQuery	:= "SELECT BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL, BM1_TIPTIT "
		//cQuery	+= "BM1_CODINT, BM1_CODEMP, BM1_MATRIC, BM1_TIPUSU, BM1_TIPREG, BM1_DIGITO, E1_SALDO, E1_VENCREA, E1_NATUREZ, E1_CLIENTE, E1_LOJA "						
		cQuery	+= "FROM "+RetSqlName("BM1")+" BM1 "
					 
		// Rastreamento Contábil
		cQuery	+= "INNER JOIN "+RetSqlName("CV3")+" CV3 "
		cQuery	+= "ON CV3_FILIAL='"+xFilial("CV3")+"' "
		cQuery	+= "AND CV3_TABORI='BM1' "
		cQuery	+= "AND CV3.CV3_RECORI = BM1.R_E_C_N_O_ "		
		cQuery	+= "AND CV3_DTSEQ <= '" + DtoS(MV_PAR01) + "' "
		cQuery	+= "AND CV3.D_E_L_E_T_=' ' "
		
		// Lançamentos Contábeis
		cQuery	+= "INNER JOIN "+RetSqlName("CT2")+" CT2 "
		cQuery	+= "ON CT2_FILIAL='"+xFilial("CT2")+"' "
		cQuery	+= "AND CV3.CV3_RECDES = CT2.R_E_C_N_O_ "
		cQuery	+= "AND SUBSTRING(CT2.CT2_CREDIT,1,9) IN ('124119022', '124129022') "		
		cQuery	+= "AND CT2.D_E_L_E_T_= ' ' "
		
		//Títulos
		cQuery	+= "INNER JOIN "+RetSqlName("SE1")+" SE1 "
		cQuery	+= "ON SE1.E1_FILIAL='"+xFilial("SE1")+"' "
		cQuery	+= "AND SE1.E1_PREFIXO = BM1.BM1_PREFIX "
		cQuery	+= "AND SE1.E1_NUM = BM1.BM1_NUMTIT "
		cQuery	+= "AND SE1.E1_PARCELA = BM1.BM1_PARCEL "
		cQuery	+= "AND SE1.E1_TIPO = BM1.BM1_TIPTIT "
		cQuery	+= "AND SE1.E1_LA = 'S' "
		cQuery	+= "AND SE1.D_E_L_E_T_ = ' ' "
		cQuery	+= "WHERE BM1_FILIAL='"+xFilial("BM1")+"' "
		cQuery	+= "AND BM1.D_E_L_E_T_=' ' "
					
		cQuery	+= "GROUP BY BM1_PREFIX,BM1_NUMTIT,BM1_PARCEL,BM1_TIPTIT "
		//cQuery	+= "BM1_CODINT, BM1_CODEMP, BM1_MATRIC, BM1_TIPUSU, BM1_TIPREG, BM1_DIGITO, E1_SALDO, E1_VENCREA, E1_NATUREZ, E1_CLIENTE, E1_LOJA "	
		
		If Select("TRBSE1") > 0
			TRBSE1->(DbCloseArea())
		EndIf
		
		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery New Alias "TRBSE1"
					
		DbSelectArea( "TRBSE1" )
		TRBSE1->(DbGoTop())
		
		ProcRegua(TRBSE1->(RecCount()))	
		TRBSE1->(DbGoTop())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busco os dados das Guias.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA3->(DbSetOrder(1))//BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
		BT5->(DbSetOrder(1))//BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO                                                                                                          
		BI3->(DbSetOrder(1))//BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO                                                                                                                     
		BA1->(DbSetOrder(1))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPUSU+BA1_TIPREG+BA1_DIGITO                                                                                    
		FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
		SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		BM1->(DbSetOrder(4))//BM1_FILIAL+BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG+BM1_CODTIP
		While !TRBSE1->(Eof())
			IncProc(STR0010)
			//verifico se o título é de negociação, se sim pego as informações do título original
			If FI7->(DbSeek(xFilial("FI7")+TRBSE1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)))
				While !FI7->(Eof()) .And. FI7->(FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == TRBSE1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)
					SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
					nSaldo	:= SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, 'R', SE1->E1_CLIENTE, 1, ,MV_PAR01,SE1->E1_LOJA,,Nil,1)
					If nSaldo > 0 .And. SE1->E1_LA == "S"
						aadd(aDadTit,{nSaldo,SE1->E1_VENCREA})
					EndIf
					FI7->(DbSkip())
				End

			EndIf 
			
			//busco as informações do PLS - Código da operadora  
			BM1->(DbSeek(xFilial("BM1")+TRBSE1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)))                                                
			If BA1->(DbSeek(xFilial("BA1") + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPUSU+BM1_TIPREG+BM1_DIGITO)))
				If BA3->(DbSeek(xFilial("BA3") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
					lBA3 := .T.
					BT5->(DbSeek(xFilial("BT5")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP))
					If BT5->BT5_TIPOIN == "01" 
						cCodOper	:= BT5->BT5_CODOPE
					Else
						cCodOper	:= ""
					EndIf
				Else
					lBA3 		:= .F.
					cCodOper	:= ""
					cTpCob		:= ""	
				EndIf
				//Tipo de Cobertura
				If !Empty(BA1->BA1_CODPLA) .And. !Empty(BA1->BA1_VERSAO)
					If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)))
						If BI3->BI3_TPFORN == "1"
							cTpCob	:= "H"
						Else
							cTpCob	:= "O"
						EndIf
					EndIf
				Else//Buscar na BI3 com os dados da BA3, caso os campos BA1_CODPLA e BA1_VERSAO estejam em branco
					If lBA3 .And. BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
						If BI3->BI3_TPFORN == "1"
							cTpCob	:= "H"
						Else
							cTpCob	:= "O"
						EndIf
					Else
						cTpCob := ""
					EndIf
				EndIf
				
				If Len(aDadTit) > 0
					For nCont := 1 To Len(aDadTit)
						cValor		:= AllTrim(StrTran(cValToChar(aDadTit[nCont,1]),".",","))
						cDtVencto	:= DtoC(aDadTit[nCont,2])
						cTipoReg	:= "AR"	
						aadd(aDados, cCodOper + ";" + cTpCob + ";" + cValor + ";" +cDtVencto + ";" +cTipoReg)	
					Next nCont
				Else
					SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
					SE1->(DbSeek(xFilial("SE1")+TRBSE1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT))) 
					nSaldo	:= SaldoTit( SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, 'R', SE1->E1_CLIENTE, 1, ,MV_PAR01, SE1->E1_LOJA,,Nil,1)
					If nSaldo > 0 .And. SE1->E1_LA == "S"
						cValor		:= AllTrim(StrTran(cValToChar(nSaldo),".",","))
						cDtVencto	:= DtoC(SE1->E1_VENCREA)
						cTipoReg	:= "AR"
						
						aadd(aDados, cCodOper + ";" + cTpCob + ";" + cValor + ";" +cDtVencto + ";" +cTipoReg)
					EndIf
					
				EndIf			
				aDadTit := {}					
				TRBSE1->(DbSkip())
			Else
				//não encontrei na BA1, então vou para o próximo registro, pois não tem como buscar todas as informações que o arquivo necessita
				TRBSE1->(DbSkip())
				Loop		
			EndIf
		End
	EndIf
	If (MV_PAR02 == 2 .Or. MV_PAR02 == 3)//contas a pagar#ambos	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Prepara os Dados para contas a pagar                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery	:= "SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_NATUREZ, E2_FORNECE, E2_LOJA, E2_SALDO, E2_VENCREA, E2_PLOPELT, E2_PLLOTE, E2_CODRDA "
		cQuery	+= ",BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA " 
		
		cQuery += " FROM "+RetSqlName("CV3")+" CV3 "
		
		cQuery	+= " INNER JOIN "+RetSqlName("CT2")+" CT2 "
		cQuery	+= " ON CV3.CV3_RECDES = CT2.R_E_C_N_O_"
		cQuery	+= " AND CT2.CT2_FILIAL = '"+xFilial("CT2")+"' "
		cQuery	+= " AND CT2.CT2_DATA <= '"+DtoS(MV_PAR01)+"' "
		cQuery	+= " AND SUBSTRING(CT2.CT2_DEBITO,1,9) IN ('211119033', '211129033', '214119011') "   
		cQuery	+= " AND CT2.D_E_L_E_T_= ' ' "
					
		cQuery	+= " LEFT JOIN "+RetSqlName("BD7")+" BD7 ON" 
		cQuery	+= " BD7.BD7_FILIAL = '"+xFilial("BD7")+"' "
		cQuery	+= " AND CV3.CV3_TABORI = 'BD7' " 
		cQuery	+= " AND BD7.R_E_C_N_O_  = CV3.CV3_RECORI"
		cQuery	+= " AND BD7.BD7_SITUAC = '1' "
		cQuery	+= " AND (BD7.BD7_FASE < '4' OR ( BD7.BD7_FASE='4' AND BD7.BD7_VLRPAG > 0  )) " 
		cQuery	+= " AND BD7.D_E_L_E_T_='' "
    
		cQuery	+= " LEFT JOIN "+RetSqlName("SE2")+" SE2 ON"
		cQuery	+= " SE2.E2_FILIAL ='"+xFilial("SE2")+"' "
		cQuery	+= " AND CV3.CV3_TABORI = 'SE2' "
		cQuery	+= " AND SE2.R_E_C_N_O_ = CV3.CV3_RECORI "
		cQuery	+= " AND SE2.E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','NDF','TXA') "
		cQuery	+= " AND SE2.D_E_L_E_T_='' "
		
		cQuery	+= " WHERE CV3.CV3_FILIAL ='"+xFilial("CV3")+"' " 
		cQuery	+= " AND (CV3.CV3_TABORI = 'BD7' or CV3.CV3_TABORI = 'SE2') "
		cQuery	+= " AND CV3.D_E_L_E_T_= '' "
		cQuery	+= " GROUP BY E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_NATUREZ, E2_FORNECE, E2_LOJA, E2_SALDO, E2_VENCREA, E2_PLOPELT, E2_PLLOTE, E2_CODRDA "
		cQuery	+= ",BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_CODRDA "
		
		If Select("TRBSE2") > 0
			TRBSE2->(DbCloseArea())
		EndIf
		
		cQuery := ChangeQuery(cQuery)
		TCQUERY cQuery New Alias "TRBSE2"
					
		DbSelectArea( "TRBSE2" )
		TRBSE2->(DbGoTop())	
		
		ProcRegua(TRBSE2->(RecCount()))	
		TRBSE2->(DbGoTop())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busco os dados das Guias.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BA3->(DbSetOrder(1))//BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB
		BT5->(DbSetOrder(1))//BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO                                                                                                          
		BI3->(DbSetOrder(1))//BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO                                                                                                                     
		BA1->(DbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO                                                                                    
		FI8->(DbSetOrder(1))//FI8_FILIAL+FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI+FI8_FORORI+FI8_LOJORI
		BD5->(DbSetOrder(1))//BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_SITUAC+BD5_FASE+dtos(BD5_DATPRO)+BD5_OPERDA+BD5_CODRDA
		SE2->(DbSetOrder(1))//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		
		While !TRBSE2->(Eof())	
			IncProc(STR0011)	
			//Monto a chave de pesquisa com os dados da BD7 encontrada
			//If cChave <> TRBSE2->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
				//cChave := TRBSE2->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
				//verifico se o título é de negocição, se sim pego as informações do título original
				If FI8->(DbSeek(xFilial("FI8")+TRBSE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))
					While !FI8->(Eof()) .And. FI8->(FI8_PRFORI+FI8_NUMORI+FI8_PARORI+FI8_TIPORI) == TRBSE1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT)
						SE2->(DbSeek(xFilial("SE2")+FI8->(FI8_PRFDES+FI8_NUMDES+FI8_PARDES+FI8_TIPDES+FI8_CLIDES+FI8_LOJDES)))
						nSaldo	:= SaldoTit( SE2->E2_PREFIXO, SE2->E1_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, 'P', SE2->E2_FORNECE, 1, ,MV_PAR01,SE2->E2_LOJA,,Nil,1)
						If nSaldo > 0 .And. SE2->E2_LA == "S"
							aadd(aDadTit,{nSaldo,SE2->E2_VENCREA})
						EndIf
						FI8->(DbSkip())
					End
				
				EndIf 
				//busco as informações do PLS 
				If !Empty(TRBSE2->E2_PREFIXO) 
					BD7->(DbSetOrder(5))//BD7_FILIAL+BD7_CODOPE+BD7_OPELOT+BD7_NUMLOT+BD7_CODRDA
					BD7->(DbSeek(xFilial("BD7")+cCodOpePad+TRBSE2->(E2_PLOPELT+E2_PLLOTE+E2_CODRDA)))  
				Else
					BD7->(DbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC
					BD7->(DbSeek(xFilial("BD7")+TRBSE2->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) 
				EndIf                                               
				If BD5->(DbSeek(xFilial("BD5")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)))
					If BA1->(DbSeek(xFilial("BA1") + BD5->(BD5_CODOPE+BD5_CODEMP+BD5_MATRIC+BD5_TIPREG+BD5_DIGITO)))
						If BA3->(DbSeek(xFilial("BA3") + BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
							lBA3	:= .T.
							BT5->(DbSeek(xFilial("BT5")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP))
							If BT5->BT5_TIPOIN == "01" 
								cCodOper	:= BT5->BT5_CODOPE
							Else
								BAU->(DbSetOrder(1))
								BAU->(DbSeek(xFilial("BAU")+BD7->BD7_CODRDA))
								If BAU->BAU_TIPPRE == cTipPre
									BA0->(DbSetOrder(1))
									BA0->(DbSeek(xFilial("BA0")+BAU->BAU_CODOPE))
									cCodOper := BA0->BA0_SUSEP
								Else
									cCodOper := ""
								EndIf
							EndIf
						Else
							lBA3		:= .F.
							cCodOper	:= ""	
							cTpCob		:= ""
						EndIf
					
						//Tipo de Cobertura
						If !Empty(BA1->BA1_CODPLA) .And. !Empty(BA1->BA1_VERSAO)
							If BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)))
								If BI3->BI3_TPFORN == "1"
									cTpCob	:= "H"
								Else
									cTpCob	:= "O"
								EndIf
							EndIf
						Else//Buscar na BI3 com os dados da BA3, caso os campos BA1_CODPLA e BA1_VERSAO estejam em branco
							If lBA3 .And. BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
								If BI3->BI3_TPFORN == "1"
									cTpCob	:= "H"
								Else
									cTpCob	:= "O"
								EndIf
							Else
								cTpCob := ""
							EndIf
						EndIf
					Else
						//não encontrei o beneficiário
						TRBSE2->(DbSkip())
						Loop		
					EndIf
										
					If Len(aDadTit) > 0
						For nCont := 1 To Len(aDadTit)
							cValor		:= AllTrim(StrTran(cValToChar(aDadTit[nCont,1]),".",","))
							cDtVencto	:= DtoC(StoD(aDadTit[nCont,2]))
							cTipoReg	:= "AP"	
							aadd(aDados, cCodOper + ";" + cTpCob + ";" + cValor + ";" +cDtVencto + ";" +cTipoReg)	
						Next nCont
					Else
						If !Empty(TRBSE2->E2_PREFIXO)
							nSaldo	:= SaldoTit( TRBSE2->E2_PREFIXO, TRBSE2->E2_NUM, TRBSE2->E2_PARCELA, TRBSE2->E2_TIPO, TRBSE2->E2_NATUREZ, 'P', TRBSE2->E2_FORNECE, 1, ,MV_PAR01, TRBSE2->E2_LOJA,,Nil,1)
						Else
							nSaldo := Iif(BD7->BD7_VLRPAG > 0, BD7->BD7_VLRPAG, BD7->BD7_VLRAPR)
						EndIf
						If nSaldo > 0 
							cValor	:= AllTrim(StrTran(cValToChar(nSaldo),".",","))
							If Empty(TRBSE2->E2_VENCREA)
								aAux := PLSXVLDCAL(MV_PAR01,PlsIntPad(),.F.,cCodPad,cCodPro,.T.,TRBSE2->BD7_CODRDA,.F.,.T.)
								cDtVencto := Iif(Empty(aAux[3]),DtoC(aAux[3]),aAux[3]) 
							Else
								cDtVencto	:= DtoC(StoD(TRBSE2->E2_VENCREA))
							EndIf
							
							cTipoReg	:= "AP"
						
							aadd(aDados, cCodOper + ";" + cTpCob + ";" + cValor + ";" + cDtVencto + ";" +cTipoReg)
						EndIf	
					EndIf			
					aDadTit := {}					
					TRBSE2->(DbSkip())
				Else
					//não encontrei na BD5, então vou para o próximo registro, pois não tem como buscar todas as informações que o arquivo necessita
					TRBSE2->(DbSkip())
					Loop		
				EndIf
			/*Else
				TRBSE2->(DbSkip())
				Loop		
			EndIf*/			
		End
	EndIf
	
	If Len(aDados) > 0					
		//Gera arquivo CSV
		PLSGerCSV("intercambio_"+ StrTran(DtoC(dDataBase), "/", "") + "_" + StrTran(time(),":","") + ".csv", cCabec, aDados)
	Else
		MsgInfo(STR0007,STR0001)//"Não foram encontrados dados para geração do arquivo!"#"DIOPS Intercâmbio Eventual"
	EndIf
EndIf


Return