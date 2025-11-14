#INCLUDE "Protheus.ch"
#INCLUDE "ISAMQry.ch"
#INCLUDE "SmRestXFun.ch"

/*/{Protheus.doc} WritePergunte
	Função utilizada pela API Rest para atualizar os dados da pergunta

@author Antonio C Ferreira
@since 30/09/2015
@version 1.0
/*/
Function WritePergunte(cPergunte, aValores, cMensagem, nA, lRespon)
Local aArea     := GetArea()
Local nX        := 0
Local bValida   := nil
Local nValor    := 0
Local nReg      := 0

Default lRespon	:= .T.

cMensagem := ""
nA := 0

Begin Sequence
	
	dbSelectArea("SX1")
	dbSetOrder(1) //X1_GRUPO+X1_ORDEM
	
	Pergunte(cPergunte,.F.)
	
	If  !( SMSeek(cPergunte) )
		cMensagem := STR0001 + cPergunte + STR0002 //"Pergunta "##" nao encontrado no cadastro!"
		Break
	EndIf

	For nX := 1 to 2

		nA := 0
		If  (nX == 1)
			nReg := Recno() //Salva a posicao inicial
		Else
			DbGoto(nReg) //Reposiciona
		EndIf

		Do  While !( Eof() ) .And. (X1_GRUPO == cPergunte)
			If  ( ++nA > Len(aValores) )
				Exit
			EndIf

			If  (aValores[nA] == nil)
				dbSkip()
				Loop
			EndIf

			//Valida os dados, na primeira passagem, antes de gravar
			If  (nX == 1)
				If  !( Empty(X1_VALID) )
					If  (X1_TIPO == 'D')
						xValor := Alltrim(X1_VAR01) + " := CtoD('" + aValores[nA] + "')"
					Else
						xValor := Alltrim(X1_VAR01) + " := " + ValToSQL(aValores[nA])
					EndIf

					&(xValor)
					bValida := FWPergCB(X1_VAR01, Alltrim(X1_VALID))
					If  !( Eval(bValida) )
						cMensagem := STR0003 //"Valor invalido no parametro "
						Break
					EndIf
				EndIf

				dbSelectArea("SX1")

				If  (X1_GSC == "C")
					If  (ValType(aValores[nA])=="C") .And. !(aValores[nA]$'12345')
						cMensagem := STR0003 //"Valor invalido no parametro "
						Break
					ElseIf (ValType(aValores[nA])!="N") .Or. (aValores[nA] > 5)
						cMensagem := STR0003 //"Valor invalido no parametro "
						Break
					EndIf
				EndIf
			EndIf

			//Atualiza os dados, na segunda passagem, apos a validacao
			If  (nX == 2)
				RecLock("SX1",.F.)
				If  (X1_GSC == "C")
					nValor := If(ValType(aValores[nA])=="C", Val(aValores[nA]), aValores[nA])
					SX1->X1_PRESEL := nValor
				ElseIf ValType( aValores[nA] ) == "N"  
					SX1->X1_CNT01 := cValToChar( aValores[nA] )
				Else
					SX1->X1_CNT01 := aValores[nA]
				EndIf					
				Conout(cValToChar(nX) + ' : ' + cValToChar(aValores[nA]))
				MsUnlock()
			EndIf

			dbSkip()
		EndDo

	Next nX

End Sequence

If  lRespon .And. Empty(cMensagem)
	SmRestResponse('{"message" : "' + STR0004 + '"}') //"Parametros atualizados com sucesso!"
EndIf

RestArea(aArea)

Return Empty(cMensagem)