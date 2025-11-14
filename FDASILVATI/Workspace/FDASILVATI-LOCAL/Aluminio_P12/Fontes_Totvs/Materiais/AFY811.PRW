#INCLUDE 'PROTHEUS.CH'

Function AFY811()

#IFNDEF TOP
dbSelectArea("AFY")
dbSetOrder(1)
dbGoTop()
While !Eof()
	If ! Empty(AFY->AFY_ALOC)
		Reclock("AFY",.F.)
		AFY->AFY_MALOC := Bin2Str(AFY->AFY_ALOC)
		MsUnlock()
	EndIf
	dbSkip()
EndDo
dbSelectArea("AFY")
dbSetOrder(1)
#ENDIF
Return(.T.)
