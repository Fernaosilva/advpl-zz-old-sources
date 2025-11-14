//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2RIV    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que Calcula retencao de IVA sobre servico - Mexico³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2RIV (ExpC1,ExpN1,ExpA1)     		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 => Informa a funcao o que tem que ser calculado      ³±± 
±±³          ³          "A" -> Aliquota                                   ³±± 
±±³          ³          "B" -> Base                                       ³±±
±±³          ³          "V" -> Valor                                      ³±± 
±±³          ³ ExpN1 => Qual o item que esta tendo o imposto calculado.   ³±±  
±±³          ³ ExpA1 => Informacoes genercias sobre o produto e os        ³±± 
±±³          ³          impostos incidentes sobre o mesmo.                ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION SM2RIV(cCalculo,nItem,aInfo)

Local aArea  := GetArea()
Local xRet,aItem,cImp,aSX3
Local cAux,nAux:=0,nBase:=0,nAliq:=0,lIsento:=.f.,lALIQ:=.f.,nColTES
Local nCD,nReg,cImpIn,nOrdSFC,aImpRef,nPos
Private cFilSFG := ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ A variavel ParamIxb tem como conteudo um Array[2,?]:          ³
³                                                               ³
³ [1,1] > Quantidade Vendida                     		        ³
³ [1,2] > Preco Unitario                            	        ³
³ [1,3] > Valor Total do Item, com Descontos etc...             ³
³ [1,4] > Valor do Frete Rateado para Este Item ...             ³
³ [1,5] > Array Contendo os Impostos j  calculados, no caso de  ³
³         incidˆncia de outros impostos.                        ³
³ [2,?] > Array xRetosto, Contendo as Informa‡oes do Imposto que³
³         ser  calculado.                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
dbselectarea("SFG")
dbSetOrder(3)

cImp:=aInfo[X_IMPOSTO]
SB1->(DbSeek(xFilial("SB1")+MaFisRet(nItem,"IT_PRODUTO")))
SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))
xRet:=0
   
If SA1->A1_TIPO$"4|6" .and. SA1->A1_IDENT == "2" //pessoa fisica ou "pequeno contribuyente"
	DbSelectarea("SFG")                           // verificando as excecoes fiscais
   	If DbSeek(xFilial("SFG")+cImp) 
   		cFilSFG := xFilial("SFG")
    	While SFG->FG_FILIAL == cFilSFG .And. FG_IMPOSTO == cImp .and. !lAliq
        	cAux:=Alltrim(FG_GRUPO)
            If cAux!=""
               lAliq:=(cAux==alltrim(SB1->B1_CODGRP))
            endif
            cAux:=alltrim(FG_ATIVIDA)
            if cAux!=""
               lAliq:=(cAux==alltrim(SA1->A1_ATIVIDA))
            Endif
            If lAliq
               If !(lIsento:=(FG_TIPO=="1"))
                  nAliq:=FG_ALIQ
               Endif
            Endif
        	dbskip()
		Enddo
   	Endif
   
	if !lIsento
   		cAux := MaFisRet(nItem,"IT_TES")
        If cAux==""
        	cAux:="M->"+Trim(aHeader[nColTes][2])
            cAux:=&cAux
        Endif
        dbselectarea("SFC")
        nOrdSFC:=indexord()
        nReg:=recno()
        dbsetorder(2)
        if dbseek(xFilial("SFC")+cAux+cImp)
        	cImpIn:=FC_INCIMP
            if !lAliq
            	if (SFB->(dbseek(xFilial("SFB")+cImp))) // busca a aliquota padrao
                	nAliq:=SFB->FB_ALIQ
               	endif
            endif
            If cCalculo=="B"
            	If (SFB->(DbSeek(xFilial("SFB")+cImpIn)))
                   nBase:=MaFisRet(nItem,"IT_BASEIV"+SFB->FB_CPOIMP)*(MaFisRet(nItem,"IT_ALIQIV"+SFB->FB_CPOIMP)/100)
                Endif   
            Endif   
        Endif
    endif
    dbsetorder(nOrdSFC)
    dbgoto(nReg)
endif 

Do Case
	Case cCalculo=="B"
    	xRet:=nBase
	Case cCalculo=="A"
    	xRet:=nALiq
	Case cCalculo=="V"
    	nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
        nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
        xRet:=(nAliq * nBase)/100
        cImpIn:=str(xRet,,3)
        xRet:=val(left(cImpIn,len(cImpIn)-1))
EndCase

RestArea(aArea)

Return(xRet)	