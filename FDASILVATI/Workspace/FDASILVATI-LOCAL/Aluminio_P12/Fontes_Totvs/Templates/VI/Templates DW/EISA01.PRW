#include "TbiConn.ch"
#include "TbiCode.ch"
#include "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ EISA01   ³ Autor ³ Business Intelligence   ³ Data ³ Ago/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Analise de Faturamento (Loja) - EISA01						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para clientes Microsiga                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function EISA01(ParamIXB)
Local bMsg, Alias
Private cTipo, _cEmpresa, _cFilial, _cDataIni, _cDataFim
Private _cArqEIS	:= "EISA001"

Alias	:= Alias()

If !Empty(Alias)
	cTipo := "M"
	If !Pergunte("EISA01")
		Return
	Endif
	_cEmpresa	:= cEmpAnt
	_cFilial	:= cFilAnt
	_cDataIni	:= Dtos(mv_par01)
	_cDataFim	:= Dtos(mv_par02)
Else
	cTipo		:= "A"
	_cEmpresa	:= ParamIXB[1]
	_cFilial	:= ParamIXB[2]
	_cDataIni	:= ParamIXB[3]
	_cDataFim	:= ParamIXB[4]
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

If TCCanOpen(_cArqEIS)
	TCDelFile(_cArqEIS)
EndIf

//While !SM0->(Eof()) .AND. (SM0->M0_CODIGO == _cEmpresa)
	If Len(_cQuery) > 2
		_cQuery	+= " UNION"
	EndIf
	_cQuery += " SELECT"
	_cQuery += " L1_FILIAL FILIAL, L1_NUM NUM, L2_PRODUTO PRODUTO, B1_DESC DESCPROD, BM_DESC GRUPO, L1_VEND VENDEDOR, A3_NOME NOMVEND,"
	_cQuery += " L1_CLIENTE CLIFOR, L1_LOJA LOJA, A1_NOME NOMCLIFOR, L1_PDV PDV, CONVERT(DATETIME,L1_EMISNF) EMISSAO, SUBSTRING(L1_EMISNF,5,2) MES,"
	_cQuery += " L1_HORA HORARIO, SUBSTRING(L1_HORA,1,2) HORA, L4_FORMA CONDPAG, CASE WHEN L4_FORMA = 'CC' THEN L4_ADMINIS ELSE '' END ADMINISTR,"
	_cQuery += " SUM(L2_VLRITEM) VALOR,"
	_cQuery	+= " SUM(L2_QUANT) QUANT,"
	_cQuery += " (SELECT COUNT(DISTINCT L1_PDV) FROM " + GETTAB("SL1",0) + " WHERE L1_PDV <> '' AND D_E_L_E_T_ <> '*') NUMPDV,"
	_cQuery += " ' ' AS D_E_L_E_T_"

	If !lProcessa		// soh executa na primeira vez
		_cQuery += " INTO " + _cArqEIS
	Endif
	_cQuery += " FROM " + GETTAB("SA1",0) + " SA1," + GETTAB("SA3",0) + " SA3," + GETTAB("SB1",0) + " SB1," + GETTAB("SBM",0) + " SBM,"
	_cQuery +=   GETTAB("SL1",0) + " SL1," + GETTAB("SL2",0) + " SL2," + GETTAB("SL4",0) + " SL4"

	_cQuery += " WHERE B1_COD = L2_PRODUTO"
	_cQuery	+= " AND B1_GRUPO = BM_GRUPO"
	_cQuery += " AND L1_CLIENTE = A1_COD"
	_cQuery += " AND L1_LOJA = A1_LOJA"
	_cQuery += " AND L1_VEND = A3_COD"
	_cQuery += " AND L1_NUM = L2_NUM"
	_cQuery += " AND L1_NUM = L4_NUM"
	_cQuery += " AND L1_PDV <> ''"
	_cQuery	+= " AND L1_EMISNF BETWEEN '" + _cDataIni + "' AND '" + _cDataFim + "'"
	_cQuery += " AND SA1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SA3.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SB1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SBM.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SL1.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SL2.D_E_L_E_T_ <> '*'"
	_cQuery += " AND SL4.D_E_L_E_T_ <> '*'"
	If GETTAB("SA1",1) == "E"
		_cQuery += " AND A1_FILIAL = '" + SM0->M0_CODFIL + "'"		
	EndIf
	If GETTAB("SA3",1) == "E"
		_cQuery += " AND A3_FILIAL = '" + SM0->M0_CODFIL + "'"		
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
	_cQuery	+= " GROUP BY L1_FILIAL, L1_NUM, L2_PRODUTO, B1_DESC, BM_DESC, L1_VEND, A3_NOME,"
	_cQuery	+= " L1_CLIENTE, L1_LOJA, A1_NOME, L1_PDV, L1_EMISNF, L1_HORA, L4_FORMA, L4_ADMINIS"

	lProcessa := .T.

//	DbSelectArea("SM0")
//	DbSkip()
//End

If lProcessa
	_cQuery:= CHANGEQUERY(_cQuery)
	TcSQLExec(_cQuery)
Else
	ConOut("processamento nao executado")
Endif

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

User Function Tst_Lj01                    
   T_EISA01({'01','01','20010101','20050101'})	           
Return .T.
