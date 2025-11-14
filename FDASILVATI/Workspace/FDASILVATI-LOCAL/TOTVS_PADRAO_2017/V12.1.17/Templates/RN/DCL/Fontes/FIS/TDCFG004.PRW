/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³TDCFG004  ³ Por:Antonio Cordeiro de Moura ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Limpa dados dos itens dos pedidos de venda apos redigitacao³±±
±±³          ³ do codigo do cliente                                       ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustiveis/Fiscal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

Template Function TDCFG004()
Local _nPosTES   	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_TES"})	//preco venda
Local _nPosX_TPOP	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_TPOP"})
Local _nPosX_REGRA	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_X_REGRA"})
Local _nPosPRODUTO	:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_PRODUTO"})
Local _nPosCFOP		:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "C6_CF"})
Local I := 0
Local nAcolsOri := n
Local cNumItem		:= ''
 M->C5_X_CTCLI := SA1->A1_X_CT
CHKTEMPLATE("DCLFIS")
FOR I:=1 TO LEN(aCols)
    n := I
    
   aCols[I,_nPosTES]:=SPACE(3)
   If !Empty(aCols[I,_nPosX_TPOP]) .And. !Empty(aCols[I,_nPosPRODUTO]) 
   		aCols[I,_nPosTES] := T_TDCFG001(.T., @cNumItem)
   EndIf
NEXT   
If  oGetDad <> nil
	oGetDad:ForceRefresh()
EndIf
n := nAcolsOri
Return(SA1->A1_X_CT)
