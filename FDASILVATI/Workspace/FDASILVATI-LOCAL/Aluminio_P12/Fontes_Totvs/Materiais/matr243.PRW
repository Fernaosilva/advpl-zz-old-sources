#Include "PROTHEUS.CH"
#Include "MATR243.CH"

Function MATR243()
	MTR243Proc()
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MTR243Proc
Processa os dados do relatório
@author robson.ribeiro
@since 17/02/2017
@param cAliTemp, character, (Arquivo Temporário)
@param dDtIni, data, (Data Inicial)
@param dDtFim, data, (Data Final)
/*/
//-------------------------------------------------------------------
Function MTR243Proc(cAliTemp,dDtIni,dDtFim)

	Local cAliasTop	:= GetNextAlias()
	Private cPerg       := Padr("MATR243",10)
	Private aCampos	:= {}
	Private nCoLums   := 7

	Default cAliTemp	:= GetNextAlias()
	Default dDtIni	:= cTod("  /  /   ")
	Default dDtFim	:= cTod("  /  /   ")


	PutSx1(cPerg,"01","Data de ?","Data de ?","Data de ?","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","")
	PutSx1(cPerg,"02","Código Matriz?","Código Matriz?","Código Matriz?","mv_ch2","C",FWGETTAMFILIAL,0,0,"G",""         ,"SM0","","","MV_PAR02","","","","","","","","","","","","","","","","",,,)
	If !Pergunte(cPerg,.T.)
		Alert("Rotina cancelada pelo usuario!")
		Return Nil
	EndIf   
	
	//Período de Avaliação
	dDtIni := mv_par01
	dDtFim := mv_par01

	If ValField()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta arquivo TRB                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MontTRB(@cAliTemp)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montar lista com produtos elegiveis                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//GetListPrc(@cListPrc)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa saldo na data inicial                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			GetSaldo(cAliasTop,cAliTemp,dDtIni,dDtFim)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa Relatório                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙadmin
		If !(cAliTemp)->(Eof())
			mt243rel(cAliTemp)
		Else
			Alert("Não há dados")
		Endif
	
		(cAliasTop)->(dbCloseArea())
		(cAliTemp)->(dbCloseArea())
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MontTRB
Monta a estrutura do Arquivo temporário
@author robson.ribeiro
@since 17/02/2017
@param cAliasTRB, character, (Alias do Arquivo Temporário)
/*/
//-------------------------------------------------------------------
Static Function MontTRB(cAliasTRB)

	Local nX
	Local aIndice		:= {}
	Local aLayout		:= {}
	Local aTamQAtu		:= TamSX3("B2_QATU")
	Local cDirFile		:= GetSrvProfString("Startpath","")

	Default cAliasTRB	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Protecao para evitar erros na abertura dos TEMP's        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Substr(cDirFile,Len(cDirFile),Len(cDirFile)+1) <> "\"
		cDirFile += "\"
	EndIf

	Aadd(aCampos,{"FILIAL"		,"C",TamSX3("B1_FILIAL" )[1]	,0})
	Aadd(aCampos,{"MARCA"		,"C",TamSX3("B5_MARCA"  )[1]	,0})
	Aadd(aCampos,{"TIPO"			,"C",TamSX3("B5_TIPOIN" )[1]	,0})
	Aadd(aCampos,{"TIPOEM"		,"C",TamSX3("B5_TPEMBIN")[1]	,0})
	Aadd(aCampos,{"VOLUME"		,"C",TamSX3("B5_VLEMBIN")[1]	,0})
	Aadd(aCampos,{"ESTINI"		,"N",aTamQAtu[1]	,aTamQAtu[2]})
	Aadd(aCampos,{"ESTFIM"		,"N",aTamQAtu[1]	,aTamQAtu[2]})
	Aadd(aCampos,{"QTDPROD"		,"N",aTamQAtu[1]	,aTamQAtu[2]})
	//Aadd(aIndice,"FILIAL+MARCA+TIPO+TIPOEM")
	Aadd(aIndice,"MARCA")
	aLayout := {aCampos,aIndice}

	If !ExistDir(cDirFile)
		MakeDir(cDirFile)
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao do Arquivo de Trabalho                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasTRB := CriaTrab(,.F.)
	DbCreate(cDirFile+cAliasTRB,aLayout[1],__LocalDriver)
	dbUseArea(.T.,__LocalDriver,cDirFile+cAliasTRB,cAliasTRB,.T.)
	DbSelectArea(cAliasTRB)
	For nX := 1 to Len(aLayout[2])
		INDEX ON &(aLayout[2][nX]) TO (aIndice[nX] + OrdBagExt())
	Next nX
	dbClearIndex()
	For nX := 1 to Len(aLayout[2])
		dbSetIndex(aIndice[nX] + OrdBagExt())
	Next nX
	DbSetOrder(1)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetListPrc
Monta a lista com os produtos elegiveis a geração do relatório
@author robson.ribeiro
@since 17/02/2017
@param cListPrc, character, (Alias Temporário da lista de Produtos)
/*/
//-------------------------------------------------------------------
Static Function GetListPrc(cListPrc)

	Local cQuery		:= ""

	cQuery := "SELECT B5_MARCA,B5_TIPOIN,B5_TPEMBIN,B5_VLEMBIN,B5_QTEMBIN,B5_CEME,B5_COD,B2_LOCAL "
	cQuery += "FROM "+ RetSqlName("SB5") +" SB5 JOIN "+ RetSqlName("SB1") +" SB1 ON "
	cQuery += "SB1.B1_FILIAL =  '"+ xFilial("SB1") +"' AND SB1.B1_COD = SB5.B5_COD AND	SB1.D_E_L_E_T_ = ' ' "
	cQuery += "JOIN "+ RetSqlName("SB2") +" SB2 ON SB2.B2_FILIAL = '"+ xFilial("SB2") +"' AND "
	cQuery += "SB2.B2_COD = SB5.B5_COD AND SB2.D_E_L_E_T_ = ' ' WHERE "
	cQuery += "SB5.B5_FILIAL = '"+ xFilial("SB5") +"' AND SB5.D_E_L_E_T_ = ' ' AND SB5.B5_MARCA <> '' AND "
	cQuery += "SB5.B5_TIPOIN <> '' ORDER BY SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cListPrc,.T.,.T.)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSaldo
Busca e grava os saldos dos produtos elegiveis
@author robson.ribeiro
@since 17/02/2017
@param cAliasTmp, character, (Alias Temporário da lista de Produtos)
@param cAliTRB, character, (Arquivo Temporário)
@param dDtIni, data, (Data Inicial)
@param dDtFim, data, (Data Final)
/*/
//-------------------------------------------------------------------
Static Function GetSaldo(cAliasTop,cAliTRB,dDtIni,dDtFim)

	Local nSldIni		:= 0
	Local nSldFim		:= 0
	Local nSldPrd		:= 0
	Local cKeyAtu		:= ""
	Local cKeyAnt		:= ""
	Local aProduto		:= {}
	Local cSB5Filial	:= xFilial("SB5")
	Local dTUltFec	:= GetUlMes(dDtIni) //Data do Ultimo Fechamento
	Local cQuery		:= ""
	Local dAtmes		:= Dtos(dDtIni-1)
	Local dDTdia		:= Dtos(dDtIni)
	Local dDiaIni		:= Dtos(stod(dTUltFec)+1) 
	
	
	//MOVIMENTAÇÕES ATÉ O DIA ANTERIOR A DATA INICIAL A PARTIR DO SO PRIMEIRO
	//DIA CORRENTE DO MÊS.
	cQuery:= " "+Char(13)
	cQuery+= " SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		SUM(SB9.B9_QINI) B9_QINI,0 D1_QUANT, 0 D2_QUANT, 0 D3_QUANT, 'I' AS TPSALDO, ' ' AS TM  "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT JOIN "+RetSqlName("SB9")+" SB9 ON "+Char(13) 
	cQuery+= "			SB9.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND	SB9.B9_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SB9.B9_COD		= SB5.B5_COD "+Char(13)
	cQuery+= "		AND SB9.B9_DATA		= '"+dTUltFec+"' "+Char(13)
	cQuery+= "		AND SB9.B9_LOCAL    	<> ' ' "+Char(13)
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13) 
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13) 
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN "+Char(13) 

	cQuery+= "	UNION "+Char(13)

	cQuery+= "	SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		0 AS B9_QINI, SUM(SD1.D1_QUANT) D1_QUANT, 0 D2_QUANT, 0 D3_QUANT, 'I' AS TPSALDO, ' ' AS TM "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD1")+" SD1 ON "+Char(13)  
	cQuery+= "			SD1.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SD1.D1_COD		= SB5.B5_COD "+Char(13)
	cQuery+= "		AND SD1.D1_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SD1.D1_DTDIGIT	BETWEEN '"+dDiaIni+"' AND '"+dAtmes+"' "+Char(13) 
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13) 
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN "+Char(13) 
	
	cQuery+= "	UNION "+Char(13)

	cQuery+= "	SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		0 AS B9_QINI, 0 AS D1_QUANT, SUM(SD2.D2_QUANT) D2_QUANT, 0 D3_QUANT, 'I' AS TPSALDO, ' ' AS TM "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD2")+" SD2 ON "+Char(13) 
	cQuery+= "			SD2.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SD2.D2_COD		= SB5.B5_COD "+Char(13) 
	cQuery+= "		AND SD2.D2_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SD2.D2_EMISSAO	BETWEEN '"+dDiaIni+"' AND '"+dAtmes+"' "+Char(13)
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13) 
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN "+Char(13) 

	cQuery+= "	UNION "+Char(13)

	cQuery+= "	SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		0 AS B9_QINI, 0 AS D1_QUANT, 0 AS D2_QUANT, SUM(SD3.D3_QUANT) D3_QUANT, 'I' AS TPSALDO, SD3.D3_TM AS TM  "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD3")+" SD3 ON "+Char(13) 
	cQuery+= "			SD3.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SD3.D3_COD		= SB5.B5_COD "+Char(13)
	cQuery+= "		AND SD3.D3_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SD3.D3_EMISSAO	BETWEEN '"+dDiaIni+"' AND '"+dAtmes+"' "+Char(13) 
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13)
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, SD3.D3_TM "+Char(13) 

	//SALDO DO DIA
	cQuery+= "	UNION "+Char(13)

	cQuery+= "	SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		0 AS B9_QINI, SUM(SD1.D1_QUANT) D1_QUANT, "+Char(13)
	cQuery+= "		0 AS D2_QUANT, 0 AS D3_QUANT, 'F' AS TPSALDO, ' ' AS TM "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD1")+" SD1 ON "+Char(13) 
	cQuery+= "			SD1.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SD1.D1_COD		= SB5.B5_COD "+Char(13)
	cQuery+= "		AND SD1.D1_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SD1.D1_DTDIGIT	= '"+dDTdia+"' "+Char(13)
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13)
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN "+Char(13) 

	cQuery+= "	UNION "+Char(13)
	
	cQuery+= "	SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		0 AS B9_QINI, 0 AS D1_QUANT, SUM(SD2.D2_QUANT) D2_QUANT, 0 AS D3_QUANT, 'F' AS TPSALDO, ' ' AS TM "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD2")+" SD2 ON "+Char(13) 
	cQuery+= "			SD2.D_E_L_E_T_		= ' ' "+Char(13)
	cQuery+= "		AND SD2.D2_COD		= SB5.B5_COD "+Char(13)
	cQuery+= "		AND SD2.D2_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SD2.D2_EMISSAO	= '"+dDTdia+"' "+Char(13)
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13) 
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN "+Char(13) 

	cQuery+= "	UNION "+Char(13)
	
	cQuery+= "	SELECT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
	cQuery+= "		0 AS B9_QINI, 0 AS D1_QUANT, 0 AS D2_QUANT, SUM(SD3.D3_QUANT) D3_QUANT, 'F' AS TPSALDO, SD3.D3_TM AS TM "+Char(13)
	cQuery+= "	FROM "+Char(13)
	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD3")+" SD3 ON "+Char(13) 
	cQuery+= "			SD3.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SD3.D3_FILIAL		= SB5.B5_FILIAL "+Char(13)
	cQuery+= "		AND SD3.D3_COD		= SB5.B5_COD "+Char(13)
	cQuery+= "		AND SD3.D3_EMISSAO  	= '"+dDTdia+"' "+Char(13)
 	cQuery+= "		AND SD3.D3_CF			NOT IN ('PR0','PR1') "+Char(13)
	cQuery+= "	WHERE "+Char(13)
	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13)
	cQuery+= "		AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "		AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, SD3.D3_TM "+Char(13) 

 	cQuery+= "	UNION "+Char(13)

	cQuery+= "	SELECT DISTINCT "+Char(13)
	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN, "+Char(13) 
 	cQuery+= "		0 AS B9_QINI, 0 AS D1_QUANT, 0 D2_QUANT, SUM(SD3.D3_QUANT) D3_QUANT, 'P' AS TPSALDO, ' ' AS TM "+Char(13)
	cQuery+= "	FROM "+Char(13)
 	cQuery+= "		"+RetSqlName("SB5")+" SB5 LEFT OUTER JOIN "+RetSqlName("SD3")+" SD3 ON "+Char(13) 
 	cQuery+= "			SD3.D_E_L_E_T_ 	= ' ' "+Char(13)
 	cQuery+= "		AND SD3.D3_FILIAL		= SB5.B5_FILIAL "+Char(13)
 	cQuery+= "		AND SD3.D3_COD		= SB5.B5_COD "+Char(13)
 	cQuery+= "		AND SD3.D3_EMISSAO  	= '"+dDTdia+"' "+Char(13)
 	cQuery+= "		AND SD3.D3_CF			IN ('PR0','PR1') "+Char(13)
	cQuery+= "	WHERE "+Char(13)
 	cQuery+= "			SB5.B5_FILIAL		= '"+xFilial("SB5")+"' "+Char(13)
	cQuery+= "	 	AND SB5.D_E_L_E_T_	= ' ' "+Char(13)
	cQuery+= "	 	AND SB5.B5_MARCA		<> ' ' "+Char(13)
	cQuery+= "	GROUP BY "+Char(13)
 	cQuery+= "		SB5.B5_MARCA, SB5.B5_TIPOIN, SB5.B5_TPEMBIN, SB5.B5_VLEMBIN, SB5.B5_QTEMBIN "+Char(13) 	
	
	cQuery:= ChangeQuery(cQuery)

	If Select(cAliasTop) > 0
		(cAliasTop)->(DbCloseArea())
	Endif
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery ), cAliasTop, .F., .T. )
	
	
	cKeyAtu := (cAliasTop)->(B5_MARCA+B5_TIPOIN+B5_TPEMBIN+B5_VLEMBIN)
	
	While !(cAliasTop)->(Eof())

		If cKeyAtu == (cAliasTop)->(B5_MARCA+B5_TIPOIN+B5_TPEMBIN+B5_VLEMBIN)
			If (cAliasTop)->TPSALDO == "I"
				nSldIni +=  ( (cAliasTop)->B9_QINI  + (cAliasTop)->D1_QUANT +  IIF((cAliasTop)->TM < '500',(cAliasTop)->D3_QUANT,(cAliasTop)->D3_QUANT * (-1) ) - (cAliasTop)->D2_QUANT ) * IIf((cAliasTop)->B5_QTEMBIN == 0, 1, (cAliasTop)->B5_QTEMBIN)
			ElseIF (cAliasTop)->TPSALDO == "F"
				
				nSldFim += (((cAliasTop)->D1_QUANT + IIF((cAliasTop)->TM < '500',(cAliasTop)->D3_QUANT,(cAliasTop)->D3_QUANT * (-1) ) ) - (cAliasTop)->D2_QUANT) * IIf((cAliasTop)->B5_QTEMBIN == 0, 1, (cAliasTop)->B5_QTEMBIN)  
			Else	
				nSldPrd += (cAliasTop)->D3_QUANT * IIf((cAliasTop)->B5_QTEMBIN == 0, 1, (cAliasTop)->B5_QTEMBIN)
			Endif		
			
			aProduto := {(cAliasTop)->B5_MARCA,(cAliasTop)->B5_TIPOIN,(cAliasTop)->B5_TPEMBIN,(cAliasTop)->B5_VLEMBIN}
		
			(cAliasTop)->(dbSkip())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando mudar o produto, grava o registro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cKeyAtu <> (cAliasTop)->(B5_MARCA+B5_TIPOIN+B5_TPEMBIN+B5_VLEMBIN) .OR. (cAliasTop)->(Eof())
				cKeyAnt := cKeyAtu
				cKeyAtu := (cAliasTop)->(B5_MARCA+B5_TIPOIN+B5_TPEMBIN+B5_VLEMBIN)
		
				Reclock(cAliTRB,.T.)
				(cAliTRB)->FILIAL		:= cSB5Filial
				(cAliTRB)->MARCA		:= aProduto[1]
				(cAliTRB)->TIPO		:= aProduto[2]
				(cAliTRB)->TIPOEM		:= aProduto[3]
				(cAliTRB)->VOLUME		:= aProduto[4]
				(cAliTRB)->ESTINI		:= nSldIni  
				(cAliTRB)->ESTFIM		:= (nSldIni + nSldFim + nSldPrd)   
				(cAliTRB)->QTDPROD	:= nSldPrd  
				(cAliTRB)->(MsUnLock())
			
				nSldIni := 0
				nSldFim := 0
				nSldPrd := 0
			EndIf
		EndIf
	EndDo

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GetProd
Retorna o saldo Produzido no periodo
@author robson.ribeiro
@since 17/02/2017
@param cProduto, character, (Código do Produto)
@param cLocal, character, (Armazém)
@param dDtIni, data, (Data Inicial)
@param dDtFim, data, (Data Final)
@return ${return}, ${Quantidade produzida}
/*/
//-------------------------------------------------------------------
Static Function GetProd(cProduto,cLocal,dDtIni,dDtFim)

	Local cQuery		:= ""
	Local cAliasTmp		:= GetNextAlias()
	Local nRet			:= 0

	cQuery := "SELECT SUM(SD3.D3_QUANT) AS QUANT, SD3.D3_COD "
	cQuery += "FROM "+ RetSqlName("SD3") +" SD3 JOIN "+ RetSqlName("SB1") +" SB1 ON "
	cQuery += "SB1.B1_FILIAL = '"+ xFilial("SB1") +"' AND SB1.B1_COD = SD3.D3_COD AND "
	cQuery += "SB1.D_E_L_E_T_ = ' ' WHERE SD3.D3_FILIAL = '"+ xFilial("SD3") +"' AND "
	cQuery += "SD3.D3_COD = '"+ cProduto +"' AND SD3.D_E_L_E_T_ = ' ' AND "
	cQuery += "SD3.D3_ESTORNO = ' ' AND SD3.D3_OP <> ' ' AND "
	cQuery += "SD3.D3_CF IN ('PR0','PR1') AND SD3.D3_LOCAL = '"+ cLocal +"' AND "
	cQuery += "SD3.D3_EMISSAO BETWEEN '"+ DtoS(dDtIni) +"' AND '"+ DtoS(dDtFim) +"' AND "
	cQuery += "SD3.D_E_L_E_T_ = ' ' GROUP BY SD3.D3_COD"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)

	While !(cAliasTmp)->(Eof())
		nRet := (cAliasTmp)->QUANT
		Exit
	EndDo

	(cAliasTmp)->(dbCloseArea())

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValField
Valida se o ambiente está preparada para geração do relatório
@author robson.ribeiro
@since 20/02/2017
@return ${return}, ${Possui ou não os campos no ambiente}
/*/
//-------------------------------------------------------------------
Static Function ValField()

	Local aArea		:= GetArea()
	Local aAreaSB5	:= SB5->(GetArea())
	Local lRet			:= .F.

	If 	(SB5->(FieldPos("B5_TIPOIN" )) > 0 .And. SB5->(FieldPos("B5_TPEMBIN")) > 0 .And. SB5->(FieldPos("B5_VLEMBIN")) > 0 .And. SB5->(FieldPos("B5_QTEMBIN")) > 0)
		lRet := .T.
	Else
		Help(,,"MATR243 / UPDEST58",,"Os campos necessários para geração do relatório não estão disponíveis. Executar UPDEST58.",1,0)
	EndIf

	RestArea(aAreaSB5)
	RestArea(aArea)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MT234REL ³ Autor ³Alan S. R. Oliveira    ³ Data ³20/02/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Relatorio Producao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mt243rel(cAliTemp)

Local oReport
Private cArqtemp :=  cAliTemp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:=ReportDef()
oReport:PrintDialog()
                   
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ReportDef³Autor  ³Alexandre Inacio Lemes ³Data  ³06/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emiss„o da rela‡„o de Compras                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oExpO1: Objeto do relatorio                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local aOrdem   := {"Produto","Data De Digitacao",}
Local aArea	 := Getarea() 
Local cPictImp := X3Picture("D1_TOTAL")
Local nTamSX1  := Len(SX1->X1_GRUPO)
Local nz       := 1
Local nx       := 1

Local oReport 
Local oSection
Local oSection1
Local oSection2
Local oSection3
Local oSection4
Local oSection5
Local oSection6
Local oSection7
Local oSection8
Local oSection9

Local lPixel		:= .F.   
Local bBlock 		:= ""
Local cAlign		:= "2"
Local lLineBreak  := .T.
Local cHeaderAlign:= ""
Local lCellBreak	:= .F.
Local nColSpace 
Local lAutoSize	:= .F.
Local nClrBack 
Local nClrFore
Local lBold		:= .F.
Local nTampag		:= 0 

Private cTitle   := ""


oReport:= TReport():New("MTR243",cTitle,cPerg, {|oReport| ReportPrint(oReport)},STR0013+" "+STR0014)//Este relatorio ira Controle de"+" "+"Produção e Estoque"
oReport:SetTotalInLine(.F.)
oReport:SetPortrait()
oReport:lDisableOrientation := .T.
//oReport:ShowParamPage(.F.)
//oReport:lPrtParamPage := .F.

//Definição das Sections do Relatorio
oSection1:= TRSection():New(oReport, STR0012,, , .F., .T.) //Controle de Produção e Estoque
oSection1:SetTotalInLine(.T.)
oSection1:SetHeaderPage()
oSection1:SetHeaderSection(.F.)
oSection1:SetLineStyle(.F.)
oSection1:SetReadOnly()
oSection1:SetNoFilter(cArqtemp)
TRCell():New(oSection1,"OS01","", "" ,, 008, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection1,"RAZ" ,"", "" ,, 080.2, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Razão Social
TRCell():New(oSection1,"CNPJ","", "" ,, 080.2, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //CNPJ

//Data Producao
oSection2:= TRSection():New(oReport, STR0012,, , .F., .T.)
oSection2:SetTotalInLine(.T.)
oSection2:SetHeaderPage()
oSection2:SetHeaderSection(.F.)
oSection2:SetLineStyle(.F.)
oSection2:SetReadOnly()
oSection2:SetNoFilter(cArqtemp)
TRCell():New(oSection2,"OS02" ,"", "" 	,, 008	  , lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection2,"DTCAB","", ""	,, 070.2 , lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)  //Data da Produção
TRCell():New(oSection2,"DTDIA","", ""	,, 090.2 , lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)

//PRODUTOS
oSection3:= TRSection():New(oReport, STR0012,, , .F., .T.)
oSection3:SetTotalInLine(.T.)
oSection3:SetHeaderPage()
oSection3:SetHeaderSection(.F.)
oSection3:SetLineStyle(.F.)
oSection3:SetReadOnly()
oSection3:SetNoFilter(cArqtemp)
TRCell():New(oSection3,"OS03","", "" ,, 10, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,.F.)
TRCell():New(oSection3,"FIL" 	,"", STR0019 	,, 21, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Filial
TRCell():New(oSection3,"PROD1"	,"", STR0020 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 1
TRCell():New(oSection3,"PROD2"	,"", STR0021 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 2
TRCell():New(oSection3,"PROD3"	,"", STR0022 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 3
TRCell():New(oSection3,"PROD4"	,"", STR0023 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 4
TRCell():New(oSection3,"PROD5"	,"", STR0024 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 5
TRCell():New(oSection3,"PROD6"	,"", STR0025 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 6
TRCell():New(oSection3,"PROD7"	,"", STR0026 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Produto 7
TRCell():New(oSection3,"TOT"	,"", STR0027 	,, 17, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold) //Total

//TOTAIS
oSection4:= TRSection():New(oReport, STR0012,, , .F., .T.)
oSection4:SetTotalInLine(.T.)
oSection4:SetHeaderPage()
oSection4:SetHeaderSection(.F.)
oSection4:SetLineStyle(.F.)
oSection4:SetReadOnly()
oSection4:SetNoFilter(cArqtemp)
TRCell():New(oSection4,"OS04"	,"", "" 		,, 10, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"FIL" 	,"", STR0019 	,, 21, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD1"	,"", STR0020 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD2"	,"", STR0021 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD3"	,"", STR0022 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD4"	,"", STR0023 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD5"	,"", STR0024 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD6"	,"", STR0025 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"PROD7"	,"", STR0026 	,, 20, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection4,"TOT"	,"", STR0027 	,, 17, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)

oSection5:= TRSection():New(oReport, STR0012,, , .F., .T.)
oSection5:SetTotalInLine(.T.)
oSection5:SetHeaderPage()
oSection5:SetHeaderSection(.F.)
oSection5:SetLineStyle(.F.)
oSection5:SetReadOnly()
oSection5:SetNoFilter(cArqtemp)
TRCell():New(oSection5,"OS05"	,"", "",,	008  , lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)
TRCell():New(oSection5,"CON5" 	,"", "",,	161.4, lPixel   ,{|| bBlock }, cAlign , lLineBreak , cHeaderAlign , lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)

Return(oReport)

Static Function ReportPrint(oReport)

	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	Local oSection3 := oReport:Section(3)
	Local oSection4 := oReport:Section(4)
	Local oSection5 := oReport:Section(5)
	
	Local nLin      := 0
	Local ny        := 1
	Local nz        := 0
	Local ntotmar   := 0 //Total Marca
	Local nTotEsti  := 0 //Total Estoque Inicial
	Local nTotprod  := 0 //Total Produzido
	Local nTotEstf  := 0 //Total Estoque Final
	Local aTogEsti  := {} //Total Geral Estoque Inicial
	Local aTogprod  := {} //Total Geral Produzido
	Local aTogEstf  := {} //Total Geral Estoque Final
	Local nTogEsti  := 0 //Final Total Geral Estoque Inicial
	Local nTogprod  := 0 //Final Total Geral Produzido
	Local nTogEstf  := 0 //Final Total Geral Estoque Final
	Local aTotSaid  := {}//Total das Saídas
	Local nTotSaid  := 0 //Final Total das Saídas
	Local nrecsm0
	Local cCodMat
	Local cCgcMat   
	      
	
	
	DbSelectArea ("SM0")
	nrecsm0:= SM0->(Recno())
	
	If SM0->(DbSeek (cEmpAnt+MV_PAR02,.T.))
		Alltrim(cCodMat) := SM0->M0_NOMECOM	
		Alltrim(cCgcMat) := SM0->M0_CGC
	Else
		AllTrim(cCodMat) := SM0->M0_NOMECOM
		Alltrim(cCgcMat) := SM0->M0_CGC
	Endif
	
	SM0->(DbGoTo(nrecsm0))
	
	oReport:SetMeter((cArqtemp)->(LastRec()))
	
	oSection5:Init()
	oReport:IncMeter()
	oSection5:Cell("OS05"):lVisible := .T.
	oSection5:Cell("CON5"):SetValue(UPPER(STR0012))
	oSection5:Cell("CON5"):SetAlign(2)
	oSection5:Cell("CON5"):SetBorder("ALL")
	oSection5:Printline()

	oReport:IncMeter()
	oSection5:Cell("OS05"):lVisible := .T.
	oSection5:Cell("CON5"):SetValue(upper(STR0028))
	oSection5:Cell("CON5"):SetAlign(2)
	oSection5:Cell("CON5"):SetBorder("ALL")
	oSection5:Printline()
	
	oSection1:Init()
	oReport:IncMeter()
	oSection1:Cell("OS01"):lVisible := .T.
	oSection1:Cell("RAZ"):SetValue(STR0016)
	oSection1:Cell("RAZ"):SetAlign(1)
	oSection1:Cell("RAZ"):SetBorder("LEFT")
	oSection1:Cell("RAZ"):SetBorder("TOP")
	oSection1:Cell("RAZ"):SetBorder("RIGHT")
	
	oSection1:Cell("CNPJ"):SetValue(STR0017)
	oSection1:Cell("CNPJ"):SetAlign(1)
	oSection1:Cell("CNPJ"):SetBorder("LEFT")
	oSection1:Cell("CNPJ"):SetBorder("TOP")
	oSection1:Cell("CNPJ"):SetBorder("RIGHT")
	oSection1:Printline()

	oReport:IncMeter()
	oSection1:Cell("OS01"):lVisible := .T.
	oSection1:Cell("RAZ"):SetValue(cCodMat)
	oSection1:Cell("RAZ"):SetAlign(2)
	oSection1:Cell("RAZ"):SetBorder("TOP",0)
	
	oSection1:Cell("CNPJ"):SetValue(cCgcMat)
	oSection1:Cell("CNPJ"):SetAlign(2)
	oSection1:Cell("CNPJ"):SetBorder("TOP",0)
	oSection1:Printline()
	
	oReport:IncMeter()
	oSection1:Cell("OS01"):lVisible := .T.
	oSection1:Cell("RAZ"):SetValue("")
	oSection1:Cell("RAZ"):SetBorder("LEFT",0)
	oSection1:Cell("RAZ"):SetBorder("RIGHT",0)
	oSection1:Cell("RAZ"):SetBorder("TOP")
	
	oSection1:Cell("CNPJ"):SetValue("")
	oSection1:Cell("CNPJ"):SetBorder("LEFT",0)
	oSection1:Cell("CNPJ"):SetBorder("RIGHT",0)
	oSection1:Cell("CNPJ"):SetBorder("TOP")
	oSection1:Printline()
		
	oSection2:Init()
	oReport:IncMeter()
	oSection2:Cell("OS02"):lVisible := .T.
	oSection2:Cell("DTCAB"):SetValue(STR0018)
	oSection2:Cell("DTCAB"):SetBorder("ALL")
	oSection2:Cell("DTDIA"):SetValue(dToc(MV_PAR01))
	oSection2:Cell("DTDIA"):SetAlign(2)
	oSection2:Cell("DTDIA"):SetBorder("ALL")
	oSection2:Printline()
	
 	((cArqtemp)->(DbGotop()))
 	
	While !(cArqtemp)->(Eof())
			If oReport:Cancel()
				Exit
			EndIf
			nLin++
			
			//Cabeçalho
			If nLin == 1
				oSection3:Init()
		 		oReport:IncMeter()
		 		oSection3:Cell("OS03"):lVisible := .T.
		 		oSection3:Cell("FIL"):SetValue(SM0->M0_CGC)
		 		oSection3:Cell("FIL"):SetAlign(2)
				oSection3:Cell("FIL"):SetBorder("ALL")
				For nz:=1 To nColums
					oSection3:Cell("PROD"+StrZero(nz,1)):SetValue(STR0029+" "+StrZero(nz,1))
					oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(2)
					oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				Next nz
				oSection3:Cell("TOT"):SetValue("Total")
				oSection3:Cell("FIL"):SetAlign(2)
				oSection3:Cell("TOT"):SetBorder("ALL")
				oSection3:Printline()
	 		Endif
	 		
	 		//Estoque Inicial
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0001) //"Estoque Inicial"
					oSection3:Cell("FIL"):SetAlign(1)
					oSection3:Cell("FIL"):SetBorder("ALL")
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue((cArqtemp)->&(aCampos[6][1]))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture(PesqPict( "SB2", "B2_QATU"))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				nTotEsti += (cArqtemp)->&(aCampos[6][1])
				aadd(aTogEsti,(cArqtemp)->&(aCampos[6][1]))
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue(nTotEsti)
			oSection3:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			nTotEsti := 0
			(cArqtemp)->(DbGoto(nLin))
			
			//Marca do Produto
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0002)//"Marca do Produto"
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue(ALLTRIM((cArqtemp)->&(aCampos[2][1])))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture("@!")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(2)
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue("")
			oSection3:Cell("TOT"):SetPicture("@!")
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			(cArqtemp)->(DbGoto(nLin))
			
			//Tipo do Produto
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0003)//"Tipo do Produto"
					oSection3:Cell("FIL"):SetBorder("ALL")
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue(ALLTRIM((cArqtemp)->&(aCampos[3][1])))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture("@!")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(2)
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue("")
			oSection3:Cell("TOT"):SetPicture("@!")
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			(cArqtemp)->(DbGoto(nLin))
			
			//Tipo de Embalagem
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0004)//"Tipo de Embalagem"
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue(ALLTRIM((cArqtemp)->&(aCampos[4][1])))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture("@!")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(2)
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue("")
			oSection3:Cell("TOT"):SetPicture("@!")
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			(cArqtemp)->(DbGoto(nLin))

			//Volume da Embalagem
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0005)//"Volume da Embalagem"
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue(ALLTRIM((cArqtemp)->&(aCampos[5][1])))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture("@!")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(2)
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue("")
			oSection3:Cell("TOT"):SetPicture("@!")
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			(cArqtemp)->(DbGoto(nLin))

			//Quantidade Produzida
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0006)//"Quantidade Produzida"
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue((cArqtemp)->&(aCampos[8][1]))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture(PesqPict( "SB2", "B2_QATU"))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
				nTotprod += (cArqtemp)->&(aCampos[8][1])
				aadd(aTogprod,(cArqtemp)->&(aCampos[8][1]))
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue(nTotprod)
			oSection3:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
			oSection3:Cell("TOT"):SetAlign(2)
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			nTotprod := 0
			(cArqtemp)->(DbGoto(nLin))

			//Estoque Final
	 		For nz:=1 To nColums
	 			If nz == 1
					oSection3:Cell("FIL"):SetValue(STR0007)//"Estoque Final"
				Endif
				oSection3:Cell("PROD"+StrZero(nz,1)):SetValue((cArqtemp)->&(aCampos[7][1]))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetPicture(PesqPict( "SB2", "B2_QATU"))
				oSection3:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
				oSection3:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
				nTotEstf += (cArqtemp)->&(aCampos[7][1])
				aadd(aTogEstf,(cArqtemp)->&(aCampos[7][1]))
				(cArqtemp)->(DbSkip())
			Next nz
			oSection3:Cell("TOT"):SetValue(nTotEstf)
			oSection3:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
			oSection3:Cell("TOT"):SetAlign(2)
			oSection3:Cell("TOT"):SetBorder("ALL")
			oSection3:Printline()
			nTotEstf:= 0
			(cArqtemp)->(DbGoto(nLin))
			Exit			
	Enddo
	
	//Totalizadores
	oSection4:Init()
	oReport:IncMeter()
	
	//Estabelecimentos	
	oSection4:Cell("OS04"):lVisible := .T. 		
	oSection4:Cell("FIL"):SetValue(STR0015)//"Soma Todos os Estabelecimentos"
	oSection4:Cell("FIL"):SetBorder("ALL")
	For nz:=1 To nColums
		oSection4:Cell("PROD"+StrZero(nz,1)):SetBorder("")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetPicture("@!")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
	Next nz
	oSection4:Cell("TOT"):SetValue("")
	oSection4:Cell("TOT"):SetPicture("@!")
	oSection4:Cell("TOT"):SetBorder("ALL")
	oSection4:Printline()
	
	//Total Estoque Inicial	 		
	oSection4:Cell("FIL"):SetValue(STR0008)//"Total Estoque Inicial (A)"
	oSection4:Cell("FIL"):SetBorder("ALL")
	For nz:=1 To nColums
		oSection4:Cell("PROD"+StrZero(nz,1)):SetValue(aTogEsti[nz])
		oSection4:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetPicture(PesqPict( "SB2", "B2_QATU"))
		oSection4:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
		nTogEsti+= aTogEsti[nz]
		aadd(aTotSaid,aTogEsti[nz])
	Next nz
	oSection4:Cell("TOT"):SetValue(nTogEsti)
	oSection4:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
	oSection4:Cell("TOT"):SetAlign(3)
	oSection4:Cell("TOT"):SetBorder("ALL")
	oSection4:Printline()
	
	//Total Quantidade Produzida	 		
	oSection4:Cell("FIL"):SetValue(STR0009)//"Total Quantidade Produzida (B)"
	oSection4:Cell("FIL"):SetBorder("ALL")
	For nz:=1 To nColums
		oSection4:Cell("PROD"+StrZero(nz,1)):SetValue(aTogprod[nz])
		oSection4:Cell("PROD"+StrZero(nz,1)):SetPicture(PesqPict( "SB2", "B2_QATU"))
		oSection4:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
		nTogprod+=aTogprod[nz]
		aTotSaid[nz]+=aTogprod[nz]
	Next nz
	oSection4:Cell("TOT"):SetValue(nTogprod)
	oSection4:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
	oSection4:Cell("TOT"):SetBorder("ALL")
	oSection4:Cell("TOT"):SetAlign(3)
	oSection4:Printline()
	
	//Total Estoque Final	 		
	oSection4:Cell("FIL"):SetValue(STR0010)//"Total Estoque Final (C)"
	oSection4:Cell("FIL"):SetBorder("ALL")
	For nz:=1 To nColums
		oSection4:Cell("PROD"+StrZero(nz,1)):SetValue(aTogEstf[nz])
		oSection4:Cell("PROD"+StrZero(nz,1)):SetPicture(PesqPict( "SB2", "B2_QATU"))
		oSection4:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
		nTogEstf+=aTogEstf[nz]
		aTotSaid[nz]-=aTogEstf[nz]
	Next nz
	oSection4:Cell("TOT"):SetValue(nTogEstf)
	oSection4:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
	oSection4:Cell("TOT"):SetBorder("ALL")
	oSection4:Cell("TOT"):SetAlign(3)
	oSection4:Printline()

	//Total das Saidas	 		
	oSection4:Cell("FIL"):SetValue(STR0011)//"Total das Saídas (A+B-C)"
	oSection4:Cell("FIL"):SetBorder("ALL")
	For nz:=1 To nColums
		oSection4:Cell("PROD"+StrZero(nz,1)):SetValue(aTotSaid[nz])
		oSection4:Cell("PROD"+StrZero(nz,1)):SetBorder("ALL")
		oSection4:Cell("PROD"+StrZero(nz,1)):SetAlign(3)
		nTotSaid+=aTotSaid[nz] 
	Next nz
	oSection4:Cell("TOT"):SetValue(nTotSaid)
	oSection4:Cell("TOT"):SetPicture(PesqPict( "SB2", "B2_QATU"))
	oSection4:Cell("TOT"):SetBorder("ALL")
	oSection4:Cell("TOT"):SetAlign(3)
	oSection4:Printline()
	
	//finalizo as sections
	oSection1:Finish()
	oSection2:Finish()
	oSection3:Finish()
	oSection4:Finish()
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetUlMes   ³Autor ³ TOTVS S/A            ³ Data ³22/12/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo DE ou Em Terceiros de um  produto.         ³±±
±±³          ³ Esta funcao foi baseada na SaldoTerc (SIGACUSA).           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ dDataAte = Datra final do processamento                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetUlMes(dAtmes)

Local dRet
Local cQuery		:= ""
Local cAliasTRB	:= GetNextAlias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Query que retorna a 1a data menor que a data Ate         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT SB9.B9_DATA "
cQuery += "FROM "+ RetSqlName("SB9") +" SB9 "
cQuery += "WHERE SB9.B9_FILIAL = '"+ xFilial("SB9") + "' AND SB9.B9_DATA <= '"+ Dtos(dAtmes)+"' AND SB9.D_E_L_E_T_ = ' '" 
cQuery += "ORDER BY 1 DESC "
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

dRet := (cAliasTRB)->B9_DATA

(cAliasTRB)->(dbCloseArea())

Return dRet

