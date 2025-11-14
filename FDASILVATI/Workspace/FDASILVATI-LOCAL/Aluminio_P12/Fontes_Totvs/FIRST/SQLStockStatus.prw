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
Function SQLStockStatus(aQuery)
Local cDate := GetDate(aQuery)
Local lBatch := GetBatch(aQuery)
Local cCond
Local cSQL

SmUpdSB9()

If Empty(cDate) .or. cDate == DTOS(DATE())
	cSQL := "SB1 OUTER APPLY (SELECT SUM(B2_QATU) B2_QATU"
	cSQL += ",SUM(case WHEN B2_SALSC > 0 THEN B2_SALSC ELSE 0 END) B2_SALSC"
	cSQL += ",SUM(case WHEN B2_SALPC > 0 THEN B2_SALPC ELSE 0 END) B2_SALPC"
	cSQL += ",SUM(case WHEN B2_SALOPE > 0 THEN B2_SALOPE ELSE 0 END) B2_SALOPE"
	cSQL += ",SUM(case WHEN B2_SALOPS > 0 THEN B2_SALOPS ELSE 0 END) B2_SALOPS"
	cSQL += ",SUM(case WHEN B2_SALPV > 0 THEN B2_SALPV ELSE 0 END) B2_SALPV"
	cSQL += ",SUM(case WHEN B2_QTER > 0 THEN B2_QTER ELSE 0 END) B2_QTER"
	cSQL += ",SUM(case WHEN B2_QTNP > 0 THEN B2_QTNP ELSE 0 END) B2_QTNP"
	cSQL += ",SUM(case WHEN B2_QNPT > 0 THEN B2_QNPT ELSE 0 END) B2_QNPT"
	cSQL += ",(SUM(case WHEN B2_CM1 > 0 and B2_QATU > 0 THEN B2_CM1*B2_QATU ELSE 0 END)"
	cSQL += 	"/ISNULL(NULLIF(SUM(case WHEN B2_QATU > 0 THEN B2_QATU ELSE 0 END), 0), 1)) B2_CM1"
	cSQL += ",SUM(case WHEN B2_CM1 > 0 and B2_QATU > 0 THEN B2_CM1*B2_QATU ELSE 0 END) C6_VALBRUT"
	cSQL += " FROM SB2 WHERE " + SmSubRegFil("SB2",, "SB1") + " and B2_CODPROD = B1_CODPROD) SB2"
	cSQL += " OUTER APPLY (SELECT  AVG(A5_UPRC) A5_UPRC FROM SA5"
	cSQL += 	" WHERE " + SmSubRegFil("SA5",, "SB1") + " and A5_PRODUTO = B1_CODPROD"
	//Se houver filtro por fornecedor
	cCond := { {"supplierId", "A5_FORNECE"} }
	cCond := SmApiGetComps(aQuery, cCond, "SA5")
	If !Empty(cCond)
		cSQL += " and " + cCond
	EndIf
	cSQL += ") SA5 &LEFT_SAH(SB1, B1_CODUM) &LEFT_SBM(SB1, B1_CODGRP)"
ElseIf Len(cDate) != 8 .Or. Empty(STOD(cDate))
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Data '" + cDate + "' inválida!"
Else
	cSQL := _posAnt(aQuery, cDate, lBatch)
EndIf

Return cSQL

//Função auxiliar para retornar a posição de estoque em uma data anterior
Static Function _posAnt(aQuery, cDate, lBatch)
Local cSQLDate := Any2DbStr(cDate)
Local cSQL
Local cCond

cSQL := "(SELECT MAX(B1_FILIAL) B1_FILIAL, MAX(D5_CODPROD) B1_CODPROD, MAX(B1_TIPO) B1_TIPO"
cSQl += IIf(lBatch, ",MAX(D5_LOTE) B2_LOTE", ",'' B2_LOTE")
cSQL += ",MAX(B1_DESCRI) B1_DESCRI, MAX(B1_CODUM) B1_CODUM, MAX(B1_ATIVO) B1_ATIVO, MAX(D5_VALUNI) B1_PRV1, MAX(B1_CODGRP) B1_CODGRP"
cSQL += ",0 B1_EMIN,0 B1_LE,0 B1_LM,'' D_E_L_E_T_, MAX(SD5.R_E_C_N_O_) R_E_C_N_O_," + SmCtrlFields("SD5",, "SB1", "MAX")
cSQL += ",MAX(D5_QUANT) B2_QATU, 0 A5_UPRC"
cSQL += ",0 B2_SALSC,0 B2_SALPC,0 B2_SALOPE,0 B2_SALOPS,0 B2_SALPV,0 B2_QTER,0 B2_QTNP,0 B2_QNPT"
cSQL += ",MAX(D5_CUSUNI) B2_CM1, MAX(D5_CUSTO) C6_VALBRUT, MAX(BM_DESCRI) BM_DESCRI"
cSQL += " FROM ("
//SUBSELECT AGRUPADOR (PARA UNIFICAR TUDO QUE FOR RETORNADO PELOS UNIONS)
cSQL += "SELECT B1_FILIAL, D5_CODPROD,'' D5_DTFABRI,'' D5_DTVALID,'1' D5_TIPO"
If lBatch
	cSQl += ",D5_LOTE"
EndIf
cSQL += ",SUM(CASE WHEN D5_TIPO = 2 THEN -D5_QUANT ELSE D5_QUANT END) D5_QUANT"
cSQL += ",MAX(D5_NUMSEQ) D5_NUMSEQ," + SmCtrlFields("SD5",,, "MAX")
cSQL += ",MAX(B1_DESCRI) B1_DESCRI, MAX(B1_CODUM) B1_CODUM, MAX(B1_ATIVO) B1_ATIVO, CAST(MAX(R_E_C_N_O_) AS BIGINT) R_E_C_N_O_"
cSQL +=	",SUM(D5_VALOR) D5_VALOR, SUM(D5_CUSTO) D5_CUSTO"
cSQL +=	",ROUND(SUM(CASE WHEN D5_QUANT > 0 THEN D5_VALOR/D5_QUANT ELSE 0 END),2) D5_VALUNI"
cSQL += ",ROUND(SUM(CASE WHEN D5_QUANT > 0 THEN D5_CUSTO/D5_QUANT ELSE 0 END),2) D5_CUSUNI"
cSQL += ", MAX(B1_CODGRP) B1_CODGRP, MAX(BM_DESCRI) BM_DESCRI FROM ("

//INÍCIO DO UNION
cSQL += "SELECT B1_FILIAL, D1_CODPROD D5_CODPROD, D1_LOCAL D5_LOCAL,'' D5_DTFABRI,'' D5_DTVALID,'1' D5_TIPO, B1_TIPO"
If lBatch
	cSQl += ",D1_LOTE D5_LOTE"
EndIf
cSQL += 	",SUM(D1_QUANT) D5_QUANT,MAX(D1_NUMSEQ) D5_NUMSEQ," + SmCtrlFields("SF1", .F., "SD5", "MAX") + ", RIGHT(10000000000000 + MAX(SD1.R_E_C_N_O_), 14) R_E_C_N_O_"
cSQL += 	",MAX(B1_DESCRI) B1_DESCRI, MAX(B1_CODUM) B1_CODUM, MAX(B1_ATIVO) B1_ATIVO"
//TODO: Tratar custo/valor com nota de entrada de crédito
cSQL += 	",0 D5_VALOR,SUM(D1_BASEDUP) D5_CUSTO,MAX(B1_CODGRP) B1_CODGRP, MAX(BM_DESCRI) BM_DESCRI"
cSQL += 	" FROM SD1 INNER JOIN SF4 ON " + SmSubRegFil("SF4",, "SD1")
cSQL += 				" and F4_COD = D1_TES and SD1.D_E_L_E_T_ = '' and F4_ESTOQUE = '1'"
cSQL += 			" INNER JOIN SF1 ON " + SmSubRegFil("SF1",, "SD1")
cSQL += 							" and F1_DOC = D1_DOC and F1_SERIE = D1_SERIE and F1_PESSOA = D1_PESSOA"
cSQL += 							" and F1_TIPO = D1_TIPO and F1_STATUS != '2' and F1_TIPO IN ('1', '2', '4')"
cSQL += " &LEFT_SA1(SD1, D1_PESSOA) &LEFT_SB1(SD1, D1_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
Calcar("SD1", "D1_CODPROD", "D1_LOTE", "F1_DTDIGIT", "D1_NUMSEQ", cSQLDate)
cSQL += " and B1_TIPO <= '5'"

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

cSQL += " GROUP BY B1_FILIAL, D1_LOCAL, D1_CODPROD"
If lBatch
	cSQl += ",D1_LOTE"
EndIf

cSQL += " UNION SELECT B1_FILIAL, D2_CODPROD D5_CODPROD, D2_LOCAL D5_LOCAL,'' D5_DTFABRI,'' D5_DTVALID,'2' D5_TIPO, B1_TIPO"
If lBatch
	cSQl += ",D2_LOTE D5_LOTE"
EndIf
cSQL += 	",SUM(D2_QUANT) D5_QUANT,MAX(D2_NUMSEQ) D5_NUMSEQ," + SmCtrlFields("SF2", .F., "SD1", "MAX") + ", RIGHT(20000000000000 + MAX(SD2.R_E_C_N_O_), 14) R_E_C_N_O_"
cSQL += 	",MAX(B1_DESCRI) B1_DESCRI, MAX(B1_CODUM) B1_CODUM, MAX(B1_ATIVO) B1_ATIVO"
//TODO: Tratar custo/valor com nota de entrada de crédito
cSQL += 	",SUM(D2_BASEDUP) D5_VALOR,0 D5_CUSTO,MAX(B1_CODGRP) B1_CODGRP, MAX(BM_DESCRI) BM_DESCRI"
cSQL += 	" FROM SD2 INNER JOIN SF4 ON " + SmSubRegFil("SF4",, "SD2")
cSQL += 				" and F4_COD = D2_TES and SD2.D_E_L_E_T_ = '' and F4_ESTOQUE = '1'"
cSQL += 			" INNER JOIN SF2 ON " + SmSubRegFil("SF2",, "SD2")
cSQL += 							" and F2_DOC = D2_DOC and F2_SERIE = D2_SERIE and F2_PESSOA = D2_PESSOA"
cSQL += 							" and F2_TIPO = D2_TIPO and F2_STATUS != '2' and F2_TIPO IN ('1', '2', '4')"
cSQL += " &LEFT_SA1(SD2, D2_PESSOA) &LEFT_SB1(SD2, D2_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
Calcar("SD2", "D2_CODPROD", "D2_LOTE", "F2_EMISSAO", "D2_NUMSEQ", cSQLDate)
cSQL += " and B1_TIPO <= '5'"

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

cSQL += " GROUP BY B1_FILIAL, D2_LOCAL, D2_CODPROD"
If lBatch
	cSQl += ",D2_LOTE"
EndIf

cSQL += " UNION SELECT B1_FILIAL, D3_CODPROD D5_CODPROD, D3_LOCAL D5_LOCAL,'' D5_DTFABRI,'' D5_DTVALID,CASE WHEN F5_TIPO = '2' THEN '2' ELSE '1' END D5_TIPO, B1_TIPO"
If lBatch
	cSQl += ",D3_LOTE D5_LOTE"
EndIf
cSQL += 	",SUM(D3_QUANT) D5_QUANT,MAX(D3_NUMSEQ) D5_NUMSEQ," + SmCtrlFields("SD3", .F., "SD1", "MAX") + ", RIGHT(30000000000000 + MAX(SD3.R_E_C_N_O_), 14) R_E_C_N_O_"
cSQL += 	",MAX(B1_DESCRI) B1_DESCRI, MAX(B1_CODUM) B1_CODUM, MAX(B1_ATIVO) B1_ATIVO"
cSQL += 	",0 D5_VALOR,SUM(D3_CUSTO1) D5_CUSTO, MAX(B1_CODGRP) B1_CODGRP, MAX(BM_DESCRI) BM_DESCRI"
cSQL += 	" FROM SD3 INNER JOIN SF5 ON " + SmSubRegFil("SF5",, "SD3")
cSQL += 		" and F5_CODTM = D3_CODTM and SD3.D_E_L_E_T_ = ''"
cSQl +=		" &LEFT_SB1(SD3, D3_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
Calcar("SD3", "D3_CODPROD", "D3_LOTE", "D3_EMISSAO", "D3_NUMSEQ", cSQLDate)
cSQL += " and B1_TIPO <= '5'"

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

cSQL += " GROUP BY B1_FILIAL,D3_LOCAL,D3_CODPROD,CASE WHEN F5_TIPO = '2' THEN '2' ELSE '1' END"
If lBatch
	cSQl += ",D3_LOTE"
EndIf

cSQL += " UNION SELECT B1_FILIAL,B9_CODPROD D5_CODPROD, B9_LOCAL D5_LOCAL,'' D5_DTFABRI,'' D5_DTVALID,'0' D5_TIPO, B1_TIPO"
If lBatch
	cSQl += ",B9_LOTE D5_LOTE"
EndIf
cSQL +=		",SUM(B9_QINI) D5_QUANT,'0' D5_NUMSEQ," + SmCtrlFields("SB9", .F., "SD1", "MAX") + ", RIGHT(200000000000000+MAX(SB9.R_E_C_N_O_), 14)"
cSQL += 	",MAX(B1_DESCRI) B1_DESCRI, MAX(B1_CODUM) B1_CODUM, MAX(B1_ATIVO) B1_ATIVO"
cSQL += 	",0 D5_VALOR,0 D5_CUSTO,MAX(B1_CODGRP) B1_CODGRP,MAX(BM_DESCRI) BM_DESCRI"
cSQL += " FROM SB9"
cSQL += " &LEFT_SB1(SB9, B9_CODPROD) &LEFT_SBM(SB1, B1_CODGRP)"
cSQL += " OUTER APPLY (SELECT MAX(MSB9.B9_DATA) MAXDATA FROM SB9 MSB9 WHERE "
cSQl +=			SmSubRegFil("SB9",, "SB9", .T., "MSB9")
cSQL +=			" and MSB9.B9_CODPROD = SB9.B9_CODPROD and MSB9.B9_LOTE = SB9.B9_LOTE"
cSQL +=			" and MSB9.B9_DATA <= " + cSQLDate + ") MSB9"
//Pegar o fechamento mais atual de cada lote do produto e somar. Este valor servirá de base para
//O saldo retornado
cSQL += " WHERE SB9.D_E_L_E_T_ = '' and B9_DATA = MAXDATA and B1_TIPO <= '5'"
cCond := {	{"productId", "B9_CODPROD"} ;
		,	{"productDescription", "B1_DESCRI"} ;
		,	{"warehouseId", "B9_LOCAL"} ;
		,	{"productBatch", "B9_LOTE"} ;
		,	{"manufacturingDate", "B9_DTFABRI"} ;
		,	{"expirationDate", "B9_DTVALID"} ;
}
cCond := SmApiGetComps(aQuery, cCond, "SD2")
If !Empty(cCond)
	cSQL += " and " + cCond
EndIf

cSQL += " GROUP BY B1_FILIAL,B9_LOCAL,B9_CODPROD"
If lBatch
	cSQl += ",B9_LOTE"
EndIf

cSQL += ") SD5 GROUP BY B1_FILIAL, D5_CODPROD"
If lBatch
	cSQL += ",D5_LOTE"
EndIf
cSQL += ") SD5 GROUP BY B1_FILIAL, D5_CODPROD
If lBatch
	cSQL += ",D5_LOTE"
EndIf
cSQL += ") SB1 &LEFT_SAH(SB1, B1_CODUM)"

Return cSQL

Static Function GetDate(aQuery)
Local nPos := aScan(aQuery, {|a| Upper(Left(a[1], 13)) == "DATE" })
Local cRet

If nPos > 0
	cRet := aQuery[nPos, 2]
EndIf

Return cRet

Static Function GetBatch(aQuery)
Local nPos := aScan(aQuery, {|a| Upper(Left(a[1], 13)) == "BYBATCH" })
Local lRet := .F.

If nPos > 0
	lRet := (Empty(aQuery[nPos, 2]) .Or. aQuery[nPos, 2] == "1")
EndIf

Return lRet

Static Function Calcar(cTab, cCodProd, cLote, cData, cNumSeq, cSQLDate)
Local cSQL := 	" OUTER APPLY (SELECT MAX(B9_DATA) FROM SB9 WHERE " + SmSubRegFil("SB9",, cTab)

cSQL +=				" and B9_CODPROD=" + cCodProd + " and B9_LOTE=" + cLote + " and B9_DATA<=" + cSQLDate +") SB9"
//Pegar os movimento posteriores de cada lote do produto e somar. Este valor servirá de base para
//O saldo retornado
cSQL += 	" WHERE " + cTab + ".D_E_L_E_T_='' and " + cData + "<=" + cSQLDate
cSQL +=		" and (B9_DATA IS NULL or " + cData + ">B9_DATA or (" + cData + "=B9_DATA and " + cNumSeq + "> B9_NUMSEQ))"

Return cSQL