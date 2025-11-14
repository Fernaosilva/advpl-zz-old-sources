#INCLUDE "rwmake.ch"

//------------------------------------------------------
/*/	TEMPLATE COMBUSTIVEIS / DCL-EST - Ponto de entrada apos estorno da Nota Fiscal Saida
@author Vicco
@version P11
@since 12/02/2014
/*/
//------------------------------------------------------
Template Function OMSXEST()
Local aArea   := GetArea()
Local cCarga  := PARAMIXB[2]
Local cSeq    := PARAMIXB[3]
Local cPedido := PARAMIXB[4]
Local cProduto:= PARAMIXB[5]
Local cCmpUsr := SuperGetMV("MV_CMPUSR",,"C5_MENNOTA")
Local aLacres := {}
Local aRecLBS := {}
Local cLacres := ""
Local cSeek   := ""
Local nCont   := 0

//-- Validar conteudo parametro MV_CMPUSR
If (Empty(cCmpUsr) .Or. SC5->(FieldPos(cCmpUsr)) == 0)
	cCmpUsr := "C5_MENNOTA"
EndIf

If HasTemplate("DCLEST") .And. AliasInDic("LBS")
	LBS->(dbSetOrder(1)) //LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM
	If LBS->(dbSeek(cSeek:=xFilial("LBS")+cCarga+cSeq+cPedido))
		While LBS->(!Eof() .And. cSeek == LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO)
			aAdd(aRecLBS,LBS->(RecNo()))
			If !Empty(LBS->LBS_LACRES)
				//-- Estorno dos lacres e envelopes da mensagem p/nota (C5_MENNOTA) do Pedido de Vendas (MV_CMPUSR).
				SC5->(dbSetOrder(1)) //C5_FILIAL+C5_NUM
				If SC5->(dbSeek(xFilial("SC5")+LBS->LBS_PEDIDO))
					RecLock("SC5", .F.)
					&(cCmpUsr) := ""
					MsUnLock()
				EndIf
				//-- Estorno dos lacres usados
				cLacres := LBS->LBS_LACRES
				aLacres := Str2Arr(cLacres,";")
				For nCont := 1 To Len(aLacres)
					LBU->(dbSetOrder(2)) //LBU_FILIAL+LBU_CORLAC+LBU_NROLAC
					If LBU->(dbSeek(xFilial("LBU")+aLacres[nCont]))
						RecLock("LBU", .F.)
						REPLACE LBU_STATUS WITH "L" //-- Livre
						MsUnLock()
					EndIf
				Next nCont
			EndIf
			LBS->(dbSkip())
		EndDo
		//-- Excluir compartimentos
		For nCont := 1 To Len(aRecLBS)
			LBS->(dbGoto(aRecLBS[nCont]))
			RecLock("LBS", .F.)
			dbDelete()
			MsUnLock()
		Next nCont
	EndIf
EndIf

RestArea(aArea)
Return(Nil)