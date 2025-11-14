// ######################################################################################
// Projeto: BI-FW - Framework para BI
// Modulo : Main
// Fonte  : bifwFileIO - Classe para acesso de baixo nivel a arquivos
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------

#include "bifwIncs.ch"

/*--------------------------------------------------------------------------------------
@class: BIFWObject->BIFWFileIO
Classe que efetua o I/O em arquivos fisicos.
Características: 
	- Uma vez instanciado, matem o caminho para o arquivo, permitindo gravação
	em momentos diferentes do programa, mesmo que abrindo e fechando diversas vezes.
	- Executa operações fisicas como criação e exclusão do arquivo.
--------------------------------------------------------------------------------------*/
class BIFWFileIO from BIFWObject

	data Handle		as property // Guarda o handle obtido de fopen() na abertura ou criação
	data Filename	as property  // Nome do arquivo fisico

	data FCripto		// Indica se a leitura / gravação utiliza criptografia básica

	method BIFWFileIO()
	method _endBIFWFileIO()

	method Create(nMode, lForcePath)
	method Open(nMode)
	method Close()
	method IsOpen()
	method GetError()
	method Exists()
	method Erase()
	method CopyFile()	
	method Size()
	method seek()
	method read(cBuffer, nBytes)
	method Write(cBuffer, nBytes)
	method WriteLN(cBuffer)
	method GoBOF()
	method GoEOF()
	method Go(nOffset)
	method ChgFileExt()
	
endclass

/*--------------------------------------------------------------------------------------
@constructor BIFWFileIO(cFilename, lCripto)
Constroe o objeto em memória, atribui nome ao arquivo mas não o abre, reserva p/ open().
@param cFilename - Nome do arquivo fisico.
@param lCripto - Indica se a leitura / gravação utiliza criptografia básica.
--------------------------------------------------------------------------------------*/
method BIFWFileIO(cFilename, lCripto) class BIFWFileIO
	default lCripto := .f.

	paramtype 0 var cFilename as character
	
	::BIFWObject()
  aAdd(::FClassesName, "BIFWFILEIO")
  
	::FHandle := NIL
	::FFilename := strtran(cFilename, "/", "\")
	::FCripto := lCripto
	::FSerializable := .F.
return

/*--------------------------------------------------------------------------------------
@destructor _endBIFWFileIO()
Limpa os recursos do objeto, fechando o arquivo se estiver aberto.
--------------------------------------------------------------------------------------*/
method _endBIFWFileIO() class BIFWFileIO

	if ::isOpen()
		::close()
	endif

  ::_endBIFWObject()
  
return     

/*-------------------------------------------------------------------------------------
@method GetError()
Retorna o código de erro (FError) da última operação de I/O.
@return Código de erro (FError).
--------------------------------------------------------------------------------------*/
method GetError() class BIFWFileIO

return (FError())

/*-------------------------------------------------------------------------------------
@method IsOpen()
Determina se o arquivo encontra-se aberto.
@return Indica se o arquivo está aberto.
--------------------------------------------------------------------------------------*/
method isOpen() class BIFWFileIO

return !isNull(::FHandle)

/*-------------------------------------------------------------------------------------
@method create(nMode, lForcePath)
Cria o arquivo em disco.
@param nMode - Modo de criação de arquivo, vide clipper Fileio.ch
@param lForcePath - Se .t., força a criação do diretório caso não exista. Default é .f.
@return Indica sucesso da operação de criação.
--------------------------------------------------------------------------------------*/
method create(nMode, lForcePath) class BIFWFileIO
	local cPath, nPos
	
	paramtype 0 var nMode as numeric optional default FC_NORMAL
	paramtype 1 var lForcePath as logical optional default .F.

	if ::isOpen()
		::close()
	endif

	if (lForcePath)
		nPos := rat("\",::getFilename())
		if(nPos>1)
			cPath := substr(::getFilename(), 1, nPos)
			bifwForceDir(cPath)
		endif
	endif

	::FHandle := fCreate(::getFilename(), nMode)
	if ::getError() <> 0 
		::FHandle := NIL		
	end

return (::isOpen())

/*-------------------------------------------------------------------------------------
@method Open(nMode)
Abre o arquivo no disco.
@param nMode - Modo de criação de arquivo, vide clipper Fileio.ch
@return Indica sucesso da operação de abertura.
--------------------------------------------------------------------------------------*/
method Open(nMode)  class BIFWFileIO

	paramtype 0 var nMode as numeric optional default FO_READ

	if ::isOpen()
    raise error "ALREADY_OPEN" message "File is already open"
	endif
	
	::FHandle := fOpen(::getFilename(), nMode )
	if ::getError() <> 0 
		::FHandle := NIL
	end
return (::isOpen())

/*-------------------------------------------------------------------------------------
@method close()
Fecha o arquivo.
@return Indica sucesso da operação de fechamento.
--------------------------------------------------------------------------------------*/
method close() class BIFWFileIO

	if ::isOpen()
		FClose(::getHandle())
		::FHandle := NIL
	end

return (::getError() == 0)

/*-------------------------------------------------------------------------------------
@method read(cBuffer, nBytes)
Le um buffer.
@param @cBuffer - Buffer a ser lido (recebera os dados).
@param nBytes - Tamanho do buffer a ser lido.
@return Numero de bytes lidos.
--------------------------------------------------------------------------------------*/
method read(cBuffer, nBytes) class BIFWFileIO
	local nRet := -1   

	paramtype 0 var cBuffer as character
  paramtype 1 var nBytes as numeric optional default (len(cBuffer) )

	if ::isOpen()
		nRet := FRead(::getHandle(), @cBuffer, nBytes)
		cBuffer := substr(cBuffer, 1, nRet)
		if ::FCripto
 			cBuffer := cBIUncripto(cBuffer)
 		endif
	endif             

return nRet

/*-------------------------------------------------------------------------------------
@method write(cBuffer, nBytes, cTerminal)
Grava um buffer.
@param cBuffer - Buffer a ser gravado.
@param nBytes - Tamanho do buffer a ser gravado.
@return Numero de bytes gravados.
--------------------------------------------------------------------------------------*/
method write(cBuffer, nBytes, cTerminal) class BIFWFileIO
	local nRet := -1
	
	paramtype 0 var cBuffer as character
	paramtype 1 var nBytes as numeric optional default len(cBuffer)
	paramtype 2 var cTerminal as character optional default ""

	if ::isOpen()              
		if ::FCripto 
			nRet := fWrite(::getHandle(), cBICripto(cBuffer, nBytes*2)+cTerminal, (nBytes*2)+len(cTerminal))
		else
			nRet := fWrite(::getHandle(), cBuffer+cTerminal, nBytes+len(cTerminal))
		endif
	end

return nRet

/*-------------------------------------------------------------------------------------
@method writeLN(cBuffer)
Grava uma linha no arquivo (cBuffer+CRLF).
@param cBuffer - Buffer a ser gravado na linha.
@return Numero de bytes gravados.
--------------------------------------------------------------------------------------*/
method writeLN(cBuffer) class BIFWFileIO

return ::write(cBuffer,, CRLF)

/*-------------------------------------------------------------------------------------
@method goBOF()
Posiciona o ponteiro no inicio do arquivo.
@return Numero de bytes deslocados.
--------------------------------------------------------------------------------------*/
method goBOF() class BIFWFileIO

return ::seek(0, FS_SET) 

/*-------------------------------------------------------------------------------------
@method goEOF()
Posiciona o ponteiro ao final do arquivo.
@return Numero de bytes deslocados.
--------------------------------------------------------------------------------------*/
method goEOF() class BIFWFileIO

return ::seek(0, FS_END) 

/*-------------------------------------------------------------------------------------
@method go(nOffset)
Posiciona o ponteiro no ponto nOffset do arquivo.
@nOffset - Indice físico (numero de bytes a partir do início do arquivo).
@return Numero de bytes deslocados.
--------------------------------------------------------------------------------------*/
method go(nOffset) class BIFWFileIO

return ::seek(nOffset, FS_SET) 

/*-------------------------------------------------------------------------------------
@method size()
Retorna o tamanho do arquivo.
@return Numero de bytes deslocados.
--------------------------------------------------------------------------------------*/
method size() class BIFWFileIO
	local nRet := -1
	
	if ::isOpen()
		nRet := FSeek(::getHandle(), 0, FS_END)
		FSeek(::getHandle(), 0)
	endif

return nRet

/*-------------------------------------------------------------------------------------
@method seek(nOffset, nOrigin)
Posiciona o ponteiro no ponto nOffset a partir de nOrigin.
@nOffset - Posição (número de bytes a partir de nOrigin).
@nOrigin - Ponto de origem.
@return Numero de bytes deslocados.
--------------------------------------------------------------------------------------*/
method seek(nOffSet, nOrigin) class BIFWFileIO
	local nRet := -1
	
	if ::isOpen()
	   nRet := FSeek(::getHandle(), nOffSet, nOrigin)
	endif

return nRet  

/*-------------------------------------------------------------------------------------
@method exists()
Verifica a existencia do arquivo.
@return Indica se existe o arquivo.
--------------------------------------------------------------------------------------*/
method exists() class BIFWFileIO

return (file(::getFilename()))

/*-------------------------------------------------------------------------------------
@method erase()
Remove o arquivo do disco.
@return Indica se a remoção obteve sucesso.
--------------------------------------------------------------------------------------*/
method erase() class BIFWFileIO

return (ferase(::getFilename())!=-1)

method getHandle() class BIFWFileIO  

return ::FHandle
  
method getFilename() class BIFWFileIO  

return ::FFilename

/*-------------------------------------------------------------------------------------
@method chgFileExt(cExtension)
Troca a extensão do nome de arquivo.
@cExtension - Nova extensão
@return nome do arquivo com a nova extensão.
--------------------------------------------------------------------------------------*/
method chgFileExt(cExtension) class BIFWFileIO
  paramtype 0 var cExtension as character

return biFwChgFileExt(::getFilename(), cExtension)

/*-------------------------------------------------------------------------------------
@method copyFile(cDestino)
Copia o arquivo da Origem para o destino.
@cDestino 	- Caminho e nome do arquivo de destino.
@return Indica se a copia foi efetuada.
--------------------------------------------------------------------------------------*/
method copyFile(cDestino) class BIFWFileIO
	local nTry 		:= 	0
	local lRet		:=	.T.
	local oDestino  := 	Nil
	local cBuffer	:=	""
	local nTamanho	:= 	0
	local nLidos	:=	0

  paramtype 0 var cDestino as character
  
	//Verifica se a origem esta aberta.
	do while( ! ::isOpen() .and.  nTry < 10)
		nTry ++
		::open(FO_READ)		
		sleep(500)		
	enddo
	
	if(::isOpen())
		//Tenta criar o arquivo de destino.
		oDestino := BIFWFileIO():BIFWFileIO(cDestino)
		nTry := 0
		do while(!oDestino:isOpen() .and. nTry < 10)
			nTry ++
			oDestino:create(FO_READWRITE + FO_EXCLUSIVE, .t.)
			sleep(500)		
		enddo

		//Verifica se o destino esta aberto.
		if(oDestino:isOpen())
			::goBOF()
			nTamanho := ::size()
			do while (nLidos <= nTamanho)
				nLidos += 1024
				::read(@cBuffer,1024)
				oDestino:write(cBuffer,1024)			
			enddo
			::close()
			oDestino:close()
		else
			lRet := .F.
		endif
	else
		lRet := .F.
	endif
	
	return lRet

function __BIFWFileIO()

  if .f.
    __BIFWFileIO()
  endif
  
return