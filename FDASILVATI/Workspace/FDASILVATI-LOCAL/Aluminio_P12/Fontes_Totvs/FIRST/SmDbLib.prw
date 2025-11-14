#include 'totvs.ch'
#include 'ISAMQry.ch'
#include "shell.ch"

/*/{Protheus.doc} SmDbLib
Classe para criação do banco de dados, Odbc e dbaccess.
	
@author alexandre.arume
@since 06/03/2015
@version 1.0
/*/
CLASS SmDbLib FROM SmDynamicCall

	DATA cUrl
	DATA oLic
	
	METHOD New() CONSTRUCTOR
	METHOD CreateDb()
	METHOD CreateOdbc()
	METHOD CreateDbAccess()
	
ENDCLASS

/*/{Protheus.doc} New
Construtor

@author alexandre.arume
@since 06/03/2015
@version 1.0

/*/
METHOD New() CLASS SmDbLib

	_Super:New("Database", "DatabaseLib") //Nome da DLL, Nome da pasta.

Return

/*/{Protheus.doc} CreateDb
Criação do banco de dados

@author alexandre.arume
@since 06/03/2015
@version 1.0

@param cNomeBd, character, Nome do banco de dados
@param aError, array, Vetor de erro
/*/
METHOD CreateDb(cNomeBd, cDataSource, cUserName, cPassword, cLoginAut, aError) CLASS SmDbLib
	
	Local aParam := Array(#)
	
	aParam[#"dbName"] := cNomeBd
	aParam[#"dataSource"] := cDataSource
	aParam[#"userName"] := cUserName
	aParam[#"password"] := cPassword
	aParam[#"loginAuthentication"] := cLoginAut
	
Return _Super:PostObject("clsDatabase", "CreateDb", aParam, @aError)

/*/{Protheus.doc} CreateOdbc
Criação do Odbc

@author alexandre.arume
@since 06/03/2015
@version 1.0

@param cNomeBd, character, Nome do banco de dados
@param aError, array, Vetor de erro
/*/
METHOD CreateOdbc(cNomeBd, cDataSource, cDriverName, cLoginAut, aError) CLASS SmDbLib

	Local aParam := Array(#)
	
	aParam[#"dsnName"] := cNomeBd
	aParam[#"description"] := cNomeBd
	aParam[#"database"] := cNomeBd
	aParam[#"server"] := cDataSource
	aParam[#"driverName"] := cDriverName
	aParam[#"trustedConnection"] := cLoginAut
	
Return _Super:PostObject("clsOdbc", "CreateDSN", aParam, @aError)

/*/{Protheus.doc} CreateDbAccess
Criação do DbAccess

@author alexandre.arume
@since 06/03/2015
@version 1.0

@param cNomeBd, character, Nome do banco de dados
@param aError, array, Vetor de erro
/*/
METHOD CreateDbAccess(cNomeBd, cPathDbAccess, cUserName, cPassword, aError) CLASS SmDbLib

	Local aParam := Array(#)
	
	aParam[#"dbName"] := cNomeBd
	aParam[#"path"] := cPathDbAccess
	aParam[#"user"] := cUserName
	aParam[#"password"] := cPassword
	
Return _Super:PostObject("clsDbAccess", "CreateDbAccess", aParam, @aError)

Static Function strToArray(cStr)
Local aRet := {}
Local nI

For ni := 1 to len(cStr)
	aAdd(aRet, asc(SubStr(cStr, nI, 1)))
Next

Return aRet