/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TDCEE007 ³ Autor ³ Antonio Cordeiro      ³ Data ³julho/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Carrega valores para itens da nota  fiscal atraves do mov. ³±±
±±³          ³ provisorio.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template Estoque Combustiveis                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"   

Template Function TDCEE007()   
Local _aArea		:= GetArea()

Local _nPosX_TQ   := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_TQ"})
Local _nPosX_ENT  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_ENT"})
Local _nPosT_TA   := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_T_TEMPA"})
Local _nPosT_TT   := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_T_TEMPT"})
Local _nPosT_FATCO:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_FAT"})
Local _nPosQTD20G := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_QTD1"})
Local _nPosQuant  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_QUANT"})
Local _nPosT_DENSA:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_T_DENSA"})
Local _nPosT_QTAMB:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_APUR"})
Local _nPosX_VIA  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_VIA"})
Local _nPosLocal  := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_LOCAL"})
Local _nPosCod    := aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_COD"})
Local _nPosX_ATUTQ:= aScan(aHeader,{|x| Upper(alltrim(x[2])) == "D1_X_ATUTQ"})

dbSelectArea("SD3")
dbOrderNickName("DCLSD3_01")
IF dbSeek(xFilial()+M->D1_T_DPROV+"PR"+" ")
   Acols[N,_nPosX_TQ]   := SD3->D3_X_TQ
   Acols[N,_nPosX_ENT]  := SD3->D3_EMISSAO
   Acols[N,_nPosT_TA]   := SD3->D3_T_TEMPA
   Acols[N,_nPosT_TT]   := SD3->D3_T_TEMPT
   Acols[N,_nPosT_FATCO]:= SD3->D3_T_FATCO
   Acols[N,_nPosQTD20G] := SD3->D3_QUANT
   Acols[N,_nPosT_DENSA]:= SD3->D3_T_DENSA
   Acols[N,_nPosT_QTAMB]:= SD3->D3_T_QTAMB
   Acols[N,_nPosLocal]  := SD3->D3_LOCAL
   Acols[N,_nPosX_VIA]  := "02"
   Acols[N,_nPosX_ATUTQ]:= "S"
ENDIF
RestArea(_aArea)
Return(M->D1_T_DPROV)

