#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF210ºAutor  ³Ronaldo Ricardo     º Data ³  25/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para corrigir os valores gravados no SL1 e º±±
±±º		     ³SL2 quando tiver fidelidade.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS 													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXF210(_lFechaVenda)

Local _aAreaSL2 := SL2->(GetArea())
Local nRndFat := MsDecimais(IIF(ValType(nMoedaCor)=="N",nMoedaCor,1))
Local nRndItem	:=	Iif(cPaisLoc=="BRA",TAMSX3("L2_VRUNIT")[2],Iif(TAMSX3("L2_VRUNIT")[2]<=2,nRndFat,TAMSX3("L2_VRUNIT")[2]))

If FunName() $ "LOJA010" .And. !_lFechaVenda .And. _nValFid > 0

	DbSelectArea("SL1")
	RecLock("SL1",.F.)
	If cPaisLoc == "BRA"
		SL1->L1_VLRTOT := SL1->L1_VLRTOT + _nValFid
		SL1->L1_VLRLIQ := SL1->L1_VLRLIQ + _nValFid
		SL1->L1_VALBRUT:= SL1->L1_VALBRUT + _nValFid
		SL1->L1_ENTRADA := nEntrada + _nValFid
	Else	
		SL1->L1_ENTRADA := nEntrada + _nValFid //+ nVlrDesc						
	EndIf	
	MsUnlock()
	
	//Acerto o valor que foi descontado no SL2 quando tiver fidelidade
	If cPaisLoc == "BRA" .And. nVlrDesc > 0
	    // Vou localizar o ultimo item com a ultima possibilidade de gravacao possivel ZZ
		// Se o numero do orcamento for diferente ele se posicionou no proximo, desta forma e so voltar ao Registro Anterior
		dbSelectArea("SL2")
		dbSetOrder(1)
		dbSeek(xFilial("SL2") + SL1->L1_NUM + "ZZ", .T.)
		If SL2->L2_FILIAL+SL2->L2_NUM != xFilial("SL2")+SL1->L1_NUM
			dbSkip(-1)
			RecLock("SL2",.F.)
			SL2->L2_VLRITEM := SL2->L2_VLRITEM + _nValFid
			IF GetMv("MV_ARREFAT") == "S"
				SL2->L2_VRUNIT := Max(Round( SL2->L2_VLRITEM / SL2->L2_QUANT , nRndItem ),1/(10^nRndItem))
			Else
				SL2->L2_VRUNIT := Max(NoRound( SL2->L2_VLRITEM / SL2->L2_QUANT , nRndItem ),1/(10^nRndItem))
			EndIf			
			MsUnlock()			
		EndIf	
	EndIf
EndIf

RestArea(_aAreaSL2)	
Return