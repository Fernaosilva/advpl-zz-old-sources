#Include 'Protheus.ch'

/*/{Protheus.doc} FWChkVer

Função para reprocessamentos. Ela é chamada pelo Framework a partir do RPCSETENV e logo após o logon do FIRST.
A ideia dela é centralizar um lugar onde atualizações necessárias possam ser feitas e garantidas, independente
se o acesso é feito via FIRST ou FIRSTAPI
		
@author thiago.santos
@since 28/10/2016
@version 1.0
/*/
Function FWChkVer()
Local aUp
Local oLic := SmGetLicense()
Local cLastUpFil := FWEnvCache("FWCHKVER_CLASTUPFIL")
Local cLastUpEmp := FWEnvCache("FWCHKVER_CLASTUPEMP")
Local cLastUp    := FWEnvCache("FWCHKVER_CLASTUP")

If oLic:HasCiaShop() //Mateus Boiani - Limpa registros antigos da SZX
	CleanSZX()
EndIf 

CleanCT5() //Mateus Boiani - Remoção das funções Contábeis

#IFDEF TOP
	If !Empty(aUp := RunUp("SD1", "20161027"))
		SMSQLRun("UPDATE SD1 SET D1_EMISSAO = F1_EMISSAO FROM SF1 WHERE " ;
			+ SmSubRegFil("SD1",, "SF1") ;
			+ " and D1_DOC = F1_DOC and D1_SERIE = F1_SERIE and D1_PESSOA = F1_PESSOA" ;
			+ " and D1_TIPO = F1_TIPO and D1_EMISSAO = ''")
		SaveUp(aUp)
	EndIf
#ENDIF

If !Empty(aUp := RunUp("SD3", "20161031"))
	#IFDEF TOP
		SMSQLRun("UPDATE SD3 SET D3_INVENT = '1' WHERE D3_NUMSEQ = 'INVENT'")
	#ELSE
		dbSelectArea("SD3")
		ApplyFilter("D3_NUMSEQ = 'INVENT'")
		While !Eof()
			RecLock("SD3", .F.)
			D3_INVENT = "1"
			MSUnlock()
			dbSkip()
		EndDo
		dbCloseArea()
	#ENDIF
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SX1", "20170105")) //Mateus Boiani - Melhoria no relatório de NF emitida
	FDelSX1("M1C230")
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SX1", "20170120")) //Jefferson Dias - Melhoria no relatório de Títulos baixados
	FDelSX1("M1C060")
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SX1", "20170123")) //Jefferson Dias - Melhoria no relatório de Títulos a Receber
	FDelSX1("M1C040")
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("CC2", "20170207")) //Mateus Boiani - Correção na grafia dos municipios de Mogi das Cruzes e Mogi Mirim
	DbSelectArea("CC2")
	DbSetOrder(2)//CC2_MUN+CC2_EST
	If DbSeek("MOJI-MIRIM" + SPACE(35 - LEN("MOJI-MIRIM")) + "SP")
		Reclock("CC2",.F.)
		CC2_MUN := "MOGI MIRIM"
		MsUnlock()
	EndIf
	If DbSeek("MOJI DAS CRUZES" + SPACE(35 - LEN("MOJI DAS CRUZES")) + "SP")
		Reclock("CC2",.F.)
		CC2_MUN := "MOGI DAS CRUZES"
		MsUnlock()
	EndIf
	SaveUp(aUp)
EndIf

If (oLic:nProdId != 18) .And. !Empty(aUp := RunUp("CT5", "20170210")) //Mateus Boiani - Correção na "Moeda" dos campos com fórmulas na CT5
	DbSelectArea("CT5")
	DbSetOrder(1)
	DbSeek(xFilial("CT5"), .T.)
	While !EOF()
		AltMoedaCT5({RTRIM(CT5->CT5_VLR01),;
			 RTRIM(CT5->CT5_VLR02),;
			  RTRIM(CT5->CT5_VLR03),;
			   RTRIM(CT5->CT5_VLR04),;
			    RTRIM(CT5->CT5_VLR05),;
			     RTRIM(CT5->CT5_HIST)})
		CT5->(DbSkip())
	End
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SZO", "20170310")) //Paulo Barbosa - Update no template de integração com PDV
	DbSelectArea("SZO")
	DbSetOrder(1)
	If DbSeek(xFilial("SZO")+"002040")
		Reclock("SZO",.F.)
		ZO_TPCAMPO := "2"
		ZO_EXPRESS := "IIF(Empty(JustChars(A1_CGC,'1234567890')),'',A1_CGC)"
		MsUnlock()
	EndIf
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("Z28", "20170324")) //Paulo Barbosa - Atualizar Status dos títulos vinculados a cheques (SmCheques)
	DbSelectArea("Z28")
	DbSetOrder(1)
	While Z28->( !EOF() )
		If !(Z28->Z28_STATUS $ "78")
			DbSelectArea("Z29")
			DbSetOrder(1)
			SMSeek(xFilial("Z29")+Z28->Z28_DOC)
			While !Eof() .And. Z29->Z29_DOC == Z28->Z28_DOC
				If Z29->Z29_RECPAG == "R"
					SmAtuChkSt("SE1", "E1")
				ElseIf Z29->Z29_RECPAG == "P"
					SmAtuChkSt("SE2", "E2")
				EndIf
				Z29->(DbSkip())
			EndDo
		EndIf 
		Z28->(DbSkip())
	EndDo
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SEP", "20170404")) //Thiago.santos - preenchendo EP_QTRECOR
	DbSelectArea("SEP")
	DbSetOrder(1)
	ApplyFilter("EP_QTRECOR == 0 .Or. DTOS(EP_DATALAN) == '        '")
	While SEP->( !EOF() )
		RecLock("SEP", .F.)
		EP_QTRECOR := EP_NUMPAG
		If Empty(EP_DATALAN)
			EP_DATALAN := SEP->(EP_PROXDAT - EP_DIASANT - SuperGetMV("MV_TRPROG"))
		EndIf
		MSUnlock()
		dbSkip()
	EndDo
	//Se for fly01, a antecedência padrão é de 18 meses
	NewMv("MV_TRPROG", IIF(oLic:nProdId == 18, 731, 0), "N", "Antecedência padrão para lançamento de transações programadas",;	// PORTUGUES
								"Antecedência padrão para lançamento de transações programadas",; // ESPANHOL
								"Antecedência padrão para lançamento de transações programadas" )	// INGLES
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SE1", "20170406")) //Thiago.santos - garantir que pergunte m1m010 exista
	SmPergunte("M1M010")
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SB1", "20170523")) //Paulo Barbosa - Criação do campo "% limite de desconto" no produto
	DbSelectArea("SB1")
	DbGoTop()
	While SB1->(!EOF())
		Reclock("SB1",.F.)
		B1_LIMDESC := 99.99
		MsUnlock()
		SB1->(DbSkip())
	EndDo
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SX1", "20170524")) //Jefferson Dias - Melhoria na tela de Fluxo de Caixa
	FDelSX1("M1M400")
	FDelSX1("M1C020")	
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SD3", "20170527")) //Jefferson Dias - Correção de movimentos de inventário
	#IFDEF TOP
		SMSQLRun("UPDATE SD3 SET D3_CODTM = 'XXX', D3_CF = 'AUX' WHERE D3_CF = 'RE0' AND D3_INVENT = '1'")
		SMSQLRun("UPDATE SD3 SET D3_CODTM = '999', D3_CF = 'RE0' WHERE D3_CF = 'DE0' AND D3_INVENT = '1'")
		SMSQLRun("UPDATE SD3 SET D3_CODTM = '499', D3_CF = 'DE0' WHERE D3_CF = 'AUX' AND D3_INVENT = '1'")
	#ELSE
		dbSelectArea("SD3")
		ApplyFilter("D3_CF = 'RE0' .AND. D3_INVENT = '1'")
		While SD3->(!Eof())
			RecLock("SD3", .F.)
			D3_CODTM = "XXX"
			D3_CF = "AUX"
			MSUnlock()
			dbSkip()
		EndDo
		
		ApplyFilter("D3_CF = 'DE0' .AND. D3_INVENT = '1'")
		While SD3->(!Eof())
			RecLock("SD3", .F.)
			D3_CODTM = "999"
			D3_CF = "RE0"
			MSUnlock()
			dbSkip()
		EndDo
		
		ApplyFilter("D3_CF = 'AUX' .AND. D3_INVENT = '1'")
		While SD3->(!Eof())
			RecLock("SD3", .F.)
			D3_CODTM = "499"
			D3_CF = "DE0"
			MSUnlock()
			dbSkip()
		EndDo
		dbCloseArea()
	#ENDIF
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("Z26", "20170701")) //Jefferson Dias - Correção de registros da Z26 sem código filial
	#IFDEF TOP
		SMSQLRun("UPDATE Z26 SET Z26_FILIAL = (SELECT TOP 1 ED_FILIAL FROM SED WHERE Z26.Z26_CODCAT = ED_CODCAT AND D_E_L_E_T_ = '') WHERE Z26_FILIAL = '' AND D_E_L_E_T_ = ''")
	#ELSE
		dbSelectArea("Z26")
		ApplyFilter("Z26_FILIAL = ''")
		dbSelectArea("SED")
		While Z26->(!Eof())
			If SmSeek(xFilial("SED")+Z26_CODCAT)
				RecLock("Z26", .F.)
				Z26_FILIAL := SED->ED_FILIAL
				MsUnlock()
			EndIf
		EndDo
	#ENDIF
	SaveUp(aUp)
EndIf

If !Empty(aUp := RunUp("SX6", "20170702")) //Jefferson Dias - Correção de MV_CODPROD
	PutMV("MV_CODPROD", Soma1(GetMV("MV_CODPROD")))
	SaveUp(aUp)
EndIf
	
//Final das UPs

Return

Static Function RunUp(cBaseTable, cDate)
Local nFil := IIF(Empty(cBaseTable), 0, Len(Alltrim(xFilial(cBaseTable))))
Local cSemaphore := "FWCHKVER" //Semáforo
Local cLastUpFil := FWEnvCache("FWCHKVER_CLASTUPFIL")
Local cLastUpEmp := FWEnvCache("FWCHKVER_CLASTUPEMP")
Local cLastUp    := FWEnvCache("FWCHKVER_CLASTUP")
Local lRet := .F.
Local aRet

If nFil == 2
	cSemaphore += "_" + cEmpAnt //Se for uma up executada por empresa, o semáforo só trava a empresa
ElseIf nFil == 4
	cSemaphore += "_" + cFilAnt //Se for uma up executada por filial, o semáforo só trava a filial
EndIf

//Espera qualquer up conflitante terminar de executar
WaitUp(cSemaphore)

If nFil == 0
	If cLastUp == nil
		FWEnvCache("FWCHKVER_CLASTUP", cLastUp := NVL(SmSysGet("UPDATE_GEN"), ""))
	EndIf
	lRet := cDate > cLastUp
ElseIf nFil == 2
	If cLastUpEmp == nil
		FWEnvCache("FWCHKVER_CLASTUPEMP", cLastUpEmp := NVL(SmSysGet("UPDATE_" + cEmpAnt), ""))
	EndIf
	lRet := cDate > cLastUpEmp
Else
	If cLastUpFil == nil 
		FWEnvCache("FWCHKVER_CLASTUPFIL", cLastUpFil := NVL(SmSysGet("UPDATE_" + cFilAnt), ""))
	EndIf
	lRet := cDate > cLastUpFil
EndIf

If lRet
	//tenta adicionar o semáforo, mas pode-se falhar nisso
	While !FWAddSemaphore(cSemaphore)
		Sleep(300)
		//Espera o semáforo de outra thread liberar o semáforo
		WaitUp(cSemaphore)

		//Analisa se a atualização foi executada com sucesso por outra trhead
		If nFil == 0
			FWEnvCache("FWCHKVER_CLASTUP", cLastUp := NVL(SmSysGet("UPDATE_GEN"), ""))
			lRet := cDate > cLastUp
		ElseIf nFil == 2
			FWEnvCache("FWCHKVER_CLASTUPEMP", cLastUpEmp := NVL(SmSysGet("UPDATE_" + cEmpAnt), ""))
			lRet := cDate > cLastUpEmp
		Else
			FWEnvCache("FWCHKVER_CLASTUPFIL", cLastUpFil := NVL(SmSysGet("UPDATE_" + cFilAnt), ""))
			lRet := cDate > cLastUpFil
		EndIf

		//Se for false neste ponto, é porque outra thread conseguiu executar a up e pode-se desistir e passar a próxima
		If !lRet
			Exit
		EndIf
	EndDo

	If lRet
		aRet := {cSemaphore, nFil, cDate}
		ConOut("[" + FWEnvServer() + "] Atualização " + cDate)
	EndIf
EndIf

Return aRet

Static Function WaitUp(cSemaphore)

While !FWAddSemaphore(cSemaphore, .T.)
	Sleep(100)
EndDo

Return

Static Function SaveUp(aUp)

If !Empty(aUp)
	If aUp[2] == 0
		SmSysSet("UPDATE_GEN", aUp[3])
	ElseIf aUp[2] == 2
		SmSysSet("UPDATE_" + cEmpAnt, aUp[3])
	Else
		SmSysSet("UPDATE_" + cFilAnt, aUp[3])
	EndIf

	FWDelSemaphore(aUp[1])
EndIf

Return

Static Function SmAtuChkSt(cTab, cPrefix)
Local aArea := GetArea()

DbSelectArea(cTab)
DbSetOrder(1)
If SmSeek(xFilial(cTab)+Z29->(Z29_NUM+Z29_PARCEL+Z29_TIPO+Z29_PESSOA+Z29_SERIE+AllTrim(Z29_FILORIG)))
	RecLock(cTab, .F.)
	&((cTab)->(cPrefix+"_SALCHEQ")) := Z29->Z29_VALOR
	MsUnlock()
EndIF
RestArea(aArea)
Return

Static Function CleanSZX()
Local dData := DATE()
Local cDtAnt := SmSysGet("LASTCSHOPCLEAN")
Local lDel := .F.
If (Empty(cDtAnt) .or. (dData - STOD(cDtAnt) > 30))
	If ChkFile("SZX", .T.)
		#IFDEF TOP
			SmSQLRun("DELETE FROM SZX WHERE ZX_DATA <= '" + DTOS(dData - 30) + "'")
		#ELSE
			dbSelectArea("SZX")
			dbSetOrder(3)
			ApplyFilter("DTOS(ZX_DATA) <= '" + DTOS(dData - 30) + "'")
			While !Eof()
				lDel := .T.
				Reclock("SZX", .F.)
				dbDelete()
				MSUnlock()
				dbSkip()
			EndDo
			If lDel
				DbCloseArea()
				DBUseArea(,__LocalDriver,"/data/SZX.dtc","SZX",.F.,.F.)
				PACK
			EndIf
			dbCloseArea()
		#ENDIF
		SmSysSet("LASTCSHOPCLEAN", DTOS(dData))
	EndIf
EndIf
Return

Static Function CleanCT5()

IF CT2->(RECCOUNT()) == 0
	DbSelectArea("CT5")
	DbGoTop()
	While !EOF()
		RecLock("CT5",.F.)
		dbDelete()
		MsUnlock()
		CT5->(DbSkip())
	End
EndIf

Return