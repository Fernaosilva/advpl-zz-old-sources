/////////////////////
// º Versao º 41   //
/////////////////////

#Include "protheus.ch"
#Include "OFIOC150.ch"             

/*/{Protheus.doc} OFIOC150

	@author       Fabio
	@since        03/05/2000
	@description  Função principal que chama MBROWSE com Peças(Tabela SB1)

/*/
Function OFIOC150(cGrupo,cCodIte)
	Local   cFiltro   := ""
	Local   cGruVei   := PadR(ALLTRIM(GetNewPar("MV_GRUVEI","VEIC")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Veiculo
	Local   cGruSrv   := PadR(ALLTRIM(GetNewPar("MV_GRUSRV","SRVC")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Servico
	Private aRotina   := MenuDef()
	Private cCadastro := (STR0001)
	Default cGrupo    := ''
	Default cCodIte   := ''

	If !Empty(cGrupo) .And. !Empty(cCodIte)
		DbSelectArea("SB1")
		DbSetOrder(7)
		DbSeek( xFilial("SB1") + cGrupo + cCodIte )
		Processa( {|| FS_OC150() } )
	Else
		cFiltro := "B1_GRUPO <> '"+cGruVei+"' AND B1_GRUPO <> '"+cGruSrv+"'"
		mBrowse(06,01,22,75,"SB1",,,,,,,,,,,,,,cFiltro)
	EndIf
Return

/*/{Protheus.doc} FS_OC150

	@author       Fabio
	@since        22/03/2002
	@description  Visualizar da tela de movimentos de peça

/*/
Function FS_OC150()
	//variaveis controle de janela
	Local aObjects       := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
	Local aSizeAut       := MsAdvSize(.T.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
	Local cFiltroBtw     := '' //Filtro do between entre datas
	Local i              := 0 //used on for's
	Local nCntFor        := 0
	Local aPecas         := {} , aArmazem := {} , nCountS := 0 , xCol := {}
	Local cB9Data        := ""    
	Local cArm := ""
	Local cArmazens := ""
	Local lInicio := .t.   
	Local cSQLNNR := "SQLNNR"
	Local cArm1   := ""
	Local dB9Data        := nil
	Private lMostraSaldo := .F.
	Private cArmz        := ''
	nB1_COD              := SB1->B1_COD
	nB1_CODITE           := SB1->B1_CODITE

	// Pega o armazem e se mostra o saldo da peça
	// MV_PAR01 = Armazem
	// MV_PAR02 = Se mostra saldo 1(Sim) ou 2(Não)
	cPerg = "OFC150Prg"
	ValidPerg(cPerg)    // Na realidade diferente do nome, esse comando cria uma pergunta no sx1
	If !Pergunte(cPerg) // Faz a pergunta
		Return
	EndIf

	cArmz := IIF( ! Empty(MV_PAR01), MV_PAR01, FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )



/*	  A ALTERACAO ABAIXO EH UMA DAS ALTERACOES DO CI 002792, QUE ENTENDO TER FICADO ERRADO, POR ISSO ESTE SENDO RETIRADA, MANTENDO-SE A OUTRA, ENTRE A LINHA 341 E 352

	// Pega a data do saldo inicial do protheus e troca caso a passada no parametro seja menor
	//  com isso, removemos da tela os dados que foram importados para o protheus e não podem aparecer na tela (maqnelson)
	
	cB9Data := FM_SQL(;
		"SELECT MAX(B9_DATA) " +;
		"  FROM " + RetSQLName("SB9") + " SB9 " + ;
		" WHERE B9_FILIAL = '" + xFilial('SB9') + "' AND SB9.B9_COD = '" + SB1->B1_COD + "' " +;
    "   AND B9_LOCAL = '" + cArmz + "' ")
	dB9Data := STOD(cB9Data)
	if ! Empty(dB9Data)
		If ! Empty(MV_PAR03) .AND. MV_PAR03 < dB9Data  
			MV_PAR03  := dB9Data
		EndIf
	Endif
*/


	If !Empty(DTOS(MV_PAR03)) .AND. !Empty(DTOS(MV_PAR04))
		cFiltroBtw := " BETWEEN '" + DTOS(MV_PAR03) + "' AND '" + DTOS(MV_PAR04) + "' "
	ElseIf !Empty(DTOS(MV_PAR03))
		cFiltroBtw := " > '" + DTOS(MV_PAR03-1) + "'  "
	Endif

	lMostraSaldo := ( MV_PAR02 == 1 ) // SIM

	//Entradas
	cSQLSD1 := "SqlSD1"
	cQuery  := ""
	cQuery  += "    SELECT  SD1.D1_DTDIGIT , SD1.D1_QUANT  ,  SD1.D1_TOTAL, SD1.D1_SERIE , SF1.F1_DOC   ,                "
	cQuery  += "            SD1.D1_LOCAL   , SD1.D1_TES    ,  SD1.D1_CF, SD1.D1_CUSTO    , SF1.F1_SERIE ,                "
	cQuery  += "            SF1.F1_FORNECE , SF1.F1_STATUS ,  SF4.F4_ESTOQUE             , SF1.F1_LOJA  ,                "
	cQuery  += "            (CASE WHEN SD1.D1_QUANT > 0 THEN (SD1.D1_CUSTO/SD1.D1_QUANT) ELSE 0 END) AS CUSTO_UNDD , SF1.F1_FILIAL, SF1.F1_TIPO ,  "
	cQuery  += "            (CASE WHEN SF1.D_E_L_E_T_ = '*' THEN 'Ecn' ELSE 'Ent' END) AS tm                             "
	cQuery  += "      FROM  " +RetSQLName("SD1")+ " SD1                                                                  "
	cQuery  += " LEFT JOIN  " +RetSQLName("SF4")+ " SF4 ON SF4.F4_CODIGO = SD1.D1_TES AND SF4.F4_FILIAL = '" + xFilial("SF4") + "' AND  SF4.D_E_L_E_T_ = ' ', "
	cQuery  += "            " +RetSQLName("SF1")+ " SF1                                                           "
	cQuery  += "     WHERE  SD1.D1_FILIAL = '" + xFilial("SD1") + "' AND SD1.D1_COD = '" +nB1_COD+ "'             "
	cQuery  += "       AND  SD1.D1_FORNECE  = SF1.F1_FORNECE         AND SF1.F1_LOJA = SD1.D1_LOJA                "
	cQuery  += "       AND  SD1.D1_SERIE  = SF1.F1_SERIE             AND SF1.F1_DOC = SD1.D1_DOC                  "
	cQuery  += "       AND  SF1.F1_FILIAL = '" + xFilial("SF1") + "'                                              "
	cQuery  += "       AND  SD1.D_E_L_E_T_ = ' '                                                                  "
	cQuery  += "       AND  SF1.D_E_L_E_T_ = ' '                                                                  "
	//cQuery  += "       AND  SD1.D1_QUANT   > 0                                                                    "
	If !Empty(MV_PAR01)
		cQuery += "      AND  SD1.D1_LOCAL = '"+MV_PAR01+"' "
	Endif
	If !Empty(cFiltroBtw)
		cQuery += "      AND SD1.D1_DTDIGIT " + cFiltroBtw
	EndIf
	dbUseArea( .T., "TOPCONN", TcGenQry(,, cQuery ), cSQLSD1 , .F., .T. )

	(cSQLSD1)->(DbGoTop())         // Posiciona o cursor no início da área de trabalho ativa
	While !EOF()                   // Enquanto o cursor da área de trabalho ativa não indicar fim de arquivo
		nValComFrete := (cSQLSD1)->D1_TOTAL //+ FS_GtTotalEnt( (cSQLSD1)->F1_DOC, (cSQLSD1)->F1_SERIE, (cSQLSD1)->F1_FORNECE, (cSQLSD1)->F1_LOJA )
		Aadd( aPecas , {                                                                                                              ;
			"0"                   , STOD((cSQLSD1)->D1_DTDIGIT), 0                                   , (cSQLSD1)->tm           , (cSQLSD1)->F1_DOC   , ;
			(cSQLSD1)->D1_QUANT   , 0                          , nValComFrete                        , Space(1)                , Space(1)            , ;
			(cSQLSD1)->CUSTO_UNDD , (cSQLSD1)->D1_CUSTO        , (cSQLSD1)->D1_LOCAL                 , Space(1)                , (cSQLSD1)->D1_TES   , ;
			(cSQLSD1)->D1_CF      , Space(1)                   , (cSQLSD1)->D1_CUSTO                 , Space(1)                , Space(1)            , ;
			"  -  "               , (cSQLSD1)->F4_ESTOQUE      , (cSQLSD1)->F1_STATUS                , (cSQLSD1)->F1_DOC       , (cSQLSD1)->F1_SERIE , ;
			(cSQLSD1)->F1_FORNECE , (cSQLSD1)->F1_LOJA         , (cSQLSD1)->F1_FILIAL                , (cSQLSD1)->F1_TIPO })
		DbSkip()
	End
	(cSQLSD1)->(dbCloseArea())

	// Requisicoes
	cSQLVO3 := "SqlVO3"
	cQuery  := ""
	cQuery  += " SELECT VO2.VO2_DATREQ , VO2.VO2_HORREQ , VO2.VO2_NUMOSV , VO2.VO2_DATREQ ,                                               "
	cQuery  += "        VO3.VO3_QTDREQ , VO3.VO3_TIPTEM , VO3.VO3_NOSNUM , VO3.VO3_NUMDOC , VO3.VO3_QTDREQ * VO3.VO3_VALPEC AS TOTAL,     "
	cQuery  += "        VO3.VO3_NOSNUM , VO3.VO3_NUMDOC , VO3.VO3_SERNFI     , VOI.VOI_CODALM , VOI.VOI_LOCALI ,                          "
	cQuery  += "        (SELECT count(*) FROM " +RetSQLName("VEC")+ " VEC WHERE VEC_FILIAL = '" +xFilial('VEC')+ "' AND VEC_CODITE = '" +SB1->B1_CODITE+ "' AND VO3.VO3_GRUITE = '" +SB1->B1_GRUPO   + "' AND "
	cQuery  += "         VEC.VEC_NUMNFI = VO3.VO3_NUMNFI AND VEC.VEC_SERNFI = VO3.VO3_SERNFI AND VO3.VO3_NUMNFI <> ' ' ) AS tem_nota,     "
	cQuery  += "        (CASE WHEN VO2.VO2_DEVOLU = '0' THEN 'Dev' ELSE 'Req' end) AS TM                                                  "
	cQuery  += "   FROM " +RetSQLName("VO3")+ " VO3, " +RetSQLName("VO2")+ " VO2,                                                         "
	cQuery  += "        " +RetSQLName("VOI")+ " VOI                                                                                       "
	cQuery  += "  WHERE VO3.VO3_FILIAL = '" +xFilial("VO3")  + "' AND  VO3.VO3_TIPTEM = VOI.VOI_TIPTEM                                    "
	cQuery  += "    AND VO3.VO3_GRUITE = '" +SB1->B1_GRUPO   + "'                                                                         "
	cQuery  += "    AND VO3.VO3_CODITE = '" +nB1_CODITE      + "' AND  VO3.D_E_L_E_T_ = ' '                                               "
	cQuery  += "    AND VO2.VO2_FILIAL = '" +xFilial("VO2")  + "' AND  VOI.D_E_L_E_T_ = ' '                                               "
	cQuery  += "    AND VOI.VOI_FILIAL = '" +xFilial("VOI")  + "' AND  VO2.D_E_L_E_T_ = ' '                                               "
	If !Empty(MV_PAR01)
		cQuery += "   AND VOI.VOI_CODALM = '" +MV_PAR01+ "' "
	Endif
	If !Empty(cFiltroBtw)
		cQuery += "      AND VO2.VO2_DATREQ " + cFiltroBtw
	EndIf
	cQuery  += "    AND VO2.VO2_NOSNUM = VO3.VO3_NOSNUM "
	dbUseArea( .T., "TOPCONN", TcGenQry(,, cQuery ), cSQLVO3 , .F., .T. )

	(cSQLVO3)->(DbGoTop()) // Posiciona o cursor no início da área de trabalho ativa
	While !EOF()           // Enquanto o cursor da área de trabalho ativa não indicar fim de arquivo
		cFDate := Transform(STOD((cSQLVO3)->VO2_DATREQ), '@D') + ' - ' + (cSQLVO3)->VO3_NOSNUM
		Aadd( aPecas , {                                                                                                               ;
			"1"                   , STOD((cSQLVO3)->VO2_DATREQ), (cSQLVO3)->VO2_HORREQ , (cSQLVO3)->TM         , (cSQLVO3)->VO3_NUMDOC , ;
			(cSQLVO3)->VO3_QTDREQ , Space(0)                   , (cSQLVO3)->TOTAL      , (cSQLVO3)->VO2_NUMOSV , (cSQLVO3)->VO3_TIPTEM , ;
			Space(0)              , Space(0)                   , (cSQLVO3)->VOI_CODALM , (cSQLVO3)->VOI_LOCALI , Space(0)              , ;
			Space(0)              , Space(0)                   , Space(0)              , (cSQLVO3)->VO2_NUMOSV , Space(03)             , ;
			cFDate                , 'N'                        , '  -  '               } )
		DbSkip()
	End
	(cSQLVO3)->(dbCloseArea())

	// Movimentacoes
	cSQLSD3 := "SqlSD3"
	cQuery  := ""
	cQuery  += "   SELECT  SD3.D3_EMISSAO, SD3.D3_CF,    SD3.D3_DOC,     SD3.D3_QUANT,                       "
	cQuery  += "           SD3.D3_CUSTO1,  SD3.D3_LOCAL, SD3.D3_LOCALIZ, SD3.D3_TM   ,                       "
	cQuery  += "           (select count(*) from "+RetSQLName("VO3")+" VO3 WHERE VO3.VO3_NUMDOC = SD3.D3_DOC "
	cQuery  += "      AND  VO3.VO3_CODITE = '"+ SB1->B1_CODITE +"' AND VO3.VO3_GRUITE = '"+SB1->B1_GRUPO+"'  "
	cQuery  += "      AND  VO3.D_E_L_E_T_ = ' ' AND VO3.VO3_FILIAL = '"+xFilial("VO3")+"') as nro_vo3s       "
	cQuery  += "     FROM  " +RetSQLName("SD3")+ " SD3                                                       "
	cQuery  += "    WHERE  SD3.D3_FILIAL  = '" + xFilial("SD3") + "'                                         "
	cQuery  += "      AND  SD3.D3_COD     = '" + nB1_COD        + "'                                         "
	If !Empty(MV_PAR01)
		cQuery += "     AND  SD3.D3_LOCAL   = '" +MV_PAR01+ "'                                                 "
	Endif
	cQuery  += "      AND  SD3.D_E_L_E_T_ = ' '                                                              "
	cQuery  += "      AND  SD3.D3_QUANT   > 0                                                                "
	If !Empty(cFiltroBtw)
		cQuery += "      AND SD3.D3_EMISSAO " + cFiltroBtw
	EndIf
	dbUseArea( .T., "TOPCONN", TcGenQry(,, cQuery ), cSQLSD3 , .F., .T. )

	(cSQLSD3)->(DbGoTop())
	Do While !EOF()
		
			nValTotal := (cSQLSD3)->D3_CUSTO1 / (cSQLSD3)->D3_QUANT
			cFDoc     := (cSQLSD3)->D3_DOC + (cSQLSD3)->D3_CF
			Aadd( aPecas , {                                                                                                               ;
				"1"                   , STOD((cSQLSD3)->D3_EMISSAO), 0                     , (cSQLSD3)->D3_CF      , (cSQLSD3)->D3_DOC     , ;
				(cSQLSD3)->D3_QUANT   , 0                          , 0                     , Space(08)             , Space(04)             , ;
				nValTotal             , (cSQLSD3)->D3_CUSTO1       , (cSQLSD3)->D3_LOCAL   , (cSQLSD3)->D3_LOCALIZ , Space(03)             , ;
				Space(05)             , Space(0)                   , (cSQLSD3)->D3_CUSTO1  , cFDoc                 , (cSQLSD3)->D3_TM      , ;
				"  -  "               , '  -  '                    , '  -  '             })
			
			If Upper(Substr((cSQLSD3)->D3_CF,1,2)) == "DE"
				aPecas[Len(aPecas),4] := "AC+"
			ElseIf Upper(Substr((cSQLSD3)->D3_CF,1,2)) == "RE"
				aPecas[Len(aPecas),4] := "AC-"
			EndIf
			
			If Upper(left((cSQLSD3)->D3_DOC,6)) == "INVENT"
				
				If Upper(Substr((cSQLSD3)->D3_CF,1,2)) == "DE"
					aPecas[Len(aPecas),4] := "AJ+"
				ElseIf Upper(Substr((cSQLSD3)->D3_CF,1,2)) == "RE"
					aPecas[Len(aPecas),4] := "AJ-"
				EndIf
				
			EndIf

		DbSkip()
	EndDo
	(cSQLSD3)->(dbCloseArea())

	// Saidas
	cSQLSD2 := "SqlSD2"
	cQuery  := ""
	cQuery  += "     SELECT DISTINCT SD2.R_E_C_N_O_, VEC.VEC_BALOFI, VEC.VEC_NUMOSV, VEC.VEC_TIPTEM, SD2.D2_DOC, SF2.F2_DOC, D2_SERIE, SF4.F4_ESTOQUE,                                           "
	cQuery  += "            SD2.D2_CUSTO1, SD2.D2_LOCAL, SD2.D2_LOCALIZ, SD2.D2_TES, SD2.D2_CF, SD2.D2_CUSTO1, SD2.D2_EMISSAO, VEC.VEC_NUMORC,                              "
	cQuery  += "            SD2.D2_QUANT, SD2.D2_TOTAL, (CASE WHEN SD2.D_E_L_E_T_ = '*' THEN 'Can' ELSE 'Sai' END) AS tm                                                "
	cQuery  += "       FROM " +RetSQLName("SD2")+ " SD2                                                                                                                 "
	cQuery  += " LEFT  JOIN " +RetSQLName("VEC")+ " VEC ON VEC.VEC_NUMNFI = SD2.D2_DOC AND VEC.VEC_SERNFI = SD2.D2_SERIE AND VEC.VEC_ITENFI = SD2.D2_ITEM AND VEC.VEC_FILIAL = '" +xFilial('VEC')+ "' "
	cQuery  += "        AND VEC.D_E_L_E_T_ = ' '    AND VEC.VEC_CODITE       = '"   +SB1->B1_CODITE + "'                                                                "
	cQuery  += "       JOIN " +RetSQLName("SF2")+ " SF2 ON SF2.F2_DOC     = SD2.D2_DOC    AND SF2.F2_SERIE   = SD2.D2_SERIE AND SF2.F2_FILIAL  = '" +xFilial('SF2')+ "' "
	cQuery  += " LEFT  JOIN " +RetSQLName("SF4")+ " SF4 ON SD2.D2_TES     = SF4.F4_CODIGO AND SF4.D_E_L_E_T_ = ' '          AND SF4.F4_FILIAL  = '" +xFilial('SF4')+ "' "	
//	cQuery  += " LEFT  JOIN " +RetSQLName("VS1")+ " VS1 ON VS1.VS1_NUMNFI     = SD2.D2_DOC    AND VS1.D_E_L_E_T_ = ' '          AND VS1.VS1_FILIAL = '" +xFilial('VS1')+ "' "
//	cQuery  += "        AND VS1.VS1_SERNFI = SD2.D2_SERIE "
	cQuery  += "      WHERE SD2.D2_COD     = '"   +SB1->B1_COD   + "'                                                                                                   "
	cQuery  += "        AND SD2.D2_FILIAL  = '"   +xFilial("SD2")+ "'                                                                                                   "
	cQuery  += "        AND SD2.D2_QUANT > 0  AND SD2.D2_TIPO NOT IN ('C', 'I', 'P')                                                                                    "
	cQuery  += "        AND SD2.D_E_L_E_T_ = ' ' "
	cQuery  += "        AND SF2.D_E_L_E_T_ = ' ' "
	If !Empty(MV_PAR01)
		cQuery += "       AND SD2.D2_LOCAL  = '" +MV_PAR01+ "' "
	Endif
	If !Empty(cFiltroBtw)
		cQuery += "      AND SD2.D2_EMISSAO " + cFiltroBtw
	EndIf
	dbUseArea( .T., "TOPCONN", TcGenQry(,, cQuery ), cSQLSD2 , .F., .T. )
	(cSQLSD2)->(DbGoTop())
	Do While !EOF()
			nValTotal := (cSQLSD2)->D2_CUSTO1 / (cSQLSD2)->D2_QUANT
			cFDoc     := (cSQLSD2)->D2_DOC + (cSQLSD2)->D2_CF
			cOrdOrc := (cSQLSD2)->VEC_NUMOSV
			if Empty(cOrdOrc)
				cOrdOrc := (cSQLSD2)->VEC_NUMORC
			endif
			Aadd( aPecas , {                                                                                                                    ;
				"2"                        , STOD((cSQLSD2)->D2_EMISSAO), 0                     , (cSQLSD2)->tm         , (cSQLSD2)->F2_DOC     , ;
				(cSQLSD2)->D2_QUANT        , 0                          , (cSQLSD2)->D2_TOTAL   ,  cOrdOrc              , (cSQLSD2)->VEC_TIPTEM , ;
				nValTotal                  , (cSQLSD2)->D2_CUSTO1       , (cSQLSD2)->D2_LOCAL   , (cSQLSD2)->D2_LOCALIZ , (cSQLSD2)->D2_TES     , ;
				(cSQLSD2)->D2_CF           , Space(0)                   , (cSQLSD2)->D2_CUSTO1  , cFDoc                 , Space(0)              , ;
				STOD((cSQLSD2)->D2_EMISSAO), (cSQLSD2)->F4_ESTOQUE      , '  -  '               , (cSQLSD2)->D2_SERIE   , (cSQLSD2)->D2_DOC } )
				//Unico array que é maior pois contem serie e doc do d2 para mostrar tela de detalhes da nota

			If     (cSQLSD2)->VEC_BALOFI=="B" .AND. (cSQLSD2)->tm != 'Can' // != 'Can' é para o caso tenha sido deletado vai ficar como Can mesmo de cancelado
				aPecas[Len(aPecas),4] := "NFB"
			ElseIf (cSQLSD2)->VEC_BALOFI=="O" .AND. (cSQLSD2)->tm != 'Can'
				aPecas[Len(aPecas),4] := "NFO"
			EndIf

		DbSkip()
	EndDo
	(cSQLSD2)->(dbCloseArea())

	// Armazens

    cArm := mv_par05
    cArmazens := "("
    For i := 1 to Len(mv_par05)
        nPos := at("/",cArm)
        cArm1 := substr(cArm,1,nPos-1)
        cArm  := substr(cArm,nPos+1,Len(cArm))    
        if !Empty(substr(cArm1,1,2))
            if !lInicio
	            cArmazens += ","
        	Endif    
            cArmazens += "'"+cArm1+"'"
        Else
    		Exit
        Endif   
        if lInicio
			lInicio := .f.   	     
        Endif

    Next
    cArmazens += ")"

//	cSQLSBE := "SqlArmzs"
//	cQuery  := ""
//	cQuery  += "	SELECT SBE.BE_LOCAL, SBE.BE_LOCALIZ, SBE.BE_LOCALIZ, SBE.BE_LOCAL,                                "
//	cQuery  += "	       SBE.BE_LOCAL, SBE.BE_LOCALIZ, SBE.BE_LOCALIZ, SBE.BE_LOCAL                                 "
//	cQuery  += "	  FROM "+ RetSQLName('SBE') +" SBE                                                                "
//	cQuery  += "	 WHERE SBE.BE_FILIAL = '"+ xFilial("SBE") +"' "     
//	if !lInicio
//		cQuery  += "AND SBE.BE_LOCAL NOT IN "+cArmazens
//	Endif	
//	cQuery  += "     AND SBE.D_E_L_E_T_ = ' '                                                                       "
//	dbUseArea( .T., "TOPCONN", TcGenQry(,, cQuery ), cSQLSBE , .F., .T. )

	cQuery  := "SELECT NNR.NNR_CODIGO, NNR.NNR_DESCRI "
	cQuery  += "FROM "+ RetSQLName('NNR') +" NNR "
	cQuery  += "WHERE NNR.NNR_FILIAL = '"+ xFilial("NNR") +"' "     
	if !lInicio
		cQuery  += "AND NNR.NNR_CODIGO NOT IN "+cArmazens
	Endif	
	cQuery  += "     AND NNR.D_E_L_E_T_ = ' ' ORDER BY NNR.NNR_CODIGO"                                                                       "
	dbUseArea( .T., "TOPCONN", TcGenQry(,, cQuery ), cSQLNNR , .F., .T. )
	
	(cSQLNNR)->(DbGoTop())
	Do While !EOF()

		If Len(aArmazem) == 0 .Or. !Empty(aArmazem[Len(aArmazem),5])
			Aadd( aArmazem , { Space(2) , Space(15) , 0 , Space(2) , Space(15) ,  0 } )
		EndIf
		
		DbSelectArea("SB2")
		DbSetOrder(1)
		DbSeek(xFilial("SB2")+nB1_COD+(cSQLNNR)->NNR_CODIGO)
		If Empty(aArmazem[Len(aArmazem),1])
			aArmazem[Len(aArmazem),1] := (cSQLNNR)->NNR_CODIGO
			aArmazem[Len(aArmazem),2] := (cSQLNNR)->NNR_DESCRI
			aArmazem[Len(aArmazem),3] := SaldoSB2() //CalcEst(nB1_COD, (cSQLNNR)->NNR_CODIGO, dDataBase+1)[1]
		Else
			aArmazem[Len(aArmazem),4] := (cSQLNNR)->NNR_CODIGO
			aArmazem[Len(aArmazem),5] := (cSQLNNR)->NNR_DESCRI
			aArmazem[Len(aArmazem),6] := SaldoSB2() //CalcEst(nB1_COD, (cSQLNNR)->NNR_CODIGO, dDataBase+1)[1]
		EndIf
      
      DbSelectArea(cSQLNNR)
		(cSQLNNR)->(DbSkip())
	EndDo
	(cSQLNNR)->(dbCloseArea())


	// Se tem a data vamos pegar o saldo por calcest
	If !Empty(DTOS(MV_PAR03))
		cSaldoIni := CalcEst(nB1_COD, cArmz, MV_PAR03)[1]
		Aadd( aPecas , { Space(1) , MV_PAR03 , 0 , Space(3) , STR0004 , , cSaldoIni, 0 , Space(8) , Space(4) , 0 , 0 , cArmz , Space(15) , Space(3) , Space(5) , "" , 0 , Space(09) , Space(03) , "  -  "+space(9) , '  -  ', '  -  '} )
	Else
		// senão teremos que buscar no B9
		If SB9->( DbSeek( xFilial("SB9") + SB1->B1_COD + cArmz ) )
			Aadd( aPecas , { Space(1) , SB9->B9_DATA , 0 , Space(3) , STR0004 , SB9->B9_QINI, SB9->B9_QINI, 0 , Space(8) , Space(4) , 0 , 0 , SB9->B9_LOCAL , Space(15) , Space(3) , Space(5) , "" , 0 , Space(09) , Space(03) , "  -  "+space(9) , '  -  ', '  -  '} )
		Else // adiciona saldo zerado
			Aadd( aPecas , { Space(1) , STOD('19000101'), 0 , Space(3) , STR0004 , 0, 0, 0 , Space(8) , Space(4) , 0 , 0 , cArmz , Space(15) , Space(3) , Space(5) , "" , 0 , Space(09) , Space(03) , "  -  "+space(9) , '  -  ', '  -  '} )
		EndIf
	End


	If Len(aPecas) == 0
		Aadd( aPecas , { Space(1), "  -  ", 0, Space(3), Space(9), 0, 0, 0 , Space(8) , Space(4) , 0 , 0 , Space(2) , Space(15) , Space(3) , Space(5) , "" , 0 , Space(09) , Space(03) , "  -  "+space(9) , '  -  ', '  -  '} )
	EndIf

	If Len(aArmazem) == 0
		Aadd( aArmazem , { Space(2), Space(15), 0, Space(2), Space(15), 0 } )
	EndIf

	aSort(aPecas,,,{|x,y| Dtos(x[2])+x[1]+x[5]+Str(x[3],4) > Dtos(y[2])+y[1]+y[5]+Str(y[3],4) })

	// Saldo por mov.
	// 4 -> TM (tipo de mov.)
	// 6 -> QTD Movimentada
	// 22 -> Mov. Estoque? == 'Sim' = .T.
	// 13 -> Armazem
	If lMostraSaldo
		For nCountS := Len(aPecas) to 1 step -1  // começa no 2 porque o 1 tem a quantidade inicial em estoque
			cTM := aPecas[nCountS][04]
			If nCountS == Len(aPecas)
				nQtdAnt := aPecas[nCountS, 07]
				Loop
			EndIf
			
			If aPecas[nCountS][13] == cArmz
				If     cTM == "AC+" .OR. cTM == "AJ+"
					nQtdAnt := nQtdAnt + aPecas[nCountS][06]
				ElseIf cTM == "AC-" .OR. cTM == "AJ-"
					nQtdAnt := nQtdAnt - aPecas[nCountS][06]
				//ElseIf cTM == "Req"                           // Requisicoes não movimentam estoque, são informativas, deixei comentado para conhecimento futuro
				//	nQtdAnt := nQtdAnt - aPecas[nCountS][06]    // Requisicoes não movimentam estoque, são informativas, deixei comentado para conhecimento futuro
				ElseIf aPecas[nCountS][22] == 'S' .AND. cTM == "Dev"
					nQtdAnt := nQtdAnt + aPecas[nCountS][06]
				ElseIf aPecas[nCountS][22] == 'S' .AND. cTM == "Ent"
					nQtdAnt := nQtdAnt + aPecas[nCountS][06]
				ElseIf aPecas[nCountS][22] == 'S' .AND. (cTm == "NFB" .OR. cTM == "NFO" .OR. cTm == "Sai")
					nQtdAnt := nQtdAnt - aPecas[nCountS][06]
				EndIf
			EndIf

			//If Empty(aPecas[nCountS, 07]) // Isto impede a sobrescrita caso já exista valor no saldo,usado para debug das movs.
				aPecas[nCountS, 07] := nQtdAnt
			//EndIf
		Next
	EndIf

	// Configura os tamanhos dos objetos
	aObjects := {}
	AAdd( aObjects, { 05, 05, .T. , .F. } )  //Cabecalho
	AAdd( aObjects, { 01, 10, .T. , .T. } )  //list box superior
	AAdd( aObjects, { 01, 80, .T. , .F. } )  //list box inferior
	AAdd( aObjects, { 01, 25, .T. , .F. } )  //list box inferior

	aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
	aPosObj := MsObjSize (aInfo, aObjects,.F.)

	DEFINE MSDIALOG oDlgPecas TITLE STR0001 From aSizeAut[7],000 to aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL

	@ 007,005 SAY STR0006 OF oDlgPecas    PIXEL COLOR CLR_BLUE
	@ 005,030 MSGET SB1->B1_GRUPO  PICTURE "@!" OF oDlgPecas PIXEL COLOR CLR_BLACK When .f.
	@ 005,060 MSGET SB1->B1_CODITE PICTURE "@!" OF oDlgPecas SIZE 090,10 PIXEL COLOR CLR_BLACK When .f.
	@ 005,160 MSGET SB1->B1_DESC   PICTURE "@!" OF oDlgPecas SIZE 110,10 PIXEL COLOR CLR_BLACK When .f.
	@ 007,290 SAY STR0033 OF oDlgPecas    PIXEL COLOR CLR_BLUE //"Armazem"
	@ 005,320 MSGET MV_PAR01  PICTURE "@!" OF oDlgPecas PIXEL COLOR CLR_BLACK When .f.

	@ 005,aPosObj[1,4]-90 BUTTON STR0041 SIZE 26,11 ACTION OFC150LEG() OF oDlgPecas PIXEL
	DEFINE SBUTTON FROM 005, aPosObj[1,4]- 60 TYPE 6  ACTION FS_IMPOC150()   ENABLE OF oDlgPecas
	DEFINE SBUTTON FROM 005, aPosObj[1,4]- 30 TYPE 1  ACTION oDlgPecas:End() ENABLE OF oDlgPecas

	@ aPosObj[2,1]+008,aPosObj[2,2] TO aPosObj[2,3],aPosObj[2,4] LABEL STR0007 OF oDlgPecas PIXEL

	@ aPosObj[2,1]+015,aPosObj[2,2]+003 LISTBOX oLbPecas;
		FIELDS HEADER  OemToAnsi();
		COLSIZES &( "30,15,20,30,30," + If( lMostraSaldo , "20," , "" ) + "30,30,10,40,40,15,30,20,15,20,40" );
		SIZE aPosObj[2,4]-6,aPosObj[2,3]-aPosObj[1,3]-20 OF oDlgPecas PIXEL

	xCol:={}
	Aadd( xCol , '' ) // 'Legenda'
	Aadd( xCol , STR0008 )
	Aadd( xCol , STR0009 )
	Aadd( xCol , STR0010 )
	Aadd( xCol , STR0011 )
	Aadd( xCol , STR0012 )
	If lMostraSaldo
		Aadd( xCol , (STR0059 + " - " + If(!Empty(MV_PAR01), MV_PAR01 , FM_PRODSBZ(SB1->B1_COD,"SB1->B1_LOCPAD") )) )
	Else
		Aadd( xCol , "" )
	EndIf
	Aadd( xCol , STR0014 )
	Aadd( xCol , STR0015 )
	Aadd( xCol , STR0034 )  //Dt baixa
	Aadd( xCol , STR0016 )
	Aadd( xCol , STR0017 )
	Aadd( xCol , STR0018 )
	Aadd( xCol , STR0019 )
	Aadd( xCol , STR0020 )
	Aadd( xCol , STR0021 )
	Aadd( xCol , STR0035 ) //TM
	Aadd( xCol , STR0022 )
	Aadd( xCol , STR0036 ) // Custo
	Aadd( xCol , STR0062 ) // Movimenta Estoque
	Aadd( xCol , STR0063 ) // Nota Classificada?
	oLbPecas:aHeaders := aClone( xCol )
	oLbPecas:bHeaderClick := {|oObj, nCol| IIf( nCol == 1, OFC150LEG(), Nil) }
	oLbPecas:bLDblClick   := {|| RowClick(oLbPecas) }

	bColConf := {|| {;
		OFC150GLeg( aPecas[oLbPecas:nAt,4] ),;
		aPecas[oLbPecas:nAt, 2],;
		Transform( aPecas[oLbPecas:nAt,3] , '@R 999:99' ) ,;
		aPecas[oLbPecas:nAt, 4] ,;
		aPecas[oLbPecas:nAt, 5] ,;
		Transform(aPecas[oLbPecas:nAt, 6] , '@E 999999.9999'),;
		If(lMostraSaldo == .T., Transform(aPecas[oLbPecas:nAt, 7] , '@E 999999.9999'), 0.0),;
		Transform( OFC150PrtVal(aPecas[oLbPecas:nAt, 8] , 0.0), '@E 99,999,999.99' ),;
		aPecas[oLbPecas:nAt, 9],;
		aPecas[oLbPecas:nAt,21],;
		aPecas[oLbPecas:nAt,10],;
		Transform( OFC150PrtVal(aPecas[oLbPecas:nAt,11], 0.0) , '@E 99,999,999.99' ),;
		Transform( OFC150PrtVal(aPecas[oLbPecas:nAt,12], 0.0) , '@E 99,999,999.99' ),;
		aPecas[oLbPecas:nAt,13],;
		aPecas[oLbPecas:nAt,14],;
		aPecas[oLbPecas:nAt,15],;
		aPecas[oLbPecas:nAt,20],;
		aPecas[oLbPecas:nAt,16],;
		Transform( OFC150PrtVal(aPecas[oLbPecas:nAt,18], 0.0) , '@E 99,999,999.99' ),;
		OC15FmtMEst(aPecas[oLbPecas:nAt, 22], '  -  '),;
		OC15FmtCNF(aPecas[oLbPecas:nAt, 23], '  -  ');
	}}

	oLbPecas:SetArray(aPecas)
	oLbPecas:bLine := bColConf

	//@ 125,001 TO 172,357 LABEL STR0023 OF oDlgPecas PIXEL
	@ aPosObj[3,1], aPosObj[3,2] TO aPosObj[3,3],aPosObj[3,4] LABEL STR0023 OF oDlgPecas PIXEL

	@ aPosObj[3,1]+008, aPosObj[3,2]+003  LISTBOX oLbArmazem FIELDS;
		HEADER   STR0023, STR0024, STR0026, STR0023, STR0024, STR0026;
		COLSIZES 30,50,40,30,50,35 ;
		SIZE     aPosObj[3,4]-6,aPosObj[3,3]-aPosObj[2,3]-14 OF oDlgPecas PIXEL

	oLbArmazem:SetArray(aArmazem)
	oLbArmazem:bLine := { || {  aArmazem[oLbArmazem:nAt,1] ,;
	aArmazem[oLbArmazem:nAt,2] ,;
	Transform( aArmazem[oLbArmazem:nAt,3] , "@E 999999" ) ,;
	aArmazem[oLbArmazem:nAt,4] ,;
	aArmazem[oLbArmazem:nAt,5] ,;
	Transform( aArmazem[oLbArmazem:nAt,6] , "@E 999999" ) }}

	@ aPosObj[4,1]   , aPosObj[4,2] TO aPosObj[4,3],aPosObj[4,4] LABEL 'Status' OF oDlgPecas PIXEL
	@ aPosObj[4,1]+ 8, aPosObj[4,2]+15    SAY PADR( 'Req' + ' - ' + STR0049, 26, ' ' ) OF oDlgPecas PIXEL // Requisição
	@ aPosObj[4,1]+ 8, aPosObj[4,2]+1*100 SAY PADR( 'Dev' + ' - ' + STR0050, 26, ' ' ) OF oDlgPecas PIXEL // Req. de Devolução
	@ aPosObj[4,1]+ 8, aPosObj[4,2]+2*100 SAY PADR( 'Sai' + ' - ' + STR0058, 26, ' ' ) OF oDlgPecas PIXEL // Saída
	@ aPosObj[4,1]+ 8, aPosObj[4,2]+3*100 SAY PADR( 'Can' + ' - ' + STR0055, 26, ' ' ) OF oDlgPecas PIXEL // Saída Cancelada
	@ aPosObj[4,1]+ 8, aPosObj[4,2]+4*100 SAY PADR( 'NFB' + ' - ' + STR0056, 26, ' ' ) OF oDlgPecas PIXEL // Saída Balcão
	@ aPosObj[4,1]+ 8, aPosObj[4,2]+5*100 SAY PADR( 'Ecn' + ' - ' + STR0057, 26, ' ' ) OF oDlgPecas PIXEL // Entrada Cancelada
	// quebra de linha na tela
	@ aPosObj[4,1]+16, aPosObj[4,2]+15    SAY PADR( 'AC+' + ' - ' + STR0051, 26, ' ' ) OF oDlgPecas PIXEL // Mov. Devolução
	@ aPosObj[4,1]+16, aPosObj[4,2]+1*100 SAY PADR( 'AC-' + ' - ' + STR0052, 26, ' ' ) OF oDlgPecas PIXEL // Mov. Retorno
	@ aPosObj[4,1]+16, aPosObj[4,2]+2*100 SAY PADR( 'AJ+' + ' - ' + STR0053, 26, ' ' ) OF oDlgPecas PIXEL // Mov. Devolução Inventário
	@ aPosObj[4,1]+16, aPosObj[4,2]+3*100 SAY PADR( 'AJ-' + ' - ' + STR0054, 26, ' ' ) OF oDlgPecas PIXEL // Mov. Retorno Inventário

	ACTIVATE MSDIALOG oDlgPecas CENTER
Return


/*/{Protheus.doc} FS_IMPOC150

	@author       Vinicius Gati
	@since        20/06/2002
	@description  Impressão das movimentações

/*/
Static Function FS_IMPOC150()
	Local cDesc1     := STR0037  //Impressao do Movimento do Item
	Local cDesc2     := ""
	Local cDesc3     := ""
	Local cAlias     := "VO1"
	Local nFor       :=  0

	Private nLin     := 0
	Private m_Pag    := 1
	Private aPag     := 1
	Private nIte     := 1
	Private aReturn  := { STR0038, 1,STR0039, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
	Private Tamanho  := "G"           // P/M/G
	Private Limite   := 220           // 80/132/220
	Private aOrdem   := {}           // Ordem do Relatorio
	Private cTitulo  := STR0040  //Movimento do Item
	Private cNomProg := "OFIOC150"
	Private cNomeRel := "OFIOC150"
	Private nLastKey := 0

	cNomeRel := SetPrint(cAlias,cNomeRel,,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,,Tamanho)

	If nLastKey == 27
		Return
	Endif

	SetDefault(aReturn,cAlias)

	// Movimentos
	For nFor:=1 To Len(oLbPecas:aArray)

		If nLin >= 63 .Or. nFor == 1
			cRepHead := ""
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[02], 11, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[03],  7, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[04],  5, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[05],  9, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[06],  7, ' ')
			cRepHead += PADR( Space(01)+ if(lMostraSaldo == .t.,oLbPecas:aHeaders[07],"")  , 13, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[08], 13, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[09], 10, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[10], 21, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[11],  3, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[12], 13, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[13], 13, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[14],  3, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[15],  5, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[16],  4, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[17],  4, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[18],  5, ' ')
			cRepHead += PADR( Space(01)+ oLbPecas:aHeaders[19], 13, ' ')
			
			@ FS_CABC150() , 00 PSay cRepHead
			@ FS_CABC150() , 00 PSay Replicate("_",162)
		EndIf
		
		cRow := ""
		cRow += PADL( Space(1) + Transform(oLbPecas:aArray[nFor,2] , "@D"), 11, ' ')
		cRow += PADL( Space(1) + Transform( oLbPecas:aArray[nFor,3] , '@R 999:99'),  7, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,4],  5, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,5],  9, ' ')
		cRow += PADL( Space(1) + Transform( oLbPecas:aArray[nFor,6] , '@E 999999' ),  7, ' ')
		If( lMostraSaldo == .F. )
			cRow += Space(13)
		Else
			cRow += PADL( Space(1) + Transform( OFC150PrtVal(oLbPecas:aArray[nFor,7] , 0.0) , '@E 99,999,999.99' ), 13, ' ')
		EndIf
		cRow += PADL( Space(1) + Transform( OFC150PrtVal(oLbPecas:aArray[nFor,8] , 0.0), '@E 99,999,999.99' ), 13, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,9], 10, ' ')
		cRow += PADR( Space(1) + Transform( OFC150PrtVal( oLbPecas:aArray[nFor,21], ' '), '@D') , 21, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,10], 3, ' ')
		cRow += PADL( Space(1) + Transform( OFC150PrtVal(oLbPecas:aArray[nFor,11] , 0.0), '@E 99,999,999.99' ), 13, ' ')
		cRow += PADL( Space(1) + Transform( OFC150PrtVal(oLbPecas:aArray[nFor,12] , 0.0), '@E 99,999,999.99' ), 13, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,13], 3, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,14], 5, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,15], 4, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,20], 4, ' ')
		cRow += PADL( Space(1) + oLbPecas:aArray[nFor,16], 5, ' ')
		cRow += PADL( Space(1) + Transform( OFC150PrtVal(oLbPecas:aArray[nFor,18] , 0.0) , '@E 99,999,999.99' ), 13, ' ')

		@ FS_CABC150() , 00 PSay cRow

	Next

	// Armazem
	@ FS_CABC150() , 00 PSay ""
	For nFor:=1 To Len(oLbArmazem:aArray)
		
		If nLin >= 63 .Or. nFor == 1
			@ FS_CABC150() , 00 PSay      oLbArmazem:aHeaders[01] ;
			+Space(01)+ oLbArmazem:aHeaders[02] ;
			+Space(07)+ oLbArmazem:aHeaders[03] ;
			+Space(01)+ oLbArmazem:aHeaders[04] ;
			+Space(01)+ oLbArmazem:aHeaders[05] ;
			+Space(01)+ oLbArmazem:aHeaders[06] ;
			+Space(07)+ oLbArmazem:aHeaders[07] ;
			+Space(01)+ oLbArmazem:aHeaders[08]
			@ FS_CABC150() , 00 PSay Replicate("_",95)
		EndIf
		
		@ FS_CABC150() , 00 PSay  oLbArmazem:aArray[nFor,1] ;
		+Space(06)+ oLbArmazem:aArray[nFor,2] ;
		+Space(01)+ oLbArmazem:aArray[nFor,3] ;
		+Space(02)+ Transform( oLbArmazem:aArray[nFor,4] , "@E 999999" ) ;
		+Space(01)+ oLbArmazem:aArray[nFor,5] ;
		+Space(06)+ oLbArmazem:aArray[nFor,6] ;
		+Space(01)+ oLbArmazem:aArray[nFor,7] ;
		+Space(02)+ Transform( oLbArmazem:aArray[nFor,8] , "@E 999999" )
		
	Next

	If aReturn[5] == 1
		
		OurSpool( cNomeRel )
		
	EndIf

	MS_FLUSH()

Return

/*/{Protheus.doc} MenuDef

	@author       Fabio
	@since        13/06/2001
	@description  Cabecalho

/*/
Static Function FS_CABC150()

	Private cTitulo , cabec1 , cabec2 , nomeprog , tamanho , nCaracter
	Private cbTxt,cbCont,cString,Li,wnRel

	cTitulo   := STR0040 //Movimento do Item
	cabec1    := STR0005 + Space(5) + SB1->B1_GRUPO  + Space(31) + SBM->BM_DESC
	cabec2    := STR0006 + Space(2) + SB1->B1_CODITE + Space(08) + SB1->B1_DESC
	cbTxt     := Space(10)
	cbCont    := 0
	cString   := "VO1"
	Limite    := 220
	wnRel     := "OFIOC150"
	nomeprog  := "OFIOC150"
	tamanho   := "G"
	nCaracter := 15

	If nLin == 0 .Or. nLin >= 63
		nLin := cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nCaracter) + 1
	Else
		nLin++
	EndIf

Return( nLin )

/*/{Protheus.doc} MenuDef

	@author       Fabio
	@since        13/06/2001
	@description  Menus disponíveis no programa

/*/
Static Function MenuDef()
	Local aRotina := {                                  ;
		{ STR0002, "axPesqui"                    , 0 , 1},; // Pesquisar
		{ STR0003, "Processa( {|| FS_OC150() } )", 0 , 2} ; // Visualizar
	}
Return aRotina


/*/{Protheus.doc} OFC150GLeg

	@author       Vinicius Gati
	@since        31/03/2014
	@description  Busca Legenda dependendo o status do Movimento

/*/
Function OFC150GLeg(cStatus)
	Local oPink    := LoadBitmap( GetResources() , "BR_PINK" )      // Remessa
	Local oAzul    := LoadBitmap( GetResources() , "BR_AZUL" )      // Consignado
	Local oVerm    := LoadBitmap( GetResources() , "BR_VERMELHO" )  // Pedido
	Local oAmar    := LoadBitmap( GetResources() , "BR_AMARELO" )   // Reservados
	Local oColor   := oAzul
	Local aLegMap  := {                                ;
		{{'ECn', 'Ent'}, oAzul, STR0042},  ; //Entradas 42
		{{'Dev', 'Req'}, oPink, STR0043},  ; //Requisições 43
		{{'AC+', 'AJ+'}, oAmar, STR0044},  ; //Movimentações de Entrada 44
		{{'AC-', 'AJ-'}, oAmar, STR0045},  ; //Movimentações de Saída 45
		{{'Can', 'Sai'}, oVerm, STR0046},  ; //Saídas
		{{'NFB', 'NFO'}, oVerm, STR0047}   ; //Saídas Balcão
	}
	Local i := 1
	For i := 1 to Len(aLegMap) Step +1
		nIdxFound := ASCAN( aLegMap[i][1], {|cVal| cVal == cStatus })
		If nIdxFound > 0
			oColor := aLegMap[i][2]
			// Sair do FOR pois ja encontrou o elemento procurado
		EndIf
	Next
Return oColor

/*/{Protheus.doc} OFC150PrtVal

	@author       Vinicius Gati
	@since        01/04/2014
	@description  Caso o valor passado por parametro seja Nil ou em branco imprime 
	              o valor default passado como parametro.

/*/
Function OFC150PrtVal( nValue, nDefVal )
	Default nDefVal := 0
	If(Empty(nValue))
		nValue := nDefVal
	EndIf
Return nValue


/*/{Protheus.doc} OFC150LEG

	@author       Vinicius Gati
	@since        01/04/2014
	@description  Mostra a legenda dos status dos movimentos de estoque

/*/
Static Function OFC150LEG()
	Local aLegenda := {          ;
		{'BR_PINK'     , STR0043 },; //Entradas
		{'BR_AZUL'     , STR0042 },; //Requisições
		{'BR_VERMELHO' , STR0046 },; //Movimentações de Entrada
		{'BR_VERMELHO' , STR0047 },; //Movimentações de Saída
		{'BR_AMARELO'  , STR0044 },; //Saídas
		{'BR_AMARELO'  , STR0045 } ; //Saídas Balcão
}

	BrwLegenda( STR0041, STR0041, aLegenda ) // Legenda
Return

/*/{Protheus.doc} ValidPerg

	@author       Vinicius Gati
	@since        04/04/2014
	@description  Cria uma pergunta por codigo, o grupo sera o parametro cPerg, 
								os campos são iguais aos do sx1

/*/
Static Function ValidPerg(cPerg)
	Local i,j
	_sAlias := Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))
	aRegs := {}
	
	AADD(aRegs,{cPerg,"01",STR0064,"","","mv_ch1","C", 2,0,0,"G","","mv_par01",     "","","","","",     "","","","","","","","","","","","","","","","","","","","BE2","", "","","",""})
	AADD(aRegs,{cPerg,"02",STR0065,"","","mv_ch2","C", 1,0,1,"C","","mv_par02",STR0060,"","","","",STR0061,"","","","","","","","","","","","","","","","","","",   "","", "","","",""})
	AADD(aRegs,{cPerg,"03",STR0066,"","","mv_ch3","D", 8,0,0,"G","","mv_par03",     "","","","","",     "","","","","","","","","","","","","","","","","","","",   "","","S","","",""})
	AADD(aRegs,{cPerg,"04",STR0067,"","","mv_ch4","D", 8,0,0,"G","","mv_par04",     "","","","","",     "","","","","","","","","","","","","","","","","","","",   "","","S","","",""})
	AADD(aRegs,{cPerg,"05",STR0068,"","","mv_ch5","C", 70,0,0,"G","","mv_par05",     "","","","","",     "","","","","","","","","","","","","","","","","","","",   "","","S","","!!/!!/!!/!!/!!/!!/!!/!!/",""})

	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				FieldPut(j,aRegs[i,j])
			Next
			MsUnlock()
			dbCommit()
		EndIf
	Next
	DbSelectArea(_sAlias)
Return

/*/{Protheus.doc} RowClick

	@author       Vinicius Gati
	@since        04/04/2014
	@description  Evento de click que e utilizado no listbox dos movimentos de peça
	@param        oObj, Listbox contendo os dados de movimentacoes de pecas

/*/
Static Function RowClick(oObj)
	Local cSerie  := ""
	Local cDoc    := ""
	Local cFornec := ""
	Local cLoja   := ""
	Local cFil    := ""
	Local cTipo   := ""
	Local nRow    := oObj:nAt
	Local nCol    := oObj:nColPos
	Local aRow    := oObj:aArray[nRow]

	if nCol == 5 
		dbSelectArea("SD3")
		dbSetOrder(2)
		if dbSeek(xFilial("SD3")+aRow[5]+nB1_COD)
			nReg := Recno()		     
			A260Visual("SD3",nReg,2)
		Else 
			MsgInfo(STR0069)
		Endif	
	ElseIf LEN(aRow) == 25                    // row válido pois é maior que os outros(contem informacoes de nota fiscal)
		cSerie := aRow[24]                   // D2_SERIE
		cDoc   := aRow[25]                   // D2_DOC
		If !Empty(cDoc) .AND. !Empty(cSerie) // nota fiscal existente?
			OC060_NF( Nil, Nil, cDoc, cSerie ) // chama tela de detalhes da nota
		EndIf
	ElseIf Len(aRow) == 29 // Entrada
		cSerie  := aRow[25]
		cDoc    := aRow[24]
		cFornec := aRow[26]
		cLoja   := aRow[27]
		cFil    := aRow[28]
		cTipo   := aRow[29]
		
		SF1->(DBSetOrder(1))
		SF1->(DBSeek( cFil + cDoc + cSerie + cFornec + cLoja + cTipo ))
		aCab := {}
		aAdd(aCab, {"F1_FILIAL"  ,cFil              ,Nil})
		aAdd(aCab, {"F1_DOC"     ,cSerie            ,Nil})
		aAdd(aCab, {"F1_SERIE"   ,cDoc              ,Nil})
		aAdd(aCab, {"F1_FORNECE" ,cFornec           ,Nil})
		aAdd(aCab, {"F1_LOJA"    ,cLoja             ,Nil})

		MSExecAuto({|x,y,z| MATA103(x,y,z)},aCab,,2)
	Elseif !Empty(aRow[9])
		VO1->(dbSetOrder(1))
		If VO1->(dbSeek(xFilial("VO1") + aRow[9] ))
			OC060("VO1",VO1->(Recno()),2)
		Else
			alert(STR0048)
		Endif
	Else
		alert(STR0048)
	EndIf
Return

/*/{Protheus.doc} OC15FmtMEst

	@author       Vinicius Gati
	@since        04/04/2014
	@description  Formata valor que será mostrado quando for nota e movimentar estoque no tipo de E/S
	@param        oObj,Valor do F4_ESTOQUE, Valor padrão em caso de 'em branco'

/*/
Static Function OC15FmtMEst(cValue, cDefault)
	If(cValue == "S")
		Return STR0060
	Else
		IF(cValue != cDefault)
			Return STR0061
		EndIf
	EndIf
Return cDefault

/*/{Protheus.doc} OC15FmtCNF

	@author       Vinicius Gati
	@since        04/04/2014
	@description  Formata valor que será mostrado quando for nota e a mesma estiver classificada
	@param        Value, Valor F1_STATUS, Valor que caso em branco não esta classificada

/*/
Static Function OC15FmtCNF(cValue, cDefault)
	IF(cValue != cDefault)
		IF(!Empty(cValue))
			Return STR0060
		Else
			Return STR0061
		EndIf
	EndIf
Return cDefault
