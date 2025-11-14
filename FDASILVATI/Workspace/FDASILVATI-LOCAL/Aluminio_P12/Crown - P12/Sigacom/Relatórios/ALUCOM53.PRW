#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM53 ³ Autor ³ Alex Borges           ³ Data ³ 03/04/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina que exporta em arquivo CSV, notas fiscais de Exportação±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamado 290678	                                    		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano   ³22/05/14³296888 ³ Chamado: 296888 Inclui pergunta MV_PAR13    ³±±
±±³Guedes    ³        ³       ³ Abrir CSV automatico no excel               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe    ³15/08/14³296888 ³ Chamado: 296888 Tratamento para tabelas que ³±±
±±³Geraldo   ³        ³       ³ sao compartilhadas x exclusivas             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo   ³20/01/15³ 308689³ inclusao da taxa do dolar do dia anterios a ³±±
±±³Lima      ³        ³       ³ emissao da nota e inclui nota de complemento³±±
±±³          ³        ³       ³ de preco                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex B.   ³21/03/16³ 343791³ Inclusao do Campo Invoice(F2_INVOICE)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³William R.³07/12/17³#368439³ Inclusao do Campo CFOP e Descricao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³William R.³13/12/17³#372457³ Alterado campos da F2 para D2 por item da NF³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM53()

	_cPerg   := "ALUCOM53  "
	CDIRPAD	 := ""
	_lCliExc := .T.
	_lTraExc := .T.

	//Felipe - 15/08/14 - Verifica se cliente eh compartilhado ou exclusivo
	dbSelectArea("SX2")
	dbSetOrder(1)
	dbSeek("SA1")
	If SX2->X2_MODO == "C"
		_lCliExc := .F.
	EndIf

	//Felipe - 15/08/14 - Verifica se transportadora eh compartilhado ou exclusivo
	dbSeek("SA4")
	If SX2->X2_MODO == "C"
		_lTraExc := .F.
	EndIf

	AjustaSX1(_cPerg)

	If !pergunte(_cPerg,.T.)
		Return
	EndIf

	CCAMINHO := cGetFile(CDIRPAD, "Selecione o diretório para salvar o arquivo CSV...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
	// RICARDO LIMA - 20/01/15
	//aCampos := {"F2_FILIAL","F2_TIPO","F2_DOC","F2_EMISSAO","A1_NOME","A1_MUN","D2_COD","B1_DESC","M2_MOEDA2","D2_QUANT","D2_PRCVEN","F2_VALMERC","F2_FRETE","F2_VALBRUT","A4_NOME","F2_VOLUME1","F2_PLIQUI","F2_PBRUTO","F2_A_CTNR","F2_A_PLACA","F2_COND"} // Alex 21/03/2016 Chamado 343791
	//aCampos := {"F2_FILIAL","F2_TIPO","F2_DOC","F2_INVOICE","F2_EMISSAO","A1_NOME","A1_MUN","D2_COD","B1_DESC","M2_MOEDA2","D2_QUANT","D2_PRCVEN","F2_VALMERC","F2_FRETE","F2_VALBRUT","A4_NOME","F2_VOLUME1","F2_PLIQUI","F2_PBRUTO","F2_A_CTNR","F2_A_PLACA","F2_COND"} //#368439.o
	aCampos := {"F2_FILIAL","F2_TIPO","F2_DOC","F2_INVOICE","F2_EMISSAO","A1_NOME","A1_MUN","D2_COD","B1_DESC","M2_MOEDA2","D2_QUANT","D2_PRCVEN","F2_VALMERC","F2_FRETE","F2_VALBRUT","A4_NOME","F2_VOLUME1","F2_PLIQUI","F2_PBRUTO","F2_A_CTNR","F2_A_PLACA","F2_COND","D2_CF","X5_DESCRI"} //#368439.n

	cNomeRel := CCAMINHO+"ALUCOM53.CSV"

	/*
	#368439.bo
	// RICARDO LIMA - 20/01/15
	_cQuery := " SELECT F2.F2_FILIAL, F2.F2_TIPO, F2.F2_DOC, F2.F2_INVOICE, F2.F2_EMISSAO, "
	_cQuery += "        ( SELECT A1_NOME  "
	_cQuery += "            FROM " + RetSQLName("SA1")
	_cQuery += "           WHERE A1_COD     = F2.F2_CLIENTE "
	_cQuery += "             AND A1_LOJA    = F2.F2_LOJA  "

	//Felipe - 15/08/14 - Tratamento para tabelas que sao compartilhadas x exclusivas
	If _lCliExc
	_cQuery += "         AND A1_FILIAL  = F2.F2_FILIAL "
	EndIf

	_cQuery += "             AND D_E_L_E_T_ = '') A1_NOME, "
	_cQuery += "        ( SELECT A1_MUN  "
	_cQuery += "            FROM " + RetSQLName("SA1")
	_cQuery += "           WHERE A1_COD     = F2.F2_CLIENTE "
	_cQuery += "             AND A1_LOJA    = F2.F2_LOJA  "

	//Felipe - 15/08/14 - Tratamento para tabelas que sao compartilhadas x exclusivas
	If _lCliExc
	_cQuery += "         AND A1_FILIAL  = F2.F2_FILIAL "
	EndIf

	_cQuery += "             AND D_E_L_E_T_ = '') A1_MUN, "
	_cQuery += "        D2.D2_COD, "
	_cQuery += "        ( SELECT B1_DESC "
	_cQuery += "            FROM " + RetSQLName("SB1")
	_cQuery += "           WHERE B1_FILIAL  = F2.F2_FILIAL "
	_cQuery += "             AND B1_COD     = D2.D2_COD "
	_cQuery += "             AND D_E_L_E_T_ = '') B1_DESC, "
	_cQuery += "        D2.D2_QUANT, "
	_cQuery += "        D2.D2_PRCVEN, "
	_cQuery += "        F2.F2_VALMERC, "
	_cQuery += "        F2.F2_FRETE, "
	_cQuery += "        F2.F2_VALBRUT, "
	_cQuery += "        ( SELECT A4_NOME  "
	_cQuery += "            FROM " + RetSQLName("SA4")
	_cQuery += "           WHERE A4_COD = F2.F2_TRANSP "

	//Felipe - 15/08/14 - Tratamento para tabelas que sao compartilhadas x exclusivas
	If _lTraExc
	_cQuery += "         AND A4_FILIAL = F2.F2_FILIAL "
	EndIf

	_cQuery += "             AND D_E_L_E_T_ = '') A4_NOME , "
	_cQuery += "        F2.F2_VOLUME1, "
	_cQuery += "        F2.F2_PLIQUI, "
	_cQuery += "        F2.F2_PBRUTO, "
	_cQuery += "        F2.F2_A_CTNR, "
	_cQuery += "        F2.F2_A_PLACA, "
	_cQuery += "        F2.F2_COND "
	_cQuery += "   FROM " + RetSQLName("SF2")+" F2, "
	_cQuery += "        " + RetSQLName("SD2")+" D2 "
	_cQuery += "  WHERE F2.F2_FILIAL = D2.D2_FILIAL "
	_cQuery += "    AND F2.F2_DOC   = D2.D2_DOC "
	_cQuery += "    AND F2.F2_SERIE = D2.D2_SERIE "

	//  Adriano Guedes  em  22/05/14 chamado : 296888
	If MV_PAR13 = 1
	_cQuery += "    AND F2.F2_EST = 'EX' "
	Elseif MV_PAR13 = 2
	_cQuery += "    AND F2.F2_EST <> 'EX' "
	Endif
	// RICARDO LIMA - 20/01/15
	_cQuery += "    AND F2.F2_TIPO IN ('N','C') "
	_cQuery += "    AND F2.F2_FILIAL  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
	_cQuery += "    AND F2.F2_DOC     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
	_cQuery += "    AND F2.F2_EMISSAO BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"' "
	_cQuery += "    AND F2.F2_CLIENTE BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"' "
	_cQuery += "    AND F2.F2_TRANSP  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"' "
	_cQuery += "    AND D2.D2_COD     BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"' "
	_cQuery += "    AND D2.D2_TP = 'PA'  "

	_cQuery += "    AND F2.D_E_L_E_T_ = '' "
	_cQuery += "    AND D2.D_E_L_E_T_ = '' "
	_cQuery += " ORDER BY F2.F2_FILIAL, F2.F2_EMISSAO "

	#368439.eo
	*/

	// #368439.bn
	
	/*
	// #372457.bo - William Rodrigues
	_cQuery := " SELECT F2.F2_FILIAL, F2.F2_TIPO, F2.F2_DOC, F2.F2_INVOICE, F2.F2_EMISSAO, " + CRLF
	_cQuery += " 	A1.A1_NOME, A1.A1_MUN, SUBSTR(B1.B1_DESC,1,45) B1_DESC, A4.A4_NOME,    " + CRLF
	_cQuery += "	D2.D2_COD, F2.F2_VOLUME1,F2.F2_PLIQUI, F2.F2_PBRUTO, F2.F2_A_CTNR,     " + CRLF
	_cQuery += "	F2.F2_A_PLACA, F2.F2_COND, D2.D2_CF, X5.X5_DESCRI, F2.F2_VOLUME1,      " + CRLF
	_cQuery += "	F2.F2_PLIQUI, F2.F2_PBRUTO, F2.F2_A_CTNR, F2.F2_A_PLACA, F2.F2_COND,   " + CRLF
	_cQuery += "	D2.D2_QUANT, D2.D2_PRCVEN, F2.F2_VALMERC, F2.F2_FRETE, F2.F2_VALBRUT   " + CRLF
	// #372457.eo - William Rodrigues
	*/
	//  #372457.bn - William Rodrigues
	_cQuery := " SELECT F2.F2_FILIAL, F2.F2_TIPO, F2.F2_DOC, F2.F2_INVOICE, F2.F2_EMISSAO, " + CRLF
 	_cQuery += "	A1.A1_NOME, A1.A1_MUN, D2.D2_COD, SUBSTR(B1.B1_DESC,1,45) B1_DESC,     " + CRLF
 	_cQuery += "	D2.D2_QUANT, D2.D2_PRCVEN, D2.D2_TOTAL, D2.D2_VALBRUT, D2.D2_VALFRE,   " + CRLF 
	_cQuery += "	A4_NOME, D2.D2_PESO, F2.F2_VOLUME1, F2.F2_PBRUTO, F2.F2_A_CTNR,        " + CRLF
	_cQuery += "	F2.F2_A_PLACA, F2.F2_COND, D2.D2_CF, X5.X5_DESCRI					   " + CRLF
	//  #372457.en - William Rodrigues
	
	_cQuery += " FROM " + RetSQLName("SF2")+" F2                                           " + CRLF
	_cQuery += "                                                                           " + CRLF
	_cQuery += " INNER JOIN " + RetSQLName("SD2") + " D2                                   " + CRLF
	_cQuery += "	ON ( D2.D2_FILIAL = F2.F2_FILIAL                                       " + CRLF											
	_cQuery += "		AND D2.D2_DOC = F2.F2_DOC                                          " + CRLF
	_cQuery += "		AND D2.D2_SERIE = F2.F2_SERIE                                      " + CRLF
	_cQuery += "		AND D2.D2_CLIENTE = F2.F2_CLIENTE                                  " + CRLF
	_cQuery += "		AND D2.D2_LOJA = F2.F2_LOJA                                        " + CRLF
	_cQuery += "		AND D2.D_E_L_E_T_ <> '*'                                           " + CRLF
	If MV_PAR14 = 1
	_cQuery += "        AND D2.D2_TP = 'PA'                                                " + CRLF
	Endif
	_cQuery += "		AND D2.D2_COD BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"'            " + CRLF
	_cQuery += "        )                                                                  " + CRLF
	_cQuery += " LEFT JOIN " + RetSQLName("SA1") + " A1                                    " + CRLF
	_cQuery += "	ON ( A1.A1_COD = F2.F2_CLIENTE                                         " + CRLF
	_cQuery += "		AND A1.A1_LOJA = F2.F2_LOJA                                        " + CRLF
	_cQuery += "		AND A1.D_E_L_E_T_ <> '*'                                           " + CRLF
	If _lCliExc
	_cQuery += "        AND A1_FILIAL  = F2.F2_FILIAL                                      " + CRLF
	EndIf
	_cQuery += "        )                                                                  " + CRLF
	_cQuery += " LEFT JOIN " + RetSQLName("SB1") + " B1                                    " + CRLF
	_cQuery += "	ON ( B1.B1_FILIAL = D2.D2_FILIAL                                       " + CRLF
	_cQuery += "		AND B1.D_E_L_E_T_ <> '*'                                           " + CRLF
	_cQuery += "		AND B1.B1_COD = D2.D2_COD)                                         " + CRLF
	_cQuery += "                                                                           " + CRLF
	_cQuery += " LEFT JOIN " + RetSQLName("SA4") + " A4                                    " + CRLF
	_cQuery += " 	ON ( A4.A4_COD = F2.F2_TRANSP                                          " + CRLF
	_cQuery += "         AND A4.D_E_L_E_T_ <> '*' 	                                       " + CRLF
	If _lTraExc
	_cQuery += "         AND A4_FILIAL = F2.F2_FILIAL                                      " + CRLF
	EndIf
	_cQuery += "        )                                                                  " + CRLF
	_cQuery += "                                                                           " + CRLF
	_cQuery += " LEFT JOIN " + RetSQLName("SX5") + " X5                                    " + CRLF
	_cQuery += "	ON ( X5.X5_FILIAL = D2.D2_FILIAL                                       " + CRLF
	_cQuery += "	    AND X5.X5_CHAVE = D2.D2_CF                                         " + CRLF
	_cQuery += "	    AND X5.D_E_L_E_T_ <> '*'                                           " + CRLF
	_cQuery += "		AND X5.X5_TABELA = '13')                                           " + CRLF
	_cQuery += "                                                                           " + CRLF
	_cQuery += " WHERE F2.D_E_L_E_T_ <> '*'                                                " + CRLF
	_cQuery += "	AND F2.F2_TIPO IN ('N','C')                                            " + CRLF
	_cQuery += "	AND F2.F2_FILIAL  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'            " + CRLF
	_cQuery += "	AND F2.F2_DOC     BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'            " + CRLF
	_cQuery += "	AND F2.F2_EMISSAO BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"'" + CRLF
	_cQuery += "	AND F2.F2_CLIENTE BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'            " + CRLF
	_cQuery += "	AND F2.F2_TRANSP  BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'            " + CRLF
	If MV_PAR13 = 1
	_cQuery += "    AND F2.F2_EST = 'EX'                                                   " + CRLF
	Elseif MV_PAR13 = 2
	_cQuery += "    AND F2.F2_EST <> 'EX'                                                  " + CRLF
	Endif
	_cQuery += " ORDER BY F2.F2_FILIAL, F2.F2_EMISSAO, F2_DOC, F2_SERIE,  D2_COD 		   "
	MemoWrite("\SYSTEM\QUERY\ALUCOM53.SQL",_cQuery)
	
	// #368439.en

	If SELECT("TMPX") <> 0
		TMPX->(dbCloseArea())
	EndIf

	_cQuery := ChangeQuery(_cQuery)
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, _cQuery ), "TMPX", .F., .T. )

	nHdl    := fCreate(cNomeRel)
	cCabec  := ""

	For x :=1 To Len(aCampos)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If dbSeek(aCampos[x])
			cCabec+= ALLTRIM(SX3->X3_TITULO)+";"
		EndIf
	Next x
	cCabec += CHR(13)+CHR(10)

	If fWrite(nHdl,cCabec,Len(cCabec)) != Len(cCabec)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			Return
		Endif
	Else
		Processa({|| 	Export() }, "Gerando Arquivo")

	Endif

	// Adriano Guedes  em  22/05/14 chamado : 296888
	oExcel:= MSExcel():New()
	oExcel:WorkBooks:Open(cNomeRel)
	oExcel:SetVisible(.T.)
	oExcel:Destroy()

Return

Static Function Export

	DbSelectArea("TMPX")
	TMPX->(DbGoTop())
	While TMPX->(!EOF())

		IncProc( "Exportando dados "+ TMPX->F2_FILIAL+"-"+TMPX->F2_DOC)
		// RICARDO LIMA - 20/01/15
		//cString := TMPX->F2_FILIAL+";"+ alltrim(TMPX->F2_TIPO) +";"+ALLTRIM(TMPX->F2_DOC)+";"+DTOC(STOD(TMPX->F2_EMISSAO))+";"+ALLTRIM(TMPX->A1_NOME)+";"+ALLTRIM(TMPX->A1_MUN)+";"+ALLTRIM(TMPX->D2_COD)+";"+ALLTRIM(TMPX->B1_DESC)+";"+ Transform(U_GETPTAX2(STOD(TMPX->F2_EMISSAO)),PesqPict("SM2","M2_MOEDA2")) +";"+ Transform(TMPX->D2_QUANT,PesqPict("SD2","D2_QUANT")) +";"+Transform(TMPX->D2_PRCVEN,PesqPict("SD2","D2_PRCVEN"))+";" // Alex 21/03/2016 Chamado 343791
		cString := TMPX->F2_FILIAL+";"+ alltrim(TMPX->F2_TIPO) +";"+ALLTRIM(TMPX->F2_DOC)+";"+ALLTRIM(TMPX->F2_INVOICE)+";"+DTOC(STOD(TMPX->F2_EMISSAO))+";"+ALLTRIM(TMPX->A1_NOME)+";"+ALLTRIM(TMPX->A1_MUN)+";"+ALLTRIM(TMPX->D2_COD)+";"+ALLTRIM(TMPX->B1_DESC)+";"+ Transform(U_GETPTAX2(STOD(TMPX->F2_EMISSAO)),PesqPict("SM2","M2_MOEDA2")) +";"+ Transform(TMPX->D2_QUANT,PesqPict("SD2","D2_QUANT")) +";"+Transform(TMPX->D2_PRCVEN,PesqPict("SD2","D2_PRCVEN"))+";"
	
		//cString += Transform(TMPX->F2_VALMERC,PesqPict("SF2","F2_VALMERC"))+";"+Transform(TMPX->F2_FRETE,PesqPict("SF2","F2_FRETE"))+";"+Transform(TMPX->F2_VALBRUT,PesqPict("SF2","F2_VALBRUT"))+";"+ALLTRIM(TMPX->A4_NOME)+";"+Transform(TMPX->F2_VOLUME1,PesqPict("SF2","F2_VOLUME1"))+";"+Transform(TMPX->F2_PLIQUI,PesqPict("SF2","F2_PLIQUI"))+";" 	// #372457.o - William Rodrigues
		cString += Transform(TMPX->D2_TOTAL,PesqPict("SD2","D2_TOTAL"))+";"+Transform(TMPX->D2_VALFRE,PesqPict("SD2","D2_VALFRE"))+";"+Transform(TMPX->D2_VALBRUT,PesqPict("SD2","D2_VALBRUT"))+";"+ALLTRIM(TMPX->A4_NOME)+";"+Transform(TMPX->F2_VOLUME1,PesqPict("SF2","F2_VOLUME1"))+";"+Transform(TMPX->D2_PESO,PesqPict("SD2","D2_PESO"))+";"	// #372457.n - William Rodrigues
			
		//cString += Transform(TMPX->F2_PBRUTO,PesqPict("SF2","F2_PBRUTO"))+";"+ALLTRIM(TMPX->F2_A_CTNR)+";"+TMPX->F2_A_PLACA+";"+TMPX->F2_COND+";"+CHR(13)+CHR(10) // #368439.o - William Rodrigues
		cString += Transform(TMPX->F2_PBRUTO,PesqPict("SF2","F2_PBRUTO"))+";"+ALLTRIM(TMPX->F2_A_CTNR)+";"+TMPX->F2_A_PLACA+";"+TMPX->F2_COND+";"+TMPX->D2_CF+";"+TMPX->X5_DESCRI+";"+CHR(13)+CHR(10) // #368439.n - William Rodrigues
	
		If fWrite(nHdl,cString,Len(cString)) != Len(cString)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
				Exit
			Endif
		Endif
		TMPX->(dbSkip())
	EndDo
	fClose(nHdl)
	TMPX->(dbCloseArea())

Return

Static Function AjustaSX1(_cPerg)

	PutSx1(_cPerg,"01","Filial de          ?","","","MV_CH1","C", 2,0,0,"G",""          ,""   ,"","","MV_PAR01","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"02","Filial ate         ?","","","MV_CH2","C", 2,0,0,"G","NaoVazio()",""   ,"","","MV_PAR02","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"03","Num. NF de         ?","","","MV_CH3","C",09,0,0,"G",""          ,""   ,"","","MV_PAR03","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"04","Num. NF ate        ?","","","MV_CH4","C",09,0,0,"G","NaoVazio()",""   ,"","","MV_PAR04","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"05","Data de            ?","","","MV_CH5","D",08,0,0,"G",""          ,""   ,"","","MV_PAR05","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"06","Data ate           ?","","","MV_CH6","D",08,0,0,"G","NaoVazio()",""   ,"","","MV_PAR06","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"07","Cliente de         ?","","","MV_CH7","C",06,0,0,"G",""          ,"SA1","","","MV_PAR07","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"08","Cliente ate        ?","","","MV_CH8","C",06,0,0,"G","NaoVazio()","SA1","","","MV_PAR08","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"09","Transportadora de  ?","","","MV_CH9","C",06,0,0,"G",""          ,"SA4","","","MV_PAR09","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"10","Tramportadora ate  ?","","","MV_CH10","C",06,0,0,"G","NaoVazio()","SA4","","","MV_PAR10","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"11","Produto de         ?","","","MV_CH11","C",15,0,0,"G",""          ,"SB1","","","MV_PAR11","","","","","","","","","","","","","","","","",{},{},{})
	PutSx1(_cPerg,"12","Produto ate        ?","","","MV_CH12","C",15,0,0,"G","NaoVazio()","SB1","","","MV_PAR12","","","","","","","","","","","","","","","","",{},{},{})
	// Adriano Guedes em 22/05/14 chamado 296888
	PutSx1(_cPerg,"13","Só Exportacao      ?","","","MV_CH13","N", 1,0,1,"C",""          ,""   ,"","","MV_PAR13","Sim","Si","Yes","","Nao","No","No","Ambos","Ambos","Both","","","","","","",{},{},{})
	PutSx1(_cPerg,"14","Só Produto Acabado ?","","","MV_CH14","N", 1,0,1,"C",""          ,""   ,"","","MV_PAR14","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",{},{},{}) // #368439.n
Return
