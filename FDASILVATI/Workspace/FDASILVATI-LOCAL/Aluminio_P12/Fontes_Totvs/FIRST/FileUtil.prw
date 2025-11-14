#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#Include 'fileio.ch'

/*/{Protheus.doc} EraseFiles
Apaga todos os arquivos que atendam a máscara especificado

@param cFile, character, Máscara dos arquivos a apagar

@return integer, Quantidade de arquivos deletados
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function EraseFiles(cFile)
Local aRes      := {}
Local nRes      := aDir(cFile, aRes)
Local nI

For nI := 1 To nRes
	FErase(JustPath(cFile)+aRes[nI])
Next

Return nRes

/*/{Protheus.doc} JustPath
Retorna apenas o diretório do arquivo

@param cPath, character, nome do arquivo a tratar

@return character, path do arquivo
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function JustPath(cPath)
Local cRet := Alltrim(cPath)

If !(Right(cRet, 1) $ "\/")
	cRet := Left(cRet, Max(Rat("\", cRet), Rat("/", cRet)))
EndIf

Return cRet

/*/{Protheus.doc} JustFName
Retorna apenas o nome do arquivo

@param cPath, character, nome do arquivo a tratar

@return character, nome do arquivo
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function JustFName(cPath)
Local cRet := Alltrim(cPath)

cRet := SubStr(cRet, Max(Rat("\", cRet), Rat("/", cRet))+1)

Return cRet

/*/{Protheus.doc} JustExt
Retorna apenas a extensão do arquivo

@param cPath, character, nome do arquivo a tratar

@return character, extensão do arquivo
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function JustExt(cPath)
Local nPos := rat(".", cPath)
Local cRet := ""

If nPos > 0
	cRet := Alltrim(SubStr(cPath, nPos+1))
EndIf

Return cRet

/*/{Protheus.doc} AddBS
Trata um path adicionando a barra invertida ao final dele, caso não exista

@param cPath, character, Caminho a apagar

@return character, o path tratado
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function AddBS(cPath)
Local cRet := Alltrim(cPath)

If !(Right(cRet, 1) $ "\/")
	cRet += "\"
EndIf

Return cRet

/*/{Protheus.doc} MoveFile
Move o arquivo de uma pasta a outra

@param cOrigem, character, Path de origem
@param cDestino, character, Path de destino

@return boolean, se a operação foi bem sucedida
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function MoveFile(cOrigem, cDestino)
Local aTimeOut

__CopyFile(cOrigem, cDestino)

ChkTimeOut(@aTimeOut)

While ChkTimeOut(aTimeOut) < 1 .And. !File(cDestino)
	Sleep(10)
End

aTimeOut := nil
ChkTimeOut(@aTimeOut)

FErase(cOrigem)
While ChkTimeOut(aTimeOut) < 1 .And. File(cOrigem)
	Sleep(10)
	FErase(cOrigem)
End

Return File(cOrigem)

/*/{Protheus.doc} HtmlFName
Trata o nome de um arquivo para exibição ao usuário, removendo um diretório local caso o cliente seja html.
A idéia é padronizar a exibição de paths de arquivos para o cliente de forma que, caso o arquivo seja baixado
via smartclienthtml, o nome exibido seja só o do arquivo, sem diretório

@param cFile, character, Arquivo a tratar

@return character, nome tratado
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function HtmlFName(cFile)
Local cRet
If Left(cFile,1) $ "\/" .Or. !SmIsHtml()
	cRet := cFile
Else
	cRet := JustFName(cFile)
EndIf

Return cRet

/*/{Protheus.doc} SmCopyFile
Copia o arquivo de uma pasta a outra, considerando diferentes cenários de client/server

@param cOrigem, character, Path de origem
@param cDestino, character, Path de destino

@return boolean, se a operação foi bem sucedida
@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function SmMoveFile(cOrigem, cDestino)
Local cPath
Local lRet       := .F.

If !SmIsHtml() .Or. Left(cDestino, 1) $ "\/"
	xMakeDir(JustPath(cDestino))
	If File(cDestino)
		FErase(cDestino)
	EndIf
EndIf

//Se ambos estiverem no cliente ou ambos no servidor
If SmInServer(cDestino, 1) == SmInServer(cOrigem)
	FErase(cDestino)
	FRename(cOrigem, cDestino)
	lRet := File(cOrigem)
ElseIf SmInServer(cOrigem)
	//Esta pasta deve ser usada para transferências segura dos arquivos
	//Evitando que o renomeamento sobrescreva algum outro já existente
	xMakeDir("\system\tmptransf\")
	cPath := "\system\tmptransf\"+JustFName(cDestino)
	If Upper(cPath) != Upper(cOrigem)
		FErase(cPath)
		FRename(cOrigem, cPath)
	EndIf
	//O arquivo deve ser apagado após ser transferido para o smartclienthtml
	lRet := CpyS2T(cPath, JustPath(cDestino), !SmIsHtml())
	FErase(cPath)
EndIf

Return lRet

/*/{Protheus.doc} SmFileSize
Retorna o tamanho do arquivo

@param cFile, character, arquivo a analisar

@return numeric, tamanho do arquivo

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function SmFileSize(cFile)
Local nRet
Local aTam

If File(cFile)
	aTam := SmFileInfo(cFile)
	nRet := aTam[2]
	aSize(aTam, 0)
Else
	nRet := 0
EndIf

Return nRet

/*/{Protheus.doc} WaitFGen
Espera a geração de um arquivo

@param cFile, character, arquivo esperar a geração
@param nTimeOut, numeric, timeout em segundos para esperar a criação do arquivo
@param nMTimeout, numeric, timeout em segundos para esperar se o arquivo ficar sem modificação

@return numeric, tamanho do arquivo

@author thiago.santos
@since 21/06/2013
@version 1.0
/*/
Function WaitFGen(cFile, nTimeOut, nMTimeout)
Local aTimeOut
Local nHandle
Local nTam
Local lWaitRename := IsInCallStack("prtnfesef")
Default nTimeout := 0
Default nMTimeout := 0

ChkTimeOut(@aTimeOut)
While ChkTimeOut(aTimeOut) < nTimeOut .And. !File(cFile)
	Sleep(100)
End

aTimeOut := nil
ChkTimeOut(@aTimeOut)
nHandle := SmFileSize(cFile)
While ChkTimeOut(aTimeOut) < nMTimeOut
	If (nTam := SmFileSize(cFile)) != nHandle
		aTimeOut := nil
		ChkTimeOut(@aTimeOut)
		nHandle := nTam
	EndIf
	Sleep(100)
End

If lWaitRename
	While FRename(cFile, cFile + "Z") < 0
		Sleep(100)
	EndDo
	FRename(cFile + "Z", cFile)
EndIf

Return 

/*/{Protheus.doc} HtmlFile
Verifica se o arquivo existe no diretório selecionado (Html e Local)

@author Rafael Machado
@since 12/02/2014
@version 1.0
/*/
Function HtmlFile(cFile)
Local lRet      := .F.
Local nHandle

If SmIsHtml()
	nHandle := FOpen(cFile)
	If nHandle > 0
		lRet := .T.
	EndIf	
	FClose(nHandle)
Else
	lRet := File(cFile)
EndIf

Return lRet

/*/{Protheus.doc} SmInServer
Identifica se o arquivo encontra-se no servidor

@param cPath, character, Arquivo a tratar

@return boolean, arquivo verificado
@author janaina.jesus
@since 25/02/2014
@version 1.0
/*/
Function SmInServer(cPath)

Return (at("/", cPath) == 0 .And. at("\", cpath) == 0) .Or. Left(cPath, 1) $ "\/"

/*/{Protheus.doc} SmFileDate
Retorna a data do arquivo

@param cFile, character, Nome do arquivo

@return array, Array com duas posições: data e hora (sem ":")
@author thiago.santos
@since 12/03/2015
@version 1.0
/*/
Function SmFileInfo(cFile)
Local aRet := Directory(cFile)

If Len(aRet) > 0
	aRet := aRet[1]
Else
	aRet := nil
EndIf

Return aRet

/*/{Protheus.doc} SmMemoRead
Carrega o conteúdo completo do arquivo para memória

@param cFile, character, Nome do arquivo

@return character, conteúdo do arquivo
@author paulo.barbosa
@since 06/04/2015
@version 1.0
/*/
Function SmMemoRead(cFile)
Local nHandle := FOpen(cFile)
Local nSize   := FSeek(nhandle, 0, 2)
Local cBuffer := ""

FSeek(nHandle, 0, 0)
Fread(nHandle, @cBuffer, nSize)
FClose(nHandle)

Return cBuffer

/*/{Protheus.doc} SmCopyTbl
Copia os registros da tabela de origem para a tabela destino de acordo com o filtro aplicado.
Caso a tabela destino não exista, ela será criada e permanecerá aberta após o retorno da função.

@param cAliasOrig, character, Alias de origem.
@param cAliasDest, character, Alias de destino. Caso não exista será criado um arquivo temporário.
@param cFilter, character, Filtro a ser aplicado.

@author paulo.barbosa
@since 03/12/2015
@version 1.0
/*/
Function SmCopyTbl(cAliasOrig, cAliasDest, cFilter)
Local oErr
Local aArea      := GetArea()
Local lRet       := .T.
Local nX         := 0
Local aRegistro  := {}


Default cFilter := ""

TRY
DbSelectArea(cAliasOrig)
DbGoTop()

#IFDEFTOP
If TCCANOPEN(cAliasDest)
#ELSE
If File("\DATA\"+cAliasDest+".DTC")
#ENDIF
	DbSelectArea(cAliasDest)
Else
	COPY STRUCTURE TO &cAliasDest
	dbUseArea(.T.,,cAliasDest,cAliasDest,.T.,.F.)
EndIf

dbSelectArea(cAliasOrig)
dbGoTop()

If !empty(cFilter)
	ApplyFilter(cFilter)
EndIf

ProcRegua(reccount())

While (cAliasOrig)->( !Eof() )

	IncProc("Reprocessando os registros de Importação uMov.me")
	
	For nX := 1 to FCount()
		AADD(aRegistro,{FieldGet(nX),FieldName(nX)})
	Next nX
	DbSelectArea(cAliasDest)
	DbAppend()
	For nX := 1 to FCount()
		(cAliasDest)->&(aRegistro[nX][2]) := aRegistro[nX][1]
	Next nX
	
	aRegistro := {}
	dbSelectArea(cAliasOrig)
	dbSkip()
	
EndDo

CATCH TO oErr
	If IsUserError(oErr)
		ConOut(oErr:Description)
	Else
		ConOut(oErr:ErrorStack)
	EndIf
ENDTRY

RestArea(aArea)
Return lRet

/*/{Protheus.doc} SmFOpen
Abre um arquivo. Semelhante ao FOPen, trata o caso do arquivo estar como somente leitura,
para não gerar erro

@param cFile, character, Nome do arquivo a ser aberto
@param nMode, numeric, Modo de abertura

@return integer, handle do arquivo aberto ou -1, no caso de erro
@author thiago.santos
@since 02/05/2016
@version 1.0
/*/
Function SmFOpen(cFile, nMode)
Local nRet

Default nMode := 0
nRet := FOpen(cFile, nMode)

If nRet == -1 .And. FError() == 13
	If nMode == FO_READ //Se abriu somente leitura
		nRet := SmFOpen(cFile, FO_SHARED) //Tenta abrir no modo compartilhado
	ElseIf nMode == FO_SHARED //Se abriur compartilhadoe somente leitura
		nRet := SmFOpen(cFile, FO_DENYREAD) //Tenta abrir negando leitura para outros processos
	EndIf
EndIf

Return nRet

/*/{Protheus.doc} SmMemoWrite
Grava os dados em disco

@param cFile, character, Nome do arquivo
@param cInfo, character, Dados a serem gravados
@param lAppend, boolean, Se deve adicionar a informação ao final do arquivo, caso exista

@return character, conteúdo do arquivo
@author thiago.santos
@since 06/12/2016
@version 1.0
/*/
Function SmMemoWrite(cFile, cInfo, lAppend)

Return Str2File(cInfo, cFile, !Empty(lAppend))