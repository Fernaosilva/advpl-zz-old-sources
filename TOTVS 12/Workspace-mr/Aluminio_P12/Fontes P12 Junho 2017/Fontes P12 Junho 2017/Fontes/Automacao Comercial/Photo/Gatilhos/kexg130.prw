#INCLUDE "Rwmake.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXG130   ºAutor  ³Fernando Machima    º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilho para arredondar os campos de valor unitario, valor º±±
±±º          ³ de desconto e total ao dar desconto no item                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºChamada   ³Gatilho do campo L2_DESC(Localizacoes)                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG130()

Local nPosQuant    := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_QUANT" })
Local nPosDesc     := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_DESC" })
Local nPosPrcTab   := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_PRCTAB" })
Local nPosVlrUnit  := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_VRUNIT" })
Local nPosValDesc  := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_VALDESC" })
Local nPosVlrItem  := aScan(aHeader,{|z| Alltrim(Upper(z[2]))=="L2_VLRITEM" })
Local nPosTes      := Ascan(aHeader,{|x|Trim(x[2])=="L2_TES"})
Local nAliqIVA     := 13
Local _nTotItem    := 0
Local cTesVenda    := ""
Local aTesImpInf   := {}
Local aArea        := GetArea()
Local lCalcImp     := .T.

If cPaisLoc != "BRA" 
    If aCols[n][nPosDesc] > 0
       aCols[n][nPosValDesc]  := Round((aCols[n][nPosPrcTab] * aCols[n][nPosQuant]) * aCols[n][nPosDesc]/100,nDecimais)
	   aCols[n][nPosVlrItem]  := Round(aCols[n][nPosPrcTab] * aCols[n][nPosQuant],nDecimais) - aCols[n][nPosValDesc]
	   aCols[n][nPosVlrUnit]  := Round(aCols[n][nPosVlrItem]/aCols[n][nPosQuant],2)
    EndIf	  
	If cPaisLoc == "SAL"
	    lCalcImp    := SA1->A1_TIPO $ "1|2"
        cTesVenda   := aCols[n][nPosTes]                          	
		aTesImpInf  := TesImpInf(cTesVenda)
		//TES isento de imposto ou IVA 0%
        If (Len(aTesImpInf) == 0 .Or. !lCalcImp .Or. Lj010ImpZero(aTesImpInf)) .And.;
           aCols[n][nPosPrcTab] > 0

            SFB->(DbSetOrder(1))
            If SFB->(DbSeek(xFilial("SFB")+"IVA"))
               nAliqIVA  := SFB->FB_ALIQ
            EndIf    		
		    If aCols[n][nPosDesc] > 0
			   aCols[n][nPosVlrUnit]  := Round((aCols[n][nPosVlrUnit]/(1+(nAliqIVA/100))),nDecimais)
			Else 
			   aCols[n][nPosVlrUnit]  := Round((aCols[n][nPosPrcTab]/(1+(nAliqIVA/100))),nDecimais)			
			EndIf   
            _nTotItem              := Round((aCols[n][nPosVlrItem]/(1+(nAliqIVA/100))),nDecimais)       			
			aCols[n][nPosVlrItem]  := _nTotItem
	        //Acertar o valor total por diferenca de arredondamento. Se a diferenca for maior que 
	        //0.01, Total item = Valor Unit. * Quantidade 
	        If Abs((aCols[n][nPosVlrUnit] * aCols[n][nPosQuant]) - _nTotItem) > 1/(10**nDecimais)
	           aCols[n][nPosVlrItem]  := aCols[n][nPosVlrUnit] * aCols[n][nPosQuant]     
	        EndIf			
            If AllTrim(FunName()) == "LOJA021" .And. Type("lDetalhe")=="U" //Se lDetalhe nao 
               Lj021CalcIV(n)                                                //estah declarada, 
               LJ021GetIp()                                                  //a chamada eh da rotina de Troca
               LJ021Refresh()          	        
		    EndIf		
		EndIf    
	EndIf	   
EndIf

RestArea(aArea)

Return (aCols[n][nPosDesc])
