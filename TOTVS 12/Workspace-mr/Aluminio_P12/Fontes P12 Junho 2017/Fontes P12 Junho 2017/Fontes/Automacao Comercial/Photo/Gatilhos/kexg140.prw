#INCLUDE "Rwmake.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXG140   ºAutor  ³Fernando Machima    º Data ³  14/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gatilho para calcular o preco do produto caso seja isento  º±±
±±º          ³ de IVA(Loc. El Salvador). Chamado do gatilho do L2_TES     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG140()

Local nPosProd   := Ascan(aHeader,{|x|Trim(x[2])=="LR_PRODUTO"}) //JU
Local nPosTes    := Ascan(aHeaderDet,{|x|Trim(x[2])=="LR_TES"}) //JU  
Local nPosQuant  := Ascan(aHeader,{|x|Trim(x[2])=="LR_QUANT"}) //JU
Local nPosPreco  := Ascan(aHeader,{|x|Trim(x[2])=="LR_VRUNIT"}) //JU
Local nPosTotal  := Ascan(aHeader,{|x|Trim(x[2])=="LR_VLRITEM"}) //JU
Local nPosPrcTab := Ascan(aHeaderDet,{|x|Trim(x[2])=="LR_PRCTAB"})  //JU
Local nPosDesc   := Ascan(aHeader,{|x|Trim(x[2])=="LR_DESC"})//JU
Local nPosValDesc:= Ascan(aHeader,{|x|Trim(x[2])=="LR_VALDESC"}) //JU
Local nVlrUnit   := aCols[n][nPosPreco]                          
Local nAliqIVA   := 13
Local _nTotItem  := 0  //Valor do item sem o imposto IVA
Local cProduto   := aCols[n][nPosProd]
Local cTesVenda  := M->LR_TES //JU
Local aTesImpInf := {}
Local aArea      := GetArea()
Local lCalcImp   := .T.

If cPaisLoc == "SAL"                   
    lCalcImp    := SA1->A1_TIPO $ "1|2"
    aTesImpInf  := TesImpInf(cTesVenda)    
    //TES isento de imposto ou IVA 0%
    If (Len(aTesImpInf) == 0 .Or. !lCalcImp .Or. Lj010ImpZero(aTesImpInf)) .And.;
       aColsDet[n][nPosPrcTab] > 0 .And. (AllTrim(cProduto) <> GetMV("MV_SINAPRO"))
       
       SFB->(DbSetOrder(1))
       If SFB->(DbSeek(xFilial("SFB")+"IVA"))
          nAliqIVA  := SFB->FB_ALIQ
       EndIf    
       _nTotItem            := Round((aCols[n][nPosTotal]/(1+(nAliqIVA/100))),nDecimais)       
       aCols[n][nPosPreco]  := Round((aColsDet[n][nPosPrcTab]/(1+(nAliqIVA/100))),nDecimais)
       aCols[n][nPosTotal]  := _nTotItem   
	   aCols[n][nPosDesc]   := 0
	   aCols[n][nPosValDesc]:= 0
	   //Acertar o valor total por diferenca de arredondamento. Se a diferenca for maior que 
	   //0.01, Total item = Valor Unit. * Quantidade 
	   If Abs((aCols[n][nPosPreco] * aCols[n][nPosQuant]) - _nTotItem) > 1/(10**nDecimais)
	      aCols[n][nPosTotal]  := aCols[n][nPosPreco] * aCols[n][nPosQuant]     
	   EndIf
    Else
       aCols[n][nPosPreco]  := aColsDet[n][nPosPrcTab]
       aCols[n][nPosTotal]  := aCols[n][nPosPreco] * aCols[n][nPosQuant]
	   aCols[n][nPosDesc]   := 0
	   aCols[n][nPosValDesc]:= 0
    EndIf   
    //Recalcular os valores para a Dev./Troca
    If AllTrim(FunName()) == "LOJA720" .And. Type("lDetalhe")=="U"  //AllTrim(FunName()) == "LOJA021" .And. Type("lDetalhe")=="U" 
       Lj021CalcIV(n)                                               //Se lDetalhe nao estah declarada, 
       LJ021GetIp()                                                 //a chamada eh da rotina de Troca
       LJ021Refresh()          
    Else   
       lDetalhe  := .F.            
       Lj010Imps()    
    EndIf   
EndIf

RestArea(aArea)

Return (cTesVenda)
