#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

User Function LKGRP(_cGrupo,_cDataDe,_cDataAte,_cCampo)

// Variáveis usadas pelo programa.
Local _nValor := 0

// Montagem da Query. 
cQuery := "SELECT C7_NUM, C7_ITEM, C7_EMISSAO, C7_PRODUTO, B1_TIPO,B1_GRUPO, C7_DESCRI, C7_TOTAT FROM " + RetSqlName("SC7") + " SC7 " 
cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 "  
cQuery += "ON SB1.B1_COD=SC7.C7_PRODUTO"
cQuery += "WHERE SB1.B1_TIPO<>'MP' AND"
cQuery += "SC7.C7_EMISSAO >= '"+_cDataDe+"' AND"
cQuery += "SC7.C7_EMISSAO <= '"+_cDataAte+"' AND"
cQuery += "LEFT(SB1.B1_GRUPO,2)='"+_cGrupo+"' "
cQuery += "OREDER BY SC7.C7_EMISSAO"

// Query usada com exemplo 
/*cQuery := "SELECT D2_FILIAL, SUM("+_cCampo+") TOTAL FROM " + RetSqlName("SD2") + " SD2"
cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON"
cQuery += " SF4.F4_FILIAL=SD2.D2_FILIAL AND"
cQuery += " SF4.F4_CODIGO=SD2.D2_TES"
cQuery += " WHERE"
cQuery += " SD2.D2_EMISSAO >='"+_cDataDe+"' AND SD2.D2_EMISSAO <= '"+_cDataAte+"' AND"
cQuery += " LEFT(SD2.D2_GRUPO,2)='"+_cGrupo+"' AND"
cQuery += " SF4.F4_DUPLIC='S' AND"
cQuery += " SD2.D_E_L_E_T_=' ' AND"
cQuery += " SF4.D_E_L_E_T_=' '"
cQuery += " GROUP BY D2_FILIAL" */

// Execução da query.
TcQuery cQuery Alias TSC7 New
TSC7->(dbGoTop())

// Atribui a _nValor caso haja registro na tabela temporária.
If !Eof()
	_nValor := TSD2->TOTAL
EndIf

// Fecha tabela temporária.
dbclosearea("TSD2")

// Fim do programa.
Return(_nValor)