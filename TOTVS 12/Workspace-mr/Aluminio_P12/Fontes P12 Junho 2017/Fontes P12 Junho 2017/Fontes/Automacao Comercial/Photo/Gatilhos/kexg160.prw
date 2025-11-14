#Include "Rwmake.ch"

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXG160  ³ Autor ³ JULIO CESAR        	³ Data ³ 25.03.04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina utilizada no gatilho do campo D2_TES para que o valor³±±
±±³          ³ unitario e o total do item sejam alterados de acordo com o  ³±±
±±³          ³ TES informado pelo usuario.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpN1 := KEXG160(ExpN2,ExpC1,ExpN3,ExpN4)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor unitario ou valor do item       			   ³±±
±±³			 ³ ExpN2 = Valor unitario 								  	   ³±±
±±³			 ³ ExpC1 = Codigo do TES 								  	   ³±±
±±³			 ³ ExpN3 = Quantidade informada para o item     		  	   ³±±
±±³			 ³ ExpN4 = Passo (1 - Valor unitario | 2 - Valor do item)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LocxNF()                					   				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL. 					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³	MOTIVO DA ALTERACAO					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      | 						                   ³±±
±±³              ³        ³      | 						                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function KexG160(nVlUnit,cTES,nQtde,nPasso)

Local lCalcImp   := .F.
Local aTesImpInf := {}
Local nAliqImp   := 0
Local nPrcUnit   := 0
Local nPrcVMerc  := (nVlUnit * nQtde)
Local nDecimais  := MsDecimais(MAFISRET(,'NF_MOEDA'))
Local nPosPerDesc:= aScan(aHeader,{|x| Trim(x[2])=="D2_DESC"})
Local cTipoCliFor:= ""                        
Local aAreaSX7 := SX7->(GetArea())

If nPasso == 1
	cTipoCliFor:= Posicione("SA1",1,xFilial("SA1")+M->F2_CLIENTE+M->F2_LOJA,"A1_TIPO")
	lCalcImp   := cTipoCliFor $ "1|2"
    aTesImpInf := TesImpInf(cTES)

	//TES Isento de Imposto ou IVA 0%
    If (Len(aTesImpInf) == 0 .Or. !lCalcImp .Or. Lj010ImpZero(aTesImpInf))
		SFB->(DbSetOrder(1))
        If SFB->(DbSeek(xFilial("SFB")+"IVA"))
        	nAliqImp  := SFB->FB_ALIQ
        EndIf
        nPrcUnit := Round((nVlUnit/(1+(nAliqImp/100))),nDecimais)
   		MaFisAlt("IT_PRCUNI",nPrcUnit,n)
  	Else
		nPrcUnit := KTransPrc(nVlUnit,M->CESPECIE)
		If nVlUnit <> nPrcUnit          
	   		MaFisAlt("IT_PRCUNI",nPrcUnit,n)
		EndIf
  	EndIf       
ElseIf nPasso == 2
	If MaFisRet(n,"IT_VALMERC") <> nPrcVMerc
		// Zera o desconto dado anteriormente para o produto.
		If MaFisRet(n,"IT_DESCONTO") <> 0
			MaFisAlt("IT_DESCONTO",0,n)  
			If nPosPerDesc > 0
				aCols[n][nPosPerDesc] := 0
			EndIf
		EndIf		
		
		MaFisAlt("IT_VALMERC",nPrcVMerc,n)
	EndIf
EndIf                         
ModxAtuObj()

RestArea(aAreaSX7)
Return(Iif(nPasso==1,nPrcUnit,nPrcVMerc))