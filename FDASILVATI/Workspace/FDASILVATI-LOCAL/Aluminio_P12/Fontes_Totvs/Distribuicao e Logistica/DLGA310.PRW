/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DLGA310   ºAutor  ³Fernando J. Siquini º Data ³  12/17/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro do Percentual de Ocupacao da Norma no Endereco    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Advanced Protheus WMS                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function DLGA310()
	AjustaSX3()
Return WMSA310()

//----------------------------------------------------------
// Função de ajuste de dicionário de campos
//----------------------------------------------------------
Static Function AjustaSX3()

	SX3->(DbSetOrder(2)) //X3_CAMPO

	If SX3->(DbSeek('DCP_LOCAL')) .And. !(AllTrim(SX3->X3_VALID) == 'ExistCpo("NNR")')
		RecLock('SX3')
		SX3->X3_VALID := 'ExistCpo("NNR")'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DCP_ENDERE')) .And. !('StaticCall' $ SX3->X3_VALID)
		RecLock('SX3')
		SX3->X3_VALID := 'ExistCpo("SBE", M->DCP_LOCAL+M->DCP_ENDERE) .And. StaticCall(WMSA310,ValidField,A,B,C)'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DCP_ESTFIS')) .And. !(AllTrim(SX3->X3_VALID) == 'ExistCpo("DC8")')
		RecLock('SX3')
		SX3->X3_VALID := 'ExistCpo("DC8")'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DCP_NORMA')) .And. !(AllTrim(SX3->X3_VALID) == 'ExistCpo("DC2")')
		RecLock('SX3')
		SX3->X3_VALID := 'ExistCpo("DC2")'
		SX3->(MsUnlock())
	EndIf

	If SX3->(DbSeek('DCP_PORCEN')) .And. !(AllTrim(SX3->X3_VALID) == 'Positivo()')
		RecLock('SX3')
		SX3->X3_VALID := 'Positivo()'
		SX3->(MsUnlock())
	EndIf

Return