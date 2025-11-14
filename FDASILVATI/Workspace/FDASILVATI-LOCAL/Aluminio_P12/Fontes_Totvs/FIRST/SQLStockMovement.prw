#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SQLStockMovement

Retorna select para busca de dados de movimentação de produto consolidado (Kardex)

@param aQuery, array, array com as querystrings passadas

@return character, cláusula SQl

@author thiago.santos
@since 17/10/2016
@version 1.0
/*/
Function SQLStockMovement(aQuery)
Local cSQL := "(SELECT D5_FILIAL, D5_CODPROD, D5_LOCAL, D5_LOTE, D5_DTFABRI, D5_DTVALID, D5_TIPO, D5_QUANT,"
Local lDaily := GetDaily(aQuery)
Local lBatch := GetBatch(aQuery)
Local lUpdates := GetUpdates(aQuery)
Local cMinDate := GetDate(aQuery, 1)
Local cMAxDate := GetDate(aQuery, 2)
Local cCond

If (SMSQLVersion()[1] == "MSSQL" .And. SMSQLVersion()[2] < "2012")
	SMTHROW TYPE "SERVERERROR" ERROR "API incompatível com versão do SQL. Use MSSQL 2012 ou posterior"
EndIf

//SUM Over acumula o valor do campo a medida que linhas são dicionadas no resultset,
//iniciando o acúmulo por chave definida em partition by e na orderm definida em order by.
//Isso pode ser bem custoso para processar se o produto tiver um histórico longo, por isso,
//o campo B9_DATA é usado para que o acúmulo comece apenas a partir do último registro da B9 com data anterior ao da linha atual.
//Os dados deste registro são obtidos via JOIN dentro dos selects mais internos, onde há um union
cSQL += " SD5.B9_QINI + SUM(CASE WHEN D5_TIPO = 2 THEN -D5_QUANT ELSE D5_QUANT END)"
cSQL +=			" over (partition by D5_FILIAL, D5_CODPROD, D5_LOCAL, D5_LOTE, SD5.B9_DATA order by D5_DATA, D5_NUMSEQ, SD5.R_E_C_N_O_) D3_SALDO,"
cSQL += " SUM(ISNULL(B91.B9_QINI,0)) + SUM(CASE WHEN D5_TIPO = 2 THEN -D5_QUANT ELSE D5_QUANT END)"
cSQL += 		" over (partition by D5_FILIAL, D5_CODPROD, D5_LOCAL, MAX(B91.B9_DATA) order by D5_DATA, D5_NUMSEQ, SD5.R_E_C_N_O_) D3_STOT,"
cSQL += " D5_DATA, D5_NUMSEQ," + SmCtrlFields("SD5") + ", B1_DESCRI, A1_NOME, CAST(SD5.R_E_C_N_O_ AS BIGINT) R_E_C_N_O_, '' D_E_L_E_T_ "
cSQL += 	", D5_ORIGEM, D5_DOC, D5_SERIE, D5_PESSOA, D5_ITEM, RECMOV, D5_TES, D5_CFOP, D5_PMOVID, D5_OBSERV, D5_ESTTIPO, B1_CODGRP, BM_DESCRI"
cSQL +=	",SD5.B9_DATA, SD5.B9_QINI"

//----------------------------------------------------------------------------------------------------
If lDaily
	cSQl += ", D5_VALOR, D5_CUSTO, MAX(D5_VALUNI) D5_VALUNI, MAX(D5_CUSUNI) D5_CUSUNI"
	cSQL += ",MAX(D5_INPUT) D5_INPUT,MAX(D5_OUTPUT) D5_OUTPUT FROM ("
	cSQL += "SELECT D5_FILIAL, D5_CODPROD, D5_LOCAL,'1' D5_TIPO"
	If lBatch
		cSQL += ", D5_LOTE, MAX(D5_DTFABRI) D5_DTFABRI, MAX(D5_DTVALID) D5_DTVALID"
	Else
		cSQL += ",'' D5_LOTE,'' D5_DTFABRI,'' D5_DTVALID"
	Endif
	cSQL += ",SUM(CASE WHEN D5_TIPO = 2 THEN -D5_QUANT ELSE D5_QUANT END) D5_QUANT"
	cSQL += ",SUM(CASE WHEN D5_TIPO = 2 THEN 0 ELSE D5_QUANT END) D5_INPUT"
	cSQL += ",SUM(CASE WHEN D5_TIPO = 2 THEN D5_QUANT ELSE 0 END) D5_OUTPUT"
	cSQL += ",D5_DATA, MAX(D5_NUMSEQ) D5_NUMSEQ,"
	cSQL += SmCtrlFields("SD5",,, "MAX") + ",MAX(B1_DESCRI) B1_DESCRI, '' A1_NOME, CAST(MAX(R_E_C_N_O_) AS BIGINT) R_E_C_N_O_"
	cSQL += ",'' D5_ORIGEM, '' D5_DOC, '' D5_SERIE, '' D5_PESSOA, '' D5_ITEM, '' RECMOV, '' D5_TES, '' D5_CFOP, '' D5_PMOVID, '' D5_OBSERV, '' D5_ESTTIPO"
	cSQL +=	",SUM(D5_VALOR) D5_VALOR, SUM(D5_CUSTO) D5_CUSTO"
	cSQL +=	",ROUND(SUM(CASE WHEN D5_QUANT > 0 THEN D5_VALOR/D5_QUANT ELSE 0 END),2) D5_VALUNI, ROUND(SUM(CASE WHEN D5_QUANT > 0 THEN D5_CUSTO/D5_QUANT ELSE 0 END),2) D5_CUSUNI, MAX(B1_CODGRP) B1_CODGRP, MAX(BM_DESCRI) BM_DESCRI"
	cSQL +=	",MAX(B9_DATA) B9_DATA,MAX(B9_QINI) B9_QINI"
Else
	cSQl += ", D5_VALOR, D5_CUSTO, ROUND(CASE WHEN D5_QUANT > 0 THEN D5_VALOR/D5_QUANT ELSE 0 END, 2) D5_VALUNI, ROUND(CASE WHEN D5_QUANT > 0 THEN D5_CUSTO/D5_QUANT ELSE 0 END, 2) D5_CUSUNI"
	cSQL += ",CASE WHEN D5_TIPO = 2 THEN 0 ELSE D5_QUANT END D5_INPUT"
	cSQL += ",CASE WHEN D5_TIPO = 2 THEN D5_QUANT ELSE 0 END D5_OUTPUT"
EndIf

cSQL += " FROM ("
cSQL += "SELECT D5_FILIAL, D5_CODPROD, D5_LOCAL,"
If lBatch
	cSQL += "D5_LOTE,"+ _f("D5_DTFABRI", lDaily) + ","+ _f("D5_DTVALID", lDaily)
Else
	cSQL += _e("D5_LOTE", lDaily) + ","+ _e("D5_DTFABRI", lDaily) + ","+ _e("D5_DTVALID", lDaily)
EndIf

cSQL +=		",D5_TIPO,"
cSQL +=		IIF(lDaily, "SUM(D5_QUANT) D5_QUANT,", "D5_QUANT,")
cSQL += 	" D5_DATA," + _f("D5_NUMSEQ", lDaily) + "," + SmCtrlFields("SD5",,, IIF(lDaily, "MAX",nil)) + "," + _f("D5_MOVID", lDaily, "R_E_C_N_O_")
cSQL += 	"," + _f("D5_ORIGEM", lDaily) + "," + _e("D5_DOC", lDaily) + "," + _e("D5_SERIE", lDaily) + "," + _e("D5_PESSOA", lDaily) + "," + _e("D5_ITEM", lDaily)
cSQL += 	", '' RECMOV," + _e("D5_TES", lDaily) + "," + _e("D5_CFOP", lDaily) + "," + _f("B1_DESCRI", lDaily) + "," + _e("A1_NOME", lDaily) + "," + _e("D5_PMOVID", lDaily) + "," + _e("D5_ESTTIPO", lDaily)
cSQL += 	"," + _s("D5_VALOR", lDaily) + "," + _s("D5_CUSTO", lDaily) + "," + _f("B1_CODGRP", lDaily) + "," + _f("BM_DESCRI", lDaily)
cSQL +=		TotSB9("SD5", "D5_CODPROD", "D5_LOCAL", "D5_DATA", lDaily)
cSQL += 	IIF(lDaily, ",'' D5_OBSERV", ",CASE WHEN D5_ORIGEM = 'InflowInvoiceItem' and D5_PMOVID = '' THEN 'ITEM DE NOTA FISCAL DE ENTRADA'" ;
				+	" WHEN D5_ORIGEM = 'InflowInvoiceItem' and D5_PMOVID != '' THEN 'ESTORNO DE ITEM DE NOTA FISCAL DE ENTRADA'" ;
				+	" WHEN D5_ORIGEM = 'InvoiceItem' and D5_PMOVID = '' THEN 'ITEM DE NOTA FISCAL DE SAÍDA'" ;
				+	" WHEN D5_ORIGEM = 'InvoiceItem' and D5_PMOVID != '' THEN 'ESTORNO DE ITEM DE NOTA FISCAL DE SAÍDA' ELSE '' END D5_OBSERV" ;
				)
cSQL += 	" FROM SD5 INNER JOIN SF4 ON " + SmSubRegFil("SF4",, "SD5")
cSQL += 				" and F4_COD = D5_TES and SD5.D_E_L_E_T_ = '' and F4_ESTOQUE = '1'"
cSQL += " &LEFT_SA1(SD5, D5_PESSOA) &LEFT_SB1(SD5, D5_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
//Monta o join com a SB9 para conseguir a data e a quantidade do último fechamento feito pra cada registro
cSQL += GetSB9("SD5", "D5_CODPROD", "D5_LOCAL", "D5_LOTE", "D5_DATA", cMinDate, cMaxDate, lUpdates, .F.)
cSQL += " WHERE B1_TIPO <= '5'"

cCond := {	{"productId", "D5_CODPROD"} ;
		,	{"productDescription", "B1_DESCRI"} ;
		,	{"warehouseId", "D5_LOCAL"} ;
		,	{"productBatch", "D5_LOTE"} ;
		,	{"manufacturingDate", "D5_DTFABRI"} ;
		,	{"expirationDate", "D5_DTVALID"} ;
}

cCond := SmApiGetComps(aQuery, cCond, "SD5")
If !Empty(cCond)
	cSQL += " and " + cCond
EndIf

If lDaily
	cSQL += " GROUP BY D5_FILIAL, D5_LOCAL, D5_DATA, D5_CODPROD, D5_TIPO"
	If lBatch
		cSQL += ",D5_LOTE"
	Endif
EndIf

cSQL += " UNION SELECT D1_FILIAL D5_FILIAL, D1_CODPROD D5_CODPROD, D1_LOCAL D5_LOCAL,"
If lBatch
	cSQL += "D1_LOTE,"+ _f("D1_DTFABRI", lDaily, "D5_DTFABRI") + ","+ _f("D1_DTVALID", lDaily, "D5_DTVALID")
Else
	cSQL +=  _e("D1_LOTE", lDaily, "D5_LOTE") + "," + _e("D1_DTFABRI", lDaily, "D5_DTFABRI") + "," + _e("D1_DTVALID", lDaily, "D5_DTVALID")
EndIf
cSQL += ",'1' D5_DATA,"
cSQL += IIF(lDaily, "SUM(D1_QUANT)", "D1_QUANT") + " D5_QUANT,"
cSQL += 	" F1_DTDIGIT D5_DATA," + _f("D1_NUMSEQ", lDaily, "D5_NUMSEQ") + "," + SmCtrlFields("SF1", .F., "SD5", IIF(lDaily, "MAX",nil)) + ", RIGHT(10000000000000 + " + _f("SD1.R_E_C_N_O_", lDaily, "") + ", 14) R_E_C_N_O_"
cSQL += 	",'InflowInvoiceItem' D5_ORIGEM," + _f("D1_DOC", lDaily, "D5_DOC") + "," + _f("D1_SERIE", lDaily, "D5_SERIE") + "," + _f("D1_PESSOA", lDaily, "D5_PESSOA") + "," + _f("D1_ITEM", lDaily, "D5_ITEM")
cSQL += 	",'' RECMOV," + _e("D1_TES", lDaily, "D5_TES") + "," + _e("D1_CFOP", lDaily, "D5_CFOP") + "," + _f("B1_DESCRI", lDaily) + "," + _e("A1_NOME", lDaily) + ", '' D5_PMOVID, '' D5_ESTTIPO"
//TODO: Tratar custo/valor com nota de entrada de crédito
cSQL += 	",0 D5_VALOR," + _s("D1_BASEDUP", lDaily, "D5_CUSTO") + "," + _f("B1_CODGRP", lDaily) + "," + _f("BM_DESCRI", lDaily)
cSQL +=		TotSB9("SD1", "D1_CODPROD", "D1_LOCAL", "F1_DTDIGIT", lDaily)
cSQL += 	",'ITEM DE NOTA FISCAL DE ENTRADA' D5_OBSERV"
cSQL += 	" FROM SD1 INNER JOIN SF4 ON " + SmSubRegFil("SF4",, "SD1")
cSQL += 				" and F4_COD = D1_TES and SD1.D_E_L_E_T_ = '' and F4_ESTOQUE = '1'"
cSQL += 			" INNER JOIN SF1 ON " + SmSubRegFil("SF1",, "SD1")
cSQL += 							" and F1_DOC = D1_DOC and F1_SERIE = D1_SERIE and F1_PESSOA = D1_PESSOA"
cSQL += 							" and F1_TIPO = D1_TIPO and F1_STATUS != '2' and F1_TIPO IN ('1', '2', '4')"
cSQL += " &LEFT_SA1(SD1, D1_PESSOA) &LEFT_SB1(SD1, D1_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
//Monta o join com a SB9 para conseguir a data e a quantidade do último fechamento feito pra cada registro
cSQL += GetSB9("SD1", "D1_CODPROD", "D1_LOCAL", "D1_LOTE", "F1_DTDIGIT", cMinDate, cMaxDate, lUpdates, .F.)
cSQL += " WHERE B1_TIPO <= '5'"

cCond := {	{"productId", "D1_CODPROD"} ;
		,	{"productDescription", "B1_DESCRI"} ;
		,	{"warehouseId", "D1_LOCAL"} ;
		,	{"productBatch", "D1_LOTE"} ;
		,	{"manufacturingDate", "D1_DTFABRI"} ;
		,	{"expirationDate", "D1_DTVALID"} ;
}
cCond := SmApiGetComps(aQuery, cCond, "SD1")
If !Empty(cCond)
	cSQL += " and " + cCond
EndIf

If lDaily
	cSQL += " GROUP BY D1_FILIAL, D1_LOCAL, F1_DTDIGIT, D1_CODPROD"
	If lBatch
		cSQL += ",D1_LOTE"
	Endif
EndIf

cSQL += " UNION SELECT D2_FILIAL D5_FILIAL, D2_CODPROD D5_CODPROD, D2_LOCAL D5_LOCAL,"
If lBatch
	cSQL += "D2_LOTE,"+ _f("D2_DTFABRI", lDaily, "D5_DTFABRI") + ","+ _f("D2_DTVALID", lDaily, "D5_DTVALID")
Else
 	cSQL += _e("D2_LOTE", lDaily, "D5_LOTE") + "," + _e("D2_DTFABRI", lDaily, "D5_DTFABRI") + "," + _e("D2_DTVALID", lDaily, "D5_DTVALID")
EndIf
cSQL +=		",'2' D5_TIPO,"
cSQL += 	IIF(lDaily, "SUM(D2_QUANT)", "D2_QUANT") + " D5_QUANT,"
cSQL += 	" F2_EMISSAO D5_DATA," + _f("D2_NUMSEQ", lDaily, "D5_NUMSEQ") + "," + SmCtrlFields("SF2", .F., "SD1", IIF(lDaily,"MAX",nil)) + ", RIGHT(20000000000000 + " + _f("SD2.R_E_C_N_O_", lDaily, "") + ", 14) R_E_C_N_O_"
cSQL += 	", 'InvoiceItem' D5_ORIGEM," + _e("D2_DOC", lDaily, "D5_DOC") + "," + _e("D2_SERIE", lDaily, "D5_SERIE") + "," + _e("D2_PESSOA", lDaily, "D5_PESSOA") + "," + _e("D2_ITEM", lDaily, "D5_ITEM")
cSQL += 	", '' RECMOV," + _e("D2_TES", lDaily, "D5_TES") + "," + _e("D2_CFOP", lDaily, "D5_CFOP") + "," + _f("B1_DESCRI", lDaily) + "," + _e("A1_NOME", lDaily) + ", '' D5_PMOVID, '' D5_ESTTIPO"
//TODO: Tratar custo/valor com nota de entrada de crédito
cSQL += 	"," + _s("D2_BASEDUP", lDaily, "D5_VALOR") + ",0 D5_CUSTO," + _f("B1_CODGRP", lDaily) + "," + _f("BM_DESCRI", lDaily)
cSQL +=		TotSB9("SD2", "D2_CODPROD", "D2_LOCAL", "F2_EMISSAO", lDaily)
cSQL += 	",'ITEM DE NOTA FISCAL DE SAÍDA' D5_OBSERV"
cSQL += 	" FROM SD2 INNER JOIN SF4 ON " + SmSubRegFil("SF4",, "SD2")
cSQL += 				" and F4_COD = D2_TES and SD2.D_E_L_E_T_ = '' and F4_ESTOQUE = '1'"
cSQL += 			" INNER JOIN SF2 ON " + SmSubRegFil("SF2",, "SD2")
cSQL += 							" and F2_DOC = D2_DOC and F2_SERIE = D2_SERIE and F2_PESSOA = D2_PESSOA"
cSQL += 							" and F2_TIPO = D2_TIPO and F2_STATUS != '2' and F2_TIPO IN ('1', '2', '4')"
cSQL += " &LEFT_SA1(SD2, D2_PESSOA) &LEFT_SB1(SD2, D2_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
//Monta o join com a SB9 para conseguir a data e a quantidade do último fechamento feito pra cada registro
cSQL += GetSB9("SD2", "D2_CODPROD", "D2_LOCAL", "D2_LOTE", "F2_EMISSAO", cMinDate, cMaxDate, .F.)
cSQL += " WHERE B1_TIPO <= '5'"

cCond := {	{"productId", "D2_CODPROD"} ;
		,	{"productDescription", "B1_DESCRI"} ;
		,	{"warehouseId", "D2_LOCAL"} ;
		,	{"productBatch", "D2_LOTE"} ;
		,	{"manufacturingDate", "D2_DTFABRI"} ;
		,	{"expirationDate", "D2_DTVALID"} ;
}
cCond := SmApiGetComps(aQuery, cCond, "SD2")
If !Empty(cCond)
	cSQL += " and " + cCond
EndIf

If lDaily
	cSQL += " GROUP BY D2_FILIAL, D2_LOCAL, F2_EMISSAO, D2_CODPROD"
	If lBatch
		cSQL += ",D2_LOTE"
	Endif
EndIf

cSQL += " UNION SELECT D3_FILIAL D5_FILIAL, D3_CODPROD D5_CODPROD, D3_LOCAL D5_LOCAL,"
If lBatch
	cSQL += "D3_LOTE,"+ _f("D3_DTFABRI", lDaily, "D5_DTFABRI") + ","+ _f("D3_DTVALID", lDaily, "D5_DTVALID")
Else
	cSQL += _e("D3_LOTE", lDaily, "D5_LOTE") + "," + _e("D3_DTFABRI", lDaily, "D5_DTFABRI") + "," + _e("D3_DTVALID", lDaily, "D5_DTVALID")
EndIf
cSQL +=		",CASE WHEN F5_TIPO = '2' THEN '2' ELSE '1' END D5_TIPO,"
cSQL += 	IIF(lDaily, "SUM(D3_QUANT)", "D3_QUANT") + " D5_QUANT,"
cSQl +=		" D3_EMISSAO D5_DATA," + _f("D3_NUMSEQ", lDaily, "D5_NUMSEQ") + "," + SmCtrlFields("SD3", .F., "SD1", IIF(lDaily,"MAX",nil)) + ", RIGHT(30000000000000 + " + _f("SD3.R_E_C_N_O_", lDaily, "") + ", 14)"
cSQL += 	", 'InternalTrans' D5_ORIGEM, '' D5_DOC, '' D5_SERIE, '' D5_PESSOA, '' D5_ITEM"
cSQL += 	",Right(300000000000000+" + _f("SD3.R_E_C_N_O_", lDaily, "") + ", 14) RECMOV,'' D5_TES,'' D5_CFOP," + _f("B1_DESCRI", lDaily) + ",'' A1_NOME,'' D5_PMOVID,'' D5_ESTTIPO"
cSQL += 	",0 D5_VALOR," + _s("D3_CUSTO1", lDaily, "D5_CUSTO") + "," + _f("B1_CODGRP", lDaily) + "," + _f("BM_DESCRI", lDaily)
cSQL +=		TotSB9("SD3", "D3_CODPROD", "D3_LOCAL", "D3_EMISSAO", lDaily)
cSQL += 	"," + IIF(lDaily, "'' D5_OBSERV", "IsNull(Cast(Cast(D3_OBSERV As VarBinary(8000)) as VarChar(8000)),'') D5_OBSERV")
cSQL += 	" FROM SD3 CROSS APPLY (SELECT F5_CODTM, F5_TIPO FROM SF5 WHERE " + SmSubRegFil("SF5",, "SD3")
cSQL += 		" and F5_CODTM = D3_CODTM and SD3.D_E_L_E_T_ = ''"
cSQL +=			" UNION SELECT '499', 'SAIDA DE INVENTARIO' WHERE NOT EXISTS (SELECT * FROM SF5 WHERE "
cSQL +=			SmSubRegFil("SF5",, "SD3") + " and F5_CODTM = '499') and D3_CODTM = '499'"
cSQL +=			" UNION SELECT '999', 'ENTRADA DE INVENTARIO' WHERE NOT EXISTS (SELECT * FROM SF5 WHERE "
cSQL +=			SmSubRegFil("SF5",, "SD3") + " and F5_CODTM = '999') and D3_CODTM = '999'"
cSQL += ") SF5 &LEFT_SB1(SD3, D3_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
//Monta o join com a SB9 para conseguir a data e a quantidade do último fechamento feito pra cada registro
cSQL += GetSB9("SD3", "D3_CODPROD", "D3_LOCAL", "D3_LOTE", "D3_EMISSAO", cMinDate, cMaxDate, .F.)
cSQL += " WHERE B1_TIPO <= '5'"

cCond := {	{"productId", "D3_CODPROD"} ;
		,	{"productDescription", "B1_DESCRI"} ;
		,	{"warehouseId", "D3_LOCAL"} ;
		,	{"productBatch", "D3_LOTE"} ;
		,	{"manufacturingDate", "D3_DTFABRI"} ;
		,	{"expirationDate", "D3_DTVALID"} ;
}
cCond := SmApiGetComps(aQuery, cCond, "SD3")
If !Empty(cCond)
	cSQL += " and " + cCond
EndIf

If lDaily
	cSQL += " GROUP BY D3_FILIAL,D3_LOCAL,D3_EMISSAO,D3_CODPROD,CASE WHEN F5_TIPO = '2' THEN '2' ELSE '1' END"
	If lBatch
		cSQL += ",D3_LOTE"
	Endif
EndIf

//Caso uma data mínima esteja definida, não é necessário obter o saldo inicial, pois a data do mesmo é sempre vazia e, por tanto, ele não viria no resultset
//para fins de acúmulo, o mesmo já viria associado com cada linha que correspondesse, não sendo necessário sua obtenção neste momento
If Empty(cMinDate)
	cSQL += " UNION SELECT B9_FILIAL D5_FILIAL, B9_CODPROD D5_CODPROD, B9_LOCAL D5_LOCAL,"
	If lBatch
		cSQL += "B9_LOTE,"+ _f("B9_DTFABRI", lDaily, "D5_DTFABRI") + ","+ _f("B9_DTVALID", lDaily, "D5_DTVALID")
	Else
		cSQL += _e("B9_LOTE", lDaily, "D5_LOTE") + "," + _e("B9_DTFABRI", lDaily, "D5_DTFABRI") + "," + _e("B9_DTVALID", lDaily, "D5_DTVALID")
	EndIf
	
	cSQL +=		",'0' D5_TIPO,"
	cSQL +=		IIF(lDaily, "SUM(B9_QINI)", "B9_QINI") + " D5_QUANT,"
	cSQl += 	"B9_DATA D5_DATA,'0' D5_NUMSEQ," + SmCtrlFields("SB9", .F., "SD1", IIF(lDaily,"MAX",nil)) + ", RIGHT(200000000000000+" + _f("SB9.R_E_C_N_O_", lDaily, "") + ", 14)"
	cSQL += 	", 'InitialBalance' D5_ORIGEM, '' D5_DOC, '' D5_SERIE, '' D5_PESSOA, '' D5_ITEM"
	cSQL += 	",'' RECMOV,'' D5_TES,'' D5_CFOP," + _f("B1_DESCRI", lDaily) + ",'' A1_NOME,'' D5_PMOVID,'' D5_ESTTIPO"
	cSQL += 	",0 D5_VALOR,0 D5_CUSTO," + _f("B1_CODGRP", lDaily) + "," + _f("BM_DESCRI", lDaily)
	cSQL += 	",'' B9_DATA, 0 B9_QINI,'INVENTÁRIO' D5_OBSERV"
	cSQL += " FROM SB9"
	cSQL += " &LEFT_SB1(SB9, B9_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
	cSQL += " WHERE SB9.D_E_L_E_T_ = '' and B9_DATA = '' and B1_TIPO <= '5'"
	cCond := {	{"productId", "B9_CODPROD"} ;
			,	{"productDescription", "B1_DESCRI"} ;
			,	{"warehouseId", "B9_LOCAL"} ;
			,	{"productBatch", "B9_LOTE"} ;
			,	{"manufacturingDate", "B9_DTFABRI"} ;
			,	{"expirationDate", "B9_DTVALID"} ;
	}
	cCond := SmApiGetComps(aQuery, cCond, "SB9")
	If !Empty(cCond)
		cSQL += " AND " + cCond
	EndIf
	If lDaily
		cSQL += " GROUP BY B9_FILIAL,B9_LOCAL,B9_DATA,B9_CODPROD"
		If lBatch
			cSQL += ",B9_LOTE"
		EndIf
	EndIf
EndIf

If lDaily
	cSQL += ") SD5 GROUP BY D5_FILIAL,D5_LOCAL,D5_DATA,D5_CODPROD"
	If lBatch
		cSQL += ",D5_LOTE"
	EndIf
EndIf

cSQL += ") SD5"
cSQL += GetSB9("SD5", "D5_CODPROD", "D5_LOCAL",, "D5_DATA", cMinDate, cMaxDate, lUpdates, .T.)
cSQL += " GROUP BY D5_FILIAL,D5_CODPROD,D5_LOCAL,D5_LOTE,D5_DTFABRI,D5_DTVALID,D5_TIPO,D5_QUANT,SD5.B9_QINI,D5_TIPO,SD5.B9_DATA,D5_DATA,D5_NUMSEQ,SD5.R_E_C_N_O_,D5_MSDT,D5_MSAPPA,D5_MSAPPI,D5_MSUSRA,D5_MSUSRI,B1_CODGRP,B1_DESCRI,A1_NOME,D5_ORIGEM,D5_DOC,D5_SERIE,D5_PESSOA,D5_ITEM,RECMOV,D5_TES,D5_CFOP,D5_PMOVID,D5_OBSERV,D5_ESTTIPO,BM_DESCRI,D5_VALOR,D5_CUSTO"
cSQL += ") SD5"

Return cSQL


/*/{Protheus.doc} SmUpdSB9

Atualiza registros da SB9 para respeitar movimentações retroativas que mudam o histórico do produto

@param aQuery, array, array com as querystrings passadas

@return character, cláusula SQl

@author thiago.santos
@since 28/11/2016
@version 1.0
/*/
Function SmUpdSB9()
Local nSelect
Local cLastSeq := SmSysGet("STOCKMOV_" + cFilAnt)
Local cNumSeq := ProxNum(.F., .F.)
Local cSQL
Local lRet

If cNumSeq > NVL(cLastSeq, "")
	nSelect := Select()
	cSQL := "SELECT * FROM SB9 B91 WHERE " + SmSubRegFil("SB9", xFilial("SB9"),,, "B91")
	cSQL +=		" and B9_DATA != ''"
	cSQL +=		ExistSB9("SB9", "B91", .F.) 
	SmSQlExec(cSQL)
	lRet := SmHasResult()
	dbCloseArea()
	
	If lRet
		SmUpdateFrom("SB9";
			, "B9_QINI = D3_SALDO,B9_NUMSEQ = " + Any2DbStr(cNumSeq);
			, SmMetaQuery(SQLStockMovement({{"DAILY", "1"}, {"BYBATCH", "1"}}));
			, "SB9.B9_FILIAL = D5_FILIAL and SB9.B9_DATA = D5_DATA and SB9.B9_CODPROD = D5_CODPROD" ;
			+ " and SB9.B9_LOTE = D5_LOTE and SB9.B9_DATA != ''";
			, .F.)
	EndIf
	SmSysSet("STOCKMOV_" + cFilAnt, cNumSeq)
	dbSelectArea(nSelect)
EndIf

Return lRet


//Aqui monta-se um join para obter o último registro da b9 anterior ao movimento atual
//O primeiro left join obtém todos os registros da b9 com data menor que a data do movimento
//o seguinte left join, obtém todos os registros da b9 com data menor que a data do movimento E
//que possuam um registro na própria B9 maior do que o mesmo.
//Finalmente, o WHERE só pega os registros onde B92.B9_DATA é nulo, ou seja, NÃO foi encontrado
//correspondente no segundo left join. Isso significa que, para aquela linha, não há registro na
//b9 com data maior, ou seja, é o último registro da b9 menor que a data do movimento. TADÃ!!!! 
Static Function TotSB9(cTab, cFPrd, cFLoc, cFDat, lDaily)
Local cSQL := "," + _f("ISNULL(B91.B9_DATA,'')", lDaily, "B9_DATA") + "," + _f("ISNULL(B91.B9_QINI,0)", lDaily, "B9_QINI")

Return cSQL

//Aqui monta-se um join para obter o último registro da b9 anterior ao movimento atual
//O primeiro left join obtém todos os registros da b9 com data menor que a data do movimento
//o seguinte left join, obtém todos os registros da b9 com data menor que a data do movimento E
//que possuam um registro na própria B9 maior do que o mesmo.
//Finalmente, o WHERE só pega os registros onde B92.B9_DATA é nulo, ou seja, NÃO foi encontrado
//correspondente no segundo left join. Isso significa que, para aquela linha, não há registro na
//b9 com data maior, ou seja, é o último registro da b9 menor que a data do movimento. TADÃ!!!! 
Static Function GetSB9(cTab, cFPrd, cFLoc, cFLot, cFDat, cMinDate, cMaxDate, lUpdates)
Local cSQL := IIF(lUpdates, " CROSS ", " OUTER ")

If !Empty(cFLot)
	cSQL += "APPLY (SELECT B91.B9_QINI, B91.B9_DATA"
Else
	cSQL += "APPLY (SELECT SUM(B91.B9_QINI) B9_QINI, MAX(B91.B9_DATA) B9_DATA"
EndIf

cSQL += " FROM SB9 B91 INNER JOIN SB9 B92 ON " + SmSubRegFil("SB9",, cTab,, "B92")
cSQL += 	" AND B92.B9_CODPROD=B91.B9_CODPROD"
cSQL += 	" AND B92.B9_LOCAL=B91.B9_LOCAL"
cSQL += 	" AND B92.B9_LOTE=B91.B9_LOTE"
cSQL += 	" AND B92.B9_DATA>B91.B9_DATA"
cSQL += 	" AND B92.B9_DATA<" + cFDat
If lUpdates
	cSQL +=		ExistSB9("SB9", "B92", .F.) 
EndIf

cSQL += " WHERE " + SmSubRegFil("SB9",, cTab,, "B91")
cSQL += 	" AND B91.B9_LOCAL=" + cFLoc
cSQL += 	" AND B91.B9_CODPROD=" + cFPrd
If !Empty(cFLot)
	cSQL += " AND B91.B9_LOTE=" + cFLot
EndIf
cSQL += 	" AND B91.B9_DATA<" + cFDat
cSQL += 	" AND B92.B9_DATA IS NULL) B91"

//Local cSQL := " LEFT JOIN SB9 B91 ON " + SmSubRegFil("SB9",, cTab,, "B91")
//
//cSQL += 	" AND B91.B9_LOCAL=" + cFLoc
//cSQL += 	" AND B91.B9_CODPROD=" + cFPrd
//If !Empty(cFLot)
//	cSQL += 	" AND B91.B9_LOTE=" + cFLot
//EndIf
//cSQL += 	" AND B91.B9_DATA<" + cFDat
//
//If lUpdates
//	cSQL +=		ExistSB9("SB9", "B91", .T.) 
//EndIf 
//
//cSQL += " LEFT JOIN SB9 B92 ON " + SmSubRegFil("SB9",, cTab,, "B92")
//cSQL += 	" AND B92.B9_CODPROD=B91.B9_CODPROD"
//cSQL += 	" AND B92.B9_LOCAL=B91.B9_LOCAL"
//cSQL += 	" AND B92.B9_LOTE=B91.B9_LOTE"
//cSQL += 	" AND B92.B9_DATA>B91.B9_DATA"
//cSQL += 	" AND B92.B9_DATA<"+cFDat
//
//If lUpdates
//	cSQL +=		ExistSB9("SB9", "B92", .T.) 
//EndIf
//
//cSQL += " WHERE B92.B9_DATA IS NULL"

Return cSQL

//
Static Function ExistSB9(cTab, cAlias, lNot)
Local cSQL := IIF(lNot, " and NOT", " and ")

cSQL += " EXISTS (SELECT SD1.R_E_C_N_O_ FROM SD1 INNER JOIN SF1 ON " + SmSubRegFil("SF1",, "SD1")
cSQL += "	and F1_DOC = D1_DOC and F1_SERIE = D1_SERIE and F1_PESSOA = D1_PESSOA and F1_TIPO = D1_TIPO"
cSQL += "	WHERE " + SmSubRegFil("SD1",, cTab,,, cAlias) + " and D1_CODPROD=" + cAlias + ".B9_CODPROD"
cSQL += "	and D1_LOTE=" + cAlias + ".B9_LOTE and F1_DTDIGIT<=" + cAlias + ".B9_DATA and D1_NUMSEQ>" + cAlias + ".B9_NUMSEQ"
cSQL += "	UNION SELECT SD2.R_E_C_N_O_ FROM SD2 INNER JOIN SF2 ON " + SmSubRegFil("SF2",, "SD2")
cSQL += "	and F2_DOC = D2_DOC and F2_SERIE = D2_SERIE and F2_PESSOA = D2_PESSOA and F2_TIPO = D2_TIPO"
cSQL += "	WHERE " + SmSubRegFil("SD2",, cTab,,, cAlias) + " and D2_CODPROD=" + cAlias + ".B9_CODPROD"
cSQL += "	and D2_LOTE=" + cAlias + ".B9_LOTE and F2_EMISSAO<=" + cAlias + ".B9_DATA and D2_NUMSEQ>" + cAlias + ".B9_NUMSEQ"
cSQL += "	UNION SELECT SD3.R_E_C_N_O_ FROM SD3 WHERE " + SmSubRegFil("SD3",, cTab,,, cAlias)
cSQL += "	and D3_CODPROD=" + cAlias + ".B9_CODPROD and D3_LOTE=" + cAlias + ".B9_LOTE and D3_EMISSAO<=" + cAlias + ".B9_DATA and D3_NUMSEQ>" + cAlias + ".B9_NUMSEQ)"

Return cSQL

Static Function GetDaily(aQuery)
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "DAILY" })
Local lRet := nPos > 0 .And. (Empty(aQuery[nPos, 2]) .Or. aQuery[nPos, 2] == "1")

Return lRet

Static Function GetBatch(aQuery)
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "BYBATCH" })
Local lRet := nPos > 0 .And. (Empty(aQuery[nPos, 2]) .Or. aQuery[nPos, 2] == "1")

Return lRet

Static Function GetUpdates(aQuery)
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "UPDATES" })
Local lRet := nPos > 0 .And. (Empty(aQuery[nPos, 2]) .Or. aQuery[nPos, 2] == "1")

Return lRet

Static Function GetDate(aQuery, nTipo)
Local nPos
Local cRet

If nTipo == 1
	nPos := aScan(aQuery, {|a| Upper(a[1]) == "MOVEMENTDATE" ;
								.Or. Upper(a[1]) == "MOVEMENTDATE_EQ" ;
								.Or. Upper(Left(a[1], 14)) == "MOVEMENTDATE_G" })
Else
	nPos := aScan(aQuery, {|a| Upper(a[1]) == "MOVEMENTDATE" ;
								.Or. Upper(a[1]) == "MOVEMENTDATE_EQ" ;
								.Or. Upper(Left(a[1], 14)) == "MOVEMENTDATE_L" })
EndIf

If nPos > 0
	cRet := aQuery[nPos, 2]
EndIf 

Return cRet

Static Function _f(cField, lDaily, cAliField, cVal, cAggreg)
Local cRet
Default cAggreg   := "MAX"
Default cVal      := IIF(lDaily, cAggreg + "(" + cField + ")", cField)

cRet := cVal

If !Empty(cAliField)
	cRet += " " + cAliField
ElseIf  lDaily .And. cAliField == nil
	cRet += " " + cField
Endif

Return cRet

Static Function _e(cField, lDaily, cAliField)
Default cAliField := IIF(lDaily, cField, nil)

Return _f(cField, lDaily, cAliField, IIF(lDaily, "''", nil))

Static Function _s(cField, lDaily, cAliField)
Default cAliField := IIF(lDaily, cField, nil)

Return _f(cField, lDaily, cAliField,, "SUM")

Static Function InnerSB9(cDate)
Local cSQLDate := Any2DBStr(cDate, cParent, cProdF, cLoteF, cDateF, cNumSeqF)
Local cSQL     := "LEFT JOIN SB9 MSB9 ON " + SmSubRegFil("SB9",, cParent, .T., "MSB9")

cSQL += " and MSB9.B9_CODPROD=" + cProdF + " and MSB9.B9_LOTE=" + cLoteF
cSQL += " and (MSB9.B9_DATA<" + cDateF + " or (MSB9.B9_DATA=" + cDateF + " and MSB9.B9_NUMSEQ<" + cNumSeqF + "))"

Return cSQL

Static Function WhereSB9(cDate, cParent, cProdF, cLoteF, cDateF, cNumSeqF)
Local cSQLDate := Any2DBStr(cDate, cParent, cProdF, cLoteF, cDateF, cNumSeqF)
Local cSQL     := " and (MSB9.B9_DATA is null or MSB9.B9_DATA="

cSQL += " and MSB9.B9_DATA=ISNULL((SELECT MAX(MSB9.B9_DATA) FROM SB9 MSB9 WHERE " + SmSubRegFil("SB9",, "SB9", .T., "MSB9")
cSQL +=							" and MSB9.B9_CODPROD=" + cProdF + " and MSB9.B9_LOTE=" + cLoteF
cSQL +=							" and MSB9.B9_DATA<=" + cSQLDate + "),'')"

Return cSQL