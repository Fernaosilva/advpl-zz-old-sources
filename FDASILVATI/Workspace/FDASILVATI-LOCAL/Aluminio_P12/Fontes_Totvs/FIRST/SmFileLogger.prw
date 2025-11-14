#include 'totvs.ch'
#include 'SmFileLogger.ch'

/*/{Protheus.doc} SmFileLogger
	Classe para geração de arquivos de log no Servidor. Não deve ser utilizada para geração de arquivos remotos.
@author thiago.santos
@since 20/02/2014
@version 1.0

/*/
CLASS SmFileLogger

	DATA nLevel
	DATA cBaseName
	DATA nAbove

	METHOD New(cBasename, nLevel) CONSTRUCTOR
	METHOD Put(nLevel, cInfo)
	METHOD Severe(cInfo)
	METHOD Warning(cInfo)
	METHOD Info(cInfo)
	METHOD Config(cInfo)
	METHOD Fine(cInfo)
	METHOD Finer(cInfo)
	METHOD Finest(cInfo)
	METHOD SetLevel(nLevel)
	METHOD GetLvlDesc(nLevel)

ENDCLASS

/*/{Protheus.doc} New
	Construtor
@param cBaseName, character, Nome base do arquivo de log. A este nome será concatenada a data atual
@author thiago.santos
@since 20/02/2014
@version 1.0

/*/
METHOD New(cBaseName, nLevel) CLASS SmFileLogger
	Default nLevel := SMLOG_ALL
	self:cBaseName := cBaseName
	self:nLevel := nLevel
	self:nAbove := 1
Return

/*/{Protheus.doc} Put
	Insere uma nova linha no log
@param nLevel, numeric, Nível do log. O nível aumenta de acordo com a gravidade da ocorrência
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
@description

	Os seguintes valores são aceitos para nLevel:
	1000 = SMLOG_SEVERE.
	 900 = SMLOG_WARNING.
	 800 = SMLOG_INFO.
	 700 = SMLOG_CONFIG.
	 500 = SMLOG_FINE.
	 400 = SMLOG_FINER.
	 300 = SMLOG_FINEST.
/*/
METHOD Put(nLevel, cInfo) CLASS SmFileLogger
Local cName := "\system\log\"+self:cBaseName+DTOS(DATE())+".log"
Local cPath
If nLevel >= self:nLevel
	cPath := JustPath(cName)
	xMakeDir(StrTran(cPath, "/", "\"))
	Str2File(SmANSIDate()+";"+self:GetLvlDesc(nLevel)+";On "+FunName()+","+ProcName(self:nAbove)+" "+cValtoChar(ProcLine(self:nAbove))+";"+SmCSVStr(cInfo)+CRLF, cName, 1)
EndIf

Return

/*/{Protheus.doc} Severe
	Insere uma nova linha no log do tipo SEVERE
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Severe(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_SEVERE, cInfo)

/*/{Protheus.doc} Warning
	Insere uma nova linha no log do tipo WARNING
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Warning(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_WARNING, cInfo)

/*/{Protheus.doc} Info
	Insere uma nova linha no log do tipo INFO
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Info(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_INFO, cInfo)

/*/{Protheus.doc} Config
	Insere uma nova linha no log do tipo CONFIG
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Config(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_CONFIG, cInfo)

/*/{Protheus.doc} Fine
	Insere uma nova linha no log do tipo FINE
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Fine(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_FINE, cInfo)

/*/{Protheus.doc} Finer
	Insere uma nova linha no log do tipo FINER
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Finer(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_FINER, cInfo)

/*/{Protheus.doc} FINEST
	Insere uma nova linha no log do tipo FINEST
@param cInfo, character, informação a inserir na linha
@author thiago.santos
@since 20/02/2014
@version 1.0
/*/
METHOD Finest(cInfo) CLASS SmFileLogger

Return Self:Put(SMLOG_FINEST, cInfo)

/*/{Protheus.doc} SetLevel
	Determina o nível de log que deverá ser registrado no arquivo
@author thiago.santos
@since 20/02/2014
@version 1.0

@param nLevel, numérico, Nível do log que será registrado (padrão SMLOG_ALL)

@description

long_description

@example

(examples)

@see (links_or_references)

/*/
METHOD SetLevel(nLevel) CLASS SmFileLogger
	self:nLevel := nLevel
Return

/*/{Protheus.doc} GetLvlDesc
	Retorna a descrição do nível de log
@author thiago.santos
@since 20/02/2014
@version 1.0

@param nLevel, numérico, Nível do log solicitado
@return character, descrição do nível de log

/*/
METHOD GetLvlDesc(nLevel) CLASS SmFileLogger
Local cRet
Do Case
	Case nLevel == SMLOG_OFF
		cRet := "OFF"
	Case nLevel == SMLOG_SEVERE
		cRet := "SEVERE"
	Case nLevel == SMLOG_WARNING
		cRet := "WARNING"
	Case nLevel == SMLOG_INFO
		cRet := "INFO"
	Case nLevel := SMLOG_CONFIG
		cRet := "CONFIG"
	Case nLevel := SMLOG_FINE
		cRet := "FINE"
	Case nLevel := SMLOG_FINER
		cRet := "FINER"
	Case nLevel := SMLOG_FINEST
		cRet := "FINEST"
	Case nLevel := SMLOG_ALL
		cRet := "ALL"
	OtherWise
		cRet := "UNKNOWN"
EndCase

Return cRet

/*/{Protheus.doc} SmGetTblogger
	Retorna uma instância de SmTableLogger

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param cName, caracter, Nome base para o log
/*/
Function SmGetTblogger(cName)
Local oRet := SmRestBuff("SMFILELOGER_TLOGGER_" + cName)

If Empty(oRet)
	oRet := SmTableLogger():New(cName)
	SmRestBuff("SMFILELOGER_TLOGGER_" + cName, oRet)
EndIf

Return oRet

/*/{Protheus.doc} SmTableLogger
	Classe para geração de arquivos de log de interações em tabelas no Servidor. Não deve ser utilizada para geração de arquivos remotos.
@author thiago.santos
@since 20/02/2014
@version 1.0

/*/
CLASS SmTableLogger FROM SmFileLogger
	DATA aLevels
	DATA aIgnore
	METHOD New(cBasename) CONSTRUCTOR
	METHOD Insert(cTable)
	METHOD Update(cTable, aSnapShot)
	METHOD UnDelete(cTable)
	METHOD Delete(cTable)
	METHOD Select(cTable)
	METHOD SetLvlIns(nLevel)
	METHOD SetLvlUpd(nLevel)
	METHOD SetLvlDel(nLevel)
	METHOD SetLvlSel(nLevel)
	METHOD IgnoreTab(cTable, lIgnore)

ENDCLASS

/*/{Protheus.doc} New
Construtor de SmTableLogger

@author thiago.santos
@since 02/04/2014
@version 1.0

@param cBaseName, character, Nome base para o log
/*/
METHOD New(cBaseName) CLASS SmTableLogger
	_Super:New(cBaseName, SMLOG_FINER)
	self:aLevels := {SMLOG_INFO, SMLOG_FINER, SMLOG_FINE, SMLOG_FINEST}
	self:aIgnore := {}
	self:nAbove++
Return

/*/{Protheus.doc} Insert
Adiciona log de inclusão de registro 

@author thiago.santos
@since 02/04/2014
@version 1.0

@param cTable, character, Nome da Tabela
/*/
METHOD Insert(cTable) CLASS SmTableLogger
	Local cInfo
	Default cTable := ALIAS()
	If TabCanLog(self, 1, cTable)
		cInfo := Upper(cTable)+" INSERT:"+StrReg((cTable)->(dbStruct()),, cTable)
		self:Put(self:aLevels[1], cInfo)
	EndIf
Return

/*/{Protheus.doc} Update
Adiciona log de atualização de registro

@author thiago.santos
@since 02/04/2014
@version 1.0

@param cTable, character, Nome da Tabela
@param aSnapShot, array, SnapShot do registro logo antes de ser alterado

@example
Local oTLogger    := SmTableLogger():New("LOG_SB1")
Local aSnapShot := SmTabSnapShot("SB1")

RecLock("SB1", .F.)
..
.. //Códgo de atualização dos registros
..
MSUnlock()
oTLogger:Update("SB1", aSnapShot)
/*/
METHOD Update(cTable, aSnapShot) CLASS SmTableLogger
	Local aStruct
	Local nOrder
	Local cInfo
	Local nI
	Default cTable := ALIAS()
	If TabCanLog(self, 2, cTable)
		aStruct := {}
		nOrder := (cTable)->(IndexOrd())
		(cTable)->(dbSetOrder(1))
		For nI := 1 To Len(aSnapShot)
			If aSnapShot[nI, 2] != (cTable)->(&(aSnapShot[nI, 1])) ;
				.Or. aSnapShot[nI, 1] $ (cTable)->(IndexKey())
				//
				aAdd(aStruct, aSnapShot[nI])
			EndIf
		Next
		(cTable)->(dbSetOrder(nOrder))
		cInfo := Upper(cTable)+" UPDATE BEFORE: "+StrReg(aStruct, .F., cTable)+CRLF
		cInfo += Upper(cTable)+" UPDATE AFTER: "+StrReg(aStruct,, cTable)
		self:Put(self:aLevels[1], cInfo)
	EndIf
Return


/*/{Protheus.doc} UnDelete
Adiciona log de recuperação de registro 
	
@author thiago.santos
@since 03/04/2014
@version 1.0

@param cTable, character, Nome da Tabela
/*/
METHOD UnDelete(cTable) CLASS SmTableLogger
	Local cInfo
	Default cTable := ALIAS()
	If TabCanLog(self, 3, cTable)
		cInfo := Upper(cTable)+" RECALL: "+StrReg((cTable)->(dbStruct()),, cTable)
		self:Put(self:aLevels[1], cInfo)
	EndIf
Return


/*/{Protheus.doc} Delete
Adiciona log de exclusão de registro
	
@author thiago.santos
@since 03/04/2014
@version 1.0

@param cTable, character, Nome da Tabela
/*/
METHOD Delete(cTable) CLASS SmTableLogger
	Local cInfo
	Default cTable := ALIAS()
	If TabCanLog(self, 3, cTable)
		cInfo := Upper(cTable)+" DELETE: "+StrReg((cTable)->(dbStruct()),, cTable)
		self:Put(self:aLevels[1], cInfo)
	EndIf
Return


/*/{Protheus.doc} Select
Adiciona log de consulta de registro
	
@author thiago.santos
@since 03/04/2014
@version 1.0

@param cTable, character, Nome da Tabela
/*/
METHOD Select(cTable) CLASS SmTableLogger
	Local cInfo
	Default cTable := ALIAS()
	If TabCanLog(self, 4, cTable)
		cInfo := Upper(cTable)+" SELECT: "+StrReg((cTable)->(dbStruct()),, cTable)
		self:Put(self:aLevels[1], cInfo)
	EndIf
Return


/*/{Protheus.doc} SetLvlIns
Define o nível do log usado na inclusão de registros

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param nLevel, numérico, Nível do log
/*/
METHOD SetLvlIns(nLevel) CLASS SmTableLogger
	self:aLevels[1] := nLevel
Return


/*/{Protheus.doc} SetLvlUpd
Define o nível do log usado na atualização de registros

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param nLevel, numérico, Nível do log
/*/
METHOD SetLvlUpd(nLevel) CLASS SmTableLogger
	self:aLevels[2] := nLevel
Return


/*/{Protheus.doc} SetLvlDel
Define o nível do log usado na exclusão de registros

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param nLevel, numérico, Nível do log
/*/
METHOD SetLvlDel(nLevel) CLASS SmTableLogger
	self:aLevels[3] := nLevel
Return


/*/{Protheus.doc} SetLvlSel
Define o nível do log usado na consulta de registros

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param nLevel, numérico, Nível do log
/*/
METHOD SetLvlSel(nLevel) CLASS SmTableLogger
	self:aLevels[4] := nLevel
Return

/*/{Protheus.doc} TabCanLog
Verifica se o log deve ou não ser gravado

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param self, objeto, objeto da classe SmTableLogger
@param nPosLevel, numérico, nível mínimo para gravação registro
@param cTable, caracter, Nome da Tabela
/*/
Static Function TabCanLog(self, nPosLevel, cTable)

Return self:aLevels[nPosLevel] >= self:nLevel ;
		.And. aScan(self:aIgnore, Upper(cTable)) == 0 ;
		.And. GetMV("MV_TABLOG")


/*/{Protheus.doc} StrReg
Prepara os registros das tabelas para gravar no log

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param aStruct, array, array contendo as estruturas e informações dos campos da tabela que será gravada
@param lTable, boolean, define se os dados a serem gravados estão contidos em aStruct ou se serão buscados na tabela informada na variável cTable
@param cTable, caracter, Nome da Tabela
/*/
Static Function StrReg(aStruct, lTable, cTable)
Local cInfo      := ""
Local cSep       := ""
Local nI
Default lTable := .T.
Default cTable := ALIAS()

For nI := 1 To Len(aStruct)
	cInfo += cSep + aStruct[nI,1] + "="
	If lTable
		cInfo += SmCSVStr(Any2Str((cTable)->(&(aStruct[nI,1]))), ",", "'")
	Else
		cInfo += SmCSVStr(Any2Str(aStruct[nI,2]), ",", "'")
	EndIf
	cSep := ","
Next

Return cInfo


/*/{Protheus.doc} IgnoreTab
Define se a tabela deve ser ignorada para registros no log

@author paulo.barbosa
@since 03/04/2014
@version 1.0

@param cTable, character, Nome da Tabela
@param lIgnore, boolean, .T. para adicionar a tabela à lista de tabelas ignoradas e .F. para removê-la da lista
/*/
METHOD IgnoreTab(cTable, lIgnore) CLASS SmTableLogger
	Local nI         := aScan(self:aIgnore, Upper(cTable))
	Default lIgnore := .T.
	if lIgnore
		If nI == 0
			aAdd(self:aIgnore, cTable)
		EndIf
	Else
		If nI > 0
			aDel(self:aIgnore, nI)
			aSize(self:aIgnore, Len(self:aIgnore) - 1)
		EndIf
	EndIf
	self:aIgnore
Return