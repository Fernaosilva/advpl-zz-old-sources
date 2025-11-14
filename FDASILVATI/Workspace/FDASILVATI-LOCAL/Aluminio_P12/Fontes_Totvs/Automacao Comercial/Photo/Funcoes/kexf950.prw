#include "rwmake.ch"  

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KEXF950  ³ Autor ³ Paulo Augusto         ³ Data ³ 04/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa para acertar os valores unitarios, valores de des- ³±±
±±³          ³ conto e valores totais qdo existe um sinal antecipado e eh ³±±
±±³          ³ dado desconto no total da venda                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF950(lFinalVend)
 
Local _lTemSinal   := .F.
Local _nPosVlrIt   := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_VLRITEM" })
Local _nI          := 0
Local _nVltotIt    := 0
Local _nRndFat     := MsDecimais(nMoedaCor)
Local _nRndItem    :=	If(_nRndFat==0,_nRndFat,TAMSX3("L2_VRUNIT")[2]) //So ira ser zero nos casos em que a moeda corrente nao possui decimais
Local _nVlrItem    := 0
Local _nVlMercAux  := 0
Local _nVlrSinal   := 0
Local _aArea       := GetArea()
Local _nRegis := 0

If cPaisLoc <> "BRA" .And. SL1->L1_DESCONT > 0 .And. GETMV("MV_IMFISC") == "F" .And. _nPosVlrIt > 0 .And. FunName() == "LOJA010"
   For _nI := 1 to Len(aCols)
	  If !(aCols[_nI][Len(aCols[_nI])])
		 If aCols[_nI][_nPosVlrIt] > 0 
			_nVltotIt +=aCols[_nI][_nPosVlrIt]
		 Else
		    _nVlrSinal  := aCols[_nI][_nPosVlrIt]
			_lTemSinal := .T.  //Item negativo eh sinal
		 Endif
	  EndIf	
   Next _nI
   
   //O acerto somente eh feito se houver sinal na venda como item negativo
   If _lTemSinal 
	  dbSelectArea("SL2")
   	  dbSetorder(1)
	  dbSeek(xFilial("SL2") + SL1->L1_NUM)
	 _nRegis := Recno()

	  While SL2->L2_FILIAL == xFilial("SL2") .And. SL2->L2_NUM == SL1->L1_NUM .And. !Eof()
		 _nVlritem:= 	SL2->L2_VLRITEM + SL2->L2_DESCPRO
		 //Despreza o sinal
	     If _nVlritem < 0
			dbSkip( )
			Loop
		 EndIf
		 Reclock("SL2",.F.)		
		 SL2->L2_DESCPRO := If(SL1->L1_DESCONT > 0 ,Round(SL1->L1_DESCONT*(_nVlritem/(_nVltotIt + SL1->L1_CREDITO)),_nRndFat),0)		
		 // Subtrai do Valor Total dos itens (VlrUnit*Qtd)
		 If SL2->L2_DESCPRO > 0			
			SL2->L2_VLRITEM := _nVlritem - SL2->L2_DESCPRO									
			IF GetMv("MV_ARREFAT") == "S"
				SL2->L2_VRUNIT := Max(Round( SL2->L2_VLRITEM / SL2->L2_QUANT , _nRndItem ),1/(10^_nRndItem))
			Else
				SL2->L2_VRUNIT := Max(NoRound( SL2->L2_VLRITEM / SL2->L2_QUANT , _nRndItem ),1/(10^_nRndItem))
			EndIf			
		 Endif                      
		 _nVlMercAux +=	SL2->L2_VLRITEM		
		 MsUnlock()
		 
		 dbSkip()	
	  EndDo
	
	  SL1->(RecLock("SL1",.F.))
	  SL1->L1_VLRTOT   := (_nVlMercAux + nValTotIV) + _nVlrSinal  //Soma o sinal porque jah estah negativo
	  SL1->L1_VALBRUT  := SL1->L1_VLRTOT
	  SL1->L1_VALMERC  := _nVlMercAux + _nVlrSinal
	  SL1->L1_VLRLIQ   := SL1->L1_VALMERC
	  SL1->(MsUnlock())
	   
      Lj010AjImps(_nRegis,_nVlMercAux,SL1->L1_DESCONT)   //Recalcula os impostos variaveis
   EndIf	  

EndIf

RestArea(_aArea)

Return()	        
