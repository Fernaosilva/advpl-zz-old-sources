/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SF1100E  ºAutor  ³ Choite             º Data ³ 08/03/04    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ ANTES DE EXCLUIR O SF1                            (MATA103)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Excluir nota a fixar e titulo provisorio                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     
Template Function SF1100E()

LOCAL aAreaAtu 	:= GetArea()
Local aAreaSA2  := GetArea("SA2")
LOCAL aAreaSF1  := {}
LOCAL aAreaSD1  := {}
LOCAL aAreaSE2  := {}
LOCAL aAreaLEW  := {}
LOCAL aAreaLBT  := {}
Local cChaveSF1
Local aCabNFE  	  := {} 
Local aIteTempNFE := {}
Local aItens      := {}
Local aTitPag     := {}
Local cSerFix     := SuperGetMV("MV_FIXSER",.F.,'AFX')
Local nRecSF1     := 0
Local nSavNF      := 0
Local cTipo 	  := "PR"+Space(TamSx3("E2_TIPO")[1] - 2)
Local cForInss    := SuperGetMV("MV_FORINSS",.F.,Space(6))
Local nValorSE2   := 0
Local dDtaEmiSE2  := 0
Local nMoedaSE2   := 0
Local cPrefixo	  := IIf(Empty(SF1->F1_PREFIXO),&(SuperGetMV("MV_2DUPREF")),SF1->F1_PREFIXO)
Local cNatureza   := ''
Local cParcela	  := ''
Local lRet        := .T.      
Local cFornTr	  := " "
Local cLojaTr	  := " "
Local cSeek

// TRATAMENTO DE EXCLUSAO DE NOTA A FIXAR, QUANDO EXCLUI UMA NOTA NORMAL DE ENTRADA
IF HasTemplate("COL") .And. !l103Auto .And. (SF1->F1_TIPO == "N")
	nRecSF1 := SF1->(RecNo())
		
	BEGIN TRANSACTION    

	dbSelectArea("SF1")

	If Type("F1_FORNTR")<>"U" .And. Type("F1_LOJATR")<>"U"
		cFornTR  := SF1->F1_FORNTR
		cLojaTR  := SF1->F1_LOJATR
	EndIf

	dbSelectArea("SA2")
	aAreaSA2 := GetArea()
	dbsetorder(1)
	If dbSeek(xFilial("SA2")+cFornTR+cLojaTR) .And. !Empty(cFornTR)

	    cTipo 	     := MVNOTAFIS
	    cNatureza    := MaFisRet(,"NF_NATUREZA")
	    cParcela	 := StrZero(1,LEN(SE2->E2_PARCELA))
	    lRet         := .T.	    
		dbSelectArea("SE2")
		aAreaSE2 := GetArea()
		dbSetOrder(6)
		If dbSeek(cSeek:=xFilial("SE2")+SA2->A2_COD+SA2->A2_LOJA+cPrefixo+SF1->F1_DOC)
		    Do While !Eof() .And. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeek
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o titulo nao esta em bordero                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SE2->E2_NUMBOR)
					Help("",1,"FA050BORD")
					lRet := .F. 
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se titulo ja foi baixado total ou parcialmente			  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet .And. !Empty(SE2->E2_BAIXA)
					Help(" ",1,"FA050BAIXA")
					lRet := .F. 
				EndIf
				If lRet .And. SE2->E2_VALOR != SE2->E2_SALDO
					Help(" ",1,"BAIXAPARC")
					lRet := .F. 
				EndIf
				If lRet 
			        Reclock('SE2',.F.)
			        dbDelete()
			        MsUnLock()
			    EndIf	
		    	SE2->(dbSkip())
             EndDo 
               
             /*			                               
			AAdd(aTitPag,{"E2_FILIAL"	,SE2->E2_FILIAL 	,Nil})		    
			AAdd(aTitPag,{"E2_PREFIXO"	,SE2->E2_PREFIXO	,Nil})
			AAdd(aTitPag,{"E2_NUM"		,SE2->E2_NUM		,Nil})
			AAdd(aTitPag,{"E2_PARCELA"	,SE2->E2_PARCELA	,Nil})
			AAdd(aTitPag,{"E2_TIPO"		,SE2->E2_TIPO		,Nil})
			AAdd(aTitPag,{"E2_FORNECE"	,SE2->E2_FORNECE	,Nil})
			AAdd(aTitPag,{"E2_LOJA"		,SE2->E2_LOJA		,Nil})
			
			lMsHelpAuto := .T.
			lMsErroAuto := .F.
		
			//Chamada do FINA050 (Contas a Pagar)
	        MSExecAuto({| a,b,c,d,e,f,g| FINA050(a,b,c,d,e,f,g)} ,aTitPag, , 5) 
			If lMsErroAuto
				MostraErro()
				DisarmTransaction()
				Break
			EndIf    
*/				
		EndIf	
	EndIf
	RestArea(aAreaSA2)

	dbSelectArea("LKT")
	dbSetorder(1)
	
	While MsSeek(xFilial("LKT")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.F.)
		
		Reclock("LKT",.F.)
		LKT->LKT_DOC     := Space(Len(LKT->LKT_DOC))
		LKT->LKT_SERIE   := Space(Len(LKT->LKT_SERIE))	
		LKT->LKT_QKITPG  := 0				
		MsUnlock()
			
	EndDo
		
	// Exclui nota a Fixar
	cChaveSF1:= SF1->F1_DOC+cSerFix+SF1->F1_FORNECE+SF1->F1_LOJA
	dbSelectArea("SF1")
	aAreaSF1 := GetArea()
	dbSetOrder(1) 
	If dbSeek(xFilial("SF1")+cChaveSF1)
		AAdd(aCabNFE,{"F1_DOC"  	,SF1->F1_DOC		,Nil})
		AAdd(aCabNFE,{"F1_SERIE"	,SF1->F1_SERIE		,Nil})
		AAdd(aCabNFE,{"F1_EMISSAO"	,SF1->F1_EMISSAO	,Nil})
		AAdd(aCabNFE,{"F1_FORNECE"	,SF1->F1_FORNECE	,Nil})
		AAdd(aCabNFE,{"F1_LOJA"	  	,SF1->F1_LOJA		,Nil})
		AAdd(aCabNFE,{"F1_ESPECIE"	,SF1->F1_ESPECIE	,Nil})
		
		dbSelectArea("SD1")
		aAreaSD1 := GetArea()
		dbSetOrder(1) 
		dbSeek(xFilial("SD1")+cChaveSF1)
		While !Eof() .And. xFilial("SD1") == SD1->D1_FILIAL .And.;
			  (SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA == cChaveSF1)
			  
			aIteTempNFE := {}                                                      
			AAdd(aIteTempNFE,{"D1_DOC"		,SD1->D1_DOC		,Nil})				
			AAdd(aIteTempNFE,{"D1_SERIE"	,SD1->D1_SERIE		,Nil})
			AAdd(aIteTempNFE,{"D1_EMISSAO"	,SD1->D1_EMISSAO	,Nil})								
			AAdd(aIteTempNFE,{"D1_FORNECE"	,SD1->D1_FORNECE	,Nil})
			AAdd(aIteTempNFE,{"D1_LOJA"		,SD1->D1_LOJA		,Nil})				
			AAdd(aIteTempNFE,{"D1_ITEM"		,SD1->D1_ITEM		,Nil})
			AAdd(aIteTempNFE,{"D1_COD"		,SD1->D1_COD		,Nil})
			AAdd(aItens,aIteTempNFE)
			dbSkip()
		End
	  	FG_X3Ord("C",, aCabNFE)
	  	FG_X3Ord("I",, aItens) 			
			
		lMsHelpAuto := .T.
		lMsErroAuto := .F.

		//Chamada do MATA103 (Nota Fiscal de Entrada)
		MSExecAuto({|x,y,z| MATA103(x,y,z)},aCabNFE,aItens,5)
					
		If lMsErroAuto
			MostraErro()
			DisarmTransaction()
			Break
		EndIf

		// Retorna o ponteiro do arquivo SF1 para a nota selecionada pelo usuario		
		SF1->(dbGoTo(nRecSF1))
		
		// Exclui titulo provisorio a pagar na moeda do produto
		cTipo 	  := "PR"+Space(TamSx3("E2_TIPO")[1] - 2)
		dbSelectArea("SE2")
		aAreaSE2 := GetArea()
		dbSetOrder(1)
		dbSeek(xFilial("SE2")+cSerFix+SF1->F1_DOC+Space(TamSX3("E2_PARCELA")[1])+cTipo+SF1->F1_FORNECE+SF1->F1_LOJA)

		nValorSE2   := SE2->E2_VALOR
		dDtaEmiSE2  := SE2->E2_EMISSAO
		nMoedaSE2   := SE2->E2_MOEDA

		AAdd(aTitPag,{"E2_FILIAL"	,SE2->E2_FILIAL 	,Nil})		    
		AAdd(aTitPag,{"E2_PREFIXO"	,SE2->E2_PREFIXO	,Nil})
		AAdd(aTitPag,{"E2_NUM"		,SE2->E2_NUM		,Nil})
		AAdd(aTitPag,{"E2_PARCELA"	,SE2->E2_PARCELA	,Nil})
		AAdd(aTitPag,{"E2_TIPO"		,SE2->E2_TIPO		,Nil})
		AAdd(aTitPag,{"E2_FORNECE"	,SE2->E2_FORNECE	,Nil})
		AAdd(aTitPag,{"E2_LOJA"		,SE2->E2_LOJA		,Nil})
		
		lMsHelpAuto := .T.
		lMsErroAuto := .F.
	
		//Chamada do FINA050 (Contas a Pagar)
		MSExecAuto({|x,y,z| FINA050(x,y,z)},aTitPag,,5)
			
		If lMsErroAuto
			MostraErro()
			DisarmTransaction()
			Break
		EndIf

		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)
		RecLock("SA2",.F.)
		SA2->A2_SALDUP -=Round(NoRound(xMoeda(nValorSE2,nMoedaSE2,1,dDtaEmiSE2,3),3),2)
		SA2->A2_SALDUPM-=Round(NoRound(xMoeda(nValorSE2,nMoedaSE2,Val(GetMv("MV_MCUSTO")),dDtaEmiSE2,3),3),2)
		MsUnLock()
	EndIf    

	// Retorna o ponteiro do arquivo SF1 para a nota selecionada pelo usuario		    
	If SF1->(RecNo()) <> nRecSF1
		SF1->(dbGoTo(nRecSF1))
	EndIf

	// Exclui titulo de INSS                                        
	cForInss += Space(TamSX3("E2_FORNECE")[1] - Len(cForInss))+"00"
	dbSelectArea("SE2")
	dbSetOrder(6) 
	If dbSeek(xFilial("SE2")+cForInss+SF1->F1_PREFIXO+SF1->F1_DUPL)
		While !Eof() .AND. xFilial("SE2")==SE2->E2_FILIAL .AND.;
		      ((cForInss+SF1->F1_PREFIXO+SF1->F1_DUPL) == (E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM))

			If SE2->E2_SALDO == SE2->E2_VALOR
				RecLock("SE2",.F.)
				DbDelete()
				MsUnlock()
			EndIf
			DbSkip()
		End
	EndIf
			
	dbSelectArea("LEW")  
	aAreaLEW := GetArea()
	dbSetorder(1)
	dbSeek(xFilial("LEW")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.F.)
	While !Eof() .And. (LEW->LEW_Filial == xFilial("LEW"))  .And.;
		  ((LEW->LEW_DOC     == SF1->F1_DOC)     .And.;
	  	   (LEW->LEW_SERIE   == SF1->F1_SERIE)   .And.;
		   (LEW->LEW_FORNECE == SF1->F1_FORNECE) .And.;
		   (LEW->LEW_LOJA    == SF1->F1_LOJA))
			
		dbSelectArea("LBT")
		If Empty(aAreaLBT)
			aAreaLBT := GetArea()
		EndIf
		dbSetorder(6)
		If dbSeek(xFilial("LBT")+LEW->LEW_ROMANE)
			If (Alltrim(LBT->LBT_PRODUT) == Alltrim(LEW->LEW_PRODUT)) .And. !Empty(LBT->LBT_DESCAR) //Eh Semente 
				Reclock("LBT",.F.)
				LBT->LBT_NFESEM :=" "
				MsUnlock()
			Else
				Reclock("LBT",.F.)
				LBT->LBT_NFEDES :=" "
				MsUnlock()
			Endif
		Endif
			
		dbSelectArea("LEW")
		Reclock("LEW",.F.)
		dbDelete()
		MsUnlock()
		dbSkip()
	End

	END TRANSACTION    

	// Restaura as area original do arquivo LEW                           
	If !Empty(aAreaLEW)
		RestArea(aAreaLEW)
	EndIf
	
	// Restaura as area original do arquivo LBT
	If !Empty(aAreaLBT)
		RestArea(aAreaLBT)
	EndIf
	
	// Restaura a area original do arquivo SF1
	If !Empty(aAreaSF1)
		RestArea(aAreaSF1)
	EndIf
	
	// Restaura a area original do arquivo SD1
	If !Empty(aAreaSD1)
		RestArea(aAreaSD1)
	EndIf
	      
	// Restaura a area original do arquivo SE2
	If !Empty(aAreaSE2)
		RestArea(aAreaSE2)
	EndIf 
	
	// Restaura a area original do arquivo SA2
	RestArea(aAreaSA2)
	
	// Restaura area original
	RestArea(aAreaAtu) 
	
EndIf

RETURN