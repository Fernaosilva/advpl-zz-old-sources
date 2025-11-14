#INCLUDE "PROTHEUS.CH"  
#INCLUDE "SM3M340.CH"     
#INCLUDE "SDIC.CH"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MaAtuSB6  ³ Autor ³ Adalton Martins Gomes ³ Data ³10.10.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de atualizacao do Poder de Terceiros                  ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpA1 := MaAtuSB6(ExpC1,ExpN1,ExpL1)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela de origem                             ³±±
±±³          ³ExpN1: Codigo do Evento da Rotina                            ³±±
±±³          ³       [1] Implantacao de um item do documento de entrada    ³±±
±±³          ³       [2] Estorno de um item do documento de entrada        ³±±
±±³          ³       [3] Implantacao de um item do documento de saida      ³±±
±±³          ³       [4] Estorno de um item do documento de saida          ³±±
±±³          ³ExpL1: Indica se a chamada ocorre por refaz SB6              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: array com valores dos custos 	                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo atualizar o saldo de poder de  ³±±
±±³          ³terceiros e em terceiros conforme os parametros da rotina    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaAtuSB6(cAlias,nEvento,lRefaz)
Local aArea     := GetArea()
Local aAreaSD2  := SD2->(GetArea())
Local aAreaSD1  := {}
Local aSb6      := {}
Local aStruSB6  := {}
Local aCustoSB6 := {0,0,0,0,0}
Local cAliasSB6 := "SB6"
Local cEstoque  := ""
Local nX        := 0
Local nQtdSB6   := 0
Local nSldSB6   := 0
Local nRegSB6   := 0
Local nAuxReg   := 0
Local nQtdSB6Ori:= 0
Local cLocalSB2 := ""
Local nSaldo    := 0
/*#IFDEF TOP
	Local cQuery    := ""
#ENDIF*/

Default lRefaz := .F.

Do Case
	//Inclusão Nota Fiscal de Entrada
	Case nEvento == 1
	
		dbSelectArea("SD1")
		dbSetOrder(1)
		DbGoTop()
		dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO, .T.)
		/*ApplyFilter("D1_FILIAL == '" + xFilial('SD1') + "' .and. D1_DOC == '" + SF1->F1_DOC +;
					 "' .and. D1_PESSOA == '" + SF1->F1_PESSOA + "' .and. D1_TIPO == '" + SF1->F1_TIPO +;
					 "' .and. D1_SERIE == '" + SF1->F1_SERIE + "'")*/
		While ( !EoF() .And. SD1->D1_FILIAL == xFilial("SD1") .And. ;
							 SD1->D1_DOC == SF1->F1_DOC .And. ;
							 SD1->D1_SERIE == SF1->F1_SERIE .And. ;
							 SD1->D1_PESSOA == SF1->F1_PESSOA .And. ;
							 SD1->D1_TIPO == SF1->F1_TIPO )
			aAreaSD1 := SD1->(GetArea())
			dbSelectArea("SF4")
			dbSetOrder(1)
			If xFilial("SF4")+(cAlias)->D1_TES <> SF4->F4_FILIAL+SF4->F4_COD
				MsSeek(xFilial("SF4")+(cAlias)->D1_TES)
			EndIf
			cLocalSB2 := (cAlias)->D1_LOCAL
			Do Case
				Case SF4->F4_PODER3 == "R"
					RecLock("SB6",.T.)
					SB6->B6_FILIAL  := xFilial("SB6")
					SB6->B6_CLIFOR  := (cAlias)->D1_PESSOA   //ALTERADO D1_PESSOA -> D1_PESSOA
					SB6->B6_PRODUTO	:= (cAlias)->D1_CODPROD  //COD->CODPRO
					SB6->B6_LOCAL	:= (cAlias)->D1_LOCAL
					SB6->B6_PRUNIT 	:= (cAlias)->D1_PRCUNI   //D1_VUNIT->D1_PRCUNI
					SB6->B6_TIPO	:= IIf(SF4->F4_PODER3=="R","D","E")
					SB6->B6_DOC 	:= (cAlias)->D1_DOC
					SB6->B6_SERIE	:= (cAlias)->D1_SERIE
					SB6->B6_EMISSAO	:= (cAlias)->D1_EMISSAO
					SB6->B6_DTDIGIT	:= (cAlias)->D1_DTDIGIT
					SB6->B6_TES     := (cAlias)->D1_TES
					SB6->B6_QUANT	:= (cAlias)->D1_QUANT
					SB6->B6_UM		:= (cAlias)->D1_CODUM     //D1_UM->D1_CODUM
					SB6->B6_PODER3 	:= SF4->F4_PODER3
					SB6->B6_TPCF    := IIf((cAlias)->D1_TIPO$"24","C","F")
					SB6->B6_IDENT	:= (cAlias)->D1_NUMSEQ
					SB6->B6_SALDO	:= SB6->B6_QUANT
					SB6->B6_LOTE	:= (cAlias)->D1_LOTE
					SB6->B6_DTVALID	:= (cAlias)->D1_DTVALID
					SB6->B6_DTFABRI	:= (cAlias)->D1_DTFABRI
					If (cAlias)->D1_TIPO$"2" .And. SB6->(FieldPos("B6_IDENTB6"))>0
						If (cAlias)->D1_IDENTB6 <> SB6->B6_IDENT
							SB6->B6_IDENTB6 := (cAlias)->D1_IDENTB6
						EndIf
						If Empty(SB6->B6_IDENTB6)
							nAuxReg := (cAlias)->(RecNo())
							dbSelectArea("SD1")
							dbSetOrder(10)
							If MsSeek(xFilial("SD1")+(cAlias)->D1_NFORI+(cAlias)->D1_SERIORI+(cAlias)->D1_PESSOA +(cAlias)->D1_CODPROD+(cAlias)+(cAlias)->D1_ITEMORI)
								SB6->B6_IDENTB6 := (cAlias)->D1_IDENTB6
							EndIf
							(cAlias)->(MsGoto(nAuxReg))
						EndIf
					EndIf
					SB6->B6_ESTOQUE := SF4->F4_ESTOQUE
					cEstoque := SB6->B6_ESTOQUE
					If cEstoque == "1"
						SB6->B6_CUSTO1 := (cAlias)->D1_CUSTO1
						SB6->B6_CUSTO2 := (cAlias)->D1_CUSTO2
						SB6->B6_CUSTO3 := (cAlias)->D1_CUSTO3
						SB6->B6_CUSTO4 := (cAlias)->D1_CUSTO4
						SB6->B6_CUSTO5 := (cAlias)->D1_CUSTO5
					EndIf
					aCustoSB6 := {SB6->B6_CUSTO1,;
					SB6->B6_CUSTO2,;
					SB6->B6_CUSTO3,;
					SB6->B6_CUSTO4,;
					SB6->B6_CUSTO5}
					SB6->(MsUnLock())
				Case SF4->F4_PODER3 == "D"
					
					aStruSB6  := SB6->(dbStruct())
					
					dbSelectArea("SB6")
					dbSetOrder(3)
					MsSeek(xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"R")
					nSldSB6  := (cAlias)->D1_QUANT
				
					While !Eof() .And. 	xFilial("SB6") == (cAliasSB6)->B6_FILIAL .And.;
						(cAliasSB6)->B6_IDENT == (cAlias)->D1_IDENTB6 .And.;
						(cAliasSB6)->B6_PRODUTO == (cAlias)->D1_CODPROD .And.;
						nSldSB6 > 0
						If (cAliasSB6)->B6_SALDO > 0 .And. (cAliasSB6)->B6_PODER3 == "R"
							cLocalSB2 := (cAliasSB6)->B6_LOCAL
							nQtdSB6Ori:=(cAliasSB6)->B6_QUANT
							nQtdSB6  := Min((cAliasSB6)->B6_SALDO,nSldSB6)
							nSldSB6  -= nQtdSB6
							nRegSB6 := SB6->(RecNo())
							RecLock("SB6",.F.)
							aSB6 := {}
							For nX := 1 To Len(aStruSB6)
								aadd(aSB6,FieldGet(FieldPos(aStruSB6[nX][1])))
							Next nX
							SB6->B6_SALDO  -= nQtdSB6
							SB6->B6_UENT   := (cAlias)->D1_DTDIGIT
							SB6->B6_ATEND  := IIf(SB6->B6_SALDO<=0,"S","")
							cEstoque       := SB6->B6_ESTOQUE
							
							RecLock("SB6",.T.)
							For nX := 1 To Len(aStruSB6)
								FieldPut(nX,aSB6[nX])
							Next nX
							SB6->B6_CLIFOR  := (cAlias)->D1_PESSOA
							SB6->B6_LOCAL   := (cAlias)->D1_LOCAL
							SB6->B6_SERIE   := (cAlias)->D1_SERIE
							SB6->B6_DOC     := (cAlias)->D1_DOC
							SB6->B6_TES     := (cAlias)->D1_TES
							SB6->B6_DTDIGIT := (cAlias)->D1_DTDIGIT
							SB6->B6_EMISSAO := (cAlias)->D1_EMISSAO
							SB6->B6_PODER3 	:= IIF(SB6->B6_PODER3=="R","D","R")
							SB6->B6_QUANT   := nQtdSB6
							SB6->B6_UENT    := (cAlias)->D1_DTDIGIT
							SB6->B6_CUSTO1*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO2*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO3*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO4*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO5*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSFF1*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSFF2*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSFF3*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSFF4*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSFF5*= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_SALDO   := 0
							SB6->B6_QULIB   := 0   
							SB6->B6_LOTE := (cAlias)->D1_LOTE
							SB6->B6_DTVALID := (cAlias)->D1_DTVALID
							SB6->B6_DTFABRI := (cAlias)->D1_DTFABRI
							aCustoSB6 := {SB6->B6_CUSTO1,;
							SB6->B6_CUSTO2,;
							SB6->B6_CUSTO3,;
							SB6->B6_CUSTO4,;
							SB6->B6_CUSTO5}
							SB6->(MsUnLock())
							SB6->(MsGoto(nRegSB6))
							SB6->(MsUnLock())
						EndIf
						dbSelectArea(cAliasSB6)
						dbSkip()
					EndDo
			EndCase
			dbSelectArea("SB2")
			dbSetOrder(1)
			If xFilial("SB2")+(cAlias)->D1_CODPROD+cLocalSB2+(cAlias)->D1_LOTE <> SB2->B2_FILIAL+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE
				If !MsSeek(xFilial("SB2")+(cAlias)->D1_CODPROD+cLocalSB2+(cAlias)->D1_LOTE)
					CriaSb2((cAlias)->D1_CODPROD,cLocalSB2,(cAlias)->D1_LOTE)
				EndIf
			EndIf
			RecLock("SB2")
			If ( SF4->F4_PODER3 $ "DR" )
				If ( SF4->F4_PODER3 == "D" )
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER -= (cAlias)->D1_QUANT
					Else
						SB2->B2_QNPT -= (cAlias)->D1_QUANT
					EndIf
				Else
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER += (cAlias)->D1_QUANT
					Else
						SB2->B2_QTNP += (cAlias)->D1_QUANT
					EndIf
				EndIf
			EndIf
			
			SB2->(MsUnLock())
			If cAlias=="SD1" .And. SF4->F4_PODER3=="R"
				RecLock("SD1")
				SD1->D1_IDENTB6 := SD1->D1_NUMSEQ
				If lRefaz
					MsUnlock()
				EndIf
			EndIf
			If !EMPTY(aAreaSD1)
				RestArea(aAreaSD1)
				aAreaSD1 := {}
			Else
				dbSelectArea("SD1")
			EndIf
			dbSkip()
		EndDo
		DbClearFilter()
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
	//Cancelamento/Exclusão Nota Fiscal de Entrada		
	Case nEvento == 2

		dbSelectArea("SD1")
		dbSetOrder(1)
		dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)
		
		While ( !EoF() .And. SD1->D1_FILIAL == xFilial("SD1") .And. ;
							 SD1->D1_DOC == SF1->F1_DOC .And. ;
							 SD1->D1_SERIE == SF1->F1_SERIE .And. ;
							 SD1->D1_PESSOA == SF1->F1_PESSOA .And. ;
							 SD1->D1_TIPO == SF1->F1_TIPO )
			cLocalSB2 := (cAlias)->D1_LOCAL
			
			dbSelectArea("SF4")
			dbSetOrder(1)
			If xFilial("SF4")+(cAlias)->D1_TES <> SF4->F4_FILIAL+SF4->F4_COD .And. (cAlias)->D1_TES<="500"
				MsSeek(xFilial("SF4")+(cAlias)->D1_TES)
			EndIf
			
			dbSelectArea("SB2")
			dbSetOrder(1)
			If xFilial("SB2")+(cAlias)->D1_CODPROD+(cAlias)->D1_LOCAL+(cAlias)->D1_LOTE <> SB2->B2_FILIAL+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE
				If !MsSeek(xFilial("SB2")+(cAlias)->D1_CODPROD+(cAlias)->D1_LOCAL+(cAlias)->D1_LOTE)
					CriaSb2((cAlias)->D1_CODPROD,(cAlias)->D1_LOCAL,(cAlias)->D1_LOTE)
				EndIf
			EndIf
			
			//Daniel m
			If SF4->F4_PODER3 == "R"
				dbSelectArea("SB6")
				dbSetOrder(3)
				If MsSeek(xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"R")
					nSaldo:= 0
					// É necessário fazer o while para localizar o movimento correto no SB6.
					While !Eof() .And.;
						 xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"R" == xFilial("SB6")+SB6->B6_IDENT+SB6->B6_PRODUTO+"R";
						 .And. nSaldo == 0						 
						If	SB6->B6_DOC == SD1->D1_DOC .And. SB6->B6_SERIE == SD1->D1_SERIE													
							nSaldo := SB6->B6_QUANT	
							RecLock("SB6",.F.)
							dbDelete()
							MsUnlock()
							Exit			
						EndIf
						
						DbSkip()
					EndDo
								
					If MsSeek(xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"D")
						RecLock("SB6",.F.)
						SB6->B6_SALDO += nSaldo
						MsUnlock()
					EndIf					
				EndIf
			ElseIf SF4->F4_PODER3 == "D"
				dbSelectArea("SB6")
				dbSetOrder(3)
				If MsSeek(xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"D")
					nSaldo:= 0
					// É necessário fazer o while para localizar o movimento correto no SB6.
					While !Eof() .And.;
						 xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"D" == xFilial("SB6")+SB6->B6_IDENT+SB6->B6_PRODUTO+"D";
						 .And. nSaldo == 0						 
						If	SB6->B6_DOC == SD1->D1_DOC .And. SB6->B6_SERIE == SD1->D1_SERIE													
							nSaldo := SB6->B6_QUANT
							RecLock("SB6",.F.)
							dbDelete()
							MsUnlock()	
							Exit			
						EndIf
						
						DbSkip()
					EndDo	
					
					If MsSeek(xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"R")
						RecLock("SB6",.F.)
						SB6->B6_SALDO += nSaldo
						MsUnlock()
					EndIf					
				EndIf
			EndIf
	
			If ( SF4->F4_PODER3 $ "DR" )
				If ( SF4->F4_PODER3 == "D" )
					dbSelectArea("SB6")
					dbSetOrder(3)
					If MsSeek(xFilial("SB6")+(cAlias)->D1_IDENTB6+(cAlias)->D1_CODPROD+"R")
						cLocalSB2 := SB6->B6_LOCAL
					Endif
					
					dbSelectArea("SB2")
					dbSetOrder(1)
					If MsSeek(xFilial("SB2")+(cAlias)->D1_CODPROD+cLocalSB2+(cAlias)->D1_LOTE)
						
						RecLock("SB2")
						If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
							SB2->B2_QTER += (cAlias)->D1_QUANT
						Else
							SB2->B2_QNPT += (cAlias)->D1_QUANT
						EndIf
					Endif
					
				Else
					
					RecLock("SB2")
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER -= (cAlias)->D1_QUANT
					Else
						SB2->B2_QTNP -= (cAlias)->D1_QUANT
					EndIf
				EndIf
			EndIf
			SB2->(MsUnLock())
			
			dbSelectArea("SD1")
			dbSkip()
		EndDo
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
	//Inclusão Nota Fiscal de Saída			
	Case nEvento == 3
	
		dbSelectArea("SD2")
		dbSetOrder(1)
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO)
		
		While ( !EoF() .And. SD2->D2_FILIAL == xFilial("SD2") .And. ;
							 SD2->D2_DOC == SF2->F2_DOC .And. ;
							 SD2->D2_SERIE == SF2->F2_SERIE .And. ;
							 SD2->D2_PESSOA == SF2->F2_PESSOA .And. ;
							 SD2->D2_TIPO == SF2->F2_TIPO )
		
			dbSelectArea("SF4")
			dbSetOrder(1)
			If xFilial("SF4")+(cAlias)->D2_TES <> SF4->F4_FILIAL+SF4->F4_COD
				MsSeek(xFilial("SF4")+(cAlias)->D2_TES)
			EndIf
			
			cLocalSB2 := (cAlias)->D2_LOCAL
			
			Do Case
				Case SF4->F4_PODER3 == "R"
					RecLock("SB6",.T.)
					SB6->B6_FILIAL  := xFilial("SB6")
					SB6->B6_CLIFOR  := (cAlias)->D2_PESSOA
					SB6->B6_PRODUTO	:= (cAlias)->D2_CODPROD
					SB6->B6_LOCAL	:= (cAlias)->D2_LOCAL
					SB6->B6_PRUNIT 	:= (cAlias)->D2_PRCUNI
					SB6->B6_TIPO	:= IIf(SF4->F4_PODER3=="R","E","D")
					SB6->B6_DOC 	:= (cAlias)->D2_DOC
					SB6->B6_SERIE	:= (cAlias)->D2_SERIE
					SB6->B6_EMISSAO	:= (cAlias)->D2_EMISSAO
					SB6->B6_DTDIGIT	:= (cAlias)->D2_EMISSAO
					SB6->B6_TES     := (cAlias)->D2_TES
					SB6->B6_QUANT	:= (cAlias)->D2_QUANT
					SB6->B6_UM		:= (cAlias)->D2_CODUM
					SB6->B6_PODER3 	:= SF4->F4_PODER3
					SB6->B6_TPCF    := IIf((cAlias)->D2_TIPO$"24","F","C")
					SB6->B6_IDENT	:= (cAlias)->D2_NUMSEQ
					SB6->B6_SALDO	:= SB6->B6_QUANT
					SB6->B6_LOTE	:= (cAlias)->D2_LOTE
					SB6->B6_DTVALID	:= (cAlias)->D2_DTVALID
					SB6->B6_DTFABRI	:= (cAlias)->D2_DTFABRI

					If (cAlias)->D2_TIPO$"CIP" .And. SB6->(FieldPos("B6_IDENTB6"))>0
						If (cAlias)->D2_IDENTB6 <> SB6->B6_IDENT
							SB6->B6_IDENTB6 := (cAlias)->D2_IDENTB6
						EndIf
						If Empty(SB6->B6_IDENTB6)
							nAuxReg := (cAlias)->(RecNo())
							dbSelectArea("SD2")
							dbSetOrder(2)
							If MsSeek(xFilial("SD2")+(cAlias)->D2_CODPROD+(cAlias)->D2_NFORI+(cAlias)->D2_SERIORI+(cAlias)->D2_PESSOA+(cAlias)->D2_ITEMORI)
								SB6->B6_IDENTB6 := SD2->D2_IDENTB6
							EndIf
							(cAlias)->(MsGoto(nAuxReg))
						EndIf
					EndIf
					SB6->B6_ESTOQUE := SF4->F4_ESTOQUE
					cEstoque := SB6->B6_ESTOQUE
					If cEstoque == "1"
						SB6->B6_CUSTO1 := (cAlias)->D2_CUSTO1
						SB6->B6_CUSTO2 := (cAlias)->D2_CUSTO2
						SB6->B6_CUSTO3 := (cAlias)->D2_CUSTO3
						SB6->B6_CUSTO4 := (cAlias)->D2_CUSTO4
						SB6->B6_CUSTO5 := (cAlias)->D2_CUSTO5
					EndIf
					aCustoSB6 := {SB6->B6_CUSTO1,;
					SB6->B6_CUSTO2,;
					SB6->B6_CUSTO3,;
					SB6->B6_CUSTO4,;
					SB6->B6_CUSTO5}
					SB6->(MsUnLock())
				Case SF4->F4_PODER3 == "D"
					
					aStruSB6  := SB6->(dbStruct())
					
					dbSelectArea("SB6")
					dbSetOrder(3)
					MsSeek(xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"R")
					nSldSB6  := (cAlias)->D2_QUANT
					While !Eof() .And. 	xFilial("SB6") == (cAliasSB6)->B6_FILIAL .And.;
						(cAliasSB6)->B6_IDENT == (cAlias)->D2_IDENTB6 .And.;
						(cAliasSB6)->B6_PRODUTO == (cAlias)->D2_CODPROD .And.;
						nSldSB6 > 0
						If (cAliasSB6)->B6_SALDO > 0 .And. (cAliasSB6)->B6_PODER3 == "R"
							nQtdSB6Ori:=(cAliasSB6)->B6_QUANT
							nQtdSB6  := Min((cAliasSB6)->B6_SALDO,nSldSB6)
							nSldSB6  -= nQtdSB6
							nRegSB6 := SB6->(RecNo())
							RecLock("SB6",.F.)
							If SB6->B6_QULIB > 0
								SB6->B6_QULIB -= nQtdSB6
							EndIf
							SB6->B6_SALDO  -= nQtdSB6
							SB6->B6_ATEND  := IIf(SB6->B6_SALDO<=0,"S","")
							cEstoque       := SB6->B6_ESTOQUE
							
							aSB6 := {}
							For nX := 1 To Len(aStruSB6)
								aadd(aSB6,FieldGet(FieldPos(aStruSB6[nX][1])))
							Next nX
							RecLock("SB6",.T.)
							For nX := 1 To Len(aStruSB6)
								FieldPut(nX,aSB6[nX])
							Next nX
							SB6->B6_CLIFOR  := (cAlias)->D2_PESSOA
							SB6->B6_SERIE   := (cAlias)->D2_SERIE
							SB6->B6_DOC     := (cAlias)->D2_DOC
							SB6->B6_TES     := (cAlias)->D2_TES
							SB6->B6_DTDIGIT := (cAlias)->D2_DTDIGIT
							SB6->B6_EMISSAO	:= (cAlias)->D2_EMISSAO
							SB6->B6_PODER3 	:= IIF(SB6->B6_PODER3=="R","D","R")
							SB6->B6_QUANT   := nQtdSB6
							SB6->B6_UENT    := (cAlias)->D2_EMISSAO
							SB6->B6_CUSTO1  *= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO2  *= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO3  *= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO4  *= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_CUSTO5  *= (nQtdSB6/nQtdSB6Ori)
							SB6->B6_SALDO   := 0
							SB6->B6_ATEND   := ""
							SB6->B6_QULIB   := 0        
							SB6->B6_LOTE	:= (cAlias)->D2_LOTE
							SB6->B6_DTVALID	:= (cAlias)->D2_DTVALID
							SB6->B6_DTFABRI	:= (cAlias)->D2_DTFABRI
							aCustoSB6 := {SB6->B6_CUSTO1,;
							SB6->B6_CUSTO2,;
							SB6->B6_CUSTO3,;
							SB6->B6_CUSTO4,;
							SB6->B6_CUSTO5}
							SB6->(MsUnLock())
							SB6->(MsGoto(nRegSB6))
							SB6->(MsUnLock())
						EndIf
						dbSelectArea(cAliasSB6)
						dbSkip()
					EndDo
			EndCase
			dbSelectArea("SB2")
			dbSetOrder(1)
			If xFilial("SB2")+(cAlias)->D2_CODPROD+cLocalSB2+(cAlias)->D2_LOTE <> SB2->B2_FILIAL+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE
				If !MsSeek(xFilial("SB2")+(cAlias)->D2_CODPROD+cLocalSB2+(cAlias)->D2_LOTE)
					CriaSb2((cAlias)->D2_CODPROD,cLocalSB2,(cAlias)->D2_LOTE)
				EndIf
			EndIf
			RecLock("SB2")
			If ( SF4->F4_PODER3 $ "DR" )
				If ( SF4->F4_PODER3 == "D" )
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER -= (cAlias)->D2_QUANT
					Else
						SB2->B2_QTNP -= (cAlias)->D2_QUANT
					EndIf
				Else
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER += (cAlias)->D2_QUANT
					Else
						SB2->B2_QNPT += (cAlias)->D2_QUANT
					EndIf
				EndIf
			EndIf
			
			SB2->(MsUnLock())
			If cAlias=="SD2" .And. SF4->F4_PODER3=="R"
				RecLock("SD2")
				SD2->D2_IDENTB6 := SD2->D2_NUMSEQ
				If lRefaz
					MsUnlock()
				EndIf
			EndIf
		
			dbSelectArea("SD2")	
			dbSkip()
		EndDo
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
	//Cancelamento/Exclusão Nota Fiscal de Saída
	Case nEvento == 4
	
		dbSelectArea("SD2")
		dbSetOrder(1)
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO)
		
		While ( !EoF() .And. SD2->D2_FILIAL == xFilial("SD2") .And. ;
							 SD2->D2_DOC == SF2->F2_DOC .And. ;
							 SD2->D2_SERIE == SF2->F2_SERIE .And. ;
							 SD2->D2_PESSOA == SF2->F2_PESSOA .And. ;
							 SD2->D2_TIPO == SF2->F2_TIPO )
							 
			nSaldo:= 0 
			dbSelectArea("SF4")
			dbSetOrder(1)
			If xFilial("SF4")+(cAlias)->D2_TES <> SF4->F4_FILIAL+SF4->F4_COD
				MsSeek(xFilial("SF4")+(cAlias)->D2_TES)
			EndIf
			cLocalSB2 := (cAlias)->D2_LOCAL
			
			//Daniel M
			If SF4->F4_PODER3 == "R"
				dbSelectArea("SB6")
				dbSetOrder(3)
				If MsSeek(xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"R")
					
					// É necessário fazer o while para localizar o movimento correto no SB6.
					While !Eof() .And.;
						 xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"R" == xFilial("SB6")+SB6->B6_IDENT+SB6->B6_PRODUTO+"R";
						 .And. nSaldo == 0						 
						If	SB6->B6_DOC == SD2->D2_DOC .And. SB6->B6_SERIE == SD2->D2_SERIE													
							nSaldo := SB6->B6_QUANT	
							RecLock("SB6",.F.)
							dbDelete()
							MsUnlock()
							Exit			
						EndIf
						
						DbSkip()
					EndDo
									
					If MsSeek(xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"D")
						RecLock("SB6",.F.)
						SB6->B6_SALDO += nSaldo
						MsUnlock()
					EndIf					
				EndIf
			ElseIf SF4->F4_PODER3 == "D"
				dbSelectArea("SB6")
				dbSetOrder(3)
				If MsSeek(xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"D")
					
					// É necessário fazer o while para localizar o movimento correto no SB6.
					While !Eof() .And.;
						 xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"D" == xFilial("SB6")+SB6->B6_IDENT+SB6->B6_PRODUTO+"D";
						 .And. nSaldo == 0						 
						If	SB6->B6_DOC == SD2->D2_DOC .And. SB6->B6_SERIE == SD2->D2_SERIE													
							nSaldo := SB6->B6_QUANT	
							RecLock("SB6",.F.)
							dbDelete()
							MsUnlock()
							Exit			
						EndIf
						
						DbSkip()
					EndDo
															
					If MsSeek(xFilial("SB6")+(cAlias)->D2_IDENTB6+(cAlias)->D2_CODPROD+"R")
						RecLock("SB6",.F.)
						SB6->B6_SALDO += nSaldo
						MsUnlock()
					EndIf					
				EndIf
			EndIf
							
			dbSelectArea("SB2")
			dbSetOrder(1)
			If xFilial("SB2")+(cAlias)->D2_CODPROD+cLocalSB2+(cAlias)->D2_LOTE <> SB2->B2_FILIAL+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE
				If !MsSeek(xFilial("SB2")+(cAlias)->D2_CODPROD+cLocalSB2+(cAlias)->D2_LOTE)
					CriaSb2((cAlias)->D2_CODPROD,cLocalSB2,(cAlias)->D2_LOTE)
				EndIf
			EndIf
			RecLock("SB2")
			If ( SF4->F4_PODER3 $ "DR" )
				If ( SF4->F4_PODER3 == "D" )
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER += (cAlias)->D2_QUANT
					Else
						SB2->B2_QTNP += (cAlias)->D2_QUANT
					EndIf
				Else
					If IIf(Empty(cEstoque),SF4->F4_ESTOQUE,cEstoque)=="2"
						SB2->B2_QTER -= (cAlias)->D2_QUANT
					Else
						SB2->B2_QNPT -= (cAlias)->D2_QUANT
					EndIf
				EndIf
			EndIf
			
			SB2->(MsUnLock())
			
			dbSelectArea("SD2")
			dbSkip()			
		EndDo
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndCase

RestArea(aAreaSD2)
RestArea(aArea)
Return(aCustoSB6)               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CriaSB2  ³ Autor ³ Eveli Morasco         ³ Data ³ 16/12/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao padrao para criar registros no arquivo de saldos em ³±±
±±³          ³ estoque (SB2)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaSB2(ExpC1,ExpC2)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto                                  ³±±
±±³          ³ ExpC2 = Codigo do almoxarifado                             ³±±
±±³          ³ ExpC3 = Codigo da Filial Destino (de Entrega - Compras)    ³±±
±±³          ³ ExpC4 = Lote												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSB2(cProduto,cLocal,cFilDes,cLote)
LOCAL nOrdem:=SB2->(IndexOrd())               
Local dVldLote	:= StoD("")

Default cLote := CriaVar("SB2","B2_LOTE")

If !Empty(cLote)
	dVldLote := SmDataLot(xFilial("SB2")+cProduto+cLote)
EndIf


If Empty(xFilial("SB2"))
	cFilDes := xFilial("SB2")
Else
	cFilDes := IIf(Empty(cFilDes),xFilial("SB2"),cFilDes)
EndIf
dbSelectArea("SB2")
dbSetOrder(1)
If !dbSeek(cFilDes+cProduto+cLocal+cLote)
	RecLock("SB2",.T.)
	Replace  B2_FILIAL With cFilDes, B2_CODPROD With cProduto, B2_LOCAL  With cLocal, B2_LOTE With cLote, B2_DTVALID With dVldLote
EndIf

dbSetOrder(nOrdem)
RETURN

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³F4Poder3  ³ Autor ³Adalton Martins Gomes  ³ Data ³10.10.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Consulta as documentos de poder de/em terceiros              ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpL1 := F4Poder3(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6,ExpN1, ³±±
±±³          ³		    	    ExpC7,ExpC8)                       		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do produto                                     ³±±
±±³          ³ExpC2: Tipo do documento                                     ³±±
±±³          ³       [N] Normal                                            ³±±
±±³          ³       [B] Beneficiamento                                    ³±±
±±³          ³ExpC3: Tipo da operacao                                      ³±±
±±³          ³       [E] Entrada                                           ³±±
±±³          ³       [B] Saida                                             ³±±
±±³          ³ExpC4: Codigo do cliente/fornecedor                          ³±±
±±³          ³ExpC5: tipo de atualizacao de estoque                        ³±±
±±³          ³ExpC6: Numero do pedido de venda                             ³±±
±±³          ³ExpO7: Objeto do Model                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. / .F.                                                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo realizar a interface com r de  ³±±
±±³          ³terceiros e em terceiros conforme os parametros da rotina    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function F4Poder3(cProduto,cTpNF,cES,cCliFor,cEstoque,cNumPV,oModel,lDocSaida)

Local aArea     := GetArea()
Local aOrdem    := {AllTrim(FieldDic("F2_DOC",SD_FTITLE,"SD2"))+"+"+AllTrim(FieldDic("F2_SERIE",SD_FTITLE,"SF2")),AllTrim(FieldDic("F2_EMISSAO",SD_FTITLE,"SF2"))}
Local aChave    := {"B6_DOC+B6_SERIE","B6_EMISSAO","B6_IDENT"}
Local aPesq     := {{Space(Len(SD1->D1_DOC+SD1->D1_SERIE)),"@!"},{Ctod(""),"@!"},{Space(Len(SB6->B6_IDENT)),"@!"}}
Local aHeadTrb  := {}
Local aColsAux	:= {}
Local aSize     := MsAdvSize( .F. )
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aNomInd   := {}
Local aSavHead  := {}
Local aRegSB6   := {}
Local cTpCliFor := IIf((cES=="E" .And. !cTpNF$"2|4").Or.(cES=="S" .And. cTpNF$"2|4"),"F","C")
Local cAliasSD1 := "SD1"
Local cAliasSD2 := "SD2"
Local cAliasSB6 := "SB6"
Local cAliasTrb := "F4PODER3"
Local cNomeTrb  := ""
Local cQuery    := ""
Local cCombo    := ""
Local cTexto1   := ""
Local cTexto2   := ""
Local cReadVar  := ReadVar()

Local cCodDOC	:=""
Local cCodSer	:=""

Local nHandle   := GetFocus()
Local nX        := 0
Local nSldQtd   := 0
Local nSldBru   := 0
Local nSldLiq   := 0
Local nOpcA     := 0
Local nPNfOri   := 0
Local nPSerOri  := 0
Local nPItemOri := 0
Local nPLocal   := 0
Local nPPrUnit  := 0
Local nPPrcVen  := 0
Local nPQuant   := 0
Local nPQuant2UM:= 0
Local nPLoteCtl := 0
Local nPNumLote := 0
Local nPDtValid := 0
Local nPValor   := 0
Local nPValDesc := 0
Local nPDesc    := 0
Local nPIdentB6 := 0
Local nPItem    := 0
Local nPUnit    := 0
Local nPTES     := 0
Local nPosLocal := 0
Local lQuery    := .F.
Local lRetorno  := .F.
Local lProcessa := .T.
Local xPesq     := ""
Local cSeekSD7  := ""
Local oDlg
Local oPanel
Local oCombo
Local oGet
Local oGetDB
Local cLocalCQ   := "CQ"
Local aNew       := {}  
Local nConFie    :=0
Local nQtdEmp    :=0
Local nDtFabr	   := 0
Local nDtVali	   := 0
Local cPreIte			:= ""
Local cTabIte			:= ""

Local aStruTrb  := {}
Local oModelM340
Local nOrder := 0

Private nLinAtuGrd := 0             

DEFAULT cNumPV := ""
DEFAULT lDocSaida := .F.


If lDocSaida
	oModelM340 := oModel:GetModel("SD2DETAIL")
	cPreIte := "D2_"
	cTabIte := "SD2"
	nOrder := 12
Else
	oModelM340 := oModel:GetModel("SC6DETAIL")
	cPreIte := "C6_"
	cTabIte := "SC6"
	nOrder := 2
EndIf

aHeadTrb:=CAheadP3(@aStruTRB,"SB6")

aadd(aStruTRB,{"B6_TOTALL","N",18,2,"99"})
aadd(aStruTRB,{"B6_TOTALB","N",18,2,"99"})
aadd(aStruTrb,{"SD2RECNO" ,"N",18,0,"99"})
aadd(aStruTrb,{"SD1RECNO" ,"N",18,0,"99"})

If cES == "S"
	MsSeek("D1_PRCUNI")
	nX := aScan(aHeadTrb,{|x| AllTrim(x[2]) == "B6_PRUNIT"})
	If nX > 0
		aHeadTrb[nX][3] := FieldDic("B6_PRUNIT",SD_FPICTURE,"SB6")
		aHeadTrb[nX][4] := FieldDic("B6_PRUNIT",SD_FSIZE,"SB6")
		aHeadTrb[nX][5] := FieldDic("B6_PRUNIT",SD_FDECIMAL,"SB6")
	EndIf
Else
	nX := aScan(aHeadTrb,{|x| AllTrim(x[2]) == "B6_PRUNIT"})
	If nX > 0
		aHeadTrb[nX][3] := FieldDic("B6_PRUNIT",SD_FPICTURE,"SB6")
		aHeadTrb[nX][4] := FieldDic("B6_PRUNIT",SD_FSIZE,"SB6")
		aHeadTrb[nX][5] := FieldDic("B6_PRUNIT",SD_FDECIMAL,"SB6")
	EndIf
EndIf

cNomeTrb := CriaTrab(aStruTRB,.T.)
dbUseArea(.T.,__LocalDrive,cNomeTrb,cAliasTRB,.F.,.F.)
dbSelectArea(cAliasTRB)
For nX := 1 To Len(aChave)
	aadd(aNomInd,SubStr(cNomeTrb,1,7)+chr(64+nX))
	IndRegua(cAliasTRB,aNomInd[nX],aChave[nX])
Next nX
dbClearIndex()

For nX := 1 To Len(aNomInd)
	dbSetIndex(aNomInd[nX])
Next nX

If cES == "S"
	nPQuant   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "QUANT")})
	nPValor   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "TOTAL")})
	nPIdentB6 := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "IDENTB6")})
	nPItem    := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "ITEM")})
	nPUnit    := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "PRCUNI")})
	nPTES     := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "TES")})
Else
	nPQuant   := aScan(aHeader,{|x| AllTrim(x[2])=="D1_QUANT"})
	nPValor   := aScan(aHeader,{|x| AllTrim(x[2])=="D1_TOTAL"})
	nPIdentB6 := aScan(aHeader,{|x| AllTrim(x[2])=="D1_IDENTB6"})
	nPTES     := aScan(aHeader,{|x| AllTrim(x[2])=="D1_TES"})
EndIf

dbSelectArea("SB6")
dbSetOrder(2)

If IsTriangular()
	MsSeek(xFilial("SB6")+cProduto)
Else
	MsSeek(xFilial("SB6")+cProduto+cCliFor,.F.)
EndIf

While !Eof() .And. (cAliasSB6)->B6_FILIAL = xFilial("SB6") .And.;
	(cAliasSB6)->B6_PRODUTO == cProduto .And.;
	IIF(IsTriangular(),.T.,(cAliasSB6)->B6_CLIFOR == cCliFor)
	
	lProcessa := .T.

	If lProcessa		
		lProcessa := aScan(aRegSB6,SB6->(RecNo()))==0	
	EndIf
	
	If lProcessa
		
		If ((cES == "E" .And. (cAliasSB6)->B6_TIPO == "E") .Or. (cES == "S" .And. (cAliasSB6)->B6_TIPO == "D") ) .And.;
			(cAliasSB6)->B6_TPCF==cTpCliFor
			
			aadd(aRegSB6,(cAliasSB6)->(RecNo()))
				
			nSldQtd := 0
			nSldBru := 0
			nSldLiq := 0
			nQtdEmp := 0
			If lProcessa
				If (cAliasSB6)->B6_PODER3 == "R" .And. (SB6->(FieldPos("B6_IDENTB6"))==0 .Or. Empty((cAliasSB6)->B6_IDENTB6))

					If cES == "E"
						For nX := 1 To Len(aCols)
							If nX <> N .AND.	!oModelM340:IsDeleted() .And.;
								 oModelM340:GetValue((cPreIte + "IDENTB6"))==(cAliasSB6)->B6_IDENT
									nSldQtd -= oModelM340:SetValue((cPreIte + "QUANT"), 0)
									nSldBru -= oModelM340:SetValue((cPreIte + "TOTAL"), 0)
							EndIf
						Next nX
					Else
						(cTabIte)->(dbSetOrder(nOrder))
						(cTabIte)->(MsSeek( xFilial(cTabIte)+(cAliasSB6)->B6_PRODUTO+AllTrim((cAliasSB6)->B6_DOC)+(cAliasSB6)->B6_SERIE))
						While ( !EoF() .And. (cTabIte)->(&(cPreIte + "FILIAL")) == xFilial(cTabIte) .And. ;
											 	(cTabIte)->(&(cPreIte + "CODPROD")) == (cAliasSB6)->B6_PRODUTO .And. ;
											 	(cTabIte)->(&(cPreIte + "NFORI")) == AllTrim((cAliasSB6)->B6_DOC) .And. ;
											 	(cTabIte)->(&(cPreIte + "SERIORI")) == (cAliasSB6)->B6_SERIE )
											 														 														 									
								nQtdEmp += (cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida,;
												0, SC6->C6_QTDFAT)
								
							(cTabIte)->(dbSkip())
						EndDo
					EndIf									
									
				EndIf
				
				nSldQtd += (cAliasSB6)->B6_SALDO
				
				dbSelectArea(cAliasTRB)
				dbSetOrder(3)
				If nSldQtd <> 0 .Or. nSldLiq <> 0
					If (cAliasSB6)->(FieldPos("B6_IDENTB6"))<>0 .And. !Empty((cAliasSB6)->B6_IDENTB6)
						(cAliasTRB)->(MsSeek((cAliasSB6)->B6_IDENTB6))
					Else
						(cAliasTRB)->(MsSeek((cAliasSB6)->B6_IDENT+(cAliasSB6)->B6_PRODUTO+(cAliasSB6)->B6_PODER3))
					EndIf
					If (cAliasTRB)->(!Found())
						RecLock(cAliasTRB,.T.)
						For nX := 1 To Len(aStruTRB)
							If !AllTrim(aStruTRB[nX][1])$"B6_SALDO#B6_TOTALL#B6_TOTALB#B6_QULIB#B6_SALDOPV"
								If (cAliasSB6)->(FieldPos(aStruTRB[nX][1]))<>0 .And. (cAliasTrb)->(FieldPos(aStruTRB[nX][1]))<>0
									(cAliasTRB)->(FieldPut(nX,(cAliasSB6)->(FieldGet(FieldPos(aStruTRB[nX][1])))))
								EndIf
							EndIf
						Next nX
					Else
						RecLock(cAliasTRB)
					EndIf
					If (cAliasSB6)->B6_PODER3 == "R" .And. (SB6->(FieldPos("B6_IDENTB6"))==0 .Or. Empty((cAliasSB6)->B6_IDENTB6))
						For nX := 1 To Len(aStruTRB)
							If !AllTrim(aStruTRB[nX][1])$"B6_SALDO#B6_TOTALL#B6_TOTALB#B6_QULIB#B6_SALDOPV"
								If (cAliasSB6)->(FieldPos(aStruTRB[nX][1]))<>0 .And. (cAliasTrb)->(FieldPos(aStruTRB[nX][1]))<>0
									(cAliasTRB)->(FieldPut(nX,(cAliasSB6)->(FieldGet(FieldPos(aStruTRB[nX][1])))))
								EndIf
							EndIf
						Next nX
						If (cAliasSB6)->B6_TIPO=="D"
							(cAliasTRB)->SD1RECNO := IIf(lQuery,(cAliasSD1)->(RecNo()),SD1->(RecNo()))
						Else
							(cAliasTRB)->SD2RECNO := IIf(lQuery,(cAliasSD2)->(RecNo()),SD2->(RecNo()))
						EndIf
					EndIf
					(cAliasTRB)->B6_SALDO += Round(nSldQtd,5)
					(cAliasTRB)->B6_SALDOPV += Round(nQtdEmp,2)
					(cAliasTRB)->B6_QULIB += Round((cAliasSB6)->B6_QULIB,5)
					(cAliasTRB)->B6_TOTALL+= nSldLiq
					(cAliasTRB)->B6_TOTALB+= nSldBru
					(cAliasTRB)->B6_PRUNIT:= Round((cAliasTRB)->B6_PRUNIT,5) //Round((cAliasTRB)->B6_TOTALB/((cAliasTRB)->B6_SALDO+(cAliasTRB)->B6_QULIB),2)
					MsUnLock()
				EndIf
			EndIf
		EndIf
	EndIf
	dbSelectArea(cAliasSB6)
	dbSkip()
EndDo
If lQuery
	dbSelectArea(cAliasSB6)
	dbCloseArea()
	dbSelectArea("SB6")
EndIf
dbSelectArea(cAliasTRB)
dbClearIndex()
dbGotop()
While !Eof()
	If (cAliasTRB)->B6_SALDO<=0
		dbDelete()
	EndIf
	dbSkip()
EndDo
Pack
aNomInd := {}
For nX := 1 To Len(aChave)
	aadd(aNomInd,SubStr(cNomeTrb,1,7)+chr(64+nX))
	IndRegua(cAliasTRB,aNomInd[nX],aChave[nX])
Next nX
dbClearIndex()

For nX := 1 To Len(aNomInd)
	dbSetIndex(aNomInd[nX])
Next nX
dbSetOrder(1)
dbGotop()
PRIVATE aHeaderAux := aHeadTRB

xPesq := aPesq[(cAliasTRB)->(IndexOrd())][1]

dbSelectArea("SA1")
dbSetOrder(1)
MsSeek(xFilial("SA1")+cCliFor)

dbSelectArea("SB1")
dbSetOrder(1)
MsSeek(xFilial("SB1")+cProduto)
aSize[1] /= 1.5
aSize[2] /= 1.5
aSize[3] /= 1.5
aSize[4] /= 1.3
aSize[5] /= 1.5
aSize[6] /= 1.3
aSize[7] /= 1.5

AAdd( aObjects, { 100, 020,.T.,.F.,.T.} )
AAdd( aObjects, { 100, 060,.T.,.T.} )
AAdd( aObjects, { 100, 020,.T.,.F.} )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

If !(cAliasTRB)->(Eof())    

	while !(cAliasTRB)->(Eof())
		aAdd(aColsAux, Array(Len(aHeadTRB) + 1))
		For nConFie := 1 To Len(aHeadTRB)
			aColsAux[Len(aColsAux), nConFie] := (cAliasTRB)->&(aHeaderAux[nConFie, 2])
		Next nConFie
		aColsAux[Len(aColsAux), Len(aHeadTRB) + 1] := .F.
				
		(cAliasTRB)->(dbskip())			
	EndDo
	
	
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001) FROM aSize[7],000 TO aSize[6],aSize[5] OF oMainWnd PIXEL //"Documentos de Origem"
	
		@ aPosObj[1,1],aPosObj[1,2] MSPANEL oPanel PROMPT "" SIZE aPosObj[1,3],aPosObj[1,4] OF oDlg CENTERED LOWERED
		If !IsTriangular()
			If cTpCliFor == "C"		
				cTexto1 :=	AllTrim(FieldDic("F2_PESSOA",SD_FTITLE,"SF2"))+": "+SA1->A1_PESSOA+"  -  "+AllTrim(FieldDic("A1_NOME",SD_FTITLE,"SA1"))+": "+SA1->A1_NOME
			Else		
				cTexto1 :=	AllTrim(FieldDic("F1_PESSOA",SD_FTITLE,"SF1"))+": "+SA1->A1_PESSOA+"  -  "+AllTrim(FieldDic("A1_NOME",SD_FTITLE,"SA1"))+": "+SA1->A1_NOME
			EndIf
		Else
			cTexto1 :=STR0002// STR0001 //"Operacao Triangular"
		EndIf
		@ 002,005 SAY cTexto1 SIZE aPosObj[1,3],008 OF oPanel PIXEL
		cTexto2 := AllTrim(FieldDic("B1_CODPROD",SD_FTITLE,"SB1"))+": "+SB1->B1_CODPROD+"/"+SB1->B1_DESCRI
		
		@ 012,005 SAY cTexto2 SIZE aPosObj[1,3],008 OF oPanel PIXEL         
		
		oGetDb := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],aHeadTrb,2,,,'AllWaysTrue()','AllWaysTrue()',,,,,,,,,) 	
		oGetDb:aCols := Aclone(aColsAux)
		
		DEFINE SBUTTON FROM aPosObj[3,1]+000,aPosObj[3,4]-030 TYPE 1 ACTION (nOpcA := 1,oDlg:End()) ENABLE OF oDlg
		DEFINE SBUTTON FROM aPosObj[3,1]+012,aPosObj[3,4]-030 TYPE 2 ACTION (nOpcA := 0,oDlg:End()) ENABLE OF oDlg
		
	ACTIVATE MSDIALOG oDlg CENTERED
Else
	Help(2,"F4NAONOTA",STR0009,STR0010)
	lRetorno := .F.
EndIf
If nOpcA == 1
	lRetorno := .T.
	If cES == "S"
		nPNfOri   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "NFORI")})
		nPSerOri  := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "SERIORI")})
		nPItemOri := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "ITEMORI")})
		nPPrcVen  := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "PRCUNI")})
		nPQuant   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "QUANT")})
		nPValor   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "TOTAL")})
		nPValDesc := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "VALDESC")})
		nPIdentB6 := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "IDENTB6")})
		nPLocal   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "LOCAL")})
		nPNumLote := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "LOTE")})
	    nDtFabr   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "DTFABRI")})
	    nDtVali   := aScan(oModelM340:aHeader,{|x| AllTrim(x[2])== (cPreIte + "DTVALID")})
		SD1->(DbSetOrder(8)) //D1_FILIAL+DTOS(D1_DTDIGIT)+D1_NUMSEQ
		SD1->(DbSeek(xFilial("SD1")+ DTOS(aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_DTDIGIT"))]) +aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_IDENT"))] ))
     
		SF4->(dbSetOrder(1))
		SF4->(MsSeek(xFilial("SF4")+ oModelM340:GetValue((cPreIte + "TES"))))
		If nPIdentB6 <> 0
			oModelM340:SetValue((cPreIte + "IDENTB6"), aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_IDENT"))])
		EndIf
		nLinAtuGrd := oModelM340:GetLine()
		MaFisIniLoad(nLinAtuGrd)             		
		If nPNfOri <> 0
			oModelM340:SetValue((cPreIte + "NFORI"), SD1->D1_DOC)
			MaFisAlt('IT_NFORI',SD1->D1_DOC,nLinAtuGrd)
            MaFisLoad('IT_NFORI',SD1->D1_DOC,nLinAtuGrd)
		EndIf
		If nPSerOri <> 0
			oModelM340:SetValue((cPreIte + "SERIORI"), SD1->D1_SERIE)
			MaFisAlt('IT_SERORI',SD1->D1_SERIE,nLinAtuGrd)
            MaFisLoad('IT_SERORI',SD1->D1_SERIE,nLinAtuGrd)
		EndIf		
		If nPItemOri <> 0
			oModelM340:SetValue((cPreIte + "ITEMORI"), SD1->D1_ITEM)
		EndIf

		If 	nPQuant <> 0
			If	(oModelM340:GetValue((cPreIte + "QUANT")) > aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_SALDO"))] .Or. ;
					oModelM340:GetValue((cPreIte + "QUANT")) == 0 )
					aQtdP3 := A410SNfOri(oModelM340:aHeader,oModelM340:aCols,oModelM340:GetLine(),cCliFor,;
								oModelM340:GetValue((cPreIte + "NFORI")),oModelM340:GetValue((cPreIte + "SERIORI")),;
								oModelM340:GetValue((cPreIte + "ITEMORI")),oModelM340:GetValue((cPreIte + "CODPROD")),;
								oModelM340:GetValue((cPreIte + "IDENTB6")),oModelM340:GetValue((cPreIte + "LOCAL")),;
								"SD1",,lDocSaida)
			If ValType(aQtdP3) == "A"
					oModelM340:SetValue((cPreIte + "QUANT"), aQtdP3[1])
			Else
					oModelM340:SetValue((cPreIte + "QUANT"), aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_SALDO"))]-aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_SALDOPV"))])
				EndIf
				MaFisAlt('IT_QUANT',oModelM340:GetValue((cPreIte + "QUANT")),nLinAtuGrd)
				MaFisLoad('IT_QUANT',oModelM340:GetValue((cPreIte + "QUANT")),nLinAtuGrd)	
			EndIf
		EndIf	

		If nPPrcVen <> 0
			oModelM340:SetValue((cPreIte + "PRCUNI"), Round(aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))],5))
			MaFisAlt('IT_PRCUNI',oModelM340:GetValue((cPreIte + "PRCUNI")),nLinAtuGrd)
			MaFisLoad('IT_PRCUNI',oModelM340:GetValue((cPreIte + "PRCUNI")),nLinAtuGrd)
		EndIf
	
		If nPLocal <> 0
			oModelM340:SetValue((cPreIte + "LOCAL"), SD1->D1_LOCAL)
			If SD1->D1_LOCAL == cLocalCQ
				oModelM340:SetValue((cPreIte + "LOCAL"), cLocalCQ)
			EndIf
		EndIf
		
		If nPNumLote <> 0
			oModelM340:SetValue((cPreIte + "LOTE"), SD1->D1_LOTE)	
		EndIf
		
		If nDtFabr <> 0
			oModelM340:SetValue((cPreIte + "DTFABRI"), SD1->D1_DTFABRI)		
		EndIf
		
		If nDtVali <> 0
			oModelM340:SetValue((cPreIte + "DTVALID"), SD1->D1_DTVALID)
		EndIf

		MaFisAlt('IT_VALMERC',oModelM340:GetValue((cPreIte + "PRCUNI")) * oModelM340:GetValue((cPreIte + "QUANT")),nLinAtuGrd)
		MaFisLoad('IT_VALMERC',oModelM340:GetValue((cPreIte + "PRCUNI")) * oModelM340:GetValue((cPreIte + "QUANT")),nLinAtuGrd)
		MaFisEndLoad(nLinAtuGrd)
		
	Else
		nPNfOri   := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_NFORI"})
		nPSerOri  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_SERIORI"})
		nPItemOri := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_ITEMORI"})
		nPPrcVen  := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_PRCUNI"})//D1_VUNIT
		nPQuant   := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_QUANT"})
		nPValor   := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_TOTAL"})
		nPValDesc := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_VALDESC"})
		nPDesc    := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_DESCRI"})//D1_DESC
		nPIdentB6 := aScan(aHeaderAux,{|x| AllTrim(x[2])=="D1_IDENTB6"})
		SD2->(DbSetOrder(2))

		cCodDOC:=(RTRIM(aColsAux[oGetDb:NAT][2])+Space(FieldDic("D2_DOC",/*SD_FSIZE*/3,"SD2")-len(RTRIM(aColsAux[oGetDb:NAT][2]))))
		cCodSer:=(RTRIM(aColsAux[oGetDb:NAT][3])+Space(FieldDic("D2_SERIE",/*SD_FSIZE*/3,"SD2")-len(RTRIM(aColsAux[oGetDb:NAT][3]))))		
		
		SD2->(DbSeek(xFilial("SD1")+SB1->B1_CODPROD+cCodDOC+cCodSer+SA1->A1_PESSOA))
				
		SF4->(dbSetOrder(1))
		SF4->(MsSeek(xFilial("SF4")+aCols[n][nPTES]))
		If nPIdentB6 <> 0
			aCols[N][nPIdentB6] := aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_IDENT"))]//(cAliasTRB)->B6_IDENT
		EndIf      
						
		nLinAtuGrd := oGetDados:nAt      
		MaFisIniLoad(nLinAtuGrd) 
		If nPNfOri <> 0
			aCols[N][nPNfOri] := SD2->D2_DOC			
			MaFisAlt('IT_NFORI',SD2->D2_DOC,nLinAtuGrd)
            MaFisLoad('IT_NFORI',SD2->D2_DOC,nLinAtuGrd)			
		EndIf
		If nPSerOri <> 0
			aCols[N][nPSerOri] := SD2->D2_SERIE
			MaFisAlt('IT_SERORI',SD2->D2_SERIE,nLinAtuGrd)
            MaFisLoad('IT_SERORI',SD2->D2_SERIE,nLinAtuGrd)				
		EndIf
		MaFisEndLoad(nLinAtuGrd)
		
		
		If nPItemOri <> 0
			aCols[N][nPItemOri] := SD2->D2_ITEM
		EndIf
		If nPLocal <> 0
			aCols[N][nPLocal] := SD2->D2_LOCAL
		EndIf
		If nPNumLote <> 0
			aCols[N][nPNumLote] := SD2->D2_LOTE
		EndIf
		If nPPrcVen <> 0
			If aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))]== aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))];
			 .And. Abs(aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))]-aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("D2_PRCUNI"))])<=.01
			 
				aCols[N][nPPrcVen] := Round(SD2->D2_PRCUNI,5)
			Else
				aCols[N][nPPrcVen] := Round(aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))],5)
			EndIf
		EndIf
		If nPQuant <> 0 .And. ( aCols[N][nPQuant] > aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_SALDO"))] .Or. aCols[N][nPQuant]==0 )
			aCols[N][nPQuant] := aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_SALDO"))]
		EndIf
		
		If nPValDesc <> 0 .And. nPQuant <> 0 .And. nPDesc <> 0
			aCols[n][nPValDesc] := Round((aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))];
			-aColsAux[oGetDb:NAT][(cAliasTrb)->(FieldPos("B6_PRUNIT"))])*IIf(aCols[n][nPQuant]==0,1,aCols[n][nPQuant]),2)
		EndIf
		aCols[n][nPValor] := Round(IIf(aCols[n][nPQuant]==0,1,aCols[n][nPQuant])*aCols[n][nPPrcVen],2)
	EndIf
	If !Empty(cReadVar) .And. cES <> "S"
		Do Case
			Case cReadVar $ ("M->" + cPreIte + "QUANT")
				&(cReadVar) := aCols[n][nPQuant]
			Case cReadVar $ ("M->" + cPreIte + "UNSVEN")
				&(cReadVar) := aCols[n][nPQuant2UM]
			OtherWise
				&(cReadVar) := aCols[n][nPQuant]
		EndCase
	EndIf  
EndIf

dbSelectArea(cAliasTRB)
dbCloseArea()
Ferase(cNomeTrb)
Ferase(cNomeTrb + OrdBagExt())
Ferase(cNomeTrb + GetDBExtension())      
Ferase(cNomeTrb +".dbf")

RestArea(aArea)
SetFocus(nHandle)  

Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³IsTriangul³ Autor ³ Adalton Martins Gomes ³ Data ³ 15/01/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³VerIfica se utiliza operacao triangular.					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function IsTriangular( lNewValue )

Static lTriangular := .F.

If ((PCount() == 1) .And. (ValType( lNewValue ) == "L"))
	lTriangular := lNewValue
EndIf

Return( lTriangular )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CalcTerc ³ Autor ³ Adalton Martins Gomes ³ Data ³ 10.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna um Array onde:                                     ³±±
±±³          ³ aSaldo[1] := Saldo de Poder Terceiro                       ³±±
±±³          ³ aSaldo[2] := Quantidade Poder Terceiro Liberada(ainda nao  ³±±
±±³          ³                               faturada)                    ³±±
±±³          ³ aSaldo[3] := Saldo total do poder de terceiro ( Valor)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpC6)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Produto                                  ³±±
±±³          ³ ExpC2 = Codigo do Cliente/Fornecedor                       ³±±
±±³          ³ ExpC3 = Codigo da Loja                                     ³±±
±±³          ³ ExpC4 = Codigo do identIficador do SB6                     ³±±
±±³          ³ ExpC5 = Codigo da Tes                                      ³±±
±±³          ³ ExpC6 = Tipo da Nota                                       ³±±
±±³			 ³ ExpD1 = Dt Inicial a ser Considerada na Composi‡Æo do Saldo³±±
±±³			 ³ ExpD2 = Dt Final a ser Considedara na Composi‡Æo do Saldo  ³±±
±±³          ³ ExpC7 = Lote                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CalcTerc(cCod,cClIfor,cLoja,cIdentB6,cTesB6,cTipo,dDtIni,dDtFim,cLote,lRelatorio)

Local aArq       := GetArea()
Local aArqSF4    := SF4->(GetArea())
Local aArqSB6    := SB6->(GetArea())
Local aStruSB6   := {}
Local aSaldo     := {0,0,0}
Local lConsIni   := (ValType(dDtIni)=='D'.And.!Empty(dDtIni))
Local lConsFim   := (ValType(dDtFim)=='D'.And.!Empty(dDtFim))
Local lQuery     := .F.
Local cAliasSB6  := "SB6"
Local cAliasSF4  := "SF4"
Local cCompB6    := ""
Local nRegSB6    := 0
Local cFilterB6  := SB6->(dbFilter())
Local cTesPoder3 := "N"

Default lRelatorio := .F.

dbSelectArea("SB6")
If !Empty(cIdentB6)
	DbSetOrder(3)
	If !Empty(cFilterB6)
		DbClearFilter()
	EndIf
	DbSeek(xFilial("SB6")+cIdentB6+cCod)
	While !Eof() .And. xFilial("SB6") == (cAliasSB6)->B6_FILIAL .And.;
		(IIf(SB6->(FieldPos("B6_IDENTB6"))<>0,cIdentB6==(cAliasSB6)->B6_IDENTB6,.F.) .Or.;
		cIdentB6==(cAliasSB6)->B6_IDENT ) .And.;
		cCod == (cAliasSB6)->B6_PRODUTO
		
		If  !lQuery
			If ((cAliasSB6)->(FieldPos("B6_IDENTB6"))<>0 .And. !Empty((cAliasSB6)->B6_IDENTB6)) .or.;
				cLote <> (cAliasSB6)->B6_LOTE			
				DbSelectArea(cAliasSB6)
				DbSkip()
				Loop
			EndIf
			If lRelatorio
				If SB6->B6_TES > "500"
					IIF(B6_TIPO == "D", cTesPoder3 := "D", cTesPoder3 := "R")
				Else
					IIF(B6_TIPO == "D", cTesPoder3 := "R", cTesPoder3 := "D")
				EndIf
			Endif
			DbSelectArea("SF4")
			dbSetOrder(1)
			DbSeek(xFilial("SF4")+(cAliasSB6)->B6_TES)
			If cTesB6 <= "500"
				If (cTipo == "B" .And. (cAliasSB6)->B6_TPCF != "C") .Or. (cTipo == "N" .And. (cAliasSB6)->B6_TPCF != "F")
					DbSelectArea(cAliasSB6)
					DbSkip()
					Loop
				EndIf
			Else
				If (cTipo == "B" .And. (cAliasSB6)->B6_TPCF != "F") .Or. (cTipo == "N" .And. (cAliasSB6)->B6_TPCF != "C")
					DbSelectArea(cAliasSB6)
					DbSkip()
					Loop
				EndIf
			EndIf
			If (lConsIni.And.(cAliasSB6)->B6_DTDIGIT<dDtIni).Or.(lConsFim.And.(cAliasSB6)->B6_DTDIGIT>dDtFim)
				DbSelectArea(cAliasSB6)
				DbSkip()
				Loop
			EndIf
		EndIf
		IF IIF(lRelatorio, cTesPoder3 == "R", (cAliasSF4)->F4_PODER3 == "R")
			aSaldo[1]+= (cAliasSB6)->B6_QUANT
			aSaldo[2]+= (cAliasSB6)->B6_QULIB
			aSaldo[3]+= Round((cAliasSB6)->B6_PRUNIT*IIF((cAliasSB6)->B6_QUANT==0,1,aSaldo[1]),5)
		ElseIf IIF(lRelatorio, cTesPoder3 == "D", (cAliasSF4)->F4_PODER3 == "D")
			aSaldo[1]-= (cAliasSB6)->B6_QUANT
		EndIf
		DbSelectArea(cAliasSB6)
		DbSkip()
	EndDo
	dbSelectArea("SB6")
	If !Empty(cFilterB6)
		Set Filter to &(cFilterB6)
	EndIf
EndIf
aSaldo[3] := Round(If(aSaldo[1]==0,aSaldo[3],(aSaldo[3]/aSaldo[1])),5)
RestArea(aArqSF4)
RestArea(aArqSB6)
RestArea(aArq)
Return(aSaldo)  


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CAheadP3 ³ Autor ³ Adalton Martins Gomes ³ Data ³ 10.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CAheadP3(cAlias,cFora,aDetro)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias utilizado para o aheader                     ³±±
±±³          ³ ExpC2 = String com os campos que nao devem entrar          ³±±
±±³          ³ ExpA3 = Array com os campos fora do padrao que devem entrar³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CAheadP3(aStruTRB,cAlias,cFora,aDentro,cTipo)

Local __aHeadAuxi := {}
Local nxI		   := 0
Local aSaveArea   := GetArea()
Local aCampAlias  := FieldList(cAlias)
Local cCampo		:= ""
Local nCont:=0          
Default cAlias 	:= Alias()
Default cFora	:= "B6_FILIAL|B6_SEGUM|B6_CUSTO1|B6_CUSTO2|B6_CUSTO3|B6_CUSTO4|B6_CUSTO5|B6_CUSFF1|B6_CUSFF2|B6_CUSFF3|B6_CUSFF4|B6_CUSFF5|B6_ATEND|B6_ORIGLAN|B6_ESTOQUE|"
Default aDentro	:= {}
Default cTipo	:= "D"


For nxI := 1 To Len(aCampAlias)
	
	cCampo := aCampAlias[nxI][1]
	
	If !(cCampo $cFora) .And. FieldDic(cCampo,SD_FUSED,cAlias)
		
		dbSelectArea(cAlias)
		cIndexKey := (cAlias)->(IndexKey())
		aIndex := StrTokArr(cIndexKey,"+")
		cCpoChave := aIndex[2]
		

		If((IsTriangular() .Or. Trim(cCampo) <> "B6_CLIFOR") .And.;
			(IsTriangular() .Or. Trim(cCampo) <> "B6_LOJA") .And.;
			Trim(cCampo) <> "B6_PRODUTO" .And.;
			Trim(cCampo) <> "B6_QUANT" .And.;
			FieldDic(cCampo,SD_FTYPE,"SB6")<>"M") .Or.;
			Trim(cCampo) == "B6_DOC" .Or.;
			Trim(cCampo) == "B6_SERIE"  .Or.;
			Trim(cCampo) == "B6_EMISSAO" .Or.;
			Trim(cCampo) == "B6_TIPO"
			
			AADD(__aHeadAuxi,{	FieldDic(cCampo,SD_FTITLE,cAlias),;
			FieldDic(cCampo,SD_FFIELD,cAlias),;
			Iif(Left(FieldDic(cCampo,SD_FPICTURE,cAlias),1)<>"F",FieldDic(cCampo,SD_FPICTURE,cAlias),&(FieldDic(cCampo,SD_FPICTURE,cAlias))),;
			FieldDic(cCampo,SD_FSIZE,cAlias),;
			FieldDic(cCampo,SD_FDECIMAL,cAlias),;
			Iif(cTipo=="T".And.cCpoChave==cCampo,FieldDicT(cCampo,2,cAlias),FieldFunction(FieldDic(cCampo,SD_FVALID,cAlias),VM_INSERT)),;
			"",;
			FieldDic(cCampo,SD_FTYPE,cAlias),;
			FieldDic(cCampo,SD_FCONPAD,cAlias),;
			"",;
			FieldDic(cCampo,SD_FCOMBOBOX,cAlias),;
			FieldDic(cCampo,SD_FINITPAD,cAlias),;
			.F.,;
			FieldDic(cCampo,SD_FVISUAL,cAlias),;
			FieldFunction(FieldDic(cCampo,SD_FWHEN,cAlias),VM_INSERT),;
			AClone(FieldDic(cCampo,SD_FTRIGGER,cAlias))})
			
			aadd(aStruTRB,{FieldDic(cCampo,SD_FFIELD,"SB6");
			,FieldDic(cCampo,SD_FTYPE,"SB6");
			,FieldDic(cCampo,SD_FSIZE,"SB6");
			,FieldDic(cCampo,SD_FDECIMAL,"SB6");			
			,IIf(AllTrim(cCampo)$"B6_DOC#B6_SERIE","00",Str(FieldDic(cCampo,SD_FORDER,"SB6")))})						

			
			If Trim(cCampo) == "B6_SALDO"
				Aadd(__aHeadAuxi,{ "Saldo Reserv.",;
				"B6_SALDOPV",;
				FieldDic(cCampo,SD_FPICTURE,"SB6"),;//SX3->X3_PICTURE,;
				FieldDic(cCampo,SD_FSIZE,"SB6"),;//SX3->X3_TAMANHO,;
				FieldDic(cCampo,SD_FDECIMAL,"SB6"),;//SX3->X3_DECIMAL,;
				FieldDic(cCampo,SD_FVALID,"SB6"),;//SX3->X3_VALID,;
				"",;//SX3->X3_USADO,;
				FieldDic(cCampo,SD_FTYPE,"SB6"),;//SX3->X3_TIPO,;
				"SB6",;//SX3->X3_ARQUIVO,;
				"",;//SX3->X3_CONTEXT,;
				Str(FieldDic(cCampo,SD_FORDER,"SB6"))})//SX3->X3_ORDEM})

				aadd(aStruTRB,{"B6_SALDOPV";
				,FieldDic(cCampo,SD_FTYPE,"SB6");
				,FieldDic(cCampo,SD_FSIZE,"SB6");
				,FieldDic(cCampo,SD_FDECIMAL,"SB6");
				,Str(FieldDic(cCampo,SD_FORDER,"SB6"))})								
					
			EndIf
								
		EndIf
	EndIf
Next

For nxI := 1 To Len(aDentro)
	Aadd(__aHeadAuxi,aDentro[nxI])
Next

RestArea(aSaveArea)

Return(__aHeadAuxi)
                          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³a410SNfOri³ Autor ³Adalton Martins Gomes  ³ Data ³10.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o Saldo da Nota Original informada.                 ³±±
±±³          ³Calcula o Saldo do poder de terceiros.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpN1: Quantidade ja utilizada                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Cliente/Fornecedor                                   ³±±
±±³          ³ExpC2: Loja                                                 ³±±
±±³          ³ExpC3: Nota Fiscal Original                                 ³±±
±±³          ³ExpC4: Serie Original                                       ³±±
±±³          ³ExpC5: Item da Nota Original                                ³±±
±±³          ³ExpC6: Codigo do Produto                                    ³±±
±±³          ³ExpC7: Identificador do Poder de Terceiro                   ³±±
±±³          ³ExpC8: Local Padrao                                         ³±±
±±³          ³ExpC7: Alias do SD1                                    (OPC)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function A410SNfOri(aHeader,aCols,n,cCliFor,cNfOri,cSerOri,cItemOri,cProduto,cIdentB6,cLocal,cAliasSD1,aPedido, lDocSaida)
Local aArea 	:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSC6
Local aAreaSD2
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB6	:= SB6->(GetArea())
Local nX        := 0
Local nQuant	:= 0
Local nValor    := 0
Local nPQtdVen	:= max(aScan(aHeader,{|x| AllTrim(x[2])=="C6_QUANT"}),aScan(aHeader,{|x| AllTrim(x[2])=="D2_QUANT"}))
Local nPPrcVen	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_PRCUNI"  .Or. AllTrim(x[2])=="D2_PRCUNI"})
Local nPNfOri 	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_NFORI"   .Or. AllTrim(x[2])=="D2_NFORI"})
Local nPSerOri	:= aScan(aHeader,{|x| AllTrim(x[2])=="C6_SERIORI" .Or. AllTrim(x[2])=="D2_SERIORI"})
Local nPItemOri := aScan(aHeader,{|x| AllTrim(x[2])=="C6_ITEMORI" .Or. AllTrim(x[2])=="D2_ITEMORI"})
Local nPIdentb6 := aScan(aHeader,{|x| AllTrim(x[2])=="C6_IDENTB6" .Or. AllTrim(x[2])=="D2_IDENTB6"})
Local nPTES     := aScan(aHeader,{|x| AllTrim(x[2])=="C6_TES"     .Or. AllTrim(x[2])=="D2_TES"})
Local nPProduto := aScan(aHeader,{|x| AllTrim(x[2])=="C6_CODPROD" .Or. AllTrim(x[2])=="D2_CODPROD"})
Local nPLocal   := aScan(aHeader,{|x| AllTrim(x[2])=="C6_LOCAL"   .Or. AllTrim(x[2])=="D2_LOCAL"})
Local nPNumLote := aScan(aHeader,{|x| AllTrim(x[2])=="C6_LOTE"   .Or. AllTrim(x[2])=="D2_LOTE"})
Local nUsado	:= 0
Local nCntFor	:= 0
Local cQuery    := ""
Local cAliasSC6 := "SC6"
Local cAliasSD2 := "SD2"
Local nQtdCols  := 0
Local nQtdPed   := 0
Local nSaldoB6  := 0
Local cPreIte		:= ""
Local cTabIte		:= ""
Local nOrder		:= 0

DEFAULT aPedido  := {}
DEFAULT cAliasSD1:= "SD1"
DEFAULT lDocSaida := .F.
DEFAULT cIdentB6 := IIF(lDocSaida, CriaVar("D2_IDENTB6",.F.) ,CriaVar("C6_IDENTB6",.F.))

If lDocSaida
	aAreaSD2 := SD2->(GetArea())
	If Type("M->F2_DOC") == "U"
		M->F2_DOC := ""
	Endif
	cPreIte := "D2_"
	cTabIte := "SD2"
	nOrder := 12
Else
	aAreaSC6 := SC6->(GetArea())
If Type("M->C5_NUM") == "U"
	M->C5_NUM := ""
Endif	
	cPreIte := "C6_"
	cTabIte := "SC6"
	nOrder := 2
EndIf



If  ( !Empty(cItemOri) )
	dbSelectArea("SD1")
	dbSetOrder(2)
	If ( xFilial("SD1")+cProduto+cNfOri+cSerOri+cCliFor+cItemOri == ;
			(cAliasSD1)->D1_FILIAL+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE+(cAliasSD1)->D1_PESSOA+(cAliasSD1)->D1_CODPROD+(cAliasSD1)->D1_ITEM .Or. ;
			(cAliasSD1)->(DbSeek(xFilial("SD1")+cProduto+cNfOri+cSerOri+cCliFor+cItemOri)) )
			
		nQuant += (cAliasSD1)->D1_QUANT
		nQuant -= (cAliasSD1)->D1_QTDDEV
		nValor += (cAliasSD1)->D1_TOTAL-(cAliasSD1)->D1_VALDESC
		nValor -= (cAliasSD1)->(IIF(D1_QTDDEV==NIL,0,D1_QTDDEV)*IIF(D1_PRCUNI==NIL,0,D1_PRCUNI))

		dbSelectArea("SB6")
		dbSetOrder(3)
		If ( MsSeek(xFilial("SB6")+cIdentB6+cProduto+"R") )	
			nSaldoB6 := SB6->B6_SALDO
		EndIf

		dbSelectArea(cTabIte)
		dbSetOrder(nOrder)
		dbSeek(xFilial(cTabIte)+cProduto+cNfOri+cSerOri+cItemOri)		
		While ( !Eof() .And. xFilial(cTabIte) == (cTabIte)->(&(cPreIte + "FILIAL")) .And.;
				cProduto == (cTabIte)->(&(cPreIte + "CODPROD")) .And.;
				cNfOri == (cTabIte)->(&(cPreIte + "NFORI")) .And.;
				cSerOri == (cTabIte)->(&(cPreIte + "SERIORI")) .And.;
				cItemOri == (cTabIte)->(&(cPreIte + "ITEMORI")) )
			If ( !Empty(IIF(lDocSaida, M->F2_DOC ,M->C5_NUM)) .And.;
					 IIF(lDocSaida,M->F2_DOC ,M->C5_NUM) != IIF(lDocSaida,("SD2")->D2_DOC,;
					 	("SC6")->C6_NUM ))
				If aScan(aPedido,{|x| x == IIF(lDocSaida,("SD2")->D2_DOC,("SC6")->C6_NUM )}) == 0  .And.;
						 ((cTabIte)->(&(cPreIte + "QUANT"))- IIF(lDocSaida, 0 ,(cTabIte)->C6_QTDFAT > 0))
					aAdd(aPedido,IIF(lDocSaida,("SD2")->D2_DOC ,("SC6")->C6_NUM))
				EndIf
				nSaldoB6 -= ((cTabIte)->(&(cPreIte + "QUANT"))- IIF(lDocSaida,;
					 0,(cTabIte)->C6_QTDFAT))
				nQuant -= ((cTabIte)->(&(cPreIte + "QUANT"))- IIF(lDocSaida,;
					 0,(cTabIte)->C6_QTDFAT))
				nValor -= (cTabIte)->(&(cPreIte + "PRCUNI"))*((cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida,;
					 0,(cTabIte)->C6_QTDFAT))					
			Else
				nSaldoB6 += IIF(lDocSaida, 0 ,(cTabIte)->(&(cPreIte + "QTDFAT")))
				nQuant += IIF(lDocSaida, 0 ,(cTabIte)->(&(cPreIte + "QTDFAT")))
				nValor += (cTabIte)->(&(cPreIte + "PRCUNI"))*;
								IIF(lDocSaida, 0 ,(cTabIte)->(&(cPreIte + "QTDFAT")))
			EndIf
			dbSelectArea(cTabIte)
			dbSkip()
		EndDo

		nUsado := Len(aHeader)
		For nCntFor := 1  To Len(aCols)
			If ( !aCols[nCntFor][nUsado+1] .And. nPNfOri != 0 .And.;
					nPSerOri!= 0 .And.;
					nPItemOri!=0 .And. n <> nCntFor)
				If ( aCols[nCntFor][nPNfOri] 		== cNfOri .And.;
						aCols[nCntFor][nPSerOri]	== cSerOri .And.;
						aCols[nCntFor][nPItemOri]	== cItemOri )
					nQuant -= aCols[nCntFor][nPQtdVen]
					nValor -= aCols[nCntFor][nPPrcVen]*aCols[nCntFor][nPQtdVen]
				EndIf
			EndIf
		Next nCntFor
		
	EndIf
Else
	nQuant := 0
	nValor := 0
	dbSelectArea("SB6")
	dbSetOrder(3)
	If ( MsSeek(xFilial("SB6")+cIdentB6+cProduto+"R",.F.) )
		nQuant := SB6->B6_SALDO - SB6->B6_QULIB
		nValor := ( nQuant * SB6->B6_PRUNIT )
		nSaldoB6 := SB6->B6_SALDO
		dbSelectArea(cTabIte)
		dbSetOrder(nOrder)
		If ( MsSeek(xFilial(cTabIte)+cProduto+cNfOri+cSerOri) )
			While ( !Eof() .And. xFilial(cTabIte)	== (cTabIte)->(&(cPreIte + "FILIAL")) .And.;
					cProduto			== (cTabIte)->(&(cPreIte + "CODPROD")).And.;
					cNfOri			== (cTabIte)->(&(cPreIte + "NFORI"))	.And.;
					cSerOri			== (cTabIte)->(&(cPreIte + "SERIORI")) )
				If  ( cIdentB6 ==  (cTabIte)->(&(cPreIte + "IDENTB6")) )
					dbSelectArea("SF4")
					dbSetOrder(1)
					If ( MsSeek(xFilial("SF4")+SC6->C6_TES) )
						If ( SF4->F4_PODER3 == "D" )
							If ( IIF(lDocSaida, M->F2_DOC != SD2->D2_DOC ,M->C5_NUM != SC6->C6_NUM ))
								If aScan(aPedido,{|x| x == IIF(lDocSaida,("SD2")->D2_NUM ,("SC6")->C6_NUM)}) == 0 .And.;
										((cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida, 0 ,(cTabIte)->C6_QTDFAT) > 0)
									aAdd(aPedido,IIF(lDocSaida,(cTabIte)->D2_DOC ,(cTabIte)->C6_NUM))
								EndIf
								nQuant -= ((cTabIte)->(&(cPreIte + "QUANT"))- IIF(lDocSaida, 0,(cTabIte)->C6_QTDFAT))
								
								nValor -= (((cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida, 0,(cTabIte)->C6_QTDFAT)) * SB6->B6_PRUNIT)
								nQtdPed += (cTabIte)->(&(cPreIte + "QUANT"))
							Else
								nQuant += IIF(lDocSaida, 0,(cTabIte)->C6_QTDFAT)
								nValor += IIF(lDocSaida, 0,(cTabIte)->C6_QTDFAT) * SB6->B6_PRUNIT
								If lDocSaida
									If SC6->C6_QTDFAT > 0
										nQtdPed += SC6->(C6_QUANT - C6_QTDFAT)
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
				dbSelectArea(cTabIte)
				dbSkip()
			EndDo
		EndIf
		nUsado := Len(aHeader)
		For nCntFor := 1  To Len(aCols)
			If ( !aCols[nCntFor][nUsado+1] .And. nPIdentB6 != 0 )
				If ( aCols[nCntFor][nPIdentB6] == cIdentB6 ) .And. cProduto == aCols[nCntFor][nPProduto]
					dbSelectArea("SF4")
					dbSetOrder(1)
					If ( MsSeek(xFilial("SF4")+aCols[nCntFor][nPTes])  )
						If ( SF4->F4_PODER3 == "D" )
							nQuant -= aCols[nCntFor][nPQtdVen]
							nValor += aCols[nCntFor][nPQtdVen]*SB6->B6_PRUNIT
							nQtdCols += aCols[nCntFor][nPQtdVen]
						EndIf
					EndIf
				EndIf
			EndIf
		Next nCntFor
	Else
		dbSelectArea("SB6")
		dbSetOrder(2)
		MsSeek(xFilial("SB6")+cProduto+cCliFor+"R")
		
		While ( !Eof() .And.	xFilial("SB6")	==	SB6->B6_FILIAL .And.;
				cProduto			== SB6->B6_PRODUTO .And.;
				cCliFor			== SB6->B6_CLIFOR .And.;
				"R"				==	SB6->B6_PODER3 )
			If !(	( M->C5_TIPO == "B" .And. SB6->B6_TPCF != "F") .Or.;
					( M->C5_TIPO == "N" .And. SB6->B6_TPCF != "C") )
				nSaldoB6 += SB6->B6_SALDO
				nQuant += ( SB6->B6_SALDO - SB6->B6_QULIB )
				nValor += ( SB6->B6_SALDO - SB6->B6_QULIB )*SB6->B6_PRUNIT
			EndIf
			dbSelectArea("SB6")
			dbSkip()
		EndDo

		dbSelectArea(cTabIte)
		dbSetOrder(nOrder)
		If ( MsSeek(xFilial(cTabIte)+cProduto+cCliFor) )
			While ( !Eof() .And. xFilial(cTabIte)	== (cTabIte)->C6_FILIAL .And.;
					cCliFor	== (cTabIte)->(&(cPreIte + "PESSOA")) .And.;
					cProduto == (cTabIte)->(&(cPreIte + "CODPROD")) )
				dbSelectArea("SF4")
				dbSetOrder(1)
				MsSeek(xFilial("SF4")+(cTabIte)->(&(cPreIte + "TES")))
				If ( SF4->F4_PODER3 == "D" )
					If ( M->C5_NUM != (cTabIte)->C6_NUM )
						nSaldoB6 -= (cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida, 0,;
							(cTabIte)->C6_QTDFAT)
						nQuant -= ((cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida, 0,;
							(cTabIte)->C6_QTDFAT))
						nValor -= ((cTabIte)->(&(cPreIte + "QUANT")) - IIF(lDocSaida, 0,;
							(cTabIte)->C6_QTDFAT))*(cTabIte)->(&(cPreIte + "PRCUNI"))
					ElseIf !lDocSaida
						nSaldoB6 += SC6->C6_QTDFAT
						nQuant += SC6->C6_QTDFAT
						nValor += SC6->C6_QTDFAT*SC6->C6_PRCUNI
					EndIf
				EndIf
				dbSelectArea(cTabIte)
				dbSkip()
			EndDo
		EndIf
		nUsado := Len(aHeader)
		For nCntFor := 1  To Len(aCols)
			If ( !aCols[nCntFor][nUsado+1] .And. nPIdentB6 != 0 )
				dbSelectArea("SF4")
				dbSetOrder(1)
				If ( MsSeek(xFilial("SF4")+aCols[nCntFor][nPTes])  )
					If ( SF4->F4_PODER3 == "D"  )
						nQuant -= aCols[nCntFor][nPQtdVen]
						nValor -= aCols[nCntFor][nPQtdVen]*aCols[nCntFor][nPPrcVen]
						nQtdCols += aCols[nCntFor][nPQtdVen]
					EndIf
				EndIf
			EndIf
		Next nCntFor
	EndIf
EndIf
RestArea(aAreaSB6)
RestArea(aAreaSF4)
IIF(lDocSaida, RestArea(aAreaSD2),RestArea(aAreaSC6))
RestArea(aAreaSD1)
RestArea(aArea)
Return({NoRound(nQuant, 5),ROUND(nValor, 2), "", 0,nQtdCols, nQtdPed, nSaldoB6})

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ValidLinhaPC³ Autor ³Adalton Martins Gomes³ Data ³09.10.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Validação de Linhas do item do Pedidos de Vendas³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ValidLinhaPC(ExpA1,ExpA2)			 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array do aCols do pedido de vendas				  ³±±
±±³			 ³ ExpA2 = Array do aHeader do Pedido de vendas				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SM4M010   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValidLinhaPC(aCols,aHeader,n,c5Tipo,cCliFor,lDocSaida)
Local aArea:=Getarea()
Local aPedido   := {}

Local lRetorno:=.T.  
        
Local nValor   	:= 0
Local nValorTot   := 0
Local nQtdVen:=0
Local nPrcVen:=0
Local nValDesc:=0
Local nX:=0              
Local nUsado    := Len(aHeader)
Local nCntFor:=0
Local nPosTES:=MAX(aScan(aHeader,{|x| AllTrim(x[2])=="C6_TES"}),aScan(aHeader,{|x| AllTrim(x[2])=="D2_TES"}))
Local nPosLocal:=MAX(aScan(aHeader,{|x| AllTrim(x[2])=="C6_LOCAL"}),aScan(aHeader,{|x| AllTrim(x[2])=="D2_LOCAL"}))

Local cTipo:=""
Local cProduto:=""          
Local cAviso:=""
Local cTipoOr:=""
Local nDesconto
             
DEFAULT lDocSaida := .F.
             
If !(aCols[n][Len(aCols[n])])
	For nCntFor := 1 To nUsado
		Do Case
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_QUANT" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_QUANT" )
			nQtdVen		:= aCols[n][nCntFor]
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_PRCUNI" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_PRCUNI" )
			nPrcVen 	:= aCols[n][nCntFor]
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_TOTAL" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_TOTAL" )
			nValor 		:= aCols[n][nCntFor]
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_VALDESC" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_VALDESC" )
			nValDesc	 := aCols[n][nCntFor]			
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_CODPROD" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_CODPROD" )
			cProduto	:= aCols[n][nCntFor]                 
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_IDENTB6" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_IDENTB6" )
			cIdentB6	:= aCols[n][nCntFor]
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_NFORI" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_NFORI" )
			cNfOrig		:= aCols[n][nCntFor]			
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_SERIORI" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_SERIORI" )
			cSerieOri	:= aCols[n][nCntFor]		
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_DESCONT" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_DESCONT" )
			nDesconto   := aCols[n][nCntFor]
		Case ( AllTrim(aHeader[nCntFor][2]) == "C6_ITEMORI" ).or.( AllTrim(aHeader[nCntFor][2]) == "D2_ITEMORI" )
			cItemOri	:= aCols[n][nCntFor]
		EndCase				
	next	       
	                    
	nValorTot := (nPrcVen*Round(nQtdVen,4))-nValDesc
	Do Case
		Case c5Tipo == "1"
			cTipo := "N"
		Case c5Tipo == "2"
			cTipo := "D"
		Case c5Tipo == "3"
			cTipo := "C"
		Case c5Tipo == "4"
			cTipo := "B"			
		Case c5Tipo == "6"
			cTipo := "I"
		Case c5Tipo == "7"
			cTipo := "P"
	EndCase
		
//		 ("SF4")->(DbSetOrder(1))
//       ("SF4")->(DbSeek(xFilial("SF4")+aCols[n][nPosTES]))

	IF (c5Tipo=="1".And. SF4TIPOD(aCols[n][nPosTES])=="D")
		cTipoOr:="4"
	ELSE
		cTipoOr:="1"
	ENDIF
	dbSelectArea("SD1")
	dbSetOrder(1) 
	IF !(dbSeek(xFilial("SD1")+cNfOrig+cSerieOri+cCliFor+cTipoOr+cItemOri)) .AND. cTipoOr == "4"
		cTipoOr := "2"
		If !(dbSeek(xFilial("SD1")+cNfOrig+cSerieOri+cCliFor+cTipoOr+cItemOri))
			cTipoOr := "4"
		EndIf
	EndIf
	Do Case
		Case ( AT(cTipo,"DCIP") == 0 .AND.  SF4TIPOD(aCols[n][nPosTES])=="R" ) .Or.;
				((cTipo == "D" .Or. SF4TIPOD(aCols[n][nPosTES])=="D").And. QtdComp(nQtdVen)<>QtdComp(SD1->D1_QUANT))
			If (Round(nValor,2) <> Round(nValorTot,2) ) 
				If Empty(nValDesc)
					HELP(2,"ERRVALTOTIT","O valor total dos itens e diferente do valor total na NF de origem","Verifique o valor do itens!") 
					lRetorno := .F.
				ElseIf SD1->D1_DESCONT <> nDesconto
					HELP(2,"ERRVALTOTIT","O valor total dos itens e diferente do valor total na NF de origem","Verifique o valor do itens!") 
					lRetorno := .F.
				EndIf
			EndIf
			If !SD1->(Found()) .And. SF4TIPOD(aCols[n][nPosTES])=="D"
				Help(2,"A100USARF4", STR0017 + STR0018)//Use a Tecla de Função F4 no campo quantidade
				lRetorno := .F.
			EndIf
		Case cTipo == "D" .And. SF4TIPOD(aCols[n][nPosTES])== "D"    
			If (round(nValor,2) <> Round(SD1->D1_TOTAL-SD1->D1_VALDESC-SD1->(D1_QTDDEV*D1_PRCUNI),2);
			.AND.SF4TIPOD(aCols[n][nPosTES])!= "D") .And.(!SC6->(Found()).Or.((SC6->C6_QUANT-SC6->C6_QTDFAT)>0))
				Help(2,"ERRVALTOTIT","O valor total dos itens e diferente do valor total na NF de origem","Verifique o valor do itens!") 
				lRetorno := .F.
			EndIf
			If !SD1->(Found()) .And. SF4TIPOD(aCols[n][nPosTES])=="D"
				Help(2,"A100USARF4", STR0017 + STR0018)
				lRetorno := .F.
			EndIf
		Case AT(cTipo,"CIP") <> 0
			If ( round(nValor,2) <> round(nPrcVen,2) )
				Help(" ",1,"A410TOTAL_2")
				lRetorno := .F.
			EndIf
	EndCase

	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o saldo do Poder de Terceiro                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( lRetorno .And. SF4TIPOD(aCols[n][nPosTES])== "D" )//SF4->F4_PODER3=="D" )
		aQtdP3 := A410SNfOri(aHeader,aCols,n,cCliFor,cNfOrig,cSerieOri,cItemOri,cProduto,cIdentB6,aCols[n][nPosLocal],"SD1",@aPedido,lDocSaida)
		If ( aQtdP3[1] < 0 )
			If !Empty(aPedido)
				cAviso := ""
				For nX:=1 To Len(aPedido)
					cAviso += aPedido[nX] + " | "
				Next nX
				Aviso( STR0006, STR0007+cAviso, { "Ok" } )
				lRetorno := .F.
			Else
				Help(2,"M3M340USARF4",STR0013,STR0014)
				lRetorno := .F.
			EndIf
		ElseIf aQtdP3[1] == 0
			Help(2,"M3M340USARF4",STR0015,STR0016)
	    	lRetorno := .F.
	    ElseIf aQtdP3[1] < nQtdVen
	    	Help(2,"M3M340USARF4",STR0011,STR0012+Alltrim(ApplyPict("D1_TOTAL",, aQtdP3[1])))
	    	lRetorno := .F.
		EndIf
		if lRetorno
		//Validação Adalton - Não permitir estoque negativo		
			dbSelectArea("SB6")
			dbSetOrder(1)
			If dbSeek(xFilial("SB6")+cProduto+cCliFor+cIdentB6)
				While ( !Eof() .And. xFilial("SB6") == SB6->B6_FILIAL .And.;
						cProduto == SB6->B6_PRODUTO .And.;
						cCliFor == SB6->B6_CLIFOR .And.;
						cIdentB6 == SB6->B6_IDENT)	
					If (SB6->B6_PODER3=="R" )						
						If Len(aQtdP3) > 0 .And. (nQtdVen > aQtdP3[7])
							lRetorno:=.f.
							Help("2","M3M340SALDO",STR0007,STR0008)  //"Quantidade já reservada para pedidos: "###"Saldo em Poder de 3 insuficente."
						EndIf							
					EndIf
					dbSkip()
				EndDo		
			EndIf
	    EndIf
	EndIf
	
	
Endif	            

RestArea(aArea)
return(lRetorno)     
                                                       
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SF4TIPOD()  ³ Autor ³Adalton Martins Gomes³ Data ³16.10.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Tes. Para que a TES da nota atual não seja do mesmo ³±±
±±³          ³TIPO da TES da nota de oritem Ex. Remessa=Remessa;D=D       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SF4TIPOD(ExpC1)         			 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posição da Linha no Acols	  					  ³±±
±±³Parametros³ ExpA1 = aHeader - Itens da Nota							  ³±±
±±³Parametros³ ExpA1 = aCols   - Itens da Nota							  ³±±
±±³Parametros³ ExpC1 = Codigo da Pessoa			   						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ geral   													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                
Function VOrigIgual(n,aHeader,aCols,cPessoa,cTipo)
Local aArea:=GetArea()
Local lRetorno:=.F.                                       
Local cAliasOri:=iif(substr(aHeader[2][2],2,1)=="1","SD1",iif(substr(aHeader[2][2],2,1)=="2","SD2","SC6"))
Local cAliasDes:=iif(substr(aHeader[2][2],2,1)=="1","SD2","SD1")

Local nTes:=max(aScan(aHeader,{|x|AllTrim(x[2])=="D1_TES"}),;
			max(aScan(aHeader,{|x|AllTrim(x[2])=="D2_TES"}),;
				aScan(aHeader,{|x|AllTrim(x[2])=="C6_TES"})))
				
Local nCodProd:=max(aScan(aHeader,{|x|AllTrim(x[2])=="D1_CODPROD"}),;
				max(aScan(aHeader,{|x|AllTrim(x[2])=="D2_CODPROD"}),;
					aScan(aHeader,{|x|AllTrim(x[2])=="C6_CODPROD"})))
					
Local nDoc:=max(aScan(aHeader,{|x|AllTrim(x[2])=="D1_NFORI"}),;
			max(aScan(aHeader,{|x|AllTrim(x[2])=="D2_NFORI"}),;
				aScan(aHeader,{|x|AllTrim(x[2])=="C6_NFORI"})))
Local nSerie:=max(aScan(aHeader,{|x|AllTrim(x[2])=="D1_SERIORI"}),;
			  max(aScan(aHeader,{|x|AllTrim(x[2])=="D2_SERIORI"}),;
				  aScan(aHeader,{|x|AllTrim(x[2])=="C6_SERIORI"})))
				  
//Local nQuant:=aScan(aHeader,{|x|AllTrim(x[2])==SubStr(cAliasDes,2,1)+"_QUANT")})

Local n1:=aScan(aHeader,{|x|AllTrim(x[2])=="D1_ITEMORI"})
Local n2:=aScan(aHeader,{|x|AllTrim(x[2])=="D2_ITEMORI"})
Local n3:=aScan(aHeader,{|x|AllTrim(x[2])=="C6_ITEMORI"})
Local nItem:=0
             
n1:=iif(n1==nil,0,n1)
n2:=iif(n2==nil,0,n2)
n3:=iif(n3==nil,0,n3)

nItem:=max(n1,max(n2,n3))
      
DbSelectarea(cAliasDes)
dbSetOrder(2)           
if DbSeek(xFilial(cAliasDes)+aCols[n][nCodProd]+aCols[n][nDoc]+aCols[n][nSerie]+cPessoa+aCols[n][nItem])
	If (SF4TIPOD((cAliasDes)->(&("D"+substr(cAliasDes,3,1)+"_TES")))!=(SF4TIPOD(aCols[n][nTes])).And.;
		SF4TIPOD((cAliasDes)->(&("D"+substr(cAliasDes,3,1)+"_TES")))$"RD".and.(SF4TIPOD(aCols[n][nTes])$"RD")).or.cTipo=="2"
		lRetorno:=.T.
	ENDIF
else 
	lRetorno:=.T.
endif
RestArea(aArea)    

if !lRetorno
	alert("Tipo de poder de Terceiros na TES da nota fiscal de origem é incompativel com a TES Atual! Verifique o codigo da TES!")
endif

Return(lRetorno)
               
  
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SF4TIPOD()  ³ Autor ³Adalton Martins Gomes³ Data ³16.10.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se a Tes Informada é de Devolução no campo Poder3  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SF4TIPOD(ExpC1)         			 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero da TES a ser verificada 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ geral   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/             
FUNCTION SF4TIPOD(cTes)
Local aArea:=GetArea()
Local cResult:="D"
	DbSelectArea("SF4")
	DBSetOrder(1)
	DbSeek(xFilial("SF4")+cTes)
	cResult:=Alltrim(SF4->F4_PODER3)
	RestArea(aArea)
Return(cResult)
