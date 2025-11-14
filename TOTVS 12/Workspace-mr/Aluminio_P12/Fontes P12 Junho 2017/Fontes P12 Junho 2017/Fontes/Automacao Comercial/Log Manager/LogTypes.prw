#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOGTYPES.CH"

Class LogTypes
	Data ALL
	Data PROCESS
	Data TECHNICAL
	
	Method New()
	Method GetName()
	Method GetNumber()
	Method GetTypes()
EndClass

Method New() Class LogTypes
	Self:ALL		:= {STR0001  ,99} // "TODOS"
	Self:PROCESS	:= {STR0002  ,2}  // "PROCESSO"
	Self:TECHNICAL	:= {STR0003  ,1}  // "TECNICO"
Return

Method GetName( nNumber ) Class LogTypes
Local aSelf := ClassDataArr(Self)

Return AllTrim(aSelf[aScan(aSelf, {|x| x[2,2] == nNumber})][2,1])

Method GetNumber( cName ) Class LogTypes
Local aSelf := ClassDataArr(Self)
Local nRet  := 0
Local nPos  := aScan(aSelf, {|x| AllTrim(x[2,1]) == AllTrim(cName)})

If nPos > 0
	nRet := aSelf[nPos][2,2]
EndIf

Return nRet

Method GetTypes() Class LogTypes
	Local aRet		:= {}
	Local aTemp		:= ClassDataArr(Self)
	Local nCount	:= 0
	
	For nCount := 1 To Len(aTemp)
		aAdd( aRet, aTemp[nCount][1] )
	Next	
Return aRet