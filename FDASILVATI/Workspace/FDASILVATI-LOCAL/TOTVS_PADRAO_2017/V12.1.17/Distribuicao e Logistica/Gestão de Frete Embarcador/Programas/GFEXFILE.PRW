#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

#DEFINE CRLF Chr(13)+Chr(10)
#DEFINE CR   Chr(13)
#DEFINE LF   Chr(10)

*////---------------------------------------------------------------------------------------------------
/*/ {Protheus.doc} GFEXFILE
Classe leitura de arquivo texto usando FOpen(), pois na build abaixo o comando FT_FUSE() esta com problemas
TOTVS - Build 7.00.121227P - Jun 25 2013 - 10:52:35

Generico

@author André Luis Wisnheski
@since 21/08/13
@version 1.0
*/// -------------------------------------------------------------------------------------------------------

CLASS GFEXFile
	DATA cArquivo       // Caminho do arquivo de profile que está sendo manipulado.
	DATA aLinhas        // Todas as linhas do arquivo
	DATA nHandle        // Referencia do arquivo que está sendo manipulado.
	DATA nQtdeLin       // Quantidade de linhas do arquivo
	DATA nLinAtual      // Linha corrente
	DATA cCRLF          // Caracter que define o final de linha, dependendo do SO

	// Declaração dos Métodos da Classe
	METHOD New() CONSTRUCTOR
	METHOD Clear()
	METHOD Open(cArquivo, bCtrlFluxo)
	METHOD Add(cBuffer)
	METHOD FEof()
	METHOD FNext()
	METHOD FPrior()
	METHOD Line()
ENDCLASS

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:New
Constructor da classe
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD New() CLASS GFEXFile
	self:cArquivo      := ""
	self:aLinhas       := {}
	self:nHandle       := -1
	self:nQtdeLin      := 0
	self:nLinAtual     := 0
	self:cCRLF         := CRLF
RETURN

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:New
Limpar as variáveis da memória
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD Clear() CLASS GFEXFile
	self:cArquivo      := ""
	aSize(self:aLinhas, 0) 
	self:nHandle       := -1
	self:nQtdeLin      := 0
	self:nLinAtual     := 0
	self:cCRLF         := CRLF
RETURN

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:Open
Abre o arquivo enviado e grava em array
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD Open(cArquivo, bCtrlFluxo) Class GFEXFile
	Local cBuff       := ''
	Local cLinha      := ''
	Local cRetUTF8    := ''
	Local nBuffSize   := 1048575
	Local nLenghtFile := 0
	Local nEol        := 0
	Local nRead       := 0
	Local nPos        := 0
	Local nPosFile    := 0
	Local nInc        := 0
	Local nByte       := 1
	
	self:aLinhas  := {}
	self:cArquivo := cArquivo

	If empty(cArquivo)
		Return .F.
	EndIf

	If self:nHandle >= 0
		FClose(self:nHandle)
		self:nHandle := -1
	EndIf

	/*Abrindo o arquivo*/
	self:nHandle := FOpen(self:cArquivo,FO_READ + FO_SHARED) /*Parametros: Arquivo, Leitura - Escrita, Servidor */
	If self:nHandle < 0
		Return .F.
	EndIf
	
	nLenghtFile := FSeek(self:nHandle, 0, FS_END)
	FSeek(self:nHandle, 0, FS_SET)
	
	//Descobre a sequência de caracteres que define o final de linha
	//de acordo com o sistema operacional no qual o arquivo texto foi gerado
	nRead := FRead(self:nHandle,@cBuff,nBuffSize)
	If nRead > 0
		Do Case
			Case At(CRLF,SubStr(cBuff,1,nRead)) > 0
				self:cCRLF := CRLF //Windows
				nInc := 1
			Case At(LF  ,SubStr(cBuff,1,nRead)) > 0
				self:cCRLF := LF   //Linux
			Case At(CR  ,SubStr(cBuff,1,nRead)) > 0
				self:cCRLF := CR   //Mac
			Otherwise
				nInc := 1 //Para o correto posicionamento do ponteiro no arquivo
		End Case
	EndIf

	//Posiciona novamente no início do arquivo
	FSeek(self:nHandle, 0, FS_SET)

	While .T.
		// Bloco de código para barra de progresso ou outros controle de fluxo
		If bCtrlFluxo != Nil
			If ValType(bCtrlFluxo) == 'C'
				bCtrlFluxo := "{|nPosFile,nLenghtFile| "+ bCtrlFluxo +"}"
				bCtrlFluxo := &(bCtrlFluxo)
			EndIf 
			Eval(bCtrlFluxo,nPosFile,nLenghtFile)
		EndIf

		nPos     := FSeek(self:nHandle,0,FS_RELATIVE)
		nPosFile := nPos

		nRead := FRead(self:nHandle,@cBuff,nBuffSize)

		If nRead > 0
			nEol := At(self:cCRLF,SubStr(cBuff,1,nRead))
			If nEol == 0 //Se não encontrar quebra de linha
				cLinha := SubStr(cBuff,1,Len(cBuff)-1)
			Else
				cLinha   := SubStr(cBuff,1,nEol-1)
				nPosFile := FSeek(self:nHandle,nPos+nEol+nInc,FS_SET)
			EndIf
		Else
			Exit
		EndIf

		// A LEITURA DO ARQUIVO É REALIZADA EM CP1252, DEVE SER CONVERTIDO PARA UTF8
		cRetUTF8 := DecodeUTF8(FwNoAccent(cLinha))
		If !(cRetUTF8 == Nil .Or. AllTrim(cRetUTF8) == "")
			cLinha := cRetUTF8
		Else
			cRetUTF8 := ''
			For nByte:= 1 To Len(cLinha)
				If Asc(SubStr(cLinha,nByte,1)) <= 127
					cRetUTF8 += SubStr(cLinha,nByte,1)
				EndIf			
			Next
			cLinha := cRetUTF8
		EndIf

		If Len(AllTrim(cLinha)) > 3
			self:Add(cLinha)
		EndIf
	EndDo

	FClose(self:nHandle)
	self:nHandle   := -1
	self:nLinAtual := 1
Return .T.

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:Add
Adiciona a linha em array
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD Add(cBuffer) CLASS GFEXFile
	AAdd(self:aLinhas,cBuffer)
	self:nQtdeLin++
RETURN

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:FEof
Verifica se chegou no final do arquivo
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD FEof() CLASS GFEXFile
RETURN (self:nQtdeLin <= 0)

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:FNext
Passa para a proxima linha do array
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD FNext() CLASS GFEXFile
	self:nLinAtual++
	self:nQtdeLin--
RETURN 

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:FPrior
Retorna para a linha anterior do array
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD FPrior() CLASS GFEXFile
	self:nLinAtual--
	self:nQtdeLin++
RETURN 

//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GFEXFile:Linha
Retorna para a linha corrente
Generico

@author André Luis W
@since 21/08/13
@version 1.0
/*///------------------------------------------------------------------------------------------------
METHOD Line() CLASS GFEXFile
RETURN self:aLinhas[self:nLinAtual]











