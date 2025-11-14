#INCLUDE "PROTHEUS.CH"

/*
+---------+--------------------------------------------------------------------+
|Função   | WMSXFUNI - Funções WMS Consulta Saldo Integração                   |
+---------+--------------------------------------------------------------------+
|Objetivo | Deverá agrupar todas as funções que serão utilizadas em            |
|         | integrações para fazer consultas de saldo com base na tabela D14.  |
+---------+--------------------------------------------------------------------+
*/

//------------------------------------------------------------------------------
// Permite efetuar a consulta de saldo por endereço no WMS
//------------------------------------------------------------------------------
Function WmsSldD14(cArmazem,cEndereco,cProduto,cNumSerie,cLoteCtl,cNumLote,lBaixaEmp,lProducao)
Local nQuant    := 0
Local oSaldoWMS := WMSDTCEstoqueEndereco():New()

Default lBaixaEmp := .F.
	oSaldoWMS:SetProducao(lProducao)
	nQuant := oSaldoWMS:GetSldWMS(cProduto,cArmazem,cEndereco,cLoteCtl,cNumLote,cNumSerie)
Return nQuant

//------------------------------------------------------------------------------
// Retorna o saldo a classificar original
//------------------------------------------------------------------------------
Function WmsSldD0G(cProduto,cArmazem,cNumSeq,cDocto)
Local nQuant := 0
Local oSaldoADis := WMSDTCSaldoADistribuir():New()

	oSaldoADis:oProdLote:SetProduto(cProduto)
	oSaldoADis:oProdLote:SetArmazem(cArmazem)
	oSaldoADis:SetNumSeq(cNumSeq)
	oSaldoADis:SetDocto(cDocto)
	oSaldoADis:LoadData(1)
	nQuant := oSaldoADis:GetQtdOri()
Return nQuant

//------------------------------------------------------------------------------
// Retorna array com o saldo do unitizador por endereço
//------------------------------------------------------------------------------
Function WmsSldUni(cIdUnit)
Local cQuery    := ""
Local cAliasD14 := ""
Local aSldUni   := {}
Local oEstEnd   := Nil
Local aTamSX3   := TamSx3("D14_QTDEST")

	If !Empty(cIdUnit)
		//Busca saldos por endereço do unitizador
		oEstEnd := WMSDTCEstoqueEndereco():New()
		oEstEnd:ClearData()
		oEstEnd:SetIdUnit(cIdUnit)
		oEstEnd:GetQryComp(@cQuery,.T.,1,0)
		cQuery := ChangeQuery(cQuery)
		cAliasD14 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD14,.F.,.T.)
		TcSetField(cAliasD14,'D14_QTDEST','N',aTamSX3[1],aTamSX3[2])
		TcSetField(cAliasD14,'D14_DTVALD','D')
		While (cAliasD14)->( !Eof() )
			aAdd(aSldUni, { ;
				(cAliasD14)->(FieldGet(1)),;                                             //[1]  Local            D14_LOCAL
				(cAliasD14)->(FieldGet(2)),;                                             //[2]  Endereço         D14_ENDER
				(cAliasD14)->(FieldGet(3)),;                                             //[3]  Lote             D14_LOTECT
				(cAliasD14)->(FieldGet(4)),;                                             //[4]  Sub-lote         D14_NUMLOT
				(cAliasD14)->(FieldGet(5)),;                                             //[5]  Número de Série  D14_NUMSER
				Int((cAliasD14)->(FieldGet(6))),;                                        //[6]  Quantidade       D14_QTDEST
				ConvUm((cAliasD14)->(FieldGet(9)),Int((cAliasD14)->(FieldGet(6))),0,2),; //[7]  Seg. Un medida   D14_QTDES2
				(cAliasD14)->(FieldGet(7)),;                                             //[8]  Data de Validade D14_DTVALD
				(cAliasD14)->(FieldGet(8)),;                                             //[9]  Produto origem   D14_PRDORI
				(cAliasD14)->(FieldGet(9))})                                             //[10] Produto          D14_PRODUT
			(cAliasD14)->(dbSkip())
		EndDo
		(cAliasD14)->(dbCloseArea())
	EndIf
Return aSldUni

//------------------------------------------------------------------------------
// Utilizado na rotina de Consulta de Lote x Endereço (MATC070)
//------------------------------------------------------------------------------
Function MATC070WMS(lEnd)
Local cChave    := ""
Local cDescri   := ""
Local cChaveB8  := ""
Local cLocal    := ""
Local cProduto  := ""
Local cLoteCtl  := ""
Local cNumLote  := ""
Local cLocaliz  := CriaVar("BF_LOCALIZ" )
Local cNumSeri  := CriaVar("BF_NUMSERIE")
Local dDtValid  := CtoD("  /  /  ")
Local lEmpPrev  := If(SuperGetMV("MV_QTDPREV")== "S",.T.,.F.)
Local nSaldo    := 0
Local nEmpenho  := 0
Local nScan     := 0
Local nSaldo2   := 0
Local nEmpenh2  := 0
Local lLotUni   := SuperGetMV('MV_LOTEUNI', .F., .F.)
Local lConsPrev := (SuperGetMV("MV_QTDPREV",.F.,"N")=="S")
Local cQuery    := ""
Local cAliasD14 := ""
Local cAliasD11 := ""
Local cAliasD0V := ""
Local nRegD14   := 0
Local lPrdPai   := WmsPrdPai(SB1->B1_COD)
Local nLenTrbp  := 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega o grupo de perguntas MTC070                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("MTC070",.F.)

	cChave := xFilial("SB8") + SB1->B1_COD
	SB8->(DbSetOrder(3))
	SB8->(DbSeek(cChave))
	ProcRegua(SB8->(LastRec()))
	While !SB8->(Eof()) .And. cChave == SB8->B8_FILIAL+SB8->B8_PRODUTO
		IncProc()

		If mv_par01 == 2 .And. SB8SALDO(,,,,,lEmpPrev,,,.T.) == 0
			SB8->(dbSkip())
			Loop
		EndIf

		cChaveB8 := xFilial("SB8")+SB8->B8_PRODUTO+SB8->B8_LOCAL+SB8->B8_LOTECTL+Iif(lLotUni,SB8->B8_NUMLOTE,"")
		nSaldo   := nEmpenho := nSaldo2 := nEmpenh2 := 0
		cLocal   := SB8->B8_LOCAL
		cProduto := SB8->B8_PRODUTO
		cLoteCtl := SB8->B8_LOTECTL
		cNumLote := SB8->B8_NUMLOTE
		dDtValid := SB8->B8_DTVALID

		While !SB8->(Eof()) .And. cChaveB8 == SB8->B8_FILIAL+SB8->B8_PRODUTO+SB8->B8_LOCAL+SB8->B8_LOTECTL+Iif(lLotUni,SB8->B8_NUMLOTE,"")
			nSaldo   += SB8SALDO(,,,,,lEmpPrev,,,.T.)
			nEmpenho += SB8SALDO(.T.,,,,,lEmpPrev,,,.T.)
			nSaldo2  += SB8SALDO(,,,.T.,,lEmpPrev,,,.T.)
			nEmpenh2 += SB8SALDO(.T.,,,.T.,,lEmpPrev,,,.T.)
			SB8->(dbSkip())
		EndDo

		If mv_par01 == 1 .And. nSaldo == 0
			aAdd(aTrbp,{})
			nLenTrbp := Len(aTrbp)
			aAdd(aTrbp[nLenTrbp],cLocal)
			aAdd(aTrbp[nLenTrbp],cLoteCtl)
			aAdd(aTrbp[nLenTrbp],Iif(lLotUni,cNumLote,""))
			aAdd(aTrbp[nLenTrbp],dDtValid)
			If lPrdPai
				aAdd(aTrbp[nLenTrbp],"")
			EndIf
			aAdd(aTrbp[nLenTrbp],cLocaliz)
			aAdd(aTrbp[nLenTrbp],cNumSeri)
			aAdd(aTrbp[nLenTrbp],nSaldo)
			aAdd(aTrbp[nLenTrbp],nSaldo  - nEmpenho)
			aAdd(aTrbp[nLenTrbp],nSaldo2)
			aAdd(aTrbp[nLenTrbp],nSaldo2 - nEmpenh2)
			Loop
		EndIf

		cQuery := "SELECT D14_LOCAL,"
		cQuery +=       " D14_PRDORI,"
		cQuery +=       " D14_PRODUT,"
		cQuery +=       " D14_LOTECT,"
		cQuery +=       " D14_NUMLOT,"
		cQuery +=       " D14_DTVALD,"
		cQuery +=       " D14_ENDER,"
		cQuery +=       " D14_NUMSER,"
		cQuery +=       " D14_QTDEST,"
		cQuery +=       " D14_QTDES2,"
		cQuery +=       " D14_QTDEMP,"
		cQuery +=       " D14_QTDEM2,"
		cQuery +=       " D14_QTDBLQ,"
		cQuery +=       " D14_QTDBL2,"
		cQuery +=       " CASE WHEN D11_QTMULT IS NULL THEN 1 ELSE D11_QTMULT END D11_QTMULT"
		cQuery +=  " FROM "+RetSqlName("D14")+" D14"
		cQuery +=  " LEFT JOIN "+RetSqlName("D11")+" D11"
		cQuery +=    " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=   " AND D11.D11_PRDORI = D14.D14_PRDORI"
		cQuery +=   " AND D11.D11_PRDCMP = D14.D14_PRODUT"
		cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
		cQuery += " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
		cQuery +=   " AND D14.D14_LOCAL  = '"+cLocal+"'"
		cQuery +=   " AND D14.D14_PRDORI = '"+cProduto+"'"
		cQuery +=   " AND D14.D14_LOTECT = '"+cLoteCtl+"'"
		If lLotUni
			cQuery += " AND D14.D14_NUMLOT = '"+cNumLote+"'"
		EndIf
		If mv_par02 == 2
			If lConsPrev .Or. lEmpPrev
				cQuery += " AND (D14.D14_QTDEST-D14.D14_QTDEMP) > 0"
			Else
				cQuery += " AND D14.D14_QTDEST > 0"
			EndIf
		EndIf
		cQuery += " AND D14.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD14 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD14,.F.,.T.)
		TcSetField(cAliasD14,'D14_DTVALD','D')

		(cAliasD14)->(dbEval({|| nRegD14++}))
		(cAliasD14)->(DbGoTop())
		ProcRegua(nRegD14)

		While !(cAliasD14)->(Eof())

			IncProc()

			nPosLote := aScan( aTrbp, {|x| x[1]+x[2]+x[3]+DtoS(x[4])+x[5]+x[6] == (cAliasD14)->D14_LOCAL+(cAliasD14)->D14_LOTECT+(cAliasD14)->D14_NUMLOT+DtoS(dDtValid)+(cAliasD14)->D14_ENDER+(cAliasD14)->D14_NUMSER})

			If nPosLote == 0
				aAdd(aTrbp,{})
				nLenTrbp := Len(aTrbp)
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_LOCAL )
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_LOTECT)
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_NUMLOT)
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_DTVALD)
				If lPrdPai
					aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_PRODUT)
				EndIf
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_ENDER )
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_NUMSER)
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_QTDEST)
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_QTDEST - ((cAliasD14)->D14_QTDEMP+(cAliasD14)->D14_QTDBLQ))
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_QTDES2)
				aAdd(aTrbp[nLenTrbp],(cAliasD14)->D14_QTDES2 - ((cAliasD14)->D14_QTDEM2+(cAliasD14)->D14_QTDBL2))

				aQuant[ 1 ] += (cAliasD14)->D14_QTDEST/(cAliasD14)->D11_QTMULT
				aQuant[ 2 ] += ((cAliasD14)->D14_QTDEMP+(cAliasD14)->D14_QTDBLQ)/(cAliasD14)->D11_QTMULT

				cQuery := "SELECT D0U_DOCTO,"
				cQuery +=       " D0U_MOTIVO,"
				cQuery +=       " D0U_OBSERV,"
				cQuery +=       " D0V_PRODUT,"
				cQuery +=       " D0V_LOTECT,"
				cQuery +=       " D0V_NUMLOT,"
				cQuery +=       " D0V_LOCAL,"
				cQuery +=       " D0V_ENDER,"
				cQuery +=       " D0V_QTDBLQ"
				cQuery +=  " FROM "+RetSqlName("D0V")+" D0V"
				cQuery += " INNER JOIN "+RetSqlName("D0U")+" D0U"
				cQuery +=    " ON D0U.D0U_FILIAL = '"+xFilial("D0U")+"'"
				cQuery +=   " AND D0U.D0U_IDBLOQ = D0V.D0V_IDBLOQ"
				cQuery +=   " AND D0U.D_E_L_E_T_ = ' '"
				cQuery += " WHERE D0V.D0V_FILIAL = '"+xFilial("D0V")+"'"
				cQuery +=   " AND D0V.D0V_PRDORI = '"+(cAliasD14)->D14_PRDORI+"'"
				cQuery +=   " AND D0V.D0V_PRODUT = '"+(cAliasD14)->D14_PRODUT+"'"
				cQuery +=   " AND D0V.D0V_LOTECT = '"+(cAliasD14)->D14_LOTECT+"'"
				cQuery +=   " AND D0V.D0V_NUMLOT = '"+(cAliasD14)->D14_NUMLOT+"'"
				cQuery +=   " AND D0V.D0V_LOCAL  = '"+(cAliasD14)->D14_LOCAL+"'"
				cQuery +=   " AND D0V.D0V_ENDER  = '"+(cAliasD14)->D14_ENDER+"'"
				cQuery +=   " AND D0V.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasD0V := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0V,.F.,.T.)
				While !(cAliasD0V)->(Eof())
					// Busca a descrição do motivo do bloqueio
					cDescri := Tabela("E1",(cAliasD0V)->D0U_MOTIVO)
					// Adiciona as informações do produto/lote no array de bloqueio
					aAdd(aBloqueio,{(cAliasD0V)->D0V_LOTECT,;
										 (cAliasD0V)->D0V_NUMLOT,;
										 (cAliasD0V)->D0U_DOCTO,;
										 (cAliasD0V)->D0U_MOTIVO,;
										 cDescri,;
										 (cAliasD0V)->D0U_OBSERV,;
										 Transform((cAliasD0V)->D0V_QTDBLQ,cPictQtd14),;
										 (cAliasD0V)->D0V_LOCAL,;
										 (cAliasD0V)->D0V_ENDER,;
										 (cAliasD14)->D14_NUMSER})
					// Agrupa os bloqueios com o mesmo motivo para o caso do usuário selecionar a impressão de relatório
					nScan := aScan( aTrbT, { |x| x[ 1 ] == (cAliasD0V)->D0U_MOTIVO } )
					If nScan > 0
						aTrbT[ nScan, 3 ] += (cAliasD0V)->D0V_QTDBLQ
					Else
						AAdd( aTrbT, { (cAliasD0V)->D0U_MOTIVO, AllTrim(cDescri), (cAliasD0V)->D0V_QTDBLQ } )
					EndIf
					nTotBloq += (cAliasD0V)->D0V_QTDBLQ
					(cAliasD0V)->(DbSkip())
				EndDo
				(cAliasD0V)->(DbCloseArea())
			Else
				If lPrdPai
					aTrbp[nPosLote, 8] += (cAliasD14)->D14_QTDEST
					aTrbp[nPosLote, 9] += (cAliasD14)->D14_QTDEST - ((cAliasD14)->D14_QTDEMP+(cAliasD14)->D14_QTDBLQ)
					aTrbp[nPosLote,10] += (cAliasD14)->D14_QTDES2
					aTrbp[nPosLote,11] += (cAliasD14)->D14_QTDES2 - ((cAliasD14)->D14_QTDEM2+(cAliasD14)->D14_QTDBL2)
				Else
					aTrbp[nPosLote, 7] += (cAliasD14)->D14_QTDEST
					aTrbp[nPosLote, 8] += (cAliasD14)->D14_QTDEST - ((cAliasD14)->D14_QTDEMP+(cAliasD14)->D14_QTDBLQ)
					aTrbp[nPosLote, 9] += (cAliasD14)->D14_QTDES2
					aTrbp[nPosLote,10] += (cAliasD14)->D14_QTDES2 - ((cAliasD14)->D14_QTDEM2+(cAliasD14)->D14_QTDBL2)
				EndIf

				aQuant[ 1 ] += (cAliasD14)->D14_QTDEST/(cAliasD14)->D11_QTMULT
				aQuant[ 2 ] += ((cAliasD14)->D14_QTDEMP+(cAliasD14)->D14_QTDBLQ)/(cAliasD14)->D11_QTMULT
			EndIf
			(cAliasD14)->(DbSkip())
		EndDo
		(cAliasD14)->(DbCloseArea())
	EndDo

	If lPrdPai
		cQuery := "SELECT COUNT(*) D11_QUANT"
		cQuery +=  " FROM " + RetSqlName("D11")
		cQuery += " WHERE D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=   " AND D11_PRDORI = '"+SB1->B1_COD+"'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD11 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD11,.F.,.T.)
		If !(cAliasD11)->(Eof())
			aQuant[1] := aQuant[1] / (cAliasD11)->D11_QUANT
			aQuant[2] := aQuant[2] / (cAliasD11)->D11_QUANT
		EndIf
		(cAliasD11)->(DbCloseArea())
	EndIf

	aTotal := aClone(aQuant)

Return aQuant
//----------------------------------------
/*/{Protheus.doc} WmsUniEnd
Busca outros endereços que contenham o unitizador,
utilizado para gerar contagem de inventário zerada
@author Amanda Rosa Vieira
@since 10/11/2017
@version 1.0
@param cArmazem,cEndereco (endereço a ser desconsiderado na query)
/*/
//----------------------------------------
Function WmsUniEnd(cArmazem,cEndereco,cIdUnit)
Local cQuery    := ""
Local cAliasD14 := ""
Local aSldUni   := {}
	cQuery := " SELECT D14.D14_LOCAL,"
	cQuery +=        " D14.D14_ENDER,"
	cQuery +=        " D14.D14_LOTECT,"
	cQuery +=        " D14.D14_NUMLOT,"
	cQuery +=        " D14.D14_NUMSER,"
	cQuery +=        " D14.D14_DTVALD,"
	cQuery +=        " D14.D14_PRDORI,"
	cQuery +=        " D14.D14_PRODUT,"
	cQuery +=        " D14.D14_IDUNIT"
	cQuery +=   " FROM "+RetSqlName("D14")+" D14"
	cQuery +=  " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	If !Empty(cArmazem)
		cQuery += " AND D14.D14_LOCAL = '"+cArmazem+"'"
	EndIf
	If !Empty(cEndereco)
		cQuery += " AND D14.D14_ENDER <> '"+cEndereco+"'"
	EndIf
	cQuery += " AND D14.D14_IDUNIT = '"+cIdUnit+"'"
	cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	cAliasD14 := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD14,.F.,.T.)
	TcSetField(cAliasD14,'D14_DTVALD','D')
	While (cAliasD14)->( !Eof() )
		aAdd(aSldUni, { ;
			(cAliasD14)->D14_LOCAL,; //[1]  Local
			(cAliasD14)->D14_ENDER,; //[2]  Endereço
			(cAliasD14)->D14_LOTECT,;//[3]  Lote
			(cAliasD14)->D14_NUMLOT,;//[4]  Sub-lote
			(cAliasD14)->D14_NUMSER,;//[5]  Número de Série
			0,;                      //[6]  Quantidade
			0,;                      //[7]  Seg. Un medida
			(cAliasD14)->D14_DTVALD,;//[8]  Data de Validade
			(cAliasD14)->D14_PRDORI,;//[9]  Produto origem
			(cAliasD14)->D14_PRODUT,;//[11] Produto
			(cAliasD14)->D14_IDUNIT})//[10] Id Unitizador
		(cAliasD14)->(dbSkip())
	EndDo
	(cAliasD14)->(dbCloseArea())
Return aSldUni