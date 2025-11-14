#Include 'Protheus.ch'

/*/{Protheus.doc} SmValParam
Carrega diretamente o valor de um parâmetro, salvo via paramSave.
Bufferiza a informação para otimização de processos sem interface

@param cCod, character, Código do params
@param nPos, integer, Posição do param
@param xDefault, undefined, valor default a assumir
@param cFil, character, Nome da tabela para se concatenar filial à pergunta

@author thiago.santos
@since 23/07/2013
@version 1.0
/*/
Function SmValParam(cCod, nPos, xDefault, cFil)
Local aParam
Local uRet

If GetRemotetype() == -1
	aParam := SmRestBuff(cCod)
EndIf

If Empty(aParam)
	aParam := LoadParams(cCod,, cFil)
	If !Empty(aParam)
		SmRestBuff(cCod, aParam)
	EndIf
EndIf

If Empty(aparam) .Or. Len(aParam) < nPos
	uRet := xDefault
Else
	uRet := aParam[nPos, 3]
EndIf

Return uRet