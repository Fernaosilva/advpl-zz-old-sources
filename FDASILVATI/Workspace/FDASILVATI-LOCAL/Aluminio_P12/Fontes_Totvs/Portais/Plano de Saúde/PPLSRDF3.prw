#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSF3BA9  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 do cid												  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user function PLSF3BA9()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3]
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BA9"
LOCAL cCampos	:= "BA9_CODDOE,BA9_ABREVI"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BA9_CODDOE, BA9_ABREVI, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BA9_CODDOE LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BA9_ABREVI LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLF3BR8C  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 da Tabela Padrao - consulta							  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLF3BR8C()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3] //cCodPadSSol
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BR8"
LOCAL cCampos	:= "BR8_CODPSA,BR8_DESCRI"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BR8_CODPSA, BR8_DESCRI, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND BR8_TPPROC = '0' "
cSql += "	   AND D_E_L_E_T_ = '' "
cSql += "	   AND BR8_BENUTL <> '0' "

If BR8->( FieldPos("BR8_CONSUL") ) > 0
	cSql += " AND BR8_CONSUL = '1' "
EndIf

If BR8->(FieldPos("BR8_TPCONS")) > 0
	cSql += " AND BR8_TPCONS IN('1','2') "
EndIf

If !Empty(cVldGen)
	cSql += " AND BR8_CODPAD = '" + cVldGen + "' "
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BR8_CODPSA LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BR8_DESCRI LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLF3BR8P  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 da Tabela Padrao - Procedimentos						  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLF3BR8P()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3] //cCodPadSSol
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BR8"
LOCAL cCampos	:= "BR8_CODPSA,BR8_DESCRI"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BR8_CODPSA, BR8_DESCRI, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "
cSql += "	   AND BR8_TPPROC <> '5' "
cSql += "	   AND BR8_BENUTL <> '0' "

If !Empty(cVldGen)
	cSql += "	   AND BR8_CODPAD = '" + cVldGen + "' "
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BR8_CODPSA LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BR8_DESCRI LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLF3BR8O  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 da Tabela Padrao - OPM								  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLF3BR8O()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3] //cCodPadSSol
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BR8"
LOCAL cCampos	:= "BR8_CODPSA,BR8_DESCRI"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BR8_CODPSA, BR8_DESCRI, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "
cSql += "	   AND BR8_TPPROC = '5' "
cSql += "	   AND BR8_BENUTL <> '0' "

If !Empty(cVldGen)
	cSql += "	   AND BR8_CODPAD = '" + cVldGen + "' "
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BR8_CODPSA LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BR8_DESCRI LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSF3BSW  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 do Usuarios do Portal									  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLSF3BSW()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3]
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BSW"
LOCAL cCampos	:= "BSW_CODUSR,BSW_LOGUSR"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BSW_CODUSR,BSW_LOGUSR, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BSW_CODUSR LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BSW_LOGUSR LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSF3BI3  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 do Produto											  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLSF3BI3()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3]
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BI3"
LOCAL cCampos	:= "BI3_CODIGO,BI3_NREDUZ"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BI3_CODIGO,BI3_NREDUZ, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BI3_CODIGO LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BA9_NREDUZ LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSF3BCX  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 do Produto											  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLSF3BCX()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3]
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BCX"
LOCAL cCampos	:= "BCX_CODIGO,BCX_DESCRI"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BCX_CODIGO,BCX_DESCRI, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BCX_CODIGO LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BCX_DESCRI LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSF3BC9  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 do CEP												  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLSF3BC9()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3]
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAliasBC9	:= "BC9"
LOCAL cAliasB18	:= "B18"
LOCAL cAliasBID	:= "BID"
LOCAL cCampos	:= "BC9_CEP,BC9_END"
LOCAL cRetGat	:= "BC9_TIPLOG|BC9_END|BID_EST|BC9_CODMUN|BC9_BAIRRO"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BC9_CEP,BC9_TIPLOG,B18_DESCRI,BC9_END,BC9_BAIRRO,BC9_CODMUN,BID_DESCRI,BID_EST, " + cAliasBC9 + ".R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAliasBC9)+ " " + cAliasBC9 + ", " + RetSQLName(cAliasB18) + " " + cAliasB18 + ", " + RetSQLName(cAliasBID) + " " + cAliasBID
cSql += "	 WHERE " + cAliasBC9 + "_FILIAL = '" + xFilial(cAliasBC9) + "' "
cSql += "	   AND " + cAliasBC9 + ".D_E_L_E_T_ = '' "
cSql += "	   AND B18_FILIAL = BC9_FILIAL "
cSql += "	   AND B18_CODIGO = BC9_TIPLOG "
cSql += "	   AND " + cAliasB18 + ".D_E_L_E_T_ = '' "
cSql += "	   AND BID_FILIAL = BC9_FILIAL "
cSql += "	   AND BID_CODMUN = BC9_CODMUN "
cSql += "	   AND " + cAliasBID + ".D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BC9_CEP LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BC9_END LIKE '" + cBusca + "%' "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Referente ao gatilho
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		Case cTpBusca == "3"
	 		cSql += " AND BC9_CEP = '" + cBusca + "' "
	EndCase
EndIf
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAliasBC9,cCampos,cSql,cRetGat} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSF3BA1  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 do Usuario											  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLSF3BA1()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2]
LOCAL cVldGen 	:= paramixb[3]
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cCodLWeb	:= paramixb[5]
LOCAL nTpPor	:= paramixb[6]
LOCAL cAlias	:= "BA1"
LOCAL cAliasAux	:= Iif( nTpPor==2 ,"B40" ,"B49")
LOCAL cCampos	:= "BA1_BENEFI|Matricula|@!|17|C,BA1_NOMUSR"
LOCAL cSql 		:= ""
LOCAL cPlusW	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BA1_CODINT||BA1_CODEMP||BA1_MATRIC||BA1_TIPREG||BA1_DIGITO AS BA1_BENEFI,BA1_CODEMP,BA1_NOMUSR," + RetSQLName(cAliaS) + ".R_E_C_N_O_ RECNO"
cSql += "  FROM " + RetSQLName(cAlias) + ", " + RetSQLName(cAliasAux)
cSql += " WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "   AND " + RetSQLName(cAlias) 	 +	".D_E_L_E_T_ = '' "
cSql += "   AND " + RetSQLName(cAliasAux) +	".D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Empresa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nTpPor == 2
	cSql += " AND B40_FILIAL = '" + xFilial(cAlias) + "' "
	cSql += " AND B40_CODUSR = '" + cCodLWeb + "' "
	cSql += " AND BA1_CODINT = B40_CODINT "
	cSql += " AND BA1_CODEMP = B40_CODEMP "
	cSql += " AND BA1_CONEMP = B40_NUMCON "
	cSql += " AND BA1_VERCON = B40_VERCON "
	cSql += " AND BA1_SUBCON = B40_SUBCON "
	cSql += " AND BA1_VERSUB = B40_VERSUB "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Somente familia
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !Empty(cVldGen)
		cSql += " AND BA1_TIPREG = '" + GetNewPar("MV_PLTRTIT","00") + "' "
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Contrato
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	B40->( DbSetOrder(1) )//B40_FILIAL + B40_CODUSR + B40_CODINT + B40_CODEMP + B40_NUMCON + B40_VERCON + B40_SUBCON + B40_VERSUB
	B40->( MsSeek( xFilial("B40") + cCodLWeb ) )

	While !B40->( Eof() ) .And. B40->B40_CODUSR == cCodLWeb
		If Empty( B40->(B40_SUBCON+B40_VERSUB) ) .And. At( B40->(B40_SUBCON+B40_VERSUB),cPlusW) == 0
			cPlusW += "'" + B40->(B40_CODEMP+B40_NUMCON+B40_VERCON) + "',"
		EndIf
	B40->( DbSkip() )
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Where
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !Empty(cPlusW)
		cSql += " UNION "

		cSql += "SELECT BA1_CODINT||BA1_CODEMP||BA1_MATRIC||BA1_TIPREG||BA1_DIGITO AS BA1_BENEFI,BA1_CODEMP,BA1_NOMUSR," + RetSQLName(cAlias) + ".R_E_C_N_O_ RECNO"
		cSql += "  FROM " + RetSQLName(cAlias) + ", " + RetSQLName(cAliasAux)
		cSql += " WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
		cSql += "   AND " + RetSQLName(cAlias) 	 +	".D_E_L_E_T_ = '' "
		cSql += "   AND " + RetSQLName(cAliasAux) +	".D_E_L_E_T_ = '' "

		cSql += "   AND B40_FILIAL = '" + xFilial(cAlias) + "' "
		cSql += "   AND B40_CODUSR = '" + cCodLWeb + "' "
		cSql += "   AND BA1_CODINT = B40_CODINT "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Somente familia
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If !Empty(cVldGen)
			cSql += "   AND BA1_TIPREG = '" + GetNewPar("MV_PLTRTIT","00") + "' "
		EndIf
		cSql += " AND BA1_CODEMP||BA1_CONEMP||BA1_VERCON IN(" + Left(cPlusW,Len(cPlusW)-1) + ") "
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Beneficiario
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ElseIf nTpPor == 3
	cSql += " AND B49_FILIAL = '" + xFilial(cAlias) + "' "
	cSql += " AND B49_CODUSR = '" + cCodLWeb + "' "
	cSql += " AND BA1_CODINT||BA1_CODEMP||BA1_MATRIC||BA1_TIPREG||BA1_DIGITO = B49_BENEFI "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Somente familia
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !Empty(cVldGen)
		cSql += " AND BA1_TIPREG = '" + GetNewPar("MV_PLTRTIT","00") + "' "
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BA1_CODINT||BA1_CODEMP||BA1_MATRIC||BA1_TIPREG||BA1_DIGITO LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BA1_NOMUSR LIKE '" + cBusca + "%' "
	EndCase
EndIf
cSql += " ORDER BY BA1_CODEMP,BA1_NOMUSR "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLF3BR8C  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 da Tabela Padrao - consulta							  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLF3BTQ()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL aBusca 	:= StrToArray( paramixb[2], '|' )
LOCAL aBuscaVin := StrToArray( paramixb[8], '|' )
LOCAL cVldGen 	:= paramixb[3] //cCodPadSSol
LOCAL nQtdReg 	:= paramixb[4]
LOCAL cAlias	:= "BTQ"
LOCAL cCampos	:= "BTQ_CDTERM,BTQ_DESTER"
LOCAL cSql 		:= ""
LOCAL cDatabase	:= DTOS(dDataBase)
PRIVATE cCodPad := ""
PRIVATE cCodPro := ""
PRIVATE aTabDup := PlsBusTerDup(SuperGetMv("MV_TISSCAB",.F.,"87"))
PRIVATE aErrVarVin := {.F., "", "", ""}
PRIVATE cQuery := ""
PRIVATE cVinc := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If (Alltrim(cVldGen) == '28' .OR. Alltrim(cVldGen) == '32') .and. !Empty(aBuscaVin) //Válida se está chamando a consulta F3 do campo Dente/Região ou Faces da guia Odonto
	
	if Len(aBuscaVin) >= 2
		//De-para TUSS/PROTHEUS para o código da tabela e do procedimento
		cCodPad	:= AllTrim(PLSVARVINC('87','BR4',aBuscaVin[1]))
		cCodPro	:= AllTrim(PLSVARVINC(aBuscaVin[1],'BR8', aBuscaVin[2], cCodPad+aBuscaVin[2],,aTabDup,@CCODPAD))
	EndIf
	
	//Verifica duplicidade
	PChkTabDup(@cCodPad,cCodPro,aBuscaVin[1])
	
	//Segue por dente/regiao
	If Alltrim(cVldGen) == '28'
		//Seeka a B05 para verificar dente/região atrelados ao procedimento da BR8
		B05->(DbSelectArea("B05"))
		B05->(DbSetOrder(1))
		If B05->( MsSeek(xFilial("B05")+ AllTrim(cCodPad) + AllTrim(cCodPro) ))
			While !B05->( Eof()) .AND. AllTrim(B05->B05_CODPAD) == AllTrim(cCodPad)  .AND. AllTrim(B05->B05_CODPSA) == AllTrim(cCodPro)
				cVinc := PLSVARVINC('28','B04',Alltrim(B05->B05_CODIGO)) //De-para Protheus/TUSS para incluir na query da consulta
				If !Empty(cVinc) .and. aErrVarVin[1] <> .T. //Valida se De-para existe e se não foi criticado por falta dele
					cQuery += "'"+cVinc + "'," //Caso exista adiciona a query
				EndIf
				B05->( DbSkip() )
			EndDo
		EndIf
		
		
		//Segue por Faces
	Elseif Alltrim(cVldGen) == '32' .and. Len(aBuscaVin) > 2
		//Seeka a BYL para verificar faces atrelados ao procedimento da BR8
		BYL->(DbSelectArea("BYL"))
		BYL->(DbSetOrder(1)) //BYL_FILIAL + BYL_CODPAD + BYL_CODPSA + BYL_CODIGO + BYL_TIPO + BYL_FACE
		If BYL->( MsSeek(xFilial("BYL")+ AllTrim(cCodPad) + Padr(AllTrim(cCodPro), TamSx3("BYL_CODPSA")[1] ) + Alltrim(aBuscaVin[3]) ))
			While !BYL->( Eof()) .AND. AllTrim(BYL->BYL_CODPAD) == AllTrim(cCodPad)  .AND. AllTrim(BYL->BYL_CODPSA) == AllTrim(cCodPro) .AND. AllTrim(BYL->BYL_CODIGO) == AllTrim(aBuscaVin[3])
				cVinc := PLSVARVINC('32','B09',Alltrim(BYL->BYL_FACE)) //De-para Protheus/TUSS para incluir na query da consulta
				If !Empty(cVinc) .and. aErrVarVin[1] <> .T. //Valida se De-para existe e se não foi criticado por falta dele
					cQuery += "'"+cVinc + "'," //Caso exista adiciona a query
				EndIf
				BYL->( DbSkip() )
			EndDo
		EndIf
	EndIf
	
	//Controle para querys em branco
	If !Empty(cQuery)
		cQuery := SubStr(cQuery, 1 , Len(cQuery)-1)
	Else
		cQuery := "''"
	EndIf
	
	cSql := "SELECT BTQ_CDTERM,BTQ_DESTER, R_E_C_N_O_ RECNO"
	cSql += "	 FROM " + RetSQLName(cAlias)
	cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' AND BTQ_VIGDE <= '" + DTOS(dDataBase) + "' "
	
	cSql += "		AND BTQ_CODTAB = '"+cVldGen+"'"
	cSql += "		AND BTQ_CDTERM IN ("+cQuery+")"
	cSql += "		AND (BTQ_VIGATE = '' OR BTQ_VIGATE >= '"+cDataBase+"')"
	cSql += "	   AND D_E_L_E_T_ = '' "
	
	If Len(aBusca) > 0
		cBusca := aBusca[1]
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Inclui a busca especifica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !Empty(cBusca)
		Do Case
		Case cTpBusca == "1"
			cSql += " AND UPPER (BTQ_CDTERM) LIKE '%" +  UPPER (cBusca) + "%' "
		Case cTpBusca == "2"
			cSql += " AND UPPER (BTQ_DESTER) LIKE '%" + UPPER (cBusca) + "%' "
		EndCase
	EndIf
	
Else
	
	cSql := "SELECT BTQ_CDTERM,BTQ_DESTER, R_E_C_N_O_ RECNO"
	cSql += "	 FROM " + RetSQLName(cAlias)
	cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' AND BTQ_VIGDE <= '" + DTOS(dDataBase) + "' "
	If Len(aBusca) == 1 // Se for passado apenas o codigo da tabela na TISS
		If /*Empty(aBusca[1]) .AND.*/ !Empty(cVldGen)
			cSql += " AND BTQ_CODTAB ='" + cVldGen  + "'"
		Else
			cSql += " AND BTQ_CODTAB ='" + aBusca[1]  + "'"
		EndIf
		
	Else // Caso contrario busca por tabela protheus e chave
		cSql += "	   AND ( ( BTQ_CODTAB IN (SELECT BTP_CODTAB FROM " + RetSQLName("BTP")
		cSql += "									 WHERE BTP_ALIAS='" + aBusca[1] + "'"
		cSql += "									 AND BTP_CHVTAB='" + aBusca[2] + "'"
		cSql += "									 AND D_E_L_E_T_ = '' ) ) "
		cSql += "	   OR    ( BTQ_CODTAB IN (SELECT BVL_CODTAB FROM " + RetSQLName("BVL")
		cSql += "									 WHERE BVL_ALIAS='" + aBusca[1] + "'"
		cSql += "									 AND BVL_CHVTAB='" + aBusca[2] + "'"
		cSql += "									 AND D_E_L_E_T_ = '' ) ) )"
	EndIf
	
	If cVldGen == '87'
		cSql += "	AND BTQ_CDTERM IN (" +Iif(!Empty(GETMV("MV_TABFIL")),GETMV("MV_TABFIL"), "''")+ ")"
	Endif
	cSql += "		AND (BTQ_VIGATE = '' OR BTQ_VIGATE >= '"+cDataBase+"')"
	cSql += "	   AND D_E_L_E_T_ = '' "
	
	If Len(aBusca) > 0
		cBusca := aBusca[1]
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Inclui a busca especifica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !Empty(cBusca)
		Do Case
		Case cTpBusca == "1"
			cSql += " AND UPPER (BTQ_CDTERM) LIKE '%" +  UPPER (cBusca) + "%' "
		Case cTpBusca == "2"
			cSql += " AND UPPER (BTQ_DESTER) LIKE '%" + UPPER (cBusca) + "%' "
		EndCase
	EndIf
	
EndIf



//cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )

//---------------------------------------------------------------------------------------
/*/{Protheus.doc} PF3BAU
Retorna a descrição do código de acreditações.

@Project	TRBNQV	 
@author	Lucas de Azevedo Nonato
@since		15/10/2015
@version	P11 
@Return	L
/*/
//---------------------------------------------------------------------------------------
User Function PF3BAU()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 		:= paramixb[2] 
LOCAL cVldGen 	:= paramixb[3] 
LOCAL nQtdReg 	:= paramixb[4]   
LOCAL cUser		:= paramixb[5]         
LOCAL cAlias		:= "BAU"                   
LOCAL cCampos		:= "BAU_CODIGO,BAU_NOME"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BAU_CODIGO,BAU_NOME, R_E_C_N_O_ RECNO" 

cSql += "	 FROM " + RetSQLName(cAlias)  

cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "

If cVldGen == 'ACR'
	cSql += " AND BAU_CODIGO IN(SELECT BSO_CODIGO FROM " + RetSQLName("BSO") + " WHERE BSO_CODUSR = " +"'" + cUser+ "' )" 
	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)    
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BAU_CODIGO LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BAU_NOME LIKE '" + cBusca + "%' "
	EndCase	               
EndIf	
cSql += " ORDER BY BAU_CODIGO "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLF3BR8P  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ F3 da Tabela Padrao - Procedimentos(com filtro por classe)³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PF3BR8CP()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 		:= paramixb[2] 
LOCAL cVldGen 	:= paramixb[3] //Field_CODPAD | Field_TPDES
LOCAL nQtdReg 	:= paramixb[4]           
LOCAL cAlias		:= "BR8"                   
LOCAL cCampos		:= "BR8_CODPSA,BR8_DESCRI"
LOCAL cSql 		:= ""
LOCAL aVldGen		:= 	StrToArray(StrTran(cVldGen,"|M",""), "|")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BR8_CODPSA, BR8_DESCRI, R_E_C_N_O_ RECNO" 
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "

If BR8->(FieldPos("BR8_EXPBEN")) > 0
	cSql += "	   AND BR8_EXPBEN = '1' "
EndIf

If !Empty(cVldGen) .AND. Len(aVldGen) > 0
	If Len(aVldGen) ==2
		If !Empty(aVldGen[1])
			cSql += "	   AND BR8_CODPAD = '" + aVldGen[1] + "' "
		EndIf
		If !Empty(aVldGen[2])
			cSql += "	   AND BR8_CLASSE = '" + aVldGen[2] + "' "
		EndIf
	Else
		If !Empty(aVldGen[1])
			cSql += "	   AND BR8_CLASSE = '" + aVldGen[1] + "' "
		EndIf		
	EndIf
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)    
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BR8_CODPSA LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BR8_DESCRI LIKE '" + cBusca + "%' "
	EndCase	               
EndIf	    
cSql += " ORDER BY 2 "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )


//---------------------------------------------------------------------------------------
/*/{Protheus.doc} PF3BA0
Retorna operadoras

@author		PLS TEAM
@since		15/10/2015
@version	P11 
/*/
//---------------------------------------------------------------------------------------
User Function PF3BA0()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2] 
LOCAL cVldGen 	:= paramixb[3] 
LOCAL nQtdReg 	:= paramixb[4]           
LOCAL cAlias	:= "BA0"                   
LOCAL cCampos	:= "BA0_CODOPE|Operadora|@!|4|C,,BA0_NOMINT"
LOCAL cSql 		:= ""

//Query para retornar dados do F3
cSql := "SELECT BA0_CODIDE||BA0_CODINT AS BA0_CODOPE,BA0_NOMINT, R_E_C_N_O_ RECNO" 
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND D_E_L_E_T_ = '' "

//Inclui a busca especifica
If !Empty(cBusca)    
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BA0_CODIDE||BA0_CODINT LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BA0_NOMINT LIKE '" + cBusca + "%' "
	EndCase	               
EndIf	
cSql += " ORDER BY BA0_CODIDE||BA0_CODINT "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )

//---------------------------------------------------------------------------------------
/*/{Protheus.doc} PF3BAUJ
Retorna rede de atendimento juridica

@author		PLS TEAM
@since		15/10/2015
@version	P11 
/*/
//---------------------------------------------------------------------------------------
User Function PF3BAUJ()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2] 
LOCAL cVldGen 	:= paramixb[3] 
LOCAL nQtdReg 	:= paramixb[4]           
LOCAL cAlias	:= "BAU"                   
LOCAL cCampos	:= "BAU_CODIGO,BAU_NOME"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BAU_CODIGO,BAU_NOME, R_E_C_N_O_ RECNO" 
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND BAU_TIPPE = 'J' "
cSql += "	   AND D_E_L_E_T_ = '' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)    
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BAU_CODIGO LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BAU_NOME LIKE '" + cBusca + "%' "
	EndCase	               
EndIf	
cSql += " ORDER BY BAU_CODIGO "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )


//---------------------------------------------------------------------------------------
/*/{Protheus.doc} PF3BAUF
Retorna rede de atendimento fisica

@author		PLS TEAM
@since		15/10/2015
@version	P11 
/*/
//---------------------------------------------------------------------------------------
User Function PF3BAUF()
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 	:= paramixb[2] 
LOCAL cVldGen 	:= paramixb[3] 
LOCAL nQtdReg 	:= paramixb[4]           
LOCAL cAlias	:= "BAU"                   
LOCAL cCampos	:= "BAU_CODIGO,BAU_NOME"
LOCAL cSql 		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT BAU_CODIGO,BAU_NOME, R_E_C_N_O_ RECNO" 
cSql += "	 FROM " + RetSQLName(cAlias)
cSql += "	 WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
cSql += "	   AND BAU_TIPPE = 'F' "
cSql += "	   AND D_E_L_E_T_ = '' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclui a busca especifica
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cBusca)    
	Do Case
		Case cTpBusca == "1"
	 		cSql += " AND BAU_CODIGO LIKE '" + cBusca + "%' "
		Case cTpBusca == "2"
	 		cSql += " AND BAU_NOME LIKE '" + cBusca + "%' "
	EndCase	               
EndIf	
cSql += " ORDER BY BAU_CODIGO "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cCampos,cSql} )

User Function PLF3PROF()

LOCAL cSql 		:= ""
LOCAL cAliasBB0	:= "BB0"
LOCAL cAliasBC1	:= "BC1"
LOCAL lFitrPSoli	:= GetNewPar("MV_PLSPRFS",.T.)//.T. filtra solicitantes pelo corpo clínico - .F.  lista todos
LOCAL lFitrPExec	:= GetNewPar("MV_PLSPRFX",.T.)//.T. filtra executantes pelo corpo clínico - .F.  lista todos
LOCAL cTpBusca 	:= paramixb[1]
LOCAL cBusca 		:= paramixb[2]
LOCAL aRdaInfo 	:= StrToArray( paramixb[3], '|' )
LOCAL nQtdReg 	:= paramixb[4]
LOCAl cCampoOri 	:= paramixb[7]
LOCAL cCampos		:= IIf(cCampoOri == "cProSol","BB0_CODIGO,BB0_NOME,BB0_CODSIG,BB0_NUMCR,BB0_ESTADO","BB0_CODIGO,BB0_NOME,BB0_CODSIG,BB0_NUMCR,BB0_ESTADO,BB0_CGC")
Local cHeader		:= "Código,Nome,Sigla C.R.,Número C.R.,Estado C.R."
LOCAL cCodProf  	:= ""
LOCAL cTipoRda  	:= "J" //Por padrão, define como pessoa jurídica para busca na BB0.
LOCAL cCodRda 	:= ""
LOCAL cCodLoc 	:= ""
LOCAL lCorpoCli	:= .F.

/*Caso um dos parâmetros de filtro do corpo clínico for ativado, verifico a origem da consulta para ativar o filtro:
*	lFitrPSoli <- Filtro de corpo clínico para profissionais solicitantes
*	lFitrPExec <- Filtro de corpo clinico para profissionais executantes
*/
lCorpoCli := (cCampoOri == "cProSol" .and. lFitrPSoli) .or. (cCampoOri == "cProExe" .and. lFitrPExec)

//Se possui informações da RDA, atribuo para as variaveis da funcao.
if len(aRdaInfo) >= 2
	cCodRda := aRdaInfo[1]
	cCodLoc := aRdaInfo[2]
	
	//Posiciono na BAU para localizar o tipo da RDA (pessoa física ou pessoa jurídica).
	BAU->(DbSetOrder(1))
	if BAU->(DbSeek(xFilial("BAU") + cCodRda))
		cTipoRda := BAU->BAU_TIPPE
		cCodProf := BAU->BAU_CODBB0
	endif
endif

//Verifica se é pessoa jurídica ou pessoa física. Padrão J, sendo assim, se não for informada RDA no parâmetro, busca em toda BB0.
If cTipoRda == "J"
   //Listar os profissionais de saude que nao estao bloqueados
	if lCorpoCli .and. !Empty(cCodRda)
		//Parâmetro ativo, listar apenas profissionais vinculado ao corpo clinico da RDA SE houver codigo de RDA	
		cSQL := " SELECT DISTINCT " + cCampos
		cSQL += " FROM " + RetSQLName(cAliasBB0) + "," + RetSQLName(cAliasBC1)
		cSQL += " WHERE BC1_FILIAL = '" + xFilial(cAliasBC1) + "'"
		cSQL += " AND BC1_CODIGO = '" + cCodRda + "'"

		If !Empty(cCodLoc)
			cSQL += " AND BC1_CODLOC = '" + cCodLoc + "'"
		EndIf

		cSQL += " AND BC1_CODINT = '" + PlsIntPad() + "'"
		cSQL += " AND BB0_FILIAL = '" + xFilial(cAliasBB0) + "'"
		cSQL += " AND BB0_CODIGO = BC1_CODPRF "
		cSQL += " AND (BC1_DATBLO = '' OR BC1_DATBLO > '" + dtos(dDataBase) + "') " //Valida bloqueio do prestador no corpo clínico
		cSQL += " AND (BB0_DATBLO = '' OR BB0_DATBLO > '" + dtos(dDataBase) + "') " //Valida bloqueio do prestador na BB0
		
		If ExistBlock("PLFILBC1")
			cSQl += ExecBlock("PLFILBC1",.F.,.F.)
		EndIf
		
			
		If !Empty(cBusca)
			Do Case
				Case cTpBusca == "1"
					cSql += " AND BB0_CODIGO = '" + cBusca + "' "
				Case cTpBusca == "2"
					cSql += " AND UPPER(BB0_NOME) LIKE '%" + UPPER(cBusca) + "%' "
			EndCase
		EndIf
		
		cSQL += " AND " + RetSQLName(cAliasBB0) + ".D_E_L_E_T_ = ' ' "
		cSQL += " AND " + RetSQLName(cAliasBC1) + ".D_E_L_E_T_ = ' ' "
		cSQL += " ORDER BY BB0_CODIGO "

	else
	
		//Parâmetro desativado ou RDA vazia, lista todos os profissionais da base (BB0).
		cSQL := " SELECT DISTINCT " + cCampos
		cSQL += " FROM " + RetSqlName(cAliasBB0) + " "
		cSQL += " WHERE BB0_FILIAL = '" + xFilial(cAliasBB0) + "' "
		
		//Inclui a busca especifica	
		If !Empty(cBusca)
			Do Case
				Case cTpBusca == "1"
					cSql += " AND BB0_CODIGO = '" + cBusca + "' "
				Case cTpBusca == "2"
					cSql += " AND UPPER(BB0_NOME) LIKE '%" + UPPER(cBusca) + "%' "
			EndCase
		EndIf
		
		cSQL += " AND (BB0_DATBLO = '' OR BB0_DATBLO > '" + dtos(dDataBase) + "')" //Valida bloqueio do prestador na BB0
		cSQL += " AND D_E_L_E_T_ = ' ' "
		cSQL += " ORDER BY BB0_NOME "
	endIf
	
ElseIf !Empty(cCodProf)

	//Pessoa física, buscar apenas o profissional que está vinculado a RDA
	cSQL := " SELECT DISTINCT " + cCampos
	cSQL += " FROM " + RetSqlName(cAliasBB0) + " "
	cSQL += " WHERE BB0_FILIAL = '" + xFilial(cAliasBB0) + "' "
	cSQL += " AND BB0_CODIGO = '" + cCodProf + "' "	//Se for informado RDA pessoa física, só localiza a RDA vinculada à mesma.
	cSQL += " AND (BB0_DATBLO = '' OR BB0_DATBLO > '" + dtos(dDataBase) + "')"  //Valida bloqueio do prestador na BB0
	cSQL += " AND D_E_L_E_T_ = ' ' "
	cSQL += " ORDER BY BB0_NOME "
Endif

Return( {cAliasBB0,cCampos,cSql} )

//---------------------------------------------------------------------------------------
/*/{Protheus.doc} PF3BAUCPF
Retorna CPF e NOME da rede de atendimento PF (consulta F3 - codigo operadora - portal prestador)

@author		totvs team
@since		28/06/2017
@version	11.8 
@return		{ cAlias,cCampos,cSql }
/*/
//---------------------------------------------------------------------------------------
User Function PF3BAUCPF()
	local cTpBusca 	:= paramixb[1]
	local cBusca 		:= paramixb[2]
	local cAlias		:= "BAU"
	local cCampos		:= "BAU_CPFCGC,BAU_NOME"
	local cSql 		:= ""
	
	cSql := " SELECT BAU_CPFCGC, BAU_NOME, R_E_C_N_O_ RECNO "
	cSql += " FROM " + RetSQLName( cAlias )
	cSql += " WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' "
	
	If !Empty(cBusca)    
		Do Case
			Case cTpBusca == "1"
	 			cSql += " AND BAU_CPFCGC LIKE '" + cBusca + "%' "
			Case cTpBusca == "2"
	 			cSql += " AND BAU_NOME LIKE '%" + cBusca + "%' "
		EndCase
	EndIf
	
	cSql += " AND D_E_L_E_T_ = '' "
	cSql += " ORDER BY BAU_CODIGO "

return( { cAlias,cCampos,cSql } )