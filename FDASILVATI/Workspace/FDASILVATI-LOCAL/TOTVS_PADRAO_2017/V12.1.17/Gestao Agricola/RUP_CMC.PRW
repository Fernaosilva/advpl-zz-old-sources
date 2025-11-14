#Include 'Protheus.ch'
/*{Protheus.doc}
Função de compatibilização do release incremental.
Função chamada apartir da rotina RUP_AGR  */
Function RUP_CMC( )
	
	AjustaSX3()

Return .T.

Static Function AjustaSX3()
	
	//Atualiza tamanho 	
	DbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	
	//usado
	if SX3->(DbSeek("NN8_QTDRES"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_QTDRES.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	
	if SX3->(DbSeek("NN8_QTENAF"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_QTENAF.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	
	if SX3->(DbSeek("NN8_VALLQT"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_VALLQT.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	
	if SX3->(DbSeek("NN8_VLRLQT"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_VLRLQT.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	
	if SX3->(DbSeek("NN8_FREFIN"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_FREFIN.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	
	if SX3->(DbSeek("NN8_SEGFIN"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_SEGFIN.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	
	if SX3->(DbSeek("NN8_DSPFIN"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_DSPFIN.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf	
	
	if SX3->(DbSeek("NN8_DTPAGT"))
		conout("[RUP_AGR] Alterando o SX3->X3_USADO do campo NN8_DTPAGT.")
		RecLock("SX3")
		SX3->X3_USADO := "€€€€€€€€€€€€€€ " //usado
		SX3->(MsUnlock())
	EndIf
	If SX3->(DbSeek("DX6_DESBAL"))
		conout("[RUP_AGR] Alterando o X3_RELAÇÃO e o X3_INIBRW do campo DX6_DESBAL.")
		RecLock("SX3")
		SX3->X3_RELACAO := 'IIF(!INCLUI,Posicione("DX5",1,M->DX6_FILIAL+M->DX6_CODBAL,"DX5_DESCRI")," ")'
		SX3->X3_INIBRW  := 'Posicione("DX5",1,DX6->DX6_FILIAL+DX6->DX6_CODBAL,"DX5_DESCRI")'
		SX3->(MsUnlock())
	EndIf
	conout("[RUP_AGR] fim da EXECUCAO.")
		
Return  Nil	