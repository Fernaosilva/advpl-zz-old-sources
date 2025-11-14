#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUEST31 ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 10/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio de HFI em Excel									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque - Especificos - Projeto A003/13 - Chamado: 268070    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR   ³  DATA  ³ ALTERACAO OCORRIDA 				                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo³09/08/13³ CHAMADO 276485						    	    ³±±
±±³(MRC)         ³        ³ Inclusao da coluna quantidade da etiqueta       ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane     ³07/11/13³ CHAMADO 284003						    	    ³±±
±±³(MRC)         ³        ³ Inclusao da coluna nascimento da etiqueta e qtd ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges   ³12/05/15³ CHAMADO 320416						    	    ³±±
±±³              ³        ³ Inclusao do campo hora de envio p/ HFI          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±³Alex Borges   ³22/05/15³ CHAMADO 322152. Inclusao do campo "Lib. Condic" ³±±
±±³              ³        ³ CB0_A_LBCO                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar    ³19/02/16³ CHAMADO 341506						    	    ³±±
±±³              ³        ³ Desconsiderar estorno no filtro do SD3          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima  ³03/04/17³ CHAMADO 361454						    	    ³±±
±±³              ³        ³ inclui descricao do volume do produto           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST31()

	//Variaveis Locais 
	Local _cPerg := "Z_ALUEST31"

	//Variaveis Privadas
	Private _aItens := {}

	//Perguntas
	ValidPerg(_cPerg)
	If Pergunte(_cPerg,.T.)

		//Executa a rotina que gera a planilha
		Processa({||EST31DAD()}, "Aguarde, Filtrando os dados..." )

		//Executa a rotina que gera a planilha
		Processa({||EST31EXC()}, "Aguarde, Gerando planilha..." )

	Endif

	//Valida se o alias esta em uso
	If Select("TRBHFI") > 0
		TRBHFI->(dbCloseArea())
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ EST31DAD ³ Autor ³ Felipe Geraldo        ³ Data ³ 10/04/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os dados conforme os parametros					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EST31DAD()

	//Variaveis Locais 
	Local _cQuery  := ""
	Local _cEol    := CHR(13)+CHR(10)
	Local _nQtdReg := 0

	//Valida se o alias esta em uso
	If Select("TRBHFI") > 0
		TRBHFI->(dbCloseArea())
	EndIf

	// Cristiane 07/11
	//Filtra os dados
	//_cQuery := " SELECT CB0_DTNASC, PA2_DTENT, PA2_DTSAI, PA2_CODETI, D3_CTURNO, D3_CLINHA, D3_QUANT, D3_COD, B1_DESC, PA2_CODMOT, B1_A_VOLUM, PA2_OBS,  1  " + _cEol  //Alex Borges - 12/05/15 - CHAMADO 320416
	//_cQuery := " SELECT CB0_DTNASC, PA2_DTENT, PA2_DTSAI,PA2_HRENT, PA2_HRSAI, PA2_CODETI, D3_CTURNO, D3_CLINHA, D3_QUANT, D3_COD, B1_DESC, PA2_CODMOT, B1_A_VOLUM, PA2_OBS,  1  " + _cEol // Alex Borges - 22/05/15 - CHAMADO 322152
	// Ricardo Lima - 03/04/17 
	_cQuery := " SELECT CB0_DTNASC, PA2_DTENT, PA2_DTSAI,PA2_HRENT, PA2_HRSAI, PA2_CODETI, D3_CTURNO, D3_CLINHA, D3_QUANT, D3_COD, B1_DESC, PA2_CODMOT, ZZL_DESC B1_A_VOLUM, CB0_A_LBCO, PA2_OBS,  1  " + _cEol
	_cQuery += " FROM " + RetSqlName("PA2") + " PA2 , " + RetSqlName("SD3") + " SD3 , " + RetSqlName("CB0") + " CB0 , "+  RetSqlName("SB1") + " SB1, "+  RetSqlName("ZZL") + " ZZL " + _cEol
	_cQuery += " WHERE PA2_FILIAL = '" + xFilial("PA2") + "' " + _cEol
	_cQuery += " AND PA2_DTENT >= '" + DtoS(MV_PAR01) + "' " + _cEol
	_cQuery += " AND PA2_DTENT <= '" + DtoS(MV_PAR02) + "' " + _cEol
	_cQuery += " AND PA2.D_E_L_E_T_ = ' ' "   + _cEol
	_cQuery += " AND PA2_FILIAL = D3_FILIAL " + _cEol
	_cQuery += " AND PA2_CODETI = D3_ETIQ "   + _cEol
	_cQuery += " AND CB0.D_E_L_E_T_ = ' ' "   + _cEol
	_cQuery += " AND PA2_FILIAL = CB0_FILIAL " + _cEol
	_cQuery += " AND PA2_CODETI = CB0_CODETI "   + _cEol 
	_cQuery += " AND PA2_DTENT <> ' ' " + _cEol
	If MV_PAR09 = 1
		_cQuery += " AND PA2_DTSAI = ' ' " + _cEol
	EndIf
	_cQuery += " AND D3_COD >= '" + MV_PAR03 + "' " + _cEol
	_cQuery += " AND D3_COD <= '" + MV_PAR04 + "' " + _cEol
	_cQuery += " AND D3_CTURNO >= '" + MV_PAR05 + "' " + _cEol
	_cQuery += " AND D3_CTURNO <= '" + MV_PAR06 + "' " + _cEol
	_cQuery += " AND D3_CLINHA >= '" + MV_PAR07 + "' " + _cEol
	_cQuery += " AND D3_CLINHA <= '" + MV_PAR08 + "' " + _cEol
	// Luiz Cesar (MRC) - 19/02/2016 - Chamado 341506 - Desconsiderar Estorno
	_cQuery += " AND SD3.D3_ESTORNO <> 'S' " + _cEol
	_cQuery += " AND SD3.D_E_L_E_T_ = ' ' " + _cEol
	_cQuery += " AND PA2_FILIAL = B1_FILIAL " + _cEol
	_cQuery += " AND D3_COD = B1_COD " + _cEol
	_cQuery += " AND SB1.D_E_L_E_T_ = ' ' " + _cEol   
	_cQuery += " AND ZZL_CODIGO=B1_A_VOLUM AND ZZL.D_E_L_E_T_ = ' ' "
	_cQuery += " ORDER BY PA2_FILIAL, PA2_CODMOT " + _cEol
	_cQuery := ChangeQuery(_cQuery)
	MemoWrite("\SYSTEM\QUERY\ALUEST31.SQL",_cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBHFI",.T.,.T.)

	//Abre o alias
	dbSelectArea("TRBHFI")

	//Posiciona no inicio
	TRBHFI->(dbGoTop())

	//Conta quantidade de registros
	dbEval( {|| _nQtdReg++ }) 

	//Tamanho da regua
	ProcRegua(_nQtdReg)

	//Posiciona no inicio
	TRBHFI->(dbGoTop())

	//Le cada linha
	While TRBHFI->(!Eof())

		//Incrementa a regua
		IncProc("Aguarde a Geração da Planilha...")

		//Adiciona no array 

		// Cristiane 07/11
		//Alex Borges - 12/05/15 - CHAMADO 320416
		//	Aadd(_aItens,{ StoD(TRBHFI->CB0_DTNASC),StoD(TRBHFI->PA2_DTENT) , StoD(TRBHFI->PA2_DTSAI) , Alltrim(TRBHFI->PA2_CODETI) , Alltrim(TRBHFI->D3_CTURNO) , Alltrim(TRBHFI->D3_CLINHA) ,;
		//                   TRBHFI->D3_QUANT , Alltrim(TRBHFI->D3_COD) , Alltrim(TRBHFI->B1_DESC) , Alltrim(TRBHFI->PA2_CODMOT), TRBHFI->B1_A_VOLUM, TRBHFI->PA2_OBS, 1 })
		//	Aadd(_aItens,{ Alltrim(TRBHFI->PA2_CODETI) , Alltrim(TRBHFI->PA2_CODMOT) , StoD(TRBHFI->PA2_DTENT) , StoD(TRBHFI->PA2_DTSAI) , Alltrim(TRBHFI->D3_COD) ,;
		//                 Alltrim(TRBHFI->D3_CTURNO) , Alltrim(TRBHFI->D3_CLINHA) , Alltrim(TRBHFI->B1_DESC) , Alltrim(TRBHFI->B1_A_VOLUM), TRBHFI->D3_QUANT })

		//Alex Borges - 12/05/15 - CHAMADO 320416
		//Aadd(_aItens,{ StoD(TRBHFI->CB0_DTNASC),StoD(TRBHFI->PA2_DTENT) ,TRBHFI->PA2_HRENT, StoD(TRBHFI->PA2_DTSAI) , TRBHFI->PA2_HRSAI,Alltrim(TRBHFI->PA2_CODETI) , Alltrim(TRBHFI->D3_CTURNO) , Alltrim(TRBHFI->D3_CLINHA) ,;
		//               TRBHFI->D3_QUANT , Alltrim(TRBHFI->D3_COD) , Alltrim(TRBHFI->B1_DESC) , Alltrim(TRBHFI->PA2_CODMOT), TRBHFI->B1_A_VOLUM, TRBHFI->PA2_OBS, 1 })

		// Alex Borges - 22/05/15 - CHAMADO 322152	
		Aadd(_aItens,{ StoD(TRBHFI->CB0_DTNASC),StoD(TRBHFI->PA2_DTENT) ,TRBHFI->PA2_HRENT, StoD(TRBHFI->PA2_DTSAI) , TRBHFI->PA2_HRSAI,Alltrim(TRBHFI->PA2_CODETI) , Alltrim(TRBHFI->D3_CTURNO) , Alltrim(TRBHFI->D3_CLINHA) ,;
		TRBHFI->D3_QUANT , Alltrim(TRBHFI->D3_COD) , Alltrim(TRBHFI->B1_DESC) , Alltrim(TRBHFI->PA2_CODMOT), TRBHFI->B1_A_VOLUM, TRBHFI->CB0_A_LBCO,TRBHFI->PA2_OBS, 1 })

		//Proximo Registro
		TRBHFI->(dbSkip())

	End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ EST31EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 10/04/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exporta dados para MSExcel								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function EST31EXC()

	//Variaveis locais
	Local _aCabec := {}

	//Valida se MSExcel esta instalado
	If !ApOleClient("MSExcel")
		MsgAlert("Microsoft Excel não instalado!")
		Return Nil
	EndIf

	//Monta o cabecalho

	// Cristiane 07/11
	//_aCabec := { "DT.NASC ", "DT. ENTRADA" , "DT. SAIDA", "ETIQUETA" , "TURNO" , "LINHA" ,"QTDE ETIQUETA", "COD. PRODUTO" ,  "DESCRIÇÃO" , "MOTIVO" , "VOLUME" , "OBS", "QTD"} //Alex Borges - 12/05/15 - CHAMADO 320416
	//_aCabec := { "ETIQUETA" , "MOTIVO" ,"DT.NASC ", "DT. ENTRADA" , "DT. SAIDA" , "COD. PRODUTO" , "TURNO" , "LINHA" , "DESCRIÇÃO" , "VOLUME" , "QTDE ETIQUETA","QTD " }

	//_aCabec := { "DT.NASC ", "DT. ENTRADA" ,"HR.ENTRADA", "DT. SAIDA","HR. SAIDA", "ETIQUETA" , "TURNO" , "LINHA" ,"QTDE ETIQUETA", "COD. PRODUTO" ,  "DESCRIÇÃO" , "MOTIVO" , "VOLUME" , "OBS", "QTD"} // Alex Borges - 22/05/15 - CHAMADO 322152

	_aCabec := { "DT.NASC ", "DT. ENTRADA" ,"HR.ENTRADA", "DT. SAIDA","HR. SAIDA", "ETIQUETA" , "TURNO" , "LINHA" ,"QTDE ETIQUETA", "COD. PRODUTO" ,  "DESCRIÇÃO" , "MOTIVO" , "VOLUME" ,"LIB. CONDIC.", "OBS", "QTD"}

	//Abre MSExcel com os dados
	DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(_cPerg)

	//Variaveis Locais
	Local _aArea := GetArea()
	Local _aRegs := {}

	//Perguntas
	aAdd(_aRegs,{_cPerg,"01","Da Data"           ,"","","MV_CH1","D",08,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(_aRegs,{_cPerg,"02","Ate Data"          ,"","","MV_CH2","D",08,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(_aRegs,{_cPerg,"03","Do Produto"        ,"","","MV_CH3","C",15,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SB1","","","","",""})
	aAdd(_aRegs,{_cPerg,"04","Ate Produto"       ,"","","MV_CH4","C",15,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SB1","","","","",""})
	aAdd(_aRegs,{_cPerg,"05","Do Turno"          ,"","","MV_CH5","C",01,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(_aRegs,{_cPerg,"06","Ate Turno"         ,"","","MV_CH6","C",01,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(_aRegs,{_cPerg,"07","Da Linha"          ,"","","MV_CH7","C",01,0,0,"G","","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(_aRegs,{_cPerg,"08","Ate Linha"         ,"","","MV_CH8","C",01,0,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	aAdd(_aRegs,{_cPerg,"09","Apenas atuais HFI?","","","MV_CH9","N",01,0,0,"C","","MV_PAR09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})

	//Atualizacao do SX1 com os parametros criados
	dbSelectArea("SX1")
	dbSetorder(1)
	For _i:=1 to Len(_aRegs)
		If !dbSeek(_cPerg + _aRegs[_i,2] )
			RecLock("SX1",.t.)
			For _j := 1 to FCount()
				If _j <= Len(_aRegs[_i])
					FieldPut( _j, _aRegs[_i,_j] )
				Endif
			Next
			MsUnlock()
		Endif
	Next

	//Retorna ambiente original
	RestArea(_aArea)

Return()