#INCLUDE "Rwmake.ch"

/*                                   
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF630  ºAutor  ³Fernando Machima    º Data ³  24/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para emissao de Documentos fiscais(NFs,NCC,º±±
±±º          ³NDC,etc). Chamado apos a gravacao de todos os dados do      º±±
±±º          ³documento                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS - Localizacoes                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF630()

Local aArea     := GetArea()
Local aAreaSD1  := {}
Local aAreaAtu  := {}
Local aAreaSB2  := {}
Local aAreaSB1  := {}
Local nQtdAnt := 0
Local nTotAnt := 0
Local nQatuAnt := 0 
Local nVatuAnt := 0

If aCfgNf[1] == 10   //NF Entrada
   aAreaSD1  := SD1->(GetArea())
   aAreaSB1  := SB1->(GetArea())   
   aAreaSB2  := SB2->(GetArea())
   aAreaAtu  := GetArea()     
   DbSelectArea("SD1")
   DbSetOrder(1)
   DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
   While xFilial("SD1") == SD1->D1_FILIAL .And. SD1->D1_DOC+SD1->D1_SERIE == SF1->F1_DOC+SF1->F1_SERIE ;
      .And. SD1->D1_FORNECE+SD1->D1_LOJA == SF1->F1_FORNECE+SF1->F1_LOJA
      
      If SD1->D1_TIPODOC != "10"
         DbSkip()
         Loop
      EndIf
      
      nQtdAnt := SD1->D1_QUANT
      nTotAnt := SD1->D1_TOTAL
      
      DbSelectArea("PC4")
      DbSetOrder(1)
      If DbSeek(xFilial()+SD1->D1_COD+SD1->D1_UM)		//Verifica se o produto possue conversao
	     DbSelectArea("SD1")
	     RecLock("SD1",.F.)
	     Replace SD1->D1_UM    with PC4->PC4_SEGUM
	     Replace SD1->D1_QUANT with IIF(PC4->PC4_TPCONV =="M",nQtdAnt*PC4->PC4_FATCON,nQtdAnt/PC4->PC4_FATCON)
	     Replace SD1->D1_VUNIT with (nTotAnt/SD1->D1_QUANT)
	     MsUnlock()
      
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	     //³Ajusta o saldo do SB2³
	     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	     DbSelectArea("SB2")
	     DbSetOrder(1)
	     If DbSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
	        nQatuAnt := SB2->B2_QATU
		    nVatuAnt := SB2->B2_VATU1
		    RecLock("SB2",.F.)
		    Replace SB2->B2_QATU with (nQatuAnt-nQtdAnt+SD1->D1_QUANT)
		    Replace SB2->B2_CM1  with (nVatuAnt/SB2->B2_QATU)
            MsUnlock()
         EndIf
		
	     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	     //³Ajusta ultimo preco de compra (B1_UPRC) ³
	     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	     DbSelectArea("SB1")
	     DbsetOrder(1)
	     If DbSeek(xFilial("SB1")+SD1->D1_COD)
	        RecLock("SB1",.F.)
		    SB1->B1_UPRC := SD1->D1_VUNIT
		    MsUnlock()
         EndIf
      EndIf
      DbSelectArea("SD1")
      DbSkip()
   End             
   RestArea(aAreaSD1)   
   RestArea(aAreaSB1)   
   RestArea(aAreaSB2)      
   RestArea(aAreaAtu)
EndIf

mv_par01  := mv_par02 := &(aCfgNf[4]+"->"+PrefixoCpo(aCfgNf[4]) + "_DOC")  //Numero do documento
mv_par03  :=  &(aCfgNf[4]+"->"+PrefixoCpo(aCfgNf[4]) + "_SERIE")           //Serie do documento
mv_par05  := 2                                                              //Nao digita os dados do cliente
mv_par06  := 1                                                              //Imprime Servicos    
If aCfgNf[1] == 50  //Remito saida
   mv_par04  := 2  //Saida
   mv_par07  := 3  //Remito
ElseIf aCfgNf[1] == 60  //Remito entrada
   mv_par04  := 1  //entrada
   mv_par07  := 3  //Remito
   mv_par08  := SF1->F1_FORNECE
   mv_par09  := SF1->F1_LOJA
ElseIf aCfgNf[1] == 1 .Or. aCfgNf[1] == 2 .Or. aCfgNf[1] == 3 .Or. aCfgNf[1] == 7 ;
   .Or. aCfgNf[1] == 6 //NF de saida, NDC, NCE, NCP, NDI
   mv_par04  := 2  //saida
   mv_par07  := 1  //NF
ElseIf aCfgNf[1] == 10 .Or. aCfgNf[1] == 4 .Or. aCfgNf[1] == 5 .Or. aCfgNf[1] == 9 ;
   .Or. aCfgNf[1] == 8  //NF de entrada, NCC, NDE, NDP, NCI
   mv_par04  := 1  //entrada
   mv_par07  := 1  //NF
   mv_par08  := SF1->F1_FORNECE
   mv_par09  := SF1->F1_LOJA   
EndIf
If aCfgNf[3]  //Soh imprime se for formulario proprio
   KEXR600()
EndIf   

RestArea(aArea)

Return .T.
