#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXF990  ºAutor  ³Ronaldo Ricardo     º Data ³  29/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos a gravacao do SF2						  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK 			                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF990()

Local aArea       := GetArea()
Local dDataDef    := ddatabase
Local dDia
Local nCarencia   := 0
Local aAreaSF2    := {}
Local aAreaSD2    := {}
Local aAreaSE1    := {}
Local aEnvelopes  := {}, lExist := .F., nX, nA
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKSF2460I := ExistBlock("KSF2460I")
Local lIntegra := GetMV("MV_INTLJFT") // Verifica se deve sincronizar
Local cSer, cNF

Private _aProdSD2 := {}
Private _nVlrSD2  := 0

Public _nSomaPto   := 0		//variavel que contem os pontos da Fidelidade
Public _lApliFid   := .F.	//variavel que controla se ja foi dado o premio da Fidelidade
Public _nPtoUtil   := 0		//pontos Utilizados na Fidelidade
Public _cCodFid    := Space(6)		//Codigo da Fidelidade utilizada na venda

aAreaSF2 := SF2->(GetArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a condicao de pagto e Conta Corrente, se for atualiza o  	 ³
//³vencimento do titulo a receber com base nos dias fixo e dias prazo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE4->E4_CORRENT == "S"

   // Altera vencimento dos clientes com condicao de pagto Conta Corrente
   nCarencia := Val(Left(SE4->E4_COND,2))
   
   Do Case
      Case Val(SA1->A1_DIAFIXO) # 0 .Or. Val(SA1->A1_DIAFIX2) # 0
         dDataDef := CalcDiaFix(nCarencia)
      Case Val(SA1->A1_DIASPRA) # 0  
         dDataDef := KEXA650(dDataBase)
   Endcase
                 
   aAreaSE1 := SE1->(GetArea())   
   
   DbSelectArea("SE1")   
   SE1->(DbSetOrder(2))  // Garante o posicionamento do SE1  
   If SE1->(DbSeek(xFilial("SE1")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC))  
	   RecLock("SE1",.F.)
	   SE1->E1_VENCTO  := dDataDef
	   SE1->E1_VENCREA := DataValida(dDataDef,.T.)
	   SE1->E1_VENCORI := dDataDef
	   SE1->E1_CORRENT := "S"
	   MsUnlock()
   Endif   
	                   
   SE1->(RestArea(aAreaSE1))
Endif

RestArea(aAreaSF2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se sincroniza Envelope com pedido de vendas e se o cliente e 	 ³
//³faturamento em batch.																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (lIntegra .and. SA1->A1_FATBAT == "S")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula a comissao durante a Venda Rapida ou Balcao se o parametro COMIKOD  = .T.	  ³
	//³Para tanto o SF2 deve estar ponteirado                                 				     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF GETMV("MV_COMIKOD")
		KxCalcComis()
	Endif
EndIf

//Se for o cliente padrao ou o cliente nao participe da Fidelidade sai da rotina
If !(SA1->A1_COD == SUBSTR(AllTrim(GetMv("MV_ORCLIPD")),1,6)) .And. SA1->A1_PARTIFI == "1"
	aAreaSD2 := SD2->(GetArea())
	DbSelectArea("SD2")
	DbSetOrder(3)
	If DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)
		
		While !SD2->(Eof()) .And. SD2->D2_FILIAL == SF2->F2_FILIAL .And. SD2->D2_DOC == SF2->F2_DOC .And. ;
			SD2->D2_SERIE == SF2->F2_SERIE .And. SD2->D2_CLIENTE == SF2->F2_CLIENTE .And. ;
			SD2->D2_LOJA  == SF2->F2_LOJA
			
			cSer := SD2->D2_SERIE
			cNF  := SD2->D2_DOC
			
			AADD(_aProdSD2,{SD2->D2_COD,SD2->D2_QUANT,SD2->D2_TOTAL})
			
			_nVlrSD2 := _nVlrSD2 + SD2->D2_TOTAL
			
			DbSelectArea("SD2")
			DbSkip()
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o programa de Fidelidade	  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aFidel := KEXA940(.F.)
		/*  Estrutura da matriz da Fidelidade
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³[1][pos1] -> utilizou premiacao (S/N) 	 										³
		³[1][pos2] -> tipo : P - percentual, V - valor, B - brinde 					³
		³[1][pos3] -> perc. de desconto, valor de desconto, cod. do brinde 		³
		³[1][pos4] -> quantidade do brinde 													³
		³[1][pos5] -> pontos desta premiacao 												³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		
		//Atualiza dados da Fidelidade
		AtuFide(cSer,cNF)
		
		//zera variaveis publicas
		_nSomaPto   := 0		//variavel que contem os pontos da Fidelidade
		_lApliFid   := .F.	//variavel que controla se ja foi dado o premio da Fidelidade
		_nPtoUtil   := 0		//pontos Utilizados na Fidelidade
		_cCodFid		:= Space(6)
		
	EndIf
	
	RestArea(aAreaSD2)
	
EndIf

RestArea(aArea)

If lKSF2460I
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   KSF2460I()
EndIf

Return