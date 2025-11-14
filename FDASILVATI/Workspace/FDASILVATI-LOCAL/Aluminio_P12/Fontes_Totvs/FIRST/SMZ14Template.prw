#Include 'Protheus.ch'

/*/{Protheus.doc} SmZ14Template
Valida a condição de pagamento

@param cCond, character, código da condição de pagamento
@param nValBrut, numeric, valor bruto da operação

@return boolean, Se a condição de pagamento pode ser usada

@author Thiago.Santos
@since 16/06/2014
@version 1.0
/*/
Function SmZ14Template()
Local oLic := SmGetLicense()
Local lSeek

chkFile("SA6") //Para garantir a existência do banco padrão
SmSA6Template()
		
If SmCanTemplate("Z14")
	SmArrTemplate("Z14", template(oLic:nProdId))
#IFDEF TOP
ElseIf oLic:nProdId == 18
	dbSelectArea("Z14")
	dbSetOrder(1)
	lSeek :=  !dbSeek(xFilial("Z14") + "001")
	If lSeek .Or. Empty(Z14_BANCO) .Or. Empty(Z14_AGENCI) .Or. Empty(Z14_CONTA)
		dbSelectArea("Z14")
		RecLock("Z14", lSeek)
		If lSeek
			Z14_FILIAL := xFilial("Z14")
			Z14_CODIGO := "001"
			Z14_DESCRI := "DINHEIRO"
		EndIf
		Z14_BANCO  := "XXX"
		Z14_AGENCI := "XXXXX"
		Z14_CONTA  := "XXXXXXXXXX"
		MSUnlock()
	EndIf
#ENDIF
EndIf

Return

Static Function template(nProdId)
Local aRet := { ;
	{"Z14_CODIGO", "Z14_DESCRI", "Z14_TIPO", "Z14_ATIVO", "Z14_BANCO", "Z14_AGENCI", "Z14_CONTA"};
,	{"001", "DINHEIRO", "1", "1", "", "", ""};
,	{"002", "CHEQUE", "2", "1", "", "", ""};
,	{"003", "CARTAO DE CREDITO", "3", "1", "", "", ""};
,	{"004", "CARTAO DE DEBITO", "4", "1", "", "", ""};
,	{"005", "TRANSFERÊNCIA", "5", "1", "", "", ""};
}

If nProdId == 18
	aRet[2, 5] := "XXX"
	aRet[2, 6] := "XXXXX"
	aRet[2, 7] := "XXXXXXXXXX"
EndIf

Return aRet