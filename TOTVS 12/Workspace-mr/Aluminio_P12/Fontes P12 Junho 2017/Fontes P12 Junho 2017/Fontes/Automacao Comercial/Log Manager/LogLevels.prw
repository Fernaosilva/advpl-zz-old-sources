#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOGLEVELS.CH"

Class LogLevels
	Data ALL
	Data SEVERE
	Data WARNING
	Data INFO
	Data CONFIG
	Data FINE
	
	Method New()
	Method GetName()
	Method GetNumber()
	Method GetBMP()
	Method GetLevels()
EndClass

Method New() Class LogLevels
	Self:ALL		:= {STR0001   ,99}// "TODOS"
	Self:CONFIG		:= {STR0002   ,5} // "CONFIGURACAO"
	Self:SEVERE		:= {STR0003   ,4} // "CRITICO"
	Self:WARNING	:= {STR0004   ,3} // "ALERTA"
	Self:INFO		:= {STR0005   ,2} // "INFORMACAO"
	Self:FINE		:= {STR0006   ,1} // "OK"
Return

Method GetName( nNumber ) Class LogLevels
Local aSelf := ClassDataArr(Self)

Return AllTrim(aSelf[aScan(aSelf, {|x| x[2,2] == nNumber })][2,1])

Method GetNumber( cName ) Class LogLevels
Local aSelf := ClassDataArr(Self)
Local nRet  := 0
Local nPos  := aScan(aSelf, {|x| AllTrim(x[2,1]) == AllTrim(cName)})

If nPos > 0
	nRet := aSelf[nPos][2,2]
EndIf

Return nRet

Method GetBMP( uLevel ) Class LogLevels
	If ValType(uLevel) == "N"
		If uLevel == 3
			Return Self:FINE_BMP
		ElseIf uLevel == 4
			Return Self:CONFIG_BMP
		ElseIf uLevel == 5
			Return Self:INFO_BMP
		ElseIf uLevel == 6
			Return Self:WARNING_BMP
		ElseIf uLevel == 7
			Return Self:SEVERE_BMP
		EndIf
	ElseIf ValType(uLevel) == "C"
		If uLevel == "FINEST"
			Return Self:FINEST_BMP
		ElseIf uLevel == "FINER"
			Return Self:FINER_BMP
		ElseIf uLevel == "OK"
			Return Self:FINE_BMP
		ElseIf uLevel == "CONFIGURACAO"
			Return Self:CONFIG_BMP
		ElseIf uLevel == "INFORMACAO"
			Return Self:INFO_BMP
		ElseIf uLevel == "ALERTA"
			Return Self:WARNING_BMP
		ElseIf uLevel == "SEVERE"
			Return Self:CRITICO_BMP
		EndIf		
	EndIf
Return

Method GetLevels() Class LogLevels
	Local aRet		:= {}
	Local aTemp		:= ClassDataArr(Self)
	Local nCount	:= 0
	
	For nCount := 1 To Len(aTemp)
		If At("_BMP", aTemp[nCount][1]) == 0
			aAdd( aRet, aTemp[nCount][1] )
		EndIf
	Next	
Return aRet