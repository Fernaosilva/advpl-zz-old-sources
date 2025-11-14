#INCLUDE "RWMAKE.CH"   
#INCLUDE "KEXF320.CH"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³KEXF320  ³ Autor ³ Fernando Machima      ³ Data ³ 23/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se a devolucao serah feita em Vale ou Dinheiro-Loc.³±±
±±³          ³Guatemala                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³KEXF320() 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Troca(Localizacoes)						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpN1 = Valor devolvido                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF320(_nValorDev)			//Valor a ser devolvido
                   
LOCAL _lRet      := .F.
LOCAL _lContado  := .T.
LOCAL _cCliente  := SL1->L1_CLIENTE
LOCAL _cLoja     := SL1->L1_LOJA
LOCAL _cCondPag  := AllTrim(SL1->L1_CONDPG)
LOCAL _aArea     := GetArea()

//A devolucao pode ser feita em dinheiro ou Vale - Loc. Guatemala
If cPaisLoc == "GUA"
   SA1->(DbSetOrder(1))
   SE4->(DbSetOrder(1))   
   If SA1->(DbSeek(xFilial("SA1")+_cCliente+_cLoja)) .And. IIf(_cCondPag=="CN",.T.,SE4->(DbSeek(xFilial("SE4")+_cCondPag)))
      _lContado  := Empty(SA1->A1_DIASPRA) .And. Empty(SA1->A1_DIAFIXO) .And. Empty(SA1->A1_DIAFIX2) ;
                    .And. IIf(_cCondPag=="CN",.T.,SE4->E4_CORRENT != "S")
   EndIf
   If _lContado 
      If _nValorDev > 0
         //"Atencao"###"Selecione a forma de devolucao ao cliente."###"Vale"###"Dinheiro"      
         _lRet  := Aviso(STR0003,STR0004,{STR0005,STR0006}) == 1
      EndIf
   Else
      _lRet  := .T.      
   EndIf
EndIf

//Se for utilizado Vale como forma de devolucao ao clente, nao deve gerar saida de dinheiro 
//nem excluir os titulos da venda

RestArea(_aArea)

Return (_lRet)