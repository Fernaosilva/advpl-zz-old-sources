#Include "FiveWin.ch"
#Include "Font.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXFA00   ºAutor  ³Almeida             º Data ³  28/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se pode ou nao gerar nota fiscal contra cupom        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXFA00() 
Local lRet   := .t.
Local nRec   := Recno()
Local aArea  := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKSF2520E := ExistBlock("KSF2520E")
Local aAreaSF2 := SF2->(GetArea())
Local cSer, cNF

Private _aProdSD2 := {}
Private _nVlrSD2  := 0

Public _nSomaPto   := 0		//variavel que contem os pontos da Fidelidade
Public _lApliFid   := .F.	//variavel que controla se ja foi dado o premio da Fidelidade
Public _nPtoUtil   := 0		//pontos Utilizados na Fidelidade
Public _cCodFid    := Space(6)		//Codigo da Fidelidade utilizada na venda

If cPaisloc = "BRA"
   DbSelectArea("SF2")  
   DbsetOrder(1)                // Cupom + Serie
   IF Dbseek(xFilial("SF2")+SUBSTR(SF2->F2_NFCUPOM,4,6)+SUBSTR(SF2->F2_NFCUPOM,1,3))
      RecLock("SF2",.F.)
      FIELD->F2_NFCUPOM := ""               
      MsUnlock()        
   Endif  
Endif

RestArea(aAreaSF2)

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
		
		//No cancelamento diminui os pontos do cliente
		_nSomaPto := _nSomaPto * (-1)
		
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

If lKSF2520E
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³o ponto de entrada de customizacoes de erp sera	³
   //³ executado. 												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   KSF2520E()
EndIf

Return(.T.)