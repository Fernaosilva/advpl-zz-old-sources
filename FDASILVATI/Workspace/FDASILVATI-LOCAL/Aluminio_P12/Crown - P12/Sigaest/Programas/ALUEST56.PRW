#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST56
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Funcao utilizada para apresentar todos     | 358797
//          |                   | os processos pendentes de aprovação        |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST56()

	PRIVATE aRotina			:= {}
	PRIVATE cCadastro		:= "CROWN - Aprovação de Devolução de Cliente"

	PRIVATE cArqTrabZA4
	PRIVATE cAliasZA4		:= GetNextAlias()
	PRIVATE aCpoBrw			:= {}

	PRIVATE nQtdPerda		:= 0
	PRIVATE	nQtdFaturada	:= 0
	PRIVATE	nQtdPerdaZA5	:= 0

	PRIVATE cUAprovador		:= RetCodUsr()

	PRIVATE oMark
	PRIVATE cMarca			:= Getmark()
	PRIVATE lInverte		:= .F.
	PRIVATE nItens			:= 0

	//CAMPOS DO MBROWSE
	aCpoBrw	:= { {"MARCA"			, ," "				, "  " 					}, ;
	 			 {"ZA4_FILIAL"		, ,"Filial"			, "@!" 					}, ;
	 			 {"ZA4_CODIGO"		, ,"Processo"		, "@!" 					}, ;
	 			 {"ZA4_CODCLI"		, ,"Cliente"		, "@!" 					}, ;
	 			 {"ZA4_LOJCLI"		, ,"Loja"			, "@!"					}, ;
	 			 {"ZA4_NOMCLI"		, ,"Nome"			, "@!" 					}, ;
	 			 {"ZA4_CODSET"		, ,"Setor"			, "@!" 					}, ;
	 			 {"ZA4_DSCSET"		, ,"Descricao"		, "@!" 					}, ;
	 			 {"D2_QUANT"		, ,"Qtd Faturada"	, "@E 999,999,999.9999"	}, ;
	 			 {"QTDPERDA"		, ,"Qtd Perda"		, "@E 999,999,999.9999"	}, ;
	 			 {"PERC"			, ,"% Perda"		, "@E 9999.99"			}, ;
	 			 {"ZA4_STATUS"		, ,"Status"			, "@!" 					}, ;
	 			 {"ZA4_UAPRN1"		, ,"Aprovador N1"	, "@!" 					}, ;
	 			 {"NAPRN1"			, ,"Nome"			, "@!" 					}, ;
	 			 {"ZA4_DAPRN1"		, ,"Dt. Aprv N1"	, "99/99/99"			}, ;
	 			 {"ZA4_UAPRN2"		, ,"Aprovador N2"	, "@!" 					}, ;
	 			 {"NAPRN2"			, ,"Nome"			, "@!"					}, ;
	 			 {"ZA4_DAPRN2"		, ,"Dt. Aprv N2"	, "99/99/99"			} }

	AAdd( aRotina, { "Aprovar Devolução"	, 'U_fConfirma(), CloseBrowse()'	, 0, 4 } )
	AAdd( aRotina, { "Resumo Aprovação"		, 'U_fResumo()'						, 0, 4 } )

	//CHAMANDO FUNCAO PARA CRIAR TABELA TEMPORARIA CONTENDO OS DADOS NECESSÁRIOS PARA APROVAÇÃO
	fPopulaMBrw()

	//MONTANDO MARKBROWSE PARA EXIBIÇÃO DOS PROCESSOS PENDENTES DE APROVAÇÃO
	MarkBrow( ( cAliasZA4 ) /*cAlias*/, "MARCA" /*cCampo*/, " " /*cCpo*/, aCpoBrw /*aCampo*/, /*lInvert*/, cMarca /*cMarca*/, "U_fMarkAll()" /*cCtrl+M*/, /*uPar8*/, /*cExpIni*/, /*cExpFim*/, "U_fMark()" /*cAval*/, /*bParBloco*/, /*cExprFilTop*/, /*cExprFilTop*/, /*aColors*/, /*uPar16*/, /*uPar17*/, /*uPar18*/, .F. /*lShowAmb*/ )

	//APAGANDO TABELA(S) TEMPORARIA(S)
	If !Empty( cArqTrabZA4 )
		If File( cArqTrabZA4 + ".*" )
			FErase( cArqTrabZA4 + ".*" )
		Endif
	Endif

Return



// ##########################################################################################an
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fResumo
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Visualiza Resumo das aprovações            | 358797
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fResumo()

	LOCAL nQtdTotVenda	:= 0
	LOCAL nQtdPerda		:= 0
	LOCAL nPerc			:= 0

	PRIVATE cSayTitulo
	PRIVATE oFont
	PRIVATE oFont1
	PRIVATE oWindow
	PRIVATE oSay1
	PRIVATE oSay2
	PRIVATE oSay3
	PRIVATE oSay4
	PRIVATE oSay5
	PRIVATE oSay6
	PRIVATE oSay7
	PRIVATE oBtnFechar

	//MONTANDO QUADRO DE RESUMO COM AS INFORMAÇÕES DE FATURAMENTO
	dbSelectArea( ( cAliasZA4 ) )
	dbGoTop()
	While !EOF()

		nQtdTotVenda	:= nQtdTotVenda + ( cAliasZA4 )->D2_QUANT
		nQtdPerda		:= nQtdPerda + ( cAliasZA4 )->QTDPERDA

		dbSkip()

	Enddo

	nPerc := ( nQtdPerda / nQtdTotVenda ) * 100

	//MONTANDO JANELA PARA EXIBIÇÃO DOS DADOS
	oFont      := TFont():New( "MS Sans Serif", 0, -19, , .T., 0, , 700, .F., .F., , , , , , )
	oFont1     := TFont():New( "MS Sans Serif", 0, -16, , .F., 0, , 400, .F., .F., , , , , , )

	oWindow    := MSDialog():New( 091, 232, 382, 933, "", , , .F., , , , , , .T., , , .T. )

	oSayTitulo := TSay():New( 008, 116, { || "Quadro de Resumo"}					, oWindow, , oFont, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 104, 012 )

	oSay1		:= TSay():New( 044, 148, { || "Quantidade de Latas MM Units"}		, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 112, 008 )
	oSay2		:= TSay():New( 066, 008, { || "Total Latas Vendidas no Período"}	, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 116, 008 )
	oSay3		:= TSay():New( 044, 305, { || "%"}									, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 015, 008 )
	oSay4		:= TSay():New( 089, 067, { || "Total de Perdas"}					, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 075, 008 )

	oSay5		:= TSay():New( 066, 176, { || ""}									, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )
	oSAY5:SetText( Transform( nQtdTotVenda, "@E 999,999,999.99" ) )

	oSay6		:= TSay():New( 089, 192, { || ""}									, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )
	oSAY6:SetText( Transform( nQtdPerda, "@E 999,999.99" ) )

	oSay7		:= TSay():New( 089, 299, { || ""}									, oWindow, , oFont1, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 060, 008 )
	oSAY7:SetText( Transform( nPerc, "@E 999.99" ) )

	oBtnFechar	:= TButton():New( 116, 268, "Fechar", oWindow, { || .F., oWindow:End() }, 061, 012, , , , .T., , "", , , , .F. )

	oWindow:Activate(, , , .T.)

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fConfirma
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Confirma aprovação dos itens               | 358797
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fConfirma()

	LOCAL lUAprN1	:= .F.
	LOCAL lUAprN2	:= .F.

	dbSelectArea( cAliasZA4 )
	( cAliasZA4 )->( dbGoTop() )
	While !EOF()

		If !Empty( ( cAliasZA4 )->MARCA )

			dbSelectArea("ZA4")
			dbSetOrder( 1 )
			If dbSeek( ( cAliasZA4 )->ZA4_FILIAL + ( cAliasZA4 )->ZA4_CODIGO )

				//RETORNANDO NIVEL DO APROVADOR
				dbSelectArea("ZA9")
				dbSetOrder( 2 )
				If dbSeek( ( cAliasZA4 )->ZA4_FILIAL + ZA4->ZA4_CODSET + cUAprovador )
					lUAprN1 := .T.
				Endif

				dbSelectArea("ZA9")
				dbSetOrder( 3 )
				If dbSeek( ( cAliasZA4 )->ZA4_FILIAL + ZA4->ZA4_CODSET + cUAprovador )
					lUAprN2 := .T.
				Endif

				//ATUALIZANDO CAMPOS REFERENTE A APROVAÇÃO ( DATA E STATUS )
				If lUAprN1 .AND. Empty( ( cAliasZA4 )->ZA4_DAPRN1 )

					If RecLock("ZA4", .F.)
						ZA4->ZA4_STATUS := "1"
						ZA4->ZA4_DAPRN1 := dDatabase
						MsUnLock()
					Endif

				ElseIf lUAprN2 .AND. Empty( ( cAliasZA4 )->ZA4_DAPRN2 )

					//PERMITE APROVAÇÃO EM N2 SOMENTE SE N1 JÁ TER APROVADO
					If Empty( ( cAliasZA4 )->ZA4_DAPRN1 )
						MsgInfo("Pendente de Aprovação N1 !!!", "A V I S O")
					Else
						If RecLock("ZA4", .F.)
							ZA4->ZA4_STATUS := "3"
							ZA4->ZA4_DAPRN2 := dDatabase
							MsUnLock()
						Endif
					Endif

				Endif

			Endif

		Endif

		dbSelectArea( ( cAliasZA4 ) )
		( cAliasZA4 )->( dbSkip() )
	Enddo

	If lUAprN1 .OR. lUAprN2
		MsgInfo("Aprovação Realizada com Sucesso !!!!", "A V I S O")
	Endif

Return( .T. )



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fCriaMsSel
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Cria tabela temporaria com as informações  | 358797
//          |                   | para aprovação                             |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fCriaMsSel()

	LOCAL aStru		:= {}
	LOCAL cQuery	:= ""

	//CRIANDO ESTRUTURA DO ARQUIVO TEMPORARIO
	AAdd(aStru, {"MARCA"		, "C", 02, 00} )
	AAdd(aStru, {"ZA4_FILIAL"	, "C", 02, 00} )
	AAdd(aStru, {"ZA4_CODIGO"	, "C", 06, 00} )
	AAdd(aStru, {"ZA4_CODCLI"	, "C", 06, 00} )
	AAdd(aStru, {"ZA4_LOJCLI"	, "C", 02, 00} )
	AAdd(aStru, {"ZA4_NOMCLI"	, "C", 50, 00} )
	AAdd(aStru, {"ZA4_CODSET"	, "C", 06, 00} )
	AAdd(aStru, {"ZA4_DSCSET"	, "C", 30, 00} )
	AAdd(aStru, {"D2_QUANT"		, "N", 15, 04} )
	AAdd(aStru, {"ZA4_STATUS"	, "C", 01, 00} )
	AAdd(aStru, {"ZA4_UAPRN1"	, "C", 06, 00} )
	AAdd(aStru, {"NAPRN1"		, "C", 30, 00} )
	AAdd(aStru, {"ZA4_DAPRN1"	, "D", 08, 00} )
	AAdd(aStru, {"ZA4_UAPRN2"	, "C", 06, 00} )
	AAdd(aStru, {"NAPRN2"		, "C", 30, 00} )
	AAdd(aStru, {"ZA4_DAPRN2"	, "D", 08, 00} )
	AAdd(aStru, {"QTDPERDA"		, "N", 15, 04} )
	AAdd(aStru, {"PERC"			, "N", 07, 02} )

	If Select( cAliasZA4 ) > 0
		dbSelectArea( cAliasZA4 )
		dbCloseArea()
	Endif

	cArqTrabZA4 := CriaTrab( aStru, .T.)
	dbCreate( cArqTrabZA4, aStru )
	dbUseArea( .T., __LocalDriver, cArqTrabZA4, cAliasZA4, .F., .F.)

	//MONTANDO QUERY COM OS PROCESSOS PARA APROVAÇÃO N1 e N2
	cQuery	:= ""
	cQuery	+= " SELECT "
	cQuery	+= "     ZA4.ZA4_FILIAL, ZA4.ZA4_CODIGO, ZA4.ZA4_CODCLI, ZA4.ZA4_LOJCLI, ZA4.ZA4_NOMCLI, ZA4.ZA4_CODSET, ZA4.ZA4_DSCSET, "
	cQuery	+= "     ( "
	cQuery	+= "         SELECT "
	cQuery	+= "             SUM( D2_QUANT ) "
	cQuery	+= "         FROM " + RetSQLName("SD2")
	cQuery	+= "         WHERE "
	cQuery	+= "             D2_FILIAL   = '" + xFilial("SD2") + "'"
	cQuery	+= "         AND D2_CLIENTE  = ZA4.ZA4_CODCLI "
	cQuery	+= "         AND D2_LOJA     = ZA4.ZA4_LOJCLI "
	cQuery	+= "         AND D2_EMISSAO >= ZA4.ZA4_APUDE "
	cQuery	+= "         AND D2_EMISSAO <= ZA4.ZA4_APUATE "
	cQuery	+= "		 AND D2_TP       = 'PA' "
	cQuery	+= "         AND D_E_L_E_T_  = ' ' "
	cQuery	+= "     ) AS D2_QUANT, "
	cQuery	+= "     ZA4.ZA4_STATUS, "
	cQuery	+= "     ZA4.ZA4_UAPRN1, "
	cQuery	+= "     ZA4.ZA4_UAPRN2 "
	cQuery	+= " FROM " + RetSQLName("ZA4") + " ZA4, " + RetSQLName("ZA5") + " ZA5 "
	cQuery	+= " WHERE "
	cQuery	+= "     ZA4.ZA4_FILIAL  IN " + Formatin( GetMV("CE_FILBRW"), "," )
	cQuery	+= " AND ZA5.ZA5_FILIAL  = ZA4.ZA4_FILIAL "
	cQuery	+= " AND ZA5.ZA5_CODIGO  = ZA4.ZA4_CODIGO "
	cQuery	+= " AND ZA4.ZA4_STATUS  IN('0','1') "
	cQuery	+= " AND ( ZA4.ZA4_UAPRN1  = '" + cUAprovador + "' OR ZA4.ZA4_UAPRN2 = '" + cUAprovador + "' )"
	cQuery	+= " AND ZA4.D_E_L_E_T_  = ' ' "
	cQuery	+= " AND ZA5.D_E_L_E_T_  = ' ' "
	cQuery	+= " GROUP BY "
	cQuery	+= "     ZA4.ZA4_FILIAL, ZA4.ZA4_CODIGO, ZA4.ZA4_CODCLI, ZA4.ZA4_LOJCLI, ZA4.ZA4_NOMCLI, ZA4.ZA4_CODSET, ZA4.ZA4_DSCSET, "
	cQuery	+= "     ZA4.ZA4_APUDE, ZA4.ZA4_APUATE, ZA4.ZA4_STATUS, ZA4.ZA4_UAPRN1, ZA4.ZA4_UAPRN2 "
	cQuery	+= " ORDER BY "
	cQuery	+= "     ZA4.ZA4_FILIAL, ZA4.ZA4_CODSET, ZA4.ZA4_CODIGO, ZA4.ZA4_STATUS "
	cQuery	:= ChangeQuery( cQuery )

	MemoWrite("ALUEST56.SQL", cQuery )

	If SELECT("QueryTMP") > 0
		dbSelectArea("QueryTMP")
		dbCloseArea()
	EndIf

	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "QueryTMP", .F., .F. )

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fPopulaMBrw
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Cria tabela temporaria com as informações  | 358797
//          |                   | para aprovação                             |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fPopulaMBrw()

	LOCAL cQuery	:= ""

	//CHAMANDO FUNCAO RESPONSAVEL POR CRIAR TABELA TEMPORARIA QUE IRA CONTER OS
	//DADOS PARA EXIBIÇÃO EM TELA E POSTERIOR APROVAÇÃO
	fCriaMsSel()

	//INICIANDO GRAVAÇÃO DOS DADOS NA TABELA TEMPORARIA RESPONSAVEL POR CONTER OS
	//DADOS PARA EXIBIÇÃO EM TELA E POSTERIOR APROVAÇÃO
	dbSelectArea("QueryTMP")
	dbGoTop()
	If !EOF()
		While !EOF()

			cCodSet			:= QueryTMP->ZA4_CODSET
			nQtdPerda		:= 0
			nQtdFaturada	:= 0
			nQtdPerdaZA5	:= 0

			While !EOF() .AND. QueryTMP->ZA4_CODSET == cCodSet

				nQtdPerdaZA5 := 0

				//RETORNANDO QUANTIDADE APONTADA POR PROCESSO PARA TERMOS O TOTALIZADOR
				dbSelectArea("ZA5")
				dbSetOrder( 1 )
				If dbSeek( QueryTMP->ZA4_FILIAL + QueryTMP->ZA4_CODIGO )
					While !EOF() .AND. ZA5->ZA5_FILIAL == QueryTMP->ZA4_FILIAL .AND. ZA5->ZA5_CODIGO == QueryTMP->ZA4_CODIGO
						nQtdPerdaZA5 := nQtdPerdaZA5 + ZA5->ZA5_QUANT

						dbSelectArea("ZA5")
						dbSkip()
					Enddo
				Endif

				dbSelectArea( cAliasZA4 )
				If RecLock( cAliasZA4, .T.)
					( cAliasZA4 )->MARCA		:= "  "
					( cAliasZA4 )->ZA4_FILIAL	:= QueryTMP->ZA4_FILIAL
					( cAliasZA4 )->ZA4_CODIGO	:= QueryTMP->ZA4_CODIGO
					( cAliasZA4 )->ZA4_CODCLI	:= QueryTMP->ZA4_CODCLI
					( cAliasZA4 )->ZA4_LOJCLI	:= QueryTMP->ZA4_LOJCLI
					( cAliasZA4 )->ZA4_NOMCLI	:= QueryTMP->ZA4_NOMCLI
					( cAliasZA4 )->ZA4_CODSET	:= QueryTMP->ZA4_CODSET
					( cAliasZA4 )->ZA4_DSCSET	:= QueryTMP->ZA4_DSCSET
					( cAliasZA4 )->D2_QUANT		:= QueryTMP->D2_QUANT
					( cAliasZA4 )->ZA4_STATUS	:= QueryTMP->ZA4_STATUS
					( cAliasZA4 )->ZA4_UAPRN1	:= QueryTMP->ZA4_UAPRN1
					( cAliasZA4 )->NAPRN1		:= UsrRetName ( QueryTMP->ZA4_UAPRN1 )
					( cAliasZA4 )->ZA4_DAPRN1	:= GetAdvFVal("ZA4", "ZA4_DAPRN1", QueryTMP->ZA4_FILIAL + QueryTMP->ZA4_CODIGO, 1, "")
					( cAliasZA4 )->ZA4_UAPRN2	:= QueryTMP->ZA4_UAPRN2
					( cAliasZA4 )->NAPRN2		:= UsrRetName ( QueryTMP->ZA4_UAPRN2 )
					( cAliasZA4 )->ZA4_DAPRN2	:= GetAdvFVal("ZA4", "ZA4_DAPRN2", QueryTMP->ZA4_FILIAL + QueryTMP->ZA4_CODIGO, 1, "")
					( cAliasZA4 )->QTDPERDA 	:= nQtdPerdaZA5
					( cAliasZA4 )->PERC			:= ( ( nQtdPerdaZA5 / QueryTMP->D2_QUANT ) * 100 )
					MsUnLock()
				Endif

				dbSelectArea("QueryTMP")
				dbSkip()

			Enddo

			dbSelectArea("QueryTMP")

		Enddo

	Endif

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fDesMar
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Desmarca todo os registros marcados para   | 358797
//          |                   | aprovação                                  |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fDesMar()

	LOCAL oMark := GetMarkBrow()

	dbSelectArea( ( cAliasZA4 ) )
	( cAliasZA4 )->( dbGotop() )

	While !EOF()
		If RecLock( ( cAliasZA4 ), .F. )
			( cAliasZA4 )->MARCA := SPACE( 02 )
			MsUnLock()
		EndIf

		( cAliasZA4 )->( dbSkip() )
	Enddo

	//FORÇA O POSICIONAMENTO DO BROWSE NO PRIMEIRO REGISTRO
	oMark:oBrowse:GoTop()

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fMark
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Marca registro para aprovação              | 358797
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fMark()

	If IsMark("MARCA", cMarca )
		RecLock( ( cAliasZA4 ), .F. )
		( cAliasZA4 )->MARCA := SPACE( 02 )
		( cAliasZA4 )->( MsUnLock() )
	Else
		RecLock( ( cAliasZA4 ), .F. )
		( cAliasZA4 )->MARCA := cMarca
		( cAliasZA4 )->( MsUnLock() )
	EndIf

Return



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fMarkAll
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Marca todos os regisro para aprovação      | 358797
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function fMarkAll()

	LOCAL oMark := GetMarkBrow()

	dbSelectArea( cAliasZA4 )
	( cAliasZA4 )->( dbGotop() )
	While !EOF()

		U_fMark()

		( cAliasZA4 )->( dbSkip() )

	Enddo

	//MarkBRefresh( )

	//FORÇA O POSICIONAMENTO DO BROSE NO PRIMEIRO REGISTRO
	oMark:oBrowse:GoTop()

Return