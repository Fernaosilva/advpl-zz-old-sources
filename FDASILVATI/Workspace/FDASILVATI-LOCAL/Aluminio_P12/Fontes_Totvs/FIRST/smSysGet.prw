#Include 'Protheus.ch'

/*/{Protheus.doc} smSysFind
Veirfica se a chave existe

@param cKey, character, chave

@author Thiago Oliveira Santos
@since 08/04/2016
@version 1.0
/*/
Function smSysFind(cKey, lLocal)
Local lLocalFile := LocalFile(cKey)
Local lRet

If lLocalFile
	lRet := File(cKey)
Else
	lRet := MPSysMemoFind(cKey)
	If !lRet .And. File(cKey)
		lRet := .T.
	EndIf
EndIf

If lLocal := !lRet
	lRet := File(cKey)
EndIf

Return lRet

/*/{Protheus.doc} smSysGet
Lê o valor para a chave especificada. Caso não encontre no banco, busca em arquivo

@param cKey, character, chave

@author Thiago Oliveira Santos
@since 08/04/2016
@version 1.0
/*/
Function smSysGet(cKey, lEncrypted)
Local cCNPJ
Local lLocalFile := LocalFile(cKey)
Local cRet
Default lEncrypted := .F.

If !lLocalFile //Se for arquivo local, nunca pega do banco
	cRet := MPSysMemoGet(cKey)
EndIf

If lLocal := (cRet == nil)
	If GetRemoteType() != -1 .And. File(cKey)
		cRet := MemoRead(cKey)
		if lEncrypted
			cCNPJ := GetCNPJ()
			cRet := RC4Decrypt(cRet, serialNumber() + cCNPJ, .T.)
		EndIf
		If !lLocalFile
			//Afim de converter para banco imediatamente
			smSysSet(cKey, cRet, lEncrypted)
		EndIf
	EndIf
ElseIf lEncrypted
	cCNPJ := GetCNPJ()
	If lLocalFile
		cCNPJ := serialNumber() + cCNPJ
	EndIf
	cRet := RC4Decrypt(cRet, cCNPJ, .T.)
EndIf

Return cRet

/*/{Protheus.doc} smSysSet
Grava o valor informado para a chave em questão

@param cKey, character, chave
@param cContent, character, valor

@author Thiago Oliveira Santos
@since 08/04/2016
@version 1.0
/*/
Function smSysSet(cKey, cContent, lEncrypted)
Local cCNPJ
Local lLocalFile := LocalFile(cKey)
Local cWrite := cContent
Local lRet
Default lEncrypted := .F.

If lEncrypted
	cCNPJ  := GetCNPJ()
	cWrite := SmRC4Crypt(cWrite, cCNPJ, .T.)
EndIf

If lLocalFile
	lRet := Str2File(cWrite, cKey)
Else
	lRet := MPSysMemoAdd(cKey, cWrite)
EndIf

Return lRet

Static cCNPJ
Static Function GetCNPJ()
Default cCNPJ  := GetSmlString("M0_CNPJ", "")

Return cCNPJ

/*/{Protheus.doc} smSysDel
Deleta o valor informado para a chave em questão

@param cKey, character, chave

@author Thiago Oliveira Santos
@since 13/04/2016
@version 1.0
/*/
Function smSysDel(cKey)

If File(cKey)
	FErase(cKey)
EndIf

Return MPSysMemoDel(cKey)

/*/{Protheus.doc} smSysGetF
Retorna o nome do arquivo caso consiga construí-lo no disco local

@param cKey, character, chave

@author Thiago Oliveira Santos
@since 08/04/2016
@version 1.0
/*/
Function smSysGetF(cKey)
Local cRet

If !LocalFile(cKey)
	cRet := smSysGetF(cKey)
	If !File(cKey) .Or. MD5File(cKey, 2, 0) != MD5(cRet, 2)
		FWStr2File(cKey, cRet)
	EndIf
EndIf

cRet := IIF(File(cKey), cKey, nil)

Return cRet

Static Function LocalFile(cKey)

Return SubStr(cKey, 2, 1) == ":"

/*/{Protheus.doc} smSysDate
Veirfica se a chave existe

@param cKey, character, chave

@author Thiago Oliveira Santos
@since 08/04/2016
@version 1.0
/*/
Function smSysDate(cKey)
Local aArq
Local cRet

If LocalFile(cKey)
	aArq := Directory(cKey)
	cRet := SmANSIDate(aArq[1, 3], aArq[1, 4])
	FWFreeObj(aArq)
Else
	cRet := MPSysDateMemo(cKey)
EndIf

Return cRet

/*/{Protheus.doc} smSysMEdit
Permite editar uma propriedade da SYSMEMO.

@param cKey, character, chave

@author Thiago Oliveira Santos
@since 29/09/2016
@version 1.0
/*/
Function smSysMEdit(cKey, cTitulo, bVldContent)
Local cInfo := smSysGet(cKey)
Default cTitulo := "Editar " + cKey

Return VisLog(cTitulo, cInfo, cKey,, .T., bVldContent)