#INCLUDE "PROTHEUS.CH"

//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JAFATTS(oParams)

Rotina para Vincular os lançamentos à pré-fatura sendo emitida.

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201BVinc(oParams, cCodFixo, cCodPre, cCodFatAd, cCodJunc, cCodContr, cCodClien, cLoja, cCodCaso, cTEMTS, cTEMLT, cTEMDP, cTEMFX, cTEMFA)
	Local aRet       := {.T., "JA201BVinc"}
	Local aArea      := GetArea()
	Local cQryRes    := GetNextAlias()
	Local cCmd       := ""
	Local cQueryTS   := ""
	Local cQueryLT   := ""
	Local cFatura    := ""
	Local cEscr      := ""
	Local dMaiorDt   := sTod("  /  /    ")
	Local dMenorDt   := sTod("  /  /    ")
	Local nI         := 0
	Local aSqlRet    := {}
	Local cFilDtTs   := ""
	Local lVincTS    := .F.
	Local cTpHon     := JurGetDados("NT0",1,xFilial("NT0")+cCodContr, "NT0_CTPHON")
	Local cCobH      := JurGetDados("NRA",1,xFilial("NRA")+cTpHon, "NRA_COBRAH")
	Local cCobF      := JurGetDados("NRA",1,xFilial("NRA")+cTpHon, "NRA_COBRAF")
	Local lMinimo    := ( cCobH == "1" .AND. cCobF == "1" .And. JurGetDados("NT0",1,xFilial("NT0")+cCodContr, "NT0_FIXEXC") == "1" ) //Indica se o tipo de honorários é Mínimo
	Local lAtivNaoC  := SuperGetMV( 'MV_JURTS4',, .F. ) //Zera o tempo revisado de atividades nao cobraveis
	Local lRevisLD   := (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk
	Local lVincDspFx := .F.
	Local dDtIniDsp  := sTod("  /  /    ")
	Local dDtFimDsp  := sTod("  /  /    ")
	Local aRetCasMae := {}
	Local aCMaeFaTs  := {}
	Local aCMaeFaDp  := {}
	Local aCMaeFaLt  := {}
	Local cTpHonMae  := ""
	Local cClienteMae:= ""
	Local cLojaMae   := ""
	Local cCasoMae   := ""
	Local lCobHMae   := .F.
	Local lFSinc     := SuperGetMV("MV_JFSINC",.F.,'2') == '1'

	If NX5->(FieldPos('NX5_DSPFIX')) > 0
		lVincDspFx := Iif(cTEMFX == "1", JurGetDados("NX5",1,xFilial("NX5")+oParams:cCodFilaImp, "NX5_DSPFIX") == "1", .F.)
		If lVincDspFx
			dDtIniDsp  := JurGetDados("NX5",1,xFilial("NX5")+oParams:cCodFilaImp, "NX5_DREFID")
			dDtFimDsp  := JurGetDados("NX5",1,xFilial("NX5")+oParams:cCodFilaImp, "NX5_DREFFD")
		EndIf
	EndIf

	If oParams:GetTpExec() $ "3|4|5|7|MS"    //Emissão de Minuta de Pré-Fatura / Minuta de Fatura / Emissão de Fatura / Minuta Sócio
		cFatura := oParams:GetMarkFat()
		cEscr   := oParams:GetMarkEsc()
	EndIf

	If lFSinc .And. oParams:GetTpExec() == "5" .And. Empty(cCodFatAd) .And. NX8->(ColumnPos( "NX8_CLOJCM" )) > 0 // Emissão de Fatura
		If Empty(cCodPre)
			aRetCasMae  := JurGetDados("NT0", 1, xFilial("NT0") + cCodContr, {"NT0_CCLICM","NT0_CLOJCM","NT0_CCASCM","NT0_CTPHON"})
		Else
			aRetCasMae  := JurGetDados("NX8", 1, xFilial("NX8") + cCodPre + cCodContr, {"NX8_CCLICM","NX8_CLOJCM","NX8_CCASCM","NX8_CTPHON"})
		EndIf

		If Len(aRetCasMae) == 4
			cClienteMae := aRetCasMae[1]
			cLojaMae    := aRetCasMae[2]
			cCasoMae    := aRetCasMae[3]

			cTpHonMae   := aRetCasMae[4]
			lCobHMae    := JurGetDados("NRA",1,xFilial("NRA")+cTpHonMae, "NRA_COBRAH") == "1"
		EndIf
	EndIf

/****************************
// VINCULA FIXO
// vincular Fixo antes do TS,
// pois para vincular os TSs em pré-fatura de Fixo, utiliza as parcelas vinculadas
****************************/
	If aRet[1] .AND. ( cTEMFX == "1" .Or. (cTEMTS == "1" .And. lMinimo) )

		oParams:PtInternal("Vinc Lanctos do Caso - Fixo")
		If oParams:GetTpExec() == "1"

			cQueryFX :=         "	SELECT NT1.NT1_SEQUEN "+CRLF
			If oParams:GetSituac() == "1"
				cQueryFX +=        " , NT1.NT1_VALORB "+CRLF
				cQueryFX +=        " , NT1.NT1_VALORA "+CRLF
				cQueryFX +=        " , NT1.NT1_DATAIN "+CRLF
				cQueryFX +=        " , NT1.NT1_DATAFI "+CRLF
			EndIf
			cQueryFX += " FROM " + RetSqlName("NT1") + " NT1 , " +RetSqlName('NT0')+ " NT0  " + CRLF
			cQueryFX +=     " INNER JOIN " + RetSqlName("NRA") + " NRA ON (NRA.NRA_FILIAL = '" + xFilial("NRA") + "' AND "+CRLF
			cQueryFX +=                                                   " NRA.NRA_COD = NT0.NT0_CTPHON AND "+CRLF
			cQueryFX +=                                                   " NRA.D_E_L_E_T_ = ' ') "+CRLF
			cQueryFX +=     " INNER JOIN " + RetSqlName("NTH") + " NTH ON (NTH.NTH_FILIAL = '" + xFilial("NTH") +"' AND "+CRLF
			cQueryFX +=                                                   " NTH.NTH_CTPHON = NRA.NRA_COD AND "+CRLF
			cQueryFX +=                                                   " NTH.NTH_CAMPO = 'NT0_FXABM' AND "+CRLF
			cQueryFX +=                                                   " NTH.D_E_L_E_T_ = ' ') "+CRLF
			cQueryFX += " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
			cQueryFX += " AND NT1.NT1_SITUAC = '1' "+CRLF
			cQueryFX += " AND NT1.NT1_CCONTR = '" + cCodContr +"' "+CRLF
			cQueryFX += " AND NT0.NT0_FILIAL = '"+ xFilial("NT0") +"' " + CRLF
			cQueryFX += " AND NT0.D_E_L_E_T_ = ' ' " + CRLF
			cQueryFX += " AND NT0.NT0_COD = NT1.NT1_CCONTR " + CRLF
			cQueryFX += " AND NT0.NT0_SIT = '2' "  + CRLF
			cQueryFX +=     " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
			cQueryFX +=                       " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
			cQueryFX +=                       " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
			cQueryFX +=                         " AND NXA.NXA_CFIXO  = NT1.NT1_SEQUEN "+ CRLF
			cQueryFX +=                         " AND NXA.NXA_SITUAC = '1' "+ CRLF
			cQueryFX +=                         " AND NXA.NXA_TIPO = 'FT' "+ CRLF
			cQueryFX +=                         " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
			cQueryFX +=                     " ) "+ CRLF
			/*Bloco criado para exibir na fila apenas as parcelas cujo contrato possui casos válidos.*/
			cQueryFX += " AND EXISTS ( SELECT NVE.R_E_C_N_O_ FROM " + RetSqlName("NVE") + " NVE, " + CRLF
			cQueryFX +=                                         " " + RetSqlName("NUT") + " NUT "+ CRLF
			cQueryFX +=                                      " WHERE NVE.NVE_FILIAL = '"+ xFilial("NVE") +"' AND "+ CRLF
			cQueryFX +=                                      " NUT.NUT_FILIAL = '"+ xFilial("NUT") +"' AND "+ CRLF
			cQueryFX +=                                      " NUT.NUT_CCONTR = NT0.NT0_COD AND "+ CRLF
			cQueryFX +=                                      " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+ CRLF
			cQueryFX +=                                      " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+ CRLF
			cQueryFX +=                                      " NVE.NVE_ENCHON = '2' AND "+ CRLF
			cQueryFX +=                                      " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+ CRLF
			cQueryFX +=                                      " NVE.D_E_L_E_T_ = ' ' AND "+ CRLF
		//Se não for Faixa Qtdade de Casos
			cQueryFX +=                                 " (CASE WHEN NTH.NTH_VISIV = '2' THEN "+CRLF
			cQueryFX +=                                          "(CASE WHEN NVE.NVE_SITUAC = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) ELSE "+CRLF
			cQueryFX +=                                          "(CASE WHEN NVE.NVE_DTENCE >= NT1.NT1_DATAIN AND NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) "+CRLF
			cQueryFX +=                                      " END) "+CRLF
			cQueryFX +=                                    " ELSE "+CRLF
			//Se for Faixa - Qtdade de Casos - verifica o conteúdo dos campos NT0_FXABM e NT0_FXENCM além da situação do caso
			cQueryFX +=                                      " (CASE WHEN NTH.NTH_VISIV = '1' THEN "+CRLF
			cQueryFX +=                                          " (CASE WHEN NVE.NVE_SITUAC = '1' THEN (CASE WHEN NT0.NT0_FXABM = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) "+CRLF
			cQueryFX +=                                                " ELSE "+CRLF
			cQueryFX +=                                                   " (CASE WHEN NVE.NVE_DTENTR < NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
			cQueryFX +=                                                   " END) " +CRLF
			cQueryFX +=                                        " ELSE (CASE WHEN NT0.NT0_FXABM = '1' THEN (CASE WHEN NT0.NT0_FXENCM = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI AND NVE.NVE_DTENCE >= NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
			cQueryFX +=                                                   " ELSE (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI AND NVE.NVE_DTENCE >= NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
			cQueryFX +=                                                   " END ) "+CRLF
			cQueryFX +=                                                  " ELSE (CASE WHEN NT0.NT0_FXENCM = '1' THEN (CASE WHEN NVE.NVE_DTENTR < NT1.NT1_DATAIN AND NVE.NVE_DTENCE >= NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
			cQueryFX +=                                                          " ELSE (CASE WHEN NVE.NVE_DTENTR < NT1.NT1_DATAIN AND NVE.NVE_DTENCE > NT1.NT1_DATAFI THEN '1' ELSE '2' END) " +CRLF
			cQueryFX +=                                                         " END) "+CRLF
			cQueryFX +=                                                     " END) "+CRLF
			cQueryFX +=                                                " END) "+CRLF
			cQueryFX +=                                        " END) "+CRLF
			cQueryFX +=                                    " END) <> '2' "+CRLF
			cQueryFX +=             " ) "+CRLF

			//Verifica a menor data para filtrar as parcelas:
			If !Empty(oParams:GetDIniH())
				If Empty(dMenorDt) .OR. (dMenorDt < oParams:GetDIniH())
					dMenorDt := oParams:GetDIniH()
				EndIf
			EndIF

			//Verifica a maior data para filtrar as parcelas:
			If !Empty(oParams:GetDFinH())
				If Empty(dMaiorDt) .OR. (dMaiorDt < oParams:GetDFinH())
					dMaiorDt := oParams:GetDFinH()
				EndIf
			EndIF

			If !Empty(dMenorDt) .AND. !Empty(dMaiorDt)
				cQueryFX += " AND NT1.NT1_DATAFI >= '" + DtoS( dMenorDt ) +"' "+CRLF
				cQueryFX += " AND NT1.NT1_DATAFI <= '" + DtoS( dMaiorDt ) +"' "+CRLF
			EndIf
			If oParams:GetSituac() == "1"
				cQueryFX += " AND NT1.NT1_CPREFT = NT1.NT1_CPREFT "+CRLF
			 Else
				cQueryFX += " AND NT1.NT1_CPREFT = '"+ Space(TamSx3('NT1_CPREFT')[1]) + "' "+CRLF
			EndIf
			cQueryFX +=     " AND NT1.D_E_L_E_T_ = ' '"
		EndIf

		If oParams:GetTpExec() == "6" // Reemitir a pré de Fatura Cancelada
			cQueryFX := "SELECT NWE.NWE_CFIXO " + CRLF
			cQueryFX += " FROM " + RetSqlName("NWE") + " NWE " + CRLF
			cQueryFX += " WHERE	NWE.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
			cQueryFX +=   " AND NWE.NWE_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
			cQueryFX +=   " AND NWE.NWE_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
			cQueryFX +=   " AND NWE.D_E_L_E_T_ = ' ' " + CRLF

		EndIf

		If oParams:GetTpExec() == "1" .AND. oParams:GetSituac() == "1" //Conferência

			cQueryFX := ChangeQuery(cQueryFX, .F.)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryFX ), cQryRes, .T., .F. )

			TcSetField(cQryRes,'NT1_VALORB','N',TamSX3('NT1_VALORB')[1],TamSX3('NT1_VALORB')[2])
			TcSetField(cQryRes,'NT1_VALORA','N',TamSX3('NT1_VALORA')[1],TamSX3('NT1_VALORA')[2])
			TcSetField(cQryRes,'NT1_DATAIN','D',TamSX3('NT1_DATAIN')[1],TamSX3('NT1_DATAIN')[2])
			TcSetField(cQryRes,'NT1_DATAFI','D',TamSX3('NT1_DATAFI')[1],TamSX3('NT1_DATAFI')[2])

			While !(cQryRes)->(EOF())

				NWE->(DbSetOrder(1)) //  NWE_FILIAL+NWE_CFIXO+NWE_SITUAC+NWE_PRECNF+NWE_CFATUR+NWE_CESCR+NWE_CWO
				If (NWE->(MsSeek( xFilial("NWE") + (cQryRes)->NT1_SEQUEN + "1" + cCodPre  ) ))
					RecLock("NWE",.F., .F., .F., .T.)
					NWE->NWE_CANC		:= "2"
					NWE->(MsUnlock())
					NWE->(DbCommit())
				Else
					RecLock("NWE",.T.)
					NWE->NWE_FILIAL  := xFilial("NWE")
					NWE->NWE_CFIXO   := (cQryRes)->NT1_SEQUEN
					NWE->NWE_SITUAC  := "1"
					NWE->NWE_PRECNF  := cCodPre
					NWE->NWE_CANC    := "2"
					NWE->NWE_CODUSR  := oParams:GetCodUser()
					NWE->NWE_VALORB  := (cQryRes)->NT1_VALORB
					NWE->NWE_VALORA  := (cQryRes)->NT1_VALORA
					NWE->NWE_DATAIN  := (cQryRes)->NT1_DATAIN
					NWE->NWE_DATAFI  := (cQryRes)->NT1_DATAFI

					NWE->(MsUnlock())
					NWE->(DbCommit())
				EndIf
				//Grava na fila de sincronização
				J170GRAVA("NT0", xFilial("NT0") + cCodContr, "4")

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())
		EndIf

		If ( oParams:GetTpExec() $ "1|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré-Fatura

			// Se for emissão de pré, atualiza o Lançamento com o num da Pré
			cCmd := " SELECT R_E_C_N_O_ RECNO " + CRLF
			cCmd += " FROM " + RetSqlName("NT1") + CRLF
			cCmd += " WHERE NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
			cCmd += " AND NT1_SEQUEN IN ( " + cQueryFX + " ) " +CRLF
			cCmd += " AND NT1_CPREFT = '"+ Space(TamSx3('NT1_CPREFT')[1]) + "' "+CRLF
			cCmd += " AND D_E_L_E_T_ = ' ' "+CRLF

			aSqlRet := JurSQL(cCmd, {"RECNO"})

			For nI := 1  to Len(aSqlRet)
				NT1->(DbGoto(aSqlRet[nI][1]))
				If RecLock("NT1",.F., .F., .F., .T.)
					NT1->NT1_CPREFT := cCodPre
					NT1->(MsUnlock())
					NT1->(DbCommit())
					//Grava na fila de sincronização
					J170GRAVA("NT0", xFilial("NT0") + cCodContr, "4")
				Else
					aRet := {.F., "JA201BVinc - NT1 - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
					Exit
				EndIf
			Next nI

			If (oParams:GetTpExec() == "6")  .and. aRet[1]
				cCmd := " SELECT NWE_PF.R_E_C_N_O_ RECNO	" + CRLF
				cCmd += " FROM " + RetSqlName("NWE") + " NWE_PF, " + RetSqlName("NWE") + " NWE_FT " + CRLF
				cCmd += " WHERE NWE_PF.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
				cCmd += " AND NWE_FT.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
				cCmd += " AND NWE_PF.NWE_PRECNF = '" + cCodPre +"' "+CRLF
				cCmd += " AND NWE_PF.NWE_CANC = '1' " + CRLF
				cCmd += " AND NWE_FT.NWE_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
				cCmd += " AND NWE_FT.NWE_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
				cCmd += " AND NWE_PF.NWE_CFIXO = NWE_FT.NWE_CFIXO " + CRLF
				cCmd += " AND NWE_PF.D_E_L_E_T_ = ' ' " + CRLF
				cCmd += " AND NWE_FT.D_E_L_E_T_ = ' ' " + CRLF

			  aSqlRet := JurSQL(cCmd, {"RECNO"})

				For nI := 1  to Len(aSqlRet)
					NWE->(DbGoto(aSqlRet[nI][1]))
					If RecLock("NWE",.F., .F., .F., .T.)
						NWE->NWE_SITUAC  := '1'
						NWE->NWE_CANC    := '2'
						NWE->(MsUnlock())
						NWE->(DbCommit())
						//Grava na fila de sincronização
						J170GRAVA("NT0", xFilial("NT0") + cCodContr, "4")
					Else
						aRet := {.F., "JA201BVinc - NWE - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
						Exit
					EndIf
				Next nI
			EndIf

		EndIf

		If oParams:GetTpExec() $ "3|4|5|MS" //Minuta de pré fatura / Minuta de Fatura / Fatura / Minuta Sócio
			cQueryFX := " SELECT NT1.NT1_SEQUEN "+CRLF
			cQueryFX += " , NT1.NT1_VALORB "+CRLF
			cQueryFX += " , NT1.NT1_VALORA "+CRLF
			cQueryFX += " , NT1.NT1_DATAIN "+CRLF
			cQueryFX += " , NT1.NT1_DATAFI "+CRLF
			cQueryFX += " FROM " + RetSqlName("NT1") + " NT1  "+CRLF
			cQueryFX += " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
			If !Empty(cCodPre)
				cQueryFX += " AND NT1.NT1_CPREFT = '" + cCodPre +"' "+CRLF
				If JA201TemFt(cCodPre)// verifica se tem faturas emitidas para essa pré-fatura
					cQueryFX += " AND NT1.NT1_SITUAC = '2' "+CRLF
				Else
					cQueryFX += " AND NT1.NT1_SITUAC = '1' "+CRLF
				EndIf
			Else
				cQueryFX +=     " AND NT1.NT1_SITUAC = '1' "+CRLF
			EndIf
			If !Empty(cCodFixo)
				cQueryFX += " AND NT1.NT1_SEQUEN = '" + cCodFixo +"' "+CRLF
			EndIF

			cQueryFX += " AND NOT EXISTS (SELECT NWE.R_E_C_N_O_ "+CRLF
			cQueryFX +=                    " FROM " + RetSqlName("NWE") + " NWE " +CRLF
			cQueryFX +=                     " WHERE NWE.NWE_FILIAL = '" + xFilial("NWE") +"' " + CRLF
			cQueryFX +=                        "AND NWE.NWE_CFIXO = NT1.NT1_SEQUEN "+CRLF
			cQueryFX +=                        "AND NWE.NWE_PRECNF = NT1.NT1_CPREFT "+CRLF
			cQueryFX +=                        "AND NWE.NWE_CFATUR = '" + cFatura +"' " + CRLF
			cQueryFX +=                        "AND NWE.NWE_CESCR = '" + cEscr +"' " + CRLF
			cQueryFX +=                        "AND NWE.NWE_CODUSR = '" + oParams:GetCodUser() +"' " + CRLF
			cQueryFX +=                        "AND NWE.NWE_CANC = '2' "+CRLF
			cQueryFX +=                        "AND NWE.D_E_L_E_T_ = ' ')"+CRLF

			cQueryFX +=     " AND NT1.D_E_L_E_T_ = ' ' "+CRLF

			cQueryFX := ChangeQuery(cQueryFX, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryFX ), cQryRes, .T., .F. )

			TcSetField(cQryRes,'NT1_VALORB','N',TamSX3('NT1_VALORB')[1],TamSX3('NT1_VALORB')[2])
			TcSetField(cQryRes,'NT1_VALORA','N',TamSX3('NT1_VALORA')[1],TamSX3('NT1_VALORA')[2])
			TcSetField(cQryRes,'NT1_DATAIN','D',TamSX3('NT1_DATAIN')[1],TamSX3('NT1_DATAIN')[2])
			TcSetField(cQryRes,'NT1_DATAFI','D',TamSX3('NT1_DATAFI')[1],TamSX3('NT1_DATAFI')[2])

			While !(cQryRes)->(EOF())
				// NWE_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NWE",.T.)
				NWE->NWE_FILIAL    	:= xFilial("NWE")
				NWE->NWE_CFIXO		:= (cQryRes)->NT1_SEQUEN
				NWE->NWE_SITUAC		:= "4"
				NWE->NWE_PRECNF		:= cCodPre
				NWE->NWE_CFATUR		:= cFatura
				NWE->NWE_CESCR		:= cEscr
				NWE->NWE_CANC			:= "2"
				NWE->NWE_CODUSR		:= oParams:GetCodUser()
				NWE->NWE_VALORB := (cQryRes)->NT1_VALORB
				NWE->NWE_VALORA := (cQryRes)->NT1_VALORA
				NWE->NWE_DATAIN := (cQryRes)->NT1_DATAIN
				NWE->NWE_DATAFI := (cQryRes)->NT1_DATAFI

				NWE->(MsUnlock())
				NWE->(DbCommit())
				//Grava na fila de sincronização
				J170GRAVA("NT0", xFilial("NT0") + cCodContr, "4")

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())

		EndIf
	EndIf

/****************************
// VINCULA TIME-SHEET
****************************/

	lVincTS	:= ( (cCobH = "2" .AND. cCobF = "1" .AND. SuperGetMv('MV_JVINCTS ',,.T.)) .Or. (cTEMFX == "1" .And. lMinimo) ) //Quando se tratar de Mínimo, os TSs sempre deverão ser vinculados.

	If aRet[1] .AND. (cTEMTS == "1" .OR. (lVincTS .AND. cTEMFX == "1" ))

		oParams:PtInternal("Vinc Lanctos do Caso - Time-Sheet")
		If (oParams:GetTpExec() == "1")  // Emissão de pré

			cQueryTS := 			" SELECT NUE.NUE_COD "+CRLF
			cQueryTS +=    "FROM " + RetSqlName("NUE") + " NUE  "+CRLF
			If cCobF = "1" .And. cTEMFX == "2"
				cQueryTS +=          " INNER JOIN " + RetSqlName("NUT") + " NUT ON (NUT.NUT_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
				cQueryTS +=                                                       " NUT.NUT_CCONTR	= '" + cCodContr +"' AND "+CRLF
				cQueryTS +=                                                       " NUT.NUT_CCLIEN	= NUE.NUE_CCLIEN AND "+CRLF
				cQueryTS +=                                                       " NUT.NUT_CLOJA	= NUE.NUE_CLOJA AND "+CRLF
				cQueryTS +=                                                       " NUT.NUT_CCASO	= NUE.NUE_CCASO AND "+CRLF
				cQueryTS +=                                                       " NUT.D_E_L_E_T_ = ' ') "+CRLF
				cQueryTS +=          " INNER JOIN " + RetSqlName("NT0") + " NT0 ON (NT0.NT0_FILIAL = '" + xFilial("NT0") + "' AND "+CRLF
				cQueryTS +=                                                       " NT0.NT0_COD = NUT.NUT_CCONTR AND "+CRLF
				cQueryTS +=                                                       " NT0.D_E_L_E_T_ = ' ') "+CRLF
				cQueryTS +=          " INNER JOIN " + RetSqlName("NRA") + " NRA ON (NRA.NRA_FILIAL = '" + xFilial("NRA") + "' AND "+CRLF
				cQueryTS +=                                                       " NRA.NRA_COD = NT0.NT0_CTPHON AND "+CRLF
				cQueryTS +=                                                       " NRA.D_E_L_E_T_ = ' ') "+CRLF
				cQueryTS +=          " INNER JOIN " + RetSqlName("NTH") + " NTH ON (NTH.NTH_FILIAL = '" + xFilial("NTH") +"' AND "+CRLF
				cQueryTS +=                                                            " NTH.NTH_CTPHON = NRA.NRA_COD AND "+CRLF
				cQueryTS +=                                                            " NTH.NTH_CAMPO = 'NT0_TPCEXC' AND "+CRLF
				cQueryTS +=                                                            " NTH.D_E_L_E_T_ = ' ') "+CRLF
				cQueryTS +=          " LEFT OUTER JOIN " + RetSqlName("NT1") + " NT1 ON (NT1.NT1_FILIAL = '" + xFilial("NT1") +"' AND "+CRLF
				cQueryTS +=                                                             " NT1.NT1_CCONTR = NUT.NUT_CCONTR AND "+CRLF
				//cQueryTS +=                                                           " NT1.NT1_SITUAC = '1' AND "+CRLF //Não pode filtrar apenas pendentes devido ao Misto
				If !Empty(oParams:GetDIniH()) .AND. !Empty(oParams:GetDFinH())
					cQueryTS += " NT1.NT1_DATAFI >= '" + DtoS(oParams:GetDIniH()) +"' AND "+CRLF
					cQueryTS += " NT1.NT1_DATAFI <= '" + DtoS(oParams:GetDFinH()) +"' AND "+CRLF
				EndIf
				cQueryTS +=                                                       " NT1.D_E_L_E_T_ = ' ') "+CRLF
				cQueryTS +=          " INNER JOIN " + RetSqlName("NVE") + " NVE ON (NVE.NVE_FILIAL = '" + xFilial("NVE") + "' AND "+CRLF
				cQueryTS +=                                                       " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+CRLF
				cQueryTS +=                                                       " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+CRLF
				cQueryTS +=                                                       " NVE.NVE_ENCHON = '2' AND "+CRLF
				cQueryTS +=                                                       " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+CRLF
				cQueryTS +=                                                       " NVE.D_E_L_E_T_ = ' ' AND "+CRLF
				/*Bloco criado para verificar a existência de casos válidos quando houver a cobrança de excedente
	 			(Misto e Mínimo), de forma que se não houver casos válidos, o excedente também não seja emitido.*/
				cQueryTS +=                                                       " ( CASE WHEN NTH.NTH_VISIV = '1' THEN "+CRLF
				cQueryTS +=                                                             "(CASE WHEN NVE.NVE_SITUAC = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) ELSE "+CRLF
				cQueryTS +=                                                       " (CASE WHEN NVE.NVE_DTENCE >= NT1.NT1_DATAIN AND NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) "+CRLF
				cQueryTS +=                                                          " END) "+CRLF
				cQueryTS +=					"	ELSE '1' END ) <> '2' "+CRLF
				cQueryTS +=			"	) "+CRLF
			EndIf

			If !lAtivNaoC
				cQueryTS +=      " INNER JOIN " + RetSqlName("NRC") + " NRC ON (NRC.NRC_FILIAL = '" + xFilial("NRC") + "' AND "+CRLF
				cQueryTS +=                                                     " NRC.NRC_COD = NUE.NUE_CATIVI AND "+CRLF
				cQueryTS +=                                                     " NRC.NRC_TEMPOZ  = '1' AND "+CRLF
				cQueryTS +=                                                     " NRC.D_E_L_E_T_  = ' ') "+CRLF
			EndIf

			cQueryTS += " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
			cQueryTS += 	" AND NUE.NUE_SITUAC  = '1' "+CRLF
			cQueryTS += 	" AND NUE.NUE_COBRAR  = '1' "+CRLF

			If oParams:GetTsZero() // clausula where  do filtro ts de participantes com tabela de honorarios zerada
				cQueryTS += oParams:GetTsZero(1)
			EndIf


			cQueryTS +=      " AND (NUE.NUE_CLTAB = '"+ Space(TamSx3('NUE_CLTAB')[1]) + "' "+CRLF
			cQueryTS +=           " OR EXISTS (SELECT NV4.R_E_C_N_O_ "+CRLF
			cQueryTS +=                              " FROM " + RetSqlName("NV4") + " NV4 "+CRLF
			cQueryTS +=                              " WHERE NV4.NV4_FILIAL = '" +xFilial("NV4") +"' "+CRLF
			cQueryTS +=                              " AND NV4.NV4_COD = NUE.NUE_CLTAB "+CRLF
			cQueryTS +=                              " AND NV4.NV4_SITUAC = '1' "+CRLF
			cQueryTS +=                              " AND NV4.NV4_COBRAR = '1' "+CRLF
			cQueryTS +=                              " AND NV4.NV4_CONC = '1' "+CRLF
			cQueryTS +=                              " AND " + cTEMLT + " = '1' "+CRLF
			cQueryTS +=                              " AND NV4.D_E_L_E_T_ = ' ')) "+CRLF


			cQueryTS +=   " AND NOT EXISTS (SELECT NTJ.R_E_C_N_O_ "+CRLF
			cQueryTS +=                              " FROM " + RetSqlName("NTJ") + " NTJ "+CRLF
			cQueryTS +=                              " WHERE NTJ.NTJ_FILIAL = '" + xFilial("NTJ") +"' "+CRLF
			cQueryTS +=  		                          "AND NTJ.NTJ_CTPATV = NUE.NUE_CATIVI "+CRLF
			cQueryTS +=  		                          "AND NTJ.NTJ_CCONTR = '" + cCodContr +"' "+CRLF
			cQueryTS +=  		                          "AND NTJ.D_E_L_E_T_ = ' ') "+CRLF

			cQueryTS += " AND NUE.D_E_L_E_T_ = ' ' "+CRLF

			If cTEMTS == "2"  .AND. lVincTS
				//Vincula os TSs dos casos vinculados ao contrato Fixo.
				cQueryTS +=   " AND EXISTS (SELECT NUT.R_E_C_N_O_  " + CRLF
				cQueryTS +=                     " FROM " + RetSqlName("NUT") + " NUT "+CRLF
				cQueryTS +=                     " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
				cQueryTS +=                       " AND NUT.NUT_CCONTR = '" + cCodContr +"' "+CRLF
				cQueryTS +=                       " AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN "+CRLF
				cQueryTS +=                       " AND NUT.NUT_CLOJA = NUE.NUE_CLOJA "+CRLF
				cQueryTS +=                       " AND NUT.NUT_CCASO = NUE.NUE_CCASO "+CRLF
				cQueryTS +=                       " AND NUT.D_E_L_E_T_ = ' ' "+CRLF
				cQueryTS +=             " ) "+CRLF
				//Vincula somente os TSs de casos que não estão em outros contratos 'por hora'
				If !lMinimo
					cQueryTS +=   " AND NOT EXISTS ( SELECT NUT.R_E_C_N_O_ "+CRLF
					cQueryTS +=                       " FROM " + RetSqlName("NUT") + " NUT "+CRLF
					cQueryTS +=                            " INNER JOIN " + RetSqlName("NT0") + " NT0 ON (NT0.NT0_FILIAL = '" + xFilial("NT0") +"' AND "+CRLF
					cQueryTS +=                                                                         " NT0.NT0_COD    = NUT.NUT_CCONTR AND "+CRLF
					cQueryTS +=                                                                         " NT0.D_E_L_E_T_ = ' ') "+CRLF
					cQueryTS +=                            " INNER JOIN " + RetSqlName("NRA") + " NRA ON (NRA.NRA_FILIAL = '" + xFilial("NRA") +"' AND "+CRLF
					cQueryTS +=                                                                         " NRA.NRA_COD    = NT0.NT0_CTPHON AND "+CRLF
					cQueryTS +=                                                                         " NRA.NRA_COBRAH = '1' AND "+CRLF
					cQueryTS +=                                                                         " NRA.D_E_L_E_T_ = ' ') "+CRLF
					cQueryTS +=                      " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
					cQueryTS +=                        " AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN "+CRLF
	 				cQueryTS +=                        " AND NUT.NUT_CLOJA  = NUE.NUE_CLOJA "+CRLF
					cQueryTS +=                        " AND NUT.NUT_CCASO  = NUE.NUE_CCASO "+CRLF
					cQueryTS +=                        " AND NUT.D_E_L_E_T_ = ' ') "+CRLF
				EndIf
			Else
				cQueryTS +=   " AND NUE.NUE_CCLIEN = '" + cCodClien +"' "+CRLF
				cQueryTS +=   " AND NUE.NUE_CLOJA  = '" + cLoja +"' "+CRLF
				cQueryTS +=   " AND NUE.NUE_CCASO  = '" + cCodCaso +"' "+CRLF
				cQueryTS +=   " AND NUE.NUE_COBRAR = '1' "+CRLF
			EndIf

			If cTEMTS == "1" .And. !lMinimo // Para Mínimo o vínculo de TSs deve obedecer o período das parcelas
				If !Empty(oParams:GetDIniH()) .AND. !Empty(oParams:GetDFinH())
					cQueryTS += " AND NUE.NUE_DATATS >= '" + dtos(oParams:GetDIniH()) +"' "+CRLF
					cQueryTS += " AND NUE.NUE_DATATS <= '" + dtos(oParams:GetDFinH()) +"' "+CRLF
				EndIf
			Else
				cQueryTS += JA201BDtTS(cCodPre)
			EndIf

			If oParams:GetSituac() == "1"
				cQueryTS += " GROUP BY NUE.NUE_COD "+CRLF //Para mais de uma paracela de FX, esta duplicando os TS, e não é possivel o Exists para NT1 por conta de ser Outer Join
			Else
				cQueryTS += " AND NUE.NUE_CPREFT = '"+ Space(TamSx3('NUE_CPREFT')[1]) + "' "+CRLF
			EndIf

		EndIf

		If oParams:GetTpExec() == "6" // Reemitir a pré de Fatura Cancelada
			cQueryTS := "SELECT NW0.NW0_CTS " + CRLF
			cQueryTS += " FROM " + RetSqlName("NW0") + " NW0  " + CRLF
			cQueryTS += " WHERE	NW0.NW0_FILIAL = '" + xFilial("NW0") +"' "+CRLF
			cQueryTS +=   " AND NW0.NW0_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
			cQueryTS +=   " AND NW0.NW0_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
			cQueryTS +=   " AND NW0.D_E_L_E_T_ = ' ' " + CRLF

		EndIf

		If oParams:GetTpExec() == "1" .AND. oParams:GetSituac() == "1" //Emissão de Pré - Conferência
			// Se for conferência, insere na temporária

			cQueryTS := ChangeQuery(cQueryTS, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryTS ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())

				// NW0_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NW0",.T.)
				NW0->NW0_FILIAL  := xFilial("NW0")
				NW0->NW0_CTS     := (cQryRes)->NUE_COD
				NW0->NW0_SITUAC  := "1"
				NW0->NW0_PRECNF  := cCodPre
				NW0->NW0_CANC    := "2"
				NW0->NW0_CODUSR  := oParams:GetCodUser()

				NW0->(MsUnlock())
				NW0->(DbCommit())

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NUE", xFilial("NUE") + (cQryRes)->NUE_COD, "4")
				EndIf

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())
		EndIf

		If (oParams:GetTpExec() $ "1|6" .AND. oParams:GetSituac() <> "1") .AND. ( cTEMTS = "1" .OR. lVincTS )   // Emissão de Pré-Fatura
			// Se for emissão de pré, atualiza o Lançamento com o num da Pré

			cCmd := " SELECT R_E_C_N_O_ RECNO	" + CRLF
			cCmd += " FROM " + RetSqlName("NUE") + CRLF
			cCmd += " WHERE	NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
			cCmd +=   " AND NUE_COD IN ( " + cQueryTS + " )   "+CRLF
			cCmd +=   " AND NUE_CPREFT = '"+ Space(TamSx3('NUE_CPREFT')[1]) + "' "+CRLF
			cCmd +=   " AND D_E_L_E_T_ = ' ' "+CRLF

			aSqlRet := JurSQL(cCmd, {"RECNO"})

			For nI := 1  to Len(aSqlRet)
				NUE->(DbGoto(aSqlRet[nI][1]))
				If RecLock("NUE",.F., .F., .F., .T.)
					NUE->NUE_CPREFT := cCodPre
					NUE->(MsUnlock())
					NUE->(DbCommit())

					//Grava na fila de sincronização a alteração
					If !lRevisLD
						J170GRAVA("NUE", xFilial("NUE") + NUE->NUE_COD, "4")
					EndIf
				Else
					aRet := {.F., "JA201BVinc - NUE - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
					Exit
				EndIf
			Next nI

			If (oParams:GetTpExec() $ "6")  .and. aRet[1]
				cCmd := " SELECT NW0_PF.R_E_C_N_O_ RECNO	" + CRLF
				cCmd += " FROM " + RetSqlName("NW0") + " NW0_PF, " + RetSqlName("NW0") + " NW0_FT " + CRLF
				cCmd += " WHERE NW0_PF.NW0_FILIAL = '" + xFilial("NW0") +"' "+CRLF
				cCmd += " AND NW0_FT.NW0_FILIAL = '" + xFilial("NW0") +"' "+CRLF
				cCmd += " AND NW0_PF.NW0_PRECNF = '" + cCodPre +"' "+CRLF
				cCmd += " AND NW0_PF.NW0_CANC = '1' " + CRLF
				cCmd += " AND NW0_FT.NW0_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
				cCmd += " AND NW0_FT.NW0_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
				cCmd += " AND NW0_PF.NW0_CTS = NW0_FT.NW0_CTS " + CRLF
				cCmd += " AND NW0_PF.D_E_L_E_T_ = ' ' " + CRLF
				cCmd += " AND NW0_FT.D_E_L_E_T_ = ' ' " + CRLF

				aSqlRet := JurSQL(cCmd, {"RECNO"})

				For nI := 1  to Len(aSqlRet)
					NW0->(DbGoto(aSqlRet[nI][1]))
					If RecLock("NW0",.F., .F., .F., .T.)
						NW0->NW0_SITUAC  := '1'
						NW0->NW0_CANC    := '2'
						NW0->(MsUnlock())
						NW0->(DbCommit())
						//Grava na fila de sincronização
						If !lRevisLD
							J170GRAVA("NUE", xFilial("NUE") + NW0->NW0_CTS, "4")
						EndIf
					Else
						aRet := {.F., "JA201BVinc - NW0 - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
						Exit
					EndIf
				Next nI
			EndIf

		EndIf

		If oParams:GetTpExec() $ "3|4|5|MS" //Minuta de pré fatura / Minuta de Fatura / Fatura

			If !Empty(cCodFatAd) .OR. cTEMFA == "1" .OR. ( cTEMFX == "1" .And. Empty(cCodPre) )

				If cTEMFX == "1"
					cFilDtTs := JA201BDtTS(cCodPre,cCodFixo)
				EndIf

				cQueryTS := " SELECT NUE.NUE_COD, NUE.NUE_CMOEDA "+CRLF
				cQueryTS +=   " FROM " + RetSqlName("NUE") + " NUE "+CRLF
				If !lAtivNaoC
					cQueryTS +=      " INNER JOIN " + RetSqlName("NRC") + " NRC ON (NRC.NRC_FILIAL = '" + xFilial("NRC") + "' AND "+CRLF
					cQueryTS +=                                                     " NRC.NRC_COD = NUE.NUE_CATIVI AND "+CRLF
					cQueryTS +=                                                     " NRC.NRC_TEMPOZ  = '1' AND "+CRLF
					cQueryTS +=                                                     " NRC.D_E_L_E_T_  = ' ') "+CRLF
				EndIf
				cQueryTS +=  " WHERE NUE.NUE_FILIAL  = '" + xFilial("NUE") +"' "+CRLF
				cQueryTS +=    " AND NUE.NUE_CCLIEN  = '" + cCodClien +"' "+CRLF
				cQueryTS +=    " AND NUE.NUE_CLOJA   = '" + cLoja +"' "+CRLF
				cQueryTS +=    " AND NUE.NUE_CCLIEN  = '" + cCodClien +"' "+CRLF
				cQueryTS +=    " AND NUE.NUE_CLOJA   = '" + cLoja +"' "+CRLF
				cQueryTS +=    " AND NUE.NUE_CCASO   = '" + cCodCaso +"' "+CRLF
				cQueryTS +=    " AND NUE.NUE_COBRAR = '1' "+CRLF
				cQueryTS +=    " AND NUE.NUE_CPREFT = '" + cCodPre +"' "+CRLF

				cQueryTS +=    " AND NOT EXISTS (SELECT NTJ.R_E_C_N_O_ "+CRLF
				cQueryTS +=                              " FROM " + RetSqlName("NTJ") + " NTJ "+CRLF
				cQueryTS +=                              " WHERE NTJ.NTJ_FILIAL = '" + xFilial("NTJ") +"' "+CRLF
				cQueryTS +=                                 "AND NTJ.NTJ_CTPATV = NUE.NUE_CATIVI "+CRLF
				cQueryTS +=                                 "AND NTJ.NTJ_CCONTR = '" + cCodContr +"' "+CRLF
				cQueryTS +=                                "AND NTJ.D_E_L_E_T_ = ' ') "+CRLF


				If cTEMTS == "2"  .AND. cTEMFX == "1"
					//Vincula os TSs dos casos vinculados ao contrato Fixo.
					//Vincula somente os TSs de casos que não estão em outros contratos 'por hora'
					cQueryTS += "	AND NOT EXISTS ( SELECT NUT.R_E_C_N_O_ "+CRLF
					cQueryTS +=                    " FROM " + RetSqlName("NUT") + " NUT "+CRLF
					cQueryTS +=                         " INNER JOIN " + RetSqlName("NT0") + " NT0 ON (NT0.NT0_FILIAL = '" + xFilial("NT0") +"' AND "+CRLF
					cQueryTS +=                                                                      " NT0.NT0_COD    = NUT.NUT_CCONTR AND "+CRLF
					cQueryTS +=                                                                      " NT0.D_E_L_E_T_ = ' ') "+CRLF
					cQueryTS +=                         " INNER JOIN " + RetSqlName("NRA") + " NRA ON (NRA.NRA_FILIAL = '" + xFilial("NRA") +"' AND "+CRLF
					cQueryTS +=                                                                      " NRA.NRA_COD    = NT0.NT0_CTPHON AND "+CRLF
					cQueryTS +=                                                                      " NRA.NRA_COBRAH = '1' AND "+CRLF
					cQueryTS +=                                                                      " NRA.D_E_L_E_T_ = ' ') "+CRLF
					cQueryTS +=                     " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
					cQueryTS +=                       " AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN "+CRLF
 					cQueryTS +=                       " AND NUT.NUT_CLOJA  = NUE.NUE_CLOJA "+CRLF
					cQueryTS +=                       " AND NUT.NUT_CCASO  = NUE.NUE_CCASO "+CRLF
					cQueryTS +=                       " AND	NUT.D_E_L_E_T_ = ' ') "+CRLF
				EndIf
				cQueryTS += " AND NUE.NUE_SITUAC = '1' "+CRLF
				If !Empty(oParams:GetDIniH()) .AND. !Empty(oParams:GetDFinH())
					cQueryTS += " AND NUE.NUE_DATATS >= '" + dtos(oParams:GetDIniH()) +"' "+CRLF
					cQueryTS += " AND NUE.NUE_DATATS <= '" + dtos(oParams:GetDFinH()) +"' "+CRLF
				Else
					If !Empty(cFilDtTs)
						cQueryTS += cFilDtTs
					EndIf
				EndIf
				cQueryTS += " AND NUE.D_E_L_E_T_ = ' ' "+CRLF
			Else
				cQueryTS := "SELECT NUE.NUE_COD "+CRLF
				cQueryTS += " FROM " + RetSqlName("NUE") + " NUE  "+CRLF
				cQueryTS += " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
				If JA201TemFt(cCodPre) // verifica se tem faturas emitidas para essa pré-fatura
					cQueryTS += " AND NUE.NUE_SITUAC = '2' "+CRLF
				Else
					cQueryTS += " AND NUE.NUE_SITUAC = '1' "+CRLF
				EndIf
				If !Empty(cCodClien)
					cQueryTS += " AND NUE.NUE_CCLIEN = '" + cCodClien +"' "+CRLF
				EndIf
				If !Empty(cLoja)
					cQueryTS += " AND NUE.NUE_CLOJA = '" + cLoja +"' "+CRLF
				EndIf
				If !Empty(cCodCaso)
					cQueryTS += " AND NUE.NUE_CCASO	= '" + cCodCaso +"' "+CRLF
				EndIf
				cQueryTS += " AND NUE.NUE_CPREFT = '" + cCodPre +"' "+CRLF
				cQueryTS += " AND NUE.D_E_L_E_T_ = ' ' "+CRLF
			EndIf

			cQueryTS := ChangeQuery(cQueryTS, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryTS ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())

				/*
				If oParams:GetTpExec() $ "5" //Emissão de Fatura

					NW0->(DbSetOrder(1)) //  NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
					//Se tiver pré-fatura válida, cancela (em caso de fixo com lanc vinculados)
					If (NW0->(MsSeek( xFilial("NW0") + (cQryRes)->NUE_COD + "1" + cCodPre ) ))
						RecLock("NW0",.F.)
						NW0->NW0_CANC		:= "1"
					EndIf

					NUE->( DbSetOrder(1) )
					If NUE->( dbSeek( xFilial('NUE') + (cQryRes)->NUE_COD ) )
						If RecLock("NUE",.F., .F., .F., .T.)
							NUE->NUE_SITUAC := "2"
							NUE->(MsUnlock())
							NUE->(DbCommit())
						Else
							aRet := {.F., "JA201BVinc - NUE - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
							Exit
						EndIf
					EndIf
				EndIf
				*/

				// NW0_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NW0",.T.)
				NW0->NW0_FILIAL     := xFilial("NW0")
				NW0->NW0_CTS        := (cQryRes)->NUE_COD
				NW0->NW0_SITUAC     := "4"
				NW0->NW0_PRECNF     := cCodPre
				NW0->NW0_CFATUR     := cFatura
				NW0->NW0_CESCR      := cEscr
				NW0->NW0_CANC       := "2"
				NW0->NW0_CODUSR     := oParams:GetCodUser()
				If lFSinc .And. oParams:GetTpExec() == "5" .And.  NW0->(ColumnPos( "NW0_CCLICM" )) > 0  // Fatura
					If !Empty(cCodFatAd)
						aCMaeFaTs := JACasMae(1, cCodClien, cLoja, cCodCaso)

						If !Empty(aCMaeFaTs) .And. Len(aCMaeFaTs[1]) == 3
							NW0->NW0_CCLICM     := aCMaeFaTs[1][1]
							NW0->NW0_CLOJCM     := aCMaeFaTs[1][2]
							NW0->NW0_CCASCM     := aCMaeFaTs[1][3]
						EndIf
					ElseIf lCobHMae
						NW0->NW0_CCLICM     := cClienteMae
						NW0->NW0_CLOJCM     := cLojaMae
						NW0->NW0_CCASCM     := cCasoMae
					EndIf
				EndIf

				NW0->(MsUnlock())
				NW0->(DbCommit())

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NUE", xFilial("NUE") + (cQryRes)->NUE_COD, "4")
				EndIf

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())

		EndIf

	EndIf

/****************************
// VINCULA TABELADO
****************************/
	If aRet[1] .AND. cTEMLT == "1"

		oParams:PtInternal("Vinc Lanctos do Caso - Tabelado")
		If oParams:GetTpExec() = "1" // Emissão de pré

			cQueryLT := "SELECT NV4.NV4_COD "+CRLF
			cQueryLT += " FROM " + RetSqlName("NV4") + " NV4  "+CRLF
			cQueryLT += " WHERE	NV4.NV4_FILIAL = '" + xFilial("NV4") +"' "+CRLF
			cQueryLT += " AND NV4.NV4_CCLIEN ='" + cCodClien +"' "+CRLF
			cQueryLT += " AND NV4.NV4_CLOJA = '" + cLoja +"' "+CRLF
			cQueryLT += " AND NV4.NV4_CCASO	= '" + cCodCaso +"' "+CRLF
			cQueryLT += " AND NV4.NV4_SITUAC = '1' "+CRLF
			cQueryLT += " AND NV4.NV4_COBRAR = '1' "+CRLF
			cQueryLT += " AND NV4.NV4_CONC = '1' "+CRLF

			If !Empty(oParams:GetDIniT()) .AND. !Empty(oParams:GetDFinT())
				cQueryLT += " AND NV4.NV4_DTCONC >= '" + DtoS(oParams:GetDIniT()) +"' "+CRLF
				cQueryLT += " AND NV4.NV4_DTCONC <= '" + DtoS(oParams:GetDFinT()) +"' "+CRLF
			EndIf
			If oParams:GetSituac() = "1"
				cQueryLT += " AND NV4.NV4_CPREFT = NV4.NV4_CPREFT "+CRLF
			 Else
				cQueryLT += " AND NV4.NV4_CPREFT =  '"+ Space(TamSx3('NV4_CPREFT')[1]) + "' "+CRLF
			EndIf
			cQueryLT +=     " AND NV4.D_E_L_E_T_ = ' ' "+CRLF
		EndIf

		If oParams:GetTpExec() == "6" // Reemitir a pré de Fatura Cancelada
			cQueryLT := "SELECT NW4.NW4_CLTAB " + CRLF
			cQueryLT +=    " FROM " + RetSqlName("NW4") + " NW4  " + CRLF
			cQueryLT +=    " WHERE	NW4.NW4_FILIAL = '" + xFilial("NW4") +"' "+CRLF
			cQueryLT +=      " AND NW4.NW4_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
			cQueryLT +=      " AND NW4.NW4_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
			cQueryLT +=      " AND NW4.D_E_L_E_T_ = ' ' " + CRLF
		EndIf

		If oParams:GetTpExec() = "1" .AND. oParams:GetSituac() = "1" //Emissão de Pré - Conferência
			// Se for conferência, insere na temporária

			cQueryLT := ChangeQuery(cQueryLT, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryLT ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())

				// NW0_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NW4",.T.)
				NW4->NW4_FILIAL    	:= xFilial("NW4")
				NW4->NW4_CLTAB		:= (cQryRes)->NV4_COD
				NW4->NW4_SITUAC		:= "1"
				NW4->NW4_PRECNF		:= cCodPre
				NW4->NW4_CANC		:= "2"
				NW4->NW4_CODUSR		:= oParams:GetCodUser()

				NW4->(MsUnlock())
				NW4->(DbCommit())

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NV4", xFilial("NV4") + (cQryRes)->NV4_COD, "4")
				EndIf

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())
		EndIf

		If ( oParams:GetTpExec() $ "1|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré-Fatura
			// Se for emissão de pré, atualiza o Lançamento com o num da Pré

			cCmd := "SELECT R_E_C_N_O_ RECNO	" + CRLF
			cCmd += " FROM " + RetSqlName("NV4") + CRLF
			cCmd += " WHERE NV4_FILIAL = '" + xFilial("NV4") +"' "+CRLF
			cCmd +=   " AND NV4_COD IN ( " + cQueryLT + " ) "
			cCmd +=   " AND NV4_CPREFT = '"+ Space(TamSx3('NV4_CPREFT')[1]) + "' "+CRLF
			cCmd +=   " AND D_E_L_E_T_ = ' ' "+CRLF

			aSqlRet := JurSQL(cCmd, {"RECNO"})

			For nI := 1  to Len(aSqlRet)
				NV4->(DbGoto(aSqlRet[nI][1]))
				If RecLock("NV4",.F., .F., .F., .T.)
					NV4->NV4_CPREFT := cCodPre
					NV4->(MsUnlock())
					NV4->(DbCommit())

					//Grava na fila de sincronização a alteração
					If !lRevisLD
						J170GRAVA("NV4", xFilial("NV4") + NV4->NV4_COD, "4")
					EndIf

				Else
					aRet := {.F., "JA201BVinc - NV4 - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
					Exit
				EndIf
			Next nI

			If (oParams:GetTpExec() $ "6") .and. aRet[1]
				cCmd := " SELECT NW4_PF.R_E_C_N_O_ RECNO	" + CRLF
				cCmd += " FROM " + RetSqlName("NW4") + " NW4_PF, " + RetSqlName("NW4") + " NW4_FT " + CRLF
				cCmd += " WHERE NW4_PF.NW4_FILIAL = '" + xFilial("NW4") +"' "+CRLF
				cCmd += " AND NW4_FT.NW4_FILIAL = '" + xFilial("NW4") +"' "+CRLF
				cCmd += " AND NW4_PF.NW4_PRECNF = '" + cCodPre +"' "+CRLF
				cCmd += " AND NW4_PF.NW4_CANC = '1' " + CRLF
				cCmd += " AND NW4_FT.NW4_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
				cCmd += " AND NW4_FT.NW4_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
				cCmd += " AND NW4_PF.NW4_CLTAB = NW4_FT.NW4_CLTAB " + CRLF
				cCmd += " AND NW4_PF.D_E_L_E_T_ = ' ' " + CRLF
				cCmd += " AND NW4_FT.D_E_L_E_T_ = ' ' " + CRLF

				aSqlRet := JurSQL(cCmd, {"RECNO"})

				For nI := 1  to Len(aSqlRet)
					NW4->(DbGoto(aSqlRet[nI][1]))
					If RecLock("NW4",.F., .F., .F., .T.)
						NW4->NW4_SITUAC  := '1'
						NW4->NW4_CANC    := '2'
						NW4->(MsUnlock())
						NW4->(DbCommit())
						//Grava na fila de sincronização a alteração
						If !lRevisLD
							J170GRAVA("NV4", xFilial("NV4") + NW4->NW4_CLTAB , "4")
						EndIf
					Else
						aRet := {.F., "JA201BVinc - NW4 - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
						Exit
					EndIf
				Next nI
			EndIf

		EndIf

		If oParams:GetTpExec() $ "3|4|5|MS" //Minuta de pré fatura / Minuta de Fatura / Fatura

			If !Empty(cCodFatAd) .OR. cTEMFA == "1"

				cQueryLT := "SELECT NV4.NV4_COD "+CRLF
				cQueryLT += " FROM " + RetSqlName("NV4") + " NV4  "+CRLF
				cQueryLT += " WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") +"' "+CRLF
				cQueryLT +=   " AND NV4.NV4_CCLIEN ='" + cCodClien +"' "+CRLF
				cQueryLT +=   " AND NV4.NV4_CLOJA = '" + cLoja +"' "+CRLF
				cQueryLT +=   " AND NV4.NV4_CCASO = '" + cCodCaso +"' "+CRLF
				cQueryLT +=   " AND NV4.NV4_SITUAC = '1' "+CRLF
				cQueryLT +=   " AND NV4.NV4_COBRAR = '1' "+CRLF
				cQueryLT +=   " AND NV4.NV4_CONC = '1' "+CRLF

				If !Empty(oParams:GetDIniT()) .AND. !Empty(oParams:GetDFinT())
					cQueryLT += " AND NV4.NV4_DTCONC >= '" + DtoS(oParams:GetDIniT()) +"' "+CRLF
					cQueryLT += " AND NV4.NV4_DTCONC <= '" + DtoS(oParams:GetDFinT()) +"' "+CRLF
				EndIf
				If !Empty(cCodPre)
					cQueryLT += " AND NV4.NV4_CPREFT = '" + cCodPre +"' "+CRLF
				 Else
					cQueryLT += " AND NV4.NV4_CPREFT = '"+ Space(TamSx3('NV4_CPREFT')[1]) + "' "+CRLF
				EndIf
				cQueryLT +=     " AND NV4.D_E_L_E_T_ = ' ' "+CRLF

			Else

				cQueryLT := " SELECT NV4.NV4_COD "+CRLF
				cQueryLT += " FROM " + RetSqlName("NV4") + " NV4  "+CRLF
				cQueryLT += " WHERE NV4.NV4_FILIAL 		= '" + xFilial("NV4") +"' "+CRLF
				If JA201TemFt(cCodPre) // verifica se tem faturas emitidas para essa pré-fatura
					cQueryLT += " AND NV4.NV4_SITUAC = '2' "+CRLF
				Else
					cQueryLT += " AND NV4.NV4_SITUAC = '1' "+CRLF
				EndIf
				cQueryLT +=     " AND NV4.NV4_CPREFT = '" + cCodPre +"' "+CRLF
				If !Empty(cCodClien)
					cQueryLT += " AND NV4.NV4_CCLIEN = '" + cCodClien +"' "+CRLF
				EndIf
				If !Empty(cLoja)
					cQueryLT += " AND NV4.NV4_CLOJA = '" + cLoja +"' "+CRLF
				EndIf
				If !Empty(cCodCaso)
					cQueryLT += " AND NV4.NV4_CCASO = '" + cCodCaso +"' "+CRLF
				EndIf


				cQueryLT +=     " AND NV4.D_E_L_E_T_ = ' ' "+CRLF

			EndIf

			cQueryLT := ChangeQuery(cQueryLT, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryLT ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())

				// NW4_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NW4",.T.)
				NW4->NW4_FILIAL		:= xFilial("NW4")
				NW4->NW4_CLTAB		:= (cQryRes)->NV4_COD
				NW4->NW4_SITUAC		:= "4"
				NW4->NW4_PRECNF		:= cCodPre
				NW4->NW4_CFATUR		:= cFatura
				NW4->NW4_CESCR		:= cEscr
				NW4->NW4_CANC			:= "2"
				NW4->NW4_CODUSR		:= oParams:GetCodUser()

				If lFSinc .And. oParams:GetTpExec() == "5" .And.  NW4->(ColumnPos( "NW4_CCLICM" )) > 0 //Fatura
					If !Empty(cCodFatAd)
						aCMaeFaLt := JACasMae(3, cCodClien, cLoja, cCodCaso)

						If !Empty(aCMaeFaLt) .And. Len(aCMaeFaLt[1]) == 3
							NW4->NW4_CCLICM     := aCMaeFaLt[1][1]
							NW4->NW4_CLOJCM     := aCMaeFaLt[1][2]
							NW4->NW4_CCASCM     := aCMaeFaLt[1][3]
						EndIf
					Else
						NW4->NW4_CCLICM := cClienteMae
						NW4->NW4_CLOJCM := cLojaMae
						NW4->NW4_CCASCM := cCasoMae
					EndIf
				EndIf

				NW4->(MsUnlock())
				NW4->(DbCommit())

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NV4", xFilial("NV4") + (cQryRes)->NV4_COD, "4")
				EndIf

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())

		EndIf

	EndIf

/****************************
// VINCULA DESPESA
****************************/
	If aRet[1] .AND. ( cTEMDP == "1" .Or. lVincDspFx)

		oParams:PtInternal("Vinc Lanctos do Caso - Despesa")
		If oParams:GetTpExec() = "1"   // Emissão de pré

			cQueryDP := "SELECT NVY.NVY_COD, NVY.R_E_C_N_O_ RECNO_NVY "+CRLF
			cQueryDP +=   "FROM "+RetSqlName("NVY")+" NVY "+CRLF
			cQueryDP +=   		 "INNER JOIN "+RetSqlName("NRH")+" NRH ON (NRH.NRH_FILIAL = '" + xFilial("NRH") +"' AND "+CRLF
			cQueryDP +=   		                                          "NRH.NRH_COD = NVY.NVY_CTPDSP AND "+CRLF
			cQueryDP +=   		                                          "NRH.NRH_COBRAR = '1' AND "+CRLF
			cQueryDP +=   		                                          "NRH.D_E_L_E_T_ = ' ' ) "+CRLF
			cQueryDP += " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"'"+CRLF
			cQueryDP +=    " AND NVY.NVY_CCLIEN = '" + cCodClien +"'"+CRLF
			cQueryDP +=    " AND NVY.NVY_CLOJA  = '" + cLoja +"'"+CRLF
			cQueryDP +=    " AND NVY.NVY_CCASO  = '" + cCodCaso +"'"+CRLF
			cQueryDP +=    " AND NVY.NVY_COBRAR = '1'"+CRLF
			cQueryDP +=    " AND NVY.NVY_SITUAC = '1'"+CRLF

			cQueryDP +=    " AND NOT EXISTS (SELECT NTK.R_E_C_N_O_ "+CRLF
			cQueryDP +=                           " FROM " + RetSqlName("NTK") + " NTK " +CRLF
			cQueryDP +=                            " WHERE NTK.NTK_FILIAL = '" + xFilial("NTK") + "' "+CRLF
			cQueryDP +=                              " AND NTK.NTK_CCONTR = '" + cCodContr +"' "+CRLF
			cQueryDP +=                              " AND NTK.NTK_CTPDSP = NVY.NVY_CTPDSP "+CRLF
			cQueryDP +=                              " AND NTK.D_E_L_E_T_ = ' ') "+CRLF

			If !Empty(oParams:GetDIniD()) .AND. !Empty(oParams:GetDFinD())
				cQueryDP += " AND NVY.NVY_DATA >= '" + DtoS(oParams:GetDIniD()) +"' "+CRLF
				cQueryDP += " AND NVY.NVY_DATA <= '" + DtoS(oParams:GetDFinD()) +"' "+CRLF
			EndIf
			If !Empty(oParams:GetTipoDP())
				cQueryDP += " AND NVY.NVY_CTPDSP IN (" + oParams:GetTipoDP() +") "+CRLF
			EndIf

			If oParams:GetSituac() = "1"
				cQueryDP += " AND NVY.NVY_CPREFT = NVY.NVY_CPREFT "+CRLF
			 Else
				cQueryDP += " AND NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
			EndIf
			cQueryDP +=     " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
		EndIf

		If oParams:GetTpExec() == "6" // Reemitir a pré de Fatura Cancelada
			cQueryDP :=   "SELECT NVZ.NVZ_CDESP, NVY.R_E_C_N_O_ RECNO_NVY "                                               + CRLF
			cQueryDP += 	  "FROM " + RetSqlName("NVZ") + " NVZ  "                                                + CRLF
			cQueryDP += 	       "INNER JOIN "+RetSqlName("NVY")+" NVY ON (NVY.NVY_FILIAL = '" + xFilial("NVZ") +"' AND " + CRLF
			cQueryDP += 	                                                "NVY.NVY_COD = NVZ.NVZ_CDESP AND "              + CRLF
			cQueryDP += 	                                                "NVY.D_E_L_E_T_ = ' ') "                         + CRLF
			cQueryDP +=   "WHERE NVZ.NVZ_FILIAL = '" + xFilial("NVZ") +"' "                                               + CRLF
			cQueryDP += 	 " AND NVZ.NVZ_CFATUR = '" + oParams:GetCodFatur() +"'"                                         + CRLF
			cQueryDP += 	 " AND NVZ.NVZ_CESCR	= '" + oParams:GetCodEscr() +"'"                                          + CRLF
			cQueryDP += 	 " AND NVZ.D_E_L_E_T_ = ' ' "                                                                    + CRLF
		EndIf

		If oParams:GetTpExec() == "1" .AND. oParams:GetSituac() == "1" //Conferência
			// Se for conferência, insere na temporária

			cQueryDP := ChangeQuery(cQueryDP, .F.)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryDP ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())

				// NW0_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NVZ",.T.)
				NVZ->NVZ_FILIAL    	:= xFilial("NVZ")
				NVZ->NVZ_CDESP		:= (cQryRes)->NVY_COD
				NVZ->NVZ_SITUAC		:= "1"
				NVZ->NVZ_PRECNF		:= cCodPre
				NVZ->NVZ_CANC		:= "2"
				NVZ->NVZ_CODUSR		:= oParams:GetCodUser()

				NVZ->(MsUnlock())
				NVZ->(DbCommit())

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NVY", xFilial("NVY") + (cQryRes)->NVY_COD, "4")
				EndIf

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())
		EndIf

		If ( oParams:GetTpExec() $ "1|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré-Fatura
			// Se for emissão de pré, atualiza o Lançamento com o num da Pré

			cCmd := cQueryDP
			aSqlRet := JurSQL(cCmd, {"RECNO_NVY"})

			For nI := 1  to Len(aSqlRet)
				NVY->(DbGoto(aSqlRet[nI][1]))
				If RecLock("NVY",.F., .F., .F., .T.)
					NVY->NVY_CPREFT := cCodPre
					NVY->(MsUnlock())
					NVY->(DbCommit())

					//Grava na fila de sincronização a alteração
					If !lRevisLD
						J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "4")
					EndIf
				Else
					aRet := {.F., "JA201BVinc - NVY - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
					Exit
				EndIf
			Next nI

			If (oParams:GetTpExec() $ "6")  .and. aRet[1]
				cCmd := " SELECT NVZ_PF.R_E_C_N_O_ RECNO	" + CRLF
				cCmd += " FROM " + RetSqlName("NVZ") + " NVZ_PF, " + RetSqlName("NVZ") + " NVZ_FT " + CRLF
				cCmd += " WHERE NVZ_PF.NVZ_FILIAL = '" + xFilial("NVZ") +"' "+CRLF
				cCmd += " AND NVZ_FT.NVZ_FILIAL = '" + xFilial("NVZ") +"' "+CRLF
				cCmd += " AND NVZ_PF.NVZ_PRECNF = '" + cCodPre +"' "+CRLF
				cCmd += " AND NVZ_PF.NVZ_CANC = '1' " + CRLF
				cCmd += " AND NVZ_FT.NVZ_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
				cCmd += " AND NVZ_FT.NVZ_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
				cCmd += " AND NVZ_PF.NVZ_CDESP = NVZ_FT.NVZ_CDESP " + CRLF
				cCmd += " AND NVZ_PF.D_E_L_E_T_ = ' ' " + CRLF
				cCmd += " AND NVZ_FT.D_E_L_E_T_ = ' ' " + CRLF

			  aSqlRet := JurSQL(cCmd, {"RECNO"})

				For nI := 1  to Len(aSqlRet)
					NVZ->(DbGoto(aSqlRet[nI][1]))
					If RecLock("NVZ",.F., .F., .F., .T.)
						NVZ->NVZ_SITUAC  := '1'
						NVZ->NVZ_CANC    := '2'
						NVZ->(MsUnlock())
						NVZ->(DbCommit())
						//Grava na fila de sincronização a alteração
						If !lRevisLD
							J170GRAVA("NVY", xFilial("NVY") + NVZ->NVZ_CDESP , "4")
						EndIf
					Else
						aRet := {.F., "JA201BVinc - NVZ - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
						Exit
					EndIf
				Next nI
			EndIf

		EndIf

		If oParams:GetTpExec() $ "3|4|5|MS" //Minuta de pré fatura / Minuta de Fatura / Fatura

			If ( !Empty(cCodFatAd)  .OR. cTEMFA == "1" ) .Or. lVincDspFx

				cQueryDP := " SELECT NVY.NVY_COD "                                                                          +CRLF
				cQueryDP +=    "FROM "+RetSqlName("NVY")+" NVY "                                                  +CRLF
				cQueryDP +=          "INNER JOIN "+RetSqlName("NRH")+" NRH ON (NRH.NRH_FILIAL = '" + xFilial("NRH") +"' AND " +CRLF
				cQueryDP +=                                                   "NRH.NRH_COD    = NVY.NVY_CTPDSP AND "          +CRLF
				cQueryDP +=                                                   "NRH.NRH_COBRAR = '1' AND "                     +CRLF
				cQueryDP +=                                                   "NRH.D_E_L_E_T_ = ' ' ) "                       +CRLF

				cQueryDP +=  " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "                                             +CRLF
				cQueryDP +=    " AND NVY.NVY_CCLIEN = '" + cCodClien +"' "                                                  +CRLF
				cQueryDP +=    " AND NVY.NVY_CLOJA  = '" + cLoja +"' "                                                      +CRLF
				cQueryDP +=    " AND NVY.NVY_CCASO  = '" + cCodCaso +"' "                                                   +CRLF
				cQueryDP +=    " AND NVY.NVY_COBRAR = '1' "                                                                 +CRLF
				cQueryDP +=    " AND NVY.NVY_SITUAC = '1' "                                                                 +CRLF

				cQueryDP +=    " AND NOT EXISTS (SELECT NTK.R_E_C_N_O_ "+CRLF
				cQueryDP +=                           " FROM " + RetSqlName("NTK") + " NTK " +CRLF
				cQueryDP +=                            " WHERE NTK.NTK_FILIAL = '" + xFilial("NTK") + "' "+CRLF
				cQueryDP +=                              " AND NTK.NTK_CCONTR = '" + cCodContr +"' "+CRLF
				cQueryDP +=                              " AND NTK.NTK_CTPDSP = NVY.NVY_CTPDSP "+CRLF
				cQueryDP +=                              " AND NTK.D_E_L_E_T_ = ' ') "+CRLF

				If lVincDspFx
					cQueryDP += " AND NVY.NVY_DATA >= '" + DtoS(dDtIniDsp) +"' "+CRLF
					cQueryDP += " AND NVY.NVY_DATA <= '" + DtoS(dDtFimDsp) +"' "+CRLF
				Else
					If !Empty(oParams:GetDIniD()) .AND. !Empty(oParams:GetDFinD())
						cQueryDP += " AND NVY.NVY_DATA >= '" + DtoS(oParams:GetDIniD()) +"' "+CRLF
						cQueryDP += " AND NVY.NVY_DATA <= '" + DtoS(oParams:GetDFinD()) +"' "+CRLF
					EndIf
				EndIf

				If oParams:GetSituac() = "1"
					cQueryDP += " AND NVY.NVY_CPREFT = NVY.NVY_CPREFT "+CRLF
				 Else
					If !Empty(cCodPre)
						cQueryDP += " AND NVY.NVY_CPREFT = '"+ cCodPre +"' "+CRLF
					Else
						cQueryDP += " AND NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
					EndIf
				EndIf
				cQueryDP += " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
		  Else
				cQueryDP := "SELECT NVY.NVY_COD "+CRLF
				cQueryDP +=  " FROM " + RetSqlName("NVY") + " NVY  "+CRLF
				cQueryDP +=   " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
				If JA201TemFt(cCodPre)// verifica se tem faturas emitidas para essa pré-fatura
					cQueryDP += " AND NVY.NVY_SITUAC = '2' "+CRLF
				Else
					cQueryDP += " AND NVY.NVY_SITUAC = '1' "+CRLF
				EndIf
				cQueryDP +=     " AND NVY.NVY_CPREFT = '" + cCodPre +"' "+CRLF
				If !Empty(cCodClien)
					cQueryDP += " AND NVY.NVY_CCLIEN = '" + cCodClien +"' "+CRLF
				EndIf
				If !Empty(cLoja)
					cQueryDP += " AND NVY.NVY_CLOJA	= '" + cLoja +"' "+CRLF
				EndIf
				If !Empty(cCodCaso)
					cQueryDP += " AND NVY.NVY_CCASO	= '" + cCodCaso +"' "+CRLF
				EndIf

				cQueryDP +=     " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
			EndIf

			cQueryDP := ChangeQuery(cQueryDP, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryDP ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())
				// NVZ_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario

				RecLock("NVZ",.T.)
				NVZ->NVZ_FILIAL  := xFilial("NVZ")
				NVZ->NVZ_CDESP   := (cQryRes)->NVY_COD
				NVZ->NVZ_SITUAC  := "4"
				NVZ->NVZ_PRECNF  := cCodPre
				NVZ->NVZ_CFATUR  := cFatura
				NVZ->NVZ_CESCR   := cEscr
				NVZ->NVZ_CANC    := "2"
				NVZ->NVZ_CODUSR  := oParams:GetCodUser()

				If lFSinc .And. cTEMDP == "1" .And. oParams:GetTpExec() == "5" .And. NVZ->(ColumnPos( "NVZ_CCLICM" )) > 0 //Fatura
					If !Empty(cCodFatAd)
						aCMaeFaDp := JACasMae(2, cCodClien, cLoja, cCodCaso)

						If !Empty(aCMaeFaDp) .And. Len(aCMaeFaDp[1]) == 3
							NVZ->NVZ_CCLICM := aCMaeFaDp[1][1]
							NVZ->NVZ_CLOJCM := aCMaeFaDp[1][2]
							NVZ->NVZ_CCASCM := aCMaeFaDp[1][3]
						EndIf
					Else
						NVZ->NVZ_CCLICM := cClienteMae
						NVZ->NVZ_CLOJCM := cLojaMae
						NVZ->NVZ_CCASCM := cCasoMae
					EndIf
				EndIf

				NVZ->(MsUnlock())
				NVZ->(DbCommit())

				//Grava na fila de sincronização a alteração
				If !lRevisLD
					J170GRAVA("NVY", xFilial("NVY") + (cQryRes)->NVY_COD, "4")
				EndIf

				(cQryRes)->(DbSkip())

				If lVincDspFx
					NX5->(dbSeek(xFilial('NX5') + oParams:cCodFilaImp))
					RecLock("NX5",.F.)
					NX5->NX5_DES := "1"
					NX5->(MsUnlock())
					NX5->(DbCommit())
					cTEMDP := "1"
				EndIf

			EndDo
			(cQryRes)->(dbCloseArea())

		EndIf

	EndIf

/****************************
// VINCULA FATURA ADICIONAL
****************************/
	If aRet[1] .AND. cTEMFA == "1"

		oParams:PtInternal("Vinc Lanctos do Caso - Fatura Adicional")
		If oParams:GetTpExec() == "1"

			cQueryFA := "SELECT NVV.NVV_COD "+CRLF
			cQueryFA += " FROM " + RetSqlName("NVV") + " NVV  "+CRLF
			cQueryFA += " WHERE NVV.NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
			cQueryFA +=   " AND NVV.NVV_SITUAC = '1' "+CRLF
			cQueryFA +=   " AND NVV.NVV_COD = '" + cCodFatAd +"' "+CRLF

		   	If !Empty(oParams:GetDIniFA()) .AND. !Empty(oParams:GetDFinFA())
				cQueryFA += " AND NVV.NVV_DTBASE BETWEEN '" + DtoS(oParams:GetDIniFA()) +"' AND '" + DtoS(oParams:GetDFinFA()) +"' " +CRLF
			EndIf

		   	If oParams:GetSituac() == "1"
				cQueryFA += " AND NVV.NVV_CPREFT = NVV.NVV_CPREFT "+CRLF
			 Else
				cQueryFA += " AND ( NVV_CPREFT = '"+ Space(TamSx3('NVV_CPREFT')[1]) + "' "+CRLF
				cQueryFA += "  OR NVV_CPREFT = '" + cCodPre +"' )"+CRLF
			EndIf

			cQueryFA +=     " AND NVV.D_E_L_E_T_ = ' ' "+CRLF
		EndIf

		If oParams:GetTpExec() == "6" // Reemitir a pré de Fatura Cancelada
			cQueryFA := "SELECT NWD.NWD_CFTADC  " + CRLF
			cQueryFA += " FROM " + RetSqlName("NWD") + " NWD " + CRLF
			cQueryFA += " WHERE	NWD.NWD_FILIAL = '" + xFilial("NWD") +"' "+CRLF
			cQueryFA +=   " AND NWD.NWD_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
			cQueryFA +=   " AND NWD.NWD_CESCR	= '" + oParams:GetCodEscr() +"' "+CRLF
			cQueryFA +=   " AND NWD.D_E_L_E_T_ = ' ' " + CRLF
		EndIf

		If oParams:GetTpExec() == "1" .AND. oParams:GetSituac() == "1" //Conferência
			// Se for conferência, insere na temporária
			cQueryFA := ChangeQuery(cQueryFA, .F.)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryFA ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())

				RecLock("NWD",.T.)
				NWD->NWD_FILIAL := xFilial("NWD")
				NWD->NWD_CFTADC	:= (cQryRes)->NVV_COD
				NWD->NWD_SITUAC	:= "1"
				NWD->NWD_PRECNF	:= cCodPre
				NWD->NWD_CANC		:= "2"
				NWD->NWD_CODUSR	:= oParams:GetCodUser()

				NWD->(MsUnlock())
				NWD->(DbCommit())

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())
		EndIf

		If ( oParams:GetTpExec() $ "1|6" .AND. oParams:GetSituac() <> "1" )   // Emissão de Pré-Fatura
			// Se for emissão de pré, atualiza o Lançamento com o num da Pré
			cCmd := "SELECT R_E_C_N_O_ RECNO	" + CRLF
			cCmd += " FROM " + RetSqlName("NVV") + CRLF
			cCmd += " WHERE NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
			cCmd +=   " AND NVV_COD IN ( " + cQueryFA + " ) " +CRLF
			cCmd +=   " AND D_E_L_E_T_ = ' ' "+CRLF

			aSqlRet := JurSQL(cCmd, {"RECNO"})

			For nI := 1  to Len(aSqlRet)
				NVV->(DbGoto(aSqlRet[nI][1]))
				If RecLock("NVV",.F., .F., .F., .T.)
					NVV->NVV_CPREFT := cCodPre
					NVV->(MsUnlock())
					NVV->(DbCommit())
				Else
					aRet := {.F., "JA201BVinc - NVV - Registro travado (recno: "+AllTrim(STR(aSQLRet[nI][1]))+")"}
					Exit
				EndIf
			Next nI

			If (oParams:GetTpExec() $ "6")  .and. aRet[1]
				cCmd := " SELECT NWD_PF.R_E_C_N_O_ RECNO	" + CRLF
				cCmd += " FROM " + RetSqlName("NWD") + " NWD_PF, " + RetSqlName("NWD") + " NWD_FT " + CRLF
				cCmd += " WHERE NWD_PF.NWD_FILIAL = '" + xFilial("NWD") +"' "+CRLF
				cCmd += " AND NWD_FT.NWD_FILIAL = '" + xFilial("NWD") +"' "+CRLF
				cCmd += " AND NWD_PF.NWD_PRECNF = '" + cCodPre +"' "+CRLF
				cCmd += " AND NWD_PF.NWD_CANC = '1' " + CRLF
				cCmd += " AND NWD_FT.NWD_CFATUR = '" + oParams:GetCodFatur() +"' "+CRLF
				cCmd += " AND NWD_FT.NWD_CESCR  = '" + oParams:GetCodEscr() +"' "+CRLF
				cCmd += " AND NWD_PF.NWD_CFTADC = NWD_FT.NWD_CFTADC " + CRLF
				cCmd += " AND NWD_PF.D_E_L_E_T_ = ' ' " + CRLF
				cCmd += " AND NWD_FT.D_E_L_E_T_ = ' ' " + CRLF

				aSqlRet := JurSQL(cCmd, {"RECNO"})

			    For nI := 1  to Len(aSqlRet)
					NWD->(DbGoto(aSqlRet[nI][1]))
					If RecLock("NWD",.F., .F., .F., .T.)
						NWD->NWD_SITUAC  := '1'
						NWD->NWD_CANC    := '2'
						NWD->(MsUnlock())
						NWD->(DbCommit())
					Else
						aRet := {.F., "JA201BVinc - NWD - Registro travado (recno: "+AllTrim(Str(aSQLRet[nI][1]))+")"}
						Exit
					EndIf
				Next nI
			EndIf

		EndIf


		If oParams:GetTpExec() $ "3|4|5|MS" //Minuta de pré fatura / Minuta de Fatura / Fatura

			cQueryFA := " SELECT NVV.NVV_COD "+CRLF
			cQueryFA +=   " FROM " + RetSqlName("NVV") + " NVV  "+CRLF
			cQueryFA +=  " WHERE NVV.NVV_FILIAL = '"+ xFilial("NVV") +"' "+CRLF

			If !Empty(cCodPre)
				cQueryFA += "	AND NVV.NVV_CPREFT = '" + cCodPre +"' "+CRLF
				If JA201TemFt(cCodPre)// verifica se tem faturas emitidas para essa pré-fatura
					cQueryFA += " AND	NVV.NVV_SITUAC = '2' "+CRLF
				Else
					cQueryFA += " AND	NVV.NVV_SITUAC = '1' "+CRLF
				EndIf
			Else
			    cQueryFA += " AND (NVV.NVV_SITUAC = '1' OR "+CRLF
				cQueryFA +=      " EXISTS ( SELECT NXG.R_E_C_N_O_ "+CRLF
			    cQueryFA +=                 " FROM " +RetSqlName( 'NXG' )+ " NXG "+CRLF
			    cQueryFA +=                " WHERE NXG.D_E_L_E_T_ = ' ' "+CRLF
			    cQueryFA +=                " AND NXG.NXG_FILIAL = '"+ xFilial("NXG") +"' " +CRLF
			    cQueryFA +=                " AND NXG.NXG_CFATAD = NVV.NVV_COD "+CRLF
			    cQueryFA +=                " AND NXG.NXG_CFATUR = '"+ Space(TamSx3('NXG_CFATUR')[1]) + "' "+CRLF
			    cQueryFA +=                " AND NXG.NXG_CESCR  = '"+ Space(TamSx3('NXG_CESCR')[1]) + "' "+CRLF
			    cQueryFA += 		        "  ) "+CRLF
			    cQueryFA +=     "  ) "+CRLF
			EndIf

			cQueryFA +=     " AND NOT EXISTS (SELECT NWD.R_E_C_N_O_ "+CRLF
			cQueryFA +=                       " FROM " + RetSqlName("NWD") + " NWD "+CRLF
			cQueryFA +=                         " WHERE NWD.NWD_FILIAL = '" + xFilial("NWD") +"' "+CRLF
			cQueryFA +=                            "AND NWD.NWD_CFTADC = NVV.NVV_COD "+CRLF
			cQueryFA +=                            "AND NWD.NWD_PRECNF = NVV.NVV_CPREFT "+CRLF
			cQueryFA +=                            "AND NWD.NWD_CFATUR = '" + cFatura +"' "+CRLF
			cQueryFA +=                            "AND NWD.NWD_CESCR  = '" + cEscr +"' "+CRLF
			cQueryFA +=                            "AND NWD.NWD_CODUSR = '" + oParams:GetCodUser() +"' "+CRLF
			cQueryFA +=                            "AND NWD.NWD_CANC   = '2' "+CRLF
			cQueryFA +=                            "AND NWD.D_E_L_E_T_ = ' ') "+CRLF

			If !Empty(cCodFatAd)
				cQueryFA += " AND NVV.NVV_COD = '" + cCodFatAd +"' "+CRLF
			EndIF
			cQueryFA +=     " AND NVV.D_E_L_E_T_ = ' ' "+CRLF

			cQueryFA := ChangeQuery(cQueryFA, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryFA ), cQryRes, .T., .F. )

			While !(cQryRes)->(EOF())
				// NWD_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
				RecLock("NWD",.T.)
				NWD->NWD_FILIAL := xFilial("NWD")
				NWD->NWD_CFTADC	:= (cQryRes)->NVV_COD
				NWD->NWD_SITUAC	:= "4"
				NWD->NWD_PRECNF	:= cCodPre

				NWD->NWD_CFATUR	:= cFatura
				NWD->NWD_CESCR	:= cEscr

				NWD->NWD_CANC		:= "2"
				NWD->NWD_CODUSR	:= oParams:GetCodUser()

				NWD->(MsUnlock())
				NWD->(DbCommit())

				(cQryRes)->(DbSkip())
			EndDo
			(cQryRes)->(dbCloseArea())

		EndIf

	EndIf

 	RestArea(aArea)

Return(aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA201TemFt(cCodPre)
Rotina que verifica se exitem faturas geradas para à pré-fatura

@Param	cCodPre  Fatura de Pré-fatura a ser analisada
@Param	cTipo	FT - Fatura , MF - Minuta de fatura, MP - Minuta de Pré-fatura
@Param	lWO		Fatura em situação se WO
@Param	cFixo	Fatura de Fixo à ser analisada
@Param	cFatAd	Fatura de fatura adicional à ser analisada

@return  lRet   - .T. se existir faturas; .F. se não existir faturas

@author Luciano Pereira dos Santos
@since 26/09/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201TemFt(cCodPre, cTipo, lWO, cFixo, cFatAd)
Local lRet      := .F.
Local aArea     := GetArea()
Local aFatVald  := {}

Default cTipo  := 'FT'
Default lWO    := .T.
Default cFixo  := ''
Default cFatAd := ''

If !Empty(cCodPre) .or. !Empty(cFixo) .or. !Empty(cFatAd)
	cQuery := " SELECT COUNT(NXA.R_E_C_N_O_) NXA_QTDE "+CRLF
	cQuery +=  " FROM "+RetSqlname('NXA')+" NXA "+CRLF
	cQuery +=       " LEFT OUTER JOIN "+RetSqlname('NUF')+" NUF " + CRLF
	cQuery +=       " ON ( NUF.NUF_FILIAL = '" +xFilial("NUF")+"' " + CRLF
	cQuery +=            " AND NXA.NXA_COD = NUF.NUF_CFATU " + CRLF
	cQuery +=            " AND NXA.NXA_CESCR = NUF.NUF_CESCR " + CRLF
	cQuery +=            " AND NUF.D_E_L_E_T_ = ' ') " + CRLF
	cQuery +=       " WHERE NXA.NXA_FILIAL = '" +xFilial("NXA")+"' "+CRLF

	Do Case
		Case !Empty(cCodPre)
			cQuery +=  " AND NXA.NXA_CPREFT = '" + cCodPre + "' "+CRLF
		Case !Empty(cFixo)
			cQuery +=  " AND NXA.NXA_CFIXO = '" + cFixo + "' "+CRLF
		Case !Empty(cFatAd)
			cQuery +=  " AND NXA.NXA_CFTADC = '" + cFatAd + "' "+CRLF
	EndCase

	If lWO
		cQuery +=     " AND (NXA.NXA_SITUAC = '1' " + CRLF
		cQuery +=      " OR (NXA_SITUAC = '2' AND NUF.NUF_SITUAC = '1' ) ) " + CRLF  //Fatura de Wo Ativo
	Else
		cQuery +=     " AND (NXA.NXA_SITUAC = '1' ) " + CRLF
	EndIf
	cQuery +=        " AND NXA.NXA_TIPO = '"+cTipo+"' "+CRLF
	cQuery +=        " AND NXA.D_E_L_E_T_ = ' ' "+CRLF

	aFatVald := JurSQL(cQuery,{'NXA_QTDE'})

	If aFatVald[1][1] > 0
		lRet = .T.
	EndIf
EndIf

RestArea( aArea )

Return (lRet)

//--------------------------------------------------------------------
/*/{Protheus.doc} JA201BDtTS(cCodPre)
Rotina que verifica as datas para filtro do vinculo de TSs em
contratos de parcelas fixas

@Param	cCodPre  - pré-fatura a ser analisada
@Param	cCodFixo - sequencia da parcela de fixo a ser analisada

@return cRet    - expressao de filtro da query no campo NUE.NUE_DATATS

@author Daniel Magalhaes
@since 31/08/2012
@version 1.0
/*/
//--------------------------------------------------------------------
Function JA201BDtTS(cCodPre,cCodFixo)
Local aDatas     := {}
Local cQryNT1Dt  := ""
Local cRet       := ""
Local dDtFim     := CtoD("")
Local cSpaceFT   := Space(TamSx3('NT1_CPREFT')[1])


Default cCodFixo := ""

cQryNT1Dt := " select " + CRLF
cQryNT1Dt +=     " NT1.NT1_CCONTR," + CRLF
cQryNT1Dt +=     " min(NT1.NT1_DATAIN) as NT1_DATAIN," + CRLF
cQryNT1Dt +=     " max(NT1.NT1_DATAFI) as NT1_DATAFI," + CRLF
cQryNT1Dt +=     " case" + CRLF
cQryNT1Dt +=       " when exists (" + CRLF
cQryNT1Dt +=                " select pend.R_E_C_N_O_ " + CRLF
cQryNT1Dt +=                " from " + RetSqlName("NT1") + " pend " + CRLF
cQryNT1Dt +=                " where" + CRLF
cQryNT1Dt +=                   " pend.NT1_FILIAL     = '" + xFilial("NT1") + "'" + CRLF
cQryNT1Dt +=                   " and pend.NT1_CCONTR = NT1.NT1_CCONTR" + CRLF
cQryNT1Dt +=                   "  and pend.NT1_CPREFT = '" + cSpaceFT +"' " + CRLF
cQryNT1Dt +=                   "  and pend.NT1_SITUAC = '1'" + CRLF

cQryNT1Dt +=                   "   AND PEND.NT1_DATAFI < (SELECT MIN(NT1.NT1_DATAIN) FROM " + RetSqlName("NT1") + " NT1 " + CRLF
cQryNT1Dt +=                                                         " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") + "'" + CRLF
cQryNT1Dt +=                                                           " AND NT1.NT1_CPREFT = PEND.NT1_CCONTR " + CRLF
cQryNT1Dt +=                                                           " AND NT1.D_E_L_E_T_ = ' ' ) " + CRLF

cQryNT1Dt +=                   "  and pend.D_E_L_E_T_ = ' ')" + CRLF
cQryNT1Dt +=       " then 'S'" + CRLF
cQryNT1Dt +=       " else 'N'" + CRLF
cQryNT1Dt +=    " end as HAS_PEND," + CRLF
cQryNT1Dt +=    " coalesce(" + CRLF
cQryNT1Dt +=    " (select max(pend.NT1_DATAFI) as NT1_DATAFI" + CRLF
cQryNT1Dt +=    " from " + RetSqlName("NT1") + " pend " + CRLF
cQryNT1Dt +=    " where" + CRLF
cQryNT1Dt +=       " pend.NT1_FILIAL     = '" + xFilial("NT1") + "'" + CRLF
cQryNT1Dt +=       " and pend.NT1_CCONTR = NT1.NT1_CCONTR" + CRLF
cQryNT1Dt +=       " and pend.NT1_CPREFT = '" + cSpaceFT +"' " + CRLF
cQryNT1Dt +=       " and pend.NT1_SITUAC = '1'" + CRLF

cQryNT1Dt +=       " AND PEND.NT1_DATAFI < (SELECT MIN(NT1.NT1_DATAIN) FROM " + RetSqlName("NT1") + " NT1 " + CRLF
cQryNT1Dt +=                                               " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") + "'" + CRLF
cQryNT1Dt +=                                                 " AND NT1.NT1_CPREFT = PEND.NT1_CCONTR " + CRLF
cQryNT1Dt +=                                                 " AND NT1.D_E_L_E_T_ = ' ' ) " + CRLF

cQryNT1Dt +=       " and pend.D_E_L_E_T_ = ' '),'19000101') as PEND_DTFIM" + CRLF
cQryNT1Dt += " from "+ RetSqlName("NT1") + " NT1 " + CRLF
cQryNT1Dt += " where" + CRLF
cQryNT1Dt +=    " NT1.NT1_FILIAL = '" + xFilial("NT1") + "'" + CRLF
If !Empty(cCodFixo)
	cQryNT1Dt +=    " and NT1.NT1_SEQUEN = '" + cCodFixo + "'" + CRLF
Else
	cQryNT1Dt +=    " and NT1.NT1_CPREFT = '" + cCodPre + "'" + CRLF
EndIf
cQryNT1Dt +=    " and NT1.D_E_L_E_T_ = ' '" + CRLF
cQryNT1Dt += " group by" + CRLF
cQryNT1Dt +=    " NT1.NT1_CCONTR" + CRLF
cQryNT1Dt += " order by" + CRLF
cQryNT1Dt +=   " NT1.NT1_CCONTR " + CRLF

aDatas := JurSQL(cQryNT1Dt, {"NT1_CCONTR", "NT1_DATAIN", "NT1_DATAFI", "HAS_PEND", "PEND_DTFIM" })

If !Empty(aDatas)
	If aDatas[1][4] == "S"
		dDtFim := StoD(aDatas[1][5]) + 1

		cRet := "	AND NUE.NUE_DATATS >= '" + DtoS(dDtFim) +"' "+CRLF
		cRet += "	AND NUE.NUE_DATATS <= '" + aDatas[1][3] +"' "+CRLF
	Else
		cRet := "	AND NUE.NUE_DATATS <= '" + aDatas[1][3] +"' "+CRLF
	EndIf
EndIf

Return cRet