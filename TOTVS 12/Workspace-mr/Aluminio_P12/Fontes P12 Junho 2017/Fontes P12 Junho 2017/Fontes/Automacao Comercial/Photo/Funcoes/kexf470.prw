#Include "FIVEWIN.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ KEXF470   ³ Autor ³ Almeida               ³ Data ³ 20/09/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Forma  de Pagamento - Venda Balcao                           ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    					                                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Alteracoes³ 		   					                                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ 07/11/00 ³Ronaldo - Inclusao da verificacao do campo A1_DIAFIX2         ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/              
Function KEXF470(aPagamento)

Local aArea       := GetArea()
Local dDataDef    := ddatabase
Local nPgtos      := len(aPagamento)
Local __n         := 0
Local dDia
Local nCarencia   := 0
Local cSimbDup    := "DP "
Local cFormaPad   := GetMv( "MV_FORMPAD")

//If "CORRENTE"$SE4->E4_DESCRI
If SE4->E4_CORRENT == "S"
   // Caso nenhuma das condicoes seja satisfeita ele vai gravar
   // na data atual 
   // Na venda Balcao utiliza o KEXF470.PRW  na Venda Rapida KEXF420.PRW
   nCarencia := Val(Left(SE4->E4_COND,2))
   Do Case
      Case Val(SA1->A1_DIAFIXO) # 0 .Or. Val(SA1->A1_DIAFIX2) # 0
      
            dDataDef := CalcDiaFix(nCarencia)

/*  SUBSTITUIDO PELA FUNCAO ACIMA QUE ESTA NO KEXAFUN, POIS ESTA SENDO CHAMADA DE 3 LUGARES DO SISTEM : KEXF420, KEXF990 E KEXF470            

				//Ronaldo 07/11/00

            dDia := Day(dDataBase)

            If (Val(SA1->A1_DIAFIXO) - dDia) >= nCarencia
               dDataDef := CtoD(StrZero(VAL(SA1->A1_DIAFIXO),2)+SubStr(DtoC(dDataBase),3,6))
            ElseIf (Val(SA1->A1_DIAFIX2) - dDia) >= nCarencia
            	dDataDef := CtoD(StrZero(VAL(SA1->A1_DIAFIX2),2)+SubStr(DtoC(dDataBase),3,6))
            Else
            	dDataDef := CtoD(StrZero(VAL(SA1->A1_DIAFIXO),2)+SubStr(DtoC(LastDay(dDataBase)+1),3,6))
            EndIf
*/                    
           aPagamento:={}
           If cPaisLoc == "BRA"
	           Aadd(aPagamento,{dDataDef,nValorBase,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor})
	       Else
	           Aadd(aPagamento,{dDataDef,nValorBase,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor,dDataBase})	       
	       EndIf    
               
      Case Val(SA1->A1_DIASPRA) # 0  
      
            dDataDef := KEXA650(dDataBase)
            aPagamento:={}
            If cPaisLoc == "BRA"
	            Aadd(aPagamento,{dDataDef,nValorBase,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor})
			Else
	            Aadd(aPagamento,{dDataDef,nValorBase,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor,dDataBase})			
			EndIf	            
 
      otherwise
 
            aPagamento:={}
            If cPaisLoc == "BRA"            
	            Aadd(aPagamento,{dDataDef,nValorBase,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor})
			Else
	            Aadd(aPagamento,{dDataDef,nValorBase,IIF(SE4->E4_FORMA $ "D1|D2|D3|D4|D5|D6|D7|D8|D9",SE4->E4_FORMA,"DP"),nMoedaCor,dDataBase})			
			EndIf	            

      Endcase
           
      //A passagem abaixo tem como objetivo inibir a digitacao
      //da Tela de Numero de Cartao. 
      
      aReceb := {}
      For __n = 1 to len(aPagamento)
          AADD(aReceb,{aPagamento[__n][1],aPagamento[__n][2],aPagamento[__n][3],;
	                ".",".","","","","",.F.,IIf(cPaisLoc == "BRA",nMoedaCor,SL4->L4_MOEDA),;
	                "","","","","","",""})
      Next
Endif

// Compatibiliza com o tratamento realizado na condicao negociada - El Salvador.
If (cPaisLoc == "SAL") .And. (nPgtos > 1) .And. (AllTrim(SE4->E4_FORMA) == AllTrim(cSimbDup))
	For __n := 1 To Len(aPagamento)
		If (AllTrim(aPagamento[__n][3]) == AllTrim(cSimbDup)) .And. (DToS(aPagamento[__n][1]) == DToS(dDataBase))
		   aPagamento[__n][3] := cFormaPad
		EndIf
	Next __n
EndIf

RestArea(aArea)

Return(aPagamento)
