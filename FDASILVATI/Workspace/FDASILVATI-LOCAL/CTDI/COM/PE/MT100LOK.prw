#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

/*
 ____________________________________________________________________________
|                                                                            |
|Programa  MT100LOK  Autor  Fernando Silva  ºData  02/05/2017                |
|                                                                            |
|Desc.      Ponto de entrada para verificar se a TES movimenta financei      |
|          ro e nao movimenta estoque. Caso essa condicao seja verdadei      |
|          ra a Centro de Custo não pode ser em branco.                      |
|                                                                            |
|Uso       SIGACOM - MATA100 ( Movimentos de Entrada )                       |
|                                                                            |
|                                                                            |
|                                                                            |
|____________________________________________________________________________|
*/

USER FUNCTION MT100LOK()
Local lRet 		:= .T.
Local aAreaSB1 	:= SB1->(GetArea())
Local nPosProd 	:= GDFieldPos("D1_COD")
Local nPedcom	:= GDfieldPos("D1_PEDIDO")
lOCAL nItemPc	:= GDfieldPos("D1_ITEMPC")
Local nQtdNF	:= aCols[n,GDfieldPos("D1_QUANT")]
Local nVunit	:= aCols[n,GDfieldPos("D1_VUNIT")]
Local nQtdPC	:= 0
Local nQuje		:= 0

//ALERT ("ATÉ AQUI NOS AJUDOU O SENHOR!")
//Validação de Revisão de cadastro
// Posiciona no cadastro de produtos para efetuar outras validações.
IF !EMPTY(aCols[n,nPedcom]) 
	IF CUFORIG<>"EX"
		dbSelectArea("SC7")
		dbSetOrder(1)
		dbSeek(xFilial("SC7")+aCols[ n , nPedcom ]+aCols[ n , nItemPc ])
		nQtdPC 	:= SC7->C7_QUANT
		nQuje	:= SC7->c7_QUJE
			
	// Validação da quantidade da nota+quantidade ja entregue com o saldo do Pedido de Compras	
		If (nQtdNF+nQuje)> nQtdPC
			lRet=.F.
			MsgAlert("NÃO SERÁ POSSIVEL PROSSEGUIR, PRODUTO:" + aCols[ n , nPosProd ] + " COM QUANTIDADE MAIOR QUE O PEDIDO!")
		ENDIF
	// Validação do Valor unitário com Valor do Pedido de Compras	
	//	If nVunit <> SC7->C7_PRECO
    //		lRet=.F.
    //		MsgAlert("NÃO SERÁ POSSIVEL PROSSEGUIR, PRODUTO:" + aCols[ n , nPosProd ] + " COM VALOR UNITARIO DIFERENTE DO VALOR DO PEDIDO!")
	//	ENDIF
	ENDIF
ENDIF
//msgalert("Agora funcionou!!")	
	
Return (lRet)