#Include "Rwmake.ch"
#include "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPto Entrad³ SD1100I  º Autor ³  Ricardo Beraldo   º Data ³  14/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualizar a tabela de Movimentacao de Custos (LFB), a par- º±±
±±º          ³ tir do Documento de Entrada, quando existir amarracao com  º±±
±±º          ³ o cadastro de inventario (LE8).                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRotina    ³ MATA103 - Documento de Entrada                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Cia City de Desenvolvimento                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function SD1100I(aParam)
//Local _aArea   	:=	GetArea()
Private _cNumLFB	:=	GetSxeNum("LFB","LFB_NUMERO")
Private _cImovel	:=	Space(12)
//Local nRadTipo	:= 2
ConfirmSx8()
dbSelectArea("SD1")
SD1->(dbSetOrder(1))
If !Empty(SD1->D1_CYPROJE)
	_cDoc		:=	SD1->D1_DOC
	_cSerie		:=	SD1->D1_SERIE
	_cCodigo	:=	SD1->D1_COD
	_cDescri	:=	SD1->D1_CYDESCR
	_cTes		:=	SD1->D1_TES
	_cFornece	:=	SD1->D1_FORNECE
	_cLoja		:=	SD1->D1_LOJA
	_nQtde		:=	SD1->D1_QUANT
	_nVlUnit	:=	SD1->D1_VUNIT
	_nVlTotal	:=	SD1->D1_TOTAL
	_cImovel	:=	SD1->D1_CYPROJE
	_cTpCusto	:=	SD1->D1_CONTA
	_dData		:=	SD1->D1_EMISSAO
	_dDtDigit	:=	SD1->D1_DTDIGIT
	     
	// Somente atualiza quando o produto for caracterizado como Custo
	if alltrim(substr(_cTpCusto,1,1)) == "4" 	
		T_Etapa()
	EndIf
EndIf

If (ExistBlock("TPL_SD1100I"))
	ExecBlock("TPL_SD1100I",.F.,.F.,aParam)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ETAPA
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function Etapa()

Processa( {|| ProcEtapa() } , 'Atualizando Custo do Empreendimento...' )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
PROCESSA ETAPA
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcEtapa()

//Local nTipo	 := Iif(Inclui,2,1), _nContador := 0
Local _nErro := 0

ProcRegua(6)

IncProc("Verificando Empreendimento...")

dbSelectArea("LE8")
LE8->(dbSetOrder(1))
if dbSeek(xFilial("LE8") + Subs(_cImovel,1,1))
	
 	_nAreaTotal := LE8->LE8_AREA

	IncProc("Atualizando LOTES...")

	_nUltRec := 0	
	_cQry := "SELECT MAX(R_E_C_N_O_) ULTREC"
	_cQry += " FROM "+RetSqlName("LFB")+" ZB"
//	_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '"+xFilial("LE8")+"'"
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
	TRB2->(DbGoTop())
	_nUltRec := TRB2->ULTREC
	TRB2->(DbCloseArea())
			
	// ATUALIZA LOTE
	_cComando := "INSERT INTO " + RetSQLName("LFB")
	_cComando += " (LFB_FILIAL,LFB_PROJET,LFB_CUSTO,LFB_PRODUT,LFB_DESCRI,LFB_TES,LFB_DOC,LFB_SERIE,LFB_FORNEC,LFB_LOJA,LFB_EMISSA,LFB_DIGITA,LFB_TPCUST,LFB_OPERAC,LFB_NUMERO,LFB_TPLANC,R_E_C_N_O_)"		
	_cComando += "  SELECT LE8_FILIAL,LE8_COD,"
	If Inclui
		_cComando += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")," 
	Else
		_cComando += "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)," 
	EndIf
	_cComando += "'" + _cCodigo + "',"
	_cComando += "'" + _cDescri + "',"
	_cComando += "'" + _cTes + "',"
	_cComando += "'" + _cDoc + "',"
	_cComando += "'" + 	_cSerie + "',"
	_cComando += "'" + _cFornece + "',"
	_cComando += "'" + _cLoja + "',"
	_cComando += "'" + DTOS(_dData) + "',"
	_cComando += "'" + DTOS(_dDtDigit) + "',"
	_cComando += "'" + _cTpCusto + "',"
	_cComando += "'" + Iif(Inclui,"C","D") + "',"
	_cComando += "'" + _cNumLFB + "',"
	_cComando += "'A'," 
	_cComando += "(ROWNUM + " + ALLTRIM(STR(_nUltRec))+")" 
	_cComando += " FROM " + RetSQLName("LE8") 
	_cComando += " WHERE D_E_L_E_T_ <> '*' "
	_cComando += " AND LE8_FILIAL  = '" + xFilial("LE8") + "'"
	_cComando += " AND LENGTH(TRIM(LE8_COD)) > 2"
	_nErro := TCSQLEXEC(_cComando)


	IncProc("Atualizando ETAPAS...")


	// ATUALIZA ETAPA
	if _nErro = 0 
		_cQry := "  SELECT Z2.LE8_FILIAL,SUBSTR(TRIM(Z2.LE8_COD),1,2) COD,"
		if Inclui	
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ") CUSTO" 
		Else	   
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1) CUSTO" 
		EndIf
		_cQry += " FROM " + RetSQLName("LE8") + " Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LENGTH(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " GROUP BY Z2.LE8_FILIAL, SUBSTR(TRIM(Z2.LE8_COD),1,2)"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB1", .F., .T.)
		TRB1->(DbGoTop())

  		_nUltRec := 0		
		_cQry := "SELECT MAX(R_E_C_N_O_) ULTREC"
		_cQry += " FROM "+RetSqlName("LFB")+" ZB"
//		_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '"+xFilial("LE8")+"'"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nUltRec := TRB2->ULTREC
		TRB2->(DbCloseArea())

		Do While !TRB1->(Eof())
			_nUltRec += 1
	
			_cComando := "INSERT INTO " + RetSQLName("LFB")
			_cComando += " (LFB_FILIAL,LFB_PROJET,LFB_CUSTO,LFB_PRODUT,LFB_DESCRI,LFB_TES,LFB_DOC,LFB_SERIE,LFB_FORNEC,LFB_LOJA,LFB_EMISSA,LFB_DIGITA,LFB_TPCUST,LFB_OPERAC,LFB_NUMERO,LFB_TPLANC,R_E_C_N_O_)"
			_cComando += " VALUES ('" + TRB1->LE8_FILIAL + "',"
			_cComando += "'" + TRB1->COD + "',"		
			_cComando += ALLTRIM(STR(TRB1->CUSTO)) + ","		
			_cComando += "'" + _cCodigo + "',"
			_cComando += "'" + _cDescri + "',"
			_cComando += "'" + _cTes + "',"
			_cComando += "'" + _cDoc + "',"
			_cComando += "'" + 	_cSerie + "',"
			_cComando += "'" + _cFornece + "',"
			_cComando += "'" + _cLoja + "',"
			_cComando += "'" + DTOS(_dData) + "',"
			_cComando += "'" + DTOS(_dDtDigit) + "',"
			_cComando += "'" + _cTpCusto + "',"
			_cComando += "'" + Iif(Inclui,"C","D") + "',"
			_cComando += "'" + _cNumLFB + "',"
			_cComando += "'A'," 
			_cComando += ALLTRIM(STR(_nUltRec)) + ")"
			_nErro := TCSQLEXEC(_cComando)
		
			TRB1->(DbSkip())
		
		EndDo	
		TRB1->(DbCloseArea())	
    EndIf
                                            

	IncProc("Atualizando EMPREENDIMENTO...")

	// ATUALIZA EMPREENDIMENTO
	if _nErro = 0 
		_cQry := "  SELECT Z2.LE8_FILIAL,SUBSTR(TRIM(Z2.LE8_COD),1,1) COD,"
		if Inclui	
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ") CUSTO" 
		Else	   
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1) CUSTO" 
		EndIf
		_cQry += " FROM " + RetSQLName("LE8") + " Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LENGTH(TRIM(Z2.LE8_COD)) = 2"
		_cQry += " GROUP BY Z2.LE8_FILIAL, SUBSTR(TRIM(Z2.LE8_COD),1,1)"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB1", .F., .T.)
		TRB1->(DbGoTop())
   	
		_nUltRec := 0	
		_cQry := "SELECT MAX(R_E_C_N_O_) ULTREC"
		_cQry += " FROM "+RetSqlName("LFB")+" ZB"
//		_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '"+xFilial("LE8")+"'"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nUltRec := TRB2->ULTREC
		TRB2->(DbCloseArea())

   		Do While !TRB1->(Eof())
			_nUltRec += 1
	
			_cComando := "INSERT INTO " + RetSQLName("LFB")
			_cComando += " (LFB_FILIAL,LFB_PROJET,LFB_CUSTO,LFB_PRODUT,LFB_DESCRI,LFB_TES,LFB_DOC,LFB_SERIE,LFB_FORNEC,LFB_LOJA,LFB_EMISSA,LFB_DIGITA,LFB_TPCUST,LFB_OPERAC,LFB_NUMERO,LFB_TPLANC,R_E_C_N_O_)"
			_cComando += " VALUES ('" + TRB1->LE8_FILIAL + "',"
			_cComando += "'" + TRB1->COD + "',"		
			_cComando += ALLTRIM(STR(TRB1->CUSTO)) + ","		
			_cComando += "'" + _cCodigo + "',"
			_cComando += "'" + _cDescri + "',"
			_cComando += "'" + _cTes + "',"
			_cComando += "'" + _cDoc + "',"
			_cComando += "'" + 	_cSerie + "',"
			_cComando += "'" + _cFornece + "',"
			_cComando += "'" + _cLoja + "',"
			_cComando += "'" + DTOS(_dData) + "',"
			_cComando += "'" + DTOS(_dDtDigit) + "',"
			_cComando += "'" + _cTpCusto + "',"
			_cComando += "'" + Iif(Inclui,"C","D") + "',"
			_cComando += "'" + _cNumLFB + "',"
			_cComando += "'A'," 
			_cComando += ALLTRIM(STR(_nUltRec)) + ")"
			_nErro := TCSQLEXEC(_cComando)
		
			TRB1->(DbSkip())
		
		EndDo	
		TRB1->(DbCloseArea())	
	EndIf
	
	IncProc("Atualizando SALDO DE CUSTO...")
	
	// ATUALIZA CUSTO DO Z2
	if _nErro = 0 
		_cComando := "UPDATE " + RetSQLName("LE8")
		if Inclui	
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)," 
		EndIf
		_cComando += " WHERE LE8_FILIAL = '" + xFilial("LE8") + "'"
		_cComando += " AND D_E_L_E_T_ <> '*' "
		_nErro := TCSQLEXEC(_cComando)			
	EndIf   
         
	If _nErro = 0
		_cComando := "UPDATE " + RetSQLName("LE8")
		_cComando += " SET LE8_CUSINI = LE8_CUSTO"
		_cComando += " WHERE LE8_FILIAL = '" + xFilial("LE8") + "'"
		_cComando += " AND D_E_L_E_T_ <> '*' "
		_cComando += " AND LE8_CUSINI = 0"
		_nErro := TCSQLEXEC(_cComando)
   	EndIf
   	                                                              
	IncProc("Fim de Processamento...")

	If _nErro = 0  
		TCSQLEXEC("commit")	
	Else
		TCSQLEXEC("rollback")	
		Alert("ATENÇÃO: ERRO - Custo NÃO atualizado!")
	EndIf                                                               
	
	LE8->(MsunLock())
	LFB->(MsunLock())

EndIf

	
Return         
