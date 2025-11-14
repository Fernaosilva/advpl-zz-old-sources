#Include "Protheus.ch"
#Include "UPDMNTCH.ch"

#define UPDVERSAO 1
//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNT48
Update que atualiza o campo Filial da tabela TT7.

@author Elynton Fellipe Bazzo
@since  15/06/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
User Function UPDMNT48()

	Local cModulo := "MNT" 
	Local bPrepar := {|| }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMNT48FIM()}
	Local bVerEmp := {|| fMNT48EMP()}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)
	
Return
//---------------------------------------------------------------------
/*{Protheus.doc} fMNT48FIM
Função que faz alterações finais no dicionário.

@author Elynton Fellipe Bazzo
@since  15/06/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
Static Function fMNT48FIM()
	
	Local aArea := GetArea()
	Local aAlterados := {}
	Local aLogErro := {}
	Local cQuery
	Local nPos, i, n, y, z, a
	
	//Verifica na tabela STJ 
	//Busca os registros na tabela TT7, para possível ajuste.
	cArqTT7A:= GetNextAlias()
	cQuery := " SELECT DISTINCT(TT7.TT7_SOLICI),STJ.TJ_ORDEM,STJ.TJ_PLANO,COUNT(*) AS REGISTROS FROM " +RetSqlName("STJ")+ " AS STJ "
 	cQuery += " LEFT JOIN "+RetSqlName("TT7")+" TT7 ON TT7.TT7_ORDEM+TT7.TT7_PLANO+TT7.TT7_SOLICI = STJ.TJ_ORDEM+STJ.TJ_PLANO+STJ.TJ_SOLICI "
	cQuery += " WHERE TT7.D_E_L_E_T_ <> '*' AND STJ.D_E_L_E_T_ <> '*' "
	cQuery += " GROUP BY TT7.TT7_SOLICI,STJ.TJ_ORDEM, STJ.TJ_PLANO "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqTT7A,.T.,.T.)
	
	//Verifica os registros pela query da cArqui para atualizar o campo filial da tabela TT7.   
	dbSelectArea(cArqTT7A)
	dbGoTop()
	While !Eof()
		If (cArqTT7A)->REGISTROS == 1
			cQuery1 := " UPDATE " +RetSqlName("TT7")+ " SET TT7_FILIAL = " 
		   cQuery1 += " ( SELECT STJ.TJ_FILIAL FROM " +RetSqlName("STJ")+ " STJ " 
			cQuery1 += " WHERE STJ.TJ_ORDEM = '" + (cArqTT7A)->TJ_ORDEM + "' AND "
			cQuery1 += " STJ.TJ_PLANO = '" + (cArqTT7A)->TJ_PLANO + "' AND "
			cQuery1 += " STJ.TJ_SOLICI = '" + (cArqTT7A)->TT7_SOLICI + "' AND "
			cQuery1 += " STJ.D_E_L_E_T_ <> '*' ) WHERE "
			cQuery1 += " D_E_L_E_T_ <> '*' "
			cQuery1 += " AND TT7_ORDEM = '" + (cArqTT7A)->TJ_ORDEM + "' AND "
			cQuery1 += " TT7_PLANO = '" + (cArqTT7A)->TJ_PLANO + "' AND "
			cQuery1 += " TT7_SOLICI = '" + (cArqTT7A)->TT7_SOLICI + "' "
		  	TcSqlExec(cQuery1) 
		  	aAdd(aAlterados,{(cArqTT7A)->TT7_SOLICI, .T.})
		Else
			aAdd(aAlterados,{(cArqTT7A)->TT7_SOLICI, .F.})
		EndIf
		dbSelectArea(cArqTT7A)
		(cArqTT7A)->(dbSkip())
	End
	(cArqTT7A)->(dbCloseArea())    
	
	//Verifica na tabela STS 
	//Busca os registros na tabela TT7, para possível ajuste.
	cArqTT7B:= GetNextAlias()
	cQuery := " SELECT DISTINCT(TT7.TT7_SOLICI),STS.TS_ORDEM,STS.TS_PLANO,COUNT(*) AS REGISTROS FROM " +RetSqlName("STS")+ " AS STS "
    cQuery += " LEFT JOIN "+RetSqlName("TT7")+" TT7 ON TT7.TT7_ORDEM+TT7.TT7_PLANO+TT7.TT7_SOLICI = STS.TS_ORDEM+STS.TS_PLANO+STS.TS_SOLICI "
	cQuery += " WHERE TT7.D_E_L_E_T_ <> '*' AND STS.D_E_L_E_T_ <> '*' "
	cQuery += " GROUP BY TT7.TT7_SOLICI,STS.TS_ORDEM, STS.TS_PLANO "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cArqTT7B,.T.,.T.)

	//Verifica os registros pela query da cArqui para atualizar o campo filial da tabela TT7.   
	dbSelectArea(cArqTT7B)
	dbGoTop()
	While !Eof()
		If (cArqTT7B)->REGISTROS == 1
			//Query para retornar a Filial da tabela TT7, dos registros encontrados na query acima possíveis de ajustes 
			//e possibilitar posicionar no registro da tabela TT7.   
			cQuery2 := " UPDATE " +RetSqlName("TT7")+ " SET TT7_FILIAL = " 
		   cQuery2 += " ( SELECT STS.TS_FILIAL FROM " +RetSqlName("STS")+ " STS " 
			cQuery2 += " WHERE STS.TS_ORDEM = '" + (cArqTT7B)->TS_ORDEM + "' AND "
			cQuery2 += " STS.TS_PLANO = '" + (cArqTT7B)->TS_PLANO + "' AND "
			cQuery2 += " STS.TS_SOLICI = '" + (cArqTT7B)->TT7_SOLICI + "' AND "
			cQuery2 += " STS.D_E_L_E_T_ <> '*' ) WHERE "
			cQuery2 += " D_E_L_E_T_ <> '*' "
			cQuery2 += " AND TT7_ORDEM = '" + (cArqTT7B)->TS_ORDEM + "' AND "
			cQuery2 += " TT7_PLANO = '" + (cArqTT7B)->TS_PLANO + "' AND "
			cQuery2 += " TT7_SOLICI = '" + (cArqTT7B)->TT7_SOLICI + "' "
		  	TcSqlExec(cQuery2)
		Else
			aAdd(aAlterados,{(cArqTT7B)->TT7_SOLICI, .F.})
		EndIf
		dbSelectArea(cArqTT7B)
		(cArqTT7B)->(dbSkip())
	End
	(cArqTT7B)->(dbCloseArea()) 
	 
	For a := 1 To Len(aAlterados)
		If !aAlterados[a][2]
		  	dbSelectArea("TT7")
			dbSetOrder(1)//TT7_FILIAL+TT7_SOLICI+TT7_ORDEM+TT7_PLANO+TT7_SITUAC
			dbGoTop()
			While !Eof()
		   	If TT7->TT7_SOLICI == aAlterados[a][1]
		   		aAdd(aLogErro,{TT7->TT7_SOLICI,TT7->TT7_ORDEM,TT7->TT7_PLANO,Recno()}) //Adiciona no array aLogErro as incon. encontradas.
		   	EndIf
		   	dbSelectArea("TT7")
		   	("TT7")->(dbSkip())
			End
   	EndIf
   Next a

	nReg := 0
	For z := 1 To Len(aAlterados)
		If aAlterados[z][2] == .T.
			nReg++
		EndIf
	Next z
	
	NGUpdObserv(STR0362+cValtoChar(nReg),.F.)//"Registro(s) ajustado(s)......: "
	If !Empty(aLogErro)
		NGUpdObserv(STR0363+cValtoChar(Len(aLogErro)),.F.)//"Registro(s) inconsistente(s).: "
		NGUpdObserv(STR0364+CRLF,.F.)//"Problema encontrado..........: Não foi possível ajustar a tabela TT7-Solicit.erv. X Ordem de Serv. pois foram encontrados relacionamentos do mesmo registro em várias filiais."
		NGUpdObserv(STR0365+CRLF,.F.)//"Registro (s) Inconsistente (s):"
		NGUpdObserv(STR0366,.F.)//"Solicitação     Ordem       Plano        Recno"
	  	aSort(aLogErro,,,{|x,y| x[4] < y[4]})//Ordena conforme recno.
		For i := 1 To Len(aLogErro)//Imprime inconssistencias.
			NGUpdObserv(cValtoChar(aLogErro[i][1]) + "          " + cValtoChar(aLogErro[i][2]) + "      " + cValtoChar(aLogErro[i][3]) + "       " + cValtoChar(aLogErro[i][4]),.F.) //"Solicitação/Ordem/Plano"
		Next i
	Else
		NGUpdObserv(STR0367+cValtoChar(Len(aLogErro)),.F.)//"Registro(s) inconsistente(s).: "
	EndIf
	
	//Altera o modo de compartilhamento entre as tabelas.
	NgAltConteu("SX2", "TT7", 1, "X2_MODO"	 , FWModeAccess("TQB",3)) //Filial
	NgAltConteu("SX2", "TT7", 1, "X2_MODOUN" , FWModeAccess("TQB",2)) //Unidade
	NgAltConteu("SX2", "TT7", 1, "X2_MODOEMP", FWModeAccess("TQB",1)) //Empresa
	
	RestArea( aArea )
	
Return
//---------------------------------------------------------------------
/*{Protheus.doc} fMNT48EMP
Verifica se as tabelas estão iguais, se sim não precisa executar o Update.

@author Elynton Fellipe Bazzo
@since  15/06/2013
@uso	SIGAMNT
//---------------------------------------------------------------------
*/ 
Static Function fMNT48EMP()
	
	Local  i
	Local  lRet     := .F.
	Local  cModoSTJ := FwModeAccess("STJ",1)+FwModeAccess("STJ",2)+FwModeAccess("STJ",3)
	Local  cModoTQB := FwModeAccess("TQB",1)+FwModeAccess("TQB",2)+FwModeAccess("TQB",3)
	Local  cModoSTS := FwModeAccess("STS",1)+FwModeAccess("STS",2)+FwModeAccess("STS",3)
	Public aTabela  := {}
	
	aTabela := {}	
	aAdd(aTabela,{"TT7",FwModeAccess("TT7",1),FwModeAccess("TT7",2),FwModeAccess("TT7",3)}) 
	aAdd(aTabela,{"TQB",FwModeAccess("TQB",1),FwModeAccess("TQB",2),FwModeAccess("TQB",3)}) 
	
	If AllTrim(GetNewPar("MV_NGMULOS","S")) == "N" 
		NGUpdObserv(STR0370,.F.)//"A empresa não está habilitada para multiplas O.S. (MV_NGMULOS)."
		Return lRet
	EndIf
	
	//Se tiver diferença de compartilhamento entre tabelas.
	If cModoSTJ <> cModoTQB .Or. cModoSTJ <> cModoSTS
   		NGUpdObserv(STR0369)//"Existe um problema de compartilhamento entre as tabelas STJ/STS e TQB. Favor verificar o compartilhamento das tabelas para que sejam iguais."
		lRet := .F.        
	ElseIf cModoSTJ == cModoTQB
	   	For i := 1 To 4
			If aTabela[1][i] == "C"
				If aTabela[1][i] <> aTabela[2][i]
					lRet := .T.
				EndIf
			EndIf
		Next i
		If !lRet
			NGUpdObserv(STR0368,.F.)//"Não há problemas de compartilhamento entre tabelas."
		EndIf   
	Else
		NGUpdObserv(STR0368,.F.)//"Não há problemas de compartilhamento entre tabelas."
		lRet := .F.
	EndIf

Return lRet
