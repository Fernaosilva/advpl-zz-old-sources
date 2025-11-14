#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ActSE5	³ Autor ³ Mauricio Pequim Jr.   ³ Data ³ 27.09.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Normaliza a atualizacao dos dados do SE5 referentes baixas  ³±±
±±³          ³ de adiantamentos.                                           |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ActSE5()
Local aSaveArea	:= GetArea()

If IW_MsgBox("Este Processo visa normalizar os registros de titulos de adiantamento no SE5 não tratados na atualização para a versão 8.11. Iniciar processo ?","Atenção","YESNO")
	Processa({|lEnd| ActSE52()},"Normalizando registros do SE5")
	MSGAlert("Processo concluido!")
Endif
RestArea(aSaveArea)
Return .T.                                     

Function ActSE52()
Local cFiltro
Local cAlias
Local cFilAtu := cFilAnt
Local nRegSM0 := SM0->(Recno())
Local nTam := TamSx3("E5_PREFIXO")[1]+TamSx3("E5_NUMERO")[1]+TamSx3("E5_PARCELA")[1]+1
Local nTam2 := TamSx3("E5_CLIFOR")[1]+TamSx3("E5_LOJA")[1]

#IFDEF TOP
	Local aStru
	Local cSepNeg   := If("|"$MV_CRNEG,"|",",")
	Local cSepRec   := If("|"$MVRECANT,"|",",")
	Local cSepNeg2  := If("|"$MV_CPNEG,"|",",")
	Local cSepPag   := If("|"$MVPAGANT,"|",",")
#ENDIF

dbSelectArea("SM0")
SM0->(MsSeek(cEmpAnt))

While !Eof() .and. SM0->M0_CODIGO == cEmpAnt

	cFilAnt := SM0->M0_CODFIL

	DbSelectArea("SE5")
	#IFDEF TOP
		If	TcSrvType() != "AS/400"		
			aStru := SE5->(DbStruct())
			cFiltro := "SELECT R_E_C_N_O_ SE5RECNO "
			cFiltro += "  FROM "+	RetSqlName("SE5")
			cFiltro += " WHERE E5_FILIAL = '"+xFilial("SE5")+"' AND "
			cFiltro += " (E5_TIPO IN " + FormatIn(MV_CRNEG,cSepNeg)  + " OR "
			cFiltro += " E5_TIPO IN " + FormatIn(MVRECANT,cSepRec)  + " OR "
			cFiltro += " E5_TIPO IN " + FormatIn(MV_CPNEG,cSepNeg2)  + " OR "
			cFiltro += " E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag)  + " OR "
			cFiltro += " E5_KEY <> '"+ Space(Len(E5_KEY))+"')"
			cFiltro += " AND D_E_L_E_T_ <> '*' "
			cFiltro := ChangeQuery(cFiltro)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSE5", .F., .T.)
			aEval(aStru, {|e| If(e[2] != "C", TCSetField("TRBSE5", e[1], e[2],e[3],e[4]),Nil)})
			cAlias := "TRBSE5"
		Else
			cIndex	:= CriaTrab(nil,.f.)
			cFiltro  := 'E5_FILIAL=="'+xFilial("SE5")+'".And.'	
			cFiltro  += '(E5_TIPO $ "'+MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG+'" .or. '
			cFiltro	+= " E5_KEY <> '"+ Space(Len(E5_KEY))+"')"		
			IndRegua("SE5",cIndex,IndexKey(1),,cFiltro,"Selecionando Registros...")
			nIndex	:= RetIndex("SE5")
			dbSetOrder(nIndex+1)
			cAlias := "SE5"
		Endif
	#ELSE
		cIndex	:= CriaTrab(nil,.f.)
		cFiltro  := 'E5_FILIAL=="'+xFilial("SE5")+'".And.'	
		cFiltro  += '(E5_TIPO $ "'+MVRECANT+"/"+MV_CRNEG+"/"+MVPAGANT+"/"+MV_CPNEG+'" .or. '
		cFiltro	+= " E5_KEY <> '"+ Space(Len(E5_KEY))+"')"		
		IndRegua("SE5",cIndex,IndexKey(1),,cFiltro,"Selecionando Registros...")
		nIndex	:= RetIndex("SE5")
		dbSetIndex(cIndex+OrdBagExt())
		dbSetOrder(nIndex+1)
		cAlias := "SE5"
	#ENDIF	
		
	dbSelectArea(cAlias)
	DbGoTop()
 
	While (cAlias)->(!Eof())
 
		#IFDEF TOP
			//Posiciono no SE5
			SE5->(DBGOTO((cAlias)->SE5RECNO))
		#ENDIF
	   //Gravar campos E5_CLIENTE e E5_FORNECE
		If Reclock("SE5",.F.)
			Do Case
				Case E5_TIPO $ MVPAGANT + "/" + MV_CPNEG
					REPLACE E5_FORNECE With E5_CLIFOR
					REPLACE E5_CLIENTE With ""							
				Case E5_TIPO $ MVRECANT + "/" + MV_CRNEG
					REPLACE E5_CLIENTE With E5_CLIFOR	
					REPLACE E5_FORNECE With ""	
				CASE SUBSTR(E5_KEY,nTam,3) $ MVPAGANT + "/" + MV_CPNEG
					REPLACE E5_FORNECE With E5_CLIFOR
					REPLACE E5_CLIENTE With ""							
				Case SUBSTR(E5_KEY,nTam,3) $ MVRECANT + "/" + MV_CRNEG
					REPLACE E5_CLIENTE With E5_CLIFOR	
					REPLACE E5_FORNECE With ""
			EndCase
			MSUNLOCK()
		Endif
		If !Empty(E5_CLIENTE) .AND. SUBSTR(E5_KEY,nTam,3) $ MVRECANT + "/" + MV_CRNEG

			cKEY := SUBSTR(E5_KEY,nTam+3,nTam2)+SUBSTR(E5_KEY,1,nTam+2)
			dbSelectArea("SE1")
			dbSetorder(2)
			//Caso encontre o titulo acerto a chave de relacionamento
			If dbSeek(xFilial("SE1")+cKey)
				RecLock("SE5",.F.)
				REPLACE E5_KEY 		With ""
				REPLACE E5_PREFIXO 	With SE1->E1_PREFIXO
				REPLACE E5_NUMERO		With SE1->E1_NUM
				REPLACE E5_PARCELA 	With SE1->E1_PARCELA
				REPLACE E5_TIPO		With SE1->E1_TIPO
				MsUnLock()				
			Endif
		ElseIf !Empty(E5_FORNECE) .AND. SE5->E5_KEY $ MVPAGANT + "/" + MV_CPNEG
			dbSelectArea("SE2")
			dbSetorder(1)
			//Caso encontre o titulo acerto a chave de relacionamento
			If dbSeek(xFilial("SE2")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA))
				RecLock("SE5",.F.)
				REPLACE E5_KEY 		With ""
				REPLACE E5_PREFIXO 	With SE2->E2_PREFIXO
				REPLACE E5_NUMERO		With SE2->E2_NUM
				REPLACE E5_PARCELA 	With SE2->E2_PARCELA
				REPLACE E5_TIPO		With SE2->E2_TIPO
				MsUnLock()				
			Endif
		Endif
		DbSelectArea(cAlias)
		DbSkip()
	EndDo 
	#IFNDEF TOP                    
		dbSelectArea("SE5")
		dbClearFil()
		RetIndex( "SE5" )
		If !Empty(cIndex)
			FErase (cIndex+OrdBagExt())
		Endif
		dbSetOrder(1)
	#ELSE
		dbSelectArea("TRBSE5")
		dbCloseArea()
		dbSelectArea("SE5")
		dbSetOrder(1)
	#ENDIF
	If Empty(xFilial("SE5"))
		Exit
	Endif
	SM0->(dbSkip())
Enddo
cFilAnt := cFilAtu
SM0->(dbGoto(nRegSM0))	
Return .T.
