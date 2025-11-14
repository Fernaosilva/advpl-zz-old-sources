#include "BIDefs.ch"
#Define CRLF Chr(13)+Chr(10)
/*--------------------------------------------------------------------------------------
@class: Classe para geracao de um arquivo texto.
--------------------------------------------------------------------------------------*/
Class MsExpTxtFile     
	data cTxtName	//Nome do arquivo de texto.
	data nHdlFile	//

	method new()  constructor
	method initComponents() 
	//
	method lCloseFile()
	method lCreateFile() 
	method nHandle(nHld) 

	//Controle do arquivo de saida
	method cFileName(cName)  
	method writeLine(cLinha)
	method nWrite(cLinha)
	
EndClass

/*--------------------------------------------------------------------------------------
@ Construtor
@ return  Ojeto de exportacao
-------------------------------------------------------------------------------------*/
method new() class MsExpTxtFile
	::initComponents()
return .t.

/*--------------------------------------------------------------------------------------
@ Faz a inicializacao dos componentes.
-------------------------------------------------------------------------------------*/
method initComponents() class MsExpTxtFile
	nHdlTxtFile := 0
	cTxtName	:= "new.xml"
	
return .t.

/*
Nome do arquivo de saida
*/
method cFileName(cName) class MsExpTxtFile
	property ::cTxtName := cName
return ::cTxtName

/*
Seta o Handle para o arquivo texto.
*/
method nHandle(nHld) class MsExpTxtFile
	property ::nHdlFile := nHld
return ::nHdlFile

/*
Cria o arquivo de texto de saida
*/
method lCreateFile() class MsExpTxtFile
	local lCreated	:= .f.
	local nHdl		:= 0
	local cName		:= ::cFileName()

	if ! empty(cName)
		if file(cName)
	    	fErase(cName)
		endif
		nHdl := FCreate(cName,0)
		if nHdl > 0
			::nHandle(nHdl)
			lCreated := .t.
		endif
	endif	
	
return lCreated 

/*
Fecha o arquivo de saida
*/
method lCloseFile() class MsExpTxtFile
	local lClosed := .f.

    lClosed := FClose(::nHandle())    
	
return lClosed

/*
Grava a linha do arquivo
*/
method writeLine(cLinha,lBreakLine) class MsExpTxtFile
	default lBreakLine	:= .t.
   
	if lBreakLine
		cLinha += CRLF
	endif		

	FWrite(::nHandle(),cLinha,len(cLinha))

return .t.     

/*
Compatibilizacao com o TBIFileIO
*/
method nWrite(cLinha) class MsExpTxtFile
	::writeLine(cLinha,.f.)
return .t.     