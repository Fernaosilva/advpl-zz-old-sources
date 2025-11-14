//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³  Funcao    ³SM4RET    ³ Autor ³ Fernando Machima      ³ Data ³ 22/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Programa que Calcula a retencao (CHILE)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso       ³ Documentos de entrada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM4RET(cCalculo,nItem,aInfo)

Local cFunc  := ""
Local aRet   := {}
Local aArea  := GetArea()

aCountry:= GetCountryList()
cFunc	:= "SM4RET" + aCountry[Ascan( aCountry, { |x| x[1] == cPaisLoc } )][3] 
aRet	:= &( cFunc )(cCalculo,nItem,aInfo,lXFis)

RestArea(aArea)

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³sm4RetCH   ¦ Autor ¦ Lucas			       ¦ Data ¦ 29.04.98³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa que Calcula a retencao (CHILE)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Documentos de entrada                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM4RetCH(cCalculo,nItem,aInfo,lXFis)

Local xRet       := 0
Local nBase
Local nOrdSFC    := 0
Local nRegSFC    := 0
Local nI
Local nPrcVen    := 0
Local nQuant     := 0
Local nPreco     := 0
Local nIVAPubli  := 0
Local nIVALista  := 0
Local nIVADIf    := 0
Local nIVARet    := 0
Local cImpIncid  := ""
Local cTipo      := ""
Local cProd	     := ""
Local lCalc1     := .F.
Local lManual    := .F.
Local aImpRef    := {}
Local aImpVal    := {}

If Type("aCols") == "A"
   //Manual                                                    
   nQuant	:= MaFisRet(nItem,"IT_QUANT")      
   lManual  := .T.
Else              
   //Automatica
   nQuant := MaFisRet(nItem,"IT_QUANT")                  
Endif	
//+-------------------------------------------------------------------+
//¦ Considerar o Tipo do Cliente.                                     ¦
//¦                                                                   ¦
//¦ A => Afecto                                                       ¦
//¦ N => Resp. Nao Afecto  , não gera IVA nas notas                   ¦
//¦ R => Afecto no Retenedor                                          ¦
//+-------------------------------------------------------------------+

dbSelectArea( "SA1" )
cTipo  := SA1->A1_TIPO
lCalc1 := cTipo <> "2"

If lCalc1
    If cCalculo=="B"
       nBase   := MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
       nOrdSFC := (SFC->(IndexOrd()))
       nRegSFC := (SFC->(Recno()))
       SFC->(DbSetOrder(2))
       If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+aInfo[X_IMPOSTO])))
          cImpIncid := Alltrim(SFC->FC_INCIMP)
          If SFC->FC_LIQUIDO=="1"
             nBase-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
          Endif   
       Endif   
       SFC->(DbSetOrder(nOrdSFC))
       SFC->(DbGoto(nRegSFC))   
   EndIf 
   
   If cTipo == "3"  
		If lManual
		   cProd	  := MaFisRet(nItem,"IT_PRODUTO")
		   nPrcVen    := MaFisRet(nItem,"IT_PRCUNI")
		   nQuant     := MaFisRet(nItem,"IT_QUANT")
		Else	
		    cProd     := SB1->B1_CODPROD
		EndIf			
		nPreco  := SB1->B1_PRV1
        Do Case
           Case cCalculo == "B"
	          If !Empty(cImpIncid)
				 aImpRef  := MaFisRet(nItem,"IT_DESCIV")
				 aImpVal  := MaFisRet(nItem,"IT_VALIMP")
				 For nI:=1 to Len(aImpRef)
				    If !Empty(aImpRef[nI])
					   IF Trim(aImpRef[nI][1])$cImpIncid
					      nBase+=aImpVal[nI]
				       Endif
					Endif
				 Next nI	
	          Endif   
              xRet := nBase
           Case cCalculo == "A"
  	          DbSelectArea("SFB")
	          If DbSeek(xFilial("SFB")+aInfo[X_IMPOSTO])
		         xRet := FB_ALIQ
	          Endif
           Case cCalculo == "V"
		      nIVAPubli := NoRound(nPreco/(1+(MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP]))/100),0) 	//Valor de Base Imponible
		      nIVAPubli := NoRound(nIVAPubli * (MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP]))/100,0)    //Valor del IVA al Publico
		      nIVALista := NoRound(nPrcVen * (MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP]))/100,0)  		//Valor del IVA Preco de Lista
		      nIVADIf   := ( nIVAPubli - nIVALista )
		      nIVARet   := NoRound( nIVADif * nQuant )
		      xRet      := nIVARet
        EndCase		
  	EndIf
EndIf
	
Return( xRet )
