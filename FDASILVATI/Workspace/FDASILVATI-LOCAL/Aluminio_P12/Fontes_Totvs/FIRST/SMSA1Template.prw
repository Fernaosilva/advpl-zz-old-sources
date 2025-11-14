#Include 'Protheus.ch'

Function SmSA1Template()
Local oLic := SmGetLicense()

dbSelectArea("SA1")
If oLic:nProdID == 18
	dbSetorder(1)
	If !dbSeek(xFilial("SA1") + "CFINAL")
		RecLock("SA1", .T.)
		A1_FILIAL  := xFilial("SA1")
		A1_PESSOA  := "CFINAL"
		A1_NOME    := "CONSUMIDOR FINAL"
		A1_CLIENTE := "S"
		A1_FORNEC  := "N"
		A1_VEND    := "N"
		A1_PAIS    := "1058"
		A1_TPCGC   := "F"
		A1_CGC     := "00000000191"
		A1_TABELA  := "001"
		A1_ATIVO   := "1"
		MSUnlock()
	EndIf
EndIf
dbSetorder(16)
If dbSeek(xFilial("SA1") + " ")
	#IFDEF TOP
		SmSQLRun("UPDATE SA1 SET A1_ETRANSP = 'S' WHERE A1_ETRANSP = '' and A1_FORNEC = 'S' and SubString(A1_PESSOA,1,1) = 'T'", "SA1")
		SmSQLRun("UPDATE SA1 SET A1_ETRANSP = 'N' WHERE A1_ETRANSP = '' and (A1_FORNEC != 'S' or SubString(A1_PESSOA,1,1) != 'T')", "SA1")
	#ELSE
		While dbSeek(xFilial("SA1") + " ")
			RecLock("SA1", .F.)
			A1_ETRANSP := IIF(A1_ETRANSP == ' ' .and. A1_FORNEC == 'S' .and. SubStr(A1_PESSOA, 1, 1) == 'T', 'S', 'N')
			MSUnlock()
		EndDo
	#ENDIF
Endif

dbSetorder(1)
Return