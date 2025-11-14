#INCLUDE "RWMAKE.CH"


User Function(QTDSEGUM)

Local cProd := ''	//Codigo do Produto memoria tabela SUB
Local nConv	:= 0 	//Fator de Conversão tabela SB1 posicione
Local nQtde	:= 0	// Quantidade do Orçamento Tabela SUB memoria
Local nQSeg	:= 0	//Quantidade Calculada Segunda Unidade de Medida
Local cTipo	:= ''	//Tipo da Conversão Cadastro de Produtos SB1


cProd:= M->UB_PRODUTO

nConv := Posicione("SB1",1,xFilial("SB1")+cProd,"B1_CONV")

nQtde := M->UB_Quant

cTipo := Posicione("SB1",1,xFilial("SB1")+cProd,"B1_TIPCONV")

iF (cTipo == 'M')
	