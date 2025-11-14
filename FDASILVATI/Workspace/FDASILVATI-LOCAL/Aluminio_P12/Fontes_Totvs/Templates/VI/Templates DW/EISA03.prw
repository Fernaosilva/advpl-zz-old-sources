#include "TbiConn.ch"
#include "TbiCode.ch"
#include "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EISA03   ³ Autor ³ Business Intelligence   ³ Data ³ Ago/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analise de Financeiro  (Loja) - EISA03						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para clientes Microsiga                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function EISA03(ParamIXB)
Local bMsg, Alias
Private cTipo, _cEmpresa, _cFilial
Private _cArqEIS	:= "EISA003"

Alias	:= Alias()

If !Empty(Alias)
	cTipo := "M"
	If !Pergunte("EISA03")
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ APROC    ³ Autor ³ Business Intelligence   ³ Data ³ Mai/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria rotina em SQL                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function aPROC(bMsg)
Local _cQuery	:= ""
Local lProcessa	:= .F.

DbSelectArea("SM0")
DbSetOrder(1)
DbSeek(_cEmpresa)

If TCCanOpen("EISTMP2")
	TCDelFile("EISTMP2")
EndIf

While !SM0->(Eof()) .AND. (SM0->M0_CODIGO == _cEmpresa)
	_cQuery += " SELECT DISTINCT"
	_cQuery += " E1_FILIAL FILIAL, 'R' TIPO, SUBSTRING(E1_VENCREA,5,2) MES, E1_CLIENTE CLIFOR, E1_LOJA LOJA, A1_NOME NOMCLIFOR, L4_FORMA CONDPAG,"
	_cQuery += " CASE WHEN L4_FORMA = 'CC' THEN L4_ADMINIS ELSE '' END ADMINISTR,"
	_cQuery += " CONVERT(DATETIME,E1_EMISSAO) EMISSAO, CAST(CONVERT(DATETIME,E1_VENCREA) - CONVERT(DATETIME, E1_EMISSAO) AS INT) AS DIASREC,"
	_cQuery	+= " CONVERT(DATETIME,E1_VENCREA) VENCREA, 0 AS DIASPAG,"
	_cQuery += " E1_VALOR AS VALORAREC,"
	_cQuery += " E1_SALDO AS SALDOREC,"
	_cQuery	+= " CASE WHEN E1_TIPO = 'CH' THEN E1_VALOR ELSE 0 END AS VALCHEQUE,"
	_cQuery += " CASE WHEN E1_TIPO = 'CH'"
		_cQuery += " THEN (SELECT DISTINCT CASE WHEN E1_SALDO = 0 AND EF_DTREPRE <> '' THEN EF_VALOR ELSE 0 END FROM " + GETTAB("SE1",0) + ", " + GETTAB("SEF",0)
		_cQuery += " WHERE EF_PREFIXO = SE1.E1_PREFIXO AND EF_TITULO = SE1.E1_NUM AND EF_PARCELA = SE1.E1_PARCELA"
		_cQuery += " AND EF_PREFIXO = E1_PREFIXO AND EF_TITULO = E1_NUM AND EF_PARCELA = E1_PARCELA"
		_cQuery += " AND " + GETTAB("SE1",0) + ".D_E_L_E_T_ <> '*' AND "  + GETTAB("SEF",0) + ".D_E_L_E_T_ <> '*' ) ELSE 0 END AS CHQDEV,"
	_cQuery += " CASE WHEN E1_TIPO = 'CH'"
		_cQuery += " THEN (SELECT DISTINCT CASE WHEN E1_SALDO = 0 AND EF_DTREPRE < '" + Dtos(dDatabase) + "' THEN EF_VALOR ELSE 0 END FROM " + GETTAB("SE1",0) + ", " + GETTAB("SEF",0)
		_cQuery += " WHERE EF_PREFIXO = SE1.E1_PREFIXO AND EF_TITULO = SE1.E1_NUM AND EF_PARCELA = SE1.E1_PARCELA"
		_cQuery += " AND EF_PREFIXO = E1_PREFIXO AND EF_TITULO = E1_NUM AND EF_PARCELA = E1_PARCELA"
		_cQuery += " AND " + GETTAB("SE1",0) + ".D_E_L_E_T_ <> '*' AND "  + GETTAB("SEF",0) + ".D_E_L_E_T_ <> '*' ) ELSE 0 END AS CHQDEV2,"
	_cQuery	+= " 0 AS VALPAGAR,"
	_cQuery	+= " 0 AS SALDOPAGAR,"
	_cQuery += " ' ' AS D_E_L_E_T_"
	If !lProcessa		// soh executa na primeira vez
		_cQuery += " INTO EISTMP2"
	Endif
	_cQuery += " FROM " + GETTAB("SA1",0) + " SA1, " + GETTAB("SE1",0) + " SE1," + GETTAB("SL1",0) + " SL1, " + GETTAB("SL4",0) + " SL4 "
	_cQuery += " WHERE E1_CLIENTE = A1_COD"
	_cQuery	+= " AND E1_LOJA = A1_LOJA"
	_cQuery += " AND L1_DOC = E1_NUM"
	_cQuery += " AND L1_SERIE = E1_PREFIXO"
	_cQuery += " AND L1_NUM = L4_NUM"
	_cQuery += " AND L4_FORMA = E1_TIPO"
	_cQuery += " AND L4_DATA = E1_VENCTO"
	_cQuery += " AND E1_EMISSAO BETWEEN '" + Dtos(_dDataIni) + "' AND '" + Dtos(_dDataFim) + "'"
	_cQuery += " AND (E1_ORIGEM = 'LOJA010' OR E1_ORIGEM = 'LOJA220' OR E1_ORIGEM = 'LOJA701')"
	_cQuery += " AND SA1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SE1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SL1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SL4.D_E_L_E_T_ <> '*'"
	If GETTAB("SA1",1) == "E"
		_cQuery += " AND A1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SE1",1) == "E"
		_cQuery += " AND E1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SL1",1) == "E"
		_cQuery += " AND L1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SL4",1) == "E"
		_cQuery += " AND L4_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf

	_cQuery	+= " UNION"
	_cQuery += " SELECT DISTINCT"
	_cQuery += " E2_FILIAL FILIAL, 'P' TIPO, SUBSTRING(E2_VENCREA,5,2) MES, E2_FORNECE CLIFOR, E2_LOJA LOJA, A2_NOME NOMCLIFOR,"
	_cQuery += " 'A Pagar' CONDPAG, '' ADMINISTR, CONVERT(DATETIME,E2_EMISSAO) EMISSAO, 0 AS DIASREC,"
	_cQuery += " CONVERT(DATETIME,E2_VENCREA) VENCREA, CAST(CONVERT(DATETIME,E2_VENCREA) - CONVERT(DATETIME, E2_EMISSAO) AS INT) AS DIASPAG,"
	_cQuery += " 0 AS VALORAREC,"
	_cQuery += " 0 AS SALDOREC,"
	_cQuery	+= " 0 AS VALCHEQUE,"
	_cQuery +=  "0 AS CHQDEV,"
	_cQuery +=  "0 AS CHQDEV2,"
	_cQuery	+= " E2_VALOR AS VALPAGAR,"
	_cQuery	+= " E2_SALDO AS SALDOPAGAR,"
	_cQuery += " ' ' AS D_E_L_E_T_"
	_cQuery += " FROM " + GETTAB("SA2",0) + " SA2, " + GETTAB("SE2",0) + " SE2"
	_cQuery += " WHERE E2_FORNECE = A2_COD"
	_cQuery	+= " AND E2_LOJA = A2_LOJA"
	_cQuery += " AND E2_EMISSAO BETWEEN '" + Dtos(_dDataIni) + "' AND '" + Dtos(_dDataFim) + "'"
	_cQuery += " AND SA2.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SE2.D_E_L_E_T_ <> '*'"
	If GETTAB("SA2",1) == "E"
		_cQuery += " AND A2_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SE2",1) == "E"
		_cQuery += " AND E2_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	ConOut( "Preenchendo o EISTMP2")
	lProcessa := .T.

	DbSelectArea("SM0")
	DbSkip()
End

If lProcessa
	_cQuery:= CHANGEQUERY(_cQuery)
	TcSQLExec(_cQuery)

	If TCCanOpen("EISA003")
		TCDelFile("EISA003")
	EndIf
	_cQuery	:= " SELECT DISTINCT FILIAL, TIPO, MES, NOMCLIFOR, CONDPAG, ADMINISTR, EMISSAO, VENCREA,"

	_cQuery	+= " CASE WHEN SUM(VALORAREC) > 0 THEN (SELECT DISTINCT CASE WHEN SUM(DIASREC) / COUNT(*) > 0 THEN SUM(DIASREC) / COUNT(*) ELSE 1 END FROM EISTMP2 WHERE EIS.CONDPAG = CONDPAG)"
	_cQuery += " ELSE (SELECT CASE WHEN SUM(DIASPAG) / COUNT(*) > 0 THEN SUM(DIASPAG) / COUNT(*) ELSE 1 END FROM EISTMP2 WHERE EIS.CONDPAG = CONDPAG) END AS DIAS,"

	_cQuery	+= " CASE WHEN SUM(VALORAREC) > 0 THEN (SELECT DISTINCT CASE WHEN SUM(DIASREC) / COUNT(*) > 0 THEN SUM(DIASREC) / COUNT(*) ELSE 1 END FROM EISTMP2 WHERE EIS.CONDPAG = CONDPAG) ELSE 0 END AS DIASREC,"
	_cQuery	+= " CASE WHEN SUM(VALPAGAR) > 0  THEN (SELECT DISTINCT CASE WHEN SUM(DIASPAG) / COUNT(*) > 0 THEN SUM(DIASPAG) / COUNT(*) ELSE 1 END FROM EISTMP2 WHERE EIS.CONDPAG = CONDPAG) ELSE 0 END AS DIASPAG,"
	_cQuery	+= " SUM(VALORAREC) VALORAREC,"
	_cQuery	+= " SUM(SALDOREC) SALDOREC,"
	_cQuery	+= " SUM(CHQDEV) CHQDEV,"
	_cQuery	+= " SUM(CHQDEV2) CHQDEV2,"
	_cQuery	+= " SUM(VALPAGAR) AS VALPAGAR,"
	_cQuery	+= " SUM(SALDOPAGAR) AS SALDOPAGAR,"
	_cQuery	+= " ' ' AS D_E_L_E_T_"

	_cQuery	+= " INTO EISA003"
	_cQuery	+= " FROM EISTMP2 EIS"
	_cQuery	+= " GROUP BY FILIAL, TIPO, MES, NOMCLIFOR, CONDPAG, ADMINISTR, EMISSAO, VENCREA, D_E_L_E_T_"
	_cQuery	:= CHANGEQUERY(_cQuery)  
	ConOut( "Preenchendo o EISA003")
	TcSQLExec(_cQuery)
Else
	ConOut("processamento nao executado")
Endif

If TCCanOpen("EISTMP2")
	TCDelFile("EISTMP2")
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GETTAB   ³ Autor ³ Business Intelligence ³ Data ³ Mai/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna o nome da tabela atraves do SX2.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

User Function Tst_LJ03()
   T_EISA03({"01","01",ctod("01/01/2000"),ctod("01/01/2005")})
Return .T.