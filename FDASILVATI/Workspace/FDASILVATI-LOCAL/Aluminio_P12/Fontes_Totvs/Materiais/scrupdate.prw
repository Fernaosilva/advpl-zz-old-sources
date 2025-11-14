Function SCRUpdate()

dbSelectArea("SAK")
dbSetOrder(2)
dbSelectArea("SCR")
dbGoTop()
While !Eof()
	SAK->(dbSeek(xFilial("SAK")+SCR->CR_USER))
	Reclock("SCR",.F.)
	CR_TIPO := "PC"
	CR_APROV:= SAK->AK_APROV
	If CR_USER != CR_USERLIB
		SAK->(dbSeek(xFilial("SAK")+SCR->CR_USERLIB))
		CR_LIBAPRO:= SAK->AK_APROV
	EndIf
	CR_LIBAPRO:= SAK->AK_APROV
	MsUnlock()
	dbSkip()
EndDo
dbSelectArea("SAK")
dbSetOrder(1)
Return(.T.)