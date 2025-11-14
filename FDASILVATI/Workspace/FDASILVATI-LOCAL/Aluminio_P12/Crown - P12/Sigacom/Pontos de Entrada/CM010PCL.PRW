#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CM010PCL ³ Autor ³ Felipe Geraldo        ³ Data ³ 02/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada para retornar o preco da tabela             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function CM010PCL()

//Variaveis Locais
Local _cFornec  := PARAMIXB[1]
Local _cLoja    := PARAMIXB[2]
Local _cTabPco  := PARAMIXB[3]
Local _cCodProd := PARAMIXB[4]
Local _cTpComp  := SC1->C1_A_TPCP
Local _cTpTran  := SC1->C1_A_TPTRA
Local _cFilEnt  := SC1->C1_FILENT
Local _cQuery   := ""
Local _cFunName := Alltrim(Funname())
Local _nVlrCota := 0
Local _nPosItTab:= 0
Local _nPosMoeda:= 0
Local _nPosCotac:= 0
Local _nPosCrwCp:= 0
Local _nPosParNu:= 0

//Declaracao de variaveis
SetPrvt("_NRETPRC")

//Se eh a rotina de geracao de cotacao ou de PC
If !Empty(_cTabPco) .AND. ( _cFunName == "MATA130" .OR. _cFunName == "MATA121" )

	//Valida se ja existe o alias
	If Select("TRBAIB") > 0
		TRBAIB->(dbCloseArea())
	EndIf

	//Query para buscar o preco do item da tabela
	_cQuery := " SELECT * "
	_cQuery += " FROM " + RetSqlName("AIB") + " AIB "
	_cQuery += " WHERE AIB_FILIAL = '" + xFilial("AIB") + "' "
	_cQuery += " AND AIB_CODTAB   = '" + _cTabPco  + "' "
	_cQuery += " AND AIB_CODFOR   = '" + _cFornec  + "' "
	_cQuery += " AND AIB_LOJFOR   = '" + _cLoja    + "' "
	_cQuery += " AND AIB_CODPRO   = '" + _cCodProd + "' "
	_cQuery += " AND AIB_A_TPCO   = '" + _cTpComp  + "' "
	_cQuery += " AND AIB_A_TPTR   = '" + _cTpTran  + "' "
	_cQuery += " AND D_E_L_E_T_   = ' ' "
	_cQuery := ChangeQuery(_cQuery)	
	MemoWrite("\SYSTEM\QUERY\CM010PCL.SQL",_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBAIB",.T.,.T.)
	
	//Atualiza os campos da cotacao conforme a tabela de precos
	dbSelectArea("TRBAIB")
	TRBAIB->(dbGoTop())
	If TRBAIB->(!Eof())
		
		//Cotacao da moeda na data
		_nVlrCota := RECMOEDA(dDataBase,TRBAIB->AIB_MOEDA)
		
		If _cFunName == "MATA130" //Se eh rotina de geracao de cotacao
			SC8->C8_A_ITABP := TRBAIB->AIB_ITEM
			SC8->C8_MOEDA   := TRBAIB->AIB_MOEDA
			SC8->C8_COND    := TRBAIB->AIB_A_COND
			SC8->C8_TPFRETE := TRBAIB->AIB_A_TPFR
			SC8->C8_CRWMOED := Alltrim(Str(TRBAIB->AIB_MOEDA))
			SC8->C8_FILENT  := _cFilEnt
			SC8->C8_TXMOEDA := _nVlrCota		
			SC8->C8_CRWCOTA := _nVlrCota
			_nRetPrc := TRBAIB->AIB_PRCCOM
		ElseIf _cFunName == "MATA121" .AND. Inclui //Se eh rotina de geracao de pedido
			_nPosItTab := aScan(aHeader,{|x| Trim(x[2])=="C7_A_ITABP"})
			_nPosMoeda := aScan(aHeader,{|x| Trim(x[2])=="C7_CRWMOED"})
			_nPosCotac := aScan(aHeader,{|x| Trim(x[2])=="C7_CRWCOTA"})
			_nPosTpCom := aScan(aHeader,{|x| Trim(x[2])=="C7_A_TPCP"})
			_nPosTpTra := aScan(aHeader,{|x| Trim(x[2])=="C7_A_TPTRA"})
			_nPosCrwCp := aScan(aHeader,{|x| Trim(x[2])=="C7_CRWCP"})
			_nPosParNu := aScan(aHeader,{|x| Trim(x[2])=="C7_PARNUM"})			 
			aCols[n,_nPosItTab] := TRBAIB->AIB_ITEM
			aCols[n,_nPosMoeda] := IIf(TRBAIB->AIB_MOEDA=1,"R","D")
			aCols[n,_nPosCotac] := _nVlrCota
			aCols[n,_nPosTpCom] := _cTpComp
			aCols[n,_nPosTpTra] := _cTpTran
			aCols[n,_nPosCrwCp] := IIf(SubStr(SC1->C1_PRODUTO,1,1)=="7","C","P")
			aCols[n,_nPosParNu] := SC1->C1_PARNUM
			_nRetPrc := TRBAIB->AIB_PRCCOM		
		EndIf
		
	EndIf
	
	//Fecha o alias temporario
	TRBAIB->(dbCloseArea())
	
EndIf

Return _nRetPrc