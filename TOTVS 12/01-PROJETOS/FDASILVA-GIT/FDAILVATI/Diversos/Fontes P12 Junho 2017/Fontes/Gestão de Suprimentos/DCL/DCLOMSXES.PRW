#INCLUDE "rwmake.ch"

//------------------------------------------------------
/*/{Protheus.doc} DCLOMSXES
TEMPLATE COMBUSTIVEIS / DCL-EST - Ponto de entrada apos estorno da Nota Fiscal Saida
adaptação da função OMSXEST
@author José Eulálio
@version P12
@since 09/02/2017
/*/
//------------------------------------------------------
Function DCLOMSXES(cCarga,cSeq,cPedido)
Local aArea   := GetArea()
Local cCmpUsr := SuperGetMV("MV_CMPUSR",,"C5_MENNOTA")
Local aLacres := {}
Local aRecD3B := {}
Local cLacres := ""
Local cSeek   := ""
Local nCont   := 0

//-- Validar conteudo parametro MV_CMPUSR
If Empty(cCmpUsr)
	cCmpUsr := "C5_MENNOTA"
EndIf

If SuperGetMv("MV_DCLNEW",.F.,.F.)
	D3B->(dbSetOrder(1)) //D3B_FILIAL+D3B_CODCAR+D3B_SEQCAR+D3B_PEDIDO+D3B_CODPRO+D3B_NROCOM
	cSeek := xFilial("D3B") + cCarga + cSeq + cPedido
	If D3B->(dbSeek(cSeek))
		While D3B->(!Eof() .And. cSeek == D3B_FILIAL + D3B_CODCAR + D3B_SEQCAR + D3B_PEDIDO)
			aAdd(aRecD3B,D3B->(RecNo()))
			If !Empty(D3B->D3B_LACRES)
				//-- Estorno dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
				SC5->(dbSetOrder(1)) //C5_FILIAL+C5_NUM
				If SC5->(dbSeek(xFilial("SC5") + D3B->D3B_PEDIDO))
					RecLock("SC5", .F.)
						&(cCmpUsr) := ""
					MsUnLock()
				EndIf
				//-- Estorno dos lacres usados
				cLacres := D3B->D3B_LACRES
				aLacres := Str2Arr(cLacres,";")
				For nCont := 1 To Len(aLacres)
					DH8->(dbSetOrder(2)) //DH8_FILIAL+DH8_CORLAC+DH8_NROLAC+DH8_CDINST
					If DH8->(dbSeek(xFilial("DH8")+aLacres[nCont]))
						RecLock("DH8", .F.)
							REPLACE DH8_STATUS WITH "L" //-- Livre
						MsUnLock()
					EndIf
				Next nCont
			EndIf
			D3B->(dbSkip())
		EndDo
		//-- Excluir compartimentos
		For nCont := 1 To Len(aRecD3B)
			D3B->(dbGoto(aRecD3B[nCont]))
			RecLock("D3B", .F.)
			dbDelete()
			MsUnLock()
		Next nCont
	EndIf
EndIf

RestArea(aArea)

Return Nil