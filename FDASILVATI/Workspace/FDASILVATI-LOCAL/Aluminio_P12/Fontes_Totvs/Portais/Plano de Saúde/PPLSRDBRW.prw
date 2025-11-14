#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Programa  ³ getPartStr ³ Autor ³ Totvs				³ Data ³ 04.02.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna parte da string conforme tamanho do campo			³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function getPartStr(cCampo,cString)
LOCAL cRet := Left(cString,TamSX3(cCampo)[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Retira da string original o conteudo ja capturado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cString := SubStr(cString,(TamSX3(cCampo)[1])+1,Len(cString))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWSE1  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de faturas SE1 contrato, subcon e matricula  º±±
±±º		     ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		     ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		     ³ executada (inicia sempre de zero)					  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWBXX()
LOCAL aArea 	:= GetArea()
LOCAL aWhere  	:= StrToArray( paramixb[1] , '|' )
LOCAL cAlias  	:= "SE2"
LOCAL cAlias1  	:= "SC7"
LOCAL cCampos 	:= "Emissao=E2_EMISSAO,Vencimento=E2_VENCREA,Prestador=NOMEFOR,Valor=VALOR,Titulo=PREFIXO+NUM+PARCELA+TIPO,Situacao=SITUAC"
LOCAL cSql 	  	:= ""
LOCAL cSql1 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cWhere1  	:= ""
LOCAL cFieldJ		:= ""
LOCAL nRegPagina:= 15
LOCAL nI:=1
LOCAL cTipo 		:= GETMV("MV_PLTIPE2")
LOCAL cJoin		:= " "+RetSqlName(cAlias)
cTipo := Eval({|| &cTipo })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT 'SE2' AS ALIAS, E2_EMISSAO E2_EMISSAO,E2_VENCREA E2_VENCREA,E2_NOMFOR NOMEFOR,E2_PREFIXO PREFIXO,E2_NUM NUM,E2_PARCELA PARCELA,E2_TIPO TIPO,  "
cSql += " (CASE WHEN E2_SALDO>0 THEN 'EM ABERTO' ELSE 'PAGO' END) AS SITUAC, "
cSql += retSqlName("SE2")+".R_E_C_N_O_ IDENLINHA, "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where - necessario para utilizacao no contador
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += " WHERE E2_FILIAL = '"+xFilial(cAlias)+"' AND "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For nI:=1 to Len(aWhere)
	aWhere1 := StrToArray( aWhere[nI] , '=' )
	If aWhere1[1] == 'Field_CODRDA'
   		cWhere += " E2_CODRDA = '"+aWhere1[2]+"' AND "
	Endif
	If aWhere1[1] == 'Field_DTDE'
		cWhere += " E2_EMISSAO >= '"+DTOS(CTOD(aWhere1[2]))+"' AND "
	Endif
	If aWhere1[1] == 'Field_DTATE'
		cWhere += " E2_EMISSAO <= '"+DTOS(CTOD(aWhere1[2]))+"' AND "
	Endif
Next

cSql += " E2_VALOR - isnull((SELECT E2_VALOR FROM " + RetSqlName(cAlias) + " NDF "
cSql += cWhere
cSql += " NDF.E2_PREFIXO = "+cJoin+".E2_PREFIXO AND "
cSql += " NDF.E2_NUM     = "+cJoin+".E2_NUM AND "
cSql += " NDF.E2_PARCELA = "+cJoin+".E2_PARCELA AND "
cSql += " NDF.E2_TIPO    = 'NDF' AND "
cSql += " NDF.D_E_L_E_T_ = ' ' ),0) AS VALOR "

cWhere	+= " E2_TIPO NOT IN ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','TX ','TXA','ISS','INS') AND "
cWhere	+= cJoin + ".D_E_L_E_T_ = ' ' "

cSql += " FROM " + RetSqlName(cAlias) + cJoin

cSql1:= " UNION "

cSql1 += "  SELECT 'SC7' AS ALIAS, C7_EMISSAO E2_EMISSAO, ' ' E2_VENCREA, A2_NOME NOMEFOR, ' ' PREFIXO, C7_NUM NUM, ' ' PARCELA, ' ' TIPO, "
cSql1 += " 'PEDIDO DE COMPRA EM ABERTO ' AS SITUAC, "+RetSqlName("SC7")+".R_E_C_N_O_ IDENLINHA, C7_TOTAL VALOR  FROM "+RetSqlName('SC7')+" "
cSql1 +="  INNER JOIN "+RetSqlName('SA2') +" ON A2_FILIAL ='" +xFilial('SA2')+ "' AND A2_COD=C7_FORNECE AND A2_LOJA=C7_LOJA AND "
cSql1 +=RetSqlName('SA2')+".D_E_L_E_T_=' ' "

cWhere1= " WHERE C7_FILIAL = '"+Xfilial('SC7')+"' AND "

For nI:=1 to Len(aWhere)
	aWhere1 := StrToArray( aWhere[nI] , '=' )
	If aWhere1[1] == 'Field_CODRDA'
   		cWhere1 += " C7_CODRDA = '"+aWhere1[2]+"' AND "
	Endif
	If aWhere1[1] == 'Field_DTDE'
		cWhere1 += " C7_EMISSAO >= '"+DTOS(CTOD(aWhere1[2]))+"' AND "
	Endif
	If aWhere1[1] == 'Field_DTATE'
		cWhere1 += " C7_EMISSAO <= '"+DTOS(CTOD(aWhere1[2]))+"' AND "
	Endif
Next

cWhere1+=RetSqlName('SC7')+".D_E_L_E_T_ = ' ' AND "
cWhere1+=" NOT EXISTS (SELECT D1_DOC FROM "+RetSqlName('SD1') "
cWhere1+=" WHERE D1_FILIAL= C7_FILIAL "
cWhere1+="		AND D1_PEDIDO = C7_NUM "
cWhere1+="		AND D1_ITEMPC = C7_ITEM  AND "
cWhere1+=RetSqlName('SD1')+".D_E_L_E_T_ = ' ')"

cSql := cSql + cWhere + cSql1 + cWhere1 + " ORDER BY E2_EMISSAO DESC "

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ," ",cAlias1,cSql1,cWhere1} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWSE1  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de faturas SE1 contrato, subcon e matricula  º±±
±±º		      ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		      ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		      ³ executada (inicia sempre de zero)							    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWSE1()
LOCAL aArea 	:= GetArea()
LOCAL aWhere  	:= StrToArray( paramixb[1] , '=' )
LOCAL cAlias  	:= "SE1"
LOCAL cCampos 	:= "0#Imp=RECNO,?=E1_NOMCLI,?=E1_EMISSAO,Titulo=E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO,?=E1_MESBASE,?=E1_ANOBASE,?=E1_VENCREA,?=E1_VALOR"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL nRegPagina:= 7
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT E1_NOMCLI,E1_EMISSAO,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_MESBASE,E1_ANOBASE,E1_VENCREA,E1_VALOR, R_E_C_N_O_ RECNO"
cSql += "	 FROM " + RetSQLName(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE E1_FILIAL = '" + xFilial(cAlias) + "' "
cWhere += "	   AND D_E_L_E_T_ 	= '' "
cWhere += "	   AND E1_SITUACA 	> '0' "
cWhere += "	   AND E1_STATUS 	= 'A' "
cWhere += "    AND E1_BAIXA		= '' "
cWhere += "    AND E1_TIPO 	IN ("+ IIF(GETNEWPAR("MV_PLSTIT","DP")=="DP", "'DP'",GETNEWPAR("MV_PLSTIT","DP")) +") "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where conforme tipo do logim
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Do Case
	Case aWhere[1] == "Field_MATUSU"
		cWhere += " AND E1_CODINT = '" + getPartStr("E1_CODINT",@aWhere[2]) + "' "
		cWhere += " AND E1_CODEMP = '" + getPartStr("E1_CODEMP",@aWhere[2]) + "' "
		cWhere += " AND E1_MATRIC = '" + getPartStr("E1_MATRIC",@aWhere[2]) + "' "

	Case aWhere[1] == "Field_NUMCON"
		cWhere += " AND E1_CODINT = '" + getPartStr("E1_CODINT",@aWhere[2]) + "' "
		cWhere += " AND E1_CODEMP = '" + getPartStr("E1_CODEMP",@aWhere[2]) + "' "
		cWhere += " AND E1_CONEMP = '" + getPartStr("E1_CONEMP",@aWhere[2]) + "' "
		cWhere += " AND E1_VERCON = '" + getPartStr("E1_VERCON",@aWhere[2]) + "' "

	Case aWhere[1] == "Field_SUBCON"
		cWhere += " AND E1_CODINT = '" + getPartStr("E1_CODINT",@aWhere[2]) + "' "
		cWhere += " AND E1_CODEMP = '" + getPartStr("E1_CODEMP",@aWhere[2]) + "' "
		cWhere += " AND E1_CONEMP = '" + getPartStr("E1_CONEMP",@aWhere[2]) + "' "
		cWhere += " AND E1_VERCON = '" + getPartStr("E1_VERCON",@aWhere[2]) + "' "
		cWhere += " AND E1_SUBCON = '" + getPartStr("E1_SUBCON",@aWhere[2]) + "' "
		cWhere += " AND E1_VERSUB = '" + getPartStr("E1_VERSUB",@aWhere[2]) + "' "
EndCase
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order By
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := cSql + cWhere + " ORDER BY 1,3 "

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLBRWGM   ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Guia Medico												  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWGM()
LOCAL aArea 		:= GetArea()
LOCAL aPar  		:= StrToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL cCampos 	:= "0#Mapa=RECNO,?=BAQ_DESCRI,?=BAU_NOME,?=BB8_DESLOC,?=BB8_END,?=BB8_NR_END,?=BB8_BAIRRO,?=BB8_MUN,?=BB8_EST,?=BB8_TEL"
LOCAL cAlias  	:= "BB8"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ		:= PLSConSQL("BAQ_DESCRI+BAU_NOME")
LOCAL nI			:= 1
LOCAL nRegPagina	:= 7
LOCAL cCodEsp 	:= ""
LOCAL cCodEst 	:= ""
LOCAL cCodMun 	:= ""
LOCAL cBairro 	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Rede de atendimento dos bairros x cidades x estados x planos x especialidades
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BAQ_DESCRI,BAU_NOME,BB8_DESLOC,BB8_END,BB8_NR_END,BB8_BAIRRO,BB8_MUN,BB8_EST,BB8_TEL," + RetSQLName("BB8") + ".R_E_C_N_O_ RECNO "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where - necessario para utilizacao no contador
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "   FROM " + RetSQLName("BB8") + "," + RetSQLName("BAX") + "," + RetSQLName("BAQ") + "," + RetSQLName("BAU")
cWhere += "  WHERE BB8_FILIAL = '" + xFilial("BB8") + "' "
cWhere += "    AND BB8_CODINT = '" + PLSINTPAD() + "' "
cWhere += "    AND BB8_DATBLO = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Parametros
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For nI:=1 To Len(aPar)

	aWhere := StrToArray( aPar[nI] , '=' )

	Do Case
		Case aWhere[1] == 'Field_CODESP' .And. Len(aWhere)>1
			cCodEsp := aWhere[2]
		Case aWhere[1] == 'Field_CODEST' .And. Len(aWhere)>1
			cCodEst := aWhere[2]
		Case aWhere[1] == 'Field_CODMUN' .And. Len(aWhere)>1
			cCodMun := aWhere[2]
		Case aWhere[1] == 'Field_BAIRRO' .And. Len(aWhere)>1
			cBairro := aWhere[2]
	EndCase

Next

If !Empty(cCodEst)
	cWhere += " AND BB8_EST = '" + cCodEst + "' "
EndIf

If !Empty(cCodMun)
	cWhere += " AND BB8_CODMUN = '" + cCodMun + "' "
EndIf

If !Empty(cBairro)
	cWhere += " AND BB8_BAIRRO = '" + cBairro + "' "
EndIf

cWhere += "    AND " + RetSQLName("BB8") + ".D_E_L_E_T_ = '' "
cWhere += "    AND BAX_FILIAL = BB8_FILIAL "
cWhere += "    AND BAX_CODINT = BB8_CODINT "
cWhere += "    AND BAX_CODIGO = BB8_CODIGO "
cWhere += "    AND BAX_GUIMED = '1' "

If !Empty(cCodEsp)
	cWhere += " AND BAX_CODESP = '" + cCodEsp + "' "
EndIf

cWhere += "    AND " + RetSQLName("BAX") + ".D_E_L_E_T_ = '' "
cWhere += "    AND BAQ_FILIAL = BAX_FILIAL "
cWhere += "    AND BAQ_CODINT = BAX_CODINT "
cWhere += "    AND BAQ_CODESP = BAX_CODESP "
cWhere += "    AND " + RetSQLName("BAQ") + ".D_E_L_E_T_ = '' "

cWhere += "    AND BAU_FILIAL = BAX_FILIAL "
cWhere += "    AND BAU_CODIGO = BAX_CODIGO "
cWhere += "    AND " + RetSQLName("BAU") + ".D_E_L_E_T_ = '' "
cWhere += "    AND BAU_GUIMED = '1' "
cWhere += "    AND BAU_CODBLO = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order By
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BAX->( FieldPos("BAX_ORDEM") ) > 0
	cSql := cSql + cWhere + " ORDER BY BAX_ORDEM "
Else
	cSql := cSql + cWhere + " ORDER BY 2 "
EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLBRWMOV  ³ Autor ³ Totvs					³ Data ³ 05/02/12 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Relacao de Movimentacao									       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWMOV()
LOCAL aArea 	:= GetArea()
LOCAL aPar  	:= StrToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL cAlias  	:= "XXX"
LOCAL cCampos 	:= "?=XXX_NOMUSR,?=XXX_TIPUSU,?=XXX_SEXO,?=XXX_CPFUSR,?=XXX_MATEMP,?=XXX_SALARI,?=XXX_TELEFO,?=XXX_STATUS,?=XXX_OPERAC"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL nI		:= 1
LOCAL nRegPagina:= 7
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Rede de atendimento dos bairros x cidades x estados x planos x especialidades
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT XXX_NOMUSR,XXX_TIPUSU,XXX_SEXO,XXX_CPFUSR,XXX_MATEMP,XXX_SALARI,XXX_TELEFO,XXX_STATUS,XXX_OPERAC,R_E_C_N_O_ RECNO "
cSql += "   FROM " + RetSQLName(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where - necessario para utilizacao no contador
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "  WHERE XXX_FILIAL = '" + xFilial(cAlias) + "' "
cWhere += "    AND D_E_L_E_T_ = '' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Parametros
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For nI:=1 To Len(aPar)

	aWhere := StrToArray( aPar[nI] , '=' )

	Do Case
		Case aWhere[1] == 'Field_NUMCON' .And. Len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND XXX_NUMCOM = '" + aWhere[2] + "' "
			EndIf
		Case aWhere[1] == 'Field_SUBCON' .And. Len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND XXX_SUBCOM = '" + aWhere[2] + "' "
			EndIf
		Case aWhere[1] == 'Field_DTDE' .And. Len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND Field_DATMOV >= '" + aWhere[2] + "' "
			EndIf
		Case aWhere[1] == 'Field_DTATE' .And. Len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND Field_DATMOV <= '" + aWhere[2] + "' "
			EndIf
		Case aWhere[1] == 'Field_OPERAC' .And. Len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND Field_OPERAC = '" + aWhere[2] + "' "
			EndIf
		Case aWhere[1] == 'Field_SITUAC' .And. Len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND Field_STATUS = '" + aWhere[2] + "' "
			EndIf
	EndCase

Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order By
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := cSql + cWhere + " ORDER BY 1 "

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBD5  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de GUIAS BD5 pelo periodo e tipo de guia	  º±±
±±º		     ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		     ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		     ³ executada (inicia sempre de zero)					  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWBD5()

LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 50
LOCAL cAlias  	:= "BD5"
LOCAL cCampos 	:= "?=BD5_DATPRO,?=BD5_SENHA,?=BD5_NOMUSR,?=BD5_SITUAC"
LOCAL cSql 	  	:= " SELECT "
LOCAL cSql2		:= " "
LOCAL cSql3		:= " "
LOCAL cFieldJ	:= " "
LOCAL cWhere  	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL cPesquisa	:= ""
LOCAL cOrder := "2"

If GetNewPar("MV_PLEXAPR",'1') == '1'
	cSql3 += " BD5_DATPRO,BD5_OPEMOV+'.'+BD5_ANOAUT+'.'+BD5_MESAUT+'.'+BD5_NUMAUT BD5_NUMAUT,BD5_NOMUSR, "+  RetSQLName(cAlias)  + ".R_E_C_N_O_ RECNO, BD5_SITUAC"
	cPesquisa	:= 'BD5_NOMUSR' + "$" + 'USUÁRIO' + '&' + 'BD5_NUMAUT' + "$" +'AUTORIZACAO' + '&'
	cCampos 	:= "?=BD5_DATPRO,?=BD5_NUMAUT,?=BD5_NOMUSR,?=BD5_SITUAC"
Else
	cSql3 += "  BD5_DATPRO,BD5_SENHA,BD5_NOMUSR, " +  RetSQLName(cAlias)  + ".R_E_C_N_O_ RECNO, BD5_SITUAC"
	cPesquisa	:= 'BD5_NOMUSR' + "$" + 'USUÁRIO' + '&' + 'BD5_SENHA' + "$" +'SENHA' + '&'
Endif
If ExistBlock("PLBRWORD")
	cOrder := ExecBlock("PLBRWORD",.F.,.F.,{cSql3})	//	Retorna a Order do GRID
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql3 += "	 FROM " + RetSQLName(cAlias)
cWhere += "	 WHERE BD5_FILIAL = '" + xFilial(cAlias) + "' "
for nI:=1 to len(aPar)
	aWhere := strToArray( aPar[nI] , '=' )
	do case

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ veio da consulta de peg definitivo
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	case aWhere[1] == 'Field_RECNO' .and. len(aWhere)>1
		cPesquisa := ""
		cSql2	  := ""
		nRegPagina:= 10

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ posiciona na bci e pega os parametros para selecao das guaiss
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		BCI->( dbGoTo(val(aWhere[2])) )
		if !BCI->(eof())
			cWhere += " AND BD5_CODOPE = '" + BCI->BCI_CODOPE + "' "
			cWhere += " AND BD5_CODLDP = '" + BCI->BCI_CODLDP + "' "
			cWhere += " AND BD5_CODPEG = '" + BCI->BCI_CODPEG + "' "
		endIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ parametros quando vem da selecao para geracao de peg definitivo
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	case aWhere[1] == 'Field_CODRDA' .and. len(aWhere)>1
		cWhere += " AND BD5_CODOPE = '" + PLSINTPAD() + "' "
		cWhere += " AND BD5_CODLDP = '" + If(PLSOBRPRDA(aWhere[2]),PLSRETLDP(9),GetNewPar("MV_PLSPEGE","0000")) + "' "
		cWhere += " AND BD5_CODRDA = '" + aWhere[2] + "' "
	case aWhere[1] == 'Field_DTDE' .and. len(aWhere)>1
		cWhere += " AND BD5_DATPRO BETWEEN '" + dtos(ctod(aWhere[2])) + "' "
	case aWhere[1] == 'Field_DTATE' .and. len(aWhere)>1
		cWhere += " AND '" + dtos(ctod(aWhere[2])) + "' "
	case aWhere[1] == 'Field_TIPGUI' .and. len(aWhere)>1
		cWhere += " AND BD5_TIPGUI = '" + aWhere[2] + "' "
	endCase

next
cWhere += " AND BD5_LIBERA <> '1' AND  BD5_SITUAC <> '2' "
cWhere += " AND " +  RetsqlName(cAlias) + ".D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order By
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql += cSql2 + cSql3 + cWhere + " ORDER BY " + cOrder
cSQL := PLSAvaSQL(cSQL)
RestArea(aArea)

return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ,cPesquisa} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBCI  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de GUIAS BCI pelo periodo e tipo de guia	  º±±
±±º		     ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		     ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		     ³ executada (inicia sempre de zero)					  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWBCI()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 30
LOCAL cAlias  	:= "BCI"
LOCAL cCampos 	:= "0#Imp=RECNO,1#Cancelar=RECNO,2#Guias=RECNO,?=BCI_DTDIGI,?=BCI_CODPEG,?=BCI_QTDEVE,?=BCI_QTDDIG,?=BCI_VLRGUI"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BCI_DTDIGI,BCI_CODPEG,BCI_QTDEVE,BCI_QTDDIG,BCI_VLRGUI,R_E_C_N_O_ RECNO "
cSql += "	 FROM " + RetSQLName(cAlias) + " "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE BCI_FILIAL = '" + xFilial(cAlias) + "' "
cWhere += "    AND BCI_CODOPE = '" + PLSINTPAD() + "' "
cWhere += "    AND BCI_CODLDP = '" + PLSRETLDP(1) + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )

	do case
		case aWhere[1] == 'MOSGUI' .and. len(aWhere)>1
			if aWhere[2] == "0"
				cCampos := "0#Imp=RECNO,1#Cancelar=RECNO,?=BCI_DTDIGI,?=BCI_CODPEG,?=BCI_QTDEVE,?=BCI_QTDDIG,?=BCI_VLRGUI"
			endIf
		case aWhere[1] == 'Field_CODRDA' .and. len(aWhere)>1
			cWhere += " AND BCI_CODRDA = '" + aWhere[2] + "' "

		case aWhere[1] == 'Field_TIPGUI' .and. len(aWhere)>1
			cWhere += " AND BCI_TIPGUI = '" + aWhere[2] + "' "

		case aWhere[1] == 'Field_DTDE' .and. len(aWhere)>1
			cWhere += " AND BCI_DTDIGI BETWEEN '" + dtos(ctod(aWhere[2])) + "' "

		case aWhere[1] == 'Field_DTATE' .and. len(aWhere)>1
			cWhere += " AND '" + dtos(ctod(aWhere[2])) + "' "
	endCase

next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order By
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BCI->(FieldPos("BCI_ORIGEM")) > 0
	cWhere += " AND BCI_ORIGEM = '1' "
Endif
cWhere += "    AND D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere + " ORDER BY 1 DESC"

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBD6  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de GUIAS BCI pelo periodo e tipo de guia	  º±±
±±º		     ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		     ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		     ³ executada (inicia sempre de zero)					  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWBD6()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 20
LOCAL cAlias  	:= "BD6"
LOCAL cCampos 	:= "?=BD6_SITRG,?=BD6_ANOPAG,?=BD6_MESPAG,?=BD6_NUMERO,?=BD6_CODPEG,?=BD6_CODPAD,?=BD6_CODPRO,?=BD6_DESPRO,?=BD6_QTDSOL,?=BD6_VLRAPR,?=BD6_VLRGLO,0#Adicionar=RECNO,1#Visualizar=RECNO"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL lProt		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BD6_SITRG, BD6_DESPRO,BD6_ANOPAG,BD6_MESPAG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_CODPAD,BD6_CODPRO,BD6_QTDSOL,BD6_VLRAPR,BD6_VLRGLO,R_E_C_N_O_ RECNO "
cSql += "	 FROM " + RetSQLName(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE BD6_FILIAL = '" + xFilial(cAlias) + "' "
cWhere += "    AND BD6_CODOPE = '" + PLSINTPAD() + "' "
cWhere += "    AND BD6_VLRGLO > 0"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	//Field_GUIAPROT
	do case
		case aWhere[1] == 'Field_TPPESQ' .and. len(aWhere)>1
			if aWhere[2] == "1"
				lProt := .F.
			Else
				lProt := .T.
			endIf
		case aWhere[1] == 'Field_GUIAPROT' .and. len(aWhere)>1
			If lProt
				cWhere += " AND BD6_CODPEG = '" + Alltrim(aWhere[2]) + "' "
			Else
				cWhere += " AND BD6_ANOPAG = '" + Substr(Alltrim(aWhere[2]),1,4) + "' "
				cWhere += " AND BD6_MESPAG = '" + Substr(Alltrim(aWhere[2]),5,2) + "' "
				cWhere += " AND BD6_NUMERO = '" + Substr(Alltrim(aWhere[2]),7,8) + "' "
				//BD6_ANOPAG + BD6_MESPAG + BD6_NUMERO
			EndIf
		case aWhere[1] == 'Field_RDA' .and. len(aWhere)>1
			cWhere += "    AND BD6_OPERDA+BD6_CODRDA IN (" + Alltrim(aWhere[2]) + ")"
			//cWhere += "    AND BD6_CODLOC+BD6_OPERDA+BD6_CODOPE IN ('" + Alltrim(aWhere[2]) + "')"
	endCase
next

cWhere += "    AND D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere
RestArea(aArea)
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBD6  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de GUIAS BCI pelo periodo e tipo de guia	  º±±
±±º		     ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		     ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		     ³ executada (inicia sempre de zero)					  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWBVO()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 20
LOCAL cAlias  	:= "BVO"
LOCAL cCampos 	:= "?=BVO_STATUS,?=BVO_RECURS,?=BVO_DATA,?=BVO_SEQUEN,0#Detalhes=RECNO"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL lProt		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BVO_STATUS,BVO_RECURS,BVO_DATA,BVO_SEQUEN,R_E_C_N_O_ RECNO "
cSql += "	 FROM " + RetSQLName(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE BVO_FILIAL = '" + xFilial(cAlias) + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	do case
		case aWhere[1] == 'Field_CHAVEBD6' .and. len(aWhere)>1
			cWhere += " AND BVO_CODOPE = '" + Substr(Alltrim(aWhere[2]),1,4) + "' "
			cWhere += " AND BVO_CODLDP = '" + Substr(Alltrim(aWhere[2]),5,4) + "' "
			cWhere += " AND BVO_CODPEG = '" + Substr(Alltrim(aWhere[2]),9,8) + "' "
			cWhere += " AND BVO_NUMERO = '" + Substr(Alltrim(aWhere[2]),17,8) + "' "
			cWhere += " AND BVO_ORIMOV = '" + Substr(Alltrim(aWhere[2]),25,1) + "' "
			cWhere += " AND BVO_SEQUEN = '" + Substr(Alltrim(aWhere[2]),26,3) + "' "
			cWhere += " AND BVO_CODPAD = '" + Substr(Alltrim(aWhere[2]),29,2) + "' "
			cWhere += " AND BVO_CODPRO = '" + Substr(Alltrim(aWhere[2]),31,16) + "' "

	endCase
next

cWhere += "    AND D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere
RestArea(aArea)
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBD6  ºAutor  ³Totvs               º Data ³  20/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa busca de GUIAS BCI pelo periodo e tipo de guia	  º±±
±±º		     ³Para criacao de botoes no browse use a sintaxe 1#=fied ou   º±±
±±º		     ³ 1#Titulo=field o numero e a ligacao com a funcao a ser     º±±
±±º		     ³ executada (inicia sempre de zero)					  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWBE2()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 20
LOCAL cAlias  	:= "BE2" //BE2_OPEMOV BE2_ANOAUT BE2_MESAUT BE2_NUMAUT BE2_DATPRO BE2_HORPRO BE2_OPERDA BE2_CODRDA BE2_CODLOC BE2_LOCAL BE2_CODPAD BE2_CODPRO BE2_DESPRO
//LOCAL cCampos 	:= "?=BE2_OPEMOV,?=BE2_ANOAUT,?=BE2_MESAUT,?=BE2_NUMAUT,?=BE2_CODPAD,?=BE2_CODPRO,?=BE2_DESPRO,?=BE2_DATPRO,?=BE2_HORPRO,?=BE2_OPERDA,?=BE2_CODRDA,?=BE2_CODLOC,?=BE2_LOCAL,0#Adicionar=RECNO"
LOCAL cCampos 	:= "0#Adicionar=RECNO,?=BE2_SEQUEN,?=BE2_CODPAD,?=BE2_CODPRO,?=BE2_DESPRO,?=BE2_QTDPRO,?=BE2_STATUS,?=BE2_AUDITO,?=BE2_DATPRO,?=BE2_HORPRO"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL lInt			:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ


cSql := " SELECT BE2_SEQUEN, BE2_CODPAD, BE2_CODPRO, BE2_DESPRO, BE2_QTDPRO, BE2_STATUS, BE2_AUDITO,BE2_DATPRO,BE2_HORPRO,R_E_C_N_O_ RECNO "
cSql += "	 FROM " + RetSQLName(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE BE2_FILIAL = '" + xFilial(cAlias) + "' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )

	do case
		case aWhere[1] == 'Field_TPGUIA' .and. len(aWhere)>1
			lInt := (Alltrim(aWhere[2]) == "2")
			//cWhere += " AND BE2_TIPGUI = '0" + Alltrim(aWhere[2]) + "' "
		case aWhere[1] == 'Field_NUMGUIA' .and. len(aWhere)>1
			aWhere[2] := Alltrim(StrTran(StrTran(aWhere[2],".",""),"-",""))
			cWhere += " AND BE2_OPEMOV = '" + Substr(Alltrim(aWhere[2]),1,4) + "' "
			If lInt
				cWhere += " AND BE2_ANOINT = '" + Substr(Alltrim(aWhere[2]),5,4) + "' "
				cWhere += " AND BE2_MESINT = '" + Substr(Alltrim(aWhere[2]),9,2) + "' "
				cWhere += " AND BE2_NUMINT = '" + Substr(Alltrim(aWhere[2]),11,8) + "' "
				cWhere += " AND BE2_TIPO = '3' "
			Else
				cWhere += " AND BE2_ANOAUT = '" + Substr(Alltrim(aWhere[2]),5,4) + "' "
				cWhere += " AND BE2_MESAUT = '" + Substr(Alltrim(aWhere[2]),9,2) + "' "
				cWhere += " AND BE2_NUMAUT = '" + Substr(Alltrim(aWhere[2]),11,8) + "' "
				cWhere += " AND BE2_TIPO <> '3' "
			EndIf
		Case aWhere[1] == 'Field_RDA' .and. len(aWhere)>1
			If AllTrim(TCGetDB()) <> "ORACLE"
				cWhere += "    AND BE2_OPERDA+BE2_CODRDA IN (" + Alltrim(aWhere[2]) + ")"
			Else
				cWhere += "    AND BE2_OPERDA||BE2_CODRDA IN (" + Alltrim(aWhere[2]) + ")"
			EndIf
	endCase
next

cWhere += "    AND D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere
RestArea(aArea)
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBR8  ºAutor Thiago Guilherme ³Totvsº Data ³  23/01/2014º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o procedimento pesquisado na rotina de carências no	 º±±
				Portal.							    						  	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWBR8()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 9999
LOCAL cAlias  	:= "BR8"
LOCAL cCampos 	:= "Codigo=BR8_CODPSA,Descrição=BR8_DESCRI,0#Carência Proc.=R_E_C_N_O_"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BR8_CODPSA,BR8_DESCRI,R_E_C_N_O_"
cSql += "	 FROM " + RetSQLName(cAlias)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE BR8_FILIAL = '" + xFilial(cAlias) + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	do case
		case aWhere[1] == 'Field_TPPSQ' .and. len(aWhere)>1

			If "'" $ APAR[2]
				APAR[2] := "CaracterInvalido"
			EndIf

			If !EMPTY(SUBSTR(APAR[2],12))

				If SUBSTR(APAR[1],13) == "Codigo"
					cWhere += " AND BR8_CODPSA LIKE '%" + AllTrim(SUBSTR(APAR[2],12)) + "%' "

				ElseIf SUBSTR(APAR[1],13) == "Descricao"
					cWhere += " AND BR8_DESCRI LIKE '%" + UPPER(SUBSTR(APAR[2],12)) + "%' "

				EndIf
			EndIf
	endCase
next

cWhere += " AND BR8_CARPRT = '1'"
cWhere += "    AND D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere

RestArea(aArea)

return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBE4  ºAutor Thiago Guilherme ³Totvsº Data ³  13/03/2014º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os beneficiários com internação em aberto das RDAs	 º±±
				cadastradas no mesmo login do portal do prestador		  	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWBE4()
LOCAL aArea 		:= getArea()
LOCAL nI			:= 0
LOCAL nRegPagina	:= 9999
LOCAL cAlias  	:= "BE4"
LOCAL cCampos 	:= "Matrícula=MATRIC ,Nome=BE4_NOMUSR, 0#Matric.=R_E_C_N_O_"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ		:= ""
LOCAL aPar  		:= strToArray( paramixb[1] , '|' )
LOCAL cCodRda 	:= SUBSTR(aPar[3],11)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If AllTrim( TCGetDB() ) == "ORACLE"
	cSql := " SELECT BE4_NOMUSR, BE4_CODOPE || BE4_CODEMP || BE4_MATRIC || BE4_TIPREG || BE4_DIGITO MATRIC, R_E_C_N_O_"
Else
	cSql := " SELECT BE4_NOMUSR, BE4_CODOPE + BE4_CODEMP + BE4_MATRIC + BE4_TIPREG + BE4_DIGITO MATRIC, R_E_C_N_O_"
EndIf

cSql += " FROM " + RetSQLName(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += " WHERE BE4_FILIAL = '" + xFilial(cAlias) + "' "

If AllTrim( TCGetDB() ) == "ORACLE"
	cWhere += " AND BE4_CODOPE || BE4_CODRDA IN(" + cCodRda + ")"
	cWhere += " AND BE4_DATPRO <> ''"
Else
	cWhere += " AND BE4_CODOPE + BE4_CODRDA IN(" + cCodRda + ")"
	cWhere += " AND BE4_DATPRO <> ''"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	do case
		case aWhere[1] == 'Field_TPPSQ' .and. len(aWhere)>1

			If "'" $ APAR[2]
				APAR[2] := "CaracterInvalido"
			EndIf

			If !EMPTY(SUBSTR(APAR[2],12))

				If SUBSTR(APAR[1],13) == "Matric"

					If AllTrim( TCGetDB() ) == "ORACLE"
						cWhere += " AND BE4_CODOPE || BE4_CODEMP || BE4_MATRIC || BE4_TIPREG || BE4_DIGITO LIKE '%" + AllTrim(SUBSTR(APAR[2],12)) + "%' "
					Else
						cWhere += " AND BE4_CODOPE + BE4_CODEMP + BE4_MATRIC + BE4_TIPREG + BE4_DIGITO LIKE '%" + AllTrim(SUBSTR(APAR[2],12)) + "%' "
					EndIf
				ElseIf SUBSTR(APAR[1],13) == "Nome"

					cWhere += " AND BE4_NOMUSR LIKE '%" + UPPER(SUBSTR(APAR[2],12)) + "%' "
				EndIf
			EndIf
	endCase
next

cWhere += " AND BE4_DTALTA = ''"
cWhere += " AND D_E_L_E_T_ = '' "

cWhere += " OR "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica a condição de incluir data de alta com datas posteriores a data atual
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += " BE4_FILIAL = '" + xFilial(cAlias) + "' "

If AllTrim( TCGetDB() ) == "ORACLE"
	cWhere += " AND BE4_CODOPE || BE4_CODRDA IN(" + cCodRda + ")"
	cWhere += " AND BE4_DATPRO <> ''"
Else
	cWhere += " AND BE4_CODOPE + BE4_CODRDA IN(" + cCodRda + ")"
	cWhere += " AND BE4_DATPRO <> ''"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	do case
		case aWhere[1] == 'Field_TPPSQ' .and. len(aWhere)>1

			If "'" $ APAR[2]
				APAR[2] := "CaracterInvalido"
			EndIf

			If !EMPTY(SUBSTR(APAR[2],12))

				If SUBSTR(APAR[1],13) == "Matric"

					If AllTrim( TCGetDB() ) == "ORACLE"
						cWhere += " AND BE4_CODOPE || BE4_CODEMP || BE4_MATRIC || BE4_TIPREG || BE4_DIGITO LIKE '%" + AllTrim(SUBSTR(APAR[2],12)) + "%' "
					Else
						cWhere += " AND BE4_CODOPE + BE4_CODEMP + BE4_MATRIC + BE4_TIPREG + BE4_DIGITO LIKE '%" + AllTrim(SUBSTR(APAR[2],12)) + "%' "
					EndIf

				ElseIf SUBSTR(APAR[1],13) == "Nome"

					cWhere += " AND BE4_NOMUSR LIKE '%" + UPPER(SUBSTR(APAR[2],12)) + "%' "
				EndIf
			EndIf
	endCase
next

cWhere += " AND BE4_DTALTA > '" + DTOS(dDataBase) + "'"
cWhere += " AND D_E_L_E_T_ = '' "
cSql := cSql + cWhere

RestArea(aArea)

return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWB4D  ºAutor  ³Totvs               º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca glosas e recursos na tabela B4D (TISS 3.0)		    	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWB4D()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 20
LOCAL cAlias  	:= "B4D"
LOCAL cCampos 	:= "0#Adicionar=RECNO,?=B4D_STATUS,?=B4D_OBJREC,?=B4D_ANOAUT,?=B4D_MESAUT,?=B4D_NUMAUT,Protocolo=B4D_CODPEG,Nr Guia Prestador=BD5_NUMIMP,Beneficiário=B4D_NOMUSR,?=B4D_VLRGLO,?=B4D_DATREC,?=B4D_TOTREC,?=B4D_TOTACA,?=B4D_GLOPRT,?=B4D_GLOGUI,1#Visualizar=RECNO,2#Exibe Itens=RECNO,3#Hist. Recurso=RECNO,4#Canc. Recurso=RECNO, 5#Anexa Arquivo=RECNO, 6#Imprimir=RECNO"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cWhrRDAPad	:= ""
LOCAL cFieldJ		:= ""
LOCAL aPar  		:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL lProt		:= .F.
Local lRda			:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT B4D_STATUS, B4D_OBJREC, B4D_ANOAUT, B4D_MESAUT, B4D_NUMAUT, B4D_CODPEG, B4D_VLRGLO, B4D_DATREC, B4D_TOTREC, B4D_TOTACA, B4D_GLOPRT, B4D_GLOGUI, B4D_SEQB4D, " + RetSQLName(cAlias) + ".R_E_C_N_O_ RECNO, B4D_NOMUSR, BD5_NUMIMP "
cSql += "	FROM " + RetSQLName(cAlias)
cSql += "	JOIN " + RetSQLName("BD5") + " ON 	BD5_FILIAL = '" + xFilial("BD5") + "' AND "
cSql +=  										"	BD5_CODOPE = B4D_OPEMOV AND "
cSql +=  										"	BD5_CODLDP = B4D_CODLDP AND "
cSql +=  										"	BD5_CODPEG = B4D_CODPEG AND "
cSql +=  										"	BD5_NUMERO = B4D_NUMAUT"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE B4D_FILIAL = '" + xFilial(cAlias) + "' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	//Field_GUIAPROT
	do case
		case aWhere[1] == 'Field_TPPESQ' .and. len(aWhere)>1
			if aWhere[2] == "1"
				lProt := .F.
			Else
				lProt := .T.
			endIf
		case aWhere[1] == 'Field_GUIAPROT' .and. len(aWhere)>1
			If lProt
				cWhere += " AND B4D_CODPEG = '" + Alltrim(aWhere[2]) + "' "
			Else
				cWhere += " AND B4D_ANOAUT = '" + Substr(Alltrim(aWhere[2]),1,4) + "' "
				cWhere += " AND B4D_MESAUT = '" + Substr(Alltrim(aWhere[2]),5,2) + "' "
				cWhere += " AND B4D_NUMAUT = '" + Substr(Alltrim(aWhere[2]),7,8) + "' "
			EndIf
		case aWhere[1] == 'Field_RDAFIL' .and. len(aWhere)>1
			lRda := .T.
			cWhere += "    AND B4D_CODRDA = '" + Alltrim(aWhere[2]) + "'"
		case aWhere[1] == 'Field_RDA' .and. len(aWhere)>1
			If AllTrim(TCGetDB()) <> "ORACLE"
				cWhrRDAPad += "    AND B4D_OPEMOV+B4D_CODRDA IN (" + Alltrim(aWhere[2]) + ")"
			Else
				cWhrRDAPad += "    AND B4D_OPEMOV||B4D_CODRDA IN (" + Alltrim(aWhere[2]) + ")"
			EndIf
	endCase
	If !lRda
		cWhere += cWhrRDAPad
	EndIf
next

cWhere += "    AND " + RetSQLName(cAlias) + ".D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere
RestArea(aArea)
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ,"","","","",.F.,"B4D_OBJREC"} )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWB4E  ºAutor  ³Totvs               º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca itens de glosas e recursos na tabela B4E (TISS 3.0)	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWB4E()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 20
LOCAL cAlias  	:= "B4E"
LOCAL cCampos 	:= "?=B4E_STATUS,?=B4E_DESPRO,?=B4E_GLOTIS,?=B4E_VLRREC,?=B4E_JUSPRE,?=B4E_VLRACA,?=B4E_VLRGLO,?=B4E_SLDREC,?=B4E_JUSOPE,?=B4E_DATPRO,?=B4E_CODPRO,?=B4E_SEQUEN"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT B4E_STATUS,B4E_SEQUEN,B4E_DATPRO,B4E_DESPRO,B4E_GLOTIS,B4E_VLRREC,B4E_JUSPRE,B4E_VLRACA,B4E_VLRGLO,B4E_SLDREC,B4E_JUSOPE,B4E_CODPRO,R_E_C_N_O_ RECNO "
cSql += "	 FROM " + RetSQLName(cAlias)
//+ " JOIN "  + RetSQLName("B4D") + " ON B4D_SEQB4D = B4E_SEQB4D AND B4D_FILIAL = '" + xFilial("B4D") + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE B4E_FILIAL = '" + xFilial(cAlias) + "' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)
	aWhere := strToArray( aPar[nI] , '=' )
	If aWhere[1] == 'Field_RECNO' .and. len(aWhere)>1
		B4D->( dbGoTo(val(aWhere[2])) )
		if !B4D->(eof())
			cWhere += " AND B4E_SEQB4D = '" + B4D->B4D_SEQB4D + "' "
		endIf
	EndIf
next

cWhere += "    AND D_E_L_E_T_ = ' '  "
cSql := cSql + cWhere
RestArea(aArea)
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ,"","","","",.F.,""} )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBVO  ºAutor  ³Totvs               º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca historico de recursos de glosa (TISS 3.0)		    	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRW3BVO()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 20
LOCAL cAlias  	:= "BVO"
LOCAL cCampos 	:= "Status Analise=BVO_STATUS,Just.Prestador=BVO_JUSRDA,Just.Operadora=BVO_JUSOPE,?=BVO_DATREC,?=BVO_HORREC,?=BVO_DATRES,?=BVO_HORRES,?=BVO_VLRREC,?=BVO_VLRACA,?=BVO_DESPRO,?=BVO_CODPRO,?=BVO_SEQUEN,?=BVO_SEQREC"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BVO_STATUS,BVO_SEQREC,BVO_JUSRDA,BVO_JUSOPE,BVO_DATREC,BVO_HORREC,BVO_DATRES,BVO_HORRES,BVO_VLRREC,BVO_VLRACA,BVO_DESPRO,BVO_CODPRO,BVO_SEQUEN,R_E_C_N_O_ RECNO "
cSql += "	 FROM " + RetSQLName(cAlias)
//+ " JOIN "  + RetSQLName("B4D") + " ON B4D_SEQB4D = BVO_SEQB4D AND B4D_FILIAL = '" + xFilial("B4D") + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE BVO_FILIAL = '" + xFilial(cAlias) + "' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)
	aWhere := strToArray( aPar[nI] , '=' )
	If aWhere[1] == 'Field_RECNO' .and. len(aWhere)>1
			B4D->( dbGoTo(val(aWhere[2])) )
			if !B4D->(eof())
				cWhere += " AND BVO_SEQB4D = '" + B4D->B4D_SEQB4D + "' "
			endIf
	EndIf
next

cWhere += "    AND D_E_L_E_T_ = ' '  "
cSql := cSql + cWhere
RestArea(aArea)
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ,"","","","",.F.,"BVO_STATUS"} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWB7D  ºAutor Rogerio Tabosa   ³Totvsº Data ³  20/01/2014º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna as receitas cadastradas do beneficiario         	 º±±
				       							    						  	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWB7D()
LOCAL aArea 	:= getArea()
LOCAL nRegPagina:= 30
LOCAL cAlias  	:= "B7D"
LOCAL cCampos 	:= ""
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aWhere  	:= StrToArray( paramixb[1] , '|' )
LOCAL aWhere1		:= {}
LOCAL nI:=1
LOCAL lTodas		:= .F. // Lista todas as receitas mesmo as vencidas e com quantidade insufieciente

cCampos := "Código da Receita:=B7D_CODREC,Válida de:=B7D_DTVINI,Até:=B7D_DTFVAL,Cód. Medicamento:=B7D_CODMED,"
cCampos += "Descrição do Medicamento:=BR8_DESCRI,unid. Medida:=B7D_UNICON,Quantidade Autorizada:=B7D_QTDAUT,Quantidade Utilizada:=B7D_QTDEXE,"
cCampos += "Estado do Solicit.:=B4F_ESTSOL,Sigla:=B4F_SIGLA,Número:=B4F_REGSOL,Nome:=BB0_NOME, 0#Rastrear Protocolos:=B7D_CODREC"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT  B7D_CODREC,B7D_DTVINI,B7D_DTFVAL,B7D_CODMED,BR8_DESCRI,B7D_UNICON,B7D_QTDAUT,B7D_QTDEXE,B4F_ESTSOL,B4F_SIGLA,B4F_REGSOL,BB0_NOME  "
cSql += " FROM " + RetSQLName(cAlias)
cSql += " INNER JOIN " + RetSQLName("B4F")
cSql += " ON B7D_CODREC = B4F_CODREC "
cSql += " INNER JOIN " + RetSQLName("BR8")
cSql += " ON BR8_CODPAD = B7D_CODPAD AND BR8_CODPSA = B7D_CODMED "
cSql += " INNER JOIN " + RetSQLName("BB0")
cSql += " ON BB0_ESTADO = B4F_ESTSOL AND BB0_CODSIG = B4F_SIGLA AND BB0_NUMCR = B4F_REGSOL AND "

cSql += RetSQLName(cAlias) + ".D_E_L_E_T_ = ' ' AND " + RetSQLName("B4F")+ ".D_E_L_E_T_ = ' ' AND " + RetSQLName("BB0")+ ".D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
For nI:=1 to Len(aWhere)
	aWhere1 := StrToArray( aWhere[nI] , '=' )
	If aWhere1[1] == 'Field_BENEF'
   		cWhere += " WHERE B7D_BENEFI = '"+aWhere1[2]+"' "
	Endif
	If aWhere1[1] == 'ListaTodas'
		If aWhere1[2] == "1"
			lTodas := .T.
		EndIf
	Endif
Next

If !lTodas
	cSql += " AND B7D_DTFVAL >= '" + DTOS(dDataBase) + "' "
EndIf

cSql := cSql + cWhere
cSql += " GROUP BY B7D_CODREC,B7D_DTVINI,B7D_DTFVAL,B7D_CODMED,BR8_DESCRI,B7D_UNICON,B7D_QTDAUT,B7D_QTDEXE,B4F_ESTSOL,B4F_SIGLA,B4F_REGSOL,BB0_NOME," + RetSQLName(cAlias) + ".R_E_C_N_O_ "
cSql += " ORDER BY B7D_CODREC DESC"

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ," ",,,,.T.} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBOW  ºAutor  ³Totvs               º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca protocolos de Reembolso						   		    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWBOW()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 30
LOCAL cAlias  	:= "BOW"
LOCAL cCampos 	:= "2#Despesas=RECNO,Situação=BOW_STATUS,3#Observação=RECNO,Protocolo=BOW_PROTOC,Data Solicitação=BOW_DTDIGI,Total Apresentado=BOW_VLRAPR,Reembolsado=BOW_VLRREE,Data de Vencimento=BOW_PGMTO,Data de Pagamento=E2_BAIXA,0#Imp=RECNO,1#Cancelar=RECNO"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL cSQL2 		:= ""
LOCAL nReg			:= 0
LOCAL cSqlName	:= RetSQLName(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If AllTrim(TCGetDB()) == "ORACLE"
	cSql := "  SELECT " + cSqlName + ".BOW_PROTOC," + cSqlName + ".BOW_STATUS," + cSqlName + ".BOW_NOMUSR," + cSqlName + ".BOW_DTDIGI, " + cSqlName + ".BOW_NOMREF, " + cSqlName + ".BOW_VLRAPR," + cSqlName + ".BOW_VLRREE,SUBSTR(BOW_PGMTO ,(INSTR(BOW_PGMTO,'/')-2),LENGTH(BOW_PGMTO)-(INSTR(BOW_PGMTO,'/')-1)) as BOW_PGMTO  ,Case when SE2.E2_BAIXA <> ' ' Then  SE2.E2_BAIXA Else SE1.E1_BAIXA end as E2_BAIXA, " + cSqlName + ".R_E_C_N_O_ RECNO"
Else
	cSql := "  SELECT " + cSqlName + ".BOW_PROTOC," + cSqlName + ".BOW_STATUS," + cSqlName + ".BOW_NOMUSR," + cSqlName + ".BOW_DTDIGI, " + cSqlName + ".BOW_NOMREF, " + cSqlName + ".BOW_VLRAPR," + cSqlName + ".BOW_VLRREE,SUBSTRING(" + cSqlName + ".BOW_PGMTO ,(CHARINDEX('/'," + cSqlName + ".BOW_PGMTO)-3),LEN(" + cSqlName + ".BOW_PGMTO)-(CHARINDEX('/'," + cSqlName + ".BOW_PGMTO)-4)) as BOW_PGMTO  ,Case when SE2.E2_BAIXA <> ' ' Then  SE2.E2_BAIXA Else SE1.E1_BAIXA end as E2_BAIXA, " + cSqlName + ".R_E_C_N_O_ RECNO"
Endif

cSql += "	 FROM " + cSqlName
cSql += "  LEFT JOIN  "+RetSQLName("SE2")+" SE2 ON SE2.E2_FILIAL = '"+xFilial("SE2")+"'   AND SE2.E2_PREFIXO = " + cSqlName + ".BOW_PREFIX    AND SE2.E2_NUM = " + cSqlName + ".BOW_NUM    AND SE2.E2_FORNECE = " + cSqlName + ".BOW_FORNEC    AND SE2.D_E_L_E_T_ = ' '"
cSql += "  LEFT JOIN  "+RetSQLName("SE1")+" SE1 ON SE1.E1_FILIAL = '"+xFilial("SE1")+"'   AND SE1.E1_PREFIXO = " + cSqlName + ".BOW_PREFIX    AND SE1.E1_NUM = " + cSqlName + ".BOW_NUM    AND SE1.E1_CLIENTE = " + cSqlName + ".BOW_FORNEC    AND SE1.D_E_L_E_T_ = ' '"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += "	 WHERE " + cSqlName + ".BOW_FILIAL = '" + xFilial(cAlias) + "' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )

	do case
		case aWhere[1] == 'Field_NROPROT' .and. len(aWhere)>1
			cWhere += " AND " + cSqlName + ".BOW_PROTOC = '" + aWhere[2] + "' "
		case aWhere[1] == 'Field_DTDE' .and. len(aWhere)>1
			cWhere += " AND " + cSqlName + ".BOW_DTDIGI BETWEEN '" + dtos(ctod("01/"+aWhere[2])) + "' "
		case aWhere[1] == 'Field_DTATE' .and. len(aWhere)>1
			cWhere += " AND '" + dtos(LastDay(ctod("01/"+aWhere[2]))) + "' "
		case aWhere[1] == 'Field_USUARI' .and. len(aWhere)>1
			If AllTrim(TCGetDB()) == "ORACLE"
				If "," $ aWhere[2]
					cWhere += " AND SUBSTR(" + cSqlName + ".BOW_USUARI,1,14) IN (" + SUBSTR(aWhere[2],1,15) + "') "
				Else
					cWhere += " AND SUBSTR(" + cSqlName + ".BOW_USUARI,1,14) = " + SUBSTR(aWhere[2],1,15) + "' "
				EndIf
			Else
				If "," $ aWhere[2]
					cWhere += " AND SUBSTRING(" + cSqlName + ".BOW_USUARI,1,14) IN (" + SUBSTR(aWhere[2],1,15) + "') "
				Else
					cWhere += " AND SUBSTRING(" + cSqlName + ".BOW_USUARI,1,14) = " + SUBSTR(aWhere[2],1,15) + "' "
				EndIf
			EndIf
		case aWhere[1] == 'Field_STPROC' .and. len(aWhere)> 1
			If !Empty(aWhere[2])
				If 		aWhere[2] == "0"
					cWhere += " AND " + cSqlName + ".BOW_STATUS = '" + aWhere[2] + "' "
				ElseIf aWhere[2] == "1"
					cWhere += " AND " + cSqlName + ".BOW_STATUS = '" + aWhere[2] + "' "
				ElseIf aWhere[2] == "2"
					cWhere += " AND " + cSqlName + ".BOW_STATUS IN ( '2','3','5','9') " // beneficiario nao precisa visualizar todos status
				ElseIf aWhere[2] == "3"
					cWhere += " AND " + cSqlName + ".BOW_STATUS = '6' "
				ElseIf aWhere[2] == "4"
					cWhere += " AND " + cSqlName + ".BOW_STATUS IN ( '4','7','8') "
				EndIf
				//{"0=Todos","1=Protocolado","2=Em analise","3=Reembolso Aprovado","4=Reembolso Rejeitado"} --> Portal
				//1=Protocolado;2=Em analise;3=Deferido;4=Indeferido;5=Em digitacao;6=Lib. financeiro;7=Nao lib. financeiro;8=Glosado;9=Auditoria
			EndIf
	endCase
next

cWhere += "    AND " + cSqlName + ".D_E_L_E_T_ = ' ' "
cSql := cSql + cWhere + " ORDER BY 1 DESC"

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWB1N  ºAutor  ³Totvs               º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca os itens do Protocolo de Reembolso					    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWB1N()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 10000
LOCAL cAlias  	:= "B1N"
LOCAL cCampos 	:= ""
LOCAL cSql 	  	:= ""
LOCAL cSQL2		:= ""
LOCAL cFieldJ	:= " "
LOCAL cWhere  	:= ""
LOCAL cWhere2  	:= ""
LOCAL cWhere3   := ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL cPesquisa	:= ""
LOCAL nQuant

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

cWhere += " WHERE B1N_FILIAL = '" + xFilial(cAlias) + "' "
cWhere2 += " AND BR8_CODPAD = B1N_CODPAD AND BR8_CODPSA = B1N_CODPRO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )

	do case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ veio da consulta de peg definitivo
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		case aWhere[1] == 'Field_RECNO' .and. len(aWhere)>1

			BOW->( dbGoTo(val(aWhere[2])) )
			if !BOW->(eof())
				cWhere += " AND B1N_PROTOC = '" + BOW->BOW_PROTOC + "' "
			endIf

				//Se o status for diferente de solicitado, o beneficiário não poderá deletar o item
				If BOW->BOW_STATUS == "0"
					cCampos := "0#Cancelar=RECNO,Situação=B1N_IMGSTA, 1#Observação=RECNO,Procedimento=BR8_CODPSA,Despesa=BR8_DESCRI,Valor Apresentado=B1N_VLRAPR, Valor Reemb.=B1N_VLRREE,Quantidade=B1N_QTDPRO,Unidade=B1N_UNICON, Codigo Prest. Serviço=B1N_CODREF, Nome Prest. Serviço=B1N_NOMREF, Tipo Doc.=B1N_TIPDOC, Num. Documento=B1N_NUMDOC,Data do Documento=B1N_DATDOC,Uso Continuo=B1N_USOCON"
				Else
					cCampos := "Situação=B1N_IMGSTA, 1#Observação=RECNO, Procedimento=BR8_CODPSA,Despesa=BR8_DESCRI,Valor Apresentado=B1N_VLRAPR, Valor Reemb.=B1N_VLRREE,Quantidade=B1N_QTDPRO, Unidade=B1N_UNICON, Codigo Prest. Serviço=B1N_CODREF, Nome RDA=B1N_NOMREF, Tipo Doc.=B1N_TIPDOC, Num. Documento=B1N_NUMDOC,Data do Documento=B1N_DATDOC,Uso Continuo=B1N_USOCON"
				EndIf

				cSql += "SELECT  BR8_CODPSA,BR8_DESCRI, B1N_IMGSTA, B1N_VLRAPR,B1N_VLRREE, B1N_QTDPRO, B1N_UNICON, B1N_CODREF, B1N_NOMREF, B1N_TIPDOC, B1N_NUMDOC, B1N_DATDOC,B1N_USOCON, "+RetSQLName(cAlias)+".R_E_C_N_O_ RECNO "
				cSql += " FROM " + RetSQLName(cAlias) + "," + RetSQLName("BR8")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ parametros quando vem da selecao para geracao de peg definitivo
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		case aWhere[1] == 'Field_NROPROT' .and. len(aWhere)>1
			If !Empty(aWhere[2])
				cWhere += " AND B1N_PROTOC = '" + aWhere[2] + "' "
			EndIf
	endCase
next

cWhere += " AND "+RetSQLName(cAlias)+".D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Order By
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := cSql + cWhere + cWhere2 + " ORDER BY 1 "

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ,cPesquisa,,,,, "B1N_USOCON"} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWBOW  ºAutor  ³Totvs               º Data ³  20/02/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca protocolos de Reembolso						   		    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user Function PLBRWB14()
LOCAL aArea 	:= getArea()
LOCAL nI		:= 0
LOCAL nRegPagina:= 30
LOCAL cAlias  	:= "B1N"
LOCAL cCampos 	:= "Protocolo=B1N_PROTOC,Cod. Proc.=B1N_CODPRO,Descri. Proc=B14_DESPRO,Quantidade=B1N_QTDPRO,Valor=B1N_VLRAPR,Cod. RDA=B1N_CODREF,Nome RDA=B1N_NOMREF,Tipo Doc.=B1N_TIPDOC,Data Doc.=B1N_DATDOC,0#MOTIVO=RECNO"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ	:= ""
LOCAL aPar  	:= strToArray( paramixb[1] , '|' )
LOCAL aWhere  	:= {}
LOCAL aWhereDt	:= strToArray( aPar[2] , '=' )
LOCAL aWhereDt2  	:= strToArray( aPar[3] , '=' )
LOCAL aWhereMt	:= strToArray( aPar[4] , '=' )
LOCAL lProt		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT  B14_DESPRO, B14_MOTIVO, B14_CODUSR, B14_NOMUSR, "+ RetSQLName("B14") +".R_E_C_N_O_ RECNO, "
cSql += " B1N_PROTOC, B1N_CODPRO, B1N_QTDPRO, B1N_VLRAPR, B1N_CODREF, B1N_NOMREF, B1N_TIPDOC, B1N_DATDOC, B14_CODPRO "
cSql += " FROM " + RetSQLName("B1N")
cSql += " INNER JOIN " + RetSQLName("B14")
cSQL += " ON B14_CDPROT = B1N_PROTOC AND B14_DATA BETWEEN '" + dtos(ctod("01/"+aWhereDt[2])) + "' AND '"
cSQL += dtos(LastDay(ctod("01/"+aWhereDt2[2]))) + "' AND B14_MATRIC = " + aWhereMt[2] + " AND B14_CODPRO = B1N_CODPRO AND "
cSQL += RetSQLName("B14")+".D_E_L_E_T_ = ''"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )

	do case
		case aWhere[1] == 'Field_NROPROT' .and. len(aWhere)>1
			cWhere += " WHERE B1N_PROTOC = '" + aWhere[2] + "' "
			cWhere += " AND " + RetSQLName("B1N")+".D_E_L_E_T_ = '*'"
			lProt := .T.
	endCase
next

If !lProt
	cWhere += " WHERE " + RetSQLName("B1N")+".D_E_L_E_T_ = '*'"
EndIf

cSql := cSql + cWhere + " ORDER BY 1 DESC"

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWB1K  ºAutor Thiago Ribas  ³Totvsº Data ³  10/06/2015º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o calendário de reembolso				         	 º±±
				       							    					º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWB1K()
LOCAL aArea 	:= GetArea()
LOCAL aWhere  	:= StrToArray( paramixb[1] , '|' )
LOCAL aWhere1		:= {}
LOCAL cAlias  	:= "B1K"
LOCAL cCampos 	:= "De:=B1K_DATINI,Até:=B1K_DATFIN,Data de Reembolso=B1K_DATPRE"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ		:= ""
LOCAL nRegPagina := 10
LOCAL nI:=1
LOCAL lTodas		:= .F. // Lista todas as receitas mesmo as vencidas e com quantidade insufieciente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cFieldJ - Necessario quando tem join de tabelas e utiliza o contador de
//³ paginas. (count)
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados do F3
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT B1K_DATINI, B1K_DATFIN, B1K_DATPRE, "
cSql += RetSQLName(cAlias) + ".R_E_C_N_O_ "
cSql += " FROM " + RetSQLName(cAlias)

cWhere += " WHERE B1K_CODINT = '" + PLSINTPAD() + "' AND B1K_ANO = '" + ALLTRIM(STR(YEAR(dDataBase))) + "' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

aWhere1 := StrToArray( aWhere[nI] , '=' )
If aWhere1[1] == 'Field_MES'
	cWhere += " AND B1K_MES = '" + ALLTRIM(STRZERO(VAL(aWhere1[2]),2)) + "' AND "
Endif

cWhere += RetSQLName(cAlias) + ".D_E_L_E_T_ = ' ' "

cSql := cSql + cWhere

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWRAST  ºAutor Thiago Ribas  ³Totvsº Data ³  10/06/2015º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os dados da rotina de rastreabilidade do portal
do beneficiário												         	 º±±
				       							    					 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWRAST()
LOCAL aArea 	:= GetArea()
LOCAL aWhere  	:= StrToArray( paramixb[1] , '|' )
LOCAL aWhere1		:= {}
LOCAL cAlias  	:= "B1N"
LOCAL cCampos 	:= "Cód. Receita=B1N_CODREC,Medicamento=BR8_DESCRI,Protocolo=B1N_PROTOC,Data Solicitação=BOW_DTDIGI,Quantidade Autorizada=B1N_QTDMED, Data Reembolso=B44_DATRMB"//De:=B1K_DATINI,Até:=B1K_DATFIN,Data de Reembolso=B1K_DATPRE"
LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ		:= ""
LOCAL nRegPagina := 10
LOCAL nI:=1
LOCAL lTodas		:= .F. // Lista todas as receitas mesmo as vencidas e com quantidade insufieciente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT B1N_CODREC, BR8_DESCRI, B1N_PROTOC,BOW_DTDIGI,B1N_QTDMED,B44_DATRMB "
cSql += " FROM " + RetSQLName(cAlias)
cSql += " INNER JOIN " + RetSQLName("BOW")
cSql += " ON B1N_PROTOC = BOW_PROTOC "
cSql += " INNER JOIN " + RetSQLName("B44")
cSql += " ON B1N_PROTOC = B44_PROTOC AND B44_TIPO <> ' ' "
cSql += " INNER JOIN " + RetSQLName("BR8")
cSql += " ON BR8_CODPAD = B1N_CODPAD AND BR8_CODPSA = B1N_CODPRO AND "
cSql += RetSQLName(cAlias) + ".D_E_L_E_T_ = ' ' AND " + RetSQLName("BOW")+ ".D_E_L_E_T_ = ' '  AND " + RetSQLName("B44")  + ".D_E_L_E_T_ = ' ' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aWhere1 := StrToArray( aWhere[nI] , '=' )
	If aWhere1[1] == 'codRec'
   		cWhere += " WHERE B1N_CODREC = '" + ALLTRIM(STRZERO(VAL(aWhere1[2]),6)) +"' "
	Endif

cSql := cSql + cWhere
cSql += " ORDER BY B1N_CODREC DESC"

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Funcao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLBRWPRE  ºAutor Everton M Fernand³Totvsº Data ³  13/10/2015º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os prestadores que atendem a um plano e a uma     	 º±±
				especialidade. Considera os campos B___GUIMED    		  	 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function PLBRWPRE()
LOCAL aArea 		:= getArea()
LOCAL nI			:= 0
LOCAL nRegPagina	:= 9999
LOCAL cAlias  	:= "BAX"




LOCAL cCampos 	:=	"0#Visualizar=RECNO,"+;
						"1#Mapa=RECNO,"+;
						"Tipo Estabelecimento=BB8_DESLOC,"+;
						"Nome do Profissional=BAU_NOME,"+;
						"Telefone=BB8_DDD+BB8_TEL,"+;
						"CNPJ/CPF=BB8_CPFCGC,"+;
						"Num. Conselho=BAU_CONREG,"+;
						"Estado=BB8_EST,"+;
						"Cidade=BB8_MUN,"+;
						"Bairro=BB8_BAIRRO"

LOCAL cSql 	  	:= ""
LOCAL cWhere  	:= ""
LOCAL cFieldJ		:= ""
LOCAL aPar  		:= strToArray( paramixb[1] , '|' )
LOCAL cEspec		:= "003" //Valor de teste
LOCAL cCodOpe		:= ""
LOCAL cCodPlan	:= ""
LOCAL cVersao		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Query para retornar dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := "SELECT  BB8_DESLOC"+;
					",BAU_NOME"+;
					",BB8_DDD"+;
					",BB8_TEL"+;
					",BB8_CPFCGC"+;
					",BAU_CONREG"+;
					",BB8_BAIRRO"+;
					",BB8_MUN"+;
					",BB8_EST"+;
					",BI3_DESCRI "+;
					",BI3_SCPA"+;
					",BI3_CLAPLS"+;
					",BI3_APOSRG"+;
			"," + RetSQLName("BB8") + ".R_E_C_N_O_ RECNO "

cSql += " FROM " + RetSQLName("BAX")
cWhere += " INNER JOIN " + RetSQLName("BAU") + " ON BAU_FILIAL = BAX_FILIAL "
cWhere += " 	AND BAU_CODIGO = BAX_CODIGO "
cWhere += " 	AND " + RetSQLName("BAU") + " .D_E_L_E_T_ = '' "
cWhere += " INNER JOIN " + RetSQLName("BI3") + " ON BI3_FILIAL = BAX_FILIAL "
cWhere += " 	AND " + RetSQLName("BI3") + " .D_E_L_E_T_ = '' "
cWhere += " INNER JOIN " + RetSQLName("BB8") + " ON BB8_FILIAL = BAX_FILIAL "
cWhere += " 	AND " + RetSQLName("BB8") + " .D_E_L_E_T_ = '' "
cWhere += " 	AND BB8_CODIGO = BAX_CODIGO "
cWhere += " 	AND BB8_CODINT = BAX_CODINT "
cWhere += " 	AND BB8_CODLOC = BAX_CODLOC "

cWhere += " LEFT JOIN " + RetSQLName("BB6") + " ON BB6_FILIAL = BI3_FILIAL "
cWhere += " 	AND " + RetSQLName("BB6") + ".D_E_L_E_T_ = ' ' "
cWhere += " 	AND BB6_CODIGO = BI3_CODINT || BI3_CODIGO "
cWhere += " 	AND BB6_VERSAO = BI3_VERSAO "
cWhere += " LEFT JOIN " + RetSQLName("BBK") + " ON BBK_FILIAL = BB6_FILIAL "
cWhere += " 	AND " + RetSQLName("BBK") + ".D_E_L_E_T_ = ' ' "
cWhere += " 	AND BBK_CODIGO = BAU_CODIGO "
cWhere += " 	AND BBK_CODINT = BI3_CODINT "
cWhere += " 	AND BBK_CODLOC = BAX_CODLOC "
cWhere += " 	AND BBK_CODESP = BAX_CODESP "
cWhere += " 	AND BBK_CODRED = BB6_CODRED "

cWhere += " LEFT JOIN " + RetSQLName("BBI") + " ON BBI_FILIAL = BAX_FILIAL "
cWhere += " 	AND " + RetSQLName("BBI") + " .D_E_L_E_T_ = '' "
cWhere += " 	AND BBI_CODIGO = BAX_CODIGO "
cWhere += " 	AND BBI_CODINT = BAX_CODINT "
cWhere += " 	AND BBI_CODLOC = BAX_CODLOC "
cWhere += " 	AND BBI_CODESP = BAX_CODESP "
cWhere += " LEFT JOIN " + RetSQLName("B30") + " ON B30_FILIAL = BI3_FILIAL "
cWhere += " 	AND " + RetSQLName("B30") + " .D_E_L_E_T_ = '' "
cWhere += " 	AND B30_CODIGO = BAX_CODIGO "
cWhere += " 	AND B30_CODINT = BI3_CODINT "
cWhere += " 	AND B30_CODPRO = BI3_CODIGO "
cWhere += " 	AND B30_VERSAO = BI3_VERSAO "
cWhere += " LEFT JOIN " + RetSQLName("BT4") + " ON BT4_FILIAL = BAX_FILIAL "
cWhere += " 	AND " + RetSQLName("BT4") + " .D_E_L_E_T_ = '' "
cWhere += " 	AND BT4_CODIGO = BI3_CODINT || BI3_CODIGO "
cWhere += " 	AND BT4_VERSAO = BI3_VERSAO "
cWhere += " 	AND BT4_CODCRE = BAX_CODIGO "


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Parametros
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
for nI:=1 to len(aPar)

	aWhere := strToArray( aPar[nI] , '=' )
	If "'" $ APAR[2]
		APAR[2] := "CaracterInvalido"
	EndIf
	If aWhere[1] == "cCodOpe"
		cCodOpe := aWhere[2]
	ElseIf aWhere[1] == "cCodPlan"
		cCodPlan := aWhere[2]
	ElseIf aWhere[1] == "cVersao"
		cVersao := aWhere[2]
	ElseIf aWhere[1] == "cEspec"
		cEspec := TRIM(PLSGETVINC("BTU_CDTERM", "BAQ", .F., "24",  aWhere[2],.T.))
	EndIf

next


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Where
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cWhere += " WHERE BI3_FILIAL = '" + xFilial("BI3") + "' "
cWhere += " 	AND BI3_CODIGO = '" + cCodPlan + "'" //'PRODUTO PJ LUXO%' " //Recuperar dados do produto
cWhere += " 	AND BI3_CODINT = '"+ cCodOpe +"' " //0001//Operadora do produto
cWhere += " 	AND BI3_VERSAO = '" + cVersao + "' " //001//Versão do produto
cWhere += " 	AND BAX_FILIAL = '" + xFilial("BAX") + "' "
cWhere += " 	AND BAX_CODINT = '"+ cCodOpe +"' " //0001//Operadora do produto
cWhere += " 	AND BAX_CODESP = '" + cEspec + "' " //003//Especialidade convertida de TISS para Protheus
cWhere += " 	AND ( (BBI_ATIVO <> '0') " //Regra da Especialidade //Nível 1, o mais alto
cWhere += " 			OR (B30_ATIVO <> '0'	AND BBI_ATIVO IS NULL ) " //RDA x Plano; Nivel 2
cWhere += " 			OR (BT4_PERM <> '1' AND BBI_ATIVO IS NULL AND B30_ATIVO IS NULL ) " //Rede Ref. no Prod.; Nivel 3
cWhere += " 			OR ( ( (	BI3_ALLRED <> '0'	OR ( BB6_ATIVO <> '0' AND BBK_CODRED = BB6_CODRED))OR (BI3_ALLRED = '0' AND BB6_ATIVO IS NULL) ) "
cWhere += " 				AND (BBI_ATIVO IS NULL AND B30_ATIVO IS NULL AND BT4_PERM IS NULL ) ) )" //Tipo de Rede e AllRed do Produto; Nivel 4; o mais baixo
cWhere += " 	AND (BAX_GUIMED <> '0' OR BAX_GUIMED IS NULL ) "
cWhere += " 	AND (BBI_GUIMED <> '0' OR BBI_GUIMED IS NULL ) "
cWhere += " 	AND BI3_GUIMED <> '0' "
cWhere += " 	AND " + RetSQLName("BAX") + ".D_E_L_E_T_ = '' "
cWhere += " 	AND NOT (BT4_PERM IS NULL AND B30_ATIVO IS NULL AND BBI_ATIVO IS NULL AND BB6_ATIVO IS NULL AND BI3_ALLRED = '0')"


cSql := cSql + cWhere

cSql := ChangeQuery(cSql)

RestArea(aArea)

return( {cAlias,cSql,cWhere,nRegPagina,cCampos,cFieldJ} )


