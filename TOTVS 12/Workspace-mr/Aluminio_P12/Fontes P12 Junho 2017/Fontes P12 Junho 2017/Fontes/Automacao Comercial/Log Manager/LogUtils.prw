#INCLUDE "PROTHEUS.CH"

Class LogUtils
	Method New()  
	Method StrToArray()
	Method StrToBoolean()
EndClass

Method New() Class LogUtils
Return Self

Method StrToArray( cString ) Class LogUtils
	Local aArray	:= {}
	Local cDivisor	:= ""
	Local cTemp		:= ""
	Local nPos		:= 0
	
	// Descobre o divisor
	If At(",", cString) > 0 ; cDivisor := "," ; EndIf
	If Empty(cDivisor) .And. At(";", cString) > 0 ; cDivisor := ";" ; EndIf
	If Empty(cDivisor) .And. At("|", cString) > 0 ; cDivisor := "|" ; EndIf	
	If Empty(cDivisor) .And. At("/", cString) > 0 ; cDivisor := "/" ; EndIf	
	If Empty(cDivisor) .And. At("\", cString) > 0 ; cDivisor := "\" ; EndIf
	
	// Transforma para array de strings
	If !Empty(cDivisor)
		cTemp := cString
		While !Empty(cTemp)
			nPos := At(cDivisor, cTemp)
			If nPos > 0
				aAdd(aArray, AllTrim(SubStr(cTemp, 1, nPos-1)))
				cTemp := SubStr(cTemp, nPos+1)
			Else
				aAdd(aArray, AllTrim(cTemp))
				cTemp := ""
			EndIf
		End
	Else
		If !Empty(cString)
			aAdd(aArray, AllTrim(cString))
		EndIf
	EndIf
Return aArray  

Method StrToBoolean( cString ) Class LogUtils
	If AllTrim(cString) == "1"
		Return .T.
	ElseIf AllTrim(cString) == "0"
		Return .F.
	EndIf
Return .F.
               
