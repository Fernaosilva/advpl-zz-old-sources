#INCLUDE "PROTHEUS.CH"

Static cFileNameDefault := GetSrvProfString("StartPath", "\SYSTEM\")+"LOG_LOJA"+GetDBExtension()

Class LogConfiguration
	Data lActive
	Data lHistory
	Data aTags
	Data aLevels
	Data aTypes
	Data aUsers
	Data cPath
	Data aoOutInstance
	
	Method New()
	Method ReadFromINI()
	Method WriteDefaultConfigurations()
EndClass

Method New() Class LogConfiguration
	Self:lActive		:= .F.
	Self:lHistory		:= .T.
	Self:aTags			:= {}
	Self:aLevels		:= {}
	Self:aTypes	 		:= {}
	Self:aUsers	 		:= {}
	Self:cPath		    := GetPvProfString("LOGMANAGER", "PATH", cFileNameDefault, GetAdv97())
	Self:aoOutInstance	:= {LogConsole():New()}
Return

Method ReadFromINI() Class LogConfiguration
	Local cActive		:= ""
	Local cHistory		:= ""
	Local cTags			:= ""
	Local cLevels		:= ""
	Local aLevels		:= {}
	Local cTypes		:= ""
	Local aTypes		:= {}
	Local cUsers		:= ""
	Local cOut			:= ""
	Local aOutInstance	:= {}
	Local nCount		:= {}
	Local nPos			:= 0
	Local cPar			:= ""
	Local oLogUtils		:= LogUtils():New()
	
	If Empty(GetPvProfString("LOGMANAGER", "ACTIVE", "", GetAdv97()))
		Self:WriteDefaultConfigurations()
	EndIf
	
	/*
		Pega propriedade ACTIVE
	*/
	cActive     := GetPvProfString("LOGMANAGER", "ACTIVE", "1", GetAdv97())
	Self:lActive:= oLogUtils:StrToBoolean(cActive)		

	/*
		Pega propriedade TAGS
	*/
	cTags := GetPvProfString("LOGMANAGER", "TAGS", "", GetAdv97())
	Self:aTags := oLogUtils:StrToArray(cTags)	
	If Len(Self:aTags) == 0
		aAdd(Self:aTags, "TODOS")
	EndIf
	
	/*
		Pega propriedade LEVELS
	*/
	cLevels	:= GetPvProfString("LOGMANAGER", "LEVELS", "", GetAdv97())
	aLevels	:= oLogUtils:StrToArray(cLevels)
	
	For nCount := 1 To Len(aLevels)
		If Len(aLevels[nCount])==1 .And. IsDigit(aLevels[nCount])
			aAdd(Self:aLevels, Val(aLevels[nCount]))
		ElseIf Len(aLevels[nCount]) > 0 .And. aScan(ClassDataArr(oLogLevels), {|x| x[2,1] == aLevels[nCount]}) > 0
			aAdd(Self:aLevels, ClassDataArr(oLogLevels)[aScan(ClassDataArr(oLogLevels), {|x| x[2,1] == aLevels[nCount]})][2,2])
		EndIf			
	Next
	
	/*
		Pega propriedade TYPES
	*/
	cTypes 				:= GetPvProfString("LOGMANAGER", "TYPES", "", GetAdv97())
	aTypes 				:= oLogUtils:StrToArray(cTypes)	

	For nCount := 1 To Len(aTypes)
		If Len(aTypes[nCount])==1 .And. IsDigit(aTypes[nCount])
			aAdd(Self:aTypes, Val(aTypes[nCount]))
		ElseIf Len(aTypes[nCount]) > 0 .And. aScan(ClassDataArr(oLogTypes), {|x| x[2,1] == aTypes[nCount]}) > 0
			aAdd(Self:aTypes, ClassDataArr(oLogTypes)[aScan(ClassDataArr(oLogTypes), {|x| x[2,1] == aTypes[nCount]})][2,2])
		EndIf			
	Next	
	
	/*
		Pega propriedade USERS
	*/
	cUsers 				:= GetPvProfString("LOGMANAGER", "USERS", "", GetAdv97())
	Self:aUsers 		:= oLogUtils:StrToArray(cUsers)	
	
	Self:cPath := GetPvProfString("LOGMANAGER", "PATH", cFileNameDefault, GetAdv97())
	
	/*
		Pega propriedade OUTS
	*/
	cOuts 				:= GetPvProfString("LOGMANAGER", "OUTS", "LOGCONSOLE,LOGDBF", GetAdv97())	
	aOutInstance		:= oLogUtils:StrToArray(cOuts)
	
	For nCount := 1 To Len(aOutInstance)
	
		If AllTrim(aOutInstance[nCount]) == "LOGDBF"
			cPar := GetPvProfString("LOGMANAGER", "PATH", cFileNameDefault, GetAdv97())
		EndIf
		If !Empty(cPar)
			aOutInstance[nCount] := &(aOutInstance[nCount]+"():New('" + cPar + "')")
		Else
			aOutInstance[nCount] := &(aOutInstance[nCount]+"():New()")
		EndIf
		
		cPar := ""
	Next
	If Len(aOutInstance) > 0
		Self:aoOutInstance := aOutInstance
	Endif		
Return

Method WriteDefaultConfigurations() Class LogConfiguration

DeleteSectionINI("LOGMANAGER", GetAdv97())

// Grava propriedade ACTIVE
WritePProString("LOGMANAGER", "ACTIVE", "1", GetAdv97())

// Grava propriedade TAGS
WritePProString("LOGMANAGER", "TAGS", "TODOS", GetAdv97())

// Grava propriedade USERS
WritePProString("LOGMANAGER", "USERS", "", GetAdv97())

// Grava propriedade LEVELS
WritePProString("LOGMANAGER", "LEVELS", "TODOS", GetAdv97())		

// Grava propriedade TYPES
WritePProString("LOGMANAGER", "TYPES", "TODOS", GetAdv97())

// Grava propriedade PATH 	
WritePProString("LOGMANAGER", "PATH", cFileNameDefault, GetAdv97())
 	
// Grava propriedade OUTS
WritePProString("LOGMANAGER", "OUTS", "LOGCONSOLE, LOGDBF", GetAdv97())

Return