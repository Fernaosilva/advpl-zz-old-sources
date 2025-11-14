#include "PROTHEUS.CH"       

#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5
//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³sm4RIVA  ºAutor  ³Julio Cesar         º Data ³  19/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retencao de IVA                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM4RIVA(cCalculo,nItem,aInfo)

LOCAL cFunct
LOCAL aRet
LOCAL aCountry // Array de Paises nesta forma : // { { "BRA" , "Brasil", "BR" } , { "ARG" , "Argentina","AR"} ,
LOCAL aArea 	:= GetArea()

aCountry:= GetCountryList()
cFunct	:= "sm4RIVA" + aCountry[Ascan( aCountry, { |x| x[1] == cPaisLoc } )][3] // retorna pais com 2 letras
aRet	:= &( cFunct )(cCalculo,nItem,aInfo)

RestArea( aArea )

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³sm4RIVACO ºAutor  ³Denis Martins       º Data ³  02/17/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calculo da Retencao de IVA - Esse imposto e calculado sobre º±±
±±º          ³o Imposto de Valor Agregado                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM4RIVACO(cCalculo,nItem,aInfo)

Local nVlImpostoIVA := 0
Local nBase   := 0
Local nAliq   := 0 
Local nOrdSFC, nRegSFC, nPos
Local aRefImp
Local xRet    := 0
Local lRet    := .F.
Local lRetCF  := .T.                               
Local cZonFis := ""                                      
Local cTes
Local cRetIVA := ""
Local cCFO    := ""

SF4->(DbSeek(xFilial("SF4")+MaFisRet(nItem,"IT_TES")))
cCFO := SF4->F4_CF
SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))
cTipoCliFor:= SA1->A1_TIPO
cRetIVA	   := SA1->A1_RETIVA
cZonFis    := SA1->A1_EST
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se e Persona Tipo Nartural                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoCliFor == "3"  //Natural
	lRetCF := .F.
Else
	lRetCF := .T.
Endif
If cRetIVA == "1"  //Ag. Retenc.
	lRet := .T.
Endif

If lRet .And. lRetCF
	dbSelectArea("SFB")
	dbSetOrder(1)
	If dbSeek(xFilial("SFB")+aInfo[X_IMPOSTO])
		If cCalculo$"BA"
			If cCalculo=="B"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Localiza o valor do imposto do IVA³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  		    DbSelectArea("SFC")
				nRegSFC := Recno()
				nRegSFB := SFB->(Recno())
				nOrdSFC := IndexOrd()
				DbSetOrder(2)
				cTes    := MaFisRet(nItem,"IT_TES")
				aRefImp := MaFisRelImp("MT100",{"SD2"})
	
				DbSeek(xFilial("SFC")+cTes+"IV")
				cAux := Substr(FC_IMPOSTO,1,2)
				While FC_COD==cTes .And. cAux=="IV"
				    If FC_IMPOSTO<>aInfo[X_IMPOSTO]
				       If (SFB->(DbSeek(xFilial("SFB")+SFC->FC_IMPOSTO)))
					      nPos := Ascan(aRefImp,{|x| x[3]=="IT_VALIV"+SFB->FB_CPOIMP})
	 				      If nPos > 0
						     nVlImpostoIVA += MaFisRet(nItem,aRefImp[nPos,3])
					      Endif
					   Endif   
					Endif   
				    DbSkip()
					cAux := Substr(FC_IMPOSTO,1,2)
				Enddo
				DbSetOrder(nOrdSFC)
				DbGoto(nRegSFC)
				SFB->(DbGoto(nRegSFB))
			Endif       
			DbSelectArea("SFB")
			If SFB->FB_TABELA == "2"
				nAliq := SFB->FB_ALIQ
				nBase := nVlImpostoIVA
			Else
				dbSelectArea("SFG")
				dbSetOrder(5)
				dbSeek(xFilial("SFG")+aInfo[X_IMPOSTO]+cCFO+cZonfis)
				If Found()
					nBase := ( SFG->FG_PERC/100 )
					nBase := nVlImpostoIVA * nBase
					nAliq := SFG->FG_ALIQ
					//   Efectua el Cálculo de la Retencao, Base de Calculo IVA   ¦
				Else
					lRet := .F.
				Endif
			Endif
		Else
			lRet:=.T.
		Endif
	Endif
	If lRet
		Do Case
			Case cCalculo=="A"
				xRet := nAliq
			Case cCalculo=="B"
				xRet := nBase
			Case cCalculo=="V"
				nAliq := MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
				nBase := MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
				xRet  := Round(nBase * (nAliq/100),2)
		EndCase
	Endif
Endif

Return(xRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM4RIVAPA ºAutor  ³Julio Cesar         º Data ³  19/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calculo da Retencao de IVA - Esse imposto e calculado sobre º±±
±±º          ³o Imposto de Valor Agregado                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Paraguay                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                
Static Function SM4RIVAPA(cCalculo,nItem,aInfo)

Local xRet:=0,nIVAItem:=0
Local nBase,nAliq,nOrdSFC,nRegSFC,nOrdSFG,nRegSFG,nDesconto
Local nPos,cTes,nRegSFB
Local aRefImp
Local cRetIVA
Local nC
Local lRet := .T.

nBase :=0
nAliq :=0
nDesconto:= 0

SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))
cRetIVA	    := SA1->A1_RETIVA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se e Agente de Retencao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cRetIVA == "1" 
	dbSelectArea("SFB")
	dbSetOrder(1)
	If dbSeek(xFilial("SFB")+aInfo[X_IMPOSTO])
		If cCalculo$"BA"
			If cCalculo=="B"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Localiza o valor do imposto do IVA³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SFC")
				nRegSFC:=Recno()
				nRegSFB:=SFB->(Recno())
				nOrdSFC:=IndexOrd()
				DbSetOrder(2)
				cTes   :=MaFisRet(nItem,"IT_TES")
				aRefImp:=MaFisRelImp("MT100",{"SD2"})	
				If DbSeek(xFilial("SFC")+cTes+"IVA")
					If (SFB->(DbSeek(xFilial("SFB")+SFC->FC_IMPOSTO)))
						IF (nPos := Ascan(aRefImp,{|x| x[3]=="IT_VALIV"+SFB->FB_CPOIMP})) > 0
							nIVAItem += MaFisRet(nItem,aRefImp[nPos,3])
						Endif
					Endif
				Endif
				If nIVAItem > 0
				   nBase := (MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+;
						     MaFisRet(nItem,"IT_DESPESA")) * (If(SFC->FC_BASE>0,SFC->FC_BASE / 100,1))				
				   SFG->(DbSetOrder(5))
				   If SFG->(DbSeek(xFilial("SFG")+aInfo[X_IMPOSTO])) .And. (nBase > SFG->FG_IMPORTE)				
					  If DbSeek(xFilial("SFG")+MaFisRet(nItem,"IT_TES")+aInfo[X_IMPOSTO])
						 If SFC->FC_LIQUIDO=="1"
							nDesconto := If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
						    nBase     -= nDesconto
						 EndIf
					  EndIf				            
				   Else
				      lRet  := .F.	  
				   EndIf	  
				Endif
				DbSetOrder(nOrdSFC)
				DbGoto(nRegSFC)
				SFB->(DbGoto(nRegSFB))
			Else
			    nAliq := SFB->FB_ALIQ
			Endif
		Endif
	Endif
	If lRet
	   Do Case
	      Case cCalculo=="A"
	         xRet := nAliq
	      Case cCalculo=="B"
	         xRet := nBase
	      Case cCalculo=="V"
	         nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
		     nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
		     DbSelectArea("SFG")
	         nRegSFG:=Recno()
		     nOrdSFG:=IndexOrd()
		     DbSetOrder(5)     
		     cTes   :=MaFisRet(nItem,"IT_TES")	
		     If DbSeek(xFilial("SFG")+aInfo[X_IMPOSTO]) .and. (MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+;
		        MaFisRet(nItem,"IT_DESPESA") > SFG->FG_IMPORTE)
			    xRet := Round(nBase * nAliq/100,2)
	         EndIf
		     DbSetOrder(nOrdSFG)
		     DbGoto(nRegSFG)
	   EndCase
	EndIf   
Endif    

Return( xRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³sm4RIVACH ºAutor  ³Fernando Machima    º Data ³  04/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calculo da Retencao de IVA - Esse imposto e calculado sobre º±±
±±º          ³o Imposto de Valor Agregado                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SmallERP - Chile                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                    
Static Function SM4RIVACH(cCalculo,nItem,aInfo)

Local nAliqIVA   := 0
Local nPrcUni    := 0
Local nQuant     := 0
Local nIVAPubl   := 0
Local nIVALista  := 0
Local nDifIVA    := 0
Local cCliente   := ""
Local cTipo      := ""
Local cProduto   := ""
Local cMoeda     := M->F2_MOEDA
Local nDecs      := MsDecimais(cMoeda)
Local xRet       := 0

cCliente := MaFisRet(,"NF_CODCLIFOR")
cProduto := MafisRet(nItem,"IT_PRODUTO")
nPrcUni  := MafisRet(nItem,"IT_PRCUNI")
nQuant   := MafisRet(nItem,"IT_QUANT")

DbSelectArea("SFB")
DbSetOrder(1)
If DbSeek(xFilial("SFB")+"IVA")
   nAliqIVA := SFB->FB_ALIQ
Endif

SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1")+cCliente))
   cTipo := SA1->A1_TIPO
EndIf

SB1->(DbSetOrder(1))
If SB1->(DbSeek(xFilial("SB1")+cProduto))
   nPreco := SB1->B1_PRV1
EndIf

If cTipo == "3"  //Afeto com Retencao
	If cCalculo=="A"    
	   xRet  := nAliqIVA
	ElseIf cCalculo=="B"	
	   xRet:=MafisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MafisRet(nItem,"IT_DESPESA")
	ElseIf cCalculo=="V"
       nIVAPubl  := NoRound(nPreco  * (nAliqIVA/100),nDecs)      	//Valor del IVA al Publico
	   nIVALista := NoRound(nPrcUni * (nAliqIVA/100),nDecs)  		//Valor del IVA Preco de Lista
       nDifIVA   := (nIVAPubl - nIVALista)
	   xRet      := NoRound(nDifIVA * nQuant,nDecs)	
	EndIf		
EndIf

Return (xRet)
