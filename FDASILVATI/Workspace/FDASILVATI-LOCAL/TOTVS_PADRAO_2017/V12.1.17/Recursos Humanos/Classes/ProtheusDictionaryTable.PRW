#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

CLASS ProtheusDictionaryTable FROM LongClassName
	METHOD New() CONSTRUCTOR
		
	METHOD IsShared(cArquivo) 
	METHOD IsExclusive(cArquivo)	
ENDCLASS


/// <summary>
/// 	Initializes a new instance of the class.
/// </summary>
/// <returns></returns>
METHOD New() CLASS ProtheusDictionaryTable
RETURN SELF


/// <summary>
/// 	
/// </summary>
/// <returns></returns>
METHOD IsShared(cTableName) CLASS ProtheusDictionaryTable
	Local aArea := GetArea()
	Local lCompart

	PARAMTYPE 0 VAR cTableName AS CHARACTER
	
	DbSelectArea("SX2")

	If !DbSeek(cTableName)
		UserException("Tabela nao encontrada no dicionario: " + cTableName)
	EndIf

	lCompart := (SX2->X2_MODO == "C")
	
	RestArea(aArea)
Return lCompart


/// <summary>
/// 	
/// </summary>
/// <returns></returns>
METHOD IsExclusive(cTableName) CLASS ProtheusDictionaryTable
	PARAMTYPE 0 VAR cTableName AS CHARACTER
RETURN .NOT. SELF:IsShared(cArquivo)
