#include "RWMAKE.CH"
#include "KEXG030.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXG030   ºAutor  ³Cleber de L. Souza  º Data ³  07/25/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gatilho para etualizar o campo de Total da aCols            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine Lopes - 06/12/00                           º±±
±±º          ³ Inclusao da seguinte Validacao: Nao e possivel vender o    º±±
±±º          ³ produto com um preco menor do que o preco da tabela utili- º±±
±±º          ³ zada para o cliente escolhido.                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXG030() 

Local    nPos    := 0
Local    nPos1   := 0  
Local    nPreco  := 0
Local	 cTabela := "1"
Local     _aEnv   := {},nPos3,nPos4,nPos5
Local    nI 
Local aAreaSX7 := SX7->(GetArea())

Private  nTotal1 := CRIAVAR("PA2_VRUNIT")

nPos :=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "TOTAL"})
nPos1:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_QUANT"})
nPos2:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA2_PRODUT"})

If Alltrim(FunName()) == "KEXA161"
	nPos3 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_ENVELO"})
	nPos4	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_CODCLI"})
	nPos5	 	:=aScan(aHeader,{ |x| UPPER(AllTrim(x[2])) == "PA1_LOJA"})
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1") + aCols[N,nPos4] + aCols[N,nPos5])	
Else
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1") + cCodCli + cLoja)
EndIf

dbSelectArea("SB0")
dbSetOrder(1) 
If dbSeek(xFilial("SB0") + aCols[N,nPos2])

	nPreco := VERTAB(2)	// 2 - Retorna o Preco de Tabela de acordo c/ posicionamento em SA1.
							// 1 - Retorna o numero da Tabela que esta sendo utilizada
							// 0 - Retorna o Preco da Tabela Padrao conf. parametro "MV_TABPAD" 
   If M->PA2_VRUNIT < nPreco
      MsgAlert(STR0001)
      RestArea(aAreaSX7)
      Return(.f.)
   EndIF
   If Alltrim(FunName()) == "KEXA161"
   	If M->PA2_VRUNIT == 0
   		MsgAlert(STR0002)		//"Preco nao pode ser igual a zero!"
   		RestArea(aAreaSX7)
	   	Return(.F.)
	   EndIf
   EndIf
EndIf  

nTotal1        := Round(aCols[N,nPos1] * M->PA2_VRUNIT,2)
aCols[N,nPos] := ALLTRIM(STR(nTotal1,11,2))

nTotal := 0
If Alltrim(FunName()) # "KEXA161"	//Se nao for precificacao por lote soma o total do servico
	For nI := 1  to Len(aCols)
		If !Empty(aCols[nI,nPos]) .And. aCols[nI,Len(aHeader)+1] == .f.
			nTotal  := nTotal + Val(aCols[nI,nPos])
		EndIf
	Next nI
Else	//Se for precificacao por lote soma quantidade de envelopes
	For nI := 1 to Len(aCols)
		If aCols[nI,Len(aHeader)+1] == .f.
			If Ascan(_aEnv, { |x| x[1] = aCols[nI,nPos3]+aCols[nI,nPos4]+aCols[nI,nPos5] } ) # 0
				AADD(_aEnv,{aCols[nI,nPos3]+aCols[nI,nPos4]+aCols[nI,nPos5]})
				nTotal := nTotal + 1
			EndIf
		EndIf
	Next nI
EndIf

ObjectMethod(oTotal,"SetText(nTotal)")

RestArea(aAreaSX7)
Return(.t.)