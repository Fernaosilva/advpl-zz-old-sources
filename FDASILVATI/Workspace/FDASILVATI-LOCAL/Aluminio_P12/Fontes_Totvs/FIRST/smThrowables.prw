#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

//Versõs de funções comuns que lançam exceções quando mal sucedidas

Function SmTPosicione(cTable, nIndex, cChave, cRetorno)

(cTable)->(dbSetOrder(nIndex))
If !(cTable)->(SMSeek(xFilial(cTable) + cChave))
	THROW "Não foi encontrado registro '" + cChave + "' em '" + cTable + "' para o índice " + cValtoChar(nIndex)
EndIf

Return (cTable)->(&cRetorno)

Function SmTExistChav(cTable, cChave, nIndex, nRecno)
Local aAreas := GetAreas({cTable})
Local cError

dbSelectArea(ctable)
dbSetOrder(nIndex)
If SMSeek(xFilial(cTable) + cChave) .And. Empty(nRecno) .And. Recno() != nRecno
	cError := "Já existe registro em " + cTable + " onde " + IndexKey(1) + " é '" + cChave + "'" 
EndIf

RestAreas(aAreas)

If !Empty(cError)
	THROW cError
EndIf
Return .T.