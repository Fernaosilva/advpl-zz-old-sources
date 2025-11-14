#INCLUDE "RWMAKE.CH"   
#INCLUDE "KEXF290.CH"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³KEXF290 ³ Autor ³ Fernando Machima      ³ Data ³ 23/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se a devolucao serah feita em Vale ou Dinheiro-Loc.³±±
±±³          ³Guatemala e faz devolucao sempre em Dinheiro-Loc.El Salvador³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³KEXF290() 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Troca(Localizacoes)						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpN1 = Valor devolvido                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF290(nVlrBaixa)
                   
LOCAL lRet       := .T.
LOCAL _lContado  := .T.
LOCAL _nValorDev := 0
LOCAL _cCliente  := SL1->L1_CLIENTE
LOCAL _cLoja     := SL1->L1_LOJA
LOCAL _cCondPag  := AllTrim(SL1->L1_CONDPG)
LOCAL _aArea     := GetArea()

//Devolucao sempre em dinheiro - Loc. El Salvador
//Para devolucao parcial, configurar MV_DEVNCC = 1 
If cPaisLoc == "SAL" .And. lTotal
   aDevol[1][2]  := 0
   aDevol[1][3]  := nVlrTran
   lRet           := .F.
EndIf

//_nValorDev eh igual a zero quando nao foi feita nenhuma baixa dos titulos da venda, ou seja,
//a venda foi paga em cheque, duplicatas etc. que ainda estao pendentes
If cPaisLoc == "GUA" 
   SA1->(DbSetOrder(1))
   SE4->(DbSetOrder(1))   
   If SA1->(DbSeek(xFilial("SA1")+_cCliente+_cLoja)) .And. IIf(_cCondPag=="CN",.T.,SE4->(DbSeek(xFilial("SE4")+_cCondPag)))
      _lContado  := Empty(SA1->A1_DIASPRA) .And. Empty(SA1->A1_DIAFIXO) .And. Empty(SA1->A1_DIAFIX2) ;
                    .And. IIf(_cCondPag=="CN",.T.,SE4->E4_CORRENT != "S")
   EndIf
   If _lContado
      _nValorDev := nVlrBaixa
      If _nValorDev == 0
         //Se for devolvida em dinheiro deve preencher o array aDevol para gravar no SE5
         //"Atencao"###"Selecione a forma de devolucao ao cliente."###"Vale"###"Dinheiro"
         If Aviso(STR0003,STR0004,{STR0005,STR0006}) == 1
            aDevol[1][2]  := 0
            aDevol[1][3]  := nVlrTran
         EndIf   
      EndIf            
   EndIf
   lRet  :=  .F.
EndIf

//Se for utilizado Vale como forma de devolucao ao clente, nao deve gerar saida de dinheiro 
//nem excluir os titulos da venda
//aDevol eh um array Private no LOJA021A que contem o valor a ser devolvido em todas as moedas do sistema
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                 ****** Descric„o do Array aDevol *******               ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ Dimensoes  ³ Descric„o						 					       ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ 	  1	   ³ Nome da Moeda		     		   						   ³
//³ 	  2	   ³ Saldo da Devolucao					 					   ³
//³ 	  3	   ³ Valor efetivamente devolvido (usuario vai informar )	   ³
//³ 	  4	   ³ Somatorio da devolucao convertido para a moeda corresp.   ³
//³ 	  5	   ³ Contem o valor original da devolucao (backup)      	   ³
//³ 	  6	   ³ Moeda                                           		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

RestArea(_aArea)

If cPaisLoc=="NIC"    // Nao existe devolucao do valor pago para a Nicaragua de forma automatica
	lRet  :=  .F.
EndIf

	

Return (lRet)
