#Include "Ctba999.Ch"
#Include "PROTHEUS.Ch"

// TRADUÇÃO RELEASE P10 1.2 - 21/07/08
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ctba999  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conversor SIGACON / SIGACTB                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctba999(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba999()

Local aSays		:={}
Local aButtons	:={}
Local aDataAtu
Local aDataAnt

Local cMesAtu17
Local cMesAnt17
Local cFilBack	:= cFilAnt

Local nOpca 	:= 0
Local nCont
Local nErr
Local lConsMMAT 	:= .F.				/// Se considera o MV_MOEDMAT na gravação.
Local cMoedMat		:= ""				/// Conteudo do parâmetro MV_MOEDMAT
Local cMesAtuM1		:= ""
Local cMesAntM1		:= ""
Local aDtAtuM1		:= {}
Local aDtAntM1		:= {}
Local cMesAtuMMAT	:= cMesAtu17
Local cMesAntMMAT	:= cMesAnt17
Local aDtAtuMMAT	:= aClone(aDataAtu)
Local aDtAntMMAT	:= aClone(aDataAnt)
Local aSM0			:= Iif( FindFunction( "AdmAbreSM0" ) , AdmAbreSM0() , {} )
Local nContFil		:= 0

Private cCadastro := STR0001  //"Conversor de Dados - SIGACON x SIGACTB"
IF Len( aSM0 ) <= 0
	Help(" ",1,"NOFILIAL")
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Filial de...                                     ³
//³ mv_par02 // Filial Ate...                                    ³
//³ mv_par03 // Moeda p/ Descricao Estrangeira?                  ³
//³ mv_par04 // Moeda 1 Correspondente Sigacon x Sigactb         ³
//³ mv_par05 // Data inicial de processamento                    ³
//³ mv_par06 // Data Final de processamento                      ³
//³ mv_par07 // Data p/ Saldo Inicial?                           ³
//³ mv_par08 // Numero Lote P/ Saldo Inicial? 				     ³
//³ mv_par09 // Numero Documento p/ Saldo Inicial?			   	 ³
//³ mv_par10 // Hist Padrao P/ Saldo Inicial? 					 ³
//³ mv_par11 // Conta Lucros e Perdas?     						 ³
//³ mv_par12 // Conta Ponte Lucros e Perdas? 					 ³
//³ mv_par13 // Centro Custo Lucros e Perdas?					 ³
//³ mv_par14 // Item Contabil Lucros e Perdas?					 ³
//³ mv_par15 // Converte? Cadastros/Mov/Sld.Ini/Orcamentos/Todos ³
//³ mv_par16 // Reinicializa Tabelas CTB? Sim / Nao	             ³
//³ mv_par17 // Conf. Livros -> Plano de Contas?    			 ³
//³ mv_par18 // Conf. Livros -> Centro de Custo?    			 ³
//³ mv_par19 // Conf. Livros -> Item Contabil?      			 ³
//³ mv_par20 // CC Contabil p/Extra?			      			 ³
//³ mv_par21 // Cal. p/Orcamentos ?		 		      			 ³
//³ mv_par22 // Preencher Cta Pte/apur. Da Cta      			 ³
//³ mv_par23 // Preencher Cta Pte/apuro Ate a Cta  		 		 ³
//³ mv_par24 // Data Inicial Proc MV_MOEDMAT       		 		 ³
//³ mv_par25 // Data Final Proc   MV_MOEDMAT       		 		 ³
//³ mv_par26 // Data Sld Ini      MV_MOEDMAT       		 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("CTB999",.F.)

AADD(aSays,STR0002)
AADD(aSays,STR0003)
AADD(aSays,STR0004)
AADD(aSays,STR0005)

AADD(aButtons, { 5,.T.,{|| Pergunte("CTB999",.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1

	cMoeda := StrZero(mv_par03,2)

	If mv_par15 > 3 .And. (Empty(mv_par21) .Or. ! CTG->(DbSeek(xFilial() + mv_par21)))
	    Help(" ",1,"ORCONVERTE")
		dbSelectArea("CT2")
		If mv_par15 = 3
			Return .F.	
		Endif
	Endif

	If mv_par05 <= mv_par07 .And. (mv_par15 = 3 .Or. mv_par15 = 5)	// Saldos iniciais
	    Help(" ",1,"DATAINVAL")										// ou todos
	    Return
	Endif                                                       	

	// Verifica datas iniciais
	For nCont := 1 To 5
	
		aDataAtu := CalcData(mv_par05,1)
		aDataAnt := CalcAnt(aDataAtu[1],1)
	
		If ! DataMoeda(1, @cMesAtu17, aDataAtu[1])
			nErr++
		Else
			DataMoeda(1, @cMesAnt17, aDataAnt[1])
		EndIf
	
	Next nCont
   
	// Se nao achou nenhuma data a ser processada, sai do programa!
	If nErr == 5
	    Help(" ",1,"MESINVALID")
	   Return
	End

	/////////////////////////////////////////////////////////////////////////////////////////////////////////////	
	/// CHECAGEM SE DEVE CONSIDERAR OS REGISTROS DO MV_MOEDMAT COM DATA DE SALDO/MOV. DIFERENTES
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////
	cMesAtuM1	:= cMesAtu17
	cMesAntM1	:= cMesAnt17
	aDtAtuM1	:= aClone(aDataAtu)
	aDtAntM1	:= aClone(aDataAnt)
	
	cMesAtu17 := ""
	cMesAnt17 := ""
    
	If Empty(mv_par24)
		mv_par24 := mv_par05
	Endif
	If Empty(mv_par25)
		mv_par25 := mv_par06
	Endif
	If Empty(mv_par26)
		mv_par26 := mv_par07
	Endif

	If mv_par24 <= mv_par26 .And. (mv_par15 = 3 .Or. mv_par15 = 5)	// Saldos iniciais
	    Help(" ",1,"DATAINVAL")										// ou todos
	    Return
	Endif                                                       	

	If mv_par24 <> mv_par05 .or. mv_par25 <> mv_par06 .or. mv_par26 <> mv_par07
		cMoedMat	:= GetMv("MV_MOEDMAT")
		If !Empty(cMoedMat)
			nMoedMat	:= Val(Left(cMoedMAT,1))		
			aDataAtu := CalcData(mv_par24,nMoedMat)
			aDataAnt := CalcAnt(aDataAtu[1],nMoedMat)
		
			If ! DataMoeda(nMoedMat, @cMesAtu17, aDataAtu[1])
				nErr++
			Else
				DataMoeda(nMoedMat, @cMesAnt17, aDataAnt[1])
			EndIf
 			
			If aDataAtu[1] <> aDtAtuM1[1] .and. !Empty(aDataAtu[1])
				lConsMMAT := .T.
			Endif				
		Endif
   	 
   		cMesAtuMMAT := cMesAtu17
   		cMesAntMMAT	:= cMesAnt17
   		aDtAtuMMAT	:= aClone(aDataAtu)
   		aDtAntMMAT  := aClone(aDataAnt)
  	Endif
   	
   	cMesAtu17	:= cMesAtuM1
	cMesAnt17	:= cMesAntM1
	aDataAtu	:= aClone(aDtAtuM1)
	aDataAnt	:= aClone(aDtAntM1)

	/////////////////////////////////////////////////////////////////////////////////////////////////////////////	
	/// FIM DA CHECAGEM SE DEVE CONSIDERAR OS REGISTROS DO MV_MOEDMAT COM DATA DE SALDO/MOV. DIFERENTES
	/////////////////////////////////////////////////////////////////////////////////////////////////////////////

	// Valida Informacoes das Perguntas
	If Empty(mv_par08) .Or. Empty(mv_par09)
		Help(" ",1,"CTB999LOTE")
		Return
	EndIf

	If FindFunction("CTBSERIALI")
		If !CTBSerialI("CTBPROC","OFF")
			Return
		Endif
	EndIf

	If	!(	MA280FLock("CT1") .And.;
			MA280FLock("CT2") .And.;
			MA280FLock("CT3") .And.;
			MA280FLock("CT4") .And.;
			MA280FLock("CT6") .And.;
			MA280FLock("CT7") .And.;
			MA280FLock("CTC") .And.;
			MA280FLock("CTD") .And.;
			MA280FLock("CTF") .And.;
			MA280FLock("CTI") .And.;
			MA280FLock("CTH") .And.;
			MA280FLock("CTT") .And.;
			MA280FLock("CTU") .And.;
			MA280FLock("CTV") .And.;
 			MA280FLock("CTX") .And.;
			MA280FLock("CTY") .And.; 
			MA280FLock("CTW") .And.;
			MA280FLock("CTZ") .And.;
			MA280FLock("CTK") .And.;
			MA280FLock("CV1") .And.;
			MA280FLock("CV2") .And.;
			MA280FLock("CV3") )
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Fecha todos os arquivos e reabre-os de forma compartilhada   ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbCloseAll()
		OpenFile(SubStr(cNumEmp,1,2))
		Return
	EndIf
	
	ConOut("CTBA999 - Started - " + Time())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa Arquivos -> mv_par16 = 1                               ³
	//³ E executado para todas as filiais do CTB -> nao importando o ³
	//³ filial de...ate informado na pergunta, pois as mesmas sao re-³
	//³ ferentes somente aos SIs.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par16 == 1
		If mv_par15 == 1 .Or. mv_par15 == 5		// Cadastros ou Todos
			Ctb999Del("CT1")		// Plano de Contas
			Ctb999Del("CTT")		// Centro de Custo
			Ctb999Del("CTD")		// Item Contabil
			Ctb999Del("CT5")		// Lancamento Padrao
			Ctb999Del("CT9")		// Rateios On Line
			Ctb999Del("CTP")		// Cambio
		EndIf
		If mv_par15 == 2 .Or. mv_par15 == 3 .Or. mv_par15 == 5	// Movimentos / Slds Inic ou Todos	
			Ctb999Del("CT2")		// Lancamentos Contabeis
		EndIf

		If (mv_par15 == 4 .Or. mv_par15 == 5) .And. ! Empty(mv_par21)	// Orcamentos ou Todos	
			Ctb999Del("CV1")		// Orcamentos		
			Ctb999Del("CV2")		// Orcamentos
		Endif
		// Apaga os Saldos em qualquer das opções para manter integridade referencial
		Ctb999Del("CT3")		// Saldos Centro de Custo
		Ctb999Del("CT4")		// Saldos Itens Contabeis
		Ctb999Del("CT6")		// Saldos de Lote
		Ctb999Del("CT7")		// Saldos Plano de Contas
		Ctb999Del("CTC")		// Saldos de Documento
		Ctb999Del("CTF")		// Numeracao do Documento
		Ctb999Del("CTI")		// Saldos da Classe de Valor
	EndIf
	If lConsMMAT
		For nContFil := 1 to Len(aSM0)
			If aSM0[nContFil][SM0_CODFIL] < mv_par01 .Or. aSM0[nContFil][SM0_CODFIL] > mv_par02 .Or. aSM0[nContFil][SM0_GRPEMP] != cEmpAnt  
				Loop
			EndIf 
			cFilAnt := aSM0[nContFil][SM0_CODFIL]
			#IFDEF TOP
				If TcSrvType() !="AS/400"
					Processa({|lEnd| Ctb999Top(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"N")})
				Else
					Processa({|lEnd| Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"N")})				
				Endif
			#ELSE	
				Processa({|lEnd| Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"N")})
			#ENDIF	
            
           	/////////////////////////////////////////////////////////////////////////////////////////////////////////////	
			/// TRATAMENTO PARA CONSIDERAR OS REGISTROS DO MV_MOEDMAT COM DATA DE SALDO/MOV. DIFERENTES
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////
	          
		   	cMesAtu17	:= cMesAtuMMAT
		   	cMesAnt17	:= cMesAntMMAT
		   	aDataAtu	:= aClone(aDtAtuMMAT)
		   	aDataAnt	:= aClone(aDtAntMMAT)

			#IFDEF TOP

				If TcSrvType() !="AS/400"
					Processa({|lEnd| Ctb999Top(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"M")})
				Else
					Processa({|lEnd| Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"M")})				
				Endif


			#ELSE	
				Processa({|lEnd| Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"M")})
			#ENDIF	
            
		 	cMesAtu17	:= cMesAtuM1
			cMesAnt17	:= cMesAntM1
			aDataAtu	:= aClone(aDtAtuM1)
			aDataAnt	:= aClone(aDtAntM1)
            
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////	
			/// FIM DO TRATAMENTO PARA CONSIDERAR OS REGISTROS DO MV_MOEDMAT COM DATA DE SALDO/MOV. DIFERENTES
			/////////////////////////////////////////////////////////////////////////////////////////////////////////////

			// Se o arquivo e' compartilhado, so devera ser lido apenas uma vez!!
			If Empty(FWFilial("SI1")) .And. Empty(FWFilial("SI2")) .And. ;
				Empty(FWFilial("SI3"))
				Exit
			Endif
		Next nContFil	
	Else
		For nContFil := 1 to Len(aSM0)
			If aSM0[nContFil][SM0_CODFIL] < mv_par01 .Or. aSM0[nContFil][SM0_CODFIL] > mv_par02 .Or. aSM0[nContFil][SM0_GRPEMP] != cEmpAnt  
				Loop
			EndIf 
			cFilAnt := aSM0[nContFil][SM0_CODFIL]
			#IFDEF TOP
				If TcSrvType() !="AS/400"
					Processa({|lEnd| Ctb999Top(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"T")})
				Else
					Processa({|lEnd| Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"T")})				
				Endif
			#ELSE	
				Processa({|lEnd| Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,"T")})
			#ENDIF	
			// Se o arquivo e' compartilhado, so devera ser lido apenas uma vez!!
			If Empty(FWFilial("SI1")) .And. Empty(FWFilial("SI2")) .And. ;
				Empty(FWFilial("SI3"))
				Exit
			Endif
		Next nContFil
	Endif

	dbSelectArea("CT1")
	cFilAnt := cFilBack
	
	__nQuantas := 5
	CTBA190(.T.,mv_par07,mv_par06,mv_par01,mv_par02,"1",.F.)
	ConOut("CTBA999 - Finished - " + Time())
	If FindFunction("CTBSERIALI")
		CTBSerialF("CTBPROC","OFF")
	EndIf
Endif

dbSelectArea("CT2")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999Proc³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conversor Sigacon x Sigactb                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb999Proc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION Ctb999Proc(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,cConsMMAT)


Local cSubLote
Local cLote
Local cLinha

Local dData

Local nSeqLan	:= 0
Local nSeqHist	:= 0
Local nSequencia := 1
Local dDtFim    := mv_par06
Local cMoedMat	:= GetMv("MV_MOEDMAT")

DEFAULT cConsMMAT := "T"				//// "M"=MoedMat / "N"=Normal / "T"=Todos

ProcRegua(  SI1->(RecCount())+SI2->(RecCount())+SIC->(RecCount())+SI9->(RecCount()))

If cConsMMAT <> "M"						/// NAO PROCESSA O CADASTRO QUANDO FOR O PROCESSAMENTO DE OUTRAS MOEDAS
If mv_par15 == 1 .Or. mv_par15 == 5		// Cadastros ou Todos

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Cadastro - Plano de Contas (SI1 X CT1)				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SI1")
	dbSetOrder(1)
	dbSeek(xFilial())
	
	While !Eof() .And. SI1->I1_FILIAL == xFilial()
	
		IncProc()

		If mv_par20 == 1				// Converte Plano C.Custo Contabil para extra
		    //	4110102    	S
		    //	41101021001 A	-> C.Custo Contabil = 1001
		    //	41101021002 A	-> C.Custo Contabil = 1002
		    // 	Na conversao, a conta sintetica passa a ser analitica, e as analiticas
		    //	nao sao gravadas no CT1.
			If SI1->I1_CLASSE =="A" .And. SI1->I1_NCUSTO != 0
				// Quando achar a conta com C.Custo contabil -> procurar quem eh a sintetica
				cContaProc := SI1->I1_CTASUP
				dbSelectArea("CT1")
				dbSetOrder(1)
				If	dbSeek(xFilial()+cContaProc)
					RecLock("CT1",.F.)
					CT1->CT1_CLASSE := "2"
					MsUnlock()
				EndIf	
				// Pula a conta analitica do SI1
				dbSelectArea("SI1")
				dbSkip()
				While !Eof() .And. SI1->I1_FILIAL == xFilial() .And. SI1->I1_CTASUP == cContaProc
					dbSkip()
				EndDo	
			EndIf
		EndIf		

		dbSelectArea("CT1")
		dbSetOrder(1)
		If !dbSeek(xFilial()+SI1->I1_CODIGO)
			RecLock("CT1",.T.)
			Ct999GrI1()
			MsUnlock()
		EndIf	
	
		dbSelectArea("SI1")
		dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Cadastro de C.Custo										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SI3")
	dbSetOrder(1)
	dbSeek(xFilial())
	
	While !Eof() .And. SI3->I3_FILIAL == xFilial()
	
		IncProc()
	
		If !Empty(SI3->I3_CONTA)
			dbSkip()
			Loop
		EndIf	
	
		dbSelectArea("CTT")
		dbSetOrder(1)

		If !dbSeek(xFilial()+SI3->I3_CUSTO)
			RecLock("CTT",.T.)
			Ct999GRI3()
			MsUnlock()
		EndIf
	
		dbSelectArea("SI3")
		dbSkip()
	
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Cadastro de Item Contabil								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SID")
	dbSetOrder(1)
	dbSeek(xFilial())

	While !Eof() .And. SID->ID_FILIAL == xFilial()
	
		IncProc()
	
		dbSelectArea("CTD")
		dbSetOrder(1)
	
		If !dbSeek(xFilial()+SID->ID_ITEM)
			RecLock("CTD",.T.)
			Ct999GrID()
			MsUnlock()
		EndIf   
	
		dbSelectArea("SID")
		dbSkip()
	
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Lancamento Padrao        								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SI5")
	dbSetOrder(1)
	dbSeek(xFilial())

	While !Eof() .And. SI5->I5_FILIAL == xFilial() 

		IncProc()
	
		cSeq 	:= StrZero(Val(SI5->I5_SEQUENC),3)
		cCodigo	:= SI5->I5_CODIGO
	
		dbSelectArea("CT5")
		dbSetOrder(1)
	
		If !dbSeek(xFilial()+cCodigo+cSeq)
			RecLock("CT5",.T.)
			Ct999GrI5()
			MsUnlock()
		EndIf
	
		dbSelectArea("SI5")
		dbSkip()
	
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Cadastro de Rateios On Line								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SI9")
	dbSetOrder(1)
	dbSeek(xFilial())
	
	While !Eof() .And. SI9->I9_FILIAL == xFilial()
	
		dbSelectArea("CT9")
		dbSetOrder(1)
	
		If !dbSeek(xFilial()+SI9->I9_NUMERO)
			RecLock("CT9",.T.)
			Ct999GrI9()
			MsUnlock()
		EndIf   

		dbSelectArea("SI9")
		dbSkip()

	EndDo	
	
EndIf

If (mv_par15 == 4 .Or. mv_par15 == 5) .And. ! Empty(mv_par21)	// Orcamento ou Todos
	dbSelectArea("SIA")
	DbSetOrder(1)
	dbSeek(xFilial("SIA"),.T.)
	While ! Eof()

        If SIA->IA_SITUAC < "03" .And. SIA->IA_ANO = CTG->CTG_EXERC
			Ct999GrCV1(@nSequencia)
		Endif
		
		DbSkip()
	EndDo
Endif
Endif

If mv_par15 == 2 .Or. mv_par15 == 5		// Lancamento ou Todos

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Lancamentos - SI2 X CT2									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSubLote := VerSubLote()
	If cConsMMAT == "M"
		cSubLote := mv_par27
	Endif
    
	dDtFim := If(cConsMMAT == "M",mv_par25,mv_par06)

	dbSelectArea("SI2")
	dbSetOrder(3)
	dbSeek(xFilial()+Dtos(aDataAtu[1]),.t.)

	While !Eof() .And. SI2->I2_FILIAL == xFilial() .And. ;
		Dtos(SI2->I2_DATA) <= Dtos(dDtFim)

		IncProc()

		dData	:= SI2->I2_DATA 
		cLoteCon:= SI2->I2_LOTE
		cLote 	:= Strzero(Val(SI2->I2_LOTE),6)
		cDoc	:= SI2->I2_DOC
		nSeqHist:= 0
		nSeqLan := 0
		
		While !Eof() .And. xFilial() == SI2->I2_FILIAL .And. DTOS(SI2->I2_DATA) == DTOS(dData);
			.And. SI2->I2_LOTE == cLoteCon .And. SI2->I2_DOC == cDoc
		
			cLinha	:= StrZero(Val(SI2->I2_LINHA), LEN(CT2->CT2_LINHA) )    //3
			
			dbSelectArea("CTF")
			dbSetOrder(1)			
			If !MsSeek(xFilial("CTF")+Dtos(dData)+cLote+cSubLote+cDoc)
				RecLock("CTF",.T.)
				Replace CTF_FILIAL 	With xFilial()
				Replace CTF_LOTE	With cLote
				Replace CTF_SBLOTE	With cSubLote
				Replace CTF_DOC		With cDoc
				Replace CTF_DATA	With dData
				MsUnlock()                                 		
			EndIf
			
			dbSelectArea("CT2")
			dbSetOrder(1)
	 
			If !dbSeek(xFilial()+Dtos(dData)+cLote+cDoc+cLinha)
				RecLock("CT2",.T.)
			Else
				RecLock("CT2")
			EndIf

			Ct999GrI2(cSubLote,"SI2",@nSeqLan,@nSeqHist,cConsMMAT,cMoedMat)
			MsUnlock()
			dbSelectArea("SI2")
			dbSetOrder(3)
			dbSkip()
	
		EndDo

	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Conversao Lancamentos - SIC X CT2                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SIC")
	dbSetOrder(1)
	dbSeek(xFilial())
	
	While !Eof() .And. SIC->IC_FILIAL == xFilial()
	
		IncProc()
	
		dData	:= SIC->IC_DATA
		cLote 	:= Strzero(Val(SIC->IC_LOTE),4)
		cDoc	:= SIC->IC_DOC
		cLinha	:= StrZero(Val(SIC->IC_LINHA),LEN(CT2->CT2_LINHA))  //3
		nSeqHist:= 0
		nSeqLan := 0
		
		While !Eof() .And. xFilial() == SIC->IC_FILIAL .And.  ;
			SIC->IC_LOTE == cLote .And. SIC->IC_DOC == cDoc
		
			dbSelectArea("CT2")
			dbSetOrder(1)
			cLote:=StrZero(Val(cLote),6)
			
			dbSelectArea("CTF")
			dbSetOrder(1)			
			If !MsSeek(xFilial("CTF")+Dtos(dData)+cLote+cSubLote+cDoc)
				RecLock("CTF",.T.)
				Replace CTF_FILIAL 	With xFilial()
				Replace CTF_LOTE	With cLote
				Replace CTF_SBLOTE	With cSubLote
				Replace CTF_DOC		With cDoc
				Replace CTF_DATA	With dData
				MsUnlock()                                 		
			EndIf
						 
			dbSelectArea("CT2")						
			If !dbSeek(xFilial()+Dtos(dData)+cLote+cDoc+cLinha)
				RecLock("CT2",.T.)
				Ct999GrI2(cSubLote,"SIC",@nSeqLan,@nSeqHist,cConsMMAT,cMoedMat)
				MsUnlock()
			EndIf	
	
			dbSelectArea("SIC")
			dbSkip()

		EndDo

	EndDo
EndIf	

If mv_par15 == 3 .Or. mv_par15 == 5
	Ct999SldIni(cMesAtu17,cMesAnt17,aDataAnt,cConsMMAT)
EndIf	

If mv_par15 == 1 .Or. mv_par15 == 5		// Cadastros ou Todos
	//Cambio
	Ctb999SM2()
EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999TOP ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04.10.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conversor Sigacon x Sigactb - SQL                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb999TOP()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION Ctb999TOP(aDataAtu,cMesAnt17,cMesAtu17,aDataAnt,cConsMMAT)

Local cNomeArq
Local dDtFim   := mv_par06
DEFAULT cConsMMAT := "T"				//// "M"=MoedMat / "N"=Normal / "T"=Todos

If cConsMMAT <> "M"						/// NAO PROCESSA O CADASTRO QUANDO FOR O PROCESSAMENTO DE OUTRAS MOEDAS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conversao Cadastros                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par15 == 1 .Or. mv_par15 == 5
	// Monta Query e arquivo Temporario - Plano de Contas
	cNomeArq := Ctb999Tmp1("CT1","SI1","I1_CODIGO","I1_CODIGO")
	Ctb999Grv("CT1","SI1","I1_CODIGO",1)
	
	// Monta Query e arquivo Temporario - Centro de Custo
	cNomeArq := Ctb999Tmp1("CTT","SI3","I3_CUSTO","I3_CUSTO")
	Ctb999Grv("CTT","SI3","I3_CUSTO",1)		
	    
	// Monta Query e arquivo Temporario - Itens Contabeis
	cNomeArq := Ctb999Tmp1("CTD","SID","ID_ITEM","ID_ITEM")
	Ctb999Grv("CTD","SID","ID_ITEM",1)			
	
	// Monta Query e arquivo Temporario - Lancamentos Padrao
	cNomeArq := Ctb999Tmp1("CT5","SI5","I5_CODIGO||I5_SEQUENC","I5_CODIGO,I5_SEQUENC")
	Ctb999Grv("CT5","SI5","I5_CODIGO+I5_SEQUENC",1)	
	
	// Monta Query e arquivo Temporario - Rateio On Line
	cNomeArq := Ctb999Tmp1("CT9","SI9","I9_NUMERO||I9_SEQUENC","I9_NUMERO,I9_SEQUENC")
	Ctb999Grv("CT9","SI9","I9_NUMERO+I9_SEQUENC",1)	
	
		//Cambio
		Ctb999SM2()

EndIf	

If (mv_par15 == 4 .Or. mv_par15 == 5) .And. ! Empty(mv_par21)	// Orcamentos ou Todos	
	// Monta Query e arquivo Temporario - Plano de Contas
	cNomeArq := Ctb999Tmp1("CV1","SIA","")
	Ctb999Grv("CV1","SIA","",0)
Endif

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conversao Movimentos                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par15 == 2 .Or. mv_par15 == 5
	dDtFim := If(cConsMMAT == "M",mv_par25,mv_par06)
	cNomeArq := Ctb999Tmp1("CT2","SI2","I2_DATA||I2_NUM||I2_LINHA","I2_DATA,I2_NUM,I2_LINHA",aDataAtu,dDtFim)
	Ctb999Grv("CT2","SI2","I2_DATA+I2_NUM+I2_LINHA",1,cConsMMAT)
	
	cNomeArq := Ctb999Tmp1("CT2","SIC","IC_DATA||IC_NUM||IC_LINHA","IC_DATA,IC_NUM,IC_LINHA",aDataAtu,dDtFim)
	Ctb999Grv("CT2","SIC","IC_DATA+IC_NUM+IC_LINHA",1,cConsMMAT)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conversao Saldos Iniciais - Gera movimentos                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par15 == 3 .Or. mv_par15 == 5
	Ct999SldIni(cMesAtu17,cMesAnt17,aDataAnt,cConsMMAT)
EndIf	

Return
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999Tmp1³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Query's de todos os arquivos envolvidos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb999Tmp1(cAaliasCT,cAliasSI,cCampo,aDataAtu)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasCT: Alias do arquivo do CTB                          ³±±
±±³          ³ cAliasSI: Alias do arquivo do CON                          ³±±
±±³          ³ cCampo  : Chave principal do arquivo do CON                ³±±
±±³          ³ aDataAtu: Matriz com as datas validas do CON               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctb999Tmp1(cAliasCT,cAliasSI,cSelect,cOrderBy,aDataAtu,dDtFim)

Local aStru	:= {}
Local cNomeArq
Local cQuery
Local cFilSI
Local nTam		:= Len(CriaVar("I3_DESC"))
Local cCond		:= " WHERE D_E_L_E_T_ <> '*'"
Local nAt		:= 0
Local ni
DEFAULT dDtFim	:= mv_par06

cFilSI := Substr(cAliasSI,2,2) + "_FILIAL"

// Condicoes Especiais
If cAliasSI == "SI3"
	cCond := " WHERE I3_DESC <> '"+SPACE(nTam)+"' AND D_E_L_E_T_ <> '*'"
EndIf
If cAliasSI == "SI2"
	cCond := " WHERE I2_DATA BETWEEN '" + DTOS(aDataAtu[1])
	cCond += "' AND '" + DTOS(dDtFim) + "' AND D_E_L_E_T_ <> '*'"
EndIf	     
If cAliasSI == "SIC"
	cCond := " WHERE IC_DATA BETWEEN '" + DTOS(aDataAtu[1])
	cCond += "' AND '" + DTOS(dDtFim) + "' AND D_E_L_E_T_ <> '*'"
EndIf
If cAliasSI == "SIA"
	cCond := " WHERE IA_SITUAC < '03' AND D_E_L_E_T_ <> '*'"
Endif
	
// Verifica se o arquivo e compartilhado ou Exclusivo
cFilialCT := xFilial(cAliasCT)
cFilialSI := xFilial(cAliasSI)

dbCommitAll()

cCond += " AND " + cFilSI +  " = '" + cFilialSI + "'"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Query                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cFilialCT)	
	// Arquivo CT Compartilhado. Neste caso se SI Exclusivo, so trara a 1a. 
	// ocorrencia de um mesmo codigo.
	cQuery := "SELECT "
	If ! Empty(cSelect)        

		If TCGetDb() $ "MSSQL7/MSSQL/MYSQL/SYBASE"		
			nAt := At("||",cSelect)		
			If nAt > 0
				cSelect	:= Substr(cSelect,1,nAt-1)+"+"+Substr(cSelect,nAt+2,Len(cSelect))
			EndIf			

			nAt := At("||",cSelect)		
			If nAt > 0
				cSelect	:= Substr(cSelect,1,nAt-1)+"+"+Substr(cSelect,nAt+2,Len(cSelect))
			EndIf			            			
		EndIf 
		
		cQuery += cSelect +" CODIGO, MIN(R_E_C_N_O_) RECNO "
		
		If  cAliasCT $ 'CT5/CT9/CT2'	//Para ser utilizado na clausula Group By
			cQuery +=  ", "+ cOrderBy		
		EndIf
	Else
		cQuery += "R_E_C_N_O_ RECNO "
	Endif
	cQuery += "	FROM " + RetSqlName(cAliasSI)
	cQuery += cCond
	If ! Empty(cSelect)
		cQuery += " GROUP BY "+cOrderBy
		cQuery += " ORDER BY "+cOrderBy
	Endif
else
	// Arquivo CT Exclusivo
	cQuery := "SELECT "
	If ! Empty(cSelect)                                                             
			
		If TCGetDb() $ "MSSQL7/MSSQL/MYSQL/SYBASE"		
			nAt := At("||",cSelect)		
			If nAt > 0
				cSelect	:= Substr(cSelect,1,nAt-1)+"+"+Substr(cSelect,nAt+2,Len(cSelect))
			EndIf			            

			nAt := At("||",cSelect)		
			If nAt > 0
				cSelect	:= Substr(cSelect,1,nAt-1)+"+"+Substr(cSelect,nAt+2,Len(cSelect))
			EndIf			            			
		EndIf 
	
		cQuery += cSelect + " CODIGO, R_E_C_N_O_ RECNO "
		If  cAliasCT $ 'CT5/CT9/CT2'	//Para ser utilizado na clausula Group By
			cQuery +=  ", "+ cOrderBy		
		EndIf                                
		cQuery += "	FROM " + RetSqlName(cAliasSI)		
		
	Else
		cQuery += "R_E_C_N_O_ RECNO FROM " + RetSqlName(cAliasSI)
	Endif                                                
	cQuery += cCond
	
	If ! Empty(cSelect)
		cQuery += " ORDER BY " +cOrderBy			
	Endif
EndIf

cQuery := ChangeQuery(cQuery)

If (Select("TRB") <> 0)
   dbSelectArea("TRB")
   dbCloseArea()    
EndIf   
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.F.)
If ! Empty(cSelect)
	Aadd(aStru,{"CODIGO","C",70,0})
Endif
Aadd(aStru,{"RECNO","N",10,0})

For ni := 1 to Len(aStru)
	If aStru[ni,2] != 'C'
		TCSetField("TRB", aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
	Endif
Next ni			
				
dbSelectArea("TRB")

Return cNomeArq

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999Grv ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ "Starta" a gravacao dos registros no CTB                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb999GRV(cAaliasCT,cAliasSI,cCampo,nOrderCT)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAliasCT: Alias do arquivo do CTB                          ³±±
±±³          ³ cAliasSI: Alias do arquivo do CON                          ³±±
±±³          ³ cCampo  : Chave principal do arquivo do CON                ³±±
±±³          ³ nOrderCT: Order do arquivo do CTB -> Chave principal       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctb999Grv(cAliasCT,cAliasSI,cCampo,nOrderCT,cConsMMAT)

Local aSaveArea 	:= GetArea()
Local cSubLote		:= VerSubLote()
Local nTam			:= 0
Local nSeqLan		:= 0
Local nSeqHist		:= 0
Local cContaProc, nSequencia := 1
Local cLote			:= ""
Local cLoteAnt		:= ""
Local cDoc			:= ""
Local cDocAnt		:= ""
Local cData		    := ""     
Local cDataAnt		:= ""
Local cMoedMat		:= GetMv("MV_MOEDMAT")

DEFAULT cConsMMAT	:= "T"									//// "M"=MoedMat / "N"=Normal / "T"=Todos

If cConsMMAT == "M"
	cSubLote := mv_par27
Endif

If cAliasCT == "CT1"           
	nTam := Len(CriaVar("CT1_CONTA"))
ElseIf cAliasCT == "CTT"
	nTam := Len(CriaVar("CT3_CUSTO"))
ElseIf cAliasCT == "CTD"
	nTam := Len(CriaVar("CTD_ITEM"))
ElseIf cAliasCT == "CT9"
	nTam := Len(CriaVar("CT9_RAT_ON")) + Len(CriaVar("CT9_SEQUEN"))	
EndIf

DbSelectArea("TRB")
DbGoTop()
While !Eof()
	DbSelectArea(cAliasSI)
	DbGoto(TRB->RECNO)
	If cAliasCT == "CT2"
		cCodigo := Alltrim(TRB->CODIGO)
		cData	:= Subs(cCodigo,1,8)
		cLote	:= Subs(cCodigo,9,4)
		cDoc	:= Subs(cCodigo,13,6)
	ElseIf cAliasCT == "CT5"
		cSeq 	:= "0"+Substr(TRB->CODIGO,4,2)		
		cCodigo := Substr(TRB->CODIGO,1,3)+cSeq
	ElseIf cAliasCT != "CT5" .And. nOrderCt > 0
		cCodigo := Alltrim(TRB->CODIGO) + Space(nTam - Len(Alltrim(TRB->CODIGO)))
	ElseIf cAliasCT != "CT1" .And. nOrderCt > 0
		If mv_par20 == 1				// Converte Plano C.Custo Contabil para extra
		    //	4110102    	S
		    //	41101021001 A	-> C.Custo Contabil = 1001
		    //	41101021002 A	-> C.Custo Contabil = 1002
		    // 	Na conversao, a conta sintetica passa a ser analitica, e as analiticas
		    //	nao sao gravadas no CT1.
			If TRB->I1_CLASSE =="A" .And. TRB->I1_NCUSTO != 0
				// Quando achar a conta com C.Custo contabil -> procurar quem eh a sintetica
				cContaProc := TRB->I1_CTASUP
				dbSelectArea("CT1")
				dbSetOrder(1)
				If	dbSeek(xFilial()+cContaProc)
					RecLock("CT1",.F.)
					CT1->CT1_CLASSE := "2"
					MsUnlock()
				EndIf	

				dbSkip()
				Loop
			EndIf
		Endif
	EndIf
	dbSelectArea(cAliasCT)
	If nOrderCt > 0
		dbSetOrder(nOrderCT)
	Endif
	If nOrderCt = 0 .Or. !MsSeek(xFilial()+ cCodigo)
		If nOrderCt > 0
			RecLock(cAliasCT,.T.)
		Endif
		If cAliasCT == "CT1"
			CT999GrI1()			// Grava registro no CT1 - Vale para CODEBASE e TOP
		ElseIf cAliasCT == "CTT"
			CT999GrI3()			// Grava Registro no CTD - Vale para CODEBASE e Top
		ElseIf cAliasCT == "CTD"
			CT999GrID()			// Grava Registro no CTD - Vale para CODEBASE e Top
		ElseIf cAliasCT == "CT5"
			CT999GrI5(cSubLote)	// Grava Registro no CT5 - Vale para CODEBASE e TOP
		ElseIf cAliasCT == "CT9"
			CT999GrI9()         // Grava Registro no CT9 - Vale para CODEBASE e TOP 
		ElseIf cAliasCT == "CV1" .And. SIA->IA_ANO = CTG->CTG_EXERC
			CT999GrCV1(@nSequencia)	// Grava Registro no CV1 - Vale para CODEBASE e TOP 
		ElseIf cAliasCT == "CT2"
			If cDataAnt <> cData .Or. cLoteAnt <> cLote .Or. cDocAnt <> cDoc
				nSeqLan	:= 0
				nSeqHis	:= 0
			EndIf              
			
			dbSelectArea("CTF")
			dbSetOrder(1)			                                          			
			
			If cAliasSI	== "SIC"
				dData	:= SIC->IC_DATA
				cLote	:= "00" +SIC->IC_LOTE
				cDoc	:= SIC->IC_DOC	
			ElseIf cAliasSI == "SI2"       
				dData	:= SI2->I2_DATA
				cLote	:= "00" +SI2->I2_LOTE
				cDoc	:= SI2->I2_DOC				
			EndIf	  
			dbSelectArea("CTF")			
			If !MsSeek(xFilial("CTF")+Dtos(dData)+cLote+cSubLote+cDoc)
				RecLock("CTF",.T.)
				Replace CTF_FILIAL 	With xFilial()
				Replace CTF_LOTE	With cLote
				Replace CTF_SBLOTE	With cSubLote
				Replace CTF_DOC		With cDoc
				Replace CTF_DATA	With dData
				MsUnlock()                                 		
			EndIf
			dbSelectArea("CT2")			
			CT999GrI2(cSubLote,cAliasSI,@nSeqLan,@nSeqHist,cConsMMAT,cMoedMat) // Grava Registro no CT2 - Vale para CODEBASE e TOP
		EndIf	
		If nOrderCt > 0
			MsUnLock()
		Endif
	EndIf
	dbSelectArea("TRB")
	If ! Empty(cCampo)
		cCodigo := 	Alltrim(TRB->CODIGO)
		cDataAnt:= Subs(cCodigo,1,8)
		cLoteAnt:= Subs(cCodigo,9,4)
		cDocAnt	:= Subs(cCodigo,13,6)	
	Endif
	dbSkip()
EndDo		

RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrI1 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CT1                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrI1()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GrI1()

Local cCont
Local cCriter
Local nCont

CT1_FILIAL	:= xFilial()
CT1_CONTA	:= SI1->I1_CODIGO
CT1_DESC01	:= SI1->I1_DESC
If !Empty(SI1->I1_DESCEST)
	CT1_DESC&cMoeda := SI1->I1_DESCEST
EndIf

If SI1->I1_CLASSE == "S"
	CT1_CLASSE	:= "1"
Else
	CT1_CLASSE	:= "2"
EndIf
If SI1->I1_NORMAL == "D"
	CT1_NORMAL	:= "1"
Else
	CT1_NORMAL	:= "2"
EndIf
CT1_RES	:= SI1->I1_RES
If SI1->I1_ESTADO == 1		// Conta Bloqueada
	CT1_BLOQ	:= "1"
	CT1_DTBLIN	:= CTOD("01/01/80")
	CT1_DTBLFI	:= CTOD("31/12/10")
Else
	CT1_BLOQ	:= "2"
EndIf
CT1_DC		:= SI1->I1_DC
If mv_par20 == 2				// Nao converte para C.Custo Contabil -> deve manter entao
	CT1_NCUSTO	:= SI1->I1_NCUSTO
	CT1_CC		:= SI1->I1_CC
EndIf	
CT1_CTAVM	:= SI1->I1_CTAVM
For nCont := 2 To 5
	cMoedaI1 := StrZero(nCont,2)
	cCont		:= StrZero(nCont,1)
	cCriter	:= &('SI1->I1_CV'+cCont)
	If !Empty(cCriter)
		If cCriter == "D"
			cCriter := "1"
		ElseIf cCriter == "M"
			cCriter := "2"
		ElseIf cCriter == "U"
			cCriter := "3"
		ElseIf cCriter == "I"
			cCriter := "4"
		Else
			cString := "CT1->CT1_CVD" + cMoedaI1 
			cCriter := CriaVar(cString,.T.)			
		EndIf
	Else                        
		cString := "CT1->CT1_CVD" + cMoedaI1 
		cCriter := CriaVar(cString,.T.)
	EndIf	
	CT1_CVD&cMoedaI1	:= cCriter
	CT1_CVC&cMoedaI1	:= cCriter
Next nCont
If !Empty(SI1->I1_CTASUP)
	CT1_CTASUP	:= SI1->I1_CTASUP 
Else
	CT1_CTASUP	:= CtbCtaSup(CT1_CONTA)
EndIf		
CT1_HP		:= SI1->I1_HP
If SI1->I1_ACITEM == "S"
	CT1_ACITEM	:= "1"
ElseIf SI1->I1_ACITEM == "N"
	CT1_ACITEM	:= "2"
EndIf
If SI1->I1_ACCUSTO == "S"
	CT1_ACCUSTO	:= "1"
ElseIf SI1->I1_ACCUSTO == "N"
	CT1_ACCUSTO	:= "2"
EndIf		
CT1_DTEXIS	:= CTOD("01/01/80")
If CT1->CT1_CONTA	>= mv_par22 .And. CT1->CT1_CONTA <= mv_par23
	CT1_CTALP	:= mv_par11
	CT1_CTAPON	:= mv_par12
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrI3 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CTT                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrI3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GrI3()

CTT_FILIAL	:= xFilial()
CTT_CUSTO	:= SI3->I3_CUSTO
CTT_CLASSE	:= "2"					// Analitico
CTT_DESC01	:= SI3->I3_DESC
CTT_BLOQ	:= "2"
CTT_DTEXIS 	:= CTOD("01/01/80")
CTT_CCLP	:= Iif(Empty(mv_par13),CTT->CTT_CUSTO,mv_par13)

CTT_MAT		:= SI3->I3_MAT
CTT_NOME	:= SI3->I3_NOME
CTT_ENDER	:= SI3->I3_ENDEREC
CTT_BAIRRO	:= SI3->I3_BAIRRO
CTT_CEP		:= SI3->I3_CEP
CTT_ESTADO	:= SI3->I3_ESTADO
CTT_MUNIC	:= SI3->I3_MUNICIP
CTT_TIPO	:= SI3->I3_TIPO
CTT_CEI		:= SI3->I3_CEI
CTT_VALFAT	:= SI3->I3_VALFAT
CTT_RETIDO	:= SI3->I3_RETIDO
CTT_LOCAL	:= SI3->I3_LOCAL
CTT_OCORRE	:= SI3->I3_OCORREN

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrID ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CTD                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrID()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GrID()

CTD_FILIAL	:= xFilial()
CTD_ITEM	:= SID->ID_ITEM
CTD_CLASSE	:= "2"						// Analitico
CTD_DESC01	:= SID->ID_DESC
CTD_BLOQ	:= "2"
CTD_DTEXIS	:= CTOD("01/01/80")
CTD_ITLP	:= Iif(Empty(mv_par14),CTD->CTD_ITEM,mv_par14)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrI5 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CT5                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrI5(cSubLote)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cSubLote: Numero do Sublote Contabil                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GRI5(cSubLote)

Local cConteudo
Local nCont

CT5_FILIAL	:= xFilial()
CT5_LANPAD	:= SI5->I5_CODIGO
CT5_SEQUEN	:= "0"+SI5->I5_SEQUENC
CT5_DESC	:= SI5->I5_DESCRIC
If SI5->I5_DC == "D"
	CT5_DC	:= "1"				// Debito
ElseIf SI5->I5_DC == "C"
	CT5_DC	:= "2"				// Credito
ElseIf SI5->I5_DC == "X"
	CT5_DC	:= "3"				// Partida Dobrada
ElseIf SI5->I5_DC == "-"
	CT5_DC	:= "4"				// Cont. Historico
EndIf
CT5_DEBITO	:= SI5->I5_DEBITO
CT5_CREDIT	:= SI5->I5_CREDITO
cConteudo := ""
For nCont := 1	to 5
	If Substr(SI5->I5_MOEDAS,nCont,1) == "S"
		cConteudo += "1"
	ElseIf Substr(SI5->I5_MOEDAS,nCont,1) == "N"
		cConteudo += "2"
	EndIf
Next nCont
CT5_MOEDAS	:= cConteudo
CT5_VLR01	:= SI5->I5_CPOVAL1
CT5_VLR02	:= SI5->I5_CPOVAL2
CT5_VLR03	:= SI5->I5_CPOVAL3
CT5_VLR04	:= SI5->I5_CPOVAL4
CT5_VLR05	:= SI5->I5_CPOVAL5
CT5_HIST	:= SI5->I5_HISTORI
CT5_HAGLUT	:= SI5->I5_HSAGLUT
CT5_CCD		:= SI5->I5_CCD
CT5_CCC		:= SI5->I5_CCC
CT5_ORIGEM	:= SI5->I5_ORIGEM
If SI5->I5_INTERCP == "S"
	CT5_INTERC := "1"
Else
	CT5_INTERC := "2"
EndIf		
CT5_ITEMD	:= SI5->I5_ITEMD
CT5_ITEMC	:= SI5->I5_ITEMC
CT5_TPSALD	:= "1"								// Lancamento Real
CT5_MOEDLC	:= "01"								// Moeda do lancamento
CT5_SBLOTE  := cSubLote

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrI9 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CT9                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrI9()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GrI9()

CT9_FILIAL 	:= xFilial()
CT9_RAT_ON 	:= SI9->I9_NUMERO
CT9_SEQUEN 	:= StrZero(VAL(SI9->I9_SEQUENC),3)
CT9_DESC   	:= SI9->I9_DESC
If SI9->I9_DC == "D"
	CT9_DC  := "1"
ElseIf SI9->I9_DC == "C"
	CT9_DC	:= "2"
ElseIf SI9->I9_DC == "X"
	CT9_DC	:= "3"
EndIf
CT9_DEBITO 	:= SI9->I9_DEBITO
CT9_CREDIT 	:= SI9->I9_CREDITO
CT9_PERCEN 	:= SI9->I9_VALOR
CT9_PERBASE := 100.00
CT9_HIST   	:= SI9->I9_HISTOR
CT9_MOEDAS 	:= SI9->I9_MOEDAS
CT9_CCC	   	:= SI9->I9_CCC
CT9_CCD	   	:= SI9->I9_CCD
CT9_ITEMD  	:= SI9->I9_ITEMD
CT9_ITEMC  	:= SI9->I9_ITEMC

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrCV1³ Autor ³ Wagner Mobile Costa   ³ Data ³ 19.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no cv1                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrCV1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GrCV1(nSequencia)

Local nMeses := 1, aArea := GetArea()
Local cFilCV1 := CV1->(xFilial("CV1"))
Local cFilCV2 := CV2->(xFilial("CV2"))
    
dbSelectArea("CV2")
dbSetOrder(1)
If !MsSeek(xFilial("CV2")+PADR(CTG->CTG_EXERC,len(CV2_ORCMTO))+mv_par21+StrZero(SIA->IA_MOEDA,2)+"0"+SIA->IA_REVISAO,.F.)
	//Gravacao do cabecalho do Orcamento 
	RecLock("CV2",.T.)
	CV2->CV2_FILIAL		:=	cFilCV2
	CV2->CV2_ORCMTO		:=	CTG->CTG_EXERC
	If SIA->(FieldPos("IA_DESCRIC")) > 0 .And. ! Empty(SIA->IA_DESCRIC)
		CV2_DESCRI := SIA->IA_DESCRIC
	Else
		CV2_DESCRI := STR0006 //"Orcamento Padrao"
	Endif
	CV2->CV2_STATUS		:=  "1"
	CV2->CV2_CALEND		:=	mv_par21
	CV2->CV2_MOEDA		:=	StrZero(SIA->IA_MOEDA, 2)
	CV2->CV2_REVISA		:=	"0" + SIA->IA_REVISAO
	CV2->(MsUnlock())		
	FkCommit()
EndIf

For nMeses := 1 To 17
	If SIA->(FieldPos("IA_VLORC" + StrZero(nMeses, 2))) > 0

		RecLock("CV1", .T.)
		CV1_FILIAL 	:= cFilCV1
		CV1_ORCMTO	:= CTG->CTG_EXERC
		If SIA->(FieldPos("IA_DESCRIC")) > 0 .And. ! Empty(SIA->IA_DESCRIC)
			CV1_DESCRI := SIA->IA_DESCRIC
		Else
			CV1_DESCRI := STR0006 //"Orcamento Padrao"
		Endif
		CV1_STATUS	:= "1"
		CV1_CALEND 	:= mv_par21
		CV1_REVISA 	:= "0" + SIA->IA_REVISAO
		CV1_MOEDA	:= StrZero(SIA->IA_MOEDA, 2)
		CV1_SEQUEN	:= StrZero(nSequencia, 4)
		CV1_CT1INI	:= SIA->IA_CONTA
		CV1_CT1FIM	:= SIA->IA_CONTA
		CV1_CTTINI	:= SIA->IA_CC
		CV1_CTTFIM	:= SIA->IA_CC
		CV1_CTDINI	:= SIA->IA_ITEM
		CV1_CTDFIM	:= SIA->IA_ITEM
		CV1_PERIOD	:= StrZero(nMeses, 2)
		If nMeses < 13
			CV1_DTINI	:= Ctod("01/" + CV1_PERIOD + "/" + SIA->IA_ANO)
			CV1_DTFIM	:= Ctod("01/" + CV1_PERIOD + "/" + SIA->IA_ANO)
		Else
			CV1_DTINI	:= 	Ctod("01/" + StrZero(Val(CV1_PERIOD) - 12, 2) + "/" +;
							StrZero(Val(SIA->IA_ANO) + 1, 4))
			CV1_DTFIM	:= 	Ctod("01/" + StrZero(Val(CV1_PERIOD) - 12, 2) + "/" +;
							StrZero(Val(SIA->IA_ANO) + 1, 4))
		Endif
		CV1_DTFIM 		:= LastDay(CV1_DTFIM)
		CV1_VALOR		:= &("SIA->IA_VLORC" + StrZero(nMeses, 2))
		MsUnLock()
	Endif
Next

nSequencia ++

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999GrI2 ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CT2                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999GrI2(cSubLote,cArq,nSeqLan,nSeqHist)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cSubLote: Numero do SubLote Contabil                       ³±±
±±³          ³ cArq    : Alias do arquivo a ser tratado (SI2/SIC)         ³±±
±±³          ³ nSeqLan : Numero da Sequencia do Lancamento                ³±±
±±³          ³ nSeqHist: Numero da Sequencia do Historico                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999GrI2(cSubLote,cArq,nSeqLan,nSeqHist,cConsMMAT,cMoedMat)

Local cLote		 := Iif(cArq=="SI2",Substr(SI2->I2_NUM,1,4),Substr(SIC->IC_NUM,1,4))
Local cDoc		 := Iif(cArq=="SI2",Substr(SI2->I2_NUM,5,6),Substr(SIC->IC_NUM,5,6))
Local cContaDeb  := Iif(cArq=="SI2",SI2->I2_DEBITO,SIC->IC_DEBITO)
Local cContaCrd  := Iif(cArq=="SI2",SI2->I2_CREDITO,SIC->IC_CREDITO)
Local cCustoDeb  := Iif(cArq=="SI2",SI2->I2_CCD,SIC->IC_CCD)
Local cCustoCrd  := Iif(cArq=="SI2",SI2->I2_CCC,SIC->IC_CCC)
Local cDigDeb	:= Iif(cArq=="SI2",SI2->I2_DCD,SIC->IC_DCD)
Local cDigCrd	:= Iif(cArq=="SI2",SI2->I2_DCC,SIC->IC_DCC)
Local nPos, nMoeda, aMoedas := {}, aCt2 := {}
Local nCont
Local nCampo

DEFAULT cConsMMAT := "T"									//// "M"=MoedMat / "N"=Normal / "T"=Todos
DEFAULT cMoedMat  := GetMv("MV_MOEDMAT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conversao Lancamentos - SI2 X CT2                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CT2_FILIAL	:= xFilial()
CT2_DATA	:= Iif(cArq=="SI2",SI2->I2_DATA,SIC->IC_DATA)
CT2_LOTE	:= "00"+cLote
CT2_DOC		:= cDoc
CT2_LINHA	:= "0"+Iif(cArq=="SI2",SI2->I2_LINHA,SIC->IC_LINHA)
CT2_HP		:= Iif(cArq=="SI2",SI2->I2_HP,SIC->IC_HP)
CT2_HIST	:= Iif(cArq=="SI2",SI2->I2_HIST,SIC->IC_HIST)
CT2_SBLOTE	:= cSubLote
If cArq == "SI2"
	If SI2->I2_DC == "D"
		CT2_DC	:= "1"				// Debito
	ElseIf SI2->I2_DC == "C"
		CT2_DC	:= "2"				// Credito
	ElseIf SI2->I2_DC == "X"
		CT2_DC	:= "3"				// Partida Dobrada
	ElseIf SI2->I2_DC == "-"
		CT2_DC	:= "4"				// Cont. Historico
	EndIf
Else
	If SIC->IC_DC == "D"
		CT2_DC	:= "1"				// Debito
	ElseIf SIC->IC_DC == "C"
		CT2_DC	:= "2"				// Credito
	ElseIf SIC->IC_DC == "X"
		CT2_DC	:= "3"				// Partida Dobrada
	ElseIf SIC->IC_DC == "-"
		CT2_DC	:= "4"				// Cont. Historico
	EndIf
EndIf	

If mv_par20 == 1					// Converte Centro de Custo Contabil em Extra-Contabil
	dbSelectArea("SI1")
	dbSetOrder(1)       
	If dbSeek(xFilial()+cContaDeb)
		nPos 		:= Len(Alltrim(cContaDeb))-SI1->I1_NCUSTO
		cContaDeb 	:= Left(Alltrim(cContaDeb),nPos)
		cCustoDeb 	:= SI1->I1_CC
		cDigDeb		:= CT999Dig(cContaDeb)
	EndIf
	If dbSeek(xFilial()+cContaCrd)
		nPos		:= Len(Alltrim(cContaCrd))-SI1->I1_NCUSTO
		cContaCrd	:= Left(Alltrim(cContaCrd),nPos)
		cCustoCrd	:= SI1->I1_CC
		cDigCrd		:= CT999Dig(cContaCrd)
	EndIf		
	dbSelectArea("CT2")
EndIf

CT2_DEBITO	:= cContaDeb
CT2_CREDIT	:= cContaCrd
CT2_DCD		:= cDigDeb
CT2_DCC		:= cDigCrd

CT2_MOEDLC	:= StrZero(mv_par04,2)

// Conversao de dados para base normalizada - Um Registro para cada moeda - Criado CT2_VALOR

If FieldPos("CT2_VALOR") > 0
	If cConsMMAT == "M"							// SE DEVE CONSIDERAR SOMENTE AS MOEDAS DO MV_MOEDMAT
		If "1"$cMoedMAT
			CT2_VALOR	:= Iif(cArq=="SI2",SI2->I2_VALOR,SIC->IC_VALOR)
		Else
			CT2_VALOR	:= 0	
		Endif
	ElseIf cConsMMAT == "N"						// SE DEVE CONSIDERAR AS MOEDAS FORA DO MV_MOEDMAT 
		If !("1"$cMoedMAT)
			CT2_VALOR	:= Iif(cArq=="SI2",SI2->I2_VALOR,SIC->IC_VALOR)
		Else
			CT2_VALOR	:= 0	
		Endif
	Else										// SE DEVE CONSIDERAR TODAS AS MOEDAS INDEPENDENTE DO MV_MOEDMAT (QDO DATAS IGUAIS)
		CT2_VALOR	:= Iif(cArq=="SI2",SI2->I2_VALOR,SIC->IC_VALOR)	
	Endif
Else
	CT2_VLR01	:= Iif(cArq=="SI2",SI2->I2_VALOR,SIC->IC_VALOR)
	CT2_VLR02	:= Iif(cArq=="SI2",SI2->I2_VLMOED2,SIC->IC_VLMOED2)
	CT2_VLR03	:= Iif(cArq=="SI2",SI2->I2_VLMOED3,SIC->IC_VLMOED3)
	CT2_VLR04	:= Iif(cArq=="SI2",SI2->I2_VLMOED4,SIC->IC_VLMOED4)
	CT2_VLR05	:= Iif(cArq=="SI2",SI2->I2_VLMOED5,SIC->IC_VLMOED5)
Endif
cConteudo := ""
For nCont := 1	to 5
	If cConsMMAT == "M"						// SE DEVE CONSIDERAR SOMENTE AS MOEDAS DO MV_MOEDMAT
		If ALLTRIM(Str(nCont))$cMoedMAT		//SE FIZER PARTE DAS MOEDAS
	If cArq == "SI2"
		If Substr(SI2->I2_MOEDAS,nCont,1) == "S"
			cConteudo += "1"
		ElseIf Substr(SI2->I2_MOEDAS,nCont,1) == "N"
			cConteudo += "2"
		EndIf
	Else
		If Substr(SIC->IC_MOEDAS,nCont,1) == "S"
			cConteudo += "1"
		ElseIf Substr(SIC->IC_MOEDAS,nCont,1) == "N"
			cConteudo += "2"
		EndIf  
	EndIf
		Else
			If nCont == 1
				cConteudo += "1"
			Else
				cConteudo += "2"
			Endif	
		Endif
	ElseIf cConsMMAT == "N"						// SE DEVE CONSIDERAR SOMENTE AS MOEDAS FORA DO MV_MOEDMAT
		If !(ALLTRIM(Str(nCont))$cMoedMAT)		//SE NAO FIZER PARTE DAS MOEDAS 
			If cArq == "SI2"
				If Substr(SI2->I2_MOEDAS,nCont,1) == "S"
					cConteudo += "1"
				ElseIf Substr(SI2->I2_MOEDAS,nCont,1) == "N"
					cConteudo += "2"
				EndIf
			Else
				If Substr(SIC->IC_MOEDAS,nCont,1) == "S"
					cConteudo += "1"
				ElseIf Substr(SIC->IC_MOEDAS,nCont,1) == "N"
					cConteudo += "2"
				EndIf  
			EndIf
		Else
			If nCont == 1
				cConteudo += "1"
			Else
				cConteudo += "2"
			Endif	
		Endif	
	Else										// SE DEVE CONSIDERAR TODAS AS MOEDAS INDEPENDENTE DO MV_MOEDMAT (QDO DATAS IGUAIS)
		If cArq == "SI2"
			If Substr(SI2->I2_MOEDAS,nCont,1) == "S"
				cConteudo += "1"
			ElseIf Substr(SI2->I2_MOEDAS,nCont,1) == "N"
				cConteudo += "2"
			EndIf
		Else
			If Substr(SIC->IC_MOEDAS,nCont,1) == "S"
				cConteudo += "1"
			ElseIf Substr(SIC->IC_MOEDAS,nCont,1) == "N"
				cConteudo += "2"
			EndIf  
		EndIf
	Endif
Next nCont
CT2_MOEDAS	:= cConteudo
cCriter := ""
For nCont := 1	to 4
	If cConsMMAT == "M"						// SE DEVE CONSIDERAR SOMENTE AS MOEDAS DO MV_MOEDMAT
		If ALLTRIM(Str(nCont+1))$cMoedMAT		//SE FIZER PARTE DAS MOEDAS
	If cArq == "SI2"
		If Substr(SI2->I2_CRITER,nCont,1) == "D"
			cCriter += "1"
		ElseIf Substr(SI2->I2_CRITER,nCont,1) == "M"
			cCriter += "2"
		ElseIf Substr(SI2->I2_CRITER,nCont,1) == "U"
			cCriter += "3"
		ElseIf Substr(SI2->I2_CRITER,nCont,1) == "I"
			cCriter += "4"
		EndIf
	Else
		If Substr(SIC->IC_CRITER,nCont,1) == "D"
			cCriter += "1"
		ElseIf Substr(SIC->IC_CRITER,nCont,1) == "M"
			cCriter += "2"
		ElseIf Substr(SIC->IC_CRITER,nCont,1) == "U"
			cCriter += "3"
		ElseIf Substr(SIC->IC_CRITER,nCont,1) == "I"
			cCriter += "4"
		EndIf			
	EndIf
		Else
			cCriter += "5"
		Endif
	ElseIf cConsMMAT == "N"							// SE DEVE CONSIDERAR SOMENTE AS MOEDAS FORA DO MV_MOEDMAT
		If !(ALLTRIM(Str(nCont+1))$cMoedMAT)		//SE NAO FIZER PARTE DAS MOEDAS 
			If cArq == "SI2"
				If Substr(SI2->I2_CRITER,nCont,1) == "D"
					cCriter += "1"
				ElseIf Substr(SI2->I2_CRITER,nCont,1) == "M"
					cCriter += "2"
				ElseIf Substr(SI2->I2_CRITER,nCont,1) == "U"
					cCriter += "3"
				ElseIf Substr(SI2->I2_CRITER,nCont,1) == "I"
					cCriter += "4"
				EndIf
			Else
				If Substr(SIC->IC_CRITER,nCont,1) == "D"
					cCriter += "1"
				ElseIf Substr(SIC->IC_CRITER,nCont,1) == "M"
					cCriter += "2"
				ElseIf Substr(SIC->IC_CRITER,nCont,1) == "U"
					cCriter += "3"
				ElseIf Substr(SIC->IC_CRITER,nCont,1) == "I"
					cCriter += "4"
				EndIf			
			EndIf
		Else
			cCriter += "5"
		Endif	
	Else										// SE DEVE CONSIDERAR TODAS AS MOEDAS INDEPENDENTE DO MV_MOEDMAT (QDO DATAS IGUAIS)
		If cArq == "SI2"
			If Substr(SI2->I2_CRITER,nCont,1) == "D"
				cCriter += "1"
			ElseIf Substr(SI2->I2_CRITER,nCont,1) == "M"
				cCriter += "2"
			ElseIf Substr(SI2->I2_CRITER,nCont,1) == "U"
				cCriter += "3"
			ElseIf Substr(SI2->I2_CRITER,nCont,1) == "I"
				cCriter += "4"
			EndIf
		Else
			If Substr(SIC->IC_CRITER,nCont,1) == "D"
				cCriter += "1"
			ElseIf Substr(SIC->IC_CRITER,nCont,1) == "M"
				cCriter += "2"
			ElseIf Substr(SIC->IC_CRITER,nCont,1) == "U"
				cCriter += "3"
			ElseIf Substr(SIC->IC_CRITER,nCont,1) == "I"
				cCriter += "4"
			EndIf			
		EndIf
	Endif
Next nCont
If FieldPos("CT2_VALOR") = 0
	CT2_CRITER := cCriter
Endif
CT2_CCD		:= cCustoDeb
CT2_CCC		:= cCustoCrd
CT2_ITEMD	:= Iif(cArq=="SI2",SI2->I2_ITEMD,SIC->IC_ITEMD)
CT2_ITEMC	:= Iif(cArq=="SI2",SI2->I2_ITEMC,SIC->IC_ITEMC)
CT2_ATIVDE	:= Iif(cArq=="SI2",SI2->I2_ATIVDEB,SIC->IC_ATIVDEB)
CT2_ATIVCR	:= Iif(cArq=="SI2",SI2->I2_ATIVCRD,SIC->IC_ATIVCRD)
CT2_EMPORI	:= Iif(cArq=="SI2",SI2->I2_EMPORIG,SIC->IC_EMPORIG)
CT2_FILORI	:= Iif(cArq=="SI2",SI2->I2_FILORIG,SIC->IC_FILORIG)
CT2_INTERCP	:= Iif(cArq=="SI2",SI2->I2_INTERCP,SIC->IC_INTERCP)
CT2_IDENTC	:= Iif(cArq=="SI2",SI2->I2_IDENTCP,SIC->IC_IDENTCP)
CT2_TPSALD	:= Iif(cArq=="SI2","1","9")		// Lancamento Real ou Pre-Lancamento
CT2_AGLUT	:= "3"								// Lancamento importado
If cArq == "SI2"
	If Empty(SI2->I2_ROTINA)
		CT2_MANUAL	:= "1"
	Else
		CT2_MANUAL	:= "2"
	EndIf
Else
	If Empty(SIC->IC_ROTINA)
		CT2_MANUAL	:= "1"
	Else
		CT2_MANUAL	:= "2"
	EndIf
EndIf
	
CT2_ROTINA	:= Iif(cArq=="SI2",SI2->I2_ROTINA,SIC->IC_ROTINA)
CT2_ORIGEM	:= Iif(cArq=="SI2",SI2->I2_ORIGEM,SIC->IC_ORIGEM)
CT2_LP		:= Iif(cArq=="SI2",SI2->I2_LP,SIC->IC_LP)
If cArq == "SI2"
	If CT2->CT2_DC == "4"
		nSeqHist++
		CT2_SEQHIS := StrZero(nSeqHist,3)
		CT2_SEQLAN := StrZero(nSeqLan,Len(CT2->CT2_SEQLAN))  //3
	Else
		nSeqLan++
		nSeqHist:=1
		CT2_SEQHIST := "001"
		CT2_SEQLAN  := StrZero(nSeqLan,Len(CT2->CT2_SEQLAN))  //3
	EndIf

	// Gravando a sequencia do numero correlativo conforme legislacao do Chile
	If cPaisLoc == "CHI"                 	.And.;
	   SI2->(FieldPos( "I2_SEGOFIC")) > 0	.And.;
	   CT2->(FieldPos("CT2_SEGOFI" )) > 0
	   
    	CT2->CT2_SEGOFI := SI2->I2_SEGOFIC
	EndIf
Else
	If CT2->CT2_DC == "4"
		nSeqHist++
		CT2_SEQHIS := StrZero(nSeqHist,3)
		CT2_SEQLAN := StrZero(nSeqLan,Len(CT2->CT2_SEQLAN))  //3
	Else
		nSeqLan++
		nSeqHist:=1
		CT2_SEQHIST := "001"
		CT2_SEQLAN  := StrZero(nSeqLan,Len(CT2->CT2_SEQLAN))  //3
	EndIf
EndIf	

// Conversao de dados para base normalizada - Um Registro para cada moeda - Criado CT2_VALOR

If CT2_DC <> "4" .And. FieldPos("CT2_VALOR") > 0
	For nCampo := 1 To FCount()
		Aadd(aCt2, FieldGet(nCampo))
	Next
	If if(cArq=="SI2",SI2->I2_VLMOED2,SIC->IC_VLMOED2) > 0
		Aadd(aMoedas, { "02", if(cArq=="SI2",SI2->I2_VLMOED2,SIC->IC_VLMOED2) })
	Endif
	If if(cArq=="SI2",SI2->I2_VLMOED3,SIC->IC_VLMOED3) > 0
		Aadd(aMoedas, { "03", if(cArq=="SI2",SI2->I2_VLMOED3,SIC->IC_VLMOED3) })
	Endif
	If if(cArq=="SI2",SI2->I2_VLMOED4,SIC->IC_VLMOED4) > 0
		Aadd(aMoedas, { "04", if(cArq=="SI2",SI2->I2_VLMOED4,SIC->IC_VLMOED4) })
	Endif
	If if(cArq=="SI2",SI2->I2_VLMOED5,SIC->IC_VLMOED5) > 0
		Aadd(aMoedas, { "05", if(cArq=="SI2",SI2->I2_VLMOED5,SIC->IC_VLMOED5) })
	Endif
Endif

MsUnLock()

For nMoeda := 1 To Len(aMoedas)
	If cConsMMAT == "M"
		If ALLTRIM(Str(val(aMoedas[nMoeda,1])))$cMoedMAT
			RecLock("CT2", .T.)
			For nCampo := 1 To FCount()
				FieldPut(nCampo, aCt2[nCampo])
			Next
			Replace CT2_MOEDLC 	With aMoedas[nMoeda,1],;
					CT2_VALOR 	With aMoedas[nMoeda,2],;
					CT2_CRCONV  With Subs(cCriter, nMoeda, 1)
			MsUnLock()
		Endif
	ElseIf cConsMMAT == "N"
		If !(ALLTRIM(Str(val(aMoedas[nMoeda,1])))$cMoedMAT)
			RecLock("CT2", .T.)
			For nCampo := 1 To FCount()
				FieldPut(nCampo, aCt2[nCampo])
			Next
			Replace CT2_MOEDLC 	With aMoedas[nMoeda,1],;
					CT2_VALOR 	With aMoedas[nMoeda,2],;
					CT2_CRCONV  With Subs(cCriter, nMoeda, 1)
			MsUnLock()
		Endif
	Else
		RecLock("CT2", .T.)
		For nCampo := 1 To FCount()
			FieldPut(nCampo, aCt2[nCampo])
		Next
		Replace CT2_MOEDLC 	With aMoedas[nMoeda,1],;
				CT2_VALOR 	With aMoedas[nMoeda,2],;
				CT2_CRCONV  With Subs(cCriter, nMoeda, 1)
		MsUnLock()
	Endif
Next	

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999Del ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Query para delecao de registros                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb99Del(cAlias)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias: Alias do arquivo a ser tratado                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb999Del(cAlias)

#IFDEF TOP
	Local lDelFisico:=	GetNewPar('MV_CTB999D',.T.)
	Local cQuery
	Local nMax
	Local nMin
	Local nCont
#ENDIF	

dbSelectArea(cAlias)

#IFDEF TOP

	If lDelFisico // Delete Fisico
		nMin := 1
		dbGoTop()
		dbSkip()
		nMax := RecCount()
	
		If nMin <= nMax
			cQuery := "DELETE FROM " + RetSqlName(cAlias) + " WHERE " 
			For nCont := nMin To nMax STEP 1024
				cChave := "R_E_C_N_O_>="+Str(nCont,10,0)+" AND R_E_C_N_O_<="+Str(nCont+1023,10,0)+""
				TcSqlExec(cQuery+cChave)
			Next nCont
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A tabela eh fechada para restaurar o buffer da aplicacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAlias)
			dbCloseArea()
			ChkFile(cAlias,.T.)
		EndIf		
	Else

		If MA280FLock(cAlias)
			dbSelectArea(cAlias)
			RetIndex(cAlias)
			Zap
		EndIF	
	EndIf
#ELSE
	If MA280FLock(cAlias)
		dbSelectArea(cAlias)
		RetIndex(cAlias)
		Zap
	EndIF	
#ENDIF	
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999SldIn³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina que gera lancamentos dos saldos iniciais            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999SldIni(cMesAtu17,cMesAnt17,aDataAnt)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cMesAtu17: Periodo contabil atual (do Sigacon)             ³±±
±±³          ³ cMesAnt17: Periodo contabil anterior (do Sigacon)          ³±±
±±³          ³ aDataAnt : Matriz com a data inicial e final (SIGACON)     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct999SldIni(cMesAtu17,cMesAnt17,aDataAnt,cConsMMAT)

Local aSaldo	:= {0,0,0,0,0}
Local cSubLote	:= VerSubLote()
Local cHist
Local cLote		:= mv_par08
Local cDoc		:= mv_par09
Local dData		:= mv_par07

Local nLinha	:= 0
Local CTF_LOCK	:= 0
Local cMoedas	:= "12345"				//// Moedas que devem ser gravadas
Local nMoeda	:= 1
Local lProcSI4	:= .F. 
Local lProcSI3	:= .F.

DEFAULT cConsMMAT := "T"				//// "M"=MoedMat / "N"=Normal / "T"=Todos

If cConsMMAT == "M"									/// Se deve considerar somente as moedas do MV_MOEDMAT
	cSubLote := mv_par27
	cMoedas := GetMv("MV_MOEDMAT")
	dData	 := mv_par26							/// para os registros do MV_MOEDMAT usar a data inicial correspondente.
ElseIf cConsMMAT == "N"								/// Se deve considerar somente as moedas fora do MV_MOEDMAT
	cMoedMat := GetMv("MV_MOEDMAT")
	cMoedas := ""
	For nMoeda := 1 to 5
		If !ALLTRIM(STR(nMoeda))$cMOEDMAT			/// SE NAO ESTIVER NO MOEDMAT
			cMoedas += ALLTRIM(STR(nMoeda))			/// ENTRA PARA AS MOEDAS DO LANÇAMENTO
		Endif
	Next
Endif

dbSelectArea("SI8")
dbSetOrder(1)
dbSeek(xFilial()+mv_par10)
cHist := I8_DESC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera nro de Lote e Documento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Ctb999Prox(dData,@cLote,@cDoc)

cArqTMP := Cria999Tmp()			/// CRIA ARQUIVO TEMPORARIO PARA AS CHAVES E SALDOS JA GERADOS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GERA OS SALDOS INICIAIS A PARTIR DO SI4                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI4")
lProcSI4	:= CtbMovSaldo("CTD") .and. SI4->(RecCount()) > 0
If lProcSI4				//// SE O ITEM CONTABIL ESTIVER EM USO
	dbSetOrder(1)
	cFilSI4 := xFilial("SI4")
	dbSeek(cFilSI4)
	While SI4->(!Eof()) .And. cFilSI4 == SI4->I4_FILIAL
   
		aSaldo 		:= {0,0,0,0,0}
		cContaAtu	:= SI4->I4_CODIGO
		cCustoAtu	:= SI4->I4_CUSTO
		cItemAtu	:= SI4->I4_ITEM
		
		While !Eof() .and. cFilSI4 == SI4->I4_FILIAL .and. cContaAtu == SI4->I4_CODIGO .and. cCustoAtu == SI4->I4_CUSTO .and. cItemAtu == SI4->I4_ITEM
			nMoeda 			:= Val(SI4->I4_MOEDA)		
			If nMoeda < 1
				nMoeda := 1
			EndIf

			If ALLTRIM(STR(nMoeda))$cMoedas
				aSaldo[nMoeda] 	:= SaldoSI4(cItemAtu,cContaAtu,cCustoAtu,dData,nMoeda,.T.,.T.)
			Endif
			
			/// VERIFICA SE O SALDO JA FOI TRANSPORTADO POR OUTRO ARQUIVO E ABATE O VALOR SE NECESSARIO
			aSaldo[nMoeda] := Atu999Tmp(cContaAtu,cCustoAtu,cItemAtu,STR(nMoeda,2),aSaldo[nMoeda])
			
			SI4->(dbSkip())
		EndDo
	        
		If aSaldo[1] <> 0 .or. aSaldo[2] <> 0 .or. aSaldo[3] <> 0 .or. aSaldo[4] <> 0 .or. aSaldo[5] <> 0
			nLinha++
			If CTF_LOCK > 0					/// LIBERA O REGISTRO NO CTF COM A NUMERCAO DO DOC (DEPOIS DE GRAVAR O PRIMEIRO DOC)
				dbSelectArea("CTF")
				dbGoTo(CTF_LOCK)
				CtbDestrava(dData,cLote,cSubLote,cDoc,@CTF_LOCK)			
			Endif
			If nLinha == 1000 .or. nLinha == 1	//Se nLinha for igual a 999,implementa 1 no documento. 
				nLinha := 1
				Do While !ProxDoc(dData,cLote,@cSubLote,@cDoc,@CTF_LOCK)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso o N§ do Doc estourou, incrementa o lote         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cLote := strzero(Val(cLote)+1,6)
				Enddo
	    	    If CTF_LOCK > 0                       
					dbSelectArea("CTF")
					MsGoTo(CTF_LOCK)
					If !Empty(CTF_LINHA)
						nLinha := VAL(CTF->CTF_LINHA)+1
					Endif
				Endif
			EndIf	

            dbSelectArea("SI1")
            dbSetOrder(1)
            MsSeek(xFilial("SI1")+cContaATU,.T.)          

       		dbSelectArea("CT2")
            
			cLinha	:= StrZero(nLinha,LEN(CT2->CT2_LINHA))  //3
                   
			RecLock("CT2",.T.)
			Ct999SI2In(dData,cLote,cDoc,cLinha,cHist,cSubLote,cContaATU,aSaldo,cMoedas,cCustoAtu,cItemAtu)			
			MsUnlock()
	
		Endif
	
		dbSelectArea("SI4")
		dbSetOrder(1)
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GERA OS SALDOS INICIAIS A PARTIR DO SI3                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI3")
lProcSI3	:= CtbMovSaldo("CTT") .and. SI3->(RecCount()) > 0
If lProcSI3				//// SE O CENTRO CUSTO ESTIVER EM USO
	dbSetOrder(1)
	cFilSI3 := xFilial("SI3")
	dbSeek(cFilSI3)
	While SI3->(!Eof()) .And. cFilSI3 == SI3->I3_FILIAL

		aSaldo 		:= {0,0,0,0,0}
		cContaAtu	:= SI3->I3_CONTA
		cCustoAtu	:= SI3->I3_CUSTO
			
		While !Eof() .and. cFilSI3 == SI3->I3_FILIAL .and. cContaAtu == SI3->I3_CONTA .and. cCustoAtu == SI3->I3_CUSTO
			nMoeda 			:= Val(SI3->I3_MOEDA)		
			If nMoeda < 1
				nMoeda := 1
			EndIf

			If ALLTRIM(STR(nMoeda))$cMoedas
				If Empty(cMesAnt17)
					nMesAnt17 := 0
				Else
					nMesAnt17 := Val(cMesAnt17)					
				Endif
				aSaldo[nMoeda] 	:= SaldoCC(cCustoAtu,cContaAtu,nMesAnt17,nMoeda)
			Endif
			
			/// VERIFICA SE O SALDO JA FOI TRANSPORTADO POR OUTRO ARQUIVO E ABATE O VALOR SE NECESSARIO
			aSaldo[nMoeda] := Atu999Tmp(cContaAtu,cCustoAtu,"",STR(nMoeda,2),aSaldo[nMoeda])
			
			SI3->(dbSkip())
		EndDo
	        
		If aSaldo[1] <> 0 .or. aSaldo[2] <> 0 .or. aSaldo[3] <> 0 .or. aSaldo[4] <> 0 .or. aSaldo[5] <> 0
			nLinha++
			If CTF_LOCK > 0					/// LIBERA O REGISTRO NO CTF COM A NUMERCAO DO DOC (DEPOIS DE GRAVAR O PRIMEIRO DOC)
				dbSelectArea("CTF")
				dbGoTo(CTF_LOCK)
				CtbDestrava(dData,cLote,cSubLote,cDoc,@CTF_LOCK)			
			Endif
			If nLinha == 1000 .or. nLinha == 1	//Se nLinha for igual a 999,implementa 1 no documento. 
				nLinha := 1
				Do While !ProxDoc(dData,cLote,@cSubLote,@cDoc,@CTF_LOCK)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso o N§ do Doc estourou, incrementa o lote         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cLote := strzero(Val(cLote)+1,6)
				Enddo
	    	    If CTF_LOCK > 0                       
					dbSelectArea("CTF")
					MsGoTo(CTF_LOCK)
					If !Empty(CTF_LINHA)
						nLinha := VAL(CTF->CTF_LINHA)+1
					Endif
				Endif
			EndIf	

            dbSelectArea("SI1")
            dbSetOrder(1)
            MsSeek(xFilial("SI1")+cContaATU,.T.)          

       		dbSelectArea("CT2")
            
			cLinha	:= StrZero(nLinha,LEN(CT2->CT2_LINHA))  //3
                   
			RecLock("CT2",.T.)
			Ct999SI2In(dData,cLote,cDoc,cLinha,cHist,cSubLote,cContaATU,aSaldo,cMoedas,cCustoAtu)
			MsUnlock()
		Endif
	
		dbSelectArea("SI3")
		dbSetOrder(1)
	EndDo
EndIf                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerando os saldos iniciais a partir do SI1                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SI1")
dbSetOrder(1)
dbSeek(xFilial())
While !Eof() .And. xFilial() == SI1->I1_FILIAL

	If SI1->I1_CLASSE == "A"

		aSaldo 		:= {0,0,0,0,0}
		If Empty(cMesAnt17)
			nMesAnt17 := 0
		Else
			nMesAnt17 := Val(cMesAnt17)
		Endif
		aSaldo[1] 	:= CalcSaldo(nMesAnt17,1)
		
		/// VERIFICA SE O SALDO JA FOI TRANSPORTADO POR OUTRO ARQUIVO E ABATE O VALOR SE NECESSARIO
		If lProcSI3 .or. lProcSI4
			aSaldo[1] := Atu999Tmp(SI1->I1_CODIGO,"","",Str(1,2),aSaldo[1])
		Endif
	
		dbSelectArea("SI7")
		dbSetOrder(1)
		dbSeek(xFilial()+SI1->I1_CODIGO)
		While !Eof() .And. xFilial() == SI7->I7_FILIAL .And.;
				SI1->I1_CODIGO == SI7->I7_CODIGO
			nMoeda 			:= Val(SI7->I7_MOEDA)
			If nMoeda < 1
				nMoeda := 1
			EndIf
			
			If ALLTRIM(STR(nMoeda))$cMoedas
				aSaldo[nMoeda] 	:= CalcSaldo(nMesAnt17,nMoeda)
			Endif

			/// VERIFICA SE O SALDO JA FOI TRANSPORTADO POR OUTRO ARQUIVO E ABATE O VALOR SE NECESSARIO
			If lProcSI3 .or. lProcSI4
				aSaldo[nMoeda] := Atu999Tmp(SI1->I1_CODIGO,"","",STR(nMoeda,2),aSaldo[nMoeda])
			EndIf

			dbSkip()
		EndDo	
		
		dbSelectArea("CT2")	
	
		If aSaldo[1] <> 0 .or. aSaldo[2] <> 0 .or. aSaldo[3] <> 0 .or. aSaldo[4] <> 0 .or. aSaldo[5] <> 0
			nLinha++
			If CTF_LOCK > 0					/// LIBERA O REGISTRO NO CTF COM A NUMERCAO DO DOC (DEPOIS DE GRAVAR O PRIMEIRO DOC)
				dbSelectArea("CTF")
				dbGoTo(CTF_LOCK)
				CtbDestrava(dData,cLote,cSubLote,cDoc,@CTF_LOCK)			
			Endif
			If nLinha == 1000 .or. nLinha == 1	//Se nLinha for igual a 999,implementa 1 no documento. 
				nLinha := 1
				Do While !ProxDoc(dData,cLote,@cSubLote,@cDoc,@CTF_LOCK)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso o N§ do Doc estourou, incrementa o lote         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cLote := strzero(Val(cLote)+1,6)
				Enddo
   		        If CTF_LOCK > 0                       
					dbSelectArea("CTF")
					MsGoTo(CTF_LOCK)
					If !Empty(CTF_LINHA)
						nLinha := VAL(CTF->CTF_LINHA)+1
					Endif
				Endif
			EndIf	
            dbSelectArea("CT2")
            
			cLinha	:= StrZero(nLinha,LEN(CT2->CT2_LINHA))  //3
                   
			If mv_par20 <> 1	/// Se não é conversão de c.custo contabil para extra.
				RecLock("CT2",.T.)
				Ct999SI2In(dData,cLote,cDoc,cLinha,cHist,cSubLote,SI1->I1_CODIGO,aSaldo,cMoedas)
				MsUnlock()
			Else				/// Se for conversão de c.custo contábil para c.custo extra.			
				cContaAtu 	:= Alltrim(SI1->I1_CODIGO)
				nLimCta 	:= Len(cContaAtu)-SI1->I1_NCUSTO
				cContaAtu 	:= Left(cContaAtu,nLimCta)
				cCustoAtu 	:= SI1->I1_CC
				
				RecLock("CT2",.T.)
				Ct999SI2In(dData,cLote,cDoc,cLinha,cHist,cSubLote,cContaAtu,aSaldo,cMoedas,cCustoAtu)
				MsUnlock()	
			EndIf
		Endif
	EndIf
	
	dbSelectArea("SI1")
	dbSetOrder(1)
	dbSkip()

EndDo

dbSelectArea("TRB999TMP")
dbCloseArea()
FErase(cArqTMP+OrdBagExt())

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999Prox³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CT2 -> Saldos Iniciais           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb999Prox(dData,cLote,cDoc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData    : Data do contabil atual (do Sigacon)             ³±±
±±³          ³ cLote    : Lote Contabil para Saldos Iniciais              ³±±
±±³          ³ cDoc     : Documento para Saldos Iniciais                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb999Prox(dData,cLote,cDoc)

Local aSaveArea := GetArea()

dbSelectArea("CT2")
dbSetOrder(1)
If dbSeek(xFilial()+Dtos(dData)+cLote+cDoc,.t.)
	cLote 	:= "IN" + Substr(cLote,1,4)
	cDoc	:= "IN" + Substr(cDoc,1,4)
EndIf	
					
RestArea(aSaveArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999SI2In³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 12.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravacao dos registros no CT2 -> Saldos Iniciais           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999SI2In(dData,cLote,cDoc,cLinha,cHist,cSubLote,cConta,  ³±±
±±³          ³            aSaldo,cMoedas)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dData    : Data do contabil atual (do Sigacon)             ³±±
±±³          ³ cLote    : Lote Contabil para Saldos Iniciais              ³±±
±±³          ³ cDoc     : Documento para Saldos Iniciais                  ³±±
±±³          ³ cLinha   : Linha para saldos iniciais                      ³±±
±±³          ³ cHist    : Historico padrao para saldos iniciais           ³±±
±±³          ³ cSubLote : Sublote para saldos iniciais                    ³±±
±±³          ³ cConta   : Conta para saldos iniciais                      ³±±
±±³          ³ aSaldo   : Matriz com valores nas 5 moedas                 ³±±
±±³          ³ cMoedas  : Em quais moedas deve ser gravado o lancamento.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct999SI2In(dData,cLote,cDoc,cLinha,cHist,cSubLote,cConta,aSaldo,cMoedas,cCusto,cItem)

Local aCt2		:= {}
Local cCriter 	:= ""
Local cConteudo := ""
Local cCont		:= ""
Local nCampo
Local nCont		:= 1
Local nX		:= 0 

DEFAULT cCusto := ""
DEFAULT cItem  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conversao Lancamentos - SI2 X CT2                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CT2_FILIAL	:= xFilial()
CT2_DATA	:= dData
CT2_LOTE	:= cLote
CT2_DOC		:= cDoc
CT2_LINHA	:= cLinha
CT2_HP		:= mv_par10
CT2_HIST	:= cHist
CT2_SBLOTE	:= cSubLote
If aSaldo[1] < 0
	CT2_DC		:= "1"				// Debito
	CT2_DEBITO	:= cConta
	CT2_CCD		:= cCusto
	CT2_ITEMD	:= cItem
ElseIf aSaldo[1] > 0
	CT2_DC		:= "2"				// Credito
	CT2_CREDIT  := cConta
	CT2_CCC		:= cCusto
	CT2_ITEMC	:= cItem
ElseIf aSaldo[1] == 0
	For nX := 2 to Len(aSaldo)
		If aSaldo[nX] != 0
			If aSaldo[nX] < 0
				CT2_DC		:= "1"				// Debito
				CT2_DEBITO	:= cConta
				CT2_CCD		:= cCusto
				CT2_ITEMD	:= cItem
			ElseIf aSaldo[nX] > 0
				CT2_DC		:= "2"				// Credito
				CT2_CREDIT  := cConta
				CT2_CCC		:= cCusto
				CT2_ITEMC	:= cItem
			Endif			
		    nX := Len(aSaldo)
		Endif
	Next nX
EndIf	

dbSelectArea("CT1")
dbSetOrder(1)
If CT2->CT2_DC == "1"     
	If MsSeek(xFilial()+CT2->CT2_DEBITO)	
		CT2->CT2_DCD := CT1->CT1_DC
	EndIf	
Else
	If MsSeek(xFilial()+CT2->CT2_CREDIT)	
		CT2->CT2_DCC := CT1->CT1_DC
	EndIF
EndIf	 

dbSelectArea("CT2")

cConteudo 	:= ""
cCriter		:= ""
For nCont := 1	to 5
	If ALLTRIM(Str(nCont))$cMoedas		//SE FIZER PARTE DAS MOEDAS EM QUE HAVIA SALDO
		cCont := StrZero(nCont,2)
		If aSaldo[nCont] != 0
			cConteudo += "1"
			If nCont > 1
				cCriter	+= &('CT1->CT1_CVD'+cCont)
			EndIf	
		Else
			cConteudo += "2"
			If nCont > 1
				cCriter	+= &('CT1->CT1_CVC'+cCont)
			EndIf	
		EndIf		
	Else
		If nCont == 1
			cConteudo += "1"
		Else
			cConteudo += "2"
			cCriter	+= "5"
		Endif
	Endif
Next nCont	

CT2_MOEDAS	:= cConteudo
CT2_MOEDLC	:= StrZero(mv_par04,2)
CT2_TPSALD	:= "1"							// Lancamento Real ou Pre-Lancamento
CT2_AGLUT	:= "3"							// Lancamento importado
CT2_MANUAL	:= "2"
CT2_ROTINA	:= "CTBA999"
CT2_SEQHIS 	:= "001"
CT2_SEQLAN  := StrZero(Val(cLinha),LEN(CT2->CT2_LINHA))  //3

// Grava 1o. registro referente à capa do lote
If FieldPos("CT2_VALOR") > 0
	If "1"$cMoedas
		CT2_VALOR	:= Abs(aSaldo[1])
	Else
		CT2_VALOR	:= 0
	Endif
Else
	CT2_VLR01	:= Abs(aSaldo[1])
	CT2_VLR02	:= Abs(aSaldo[2])
	CT2_VLR03	:= Abs(aSaldo[3])
	CT2_VLR04	:= Abs(aSaldo[4])
	CT2_VLR05	:= Abs(aSaldo[5])
	CT2_CRITER	:= cCriter
Endif

// Conversao de dados para base normalizada - Um Registro para cada moeda - Criado CT2_VALOR
For nCampo := 1 To FCount()
	Aadd(aCt2, FieldGet(nCampo))
Next
If FieldPos("CT2_VALOR") > 0
	For nCont := 2 To 5
		If aSaldo[nCont] != 0 .and. ALLTRIM(Str(nCont))$cMoedas
			RecLock("CT2", .T.)
			For nCampo := 1 To FCount()
				FieldPut(nCampo, aCt2[nCampo])
			Next
			CT2_MOEDLC	:= StrZero(nCont,2)  
			CT2_VALOR	:= Abs(aSaldo[nCont])
			CT2_CRCONV  := Subs(cCriter,nCont-1,1)
			MsUnLock()
		EndIf	
	Next nCont
EndIf	  

// Grava numero da ultima linha no arquivo de controle (CTF)			
dbSelectArea("CTF")                    
If MsSeek(xFilial("CTF")+Dtos(dData)+cLote+cSubLote+cDoc)
	RecLock("CTF")
Else
	RecLock("CTF",.T.)
	Replace CTF_FILIAL 	With xFilial()
	Replace CTF_LOTE	With cLote
	Replace CTF_SBLOTE	With cSubLote
	Replace CTF_DOC		With cDoc
	Replace CTF_DATA	With dData
EndIf		
Replace CTF_LINHA With CT2->CT2_LINHA
MsUnlock()                                 		

dbSelectArea("CT2")


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct999Dig  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 13.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do Digito Verificador da conta                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct999Dig(cConta)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cConta   : Conta para saldos iniciais                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CT999Dig(cConta)

Local aSaveArea	:= GetArea()
Local nResult	:=0
Local nSoma
Local nCont
Local nTam 		:= Len(Alltrim(cConta))
Local nDc

For nCont := nTam To 1 Step -1
	nSoma := Val(Substr(cConta,nCont,1)) * nTam
	nResult+=nSoma
	nTam--
Next nCont
nDC := MOD(nResult,11)

IF nDc > 9
	cDig := "0"
Else
	cDig := STR(nDc,1)
EndIF

RestArea(aSaveArea)

Return cDig
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA999   ºAutor  ³Marcos S. Lobo      º Data ³  06/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o arquivo temporario e indice para as chaves de        º±±
±±º          ³entidades e saldos ja gerados                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Cria999Tmp()

aCampos := { { "MOEDA"		, "C", 02			, 0 },;				// Moeda
			 { "CONTA"		, "C", Len(CriaVar("I1_CODIGO")), 0 },;  // Codigo da Conta
			 { "CUSTO"	    , "C", Len(CriaVar("I3_CUSTO")), 0 },;  // Codigo do C.Custo
			 { "ITEM"		, "C", Len(CriaVar("I4_ITEM")) , 0 },;  // Descricao da Conta		 
			 { "JALANSI4"	, "N", 17			, 2 },; 			// Saldo ja transportado do SI4
 		 	 { "JALANSI3"	, "N", 17			, 2 }}	 			// Saldo ja transportado do SI3

cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, "TRB999TMP", .F., .F. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqInd	:= CriaTrab(Nil, .F.)
IndRegua("TRB999TMP",cArqInd,"MOEDA+CONTA+CUSTO+ITEM")

Return(cArqTmp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA999   ºAutor  ³Marcos S. Lobo      º Data ³  06/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica o arquivo com as chaves ja geradas e abate o saldosº±±
±±º          ³ja transportados com outras entidades                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Atu999Tmp(cContaATU,cCustoATU,cItemATU,cMoeda,nSaldo)

Local lSI4
Local lSI3
Local lSI1
Local nTOTJaSI3     := 0		/// TOTAL JA LANCADO NO C.CUSTO+CONTA
Local nTOTJaSI4     := 0		/// TOTAL JA LANCADO NO C.CUSTO+CONTA+ITEM
Local aAreaOri		:= GetArea()
Local nPosTMP		:= TRB999TMP->(Recno())

DEFAULT cContaATU := ""
DEFAULT cCustoATU := ""
DEFAUlT cItemATU  := ""
DEFAULT cMoeda	  := "1"
DEFAULT nSaldo    := 0

lSI4	:= !Empty(cItemATU)
lSI3	:= !Empty(cCustoATU)
lSI1	:= !Empty(cContaATU)

If nSaldo <> 0						//// VERIFICA O ARQUIVO COM AS CHAVES E SALDOS JA GERADOS
	dbSelectArea("TRB999TMP")
	If !dbSeek(cMoeda+cContaATU+cCustoATU+cItemAtu,.F.)
		lLock := .T.
	Else
		lLock := .F.
	EndIf
	If lSI4
		If lLock
			RecLock("TRB999TMP",.T.)
			CONTA 		:= cContaATU
			CUSTO 		:= cCustoATU
			ITEM  		:= cItemATU
			MOEDA		:= cMoeda
		Else
			MsSeek(cMoeda+cContaATU+cCustoATU+cItemATU,.T.)	
			RecLock("TRB999TMP",.F.)		
		Endif
		JALANSI4	+= nSaldo
		TRB999TMP->(MsUnlock())
	ElseIf lSI3
		/// CALCULAR QUANTO DE SALDO JÁ FOI LANCADO PARA ESTE CENTRO DE CUSTO E CONTA
		dbSelectArea("TRB999TMP")
		dbSeek(cMoeda+cContaATU+cCustoATU,.T.)	
		While !Eof() .and. cMoeda == MOEDA .and. CONTA == cContaATU .and. CUSTO == cCustoATU
			nTOTJaSI4 += JALANSI4			
			nTOTJaSI3 += JALANSI3
			TRB999TMP->(dbSkip())
		EndDo
		
		nSaldo := nSaldo - nTOTJaSI4		/// ABATE DO NSALDO PARA RETORNAR
		//nSaldo := nSaldo - nTOTJaSI3
		
		If lLock
			RecLock("TRB999TMP",.T.)
			CONTA 		:= cContaATU
			CUSTO 		:= cCustoATU
			MOEDA		:= cMoeda
		Else
			MsSeek(cMoeda+cContaATU+cCustoATU,.T.)	
			RecLock("TRB999TMP",.F.)		
		Endif           
		JALANSI3	+= nSaldo			/// GRAVA O VALOR QUE SERA LANCADO NA COLUNA
		TRB999TMP->(MsUnlock())
	ElseIf lSI1       
		/// CALCULAR QUANTO DE SALDO JÁ FOI LANCADO PARA ESTE CENTRO DE CUSTO E CONTA
		dbSelectArea("TRB999TMP")
		dbSeek(cMoeda+cContaATU,.T.)	
		While !Eof() .and. cMoeda == MOEDA .and. CONTA == cContaATU
			nTOTJaSI4 += JALANSI4			
			nTOTJaSI3 += JALANSI3			
			TRB999TMP->(dbSkip())
		EndDo

		If nTotJaSI4 <> 0
			nSaldo := nSaldo - nTotJaSI4
		Endif
		nSaldo := nSaldo - nTOTJaSI3			
	EndIf
Endif

TRB999TMP->(dbGoTo(nPosTMP))
RestArea(aAreaOri)
                 
Return(nSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb999SM2 ³ Autor ³ Simone Mie Sato       ³ Data ³ 23.12.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte o cambio => SM2 => CTP                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb999SM2									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                        
Static Function Ctb999SM2()

Local aSaveArea	:= GetArea()
Local aTamVlr1	:= TAMSX3("M2_MOEDA1")
Local aTamVlr2	:= TAMSX3("M2_MOEDA2")
Local aTamVlr3	:= TAMSX3("M2_MOEDA3")
Local aTamVlr4	:= TAMSX3("M2_MOEDA4")
Local aTamVlr5	:= TAMSX3("M2_MOEDA5")

Local cQuery	:= ""
Local cAliasSM2	:= ""  

Local nCont		:= 0

#IFDEF TOP
	If TcSrvType() != "AS/400"                     		
		cAliasSM2:= "cAliasSM2"   			
		
		cQuery	:= "SELECT * "
		cQuery	+= "FROM " + RetSqlName("SM2") +" SM2 "
		cQuery 	+= "WHERE SM2.D_E_L_E_T_ = ' ' "
		cQuery	+= "ORDER BY M2_DATA "
		cQuery := ChangeQuery(cQuery)		   
		
		If ( Select ( cAliasSM2 ) <> 0 )
			dbSelectArea ( cAliasSM2 )
			dbCloseArea ()
		Endif

  		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSM2,.T.,.F.)

		TCSetField(cAliasSM2,"M2_DATA", "D",8,0)				  				
		TCSetField(cAliasSM2,"M2_MOEDA1", "N",aTamVlr1[1],aTamVlr1[2])	
		TCSetField(cAliasSM2,"M2_MOEDA2", "N",aTamVlr2[1],aTamVlr2[2])	
		TCSetField(cAliasSM2,"M2_MOEDA3", "N",aTamVlr3[1],aTamVlr3[2])	
		TCSetField(cAliasSM2,"M2_MOEDA4", "N",aTamVlr4[1],aTamVlr4[2])	
		TCSetField(cAliasSM2,"M2_MOEDA5", "N",aTamVlr5[1],aTamVlr5[2])	
		
		dbSelectArea(cAliasSM2)
		While !Eof()
			dbSelectArea("CTP")
			dbSetOrder(1)
			
            For nCont	:= 2 to 5
				If &("cAliasSM2->M2_MOEDA"+Str(nCont,1)) > 0             
	            	If !MsSeek(xFilial("CTP")+DTOS(cAliasSM2->M2_DATA)+StrZero(nCont,2))
		            	Reclock("CTP",.T.)	
		            	CTP->CTP_FILIAL	:= xFilial("CTP")
	            		CTP->CTP_DATA	:= cAliasSM2->M2_DATA
	            		CTP->CTP_MOEDA	:= StrZero(nCont,2)
	            		CTP->CTP_TAXA	:= &("cAliasSM2->M2_MOEDA"+Str(nCont,1))
						CTP->CTP_BLOQ	:= "2"            		            
	    			Else
		            	Reclock("CTP",.F.)	    			
	            		CTP->CTP_TAXA	:= &("cAliasSM2->M2_MOEDA"+Str(nCont,1))    			
	    			EndIf        
   					MsUnlock()    			
   				EndIf
            Next		
			dbSelectArea(cAliasSM2)		
			dbSkip()
		End	     

		dbCloseArea()
		dbSelectArea("SM2")	                     

		If ( Select ( cAliasSM2 ) <> 0 )
			dbSelectArea ( cAliasSM2 )
			dbCloseArea ()
		Endif			

	Else
#ENDIF
		dbSelectArea("SM2")		
		dbGotop()          
		dbSetOrder(1)
		While !Eof() 
			 For nCont	:= 2 to 5               
			 	dbSelectArea("CTP")
			 	dbSetOrder(1)

				If &("SM2->M2_MOEDA"+Str(nCont,1))	> 0		 	
	            	If !MsSeek(xFilial("CTP")+DTOS(SM2->M2_DATA)+StrZero(nCont,2))
		            	Reclock("CTP",.T.)	
	    	        	CTP->CTP_FILIAL	:= xFilial("CTP")
            			CTP->CTP_DATA	:= SM2->M2_DATA
            			CTP->CTP_MOEDA	:= StrZero(nCont,2)
            			CTP->CTP_TAXA	:= &("SM2->M2_MOEDA"+Str(nCont,1))
						CTP->CTP_BLOQ	:= "2"            		            
    				Else
	    	        	Reclock("CTP",.F.)	    			
            			CTP->CTP_TAXA	:= &("SM2->M2_MOEDA"+Str(nCont,1))    			
    				EndIf        
	   				MsUnlock()    			
	   			EndIf
            Next				   		
		    dbSelectArea("SM2")		
			dbSkip()
		End

#IFDEF TOP
	EndIf
#ENDIF

RestArea(aSaveArea)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³VerSubLote ºAutor  ³Eduardo Nunes       º Data ³  30/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Garantir que o sublote fique com o mesmo tamanho das tabelas º±±
±±º          ³do CTB. Como referencia para o tamanho, sera utilizado o     º±±
±±º          ³campo CT2_SBLOTE.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerSubLote()

Local nTamSBLote	:= GetSx3Cache( "CT2_SBLOTE" , "X3_TAMANHO" )
Local cSubLote		:= GetMv("MV_SUBLOTE")
Local nCont

For nCont := 1 to ( nTamSBLote - Len(cSubLote) )
	cSubLote += Space(01)
Next                   
       
Return Left(cSubLote,nTamSBLote)	//	Garantindo que nao retorne com um tamanho maior que o sublote do CTB  

