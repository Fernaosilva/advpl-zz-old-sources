#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Ponto     ³  MTA410  ³Felipe Geraldo        ³ Data ³ 14/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Ponto disparado apos a inclusao/alteracao do      ³±±
±±³          ³ pedido de venda, utilizado para venda de consigna-³±±
±±³          ³ do liberar o estoque, pois pode nao haver saldo   ³±±
±±³          ³ no almoxarifado 01, pois a entrada e feita pela   ³±±
±±³          ³ simulacao										 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFat                                           ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³  Motivo da Alteracao           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³21/03/13³256353 ³ Coloquei a variavel n para _ni ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MTA410()


If Inclui .or. Altera
	
	_LibOk   := .F.
	aAreaAnt := {}
	aAreaSC5 := {}
	aAreaSC6 := {}
	
aAreaAnt := GetArea()
aAreaSC5 := SC5->(GetArea())
aAreaSC6 := SC6->(GetArea())
	
	If Altera
		
		dbSelectArea("SC9")
		dbSetOrder(1)
		If dbSeek(xFilial("SC9") + M->C5_NUM)
			
			dbSelectArea("SC6")
			dbSetOrder(1)
			dbSeek(xFilial("SC6") + SC9->C9_PEDIDO + SC9->C9_ITEM)
			
			While SC6->C6_NUM = SC9->C9_PEDIDO
				
				If SC6->C6_TES = "681"
					
					RecLock("SC6",.F.)
					SC6->C6_QTDEMP := 0
					MsUnlock()
					
					dbSelectArea("SBF")
					dbSetOrder(1)
					If dbSeek(xFilial("SBF") + "01" + "0001           " + SC9->C9_PRODUTO)
			
						RecLock("SBF",.F.)
						SBF->BF_QUANT   := SBF->BF_QUANT   - SC9->C9_QTDLIB
						SBF->BF_EMPENHO := SBF->BF_EMPENHO - SC9->C9_QTDLIB
						If SBF->BF_QUANT = 0
							dbdelete()
						EndIf
						MsUnlock()
						
						dbSelectArea("SC9")
						RecLock("SC9",.F.)
						dbdelete()
						MsUnlock()
						
						dbskip()
						Loop
						
					EndIf
					
				Else
					
					dbskip()
					dbSelectArea("SC9")
					Loop
					
				EndIf
			End
		EndIf
	
	EndIf
	
	For _ni := 1 to len(aCols)      //Cristiane 21/03/13
		
		_nPosTes	:= Ascan(aHeader, { |x| Alltrim(x[2]) == "C6_TES"     } )
		_nPosItem	:= Ascan(aHeader, { |x| Alltrim(x[2]) == "C6_ITEM"    } )
		_nPosQtdLib := Ascan(aHeader, { |x| Alltrim(x[2]) == "C6_QTDLIB"  } )
		_nPosQtdVen := Ascan(aHeader, { |x| Alltrim(x[2]) == "C6_QTDVEN"  } )
		_nPosCodPro := Ascan(aHeader, { |x| Alltrim(x[2]) == "C6_PRODUTO" } )
		
		_cTes    	:= ACOLS[_NI][_nPosTes]
		_cItem    	:= ACOLS[_NI][_nPosItem]
		_cQtdLib   	:= ACOLS[_NI][_nPosQtdLib]
		_cQtdVen   	:= ACOLS[_NI][_nPosQtdVen]
		_cCodPro   	:= ACOLS[_NI][_nPosCodPro]
		
		If _cTes = "681"
			
			DbSelectArea("SC9")
			DbSetOrder(1)
			If DbSeek(xFilial("SC9") + M->C5_NUM + _cItem)
				Alert("O item " + _cItem +  " nao pode ser liberado automaticamente pois ja existe um registro no SC9!")
			Else
				DbSelectArea("SBF")
				DbSetOrder(1)
				If DbSeek(xFilial("SBF") + "01" + "0001           " + _cCodPro)
					
					RecLock("SBF",.F.)
					SBF->BF_QUANT := SBF->BF_QUANT + _cQtdVen
					MsUnlock()
					
					ACOLS[_NI,_NPOSQTDLIB] := _cQtdVen
					_LibOk := .T.
				Else
					RecLock("SBF",.T.)
					SBF->BF_FILIAL  := xFilial("SBF")
					SBF->BF_PRODUTO := _cCodPro
					SBF->BF_LOCAL   := "01"
					SBF->BF_LOCALIZ := "0001"
					SBF->BF_QUANT   := _cQtdVen
					MsUnlock()
					
					ACOLS[_NI,_NPOSQTDLIB] := _cQtdVen
					_LibOk := .T.
				EndIf
			EndIf
		
		EndIf
		
	Next
	
	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
	RestArea(aAreaAnt)
	
	If _LibOk
		M->C5_LIBEROK := "S"
	EndIf
	
EndIf

Return(.T.)
