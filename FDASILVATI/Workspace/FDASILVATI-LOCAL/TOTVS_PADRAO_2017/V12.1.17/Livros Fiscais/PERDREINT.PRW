#INCLUDE "PROTHEUS.CH"
#INCLUDE "FIVEWIN.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PercReint ºAutor  ³Cecilia Carvalho    º Data ³ 21/05/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PER/DCOMP - geracao dos registros para Reintegra            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³PER/DCOMP                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PerdReint(aTRBs, aFilsCalc)
Local cAliasSFT	:= "SFT"
Local cArqSft	:= ""
Local cExpDir	:= "7101/7105/7106/7127/7251/7301/7358/7551/7651/7654/7667"
Local cNCM		:= ""
Local cChave	:= ""
Local aArea		:= GetArea ()
Local aDev		:= {}
Local lHaReint	:= .F.
Local lIntECC	:= GetNewPar("MV_EECFAT",.F.)	//Integracao com SIGAECC - EXPORTACAO
Local nPereint	:= SuperGetMV("MV_PEREINT",.T.,.F.)
Local cCnpjEmi	:= ""
Local cAnoMes	:= ""
Local cChvNFE	:= ""
Local cSerNF	:= ""
Local cRelNcm	:= ""
Local nForFilial:= 0
Local cFilOri	:= cFilAnt
Local cTemp		:= GetNextAlias()		// Pega o proximo Alias Disponivel
Local dDtTrimIni:= CToD("  /  /  ")
Local dDtTrimFim:= CToD("  /  /  ")
Local cOrigNg	:= SuperGetMV('MV_ORIGNG',.F.,'3')
Local lComplem  := .F.
Local aNCM		  := {}

#IFDEF TOP  // Verificando as variaveis utilizadas em cada ambiente (TOP/CODBASE)
	Local nX		:= 0
	Local aStruSFT	:= {}
	Local lQuery	:= .F.
#ENDIF

Default aTRBs := {}
Default aFilsCalc:= { { .T., cFilAnt } }

Private dIni := mv_par01
Private dFim := mv_par02



If !(Pergunte("PERDREINT",.T.))
	Return (.F.)
EndIf

aTRBs := PerdReiArq()

//Retorna os NCMs conforme informado no parametro MV_NCMNG
cRelNcm := NcmNoCon()

If mv_par04 == 1
	dDtTrimIni := cToD("01/01/"+Alltrim(STR(Year(dIni))))
	dDtTrimFim := cToD("31/03/"+Alltrim(STR(Year(dIni))))
ElseIf mv_par04 == 2
	dDtTrimIni := cToD("01/04/"+Alltrim(STR(Year(dIni))))
	dDtTrimFim := cToD("30/06/"+Alltrim(STR(Year(dIni))))
ElseIf mv_par04 == 3
	dDtTrimIni := cToD("01/07/"+Alltrim(STR(Year(dIni))))
	dDtTrimFim := cToD("30/09/"+Alltrim(STR(Year(dIni))))
Else
	dDtTrimIni := cToD("01/10/"+Alltrim(STR(Year(dIni))))
	dDtTrimFim := cToD("31/12/"+Alltrim(STR(Year(dIni))))
EndIf

For nForFilial := 1 to Len(aFilsCalc)
	If aFilsCalc[nForFilial, 1]
		cFilAnt := aFilsCalc[ nForFilial, 2 ]
		dbSelectArea("SFT")
		dbSetOrder(1)
		ProcRegua(LastRec())
		SFT->(DbGoTop())
		#IFDEF TOP
			If TcSrvType()<>"AS/400"
				lQuery    := .T.
				cAliasSFT := "SFT_PERD"
				aStruSFT  := SFT->(dbStruct())
				cQuery := "SELECT * "
				cQuery += "FROM " + RetSqlName("SFT") + " "
				cQuery += "WHERE FT_FILIAL='" + xFilial("SFT") + "' AND "
				cQuery += "FT_ENTRADA >= '" + DTOS(dDmainc) + "' AND "
				cQuery += "FT_ENTRADA <= '" + DTOS(dDmaFin) + "' AND "
				cQuery += "FT_CFOP IN('5501','5502','6501','6502','7101','7105','7106','7127','7251','7301','7358','7551','7651','7654','7667') AND "
				cQuery += "FT_VREINT > 0 AND "
				cQuery += "FT_DTCANC = '' AND "
				cQuery += "D_E_L_E_T_ = ' ' "
				cQuery += "ORDER BY "+SqlOrder(SFT->(IndexKey()))
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSFT)
				For nX := 1 To len(aStruSFT)
					If aStruSFT[nX][2] <> "C"
						TcSetField(cAliasSFT,aStruSFT[nX][1],aStruSFT[nX][2],aStruSFT[nX][3],aStruSFT[nX][4])
					EndIf
				Next nX
				dbSelectArea(cAliasSFT)
			Else
		#ENDIF
				cArqSft   := CriaTrab(NIL,.F.)
				cCondicao := 'FT_FILIAL == "' + xFilial("SFT") + '" .And. '
				cCondicao += 'DTOS(FT_ENTRADA) >= "' + DTOS(dIni) + '" '
				cCondicao += '.And. DTOS(FT_ENTRADA) <= "' + DTOS(dFim) + '"'
				cCondicao += ' .And. !Empty(FT_DTCANC) '
				cCondicao += ' .And. FT_CFOP $ "5501/5502/6501/6502/7101/7105/7106/7127/7251/7301/7358/7551/7651/7654/7667"'
				cCondicao += ' .And. FT_VREINT > 0'
				IndRegua(cAliasSFT,cArqSft,SFT->(IndexKey()),,cCondicao)
				nIndex := RetIndex("SFT")
				#IFNDEF TOP
					dbSetIndex(cArqSft+OrdBagExt())
					dbSelectArea("SFT")
					dbSetOrder(nIndex+1)
				#ENDIF
				dbSelectArea(cAliasSFT)
				ProcRegua(LastRec())
				dbGoTop()
		#IFDEF TOP
			Endif
		#ENDIF
		
		BeginSql Alias cTemp
			SELECT SD1.D1_TIPO, SD1.D1_NFORI, SD1.D1_SERIORI
					
				FROM %table:SD1% SD1
				WHERE   SD1.D1_FILIAL   = %xfilial:SD1%		 AND
					SD1.D1_EMISSAO	>= %exp:DTOS(dDtTrimIni)% AND
					SD1.D1_EMISSAO	<= %exp:DTOS(dDtTrimFim)% AND
					SD1.D1_TIPO  	= 'D' 					 AND
	   				SD1.%notDel%	   				                                	 
	         	ORDER BY D1_FILIAL       
		EndSql
		
		While !(cTemp)->(Eof ())
			aAdd(aDev,{(cTemp)->D1_TIPO, (cTemp)->D1_NFORI, (cTemp)->D1_SERIORI})
			(cTemp)->(dbSkip())
		EndDo 

		SB1->(DbSetOrder(1))
		SA1->(DbSetOrder(1))
		CDL->(DbSetOrder(1))
		SF2->(DbSetOrder(2))
		SD2->(DbSetOrder(3))

		If !(cAliasSFT)->(Eof())
			cCnpjEmi := PerdReiCNPJ((cAliasSFT)->FT_FILIAL)
		EndIf

		Do While !(cAliasSFT)->(Eof())
				nPos	:=	aScan (aDev, {|x| x[2]==(cAliasSFT)->FT_NFISCAL .And. x[3]==(cAliasSFT)->FT_SERIE})
				nPos2	:=	aScan (aNCM, {|x| x[1]==(cAliasSFT)->FT_NFISCAL .And. x[2]==(cAliasSFT)->FT_SERIE .And. x[3]==(cAliasSFT)->FT_POSIPI})
				
				//Conforme parecer este registro não deve ser gerado para nota de complemento de Preço por não conter DE e RE # MSERV-3694
				lComplem := (cAliasSFT)->FT_TIPO $ 'C'
				
				If nPos2 == 0
					aAdd(aNCM,{(cAliasSFT)->FT_NFISCAL, (cAliasSFT)->FT_SERIE, (cAliasSFT)->FT_POSIPI})
				EndIf		
				
			If npos==0
				cAnoMes	:= Substr(StrZero(Year((cAliasSFT)->FT_EMISSAO),4),3,2) + StrZero(Month((cAliasSFT)->FT_EMISSAO),2)
				cChvNFE	:= Replicate("0",44-Len(AllTrim((cAliasSFT)->FT_CHVNFE)))+AllTrim((cAliasSFT)->FT_CHVNFE)
				cSerNF		:= Replicate("0",3-Len(AllTrim((cAliasSFT)->FT_SERIE)))+AllTrim((cAliasSFT)->FT_SERIE)
				cNCM		:= ""

				//-- Valor Reintegra
				If (cAliasSFT)->FT_VREINT <= 0
					(cAliasSFT)->(dbSkip())
					Loop
				EndIf

				SB1->(MsSeek(xFilial("SB1")+(cAliasSFT)->FT_PRODUTO))
				SA1->(MsSeek(xFilial("SA1")+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA))
				If !Empty((cAliasSFT)->FT_POSIPI)
					cNCM := (cAliasSFT)->FT_POSIPI
				Else
					If !Empty(SB1->B1_POSIPI)
						cNCM := SB1->B1_POSIPI
					EndIf
				EndIf
				//Verifica o NCM se deve ou não considerar no arquivo
				If Empty(cNCM) .Or. Alltrim(cNCM)$cRelNcm .Or. SubStr((cAliasSFT)->FT_CLASFIS,1,1) $ cOrigNg
					(cAliasSFT)->(dbSkip())
					Loop
				Endif

				//gravação do S28-Bens de Exportação
				If !S28->(MsSeek(cNCM))
					lHaReint := .T.
						If !lComplem	
							RecLock("S28",.T.)
							S28->CNPJDEC	:= MV_PAR01
							S28->CNPJSUC	:= MV_PAR02
							S28->ANOCRED	:= Alltrim(STR(MV_PAR03))
							S28->TRICRED	:= Alltrim(STR(MV_PAR04))
							S28->NCM		:= cNCM
							S28->BSREINT	:= (cAliasSFT)->FT_BSREIN
							S28->VLREINT	:= (cAliasSFT)->FT_VREINT
						EndIf	
				Else
					RecLock("S28",.F.)
					S28->BSREINT	+= (cAliasSFT)->FT_BSREIN
					S28->VLREINT	+= (cAliasSFT)->FT_VREINT
				EndIf
				MsUnlock()

				cChave := cCnpjEmi + Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9) + Right(Strzero(Val((cAliasSFT)->FT_SERIE)),3)

			If Alltrim((cAliasSFT)->FT_CFOP)$cExpDir
					//gravação do S29-Exportação Direta
					S29->(dbSetOrder(1))
					If !S29->(MsSeek(cChave))
							if !lComplem
								RecLock("S29",.T.)
								S29->CNPJDEC	:= MV_PAR01
								S29->CNPJSUC	:= MV_PAR02
								S29->CHVNFE	:= cChvNFE
								S29->CNPJEMI	:= cCnpjEmi
								S29->SERIE		:= cSerNF
								S29->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
								S29->ANOMES	:= cAnoMes
								S29->RESERVA	:= Space(12)
								S29->BSCALC	:= (cAliasSFT)->FT_BSREIN
								If SF2->(MsSeek(xFilial("SF2")+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE))
									S29->VLTOTAL	:= SF2->F2_VALBRUT
								EndIf
							endif
					Else
						RecLock("S29",.F.)
						S29->BSCALC		+= (cAliasSFT)->FT_BSREIN
					EndIf
					MsUnlock()
			
					If lIntECC
						GeraTmpEEC(cAliasSFT,cChave,"30")
					Endif

					CDL->(MsSeek(xFilial("CDL")+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR))
					Do While !CDL->(Eof())
						If (cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+(cAliasSFT)->FT_ITEM+(cAliasSFT)->FT_PRODUTO==CDL->CDL_DOC+CDL->CDL_SERIE+CDL->CDL_CLIENT+CDL->CDL_LOJA+CDL->CDL_ITEMNF+CDL->CDL_PRODNF 
							If CDL->CDL_INDDOC=="0"
								//gravação do S30-declaração de exportação
								If !(S30->(MsSeek(cChave+CDL->CDL_NUMDE+CDL->CDL_NRREG))) .And. nPos2 == 0 .and. !lComplem
									RecLock("S30",.T.)
									S30->CNPJDEC	:= MV_PAR01
									S30->CNPJSUC	:= MV_PAR02
									S30->CHVNFE		:= cChvNFE
									S30->CNPJEMI	:= cCnpjEmi
									S30->SERIE		:= cSerNF
									S30->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
									S30->ANOMES		:= cAnoMes
									S30->REGEXP		:= Strzero(VAL(Alltrim(CDL->CDL_NRREG)),12)
									S30->DECEXP		:= Substr(Alltrim(CDL->CDL_NUMDE),1,11)
									MsUnlock()
								EndIf
							ElseIf CDL->CDL_INDDOC=="1"
								//gravação do S31-declaração simplificada de exportação
								If !S31->(MsSeek(cChave))
									RecLock("S31",.T.)
									S31->CNPJDEC	:= MV_PAR01
									S31->CNPJSUC	:= MV_PAR02
									S31->CHVNFE		:= cChvNFE
									S31->CNPJEMI	:= cCnpjEmi
									S31->SERIE		:= cSerNF
									S31->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
									S31->ANOMES		:= cAnoMes
									S31->RESERVA	:= Space(12)
									S31->DECSEXP	:= Substr(Alltrim(CDL->CDL_NUMDE),1,11)
									MsUnlock()
								EndIf
							EndIf
						EndIf
						CDL->(DbSkip())
					Enddo
				Else
					//gravação do S32-Venda a Comercial Exportadora
					If lIntECC
						GeraTmpEEC(cAliasSFT,cChave,"32")
					Endif					
					S32->(dbSetOrder(1))
					If !S32->(MsSeek(cChave))
						RecLock("S32",.T.)
						S32->CNPJDEC	:= MV_PAR01
						S32->CNPJSUC	:= MV_PAR02
						S32->CHVNFE		:= cChvNFE
						S32->CNPJEMI	:= cCnpjEmi
						S32->SERIE		:= cSerNF
						S32->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
						S32->ANOMES		:= cAnoMes
						S32->CNPJECE	:= SA1->A1_CGC
						S32->BSCALC		:= (cAliasSFT)->FT_BSREIN
						If SF2->(MsSeek(xFilial("SF2")+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE))
							S32->VLTOTAL	:= SF2->F2_VALBRUT
						EndIf
					Else
						RecLock("S32",.F.)
						S32->BSCALC		:= (cAliasSFT)->FT_BSREIN
					EndIf
					MsUnlock()

					If lIntECC
						GeraTmpEEC(cAliasSFT,cChave,"33")
					Endif

					CDL->(MsSeek(xFilial("CDL")+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA))
					Do While !CDL->(Eof())
						If (cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA==CDL->CDL_DOC+CDL->CDL_SERIE+CDL->CDL_CLIENT+CDL->CDL_LOJA
							If CDL->CDL_INDDOC=="0"
								//gravação do S33-declaração de exportação
								If !S33->(MsSeek(cChave+Strzero(Val(Substr(CDL->CDL_NUMDE,1,11)), 11)))
									RecLock("S33",.T.)
									S33->CNPJDEC	:= MV_PAR01
									S33->CNPJSUC	:= MV_PAR02
									S33->CHVNFE		:= cChvNFE
									S33->CNPJEMI	:= cCnpjEmi
									S33->SERIE		:= cSerNF
									S33->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
									S33->ANOMES		:= cAnoMes
									S33->REGEXP		:= Strzero(Val(CDL->CDL_NRREG),12)
									S33->DECEXP		:= Strzero(Val(Substr(CDL->CDL_NUMDE,1,11)), 11)
									MsUnlock()
								EndIf
							ElseIf CDL->CDL_INDDOC=="1"
								//gravação do S34-declaração simplificada de exportação
								If !S34->(MsSeek(cChave))
									RecLock("S34",.T.)
									S34->CNPJDEC	:= MV_PAR01
									S34->CNPJSUC	:= MV_PAR02
									S34->CHVNFE		:= cChvNFE
									S34->CNPJEMI	:= cCnpjEmi
									S34->SERIE		:= cSerNF
									S34->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
									S34->ANOMES		:= cAnoMes
									S34->RESERVA	:= Space(12)
									S34->DECSEXP	:= Strzero(Val(Substr(CDL->CDL_NUMDE,1,11)), 11)
									MsUnlock()
								EndIf
							EndIf
						EndIf
						CDL->(DbSkip())
					Enddo
				EndIf
					
				If lIntECC
					GeraTmpEEC(cAliasSFT,cChave,"39")
				Endif	
				//gravação do S39 - Declaração Única de Exportação - DUE
				CDL->(MsSeek(xFilial("CDL")+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR))
				If !S39->(MsSeek(cChave)) .and. !lComplem
					If CDL->CDL_NATEXP == "0" .and. CDL->CDL_INDDOC != "2" 
						RecLock("S39",.T.)
						S39->CNPJDEC	:= MV_PAR01
						S39->CNPJSUC	:= MV_PAR02
						S39->CHVNFE	    := cChvNFE
						S39->CNPJEMI	:= cCnpjEmi
						S39->SERIE		:= cSerNF
						S39->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
						S39->ANOMES	    := cAnoMes
						S39->RESERVA	:= Space(12)
						S39->DECEXP	    := CDL->CDL_NUMDE
						MsUnlock()	
					EndIf
				EndIf		
				
				If lIntECC
					GeraTmpEEC(cAliasSFT,cChave,"40")
				Endif	
				If CDL->CDL_NATEXP == "1" //gravação do S40 - Declaração Única de Exportação da ECE - DU-E/ECE
					If !S40->(MsSeek(cChave)) .and. !lComplem
						RecLock("S40",.T.)
						S40->CNPJDEC	:= MV_PAR01
						S40->CNPJSUC	:= MV_PAR02
						S40->CHVNFE	:= cChvNFE
						S40->CNPJEMI	:= cCnpjEmi
						S40->SERIE		:= cSerNF
						S40->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
						S40->ANOMES	:= cAnoMes
						S40->RESERVA	:= Space(12)
						S40->DECEXP	:= CDL->CDL_NUMDE
						MsUnlock()
					EndIf
				EndIf		
				CDL->(DbSkip())
			EndIf	
			(cAliasSFT)->(dbSkip())
		Enddo
		(cAliasSFT)->(DbCloseArea ())
		
		dbSelectArea("S28")
		S28->(DbGoTop())
		Do While !S28->(Eof())
			RecLock("S28",.F.)
			S28->VLREINT	:= NoRound((S28->BSREINT * (nPereint/100)), 2)
			MsUnlock()
			S28->(DbSkip())
		EndDo

		RetIndex ("SFT")
		Ferase (cArqSft+SFT->(OrdBagExt ()))
		SFT->(DbClearFilter ())
	EndIf
Next

cFilAnt := cFilOri
RestArea (aArea)

Return(lHaReint)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PerdReiArq ³ Autor ³ Cecilia Carvalho     ³ Data ³ 21.05.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera arquivos temporarios                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function PerdReiArq()
Local aTRBs		:= {} 
Local aStruS28	:= {}	
Local aStruS29	:= {}  
Local aStruS30	:= {}
Local aStruS31	:= {}
Local aStruS32	:= {}
Local aStruS33	:= {}                     
Local aStruS34	:= {}   
Local aStruS39	:= {}
Local aStruS40	:= {}
Local cArqS28	:= ""
Local cArqS29	:= ""
Local cArqS30	:= ""
Local cArqS31	:= ""
Local cArqS32	:= ""
Local cArqS33	:= ""
Local cArqS34	:= ""
Local cArqS39	:= ""
Local cArqS40	:= ""
Local cArqInd	:= ""

//Bens Exportados - Registro S28     
AADD(aStruS28,{"CNPJDEC","C",014,0})
AADD(aStruS28,{"CNPJSUC","C",014,0})
AADD(aStruS28,{"ANOCRED","C",004,0})
AADD(aStruS28,{"TRICRED","C",001,0})                        
AADD(aStruS28,{"NCM"   	,"C",008,0})
AADD(aStruS28,{"BSREINT","N",014,2})
AADD(aStruS28,{"VLREINT","N",014,2})
cArqS28	:=	CriaTrab(aStruS28)
dbUseArea(.T.,,cArqS28,"S28",.T.,.F.)  
cArqInd  := CriaTrab(NIL,.F.)
IndRegua("S28",cArqS28,"NCM")
aAdd(aTRBs,{cArqS28,"S28"})

//NF de Exportação Direta    
AADD(aStruS29,{"CNPJDEC","C",014,0})
AADD(aStruS29,{"CNPJSUC","C",014,0})
AADD(aStruS29,{"CHVNFE","C",044,0})
AADD(aStruS29,{"CNPJEMI","C",014,0})
AADD(aStruS29,{"SERIE"	,"C",003,0})
AADD(aStruS29,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS29,{"ANOMES","C",004,0})
AADD(aStruS29,{"RESERVA","C",014,0})
AADD(aStruS29,{"VLTOTAL","N",014,2})
AADD(aStruS29,{"BSCALC"	,"N",014,2})
cArqS29	:=	CriaTrab(aStruS29)
dbUseArea(.T.,,cArqS29,"S29",.T.,.F.)     
cArqInd  := CriaTrab(NIL,.F.)
IndRegua("S29",cArqS29,"CNPJEMI+NFISCAL+SERIE") 
aAdd(aTRBs,{cArqS29,"S29"})

//Declaração de Exportação Direta - DE
AADD(aStruS30,{"CNPJDEC","C",014,0})
AADD(aStruS30,{"CNPJSUC","C",014,0})
AADD(aStruS30,{"CHVNFE","C",044,0})
AADD(aStruS30,{"CNPJEMI","C",014,0})
AADD(aStruS30,{"SERIE"	,"C",003,0})
AADD(aStruS30,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS30,{"ANOMES","C",004,0})
AADD(aStruS30,{"REGEXP","C",012,0})
AADD(aStruS30,{"DECEXP","C",011,0})
cArqS30	:=	CriaTrab(aStruS30)
dbUseArea(.T.,__LocalDriver,cArqS30,"S30")
IndRegua("S30",cArqS30,"CNPJEMI+NFISCAL+SERIE+DECEXP+REGEXP") 
aAdd(aTRBs,{cArqS30,"S30"})                       

//Declaração Simplificada de Exportação Direta - DSE
AADD(aStruS31,{"CNPJDEC","C",014,0})
AADD(aStruS31,{"CNPJSUC","C",014,0})
AADD(aStruS31,{"CHVNFE","C",044,0})
AADD(aStruS31,{"CNPJEMI","C",014,0})
AADD(aStruS31,{"SERIE"	,"C",003,0})
AADD(aStruS31,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS31,{"ANOMES","C",004,0})
AADD(aStruS31,{"RESERVA","C",012,0})
AADD(aStruS31,{"DECSEXP","C",011,0})
cArqS31	:=	CriaTrab(aStruS31)
dbUseArea(.T.,__LocalDriver,cArqS31,"S31")
IndRegua("S31",cArqS31,"CNPJEMI+NFISCAL+SERIE") 
aAdd(aTRBs,{cArqS31,"S31"})                   
                                      
//NF de Venda a Empresa Comercial Exportadora
AADD(aStruS32,{"CNPJDEC","C",014,0})
AADD(aStruS32,{"CNPJSUC","C",014,0})
AADD(aStruS32,{"CHVNFE","C",044,0})
AADD(aStruS32,{"CNPJEMI","C",014,0})
AADD(aStruS32,{"SERIE"	,"C",003,0})
AADD(aStruS32,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS32,{"ANOMES","C",004,0})
AADD(aStruS32,{"CNPJECE","C",014,0})
AADD(aStruS32,{"VLTOTAL","N",014,2})
AADD(aStruS32,{"BSCALC"	,"N",014,2})
cArqS32	:=	CriaTrab(aStruS32)
dbUseArea(.T.,__LocalDriver,cArqS32,"S32")
IndRegua("S32",cArqS32,"CNPJEMI+NFISCAL+SERIE") 
aAdd(aTRBs,{cArqS32,"S32"})

//Declaração de Exportação da ECE
AADD(aStruS33,{"CNPJDEC","C",014,0})
AADD(aStruS33,{"CNPJSUC","C",014,0})
AADD(aStruS33,{"CHVNFE","C",044,0})
AADD(aStruS33,{"CNPJEMI","C",014,0})
AADD(aStruS33,{"SERIE"	,"C",003,0})
AADD(aStruS33,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS33,{"ANOMES","C",004,0})
AADD(aStruS33,{"REGEXP","C",012,0})
AADD(aStruS33,{"DECEXP","C",011,0})
cArqS33	:=	CriaTrab(aStruS33)
dbUseArea(.T.,__LocalDriver,cArqS33,"S33")
IndRegua("S33",cArqS33,"CNPJEMI+NFISCAL+SERIE+DECEXP") 
aAdd(aTRBs,{cArqS33,"S33"})

//Declaração Simplificada de Exportação da ECE   
AADD(aStruS34,{"CNPJDEC","C",014,0})
AADD(aStruS34,{"CNPJSUC","C",014,0})
AADD(aStruS34,{"CHVNFE","C",044,0})
AADD(aStruS34,{"CNPJEMI","C",014,0})
AADD(aStruS34,{"SERIE"	,"C",003,0})
AADD(aStruS34,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS34,{"ANOMES","C",004,0})
AADD(aStruS34,{"RESERVA","C",012,0})
AADD(aStruS34,{"DECSEXP","C",011,0})
cArqS34	:=	CriaTrab(aStruS34)
dbUseArea(.T.,__LocalDriver,cArqS34,"S34")
IndRegua("S34",cArqS34,"CNPJEMI+NFISCAL+SERIE") 
aAdd(aTRBs,{cArqS34,"S34"})       


//Declaração Única de Exportação - DUE   
AADD(aStruS39,{"CNPJDEC","C",014,0})
AADD(aStruS39,{"CNPJSUC","C",014,0})
AADD(aStruS39,{"CHVNFE","C",044,0})
AADD(aStruS39,{"CNPJEMI","C",014,0})
AADD(aStruS39,{"SERIE"	,"C",003,0})
AADD(aStruS39,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS39,{"ANOMES","C",004,0})
AADD(aStruS39,{"RESERVA","C",012,0})
AADD(aStruS39,{"DECEXP","C",014,0})
cArqS39	:=	CriaTrab(aStruS39)
dbUseArea(.T.,__LocalDriver,cArqS39,"S39")
IndRegua("S39",cArqS39,"CNPJEMI+NFISCAL+SERIE+DECEXP") 
aAdd(aTRBs,{cArqS39,"S39"})      

//Declaração Única de Exportação da ECE - DU-E/ECE 
AADD(aStruS40,{"CNPJDEC","C",014,0})
AADD(aStruS40,{"CNPJSUC","C",014,0})
AADD(aStruS40,{"CHVNFE","C",044,0})
AADD(aStruS40,{"CNPJEMI","C",014,0})
AADD(aStruS40,{"SERIE"	,"C",003,0})
AADD(aStruS40,{"NFISCAL","C",TamSX3("FT_NFISCAL")[1],0})
AADD(aStruS40,{"ANOMES","C",004,0})
AADD(aStruS40,{"RESERVA","C",012,0})
AADD(aStruS40,{"DECEXP","C",014,0})
cArqS40	:=	CriaTrab(aStruS40)
dbUseArea(.T.,__LocalDriver,cArqS40,"S40")
IndRegua("S40",cArqS40,"CNPJEMI+NFISCAL+SERIE") 
aAdd(aTRBs,{cArqS40,"S40"})   

Return(aTRBs)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao   ³PerdReiDel ºAutor  ³ Cecilia Carvalho   º Data ³ 21/05/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.    ³Apaga os arquivos temporarios criados para a rotina.         º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso      ³PER/DCOMP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PerdReiDel(aDelArqs)
Local aAreaDel	:= GetArea()
Local nI 		:= 0

For nI:= 1 To Len(aDelArqs)
	If File(aDelArqs[ni,1]+GetDBExtension())
		dbSelectArea(aDelArqs[ni,2])
		dbCloseArea()
		Ferase(aDelArqs[ni,1]+GetDBExtension())
		Ferase(aDelArqs[ni,1]+OrdBagExt())
	Endif	
Next
RestArea(aAreaDel)
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetorData ³ Autor ³ Cecilia Carvalho      ³ Data ³ 24.05.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna data no formato DDMMAAAAA                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function RetorData(cData)
Local cDtRet := ""      
                   
cData := Dtos(cData)
cDtRet := Substr(cData,7,2)+Substr(cData,5,2)+Substr(cData,1,4)                     
Return (cDtRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GeraTmpECC³ Autor ³ Mauro A. Gonçalves    ³ Data ³ 16.09.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera a tabela temporaria dos registros S30, S31, S33 e S34  ³±±
±±³			 ³de operações realizadas no SIGAEEC                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function GeraTmpEEC(cAliasSFT,cChave,cTipReg)
Local cNroRE		:=	""
Local cNroDE		:=	""
Local cNroDSE		:=	""
Local cNroDUE		:=  ""
Local cSelect		:=	""
Local cFrom		:=	""
Local cWhere		:=	""
Local cAliasEEC	:=	""
Local nPos			:= 0
Local cNF			:=	(cAliasSFT)->(FT_NFISCAL)
Local cSer			:=	(cAliasSFT)->(FT_SERIE)
Local cCli			:=	(cAliasSFT)->(FT_CLIEFOR)
Local cLoj			:=	(cAliasSFT)->(FT_LOJA)
Local cItem		:=	(cAliasSFT)->(FT_ITEM)
Local cCfop		:=	(cAliasSFT)->(FT_CFOP)
Local cCnpjEmi	:= ""
Local cAnoMes		:= ""
Local cChvNFE   	:= ""
Local cSerNF		:= ""
Local cExpDir		:= "7101/7105/7106/7127/7251/7301/7358/7551/7651/7654/7667"

#IFDEF TOP
    If (TcSrvType ()<>"AS/400")
    	cAliasEEC	:=	GetNextAlias()    	
    	
    	cSelect	:= "EXL.EXL_DSE, EE9.EE9_RE, EE9.EE9_NRSD" 
    
    	IF EEC->(FieldPos("EEC_NORDUE")) > 0
    		cSelect	+= "EEC.EEC_NORDUE"
    	Endif
		
		cSelect	:= "%" + cSelect + "%"
		
		cFrom		:=	"%"+RetSqlName("SD2")+" SD2 " 
		cFrom		+=	" JOIN "+RetSqlName("EE7")+" EE7 ON EE7.EE7_FILIAL='"+xFilial("EE7")+"' AND EE7.EE7_PEDFAT=SD2.D2_PEDIDO AND EE7.D_E_L_E_T_=' '"
		cFrom		+=	" JOIN "+RetSqlName("EE9")+" EE9 ON EE9.EE9_FILIAL='"+xFilial("EE9")+"' AND EE9.EE9_PREEMB=SD2.D2_PREEMB AND EE9.EE9_NF=SD2.D2_DOC AND EE9.EE9_SERIE=SD2.D2_SERIE AND EE9.D_E_L_E_T_=' '"
		cFrom		+=	" JOIN "+RetSqlName("EE8")+" EE8 ON EE8.EE8_FILIAL='"+xFilial("EE8")+"' AND EE8.EE8_PEDIDO=EE9.EE9_PEDIDO AND EE8.EE8_SEQUEN=EE9.EE9_SEQUEN AND EE8.EE8_FATIT=SD2.D2_ITEMPV AND EE8.D_E_L_E_T_=' '"
		cFrom		+=	" JOIN "+RetSqlName("EXL")+" EXL ON EXL.EXL_FILIAL='"+xFilial("EXL")+"' AND EXL.EXL_PREEMB=SD2.D2_PREEMB AND EXL.D_E_L_E_T_=' '"
		cFrom		+=	" JOIN "+RetSqlName("EEC")+" EEC ON EEC.EEC_FILIAL='"+xFilial("EEC")+"' AND EEC.EEC_PREEMB=SD2.D2_PREEMB AND EEC.D_E_L_E_T_=' '%"
		cWhere	:=	"%SD2.D2_FILIAL='"+xFilial("SD2")+"' AND "
		cWhere	+=	"SD2.D2_DOC='"+cNF+"' AND "
		cWhere	+=	"SD2.D2_SERIE='"+cSer+"' AND "
		cWhere	+=	"SD2.D2_CLIENTE='"+cCli+"' AND "
		cWhere	+=	"SD2.D2_LOJA='"+cLoj+"' AND "
		cWhere	+=	"SD2.D2_ITEM='"+cItem+"' AND "
		cWhere	+=	"SD2.D_E_L_E_T_=''%"  

		
		BeginSql Alias cAliasEEC			
			SELECT 
				%Exp:cSelect%			
			FROM 
				%Exp:cFrom%			
			WHERE 
				%Exp:cWhere%
		EndSql
	Else
#ENDIF
	Return .T.
#IFDEF TOP
	Endif
#ENDIF

If !(cAliasEEC)->(Eof())
	cAnoMes	:= Substr(StrZero(Year((cAliasSFT)->FT_EMISSAO),4),3,2) + StrZero(Month((cAliasSFT)->FT_EMISSAO),2)
	cChvNFE 	:= Replicate("0",44-Len(AllTrim((cAliasSFT)->FT_CHVNFE)))+AllTrim((cAliasSFT)->FT_CHVNFE)
	cSerNF		:= Replicate("0",3-Len(AllTrim((cAliasSFT)->FT_SERIE)))+AllTrim((cAliasSFT)->FT_SERIE)
	cCnpjEmi	:= PerdReiCNPJ((cAliasSFT)->FT_FILIAL)
	cNroRE		:= (cAliasEEC)->EE9_RE 		//Registro de Exportacao
	cNroDE		:= (cAliasEEC)->EE9_NRSD 	//Declaracao de Exportacao
	
	If (cAliasEEC)->(FieldPos("EEC_NORDUE")) > 0
		cNroDUE := (cAliasEEC)->EEC_NORDUE  //Declaração Única de Exportação
	Endif
	
	If (nPos := AT("/",cNroDE)) > 0
		cNroDE := Left(Alltrim(Substr(cNroDE,1,nPos-1)+Substr(cNroDE,nPos+1,Len(cNroDE))),11)
	Endif
	
	cNroDSE := Left(Alltrim((cAliasEEC)->EXL_DSE),11)		//Declaracao simplificada de Exportacao
	//Grava temporaria
	If cTipReg=="30" //gravação do S30-declaração de exportação
		If !Empty(cNroRE)
			If !S30->(MsSeek(cChave+Alltrim((cAliasEEC)->EE9_NRSD)+Alltrim((cAliasEEC)->EE9_RE)))
				RecLock("S30",.T.)
				S30->CNPJDEC	:= MV_PAR01
				S30->CNPJSUC	:= MV_PAR02
				S30->CHVNFE	:= cChvNFE
				S30->CNPJEMI	:= cCnpjEmi
				S30->SERIE		:= cSerNF
				S30->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S30->ANOMES	:= cAnoMes
				S30->REGEXP	:= Strzero(Val(cNroRE),12)
				S30->DECEXP	:= Strzero(Val(cNroDE),11)
				MsUnlock()
			EndIf  
		EndIf  
		If !Empty(cNroDSE) //gravação do S31-declaração simplificada de exportação
			If !S31->(MsSeek(cChave))
				RecLock("S31",.T.)
				S31->CNPJDEC	:= MV_PAR01
				S31->CNPJSUC	:= MV_PAR02
				S31->CHVNFE	:= cChvNFE
				S31->CNPJEMI	:= cCnpjEmi
				S31->SERIE		:= cSerNF
				S31->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S31->ANOMES	:= cAnoMes
				S31->RESERVA	:= Space(12)
				S31->DECSEXP	:= Strzero(Val(cNroDSE),11)
				MsUnlock()
			EndIf
		EndIf
	ElseIf cTipReg=="33"	//gravação do S33-declaração de exportação
		If !Empty(cNroRE)
			If !S33->(MsSeek(cChave))
				RecLock("S33",.T.)
				S33->CNPJDEC	:= MV_PAR01
				S33->CNPJSUC	:= MV_PAR02
				S33->CHVNFE	:= cChvNFE
				S33->CNPJEMI	:= cCnpjEmi
				S33->SERIE		:= cSerNF
				S33->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S33->ANOMES	:= cAnoMes
				S33->REGEXP	:= Strzero(Val(cNroRE),12)
				S33->DECEXP	:= Strzero(Val(cNroDE),11)
				MsUnlock()
			EndIf
		EndIf
		If !Empty(cNroDSE) //gravação do S34-declaração simplificada de exportação						
			If !S34->(MsSeek(cChave))
				RecLock("S34",.T.)
				S34->CNPJDEC	:= MV_PAR01
				S34->CNPJSUC	:= MV_PAR02
				S34->CHVNFE	:= cChvNFE
				S34->CNPJEMI  := cCnpjEmi
				S34->SERIE		:= cSerNF
				S34->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S34->ANOMES	:= cAnoMes
				S34->RESERVA	:= Space(12)
				S34->DECSEXP	:= Strzero(Val(cNroDSE),11)
				MsUnlock()
			EndIf
		EndIf
	EndIf	
	
	If cTipReg=="32" //Ficha Notas Fiscais de Venda a Empresa Comercial Exportadora	
			If !S32->(MsSeek(cChave))
				RecLock("S32",.T.)
				S32->CNPJDEC	:= MV_PAR01
				S32->CNPJSUC	:= MV_PAR02
				S32->CHVNFE	:= cChvNFE
				S32->CNPJEMI	:= cCnpjEmi
				S32->SERIE		:= cSerNF
				S32->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S32->ANOMES	:= cAnoMes
				S32->CNPJECE	:= SA1->A1_CGC
				S32->BSCALC	:= (cAliasSFT)->FT_BSREIN
				If SF2->(MsSeek(xFilial("SF2")+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+(cAliasSFT)->FT_NFISCAL+(cAliasSFT)->FT_SERIE))
			   		S32->VLTOTAL	:= SF2->F2_VALBRUT
				EndIf
			Else
				RecLock("S32",.F.)
				S32->BSCALC		:= (cAliasSFT)->FT_BSREIN
			EndIf
				MsUnlock()
	EndIf
		
	If cTipReg=="39" //gravação do S39 - Declaração Única de Exportação - DUE
		If !Empty(cNroDUE)
			If !S39->(MsSeek(cChave)) .And. cCfop $cExpDir
				RecLock("S39",.T.)
				S39->CNPJDEC	:= MV_PAR01
				S39->CNPJSUC	:= MV_PAR02
				S39->CHVNFE	:= cChvNFE
				S39->CNPJEMI 	:= cCnpjEmi
				S39->SERIE		:= cSerNF
				S39->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S39->ANOMES	:= cAnoMes
				S39->RESERVA	:= Space(12)
				S39->DECEXP	:= cNroDUE
				MsUnlock()
			EndIF
		EndIf
	Elseif cTipReg=="40" //gravação do S40 - Declaração Única de Exportação da ECE - DU-E/ECE	
		If !Empty(cNroDUE)
			If !S40->(MsSeek(cChave))
				RecLock("S40",.T.)
				S40->CNPJDEC	:= MV_PAR01
				S40->CNPJSUC	:= MV_PAR02
				S40->CHVNFE	:= cChvNFE
				S40->CNPJEMI 	:= cCnpjEmi
				S40->SERIE		:= cSerNF
				S40->NFISCAL	:= Right(Strzero(Val((cAliasSFT)->FT_NFISCAL)),9)
				S40->ANOMES	:= cAnoMes
				S40->RESERVA	:= Space(12)
				S40->DECEXP	:= cNroDUE
				MsUnlock()
			EndIF
		EndIf	
	EndIf	
EndIf	

(cAliasEEC)->(DbCloseArea ())
Return .T.

Static Function PerdReiCNPJ(cxFilial)

Local cCNPJ	 := ""
Local aArea 	 := GetArea()
Local aAreaSM0:= SM0->(GetArea())

//Posicionando empresa para inicio do processamento
dbSelectArea( "SM0" )
If Alltrim(cxFilial) == ""
	cxFilial := FWCodFil()
EndIF
If MsSeek( cEmpAnt + cxFilial)
	cCNPJ := SM0->M0_CGC
EndIf

RestArea(aAreaSM0)
RestArea(aArea)

Return(cCNPJ)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³NcmNoCon³ Autor ³  Jorge Souza   ³ Data ³ 20.04.2015 ³      ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Permite a criação de mais patrametros utilizando a raiz     ³±±
±±³			   ³MV_NCMNG                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Static Function NcmNoCon()

Local cNcms := ""
Local cPar 	 := "MV_NCMNG"

//Leitura exclusiva 
If SX6->(DbSeek (cFilAnt+cPar)) 
	Do While !SX6->(Eof ()) .And. (cPar$SX6->X6_VAR) .And. (cFilAnt==SX6->X6_FIL) 
		If !Empty(SX6->X6_CONTEUD) 
			cNcms += "/"+AllTrim (SX6->X6_CONTEUD) 
		EndIf 
	SX6->(DbSkip ()) 
	EndDo 
EndIf 

//Leitura Compartilhada 
If SX6->(DbSeek (PadR("",FWGETTAMFILIAL)+cPar)) 
	Do While !SX6->(Eof ()) .And. (cPar$SX6->X6_VAR) .And. Empty(SX6->X6_FIL) 
		If !Empty(SX6->X6_CONTEUD) 
			cNcms += "/"+AllTrim (SX6->X6_CONTEUD) 
		EndIf 
	SX6->(DbSkip ()) 
	EndDo 
EndIf

Return cNcms
