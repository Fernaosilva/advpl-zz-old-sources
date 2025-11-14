#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOGFILTER.CH"

Class LogFilter
	Data oLogConfiguration

	Method New()
	Method Filter()
EndClass

Method New( oLogConfiguration ) Class LogFilter
	Self:oLogConfiguration := oLogConfiguration
Return Self

Method Filter( oLogRecord ) Class LogFilter
	Local lRet		:= .T.
	Local lFound	:= .F.
	Local oLogLevels:= LogLevels():New()
	Local oLogTypes	:= LogTypes():New()
	Local oLogUtils	:= LogUtils():New()
	Local nCount	:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra tag.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(oLogRecord:aTags) > 0
		If aScan( Self:oLogConfiguration:aTags, {|x| Lower(AllTrim(x)) == Lower(STR0001) }) == 0 // "TODOS"
			For nCount := 1 To Len(oLogRecord:aTags)
				If aScan( Self:oLogConfiguration:aTags, {|x| AllTrim(x) == AllTrim(oLogRecord:aTags[nCount]) }) > 0
					lFound := .T.
					Exit
				EndIf			
			Next
			
			If !lFound
				lRet := .F.
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra level.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. Len(Self:oLogConfiguration:aLevels) > 0
		If aScan( Self:oLogConfiguration:aLevels, {|x| x == oLogLevels:ALL[2] }) == 0
			If aScan( Self:oLogConfiguration:aLevels, {|x| x == oLogRecord:nLevel }) == 0
				lRet := .F.
			EndIf
		EndIf
	EndIf    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Type.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. Len(Self:oLogConfiguration:aTypes) > 0
		If aScan( Self:oLogConfiguration:aTypes, {|x| x == oLogTypes:ALL[2] }) == 0	
			If aScan( Self:oLogConfiguration:aTypes, {|x| x == oLogRecord:nType }) == 0
				lRet := .F.
			EndIf
		EndIf			
	EndIf    	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra User.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. Len(Self:oLogConfiguration:aUsers) > 0
		If aScan( Self:oLogConfiguration:aUsers, {|x| AllTrim(x) == AllTrim(oLogRecord:cUserId) }) == 0
			lRet := .F.
		EndIf
	EndIf    	
Return lRet