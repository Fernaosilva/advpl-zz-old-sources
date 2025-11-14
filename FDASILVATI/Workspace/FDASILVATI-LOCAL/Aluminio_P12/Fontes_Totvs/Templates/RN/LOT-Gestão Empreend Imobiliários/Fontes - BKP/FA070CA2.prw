#Include "Rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FA070CA2 บAutor  ณ Ricardo Beraldo    บ Data ณ  28/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ - Atualiza os campos especificos do E5 no registro de      บฑฑ
ฑฑบ          ณ   cancelamento.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRotina    ณ FINA070 - Baixas a Receber                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Cia City de Desenvolvimento                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function FA070CA2()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza os campos especificos do E5 no registro de cancelamento ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	cQry := "SELECT E5.E5_CYPRINC,E5.E5_CYPRICE,E5.E5_CYACRES,E5.E5_CYCMATR,"
	cQry += "E5.E5_CYCMP,E5.E5_CYCMJ,E5.E5_CYCMFP,E5.E5_CYCMFJ"
	cQry += " FROM "+RetSqlName("SE5")+" E5"
	cQry += " WHERE E5.D_E_L_E_T_ <> '*' AND E5.E5_FILIAL = '" + xFilial("SE5") + "'"
	cQry += " AND E5.E5_PREFIXO = '" + _nEsE5_PREFIXO + "'" 
	cQry += " AND E5.E5_NUMERO  = '" + _nEsE5_NUMERO  + "'" 
	cQry += " AND E5.E5_PARCELA = '" + _nEsE5_PARCELA + "'" 
	cQry += " AND E5.E5_CLIFOR  = '" + _nEsE5_CLIFOR  + "'" 
	cQry += " AND E5.E5_LOJA    = '" + _nEsE5_LOJA    + "'" 
	cQry += " AND E5.E5_SEQ     = '" + _nEsE5_SEQ     + "'" 
	cQry += " AND E5.E5_TIPODOC = 'VL'"
	
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)
	
	SQL->(dbGoTop())
	While !SQL->(EOF())

		_cComando := "UPDATE " + RetSQLName("SE5")+" E5"
		_cComando += " SET E5.E5_CYPRINC = " + STR(SQL->E5_CYPRINC) + ","
		_cComando += " E5.E5_CYPRICE = "     + STR(SQL->E5_CYPRICE) + ","
		_cComando += " E5.E5_CYACRES = "     + STR(SQL->E5_CYACRES) + ","
		_cComando += " E5.E5_CYCMATR = "     + STR(SQL->E5_CYCMATR) + ","
		_cComando += " E5.E5_CYCMP   = "     + STR(SQL->E5_CYCMP)   + ","
		_cComando += " E5.E5_CYCMJ   = "     + STR(SQL->E5_CYCMJ)   + ","
		_cComando += " E5.E5_CYCMFP  = "     + STR(SQL->E5_CYCMFP)  + ","
		_cComando += " E5.E5_CYCMFJ  = "     + STR(SQL->E5_CYCMFJ) 
		_cComando += " WHERE E5.D_E_L_E_T_ <> '*' AND E5.E5_FILIAL = '" + xFilial("SE5") + "'"
		_cComando += " AND E5.E5_PREFIXO = '" + _nEsE5_PREFIXO + "'" 
		_cComando += " AND E5.E5_NUMERO  = '" + _nEsE5_NUMERO  + "'" 
		_cComando += " AND E5.E5_PARCELA = '" + _nEsE5_PARCELA + "'" 
		_cComando += " AND E5.E5_CLIFOR  = '" + _nEsE5_CLIFOR  + "'" 
		_cComando += " AND E5.E5_LOJA    = '" + _nEsE5_LOJA    + "'" 
		_cComando += " AND E5.E5_SEQ     = '" + _nEsE5_SEQ     + "'" 
		_cComando += " AND E5.E5_TIPODOC = 'ES'"		

		_nErro	:= TCSQLEXEC(_cComando)
		
		if _nErro = 0
			TCSQLEXEC('commit')
		EndIf
					
	   	SQL->(dbSkip()) 
	EndDo
	
	SQL->(DbCloseArea())
                     
Return(.T.)
