#include "TbiConn.ch"
#include "TbiCode.ch"
#include "rwmake.ch"
#include "topconn.ch"
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ EISA02   ≥ Autor ≥ Business Intelligence   ≥ Data ≥ Ago/2003 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Analise de Faturamento (Loja) - EISA02						≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Especifico para clientes Microsiga                           ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Template Function EISA02(ParamIXB)
Local bMsg, Alias
Private cTipo, _cEmpresa, _cFilial, _cDataIni, _cDataFim
Private _cArqEIS	:= "EISA002"

Alias	:= Alias()

If !Empty(Alias)
	cTipo := "M"
	If !Pergunte("EISA02")
		Return
	Endif
	_cEmpresa	:= cEmpAnt
	_cFilial	:= cFilAnt
	_dDataIni	:= mv_par01
	_dDataFim	:= mv_par02
Else
	cTipo		:= "A"
	_cEmpresa	:= ParamIXB[1]
	_cFilial	:= ParamIXB[2]
	_dDataIni	:= ParamIXB[3]
	_dDataFim	:= ParamIXB[4]
	Prepare Environment Empresa _cEmpresa Filial _cFilial
EndIf

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Inicializa variaveis                                                   ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
dDataIni        := dDataBase
cHoraIni        := Time()
bMsg := {|msg| MsProcTxt(msg)}

If cTipo == "M"
	MSAguarde({|| aProc(bMsg)}, "Processando . . . ")
Else
	aProc()
Endif

Return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ APROC    ≥ Autor ≥ Business Intelligence   ≥ Data ≥ Mai/2003 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Cria rotina em SQL                                           ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function aPROC(bMsg)
Local _cQuery	:= ""
Local lProcessa	:= .F.
Local _dData,_I

If TCCanOpen("EISTMP")
	TCDelFile("EISTMP")
EndIf
If TCCanOpen("EISTMP2")
	TCDelFile("EISTMP2")
EndIf
If TCCanOpen(_cArqEIS)
	TCDelFile(_cArqEIS)
EndIf

For _i := 1 to (_dDataFim - _dDataIni)
	DbSelectArea("SM0")
	DbSetOrder(1)
	DbSeek(_cEmpresa)

	_dData	:= _dDataIni + ( _i - 1 )
	ConOut(Dtos(_dData))
 	// insere os dados das vendas no arquivo EISTMP
	While !SM0->(Eof()) .AND. (SM0->M0_CODIGO == _cEmpresa)
		If Len(_cQuery) > 2
			_cQuery	+= " UNION"
		EndIf
		_cQuery += " SELECT "
		_cQuery += " L1_FILIAL FILIAL, L2_NUM NUM, CONVERT(DATETIME,L2_EMISSAO) PERIODO, SUBSTRING(L2_EMISSAO, 5,2) MES,"
		_cQuery += " L2_PRODUTO PRODUTO, B1_DESC DESCPROD,"
		_cQuery += " BM_DESC GRUPO, L1_CLIENTE CLIFOR, L1_LOJA LOJA, A1_NOME NOMCLIFOR, L1_PDV PDV, L4_FORMA CONDPAG,"
		_cQuery += " CASE WHEN L4_FORMA = 'CC' THEN L4_ADMINIS ELSE '' END ADMINISTR,"
		_cQuery += " SUM(L2_VLRITEM) VLRITEM,"
		_cQuery	+= " SUM(L2_QUANT) QUANT,"
		_cQuery += " ' ' AS D_E_L_E_T_"

		If !lProcessa		// soh executa na primeira vez
			_cQuery += " INTO EISTMP"
		Endif
		_cQuery += " FROM " + GETTAB("SA1",0) + " SA1, " + GETTAB("SB1",0) + " SB1, " + GETTAB("SBM",0) + " SBM, "
		_cQuery +=   GETTAB("SL1",0) + " SL1, " + GETTAB("SL2",0) + " SL2, " + GETTAB("SL4",0) + " SL4 "

		_cQuery += " WHERE B1_COD = L2_PRODUTO"
		_cQuery	+= " AND B1_GRUPO = BM_GRUPO"
		_cQuery += " AND L1_CLIENTE = A1_COD"
		_cQuery += " AND L1_LOJA = A1_LOJA"
		_cQuery += " AND L1_NUM = L2_NUM"
		_cQuery += " AND L1_NUM = L4_NUM"
		_cQuery += " AND L1_PDV <> ''"
		_cQuery	+= " AND L1_EMISNF = '" + Dtos(_dData) + "'" 
		_cQuery += " AND SA1.D_E_L_E_T_ <> '*'"
		_cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
		_cQuery += " AND SBM.D_E_L_E_T_ <> '*'"
		_cQuery += " AND SL1.D_E_L_E_T_ <> '*'"
		_cQuery += " AND SL2.D_E_L_E_T_ <> '*'"
		_cQuery += " AND SL4.D_E_L_E_T_ <> '*'"
		If GETTAB("SA1",1) == "E"
			_cQuery += " AND A1_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		If GETTAB("SB1",1) == "E"
			_cQuery += " AND B1_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		If GETTAB("SBM",1) == "E"
			_cQuery += " AND BM_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		If GETTAB("SL1",1) == "E"
			_cQuery += " AND L1_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		If GETTAB("SL2",1) == "E"
			_cQuery += " AND L2_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		If GETTAB("SL4",1) == "E"
			_cQuery += " AND L4_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery	+= " GROUP BY L1_FILIAL, L2_NUM, L2_ITEM, L2_EMISSAO, L2_PRODUTO, B1_DESC, BM_DESC, L1_VEND, L1_CLIENTE, L1_LOJA,"
		_cQuery	+= " A1_NOME, L1_PDV, L4_FORMA, L4_ADMINIS"

		lProcessa := .T.
		DbSelectArea("SM0")
		DbSkip()
	End

	DbSelectArea("SM0")
	DbSetOrder(1)
	DbSeek(_cEmpresa)

	If lProcessa
		lProcessa	:= .F.
		_cQuery:= CHANGEQUERY(_cQuery)
		TcSQLExec(_cQuery)

		If TCCanOpen("EISTMP2")
			TCDelFile("EISTMP2")
		EndIf
		// insere os dados das vendas no arquivo EISTMP2
		_cQuery	:= " SELECT FILIAL, PERIODO, MES, PRODUTO, DESCPROD, GRUPO, CLIFOR, LOJA, NOMCLIFOR, PDV, CONDPAG, ADMINISTR,"
		_cQuery	+= " SUM(VLRITEM) VLRITEM,"
		_cQuery	+= " SUM(QUANT) QUANT,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VALEST,"				// Tem que ser assim para o campo ser do tipo float
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VALEST2,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) QTDEST,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) QTDEST2,"
		_cQuery += " CONVERT(DECIMAL(10,4), 0) QTD_COMPRAS,"
		_cQuery += " CONVERT(DECIMAL(10,4), 0) VAL_COMPRAS, "
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VMD_Q1,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VMD_V1,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VMD_Q2,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VMD_V2,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) QTDPERDA,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VALPERDA,"
		_cQuery	+= " (SELECT COUNT(*) FROM " + GETTAB("SB1",0) + " WHERE B1_EISFLAG = '1' AND D_E_L_E_T_ <> '*') AS CADASTRADO,"
		_cQuery	+= " (SELECT COUNT(DISTINCT L2_PRODUTO) FROM " + GETTAB("SL2",0) + " WHERE L2_DOC <> ''"
			_cQuery	+= " AND L2_EMISSAO = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') AS VENDIDO,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) CUSTO,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) CUSTOVENDA,"
		_cQuery	+= " ' ' D_E_L_E_T_"
		_cQuery	+= " INTO EISTMP2"
		_cQuery	+= " FROM EISTMP "
		_cQuery	+= " GROUP BY FILIAL, PERIODO, MES, PRODUTO, DESCPROD, GRUPO, CLIFOR, LOJA, NOMCLIFOR, PDV,"	
		_cQuery	+= " CONDPAG, ADMINISTR, D_E_L_E_T_"
		_cQuery:= CHANGEQUERY(_cQuery)
		TcSQLExec(_cQuery)

	    // insere os dados totalizados (estoque, compras, etc) no arquivo EISTMP2
		_cQuery	:= " INSERT INTO EISTMP2"
		_cQuery	+= " (FILIAL, PERIODO, MES, PRODUTO, DESCPROD, GRUPO, CLIFOR, LOJA, NOMCLIFOR, PDV, CONDPAG,"
		_cQuery	+= " ADMINISTR, VLRITEM, QUANT, VALEST, VALEST2, QTDEST, QTDEST2, QTD_COMPRAS, VAL_COMPRAS, VMD_Q1, VMD_V1,"
		_cQuery	+= " VMD_Q2, VMD_V2, QTDPERDA, VALPERDA, CADASTRADO, VENDIDO, CUSTO, CUSTOVENDA, D_E_L_E_T_ )"

	    _cQuery	+= " SELECT FILIAL,"
		_cQuery	+= " CONVERT(DATETIME,'" + Dtos(_dData) + "') PERIODO, MES,"
	    _cQuery	+= " PRODUTO, DESCPROD, GRUPO, '' CLIFOR, '' LOJA, '' NOMCLIFOR, '' PDV, '' CONDPAG, '' ADMINISTR, 0 VLRITEM, 0 QUANT,"
		_cQuery += " (SELECT SUM(B2_VATU1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = PRODUTO AND D_E_L_E_T_ <> '*') VALEST,"
		_cQuery += " CASE WHEN SUM(VLRITEM) > 0 THEN (SELECT SUM(B2_VATU1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = PRODUTO AND D_E_L_E_T_ <> '*') ELSE 0 END VALEST2,"
		_cQuery += " (SELECT SUM(B2_QATU) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = PRODUTO AND D_E_L_E_T_ <> '*') AS QTDEST,"
		_cQuery += " CASE WHEN SUM(VLRITEM) > 0 THEN (SELECT SUM(B2_QATU) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = PRODUTO AND D_E_L_E_T_ <> '*') ELSE 0 END AS QTDEST2,"
		_cQuery += " (SELECT SUM(D1_QUANT) FROM " + GETTAB("SD1",0) + " WHERE D1_COD = PRODUTO AND D1_DTDIGIT = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') QTD_COMPRAS,"
		_cQuery += " (SELECT SUM(D1_TOTAL) FROM " + GETTAB("SD1",0) + " WHERE D1_COD = PRODUTO AND D1_DTDIGIT = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') VAL_COMPRAS,"
		// VMD do dia 01 ate o dia atual
		_cQuery	+= " (SELECT SUM(L2_QUANT) / " + Alltrim(Str(_dData - Stod(Substr(Dtos(_dData),1,6) + "01")))
			_cQuery	+= " FROM " + GETTAB("SL2",0) + " SL2 WHERE L2_PRODUTO = EISTMP.PRODUTO AND PDV <> ''"
			_cQuery	+= " AND L2_EMISSAO BETWEEN '" + Dtos(_dData - (_dData - Stod(Substr(Dtos(_dData),1,6) + "01" ))) + "' AND '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*'),"
		_cQuery	+= " (SELECT SUM(L2_VLRITEM) / " + Alltrim(Str(_dData - Stod(Substr(Dtos(_dData),1,6) + "01")))
			_cQuery	+= " FROM " + GETTAB("SL2",0) + " SL2 WHERE L2_PRODUTO = EISTMP.PRODUTO AND PDV <> ''"
			_cQuery	+= " AND L2_EMISSAO BETWEEN '" + Dtos(_dData - (_dData - Stod(Substr(Dtos(_dData),1,6) + "01" ))) + "' AND '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*'),"
		_cQuery	+= " (SELECT SUM(L2_QUANT) / 30"
			_cQuery	+= " FROM " + GETTAB("SL2",0) + " TMP WHERE L2_PRODUTO = EISTMP.PRODUTO AND PDV <> ''"
			_cQuery	+= " AND L2_EMISSAO BETWEEN '" + Dtos(_dData - 30) + "' AND '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*'),"
		_cQuery	+= " (SELECT SUM(L2_VLRITEM) / 30"
			_cQuery	+= " FROM " + GETTAB("SL2",0) + " TMP WHERE L2_PRODUTO = EISTMP.PRODUTO AND PDV <> ''"
			_cQuery	+= " AND L2_EMISSAO BETWEEN '" + Dtos(_dData - 30) + "' AND '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*'),"
		_cQuery	+= " CASE WHEN (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = PRODUTO AND D3_DOC = 'INVENT' AND D3_CF = 'RE0'"
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "' AND D3_ESTORNO = '' AND D_E_L_E_T_ <> '*') IS NULL THEN 0 "
			_cQuery	+= " ELSE (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = PRODUTO AND D3_DOC = 'INVENT' AND D3_CF = 'RE0'"
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "'"
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D3_ESTORNO = ''"
			_cQuery	+= " AND D_E_L_E_T_ <> '*') END"
			_cQuery	+= " - "
			_cQuery	+= " CASE WHEN (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = PRODUTO AND D3_DOC = 'INVENT' AND D3_CF = 'DE0'"
			_cQuery	+= " AND D3_ESTORNO = ''"
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "'" 
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D_E_L_E_T_ <> '*') IS NULL THEN 0 "
			_cQuery	+= " ELSE (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = PRODUTO AND D3_DOC = 'INVENT' AND D3_CF = 'DE0'"
			_cQuery	+= " AND D3_ESTORNO = ''"
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "'" 
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D_E_L_E_T_ <> '*') END"
			_cQuery	+= " AS QTDPERDA,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VALPERDA,"
		_cQuery	+= " (SELECT COUNT(*) FROM " + GETTAB("SB1",0) + " WHERE B1_EISFLAG = '1' AND D_E_L_E_T_ <> '*') AS CADASTRADO,"
		_cQuery	+= " (SELECT COUNT(DISTINCT L2_PRODUTO) FROM " + GETTAB("SL2",0) + " WHERE L2_DOC <> ''"
			_cQuery	+= " AND L2_EMISSAO = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') AS VENDIDO,"
		_cQuery += " (SELECT SUM(B2_CM1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = PRODUTO AND D_E_L_E_T_ <> '*') AS CUSTO,"
		_cQuery += " (SELECT SUM(B2_CM1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = PRODUTO AND D_E_L_E_T_ <> '*') * SUM(QUANT) AS CUSTOVENDA,"
		_cQuery	+= " ' '"
		_cQuery	+= " FROM EISTMP"
		_cQuery	+= " GROUP BY FILIAL, MES, PRODUTO, DESCPROD, GRUPO, PDV"
		TcSQLExec(_cQuery)
	    // insere os dados totalizados (estoque, compras, etc) no arquivo EISTMP2 para os registros ainda nao incluidos
		_cQuery	:= " INSERT INTO EISTMP2"
		_cQuery	+= " (FILIAL, PERIODO, MES, PRODUTO, DESCPROD, GRUPO, CLIFOR, LOJA, NOMCLIFOR, PDV, CONDPAG,"
		_cQuery	+= " ADMINISTR, VLRITEM, QUANT, VALEST, VALEST2, QTDEST, QTDEST2, QTD_COMPRAS, VAL_COMPRAS, VMD_Q1, VMD_V1,"
		_cQuery	+= " VMD_Q2, VMD_V2, QTDPERDA, VALPERDA, CADASTRADO, VENDIDO, CUSTO, CUSTOVENDA, D_E_L_E_T_ )"

	    _cQuery	+= " SELECT B1_FILIAL,"
		_cQuery	+= " CONVERT(DATETIME,'" + Dtos(_dData) + "') PERIODO, SUBSTRING('" + Dtos(_dData) + "',5,2) MES,"
	    _cQuery	+= " B1_COD, B1_DESC, BM_DESC, '' CLIFOR, '' LOJA, '' NOMCLIFOR, '' PDV, '' CONDPAG, '' ADMINISTR, 0 VLRITEM, 0 QUANT,"
		_cQuery += " (SELECT SUM(B2_VATU1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = SB1.B1_COD AND D_E_L_E_T_ <> '*') VALEST,"
		_cQuery += " CASE WHEN (SELECT SUM(L2_VLRITEM) FROM " + GETTAB("SL2",0) + " WHERE L2_PDV <> ''"
			_cQuery	+= " AND L2_EMISSAO = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') > 0"
			_cQuery	+= " THEN (SELECT SUM(B2_VATU1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = SB1.B1_COD AND D_E_L_E_T_ <> '*') ELSE 0 END VALEST2,"
		_cQuery += " (SELECT SUM(B2_QATU) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = SB1.B1_COD AND D_E_L_E_T_ <> '*') AS QTDEST,"
		_cQuery += " CASE WHEN (SELECT SUM(L2_VLRITEM) FROM " + GETTAB("SL2",0) + " WHERE L2_PDV <> ''"
			_cQuery	+= " AND L2_EMISSAO = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') > 0"
			_cQuery += " THEN (SELECT SUM(B2_QATU) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = SB1.B1_COD AND D_E_L_E_T_ <> '*') ELSE 0 END AS QTDEST2,"
		_cQuery += " (SELECT SUM(D1_QUANT) FROM " + GETTAB("SD1",0) + " WHERE D1_COD = SB1.B1_COD AND D1_DTDIGIT = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') QTD_COMPRAS,"
		_cQuery += " (SELECT SUM(D1_TOTAL) FROM " + GETTAB("SD1",0) + " WHERE D1_COD = SB1.B1_COD AND D1_DTDIGIT = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') VAL_COMPRAS,"
		// VMD do dia 01 ate o dia atual
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0),"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0),"
		// VMD do dia atual - 30
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0),"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0),"
		_cQuery	+= " CASE WHEN (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = SB1.B1_COD AND D3_DOC = 'INVENT' AND D3_CF = 'RE0'"
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "' AND D3_ESTORNO = '' AND D_E_L_E_T_ <> '*') IS NULL THEN 0 "
			_cQuery	+= " ELSE (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = SB1.B1_COD AND D3_DOC = 'INVENT' AND D3_CF = 'RE0'"
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "'"
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D3_ESTORNO = ''"
			_cQuery	+= " AND D_E_L_E_T_ <> '*') END"
			_cQuery	+= " - "
			_cQuery	+= " CASE WHEN (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = SB1.B1_COD AND D3_DOC = 'INVENT' AND D3_CF = 'DE0'"
			_cQuery	+= " AND D3_ESTORNO = ''"
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "'" 
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D_E_L_E_T_ <> '*') IS NULL THEN 0 "
			_cQuery	+= " ELSE (SELECT SUM(D3_QUANT) FROM " + GETTAB("SD3",0)
			_cQuery	+= " WHERE D3_COD = SB1.B1_COD AND D3_DOC = 'INVENT' AND D3_CF = 'DE0'"
			_cQuery	+= " AND D3_ESTORNO = ''"
			_cQuery	+= " AND D3_EMISSAO = '" + Dtos(_dData) + "'" 
			If GETTAB("SD3",1) == "E"
				_cQuery += " AND D3_FILIAL = '" + SM0->M0_CODFIL + "'"		
			EndIf
			_cQuery	+= " AND D_E_L_E_T_ <> '*') END"
			_cQuery	+= " AS QTDPERDA,"
		_cQuery	+= " CONVERT(DECIMAL(10,4), 0) VALPERDA,"
		_cQuery	+= " (SELECT COUNT(*) FROM " + GETTAB("SB1",0) + " WHERE B1_EISFLAG = '1' AND D_E_L_E_T_ <> '*') AS CADASTRADO,"
		_cQuery	+= " (SELECT COUNT(DISTINCT L2_PRODUTO) FROM " + GETTAB("SL2",0) + " WHERE L2_DOC <> ''"
			_cQuery	+= " AND L2_EMISSAO = '" + Dtos(_dData) + "' AND D_E_L_E_T_ <> '*') AS VENDIDO,"
		_cQuery += " (SELECT SUM(B2_CM1) FROM " + GETTAB("SB2",0) + " WHERE B2_COD = SB1.B1_COD AND D_E_L_E_T_ <> '*') AS CUSTO,"
		_cQuery += " 0 ,"
		_cQuery	+= " ' '"
		_cQuery	+= " FROM " + GETTAB("SB1",0) + " SB1, " + GETTAB("SBM",0) + " SBM"
		_cQuery	+= " WHERE B1_COD NOT IN (SELECT PRODUTO FROM EISTMP WHERE SB1.B1_COD = PRODUTO GROUP BY PRODUTO)"
		_cQuery	+= " AND B1_GRUPO = BM_GRUPO"
		_cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
		_cQuery += " AND SBM.D_E_L_E_T_ <> '*'"
		If GETTAB("SB1",1) == "E"
			_cQuery += " AND B1_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		If GETTAB("SBM",1) == "E"
			_cQuery += " AND BM_FILIAL = '" + SM0->M0_CODFIL + "'"		
		EndIf
		_cQuery	+= " GROUP BY B1_FILIAL, B1_COD, B1_DESC, B1_GRUPO, BM_DESC"
		TcSQLExec(_cQuery)

		_cQuery	:= " UPDATE EISTMP2 SET VALPERDA = QTDPERDA * CUSTO"
		TcSQLExec(_cQuery)
		
		If TCCanOpen(_cArqEIS)
			_cQuery	:= " INSERT INTO " + _cArqEIS + " SELECT * FROM EISTMP2"
		Else
			_cQuery	:= " SELECT * INTO " + _cArqEIS + " FROM EISTMP2"
		Endif
		TcSQLExec(_cQuery)
		_cQuery	:= ""
		
	Else
		ConOut("processamento nao executado")
	Endif

	If TCCanOpen("EISTMP")
		TCDelFile("EISTMP")
	EndIf
	If TCCanOpen("EISTMP2")
		TCDelFile("EISTMP2")
	EndIf
Next

Return

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ GETTAB   ≥ Autor ≥ Business Intelligence ≥ Data ≥ Mai/2003 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Retorna o nome da tabela atraves do SX2.                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Especifico para Clientes Microsiga                         ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GETTAB(cAlias,nTipo)

Local cIndexX2 := CriaTrab(nil,.f.)

DbUseArea(.T., "DBFCDX", "SX2" + _cEmpresa + "0", "SX2TMP",.T.,.T.)
DbSelectArea("SX2TMP")
IndRegua("SX2TMP",cIndexX2,"X2_CHAVE",,,,.F.)

DbSeek(cAlias)
If nTipo == 0
	cRetorno	:= Alltrim(X2_ARQUIVO)
Else
	cRetorno	:= X2_MODO
Endif

DbCloseArea()

Return(cRetorno)

User Function Tst_Lj02
   T_EISA02({'99','01',CTOD('01/01/2002'),CTOD('01/01/2005')})	           
Return .T.
