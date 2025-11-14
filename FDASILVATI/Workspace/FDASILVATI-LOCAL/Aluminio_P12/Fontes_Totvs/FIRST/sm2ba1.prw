//Constantes utilizadas nas localizacoes
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º  SM2BA1    º Autor º Fernando Machimaº Data º   22/09/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º                 Programa que calcula o IMEBA1                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe   º SM2BA1                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametrosº                                     			          º±±
±±º         1 º cCalculo                                                  º±±
±±º         2 º nItem                                                     º±±
±±º         3 º aInfo                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno   º aImposto                                                  º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º SmallERP                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2BA1(cCalculo,nItem,aInfo)

Local cImp
Local cAgregBase:=	""
Local xRet      := 0
Local nOrdSFC 
Local nRegSFC
Local nImp
Local nBase     := 0
Local nAliq     := 0
Local nX	    :=0
Local nAliqImpAtu:=	0
Local nIndice	:= 0
Local nVlFicto  := 0
Local nIndAtu		
Local aAgreg    := {}

cImp	    :=	aInfo[1]
nVlFicto	:=	SB1->B1_VLFICTO
cGrp        := Alltrim(SB1->B1_GRPEBA)

DbSelectArea("SFG")
DbSetOrder(8)
If DbSeek(xFilial("SFG")+cImp+cGrp)
	nAliqImpAtu := FG_ALIQ
Else
	Return .T.
EndIf

If nVlFicto > 0 .And. MaFisRet(nItem,"IT_QUANT") > 0
   nBase   :=	nVlFicto*MaFisRet(nItem,"IT_QUANT")
Else	
   nBase   := MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
Endif

nOrdSFC:=(SFC->(IndexOrd()))
nRegSFC:=(SFC->(Recno()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar se a base do imposto eh o LIQUIDO ou o BRUTO,³
//³e a sequencia do imposto atual                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCalculo == "B"
   SFC->(DbSetOrder(2))
   If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+cImp)))
	  If SFC->FC_LIQUIDO=="1"
	     nBase-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
	  Endif   
	  nIndAtu		:=	Val(SFC->FC_ITEM)
   Endif   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Verificar se este imposto pertence a um grupo de impostos, para os quais as bases devem ser ³
   //³calculadas em conjunto, se pertencer, calculo as aliquotas de cada um dos impostos do grupos³
   //³para poder estabelecer a base de cálculo                                                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !Empty(SFC->FC_AGRBASE) .And. nBase > 0
      cAgregBase	:=	SFC->FC_AGRBASE
	  nIndAtu		:=	Val(SFC->FC_ITEM)	
	  SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES") ))
      While SFC->FC_FILIAL == xFilial("SFC") .And. !EOF() .And. SFC->FC_TES ==MaFisRet(nItem,"IT_TES") 
		 If cAgregBase	==	SFC->FC_AGRBASE
		    AAdd(aAgreg,{SFC->FC_ITEM,Posicione("SFB",1,SFC->FC_IMPOSTO,"SFB->FB_CPOLVRO")})
		 Endif
		 SFC->(DbSkip())
      Enddo
	  nAliq	:=	0
	  For nX:= 1 To Len(aAgreg)
	     nIndice	:=	Val(aAgreg[nX][1])
		 If nIndice >= nIndAtu			
		    MaFisCalAl(nIndice,nItem)
		 Endif               
		 nAliq	+=	MaFisRet(nItem,"IT_ALIQIV"+aAgreg[nX][2])
	  Next nX
   Endif
Endif	
		    
SFC->(DbSetOrder(nOrdSFC))
SFC->(DbGoto(nRegSFC))
 
Do Case
   Case cCalculo=="B"
      nBase	:=	nBase /(1+(nAliq/100))
	  xRet  :=  nBase
   Case cCalculo=="A"
      xRet  :=  nAliqImpAtu
   Case cCalculo=="V"
      nImp	:=	MaFisRet(nItem,'IT_BASEIV'+aInfo[X_NUMIMP]) * MaFisRet(nItem,'IT_ALIQIV'+aInfo[X_NUMIMP])/100
      xRet	:=	nImp
EndCase    
	
Return( xRet )
