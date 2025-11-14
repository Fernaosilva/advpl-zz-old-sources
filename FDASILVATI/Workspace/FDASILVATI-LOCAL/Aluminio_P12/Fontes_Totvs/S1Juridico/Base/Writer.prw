#include 'totvs.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} Writer

Classe genérica para representar a escrita em um stream

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS Writer

DATA nCount

METHOD New() CONSTRUCTOR
METHOD Write(cText)
METHOD Close()

ENDCLASS

METHOD New() CLASS Writer

self:nCount := 0

Return

METHOD Write(cText) CLASS Writer

self:nCount += Len(cText)

Return

METHOD Close() CLASS Writer

self:nCount := 0

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Reader

Classe genérica para representar a leitura de um stream

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS Reader

METHOD Read(cBuffer, nSize, nOffSet)
METHOD EndOfStream()
METHOD Close()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} FileWriter

Classe que representa a escrita em um arquivo

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS FileWriter FROM Writer

DATA nHandle
DATA cFile
DATA cTemp

METHOD New(cFile) CONSTRUCTOR
METHOD Create(cFile, lAppend)
METHOD Write(cText)
METHOD Close()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor

@param nBufferSize Tamanho do Buffer
@param cFile nome do arquivo de destino

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(uFile, lAppend) CLASS FileWriter
_Super:New()

If ValType(uFile) == "N"
	self:nHandle := uFile
Else
	self:nHandle := -1
	If Valtype(uFile) == "C"
		self:Create(uFile, lAppend)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Create

Função para criação de arquivo

@param cFile nome do arquivo a

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Create(cFile, lAppend) CLASS FileWriter

Default lAppend := .F.
self:Close() //Para garantir que o último arquivo manipulado seja finalizado
self:cFile   := cFile
If lAppend
	self:nHandle := FOPEN(self:cTemp := cFile, 2)
	FSEEK(self:nHandle, 0, 2) //ir para final do arquivo
Else
	self:nHandle := FCREATE(self:cTemp := CriaTrab(,.F.)+".tmp")
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Write

Função para escrita no arquivo

@param ctext texto a escrever

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Write(cText) CLASS FileWriter

_Super:Write(cText)
FWrite(self:nHandle, cText)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} Close

Função para fechar o arquivo e finalizar a escrita no mesmo

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Close() CLASS FileWriter
Local cPath

_Super:Close()

If self:nHandle > 0 .And. Valtype(self:cFile) == "C"
	cPath := Left(self:cFile, MAX(RAt("\", self:cFile), RAt("/", self:cFile)))
	FCLOSE(self:nHandle)
	If self:cFile != self:cTemp
		//CpyS2T não funciona, por isso não posso trabalhar com arquivo temp no servidor
		xMakeDir(cPath)
		If File(self:cFile)
			FErase(self:cFile)
		EndIf
	
	
		If Left(cPath, 1) $ "\/"
			FRename(self:cTemp, self:cFile)
		Else
			FErase(cPath + self:cTemp)
			CpyS2T("/system/"+self:cTemp, cPath, .T.)
			FRename(cPath + self:cTemp, self:cFile)
		EndIf
	EndIf
	self:nHandle := -1
	self:cFile := nil
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FileReader

Classe que representa a leitura de um stream

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS FileReader
DATA nHandle
DATA cFile

METHOD New(uFile)
METHOD Open(cFile)
METHOD Read(cBuffer, nSize, nOffSet)
METHOD EndOfStream()
METHOD Close()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor
@param uFile Arquivo a abrir. Pode ser o nome de um arquivo ou um handle

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(uFile) CLASS FileReader

If ValType(uFile) == "N"
	self:nHandle := uFile
Else
	self:nHandle := -1
	If Valtype(uFile) == "C"
		self:Open(cFile)
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Open

Abre um arquivo para leitura

@param cFile nome do arquivo
@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Open(cFile) CLASS FileReader

self:Close() //Para garantir que o último arquivo manipulado seja finalizado
self:cFile   := cFile
self:nHandle := FOpen(cFile)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Read

Lê do arquivo

@param cBuffer variável que armazenará o resultado da leitura
@param nSize Quantidade de bytes a ser lida
@param nOffSet Quantidade de bytes a pular

@return Quantidade de bytes lida
@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Read(cBuffer, nSize, nOffSet) CLASS FileReader

Default nSize := 1
Default nOffSet := 0
cBuffer := ""
If nOffSet > 0
	FSeek(self:nHandle, nOffSet)
EndIf

Return FRead(self:nHandle, cBuffer, nSize)

//-------------------------------------------------------------------
/*/{Protheus.doc} EndOfStream

Determina se arquivo já chegou em seu fim.

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD EndOfStream() CLASS FileReader
Return .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} Close

Fecha o arquivo

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Close() CLASS FileReader

If self:nHandle > 0 .And. ValType(self:cFile) == "C"
	FClose(self:nHandle)
	self:nHandle := -1
	self:cFile := nil
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BufferedWriter

Classe para escrita bufferizada em arquivo

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS BufferedWriter FROM Writer
DATA cBuffer
DATA oWriter
DATA nBufferSize

METHOD New(oWriter, nBufferSize) CONSTRUCTOR
METHOD Write(cText)
METHOD Flush()
METHOD Close()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor

@param nBufferSize Tamanho do Buffer
@param cFile nome do arquivo de destino

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(oWriter, nBufferSize) CLASS BufferedWriter
_Super:New()

Default nBufferSize := 4*1024 //4 KB

self:cBuffer := ""
self:nBufferSize := nBufferSize
If ValType(oWriter) == "C"
	self:oWriter := FileWriter():New(oWriter)
ElseIf ValType(oWriter) == "O"
	self:oWriter := oWriter
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Write

Função para escrita no arquivo

@param ctext texto a escrever

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Write(cText) CLASS BufferedWriter
Local cText0

_Super:Write(cText)
If !Empty(cText)
	If Len(self:cBuffer) + Len(cText) >= self:nBufferSize
		self:oWriter:Write(self:cBuffer)
		cText0 := cText
		While Len(cText0) >= self:nBufferSize
			self:oWriter:Write(Left(cText0, self:nBufferSize))
			cText0 := SubStr(cText0, self:nBufferSize+1)
		End
		self:cBuffer := cText0
	Else
		self:cBuffer += cText
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Flush

Força o esvaziamento do buffer

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Flush() CLASS BufferedWriter

If Len(self:cBuffer) > 0
	self:oWriter:Write(self:cBuffer)
	self:cBuffer := ""
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Close

Função para fechar o arquivo e finalizar a escrita no mesmo

@author thiago
@since 16/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Close() CLASS BufferedWriter

_Super:Close()
self:Flush()
self:oWriter:Close()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BufferedReader

Classe para leitura bufferizada de um reader

@return Quantidade de bytes lida
@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS BufferedReader FROM Writer
DATA cBuffer
DATA oReader
DATA nBufferSize
DATA aCR

METHOD New(oReader, nBufferSize) CONSTRUCTOR
METHOD Read(nSize)
METHOD ReadLine()
METHOD EndOfStream()
METHOD Close()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New

Construtor

@param oReader Reader a controlar
@param nBufferSize Tamanho de buffer padrão
@param aCR matriz com a sequência de finalizadores de linha aceitos

@return Quantidade de bytes lida
@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(oReader, nBufferSize, aCR) CLASS BufferedReader
Default nBufferSize := 4*1024 //4 KB
Default aCR :=  { CHR(13), CHR(10) }

self:cBuffer := ""
self:nBufferSize := nBufferSize
self:aCR := aCR
If ValType(oReader) == "C"
	self:oWriter := FileReader():New(oReader)
ElseIf ValType(oReader) == "O"
	self:oReader := oReader
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Read

Lê do Reader

@param cBuffer Variável que guardará o resutlado da leitura
@param nSize Quantidade a ser lida
@param nOffSet Quantidade de caracteres a ignorar

@return Quantidade de bytes lida
@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Read(cBuffer, nSize, nOffSet) CLASS BufferedReader
Local lContinue  := .T.
Local cRead
Default nSize := 1
Default nOffSet := 0
cBuffer := ""

While lContinue

	cBuffer += Left(self:cBuffer, nSize)
	self:cBuffer := SubStr(self:cBuffer, nSize+1)
	
	If Empty(self:cBuffer)
		oReader:Read(@cRead, self:nBufferSize)
		self:cBuffer := cRead
	EndIf
	
	lContinue := (Len(cBuffer) < nSize .And. Len(self:cBuffer) > 0)
End

Return Len(cBuffer)

//-------------------------------------------------------------------
/*/{Protheus.doc} ReadLine

Lê do Reader até uma quebra de linha

@return String lida
@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD ReadLine() CLASS BufferedReader
Local lContinue  := .T.
Local nI
Local nAt
Default nSize := 1
Default nOffSet := 0
cBuffer := ""

While lContinue

	//Procurando por uma quebra de linha
	For nI := 1 To Len(self:aCR)
		If (nAt := At(self:aCR[nI], self:cBuffer)) > 0
			Exit
		EndIf
	Next
	
	If nAt > 0
		lContinue := .F.
		nAt--
	Else
		nAt := Len(self:cBuffer)
	EndIf
	cBuffer += Left(self:cBuffer, nAt)
	self:cBuffer := SubStr(self:cBuffer, nAt+1)
	
	If !lContinue
		//Eliminando caracteres de quebra sub-sequentes
		For nI := nI To Len(self:aCR)
			If Empty(self:cBuffer) .Or. Left(self:cBuffer, 1) != self:aCR[nI]
				Exit
			Else
				self:cBuffer := SubStr(self:cBuffer, 2)
			EndIf
		Next
	EndIf
	
	If Empty(self:cBuffer)
		oReader:Read(@cRead, self:nBufferSize)
		self:cBuffer := cRead
	
		If !lContinue .And. nI < Len(self:aCR)
			//Eliminando caracteres de quebra sub-sequentes caso existam após preenchimento do buffer
			For nI := nI To Len(self:aCR)
				If Empty(self:cBuffer) .Or. Left(self:cBuffer, 1) != self:aCR[nI]
					Exit
				Else
					self:cBuffer := SubStr(self:cBuffer, 2)
				EndIf
			Next
		EndIf
	EndIf
	
	//Continua se o buffer não estiver vazio e se ainda não encontrou quebra de linha
	lContinue := (lContinue .And. Len(self:cBuffer) > 0)
End

Return cBuffer

//-------------------------------------------------------------------
/*/{Protheus.doc} EndOfStream

Determina se o reader chegou ao final

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD EndOfStream() CLASS BufferedReader

Return oReader:EndOfStream()

//-------------------------------------------------------------------
/*/{Protheus.doc} Close

Fecha o reader

@author thiago
@since 18/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Close() CLASS BufferedReader

Return self:oReader:Close()
