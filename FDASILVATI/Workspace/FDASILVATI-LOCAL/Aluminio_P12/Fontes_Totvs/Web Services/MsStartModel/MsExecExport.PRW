#INCLUDE "MsExecExport.ch"
#include "BIDefs.ch"
#Define ERRO 	"Error"
#Define ALERTA 	"Warning"

/*--------------------------------------------------------------------------------------
@class: MsExecExport
Faz a exportacao de um arquivo texto baseado em um modelo XML.
--------------------------------------------------------------------------------------*/
Class MsExecExport
	//Propriedades para execução		
	data oXML_Model		//Modelo carregado.
	data oTxtFile		//Arquivo texto
	data oLogFile		//Arquivo de log.
	data cModel_File	//
	data lOk			//
	data cDestTXT		
		
	//Construtor
	method New() constructor
	method initComponents()
	
	//Controle do modelo	
	method cModelFile(cDir)	
	method lLoadModel()		
	method oXMLModel(oXML) 
	method oTxtFile(oTXT)
	method lCreateTxtFile(cName)
	method processNode(aNodes)
	method execExport()
	method lProcDetalhes(aDetalhes)
	method cGetFldValue(xValor,oFld)
	method xToString(xValue)	
	method execCpoFunction(xValor,oFld)	
	method regEvent(lOnScreen,cAlertType,cMessage,cSoluction) 
	method endExport() 
	
EndClass

/*--------------------------------------------------------------------------------------
@constructor New()
@param .
Construtor do objeto
--------------------------------------------------------------------------------------*/
method New() class MsExecExport
	::initComponents()
return .t.

/*------------------------------------------------------------------------------------
@Faz a inicializacao dos atributos
--------------------------------------------------------------------------------------*/
method initComponents() class MsExecExport
	::oTxtFile 		:=	nil 
	::cModel_File	:=	nil
	::lOk			:= .t.
	::cDestTXT		:=	""
return .t. 

/*--------------------------------------------------------------------------------------
@Diretorio onde esta o arquivo de modelo.
--------------------------------------------------------------------------------------*/
method cModelFile(cModFile) class MsExecExport
	property ::cModel_File := cModFile
return ::cModel_File 

/*--------------------------------------------------------------------------------------
@Modelo para geracao do arquivo texto
--------------------------------------------------------------------------------------*/
method oXMLModel(oXML) class MsExecExport
	property ::oXML_Model := oXML
return ::oXML_Model

/*--------------------------------------------------------------------------------------
@Arquivo texto de saida.
--------------------------------------------------------------------------------------*/
method oTxtFile(oTXT) class MsExecExport
	property ::oTxtFile := oTXT
return ::oTxtFile


/*--------------------------------------------------------------------------------------
@ Faz o carregamento do modelo.
--------------------------------------------------------------------------------------*/
method lLoadModel() class MsExecExport
	local lLoaded 	:=	.t.
	local cErro		:=	""
	local cAviso	:=	""
	local bError	:=	""
	local oTmpXML	:=	nil

	if file(::cModelFile())
		oTmpXML := XmlParserFile(::cModelFile(),"_",@cErro,@cAviso) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Identificacao do cabecalho da mensagem XML                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ( Empty(cErro) .And. Empty(cAviso) .And. oTmpXML <> Nil)
			bError := ErrorBlock({|| lLoaded := .T.})
			Begin Sequence
				::oXMLModel(oTmpXML)
			End Sequence
			ErrorBlock(bError)
		else
			msgStop(STR0001) //"Não foi possivel fazer o parse do modelo XML."
			lLoaded := .f.
		endIf
	else
		msgStop(STR0002) //"Arquivo de modelo não encontrado."
		lLoaded := .f.	
	endif
	
return lLoaded

/*--------------------------------------------------------------------------------------
@ Cria o arquivo de exportacao TXT
@ param cFilesDet = local e nomo do arquivo texto.
@ return .t. se o arquivo foi criado.
--------------------------------------------------------------------------------------*/
method lCreateTxtFile(cFileDest) class MsExecExport
	local lCreated 	:= 	.f.
	local oFile		:=	MsExpTxtFile():new()
	local oLogFile	:=	MsExpTxtFile():new()
	local cLogName	:=	lower(cFileDest)
	local cDir		:=	""
	local cFileName	:=	""
	local cExt		:=	""
	//Salvando o local para gravacao do arquivo na estacao
	::cDestTXT		:=	cFileDest
	
	SplitPath(cFileDest,"" ,@cDir ,@cFileName,@cExt)	
	cFileDest:="\msstartexp\generated\"+cFileName+cExt
	oFile:cFileName(cFileDest)
	lCreated := oFile:lCreateFile()
	if lCreated
		::oTxtFile(oFile)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Criacao do arquivo de log.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SplitPath(cLogName,"" ,@cDir ,@cFileName,@cExt)
		cLogName:="\MsStartExp\Log\"+cFileName+".log"
		oLogFile:cFileName(cLogName) 
		//Criando o arquivo de log.
		if oLogFile:lCreateFile()
			::oLogFile := oLogFile
		else
			::oLogFile := nil
		endif		
	else
		::oTxtFile(nil)	
	endif		
	
return lCreated

/*--------------------------------------------------------------------------------------
@ Executa a exportacao de um item do arquivo.. 
@ return .t. para exportacao ok.
--------------------------------------------------------------------------------------*/
method execExport() class MsExecExport
	local oXML 		:=	::oXMLModel()
	local aItens	:=	{}
	local xTmpXMLNo	:=	nil
	local bError	:=	nil
	local lOk		:=	.t.

	if ValType(oXML) != "U"
		bError	:= ErrorBlock({||lOk := .f.})	
		Begin Sequence
			xTmpXMLNo := oXML:_MSDOC:_MESSAGE:_MS_AUTO:_DATACOLLECTION:_ITEM
			if valType(xTmpXMLNo) != "A"
				aadd(aItens,xTmpXMLNo)
			else
				aItens:=xTmpXMLNo
			endif
			//Inicio do processamentos dos nos XML.
			lOk := ::processNode(aItens)			
		End Sequence
		ErrorBlock(bError)
		if lOk
			::regEvent(.f.,ALERTA,STR0003) //"Exportação finalizada com sucesso."
		else
			::regEvent(.f.,ERRO,STR0004,STR0005) //"Houve um erro na exportação do arquivo."###"Verifique o arquivo de log no servidor para maiores detalhes."
		endif
	else
		::regEvent(.f.,ERRO,STR0006,STR0007) //"O arquivo XML esta invalido."###"Verifica o caminho informado do XML."
	endif

	//Salvando a variavel de erro
	::lOk := ::lOk .and. lOk
	
return lOk

/*--------------------------------------------------------------------------------------
@ Faz o processamento do no XML.
@ return .t. para exportacao ok.
--------------------------------------------------------------------------------------*/
method processNode(aNodes) class MsExecExport
	local cWhileCond:=	""
	local cNextCond	:=	""
	local cVarRecno	:=	""	
	local nTotIte	:=	len(aNodes) 
	local nPosOper	:=	0
	local nLastRecno:=	-1
	local nItem		:=	0	
	local aDetalhes	:=	{}
	local xDetalhes	:=	nil
	local lOk		:=	.t.

	for nItem := 1 to nTotIte
		cWhileCond	:=	alltrim(aNodes[nItem]:_WHILECOMMAND:TEXT)
		cNextCond	:=	alltrim(aNodes[nItem]:_NEXTCOMMAND:TEXT)
		xDetalhes	:=	aNodes[nItem]:_DATA
		
		if valType(xDetalhes) != "A"
			aadd(aDetalhes,xDetalhes)
		else
			aDetalhes:=xDetalhes
		endif 

		//Verifica como devo gravar.		
		if ! empty(cWhileCond) 
			nPosOper	:=	at("->",cNextCond)
			if nPosOper > 0 .and. at("->",cNextCond) > 0
				cVarRecno := subst(cNextCond,nPosOper-3,5)+"(recno())"
				while &(cWhileCond) 
					::lProcDetalhes(aDetalhes)
					nLastRecno	:=  &(cVarRecno)
					&(cNextCond)
					if &(cVarRecno) == nLastRecno
						::regEvent(.t.,ERRO,STR0008 + cNextCond + STR0009,STR0010) //"A função"###" de salto não alterou o posicionamento do registro."###"Corrigir o campo função de salto."
						lOk	:= .f.
						exit
					endif
				enddo
			else
				::regEvent(.t.,ERRO,STR0011,STR0012) //"As funções de laço e salto devem fazer uso do operador [->]."###"Corrija as funções de laço e salto."
			endif
		else
			::lProcDetalhes(aDetalhes)
		endif			
		
	next nItem
	
return lOk  


/*--------------------------------------------------------------------------------------
@ Processa os detalhes do arquivo.
@ param  aDetalhes array com o detalhes para exportacao.
@ return .t. para processamento ok
--------------------------------------------------------------------------------------*/
method lProcDetalhes(aDetalhes) class MsExecExport
	local nTotFld	:= len(aDetalhes) 
	local nFld		:= 0
	local cTmpLine	:= ""
	local cTableFld	:= ""
	local xTmpValor	:= ""
	local cField	:= ""
	
	for nFld := 1 to nTotFld
		cTableFld	:=	aDetalhes[nFld]:_FIELDTABLE:TEXT
		cField		:=	alltrim(aDetalhes[nFld]:_FIELDNAME:TEXT)
		if cTableFld == "NOTABLE"
			xTmpValor	:=	cField
		else
			cField 		:= cTableFld+cField
			xTmpValor	:=	&(cField)
		endif
		//Salvando o valor da linha.
		cTmpLine += ::cGetFldValue(xTmpValor,aDetalhes[nFld])
	next nFld
	
	::oTxtFile():writeLine(cTmpLine)
	
return .t.  

/*--------------------------------------------------------------------------------------
@ Retorna o valor do campo
@ param	xValor qualquer valor.
  		oValor no XML com a descricao dos dados do campo.
@ return  String com valor
--------------------------------------------------------------------------------------*/
method cGetFldValue(xValor,oFld) class MsExecExport
	local cValor 	:=	""
	local nCpoSize	:=	val(oFld:_FIELDSIZE:TEXT)
	local cCpoAlign	:=	oFld:_FIELDALIGN:TEXT 
	local cCpoFill	:=	if(empty(oFld:_FIELDFILL:TEXT)," ",oFld:_FIELDFILL:TEXT) 
	local cCpoFunc	:=	alltrim(oFld:_FIELDFUNCTION:TEXT)

	if ! empty(cCpoFunc)
		xValor	:=	::execCpoFunction(xValor,oFld)
	endif

	cValor 	:=	::xToString(xValor)
		
	if cCpoAlign == "E" .or. cCpoAlign == "2"
		cValor := padL(cValor,nCpoSize,cCpoFill)
	else
		cValor := padR(cValor,nCpoSize,cCpoFill)
	endif
	
return cValor


/*--------------------------------------------------------------------------------------
@ Converte um valor para string
@ param	xValor qualquer valor.
@ return  String com valor
--------------------------------------------------------------------------------------*/
method xToString(xValue) class MsExecExport
	local cRet 		:= ""
	local cValType	:= valType(xValue)
	
	do case
		case cValType == "C" .or. cValType == "M"
			cRet := xValue
		case cValType == "N"
			cRet := allTrim(str(xValue))
		case cValType == "D"
			cRet := dtoc(xValue)
		case cValType == "L"
			cRet := if(xValue, ".T.", ".F." )
	endcase
	
	cRet := alltrim(cRet)
	
return cRet

/*--------------------------------------------------------------------------------------
@ Executa a funçao de um campo 
@ param	xValor qualquer valor.
  		oValor no XML com a descricao dos dados do campo.
@ return  String com valor
--------------------------------------------------------------------------------------*/
method execCpoFunction(xValor,oFld) class MsExecExport
	local cFuncao	:=	alltrim(oFld:_FIELDFUNCTION:TEXT)  
	local cFldName	:= 	alltrim(oFld:_FIELDNAME:TEXT)
	local cFldType	:=	alltrim(oFld:_FIELDTYPE:TEXT)
	local cFunName	:=	""   

	local nPosFun	:=	at("(",cFuncao) 
	
	cFunName :=	left(cFuncao,nPosFun-1)
	
	if findFunction(cFunName) 
		if cFldType == "N"
			cFuncao := strTran(cFuncao,cFldName,::xToString(xValor))
		elseif cFldType == "C" .or. cFldType == "M"
			cFuncao := strTran(cFuncao,cFldName,"'"+::xToString(xValor)+"'")
		elseif cFldType == "D"		
			cFuncao := strTran(cFuncao,cFldName,"cTod('"+::xToString(xValor)+"')")
		elseif cFldType == "L"
			cFuncao := strTran(cFuncao,cFldName,::xToString(xValor))
		endif
		xValor := &(cFuncao)
	else
		::regEvent(.t.,ERRO,STR0013+ cFunName+STR0014,STR0015) //"Funcao "###" não encontrada no repositório."###"Compile a função no ambiente atual."
	endif

return xValor

/*--------------------------------------------------------------------------------------
@ Registra um evento no log.
@ param	ParamL01 Deve ser mostrado na tela
  		paramC01 Tipo do Alerta
  		paramC02 Mensagem para o alerta.
  		paramC03 Solucao do erro
@ return  String com valor
--------------------------------------------------------------------------------------*/
method regEvent(lOnScreen,cAlertType,cMessage,cSoluction) class MsExecExport
	local cMsg	:=	""
	default cSoluction := ""
	
	if lOnScreen
		if cAlertType == ALERTA
			msgAlert(cMessage)	
		elseif cAlertType == ERRO
			msgStop(STR0016+CRLF+ cMessage +CRLF+STR0017+CRLF+cSoluction) //"Erro: "###"Solução: "
		endif
	endif
	
	cMsg := "--------------------------------------------------------------"+CRLF
	cMsg += STR0018	+ CRLF //"Registro de evento "
	cMsg += STR0019	+ cAlertType +CRLF //"Tipo: "
	cMsg += STR0020	+ dToC(Date())+" "+Time()+CRLF //"Data: "
	cMsg += STR0021 + cMessage	+CRLF //"Descricao: "
	if empty(cSoluction)
		cMsg += STR0022 +cSoluction	+CRLF //"Solucao: "
	endif
	cMsg += "--------------------------------------------------------------"+CRLF	

	if valType(::oLogFile) != "U" 
		::oLogFile:writeLine(cMsg)	
	endif		
				
return .t.

/*--------------------------------------------------------------------------------------
@ Finaliza a exportacao
--------------------------------------------------------------------------------------*/
method endExport() class MsExecExport
	local cTxtOri	:= 	::oTxtFile:cFileName()
	local cDir		:=	""
	local cFileName	:=	""
	local cExt		:=	""
	local cDisk		:=	""

	::oLogFile:lCloseFile()	
	::oTxtFile:lCloseFile()	
	if ::lOk 
		SplitPath(::cDestTXT,@cDisk,@cDir ,@cFileName,@cExt)	
		if cpys2t(cTxtOri,(cDisk+cDir), .f.)
			msgAlert(STR0023)//"Exportação finalizada."
		else
			msgAlert(STR0024)//"Houve um erro na copia do arquivo do servidor para a estação."
		endif			
	else
		msgAlert(STR0025) //"Ocorreram problemas durante a exportação. Por favor, verifique o arquivo de log."
	endif
	
return .t.

/*--------------------------------------------------------------------------------------
@ Cria um novo objeto de exporta
  		paramC01 Arquivo de modelo
  		paramC02 Arquivo de destino
@ return  Ojeto de exportacao
-------------------------------------------------------------------------------------*/
function msFastNewExp(cModelFile,cTxtFile)
	local oExport := MsExecExport():new()
	oExport:cModelFile(cModelFile)
	
	if oExport:lLoadModel()	.and. oExport:lCreateTxtFile(cTxtFile)
		return oExport	
	else
		return nil			
	endif		
return .t.

/*--------------------------------------------------------------------------------------
@ Registra um evento no log.
@ param	ParamO01 Objeto de log valido.
@ return  true se gravou.
--------------------------------------------------------------------------------------*/
function msFastWrite(oExport)
	lOk := oExport:execExport()
return lOk

/*--------------------------------------------------------------------------------------
@ Encerra objeto de exportacao
@ param	ParamO01 Objeto de log valido.
@ return  true se finalizou
--------------------------------------------------------------------------------------*/
function msFastEnd(oExport)
	lOk := oExport:endExport()
return lOk