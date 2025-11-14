#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ActLiq	³ Autor ³ Mauricio Pequim Jr.   ³ Data ³ 11.12.03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Normaliza os processos de liquidacao e reliquidacao adequan-³±±
±±³          ³ do os processos as exigencias da nova versão (8.11)         |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ActLiq()
Local aSaveArea	:= GetArea()

If IW_MsgBox("Este Processo visa normalizar os registros de Liquidação para as novas necessidades desta versão. Iniciar processo ?","Atenção","YESNO")
	Processa({|lEnd| ActLiq2()},"Normalizando registros de Liquidação")
	MSGAlert("Processo concluido!")
Endif
RestArea(aSaveArea)
Return .T.



Function ActLiq2()
Local cFiltro
Local cAlias
Local cFilAtu := cFilAnt
Local nRegSM0 := SM0->(Recno())
#IFDEF TOP
	Local aStru
#ENDIF

dbSelectArea("SM0")
SM0->(MsSeek(cEmpAnt))

While !Eof() .and. SM0->M0_CODIGO == cEmpAnt

	cFilAnt := SM0->M0_CODFIL

	DbSelectArea("SE1")
	#IFDEF TOP
		aStru := SE1->(DbStruct())
		cFiltro := "SELECT R_E_C_N_O_ SE1RECNO "
		cFiltro += "  FROM "+	RetSqlName("SE1")
		cFiltro += " WHERE E1_FILIAL = '"+xFilial("SE1")+"'"
		cFiltro += " AND E1_NUMLIQ <> '"+ Space(Len(E1_NUMLIQ))+"'" 
	   cFiltro += " AND E1_BCOCHQ = '"+ Space(Len(E1_BCOCHQ))+"'" 
		cFiltro += " AND D_E_L_E_T_ <> '*' "
		cFiltro := ChangeQuery(cFiltro)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSE1", .F., .T.)
		aEval(aStru, {|e| If(e[2] != "C", TCSetField("TRBSE1", e[1], e[2],e[3],e[4]),Nil)})
		cAlias := "TRBSE1"
	#ELSE
		cIndex	:= CriaTrab(nil,.f.)
		cFiltro  := 'E1_FILIAL=="'+xFilial("SE1")+'".And.'	
		cFiltro	+= "E1_NUMLIQ <> '" + Space(Len(E1_NUMLIQ))+"'.and."
		cFiltro	+= "Empty(E1_BCOCHQ)"
		IndRegua("SE1",cIndex,IndexKey(1),,cFiltro,"Selecionando Registros...")
		nIndex	:= RetIndex("SE1")
		dbSetIndex(cIndex+OrdBagExt())
		dbSetOrder(nIndex+1)
		cAlias := "SE1"
	#ENDIF	
		
	dbSelectArea(cAlias)
	DbGoTop()
 
	While (cAlias)->(!Eof())
 
		#IFDEF TOP
			//Posiciono no SE1
			SE1->(DBGOTO((cAlias)->SE1RECNO))
		#ENDIF
		//Titulo gerador de Liquidacao
		dbSelectArea("SE1")
		If !Empty(E1_NUMLIQ) .and. Empty(E1_BCOCHQ) .and. E1_STATUS != "R"
			If Reclock("SE1",.F.)
				REPLACE E1_NUMLIQ With Space(6)
				MsUnLock()			
			Endif
		EndIf
		DbSelectArea(cAlias)
		DbSkip()
	EndDo 
	#IFNDEF TOP                    
		dbSelectArea("SE1")
		dbClearFil()
		RetIndex( "SE1" )
		If !Empty(cIndex)
			FErase (cIndex+OrdBagExt())
		Endif
		dbSetOrder(1)
	#ELSE
		dbSelectArea("TRBSE1")
		dbCloseArea()
		dbSelectArea("SE1")
		dbSetOrder(1)
	#ENDIF
	If Empty(xFilial("SE1"))
		Exit
	Endif
	SM0->(dbSkip())
Enddo
cFilAnt := cFilAtu
SM0->(dbGoto(nRegSM0))	
Return .T.
