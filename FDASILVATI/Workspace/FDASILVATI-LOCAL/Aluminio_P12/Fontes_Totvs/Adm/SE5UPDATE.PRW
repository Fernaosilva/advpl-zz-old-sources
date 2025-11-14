#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ SE5UpDate³ Autor ³ Claudio D. de Souza   ³ Data ³ 23.07.03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Normaliza SE5, gravando norme do cliente ou fornecedor, em  ³±±
±±³          ³ seus respectivos campos, E5_CLIENTE e E5_FORNECE a partir do|±±
±±³          ³ campo E5_CLIFOR                                             |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SE5UpDate()
Local cFiltro
Local aStru
Local cAlias

DbSelectArea("SE5")
#IFDEF TOP
	aStru := SE5->(DbStruct())
	cFiltro := "SELECT R_E_C_N_O_ RECNO "
	cFiltro += "  FROM "+	RetSqlName("SE5")
	cFiltro += " WHERE E5_CLIFOR <> '"+ Space(Len(E5_CLIFOR))+"'" 
	cFiltro += " AND E5_NUMERO <> '"+ Space(Len(E5_NUMERO))+"'" 
	cFiltro += " AND D_E_L_E_T_ <> '*' "
	cFiltro := ChangeQuery(cFiltro)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSE5", .F., .T.)
	aEval(aStru, {|e| If(e[2] != "C", TCSetField("TRBSE5", e[1], e[2],e[3],e[4]),Nil)})
	cAlias := "TRBSE5"
#ELSE
	cIndex	:= CriaTrab(nil,.f.)
	cFiltro	:= "E5_CLIFOR <> '" + Space(Len(E5_CLIFOR))+"'"
	cFiltro	+= ".and.E5_NUMERO <> '" + Space(Len(E5_NUMERO))+"'"
	IndRegua("SE5",cIndex,IndexKey(1),,cFiltro,"Selecionando Registros...")
	nIndex	:= RetIndex("SE5")
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndex+1)
	cAlias := "SE5"
#ENDIF	
DbGoTop()
UpdSet01(LastRec())
While (cAlias)->(!Eof())
	UpdInc01("Updating SE5",.T.)
	#IFDEF TOP
		//Posiciono no SE5
		SE5->(DBGOTO((cAlias)->RECNO))
	#ENDIF
   //Gravar campos E5_CLIENTE e E5_FORNECE
	If Reclock("SE5",.F.)
		Do Case
		Case E5_TIPO $ MVPAGANT + "/" + MV_CPNEG
			REPLACE E5_FORNECE With E5_CLIFOR	
		Case E5_TIPO $ MVRECANT + "/" + MV_CRNEG
			REPLACE E5_CLIENTE With E5_CLIFOR	
		Case E5_RECPAG = "R" .And. E5_TIPODOC = "ES"
			REPLACE E5_FORNECE With E5_CLIFOR	
		Case E5_RECPAG = "P" .And. E5_TIPODOC = "ES"
			REPLACE E5_CLIENTE With E5_CLIFOR	
		// Movimento a Pagar
		Case E5_RECPAG = "P"	
			REPLACE E5_FORNECE With E5_CLIFOR
		// Movimento a receber	
		Case E5_RECPAG = "R"
			REPLACE E5_CLIENTE With E5_CLIFOR
		EndCase
		MsUnLock()
		If !Empty(E5_CLIENTE)
			dbSelectArea("SE1")
			dbSetorder(1)
			//Caso não encontre o titulo limpo as chaves de relacionamento
			If !dbSeek(xFilial("SE1")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO))
				RecLock("SE5",.F.)
				REPLACE E5_KEY 		With E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO
				REPLACE E5_PREFIXO 	With ""
				REPLACE E5_NUMERO		With ""
				REPLACE E5_PARCELA 	With ""
				REPLACE E5_TIPO		With ""
				MsUnLock()				
			Endif
		ElseIf !Empty(E5_FORNECE)
			dbSelectArea("SE2")
			dbSetorder(1)
			//Caso não encontre o titulo limpo as chaves de relacionamento
			If !dbSeek(xFilial("SE2")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA))
				RecLock("SE5",.F.)
				REPLACE E5_KEY 		With E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA
				REPLACE E5_PREFIXO 	With ""
				REPLACE E5_NUMERO		With ""
				REPLACE E5_PARCELA 	With ""
				REPLACE E5_TIPO		With ""
				MsUnLock()				
			Endif
		Endif
	Endif	
	DbSelectArea(cAlias)
	DbSkip()
EndDo 
#IFNDEF TOP
	dbSelectArea("SE5")
	dbClearFil(NIL)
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

Return .T.
