#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TOPCONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPRINTSETUP.CH"
#INCLUDE "JURAPAD034.CH"

#DEFINE nTamCarac 5.5    // Tamanho de um caractere no relatório
#DEFINE nSalto    10     // Salto de uma linha a outra

#DEFINE nPColData  0     // Posição vertical do campo Data
#DEFINE nPColSol   40    //   ''       ''    ''  ''   Solicitante
#DEFINE nPColHist  75    //   ''       ''    ''  ''   Histórico
#DEFINE nPColLanc  270   //   ''       ''    ''  ''   Lançamento
#DEFINE nPColNat   330   //   ''       ''    ''  ''   Natureza
#DEFINE nPColValCv 420   //   ''       ''    ''  ''   Valor Convertido
#DEFINE nPColVal   480   //   ''       ''    ''  ''   Valor
#DEFINE nPColSaldo 540   //   ''       ''    ''  ''   Saldo

#DEFINE cDateFt    cValToChar( Date() ) // Data - Footer
#DEFINE cTimeFt    Time()               // Hora - Footer

Static cAlsTmp     := ""   // Alias da query de Escritório
Static nPage       := 1    // Contador de páginas
Static nSaldoNat   := 0    // Saldo da Natureza
Static nSubTotEsc  := 0    // Subtotal por natureza
Static nTotEnt     := 0    // Total Geral de Entrada
Static nTotSaida   := 0    // Total Geral de Saida

//-------------------------------------------------------------------
/*/{Protheus.doc} JURAPAD034
Relatório de Extrato por Natureza/Centro de Custo

@author Jonatas Martins / Jorge Martins
@since 21/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURAPAD034()
Local aArea := GetArea()
Local lOk   := .F.

While !lOk
	If Pergunte('JURAPAD034')
		lOk := JP034TdOk(MV_PAR01, MV_PAR02, MV_PAR03)

		If lOk
			lOk := JP034Relat(DtoS( MV_PAR01 ) , DtoS( MV_PAR02 ) , MV_PAR03 , MV_PAR04 , cValToChar(MV_PAR05) , MV_PAR06 , MV_PAR07 , MV_PAR08)
		EndIf
	Else
		lOk := .T.
	Endif
EndDo

RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JP034TdOk
Rotina validar os dados do pergunte

@param  cDataIni   , caractere, Data inicial dos lançamentos
@param  cDataFim   , caractere, Data final dos lançamentos
@param  cEscritFil , caractere, Escritório da filial dos lançamentos

@author Jonatas Martins / Jorge Martins
@since 30/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JP034TdOk(dDataIni, dDataFim, cEscritFil)
Local lRet := .T.

If Empty(dDataIni) .Or. Empty(dDataFim)
	JurMsgErro(STR0021,,STR0022) // "Data inicial e final são obrigatórias." - "Preencha as datas para filtro."
	lRet := .F.
EndIf

If lRet .And. Empty(cEscritFil)
	JurMsgErro(STR0023,,STR0024) // "É obrigatório o preenchimento do Escritório do Lancamento." - "Preencha o campo para filtro."
	lRet := .F.
EndIf

Return lRet

//=======================================================================
/*/{Protheus.doc} JP034Relat
Relatório de Extrato por Natureza/Centro de Custo

@param  cDataIni   , caractere, Data inicial dos lançamentos
@param  cDataFim   , caractere, Data final dos lançamentos
@param  cEscritFil , caractere, Escritório da filial dos lançamentos
@param  cNatureza  , caractere, Natureza dos lançamentos
@param  cStatusNat , caractere, Status da Natureza 1=Ambas; 2=Bloqueado; 3=Não Bloqueado
@param  cTpconta   , caractere, Tipo da Conta 
@param  cEscritCC  , caractere, Escritório
@param  cCusto     , caractere, Centro de Custo dos laçamentos

@author  Jonatas Martins / Jorge Martins
@since   28/03/2018
/*/
//=======================================================================
Static Function JP034Relat( cDataIni , cDataFim , cEscritFil , cNatureza , cStatusNat , cTpConta , cEscritCC , cCusto )
	Local cReportName   := "Extrato_Natureza_CC_" + FwTimeStamp(1)
	Local cDirectory    := GetSrvProfString( "StartPath" , "" )
	Local bRun          := Nil
	Local lRet          := .T.
	Local cFilialAtu    := cFilAnt
	Local cFilEsct      := JurGetDados( "NS7", 1, xFilial("NS7") + cEscritFil, "NS7_CFILIA" )

	cFilAnt := cFilEsct

	//----------------------
	// Busca dados no banco
	//----------------------
	JReportQry( cDataIni , cDataFim , cEscritFil , cNatureza , cStatusNat , cTpConta , cEscritCC , cCusto )

	//-----------------
	// Gera relatórios 
	//-----------------
	If (cAlsTmp)->( ! Eof() )	
		bRun := {|| PrintReport( cReportName , cDirectory , ) }
		FwMsgRun( , bRun , STR0001 , "" ) //"Gerando relatório, aguarde..."
	Else
		lRet := .F.
		JurMsgError( STR0002 ) //"Não foram encontrados dados para impressão!"
	EndIf
		
	nPage      := 1 // Contador de páginas
	nSubTotEsc := 0 // Subtotal por escritório
	nTotEnt    := 0 // Total Geral de Entrada
	nTotSaida  := 0 // Total Geral de Saida
		
	(cAlsTmp)->( DbCloseArea() )

	cFilAnt := cFilialAtu
	
Return lRet

//=======================================================================
/*/{Protheus.doc} JReportQry
Monta alias temporário com dados do relatório

@param  cDataIni   , caractere, Data inicial dos lançamentos
@param  cDataFim   , caractere, Data final dos lançamentos
@param  cEscritFil , caractere, Escritório da filial dos lançamentos
@param  cNatureza  , caractere, Natureza dos lançamentos
@param  cStatusNat , caractere, Status da Natureza 1=Ambas; 2=Bloqueado; 3=Não Bloqueado
@param  cTpconta   , caractere, Tipo da Conta 
@param  cEscritCC  , caractere, Escritório
@param  cCusto     , caractere, Centro de Custo dos laçamentos

@author Luciano Pereira dos Santos
@since  28/03/2018
/*/
//=======================================================================
Static Function JReportQry( cDataIni , cDataFim , cEscritFil , cNatureza , cStatusNat , cTpConta , cEscritCC , cCusto )
	Local oTpConta   := JurTpConta():New()
	Local cQuery     := ""
	Local cFilEscr   := ""
	Local lEscrit    := !Empty(cEscritCC)
	Local lCusto     := !Empty(cCusto)
	Local cSCPARTO   := Space(TamSx3('OHB_CPARTO')[1])
	Local cSCTRATO   := Space(TamSx3('OHB_CTRATO')[1])
	Local cSCPARTD   := Space(TamSx3('OHB_CPARTD')[1])
	Local cSCTRATD   := Space(TamSx3('OHB_CTRATD')[1])
	Local cNUSAMFIM  := Space(TamSx3('NUS_AMFIM')[1])
	Local cOH8AMFIM  := Space(TamSx3('OH8_AMFIM')[1])

	Default cEscritFil  := ''
	Default cNatureza   := ''
	Default cTpConta    := ''
	Default cEscritCC   := ''
	Default cCusto      := ''
	Default cStatusNat  := ''
	
	If !Empty(cEscritFil)
		cFilEscr := JurGetDados( "NS7", 1, xFilial("NS7") + cEscritFil, "NS7_CFILIA" )
	EndIf

	cAlsTmp := GetNextAlias()
	
	// TABELA TEMPORÁRIA - Tipo de contas
	oTpConta:GeraTmp()
	cTpContTmp := oTpConta:GetTmpName()

	//--SALDO ANTERIOR
	cQuery := " SELECT TAB.ORDEM, TAB.FILIAL, TAB.DATA, RD0.RD0_SIGLA, TAB.DOCTO, TAB.NATUREZA, SED.ED_DESCRIC, SED.ED_CMOEJUR, TAB.NATUREZA2, CTOCONV.CTO_SIMB MOEDA_CONV, CTO.CTO_SIMB, TAB.ESCRITORIO, NS7.NS7_NOME, TAB.CENTRO_CUSTO, CTT.CTT_DESC01, TAB.VALOR_CONV, TAB.VALOR_LANC, TAB.SALDO, TAB.RECNO "
	cQuery +=   " FROM ( "
	cQuery +=          " SELECT '1' ORDEM, FIV.FIV_FILIAL FILIAL, MAX(FIV_DATA) DATA, '' SOLICITANTE, '' DOCTO, FIV_NATUR NATUREZA, SED.ED_CMOEJUR MOEDA, ' ' NATUREZA2, ' ' MOEDACONV, NS7.NS7_COD ESCRITORIO, '' CENTRO_CUSTO, 0 VALOR_CONV, SUM(FIV_VALOR) VALOR_LANC, SUM(FIV_VALOR) SALDO, 0 RECNO "
	cQuery +=            " FROM " +RetSqlName("FIV")+" FIV "
	cQuery +=            " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                    " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                        " AND FIV.FIV_NATUR = SED.ED_CODIGO "
	cQuery +=                        " AND SED.D_E_L_E_T_  = ' ' ) "
	cQuery +=            " LEFT JOIN " +RetSqlName("NS7")+" NS7 "
	cQuery +=                    " ON (NS7_FILIAL = '"+ xFilial("NS7")+ "' "
	cQuery +=                        " AND NS7.NS7_CFILIA = FIV.FIV_FILIAL "
	cQuery +=                        " AND NS7.D_E_L_E_T_ = ' ') "
	cQuery +=            " WHERE FIV.FIV_TPSALD = '3' "
	cQuery +=              " AND FIV.FIV_FILIAL = '"+ xFilial("FIV")+ "' "
	cQuery +=              " AND FIV.D_E_L_E_T_ = ' ' "
	cQuery +=              " AND FIV.FIV_DATA < '" + cDataIni + "' "
	If !Empty(cFilEscr)
		cQuery +=      " AND NS7.NS7_COD = '" + cEscritFil + "' "
	Endif
	cQuery +=            " GROUP BY FIV.FIV_FILIAL, FIV.FIV_NATUR, SED.ED_CMOEJUR, NS7.NS7_COD "
	
	cQuery +=          " UNION ALL "
	
	// LANÇAMENTOS DE ORIGEM QUE NÃO SEJAM CENTRO DE CUSTO: PARTICIPANTE OU TABELA DE RATEIO
	cQuery +=          " SELECT '2' ORDEM, EXT.OHB_FILIAL FILIAL, EXT.OHB_DTLANC, EXT.OHB_CPART SOLICITANTE, EXT.DOCTO, EXT.NATUREZA, EXT.MOEDA, EXT.NATUREZA2, EXT.MOEDACONV, EXT.ESCRITORIO, EXT.CENTRO_CUSTO, EXT.VALOR_CONV VALOR_CONV, EXT.VALOR_LANC, 0 SALDO, EXT.RECNO "
	cQuery +=          "  FROM ( "
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATORI NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATDES NATUREZA2, OHB.OHB_CMOELC MOEDACONV, OHB.OHB_CESCRO ESCRITORIO, OHB.OHB_CCUSTO CENTRO_CUSTO, "
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') END VALOR_CONV, OHB.OHB_VALOR * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                   " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                   " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                           " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                               " AND SED.ED_CODIGO = OHB.OHB_NATORI "
	cQuery +=                               " AND SED.D_E_L_E_T_  = ' ' ) "
	cQuery +=                   " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                     " AND OHB.OHB_CPARTO = '"+ cSCPARTO + "' "
	cQuery +=                     " AND OHB.OHB_CTRATO = '"+ cSCTRATO + "' "
	cQuery +=                     " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	// LANÇAMENTOS DE DESTINO QUE NÃO SEJAM CENTRO DE CUSTO: PARTICIPANTE OU TABELA DE RATEIO
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATDES NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATORI NATUREZA2, OHB.OHB_CMOELC MOEDACONV, OHB.OHB_CESCRD ESCRITORIO, OHB.OHB_CCUSTD CENTRO_CUSTO, "
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') END VALOR_CONV, OHB.OHB_VALOR * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATDES
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' ) "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CPARTD = '"+ cSCPARTD + "' "
	cQuery +=                    " AND OHB.OHB_CTRATD = '"+ cSCTRATD + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	// LANÇAMENTOS DE ORIGEM QUE SEJAM CENTRO DE CUSTO: PARTICIPANTE
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATORI NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATDES NATUREZA2, OHB.OHB_CMOELC MOEDACONV, NUS.NUS_CESCR ESCRITORIO, NUS.NUS_CC CENTRO_CUSTO, "
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') END VALOR_CONV, OHB.OHB_VALOR * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATORI
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' ) "
	cQuery +=                  " INNER JOIN " +RetSqlName("NUS")+" NUS "
	cQuery +=                          " ON (NUS.NUS_FILIAL = '"+ xFilial("NUS")+ "'"
	cQuery +=                              " AND OHB.OHB_CPARTO = NUS.NUS_CPART "
	cQuery +=                              " AND (SUBSTRING(OHB.OHB_DTLANC,1,6) >= NUS.NUS_AMINI AND NUS.NUS_AMFIM = '"+ cNUSAMFIM + "') "
	cQuery +=                                    "OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN NUS.NUS_AMINI AND NUS.NUS_AMFIM) "
	cQuery +=                         " AND NUS.D_E_L_E_T_ = ' ' ) "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CPARTO > '"+ cSCPARTO + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	//LANÇAMENTOS DE destino QUE SEJAM CENTRO DE CUSTO: PARTICIPANTE
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATDES NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATORI NATUREZA2, OHB.OHB_CMOELC MOEDACONV, NUS.NUS_CESCR ESCRITORIO, NUS.NUS_CC CENTRO_CUSTO, "
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') END VALOR_CONV, OHB.OHB_VALOR * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATDES "
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' ) "
	cQuery +=                  " INNER JOIN " +RetSqlName("NUS")+" NUS "
	cQuery +=                          " ON (NUS.NUS_FILIAL = '"+ xFilial("NUS")+ "'"
	cQuery +=                              " AND OHB.OHB_CPARTD = NUS.NUS_CPART
	cQuery +=                              " AND (SUBSTRING(OHB.OHB_DTLANC,1,6) >= NUS.NUS_AMINI AND NUS.NUS_AMFIM = '"+ cNUSAMFIM + "') "
	cQuery +=                                   " OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN NUS.NUS_AMINI AND NUS.NUS_AMFIM) "
	cQuery +=                              " AND NUS.D_E_L_E_T_ = ' ') "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CPARTD > '"+ cSCPARTD + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	//LANÇAMENTOS DE ORIGEM QUE SEJAM CENTRO DE CUSTO: TABELA de RATEIO (ESCRITORIO ou ESCRITORIO e CENTRO DE CUSTO)
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATORI NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATDES NATUREZA2, OHB.OHB_CMOELC MOEDACONV, OH8.OH8_CESCRI ESCRITORIO, OH8.OH8_CCCUST CENTRO_CUSTO, "
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') END VALOR_CONV, ( (OHB.OHB_VALOR * OH8.OH8_PERCEN) / 100) * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATORI
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' )
	cQuery +=                  " INNER JOIN " +RetSqlName("OH6")+" OH6 "
	cQuery +=                          " ON (OH6.OH6_FILIAL = '"+ xFilial("OH6")+ "' "
	cQuery +=                              " AND OHB.OHB_CTRATO = OH6.OH6_CODIGO "
	cQuery +=                              " AND OH6_TIPO IN ('1','2') "
	cQuery +=                              " AND OH6.D_E_L_E_T_ = ' ') "
	cQuery +=                  " INNER JOIN " +RetSqlName("OH8")+" OH8 "
	cQuery +=                          " ON (OH8.OH8_FILIAL = '"+ xFilial("OH8")+ "' "
	cQuery +=                              " AND OH6.OH6_CODIGO = OH8.OH8_CODRAT "
	cQuery +=                              " AND ((SUBSTRING(OHB.OHB_DTLANC,1,6) >= OH8.OH8_AMINI AND OH8.OH8_AMFIM = '"+ cOH8AMFIM + "') "
	cQuery +=                                   " OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN OH8.OH8_AMINI AND OH8.OH8_AMFIM))
	cQuery +=                                   " AND OH8.D_E_L_E_T_ = ' ') "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CTRATO > '"+ cSCTRATO + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	// LANÇAMENTOS DE DESTINO QUE SEJAM CENTRO DE CUSTO: TABELA de RATEIO (ESCRITORIO ou ESCRITORIO e CENTRO DE CUSTO)
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATDES NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATORI NATUREZA2, OHB.OHB_CMOELC MOEDACONV, OH8.OH8_CESCRI ESCRITORIO, OH8.OH8_CCCUST CENTRO_CUSTO, "
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') END VALOR_CONV, ( (OHB.OHB_VALOR * OH8.OH8_PERCEN) / 100) * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATDES "
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' )
	cQuery +=                  " INNER JOIN " +RetSqlName("OH6")+" OH6 "
	cQuery +=                          " ON (OH6.OH6_FILIAL = '"+ xFilial("OH6")+ "' "
	cQuery +=                              " AND OHB.OHB_CTRATD = OH6.OH6_CODIGO
	cQuery +=                              " AND OH6.OH6_TIPO IN ('1','2') "
	cQuery +=                              " AND OH6.D_E_L_E_T_ = ' ' ) "
	cQuery +=                  " INNER JOIN " +RetSqlName("OH8")+" OH8 "
	cQuery +=                          " ON (OH8.OH8_FILIAL = '"+ xFilial("OH8")+ "' "
	cQuery +=                              " AND OH6.OH6_CODIGO = OH8.OH8_CODRAT "
	cQuery +=                              " AND ((SUBSTRING(OHB.OHB_DTLANC,1,6) >= OH8.OH8_AMINI AND OH8.OH8_AMFIM = '"+ cOH8AMFIM + "') "
	cQuery +=                                   " OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN OH8.OH8_AMINI AND OH8.OH8_AMFIM)) "
	cQuery +=                                   " AND OH8.D_E_L_E_T_ = ' ') "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CTRATD > '"+ cSCTRATD + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	// LANÇAMENTOS DE ORIGEM QUE SEJAM CENTRO DE CUSTO: TABELA de RATEIO (PROFISSIONAL)
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATORI NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATDES NATUREZA2, OHB.OHB_CMOELC MOEDACONV, NUS.NUS_CESCR ESCRITORIO, NUS.NUS_CC CENTRO_CUSTO, " 
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') END VALOR_CONV, ( (OHB.OHB_VALOR * OH8.OH8_PERCEN) / 100 ) * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'O') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATORI
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' )
	cQuery +=                  " INNER JOIN " +RetSqlName("OH6")+" OH6 "
	cQuery +=                          " ON (OH6.OH6_FILIAL = '"+ xFilial("OH6")+ "' "
	cQuery +=                              " AND OHB.OHB_CTRATO = OH6.OH6_CODIGO "
	cQuery +=                              " AND OH6_TIPO = '3' "
	cQuery +=                              " AND OH6.D_E_L_E_T_ = ' ') "
	cQuery +=                  " INNER JOIN " + RetSqlName("OH8")+" OH8 "
	cQuery +=                         " ON (OH8.OH8_FILIAL = '"+ xFilial("OH8")+ "' "
	cQuery +=                             " AND (SUBSTRING(OHB.OHB_DTLANC,1,6) >= OH8.OH8_AMINI AND OH8.OH8_AMFIM = '"+ cOH8AMFIM + "') "
	cQuery +=                                   "OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN OH8.OH8_AMINI AND OH8.OH8_AMFIM))
	cQuery +=                  " INNER JOIN " + RetSqlName("NUS")+" NUS "
	cQuery +=                          " ON (NUS.NUS_FILIAL = '"+ xFilial("NUS")+ "' "
	cQuery +=                              " AND OH8.OH8_CPARTI = NUS.NUS_CPART "
	cQuery +=                              " AND (SUBSTRING(OHB.OHB_DTLANC,1,6) >= NUS.NUS_AMINI AND NUS.NUS_AMFIM = '"+ cNUSAMFIM + "') "
	cQuery +=                                   " OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN NUS.NUS_AMINI AND NUS.NUS_AMFIM)) "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CTRATO > '"+ cSCTRATO + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	
	cQuery +=                 " UNION ALL "
	
	// LANÇAMENTOS DE DESTINO QUE SEJAM CENTRO DE CUSTO: TABELA de RATEIO (PROFISSIONAL)
	cQuery +=                 " (SELECT OHB.OHB_FILIAL, OHB.OHB_DTLANC, OHB.OHB_CPART, OHB.OHB_CODIGO DOCTO, OHB.OHB_NATDES NATUREZA, SED.ED_CMOEJUR MOEDA, OHB.OHB_NATORI NATUREZA2, OHB.OHB_CMOELC MOEDACONV, NUS.NUS_CESCR ESCRITORIO, NUS.NUS_CC CENTRO_CUSTO, 
	cQuery +=                         " CASE WHEN OHB.OHB_CMOELC = SED.ED_CMOEJUR THEN 0 ELSE OHB_VALORC * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') END VALOR_CONV, ( (OHB.OHB_VALOR * OH8.OH8_PERCEN) / 100 ) * (SELECT SINAL FROM " + cTpContTmp + " WHERE CODIGO = SED.ED_TPCOJR AND TIPO = 'D') VALOR_LANC, OHB.R_E_C_N_O_ RECNO "
	cQuery +=                  " FROM " +RetSqlName("OHB")+" OHB "
	cQuery +=                  " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                          " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                              " AND SED.ED_CODIGO = OHB.OHB_NATDES "
	cQuery +=                              " AND SED.D_E_L_E_T_ = ' ' )
	cQuery +=                  " INNER JOIN " +RetSqlName("OH6")+" OH6 "
	cQuery +=                          " ON (OH6.OH6_FILIAL = '"+ xFilial("OH6")+ "' "
	cQuery +=                              " AND OHB.OHB_CTRATD = OH6.OH6_CODIGO "
	cQuery +=                              " AND OH6.OH6_TIPO = '3' "
	cQuery +=                              " AND OH6.D_E_L_E_T_ = ' ') "
	cQuery +=                  " INNER JOIN " +RetSqlName("OH8")+" OH8 "
	cQuery +=                          " ON (OH8.OH8_FILIAL = '"+ xFilial("OH8")+ "' "
	cQuery +=                              " AND (SUBSTRING(OHB.OHB_DTLANC,1,6) >= OH8.OH8_AMINI AND OH8.OH8_AMFIM = '"+ cOH8AMFIM + "') "
	cQuery +=                                   " OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN OH8.OH8_AMINI AND OH8.OH8_AMFIM)) "
	cQuery +=                  " INNER JOIN " + RetSqlName("NUS")+" NUS "
	cQuery +=                          " ON (NUS.NUS_FILIAL = '"+ xFilial("NUS")+ "' "
	cQuery +=                              " AND OH8.OH8_CPARTI = NUS.NUS_CPART
	cQuery +=                              " AND (SUBSTRING(OHB.OHB_DTLANC,1,6) >= NUS.NUS_AMINI AND NUS.NUS_AMFIM = '"+ cNUSAMFIM + "') "
	cQuery +=                                   " OR (SUBSTRING(OHB.OHB_DTLANC,1,6) BETWEEN NUS.NUS_AMINI AND NUS.NUS_AMFIM)) "
	cQuery +=                  " WHERE OHB.OHB_FILIAL = '"+ xFilial("OHB")+ "' "
	cQuery +=                    " AND OHB.OHB_CTRATD > '"+ cSCTRATD + "' "
	cQuery +=                    " AND OHB.D_E_L_E_T_ = ' ') "
	cQuery +=                  ") EXT "
	cQuery += IIf(lEscrit, " INNER", " LEFT") + " JOIN "+ RetSqlName("NS7")+ " NS7 "
	cQuery +=                                     " ON (NS7_FILIAL = '"+ xFilial("NS7")+ "' "
	cQuery +=                                         " AND NS7.NS7_COD = EXT.ESCRITORIO "
	If lEscrit
		cQuery +=                                      " AND NS7.NS7_COD = '" + cEscritCC + "' " // escritorio (quando o filtro estiver ativo incluir todo o inner, se nao faz left para descrição)
	EndIf
	cQuery +=                                          " AND NS7.D_E_L_E_T_ = ' ') "
	
	cQuery += IIf(lCusto, " INNER ", " LEFT ") + " JOIN "+ RetSqlName("CTT")+ " CTT "
	cQuery +=                                      " ON (CTT_FILIAL = '"+ xFilial("CTT")+ "' "
	cQuery +=                                          " AND CTT.CTT_CUSTO = EXT.CENTRO_CUSTO "
	If lCusto
		cQuery +=                                       " AND CTT.CTT_CUSTO = '" + cCusto + "' " // centro de custo (quando o filtro estiver ativo incluir todo o inner, se nao faz left para descrição)
	EndIf
	cQuery +=                                          " AND CTT.D_E_L_E_T_ = ' ') "
	cQuery +=          " WHERE EXT.OHB_DTLANC BETWEEN '" + cDataIni + "'  AND '" + cDatafim + "' " // Periodo 
	cQuery +=          ") TAB "
	cQuery +=          " LEFT JOIN " +RetSqlName("RD0")+" RD0 "
	cQuery +=                 " ON (RD0.RD0_FILIAL = '"+ xFilial("RD0")+ "' "
	cQuery +=                      " AND RD0.RD0_CODIGO = TAB.SOLICITANTE " // Solicitante
	cQuery +=                      " AND RD0.D_E_L_E_T_ = ' ') "
	
	cQuery +=          " INNER JOIN " +RetSqlName("SED")+" SED "
	cQuery +=                  " ON (SED.ED_FILIAL = '"+ xFilial("SED")+ "' "
	cQuery +=                      " AND SED.ED_CODIGO = TAB.NATUREZA "
	If !Empty(cNatureza)
		cQuery +=                  " AND SED.ED_CODIGO = '" + cNatureza + "' " // natureza
	EndIf
	If !Empty(cTpConta)
		cQuery +=                  " AND SED.ED_TPCOJR = '" + cValToChar( cTpConta ) + "' " // tipo de conta
	EndIf
	
	If !Empty(cStatusNat) .And. cStatusNat != "1"
		cQuery +=                  " AND SED.ED_MSBLQL " + Iif(cStatusNat == '2', " = '1'", " != '1'") // situação natureza (alterar operador para bloqueado)
	EndIf
	cQuery +=                      " AND SED.D_E_L_E_T_ = ' ') "

	cQuery +=          " INNER JOIN " +RetSqlName("CTO")+" CTO "
	cQuery +=                  " ON (CTO.CTO_FILIAL = '"+ xFilial("CTO")+ "' "
	cQuery +=                      " AND CTO.CTO_MOEDA = TAB.MOEDA "
	cQuery +=                      " AND CTO.D_E_L_E_T_ = ' ') "
	
	cQuery +=          " LEFT JOIN " +RetSqlName("CTO")+" CTOCONV "
	cQuery +=                  " ON (CTOCONV.CTO_FILIAL = '"+ xFilial("CTO")+ "' "
	cQuery +=                      " AND CTOCONV.CTO_MOEDA = TAB.MOEDACONV "
	cQuery +=                      " AND CTOCONV.D_E_L_E_T_ = ' ') "
	
	cQuery +=          " LEFT JOIN "+ RetSqlName("NS7")+ " NS7 "
	cQuery +=                  " ON (NS7_FILIAL = '"+ xFilial("NS7")+ "' "
	cQuery +=                      " AND NS7.NS7_COD = TAB.ESCRITORIO "
	cQuery +=                      " AND NS7.D_E_L_E_T_ = ' ') "
	
	cQuery +=          " LEFT JOIN "+ RetSqlName("CTT")+ " CTT "
	cQuery +=                  " ON (CTT_FILIAL = '"+ xFilial("CTT")+ "' "
	cQuery +=                      " AND CTT.CTT_CUSTO = TAB.CENTRO_CUSTO "
	cQuery +=                      " AND CTT.D_E_L_E_T_ = ' ') "
	If !Empty(cFilEscr)
		cQuery +=      " WHERE TAB.FILIAL = '" + cFilEscr + "' " // Filial do lançamento (Escritório)
	Endif
	
	cQuery +=         " ORDER BY TAB.NATUREZA, TAB.ORDEM, TAB.ESCRITORIO, TAB.CENTRO_CUSTO, TAB.DATA, TAB.DOCTO "
	
	cQuery := ChangeQuery( cQuery )
	
	DbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cAlsTmp , .T. , .T. )

Return Nil

//=======================================================================
/*/{Protheus.doc} PrintReport
Função para gerar PDF do relatório de Balancete Plano/Empresa.

@param  cReportName , caracter , Nome do relatório
@param  cDirectory  , caracter , Caminho da pasta

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function PrintReport( cReportName , cDirectory )
	Local oPrinter			:= Nil 
	Local cNameFile			:= cReportName
	Local nIniH				:= 0
	Local nFimH				:= 560
	Local lAdjustToLegacy	:= .F.
	Local lDisableSetup		:= .T.
	
	Default cReportName := FwTimeStamp(1)
	Default cDirectory  := GetSrvProfString( "StartPath" , "" )
	
	//Configurações do relatório		
	oPrinter := FWMsPrinter():New( cNameFile, IMP_PDF, lAdjustToLegacy, cDirectory, lDisableSetup,,, "PDF" ) 
	oPrinter:SetPortrait()
	oPrinter:SetPaperSize(DMPAPER_A4)
	oPrinter:SetMargin(60,60,60,60) 
	
	//Gera nova folha
	NewPage( @oPrinter , nIniH , nFimH )
	
	//Imprime seção de escritório	 
	PrintRepData( @oPrinter , nIniH , nFimH )
	
	//Gera arquivo relatório
	oPrinter:Print()
	
Return Nil

//=======================================================================
/*/{Protheus.doc} NewPage
Cria nova página do relatório.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH      , numerico   , Coordenada horizontal final
@param  lImpTitCol , logico     , Indica se imprime os títulos das colunas
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function NewPage( oPrinter , nIniH , nFimH, lImpTitCol, cNatureza)
	Local cCodEscrit    := ""
	Local cEscrit       := ""
	Local cCodCCusto    := ""
	Local cCCusto       := ""
	Local lNovaNatur    := .F. // Indica se é uma nova Natureza (Linha de Saldo Anterior)
	
	Default lImpTitCol := .T.
	Default cNatureza  := AllTrim( (cAlsTmp)->NATUREZA )
	
	//Inicio Página
	oPrinter:StartPage()
	
	//Monta cabeçalho
	PrintHead( @oPrinter , nIniH , nFimH , @lNovaNatur , @cCodEscrit , @cEscrit , @cCodCCusto , @cCCusto, cNatureza )
		
	// Monta títulos das colunas
	If lImpTitCol
		PrintTitCol( @oPrinter , nIniH , nFimH , 124, cNatureza )
	EndIf
	
	//Imprime Rodapé
	PrintFooter( @oPrinter , nIniH , nFimH )

	// Se houve mudança de natureza, significa que não existem movimentações para a natureza anterior.
	If lNovaNatur
		// Por isso, imprime os totalizadores da natureza anterior e quebra página para impressão da natureza atual.
		IsNewNat( oPrinter , nIniH , nFimH , /*nIniV*/ , /*nRegPos*/ , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza)
	EndIf
	
Return Nil

//=======================================================================
/*/{Protheus.doc} PrintHead
Imprime dados do cabeçalho.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH      , numerico   , Coordenada horizontal final
@param  lNovaNatur , caractere  , Indica se é uma nova natureza
@param  cCodEscrit , caractere  , Código do Escritório
@param  cEscrit    , caractere  , Nome do Escritório
@param  cCodCCusto , caractere  , Código do Centro de Custo
@param  cCCusto    , caractere  , Descrição do Centro de Custo
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function PrintHead( oPrinter , nIniH , nFimH , lNovaNatur , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza )
	Local oFontHead     := Nil
	Local oFontHead2    := Nil
	Local aDadosNat     := {}
	Local cSimb         := ""
	Local cEscritFil    := AllTrim( JurGetDados( "NS7", 1, xFilial("NS7") + AllTrim( MV_PAR03 ), "NS7_NOME" ) )
	Local cSaldoAnt     := FormatNum( 0 )
	Local lImpSaldoAnt  := nSaldoNat == 0
	
	Default cNatureza   := AllTrim( (cAlsTmp)->NATUREZA )

	//-------------------------------------------------------------------------
	// Imprime saldo anterior a data inicial do filtro "MV_PAR01" caso existir
	//-------------------------------------------------------------------------
	If (cAlsTmp)->ORDEM == "1"
		cSaldoAnt := FormatNum( (cAlsTmp)->VALOR_LANC )
		nSaldoNat += (cAlsTmp)->VALOR_LANC
		
		cCodEscrit := AllTrim( (cAlsTmp)->ESCRITORIO   )
		cEscrit    := AllTrim( (cAlsTmp)->NS7_NOME     )
		cCodCCusto := AllTrim( (cAlsTmp)->CENTRO_CUSTO )
		cCCusto    := AllTrim( (cAlsTmp)->CTT_DESC01   )

		(cAlsTmp)->( DbSkip() )

		// Verifica se houve mudança de natureza. 
		// Se houve, significa que não existem movimentações para a natureza anterior.
		lNovaNatur := (cAlsTmp)->NATUREZA != cNatureza

	EndIf 
	
	oFontHead   := TFont():New('Arial',,-16,,.T.,,,,,.F.,.F.)
	oFontHead2  := TFont():New('Arial',,-10,,.F.,,,,,.F.,.F.)
	
	//---------------------
	// Título do relatório
	//---------------------
	oPrinter:SayAlign( 030, nIniH, STR0003, oFontHead, nFimH, 200, CLR_BLACK, 2, 1 ) //"Extrato de Contas (Centro de Custos) 
	
	//---------------------------------
	// Detalhes do filtro do relatório
	//---------------------------------
	oPrinter:Line( 060, nIniH, 060, nFimH, 0, "-8")
	oPrinter:Say( 070, nIniH , I18N( STR0004 , { cValToChar( MV_PAR01 ), cValToChar( MV_PAR02 ) } ), oFontHead2, 1200,/*color*/) //"Período de #1 à #2"
	
	oPrinter:SayAlign( 062, nIniH, I18N( STR0005, { cEscritFil } ), oFontHead2, nFimH, 200, CLR_BLACK, 1, 1 ) //"Escritório: #1"
	oPrinter:Line( 074, nIniH, 074, nFimH, 0, "-8")
	
	//---------------------------------
	// Detalhes da natureza
	//---------------------------------
	aDadosNat := JurGetDados( "SED" , 1 , xFilial("SED") + cNatureza , {"ED_DESCRIC", "ED_CMOEJUR"} )
	cSimb     := JurGetDados( "CTO" , 1 , xFilial("CTO") + aDadosNat[2], "CTO_SIMB" )
	oPrinter:Line( 088, nIniH, 088, nFimH, CLR_HRED, "-8")
	oPrinter:Say( 098, nIniH , I18N( STR0006 , { Alltrim( cNatureza ) , Alltrim( aDadosNat[1] ) , AllTrim( cSimb ) } ), oFontHead2, 1200,/*color*/) //"Natureza: #1 - #2 (Valores em #3)"
	
	If lImpSaldoAnt
		oPrinter:SayAlign( 098 -8, nIniH, STR0019 + ": " + cSaldoAnt, oFontHead2, nFimH, 200, CLR_BLACK, 1, 1 ) //"Saldo Anterior"
	EndIf
	
	oPrinter:Line( 102, nIniH, 102, nFimH, CLR_HRED, "-8")

Return Nil

//=======================================================================
/*/{Protheus.doc} PrintTitCol
Imprime título das colonas do relatório.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH      , numerico   , Coordenada horizontal final
@param  nIniV      , numerico   , Coordenada vertical inicial
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function PrintTitCol( oPrinter, nIniH, nFimH, nIniV, cNatureza )	
	Local oFontTitCol := Nil
	Local cEscrit     := AllTrim( (cAlsTmp)->ESCRITORIO )   + " - " + AllTrim( (cAlsTmp)->NS7_NOME )
	Local cCC         := AllTrim( (cAlsTmp)->CENTRO_CUSTO ) + " - " + AllTrim( (cAlsTmp)->CTT_DESC01 )
	
	oFontTitCol := TFont():New('Arial',,-10,,.F.,,,,,.F.,.F.)
	
	//-----------------------
	// Avalia fim da página
	//----------------------- 
	EndPage( @oPrinter , nIniH , nFimH , @nIniV , /*nRegPos*/ , (4 * nSalto), /*lImpTitCol*/,  /*lEndForced*/, cNatureza )
	
	oPrinter:Say( nIniV          , nIniH, I18N( STR0005, { cEscrit } ), oFontTitCol, 1200,/*color*/) //"Escritório: #1"
	oPrinter:Say( nIniV += nSalto, nIniH, I18N( STR0007, { cCC     } ), oFontTitCol, 1200,/*color*/) //"Centro de Custo: #1"
	nIniV += nSalto
	
	oPrinter:Line( nIniV, nIniH, nIniV, nFimH, CLR_HRED, "-8")
	oPrinter:Say( nIniV += 9, nIniH + nPColData , STR0008 , oFontTitCol, 1200,/*color*/) //"Data"
	oPrinter:Say( nIniV     , nIniH + nPColSol  , STR0009 , oFontTitCol, 1200,/*color*/) //"Solic."
	oPrinter:Say( nIniV     , nIniH + nPColHist , STR0010 , oFontTitCol, 1200,/*color*/) //"Histórico"
	oPrinter:Say( nIniV     , nIniH + nPColNat  , STR0011 , oFontTitCol, 1200,/*color*/) //"Natureza"
	oPrinter:Say( nIniV     , nIniH + nPColLanc , STR0020 , oFontTitCol, 1200,/*color*/) //"Lançamento"
	oPrinter:Say( nIniV     , nIniH + nPColValCv, " "     , oFontTitCol, 1200,/*color*/)
	oPrinter:Say( nIniV     , nIniH + nPColVal  , STR0012 , oFontTitCol, 1200,/*color*/) //"Valor"
	oPrinter:Say( nIniV     , nIniH + nPColSaldo, STR0013 , oFontTitCol, 1200,/*color*/) //"Saldo"
	oPrinter:Line( nIniV += 4, nIniH, nIniV, nFimH, CLR_HRED, "-8")
	nIniV += nSalto

Return Nil

//=======================================================================
/*/{Protheus.doc} PrintFooter
Imprimide rodapé do cabeçalho.

@param  oPrinter, objeto   , Estrutra do relatório
@param  nIniH   , numerico , Coordenada horizontal inicial
@param  nFimH   , numerico , Coordenada horizontal final

@author Jonatas Martins / Jorge Martins
@since	28/03/2018
/*/
//=======================================================================
Static Function PrintFooter( oPrinter , nIniH , nIniF )
	Local oFontRod := Nil
	Local nLinRod  := 830
	
	oFontRod := TFont():New('Arial',,-10,,.F.,,,,,.F.,.F.)
	
	oPrinter:Line( nLinRod, nIniH, nLinRod, nIniF, CLR_HRED, "-8")
	nLinRod += nSalto
	oPrinter:SayAlign( nLinRod, nIniH, cDateFt + " - " + cTimeFt, oFontRod, nIniF, 200, CLR_BLACK, 2, 1 )
	oPrinter:SayAlign( nLinRod, nIniH, cValToChar( nPage )      , oFontRod, nIniF, 200, CLR_BLACK, 1, 1 )

Return Nil

//=======================================================================
/*/{Protheus.doc} PrintSubTot
Imprimide subtotal na quebra por escritório.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH	   , numerico   , Coordenada horizontal final
@param  nIniV	   , numerico   , Coordenada vertical inicial
@param  cCodEscrit , caractere  , Código do Escritório
@param  cEscrit    , caractere  , Nome do Escritório
@param  cCodCCusto , caractere  , Código do Centro de Custo
@param  cCCusto    , caractere  , Descrição do Centro de Custo
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function PrintSubTot( oPrinter , nIniH , nFimH , nIniV , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza )
	Local oFontSubTot := Nil
	Local cSubTot     := FormatNum(nSubTotEsc)
	
	Default cCodEscrit := AllTrim( (cAlsTmp)->ESCRITORIO   )
	Default cEscrit    := AllTrim( (cAlsTmp)->NS7_NOME     )
	Default cCodCCusto := AllTrim( (cAlsTmp)->CENTRO_CUSTO )
	Default cCCusto    := AllTrim( (cAlsTmp)->CTT_DESC01   )
	Default cNatureza  := AllTrim( (cAlsTmp)->NATUREZA     )
	
	oFontSubTot := TFont():New('Arial',,-10,,.T.,,,,,.F.,.F.)
	
	//-----------------------
	// Avalia fim da página
	//----------------------- 
	EndPage( @oPrinter , nIniH , nFimH , @nIniV , /*nRegPos*/ , (3 * nSalto), .F., /*lEndForced*/ , cNatureza )

	oPrinter:SayAlign( nIniV,  -100, I18N( STR0014, { cCodEscrit + " - " + cEscrit } ) , oFontSubTot, nFimH, 200, CLR_BLACK, 1, 1 ) //"Total do Escritório #1: "
	oPrinter:SayAlign( nIniV, nIniH, cSubTot , oFontSubTot, nFimH, 200, CLR_BLACK, 1, 1 )
	
	nIniV += nSalto
	
	oPrinter:SayAlign( nIniV, -100 , I18N( STR0015, { cCodCCusto + " - " + cCCusto } ) , oFontSubTot, nFimH, 200, CLR_BLACK, 1, 1 ) //"Total do Centro de Custo #1: "
	oPrinter:SayAlign( nIniV, nIniH, cSubTot  , oFontSubTot, nFimH, 200, CLR_BLACK, 1, 1 )
	
	oPrinter:Line( nIniV + 12, 460, nIniV + 12, nFimH, 0, "-8")
	
	nIniV += nSalto

Return Nil

//=======================================================================
/*/{Protheus.doc} PrintTotGer
Imprimide Total Geral

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH	   , numerico   , Coordenada horizontal final
@param  nIniV      , numerico   , Coordenada vertical inicial
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function PrintTotGer( oPrinter , nIniH , nFimH , nIniV , cNatureza)
	Local oFontTotGer := TFont():New('Arial',,-10,,.T.,,,,,.F.,.F.)
	
	Default cNatureza  := AllTrim( (cAlsTmp)->NATUREZA )

	//-----------------------
	// Avalia fim da página
	//----------------------- 
	EndPage( @oPrinter , nIniH , nFimH , @nIniV , /*nRegPos*/ , (5 * nSalto), .F., /*lEndForced*/ , cNatureza )

	nIniV += nSalto + 5
	
	oPrinter:SayAlign( nIniV,  -100, STR0016              , oFontTotGer, nFimH, 200, CLR_BLACK, 1, 1 ) //"TOTAL DE ENTRADA (+)"
	oPrinter:SayAlign( nIniV, nIniH, FormatNum( nTotEnt ) , oFontTotGer, nFimH, 200, CLR_BLACK, 1, 1 )
	
	nIniV += nSalto + 5
	
	oPrinter:SayAlign( nIniV,  -100, STR0017               , oFontTotGer, nFimH, 200, CLR_BLACK, 1, 1 ) //"TOTAL DE SAIDA (-)"
	oPrinter:SayAlign( nIniV, nIniH, FormatNum( nTotSaida ), oFontTotGer, nFimH, 200, CLR_BLACK, 1, 1 )
	
	nIniV += nSalto + 5
	
	oPrinter:SayAlign( nIniV,  -100, STR0018                          , oFontTotGer, nFimH, 200, CLR_BLACK, 1, 1 ) //"SALDO FINAL ="
	oPrinter:SayAlign( nIniV, nIniH, FormatNum( nSaldoNat ), oFontTotGer, nFimH, 200, CLR_BLACK, 1, 1 )
	
	oPrinter:Line( nIniV + 12, 460, nIniV + 12, nFimH, 0, "-8")
	oPrinter:Line( nIniV + 14, 460, nIniV + 14, nFimH, 0, "-8")
	
Return Nil

//=======================================================================
/*/{Protheus.doc} PrintRepData
Imprime registros do relatório.

@param  oPrinter, objeto   , Estrutra do relatório
@param  nIniH	, numerico , Coordenada horizontal inicial
@param  nFimH	, numerico , Coordenada horizontal final

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function PrintRepData( oPrinter , nIniH , nFimH )
	Local oFontReg   := Nil
	Local oFontCv    := Nil
	Local cNatureza  := ""
	Local cHist      := ""
	Local cValorConv := ""
	Local cValorLanc := ""
	Local cCodEscrit := ""
	Local cEscrit    := ""
	Local cCodCCusto := ""
	Local cCCusto    := ""
	Local nIniV      := 165
	Local nRegPos    := 1
	Local nValorLanc := 0
	
	oFontReg := TFont():New('Arial',,-9,,.F.,,,,,.F.,.F.)
	oFontCv  := TFont():New('Arial',,-6,,.F.,,,,,.F.,.F.)
	
	While (cAlsTmp)->( ! Eof() )
		//-----------------------
		// Avalia fim da página
		//----------------------- 
		EndPage( @oPrinter , nIniH , nFimH , @nIniV , @nRegPos, /*nNewIniV*/, /*lImpTitCol*/ )
		//-----------------------
		// Insere cor nas linhas
		//-----------------------
		ColorLine( @oPrinter , nIniH , nFimH , nIniV , nRegPos )
		//-----------------------
		// Imprime registros
		//-----------------------
		cHist := GetHistLanc( (cAlsTmp)->ORDEM , (cAlsTmp)->RECNO )
		oPrinter:Say( nIniV ,   nIniH + nPColData , cValToChar( StoD( (cAlsTmp)->DATA ) )   , oFontReg , 1200 ,/*color*/) //Data
		oPrinter:Say( nIniV ,   nIniH + nPColSol  , AllTrim( (cAlsTmp)->RD0_SIGLA )         , oFontReg , 1200 ,/*color*/) //Solic
		oPrinter:Say( nIniV ,   nIniH + nPColHist , cHist                                   , oFontReg , 1200 ,/*color*/) //Histórico
		oPrinter:Say( nIniV ,   nIniH + nPColLanc , (cAlsTmp)->DOCTO                        , oFontReg , 1200 ,/*color*/) //Lançamento
		oPrinter:Say( nIniV ,   nIniH + nPColNat  , (cAlsTmp)->NATUREZA2                    , oFontReg , 1200 ,/*color*/) //Natureza
		
		If (cAlsTmp)->VALOR_CONV <> 0
			nValorLanc := (cAlsTmp)->VALOR_CONV
			cValorConv := "(" + AllTrim((cAlsTmp)->MOEDA_CONV) + " "  + FormatNum( (cAlsTmp)->VALOR_LANC ) + ")" //Valor Convertido
			cValorLanc := FormatNum( nValorLanc ) // Valor na moeda da natureza
			
			oPrinter:SayAlign( nIniV - 7, -120 , cValorConv , oFontCv  , nFimH, 200, CLR_BLACK, 1, 1 )
			oPrinter:SayAlign( nIniV - 8, -60  , cValorLanc , oFontReg , nFimH, 200, CLR_BLACK, 1, 1 )
		Else
			nValorLanc := (cAlsTmp)->VALOR_LANC
			cValorLanc := FormatNum( nValorLanc ) // Valor na moeda da natureza
			oPrinter:SayAlign( nIniV - 8, -60  , cValorLanc , oFontReg , nFimH, 200, CLR_BLACK, 1, 1 )
		EndIf 
		
		oPrinter:SayAlign( nIniV - 8, nIniH, FormatNum( nSaldoNat += nValorLanc ), oFontReg, nFimH, 200, CLR_BLACK, 1, 1 )  //Saldo
		
		cNatureza  := AllTrim( (cAlsTmp)->NATUREZA )
		cCodEscrit := AllTrim( (cAlsTmp)->ESCRITORIO )
		cEscrit    := AllTrim( (cAlsTmp)->NS7_NOME )
		cCodCCusto := AllTrim( (cAlsTmp)->CENTRO_CUSTO )
		cCCusto    := AllTrim( (cAlsTmp)->CTT_DESC01 )
		
		nSubTotEsc += nValorLanc            // Subtotal do escritório

		If nValorLanc < 0 
			nTotSaida += nValorLanc         // Total Geral de Saida
		Else
			nTotEnt   += nValorLanc         // Total Geral de Entrada
		EndIf
		nIniV      += nSalto                // Pula linha
		
		(cAlsTmp)->( DbSkip() )
		
		//-----------------------------
		// Avalia quebra de linha
		//-----------------------------
		IsBrokenRep( @oPrinter , nIniH , nFimH , @nIniV , @nRegPos , cNatureza, cCodEscrit , cEscrit , cCodCCusto , cCCusto )
	End

	//Imprime Subtotal da última sessão
	PrintSubTot( @oPrinter , nIniH , nFimH , @nIniV , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza )
	
	//Imprime Total Geral
	PrintTotGer( @oPrinter , nIniH , nFimH , nIniV, cNatureza )

Return Nil

//=======================================================================
/*/{Protheus.doc} EndPage
Avalia quebra de página.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH      , numerico   , Coordenada horizontal final
@param  nIniV      , numerico   , Coordenada vertical inicial
@param  nRegPos    , numerico   , Contador de registros
@param  nNewIniV   , numerico   , Coordenada vertical que será verificada
@param  lImpTitCol , logico     , Indica se imprime os títulos das colunas
@param  lEndForced , logico     , Indica se deve ser forçada a quebra da página
                                  Usado quando existe mudança de natureza na impressão
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function EndPage( oPrinter , nIniH , nFimH , nIniV , nRegPos, nNewIniV, lImpTitCol, lEndForced, cNatureza )
	Local nIFimV := 825  // Coordenada vertical final

	Default nRegPos    := 1
	Default nNewIniV   := 0
	Default lImpTitCol := .T.
	Default lEndForced := .F.
	Default cNatureza  := AllTrim( (cAlsTmp)->NATUREZA )

	If lEndForced .Or. ( nIniV + nNewIniV ) >= nIFimV
		nIniV   := IIf(lImpTitCol , 165, 124 )
		nPage += 1
		oPrinter:EndPage()
		NewPage( @oPrinter , nIniH , nFimH, lImpTitCol, cNatureza )
		nRegPos := 1
	EndIf

Return Nil

//=======================================================================
/*/{Protheus.doc} ColorLine
Muda cor da linha impressa.

@param   oPrinter, objeto   , Estrutra do relatório
@param   nIniH   , numerico , Coordenada horizontal inicial
@param   nFimH   , numerico , Coordenada horizontal final
@param   nIniV   , numerico , Coordenada vertical inicial
@param   nRegPos , numerico , Contador de registros
@param   lForce  , logico   , Força alterar cor da linha
@param   nColor  , numerico , Cor da linha

@author  Jonatas Martins / Jorge Martins
@since   28/03/2018
/*/
//=======================================================================
Static Function ColorLine( oPrinter , nIniH , nFimH , nIniV , nRegPos , lForce , nColor )
	Local aCoords := {}
	Local oBrush  := Nil
	Local cPixel  := ""
	
	Default nRegPos	:= 1
	Default lForce	:= .F.
	Default nColor 	:= RGB( 220 , 220 , 220 )
	
	//-----------------------------
	// Avalia se a linha é impar
	//-----------------------------
	If Mod( nRegPos , 2 ) == 0 .Or. lForce
		oBrush  :=  TBrush():New( Nil , nColor )
		aCoords := { nIniV - 8 , nIniH , nIniV + 2 , nFimH }
		cPixel  := "-2"
		oPrinter:FillRect( aCoords , oBrush , cPixel )
	EndIf
Return Nil

//=======================================================================
/*/{Protheus.doc} GetHistLanc
Pega histórico do lançamento

@param  nTpLanc   , numerico  , Tipo do lançamento 1=Saldo Anterior; 2=Histórico Atual 
@param  nRecno    , numerico  , Recno do registro

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function GetHistLanc( nTpLanc , nRecno )
	Local aArea      := GetArea()
	Local aAreaOHB   := OHB->( GetArea() )
	Local cHistorico := ""
	Local nLength    := 50
	
	If nTpLanc == "1"
		cHistorico := STR0019 //"Saldo Anterior"
	Else
		OHB->( DbGoTo( nRecno ) )

		cHistorico := OHB->OHB_HISTOR

		If Len(cHistorico) > nLength
			cHistorico := SubStr( OHB->OHB_HISTOR , 1 , nLength ) + "..."
		EndIf
	EndIf 
	
	RestArea( aAreaOHB )
	RestArea( aArea )
Return ( cHistorico )

//=======================================================================
/*/{Protheus.doc} IsBrokenRep
Avalia quebra de relatório.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH      , numerico   , Coordenada horizontal final
@param  nIniV      , numerico   , Coordenada vertical inicial
@param  nRegPos    , numerico   , Contador de registros
@param  cNatureza  , caractere  , Natureza
@param  cCodEscrit , caractere  , Código do Escritório
@param  cEscrit    , caractere  , Nome do Escritório
@param  cCodCCusto , caractere  , Código do Centro de Custo
@param  cCCusto    , caractere  , Descrição do Centro de Custo

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function IsBrokenRep( oPrinter , nIniH , nFimH , nIniV , nRegPos , cNatureza , cCodEscrit , cEscrit , cCodCCusto , cCCusto )	
	Local cNovaNatur  := AllTrim( (cAlsTmp)->NATUREZA     )
	Local cNovoEscrit := AllTrim( (cAlsTmp)->ESCRITORIO   )
	Local cNovoCCusto := AllTrim( (cAlsTmp)->CENTRO_CUSTO )

	//-----------------------------------------
	// Avalia quebra de página (Nova natureza)
	//-----------------------------------------
	If !Empty(cNovaNatur) .And. (cNatureza != cNovaNatur)
	
		// Imprime os totalizadores e quebra página para impressão da nova natureza
		IsNewNat( @oPrinter , nIniH , nFimH , @nIniV , nRegPos , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza)

	//-------------------------------------------------------------
	// Avalia quebra de sessão (Novo Escritório / Centro de Custo)
	//-------------------------------------------------------------
	ElseIf !Empty(cNovoEscrit) .And. !Empty(cNovoCCusto) .And. (cCodEscrit != cNovoEscrit .Or. cCodCCusto != cNovoCCusto)
		//------------------
		// Imprime subtotal
		//------------------
		PrintSubTot( @oPrinter , nIniH , nFimH , @nIniV , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza )
		nRegPos    := 1 // Zera contador de registros
		nSubTotEsc := 0 // Zera subtotal por escritório
		nIniV      += ( 2 * nSalto )
		//---------------------------------------------------------------------
		// Avalia se existem mais registros a ser impressos e imprime colunas
		//---------------------------------------------------------------------
		If (cAlsTmp)->( ! Eof() )
			PrintTitCol( @oPrinter , nIniH , nFimH , @nIniV )
		EndIf
	Else
		nRegPos ++      // Incrementa contador de registros
	EndIf
	
Return Nil

//=======================================================================
/*/{Protheus.doc} FormatNum
Coloca separação decimal nos valores numéricos

@param  nValue  , numerico , Numero a ser formatado

@author Jonatas Martins / Jorge Martins
@since  28/03/2018
/*/
//=======================================================================
Static Function FormatNum( nValue )
	Local cNumber := ""
	
	Default nValue := 0
	
	cNumber := AllTrim( TransForm( nValue , PesqPict( "OHB" , "OHB_VALOR" ) ) )

Return ( cNumber )

//=======================================================================
/*/{Protheus.doc} IsNewNat
Quebra página do relatório quando existe mudança de natureza.

@param  oPrinter   , objeto     , Estrutra do relatório
@param  nIniH      , numerico   , Coordenada horizontal inicial
@param  nFimH      , numerico   , Coordenada horizontal final
@param  nIniV      , numerico   , Coordenada vertical inicial
@param  nRegPos    , numerico   , Contador de registros
@param  cCodEscrit , caractere  , Código do Escritório
@param  cEscrit    , caractere  , Nome do Escritório
@param  cCodCCusto , caractere  , Código do Centro de Custo
@param  cCCusto    , caractere  , Descrição do Centro de Custo
@param  cNatureza  , caractere  , Codigo da natureza corrente de impressão

@author Jonatas Martins / Jorge Martins
@since  31/03/2018
/*/
//=======================================================================
Static Function IsNewNat( oPrinter , nIniH , nFimH , nIniV , nRegPos , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza)

	Default nIniV   := 165
	Default nRegPos := 1

	//Imprime Subtotal da última sessão
	PrintSubTot( @oPrinter , nIniH , nFimH , @nIniV , cCodEscrit , cEscrit , cCodCCusto , cCCusto, cNatureza )

	//Imprime Total Geral
	PrintTotGer( @oPrinter , nIniH , nFimH , nIniV, cNatureza )
	
	// É necessário zerar os valores de totais, pois são totalizadores por natureza e houve mudança de natureza
	nSaldoNat  := 0 // Saldo da natureza
	nSubTotEsc := 0 // Subtotal por escritório
	nTotEnt    := 0 // Total Geral de Entrada
	nTotSaida  := 0 // Total Geral de Saida
	nRegPos    := 1 // Contador de registros

	If (cAlsTmp)->( !Eof() )
		cNatureza := Nil
	EndIf
	// Finaliza a página para troca de natureza
	EndPage( @oPrinter , nIniH , nFimH , @nIniV , nRegPos , /*nNewIniV*/, /*lImpTitCol*/, .T., cNatureza )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JP034VlDt
Valida data inicial e final

@param dDataIni , data, Data inicial do filtro
@param dDataFim , data, Data final do filtro

@return lRet, logico, T./.F. As informações são válidas ou não

@author Jonatas Martins / Jorge Martins
@since 30/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JP034VlDt(dDataIni, dDataFim)
Local lRet := .T.

If !Empty(dDataIni) .And. !Empty(dDataFim)

	If dDataIni > dDataFim
		JurMsgErro(STR0025,,STR0026) // "Data Final deve ser maior que a inicial." - "Informe uma data valida."
		lRet := .F.
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JP034VlTpC
Validação do Tipo de conta - ED_TPCOJR

@param cTpConta, caractere, Valor informado no campo

@return lRet, logico, T./.F. As informações são válidas ou não

@author Jonatas Martins / Jorge Martins
@since 30/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JP034VlTpC(cTpConta)
Local lRet := .T.

If !Empty(cTpConta)
	lRet := JVldTpCont(cTpConta)
EndIf

Return lRet