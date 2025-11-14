#INCLUDE "PROTHEUS.CH"

Class LogConsole
	Method New()
	Method Log()
	Method IsFisical()
	Method HasParValue()
	Method GetParValue()
	
EndClass
                
Method New() Class LogConsole
Return

Method Log( oLogRecord ) Class LogConsole
	Local cTags			:= ""
	Local nCount		:= 0
	Local oLogLevels	:= LogLevels():New()
	Local oLogTypes		:= LogTypes():New()
	Static nLastSeconds	:= 0
	
	For nCount := 1 To Len(oLogRecord:aTags)   
		cTags += oLogRecord:aTags[nCount] + If(Len(oLogRecord:aTags)<>nCount,",","")
	Next
	ConOut( "[" + oLogLevels:GetName(oLogRecord:nLevel) + "][CLIENT] [Thread " + AllTrim(Str(oLogRecord:nThread)) + "] [" + DTOC(oLogRecord:dDate) + " " + oLogRecord:cTime + IF(nLastSeconds > 0, PadR(" = " + AllTrim(Str(oLogRecord:nSeconds - nLastSeconds)),10), Space(10)) + "] [User " + oLogRecord:cUserID + "][Type " + oLogTypes:GetName(oLogRecord:nType) + "] " + oLogRecord:cMessage + " [Tags " + cTags + "]" )
	nLastSeconds := oLogRecord:nSeconds
Return  

Method IsFisical() Class LogConsole
Return .F.
        
Method HasParValue() Class LogConsole
Return .F.

Method GetParValue() Class LogConsole
Return ""