// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 19     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "ofior320.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFIOR320 ³ Autor ³ Thiago                ³ Data ³ 04/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Itens com Locacao                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR320
	Local   aArea         := GetArea()
	Private cImp          := ""
	Private aReturn       := { OemToAnsi(STR0008), 1, OemToAnsi(STR0009), 2, 2, 1, '', 1 } // 'Zebrado'###'Administracao'
	Private cTamB5_LOCALI2 := space(tamsx3('B5_LOCALI2')[1])
	Private cTamBZ_LOCALI2 := IIF( SBZ->(FieldPos("BZ_LOCALI2")) > 0 , space(tamsx3('BZ_LOCALI2')[1]), ' ')
	Private lSBZ          := ( SuperGetMV("MV_ARQPROD",.F.,"SB1") == "SBZ" )
	OFR320R3()
	RestArea( aArea )
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFR320R3  ºAutor  ³Fabio               º Data ³  09/04/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impresao do relatorio.                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFR320R3()
	Local cAlias      := "SB5"
	Local cDesc3      := ""
	Private nLin      := 1
	Private aPag      := 1
	//Variaveis padrao de relatorio
	Private cDesc1    := STR0001
	Private cCabec1   := ""
	Private cDesc2    := ""
	Private cCabec2   := ""
	Private aReturn   := { STR0002, 1,STR0003, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
	Private cPerg     := "OFR320"
	Private cTamanho  := "P"           // P/M/G
	Private Limite    := 80          // 80/132/220
	Private cTitulo   := STR0004
	Private cNomProg  := "OFIOR320"
	Private cNomeRel  := "OFIOR320"
	Private nLastKey  := 0
	Private nCaracter := 15

	set printer to &cNomeRel
	set printer on
	set device to printer

	ValidPerg()

	cNomeRel := SetPrint(cAlias,cNomeRel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.f.,,.t.,cTamanho)

	if nlastkey == 27
		return
	Endif

	PERGUNTE(cPerg,.f.)
	SetDefault(aReturn,cAlias)
	RptStatus({|lEnd| OFIR320IMP(@lEnd,cNomeRel,cAlias)},cTitulo)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OFIR320IMPºAutor  ³Thiago              º Data ³  09/04/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do relatorio.                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIR320IMP(lEnd,wNRel,cAlias,oReport,oSection1,oSection2,lReport)
	Local cAliasSB1    := "SQLSB1"
	Local cGruVei      := left(GetNewPar("MV_GRUVEI","VEI")+space(10),len(SB1->B1_GRUPO))
	Local cGruSrv      := left(GetNewPar("MV_GRUSRV","SRVC")+space(10),len(SB1->B1_GRUPO))
	Local cWhereLocal  := ""

	lSBZ     := ( SuperGetMV("MV_ARQPROD",.F.,"SB1") == "SBZ" )
	M_PAG    := 1
	nLin     := 80
	aPag     := 1
	clin     := 1

	// ITENS COM LOCALIZACAO
	if mv_par01 == 1 .or. mv_par01 == 3
		
		nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg,cTamanho,nCaracter)+1
		@ nlin, 001 pSay STR0005    //"Locacao   Grup Codigo                     Descricao"
		nLin++
		@ nLin, 001 pSay  STR0026
		nLin++

		// Vinicius Gati - 19/11/14
		If lSBZ .AND. SBZ->(FieldPos("BZ_LOCALI2")) > 0
			if !Empty(MV_PAR02) .AND. !Empty(MV_PAR03)
				cWhereLocal += " AND SBZ.BZ_LOCALI2 >= '" + AllTrim(MV_PAR02) + "' AND SBZ.BZ_LOCALI2 <= '" + AllTrim(MV_PAR03)+"' "
			ElseIf !Empty(MV_PAR03)
				cWhereLocal += " AND SBZ.BZ_LOCALI2 <= '" + AllTrim(MV_PAR03) + "'"
			ElseIf !Empty(MV_PAR02)
				cWhereLocal += " AND SBZ.BZ_LOCALI2 >= '" + AllTrim(MV_PAR02) + "'"
			Endif

			cQuery := "    SELECT SB1.B1_COD, SB1.B1_GRUPO , SB1.B1_CODITE, SB1.B1_DESC, SBZ.BZ_LOCALI2 LOCALI2, SUM(SB2.B2_QATU) QTD "
			cQuery += "      FROM  "+RetSqlName('SBZ')+" SBZ, "+RetSqlName('SB1')+" SB1, "+RetSqlName('SB2')+" SB2 "
			cQuery += "     WHERE  SB1.B1_COD = SBZ.BZ_COD AND  SBZ.BZ_COD = SB2.B2_COD "
			cQuery += "       AND  SB2.B2_COD = SB1.B1_COD "
			cQuery += "       AND  SB1.B1_GRUPO <> '" + cGruVei + "' AND SB1.B1_GRUPO <> '" + cGruSrv + "' AND SB2.B2_LOCAL <= '50' "
			cQuery += "       AND  SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
			cQuery += "       AND  SB2.B2_FILIAL = '"+xFilial('SB2')+"' "
			cQuery += "       AND  SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' "
			cQuery += "       AND  SBZ.BZ_LOCALI2 <> '"+cTamBZ_LOCALI2+"' "
			cQuery += cWhereLocal
			cQuery += "       AND  SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ = ' ' AND SBZ.D_E_L_E_T_ = ' ' "
			cQuery += "  GROUP BY  SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_CODITE, SB1.B1_DESC, SBZ.BZ_LOCALI2 "
		Else
			if !Empty(MV_PAR02) .AND. !Empty(MV_PAR03)
				cWhereLocal += " AND SB5.B5_LOCALI2 >= '" + AllTrim(MV_PAR02) + "' AND SB5.B5_LOCALI2 <= '" + AllTrim(MV_PAR03)+"' "
			ElseIf !Empty(MV_PAR03)
				cWhereLocal += " AND SB5.B5_LOCALI2 <= '" + AllTrim(MV_PAR03) + "'"
			ElseIf !Empty(MV_PAR02)
				cWhereLocal += " AND SB5.B5_LOCALI2 >= '" + AllTrim(MV_PAR02) + "'"
			Endif

			cQuery := "   SELECT SB1.B1_COD, SB1.B1_GRUPO , SB1.B1_CODITE, SB1.B1_DESC, SB5.B5_LOCALI2 LOCALI2, SUM(SB2.B2_QATU) QTD "
			cQuery += "	    FROM  "+RetSqlName('SB5')+" SB5, "+RetSqlName('SB1')+" SB1, "+RetSqlName('SB2')+" SB2 "
			cQuery += "	   WHERE  SB1.B1_COD = SB5.B5_COD AND  SB5.B5_COD = SB2.B2_COD "
			cQuery += "	     AND  SB2.B2_COD = SB1.B1_COD AND  SB2.B2_QATU > 0 "
			cQuery += "	     AND  SB1.B1_GRUPO <> '" + cGruVei + "' AND SB1.B1_GRUPO <> '" + cGruSrv + "' AND SB2.B2_LOCAL <= '50' "
			cQuery += "      AND  SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
			cQuery += "      AND  SB2.B2_FILIAL = '"+xFilial('SB2')+"' "
			cQuery += "      AND  SB5.B5_FILIAL = '"+xFilial('SB5')+"' "
			cQuery += "      AND  SB5.B5_LOCALI2 <> '"+cTamB5_LOCALI2+"' "
			cQuery += cWhereLocal
			cQuery += "	     AND  SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ = ' ' AND SB5.D_E_L_E_T_ = ' ' "
			cQuery += " GROUP BY  SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_CODITE, SB1.B1_DESC, SB5.B5_LOCALI2 "
		Endif
		
		If MV_PAR04 == 1
			cQuery += " ORDER BY 2,3 " //Ordena a coluna 2 e 3 - Grupo e Código
		ElseIf MV_PAR04 == 2
			cQuery += " ORDER BY 5 " //Ordena a coluna 5 - Endereco DMS
		EndIf
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSB1, .T., .T. )
		Do While !( cAliasSB1 )->( Eof() )
				
			@ nLin, 001 pSay substr(( cAliasSB1 )->LOCALI2,1,10)           + "  "+( cAliasSB1 )->B1_GRUPO+space(1)+( cAliasSB1 )->B1_CODITE+substr(( cAliasSB1 )->B1_DESC,1,27)+transform(( cAliasSB1 )->QTD,"@E 999,999")
			
			nLin++
			
			if nLin >= 48
				nLin := 1
				nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg, cTamanho,nCaracter)+1
				@ nlin, 001 pSay STR0005 // "Locacao   Grup Codigo                     Descricao"
				nLin++
				@ nLin, 001 pSay STR0026
				nLin++
				
			Endif
			
			DbSelectArea(cAliasSB1)
			( cAliasSB1 )->(DbSkip())
			
		Enddo
		( cAliasSB1 )->( dbCloseArea() )
	Endif

	// Autor     Thiago 
	// Data      04/02/02
	// Descrição Itens com Estoque e sem Locacao
	if mv_par01 == 2 .or. mv_par01 == 3
		Private cDesc1    := STR0006   //"Itens com Estoque e sem Locacao"
		Private cTitulo   := STR0006   //"Itens com Estoque e sem Locacao"

		// Vinicius Gati - 19/11/14
		If lSBZ .AND. SBZ->(FieldPos("BZ_LOCALI2")) > 0 // se usa BZ é feito join com BZ e o segundo select são sempre para os registros que não estão no bz nem b5
			cQuery := "    SELECT SB1.B1_COD, SB1.B1_GRUPO , SB1.B1_CODITE, SB1.B1_DESC, SUM(SB2.B2_QATU) QTD "
			cQuery += "      FROM  "+RetSqlName('SBZ')+" SBZ, "+RetSqlName('SB1')+" SB1, "+RetSqlName('SB2')+" SB2 "
			cQuery += "     WHERE  SB1.B1_COD = SBZ.BZ_COD AND  SBZ.BZ_COD = SB2.B2_COD "
			cQuery += "       AND  SB2.B2_COD = SB1.B1_COD AND  SB2.B2_QATU > 0 "
			cQuery += "       AND  SB1.B1_GRUPO <> '" + cGruVei + "' AND SB1.B1_GRUPO <> '" + cGruSrv + "' AND SB2.B2_LOCAL <= '50' "
			cQuery += "       AND  SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
			cQuery += "       AND  SB2.B2_FILIAL = '"+xFilial('SB2')+"' "
			cQuery += "       AND  SBZ.BZ_FILIAL = '"+xFilial('SBZ')+"' "
			cQuery += "       AND  SBZ.BZ_LOCALI2 = '"+cTamBZ_LOCALI2+"' "
			cQuery += "       AND  SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ = ' ' AND SBZ.D_E_L_E_T_ = ' ' "
			cQuery += "  GROUP BY  SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_CODITE, SB1.B1_DESC "
			cQuery += " UNION ALL "
			cQuery += "    SELECT  SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_CODITE, SB1.B1_DESC, SUM(B2_QATU) QTD "
			cQuery += "      FROM  "+RetSqlName('SB1')+" SB1, "+RetSqlName('SB2')+" SB2 "
			cQuery += "     WHERE  SB1.B1_COD not in (SELECT DISTINCT B5_COD FROM "+RetSqlName('SB5')+" B5 WHERE B5.D_E_L_E_T_ = ' ' AND B5.B5_FILIAL = '"+xFilial('SB5')+"' "
			cQuery += "                               UNION ALL "
			cQuery += "                               SELECT DISTINCT BZ_COD FROM "+RetSqlName('SBZ')+" BZ WHERE BZ.D_E_L_E_T_ = ' ' AND BZ.BZ_FILIAL = '"+xFilial('SBZ')+"' ) "
			cQuery += "       AND  SB2.B2_COD = SB1.B1_COD AND SB2.B2_QATU > 0 "
			cQuery += "       AND  SB1.B1_GRUPO <> '" + cGruVei + "' AND SB1.B1_GRUPO <> '" + cGruSrv + "' AND SB2.B2_LOCAL <= '50' "
			cQuery += "       AND  SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
			cQuery += "       AND  SB2.B2_FILIAL = '"+xFilial('SB2')+"' "
			cQuery += "       AND  SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ = ' ' "
			cQuery += "  GROUP BY  SB1.B1_COD, SB1.B1_GRUPO , SB1.B1_CODITE , SB1.B1_DESC "
		Else
			cQuery := "   SELECT SB1.B1_COD, SB1.B1_GRUPO , SB1.B1_CODITE, SB1.B1_DESC, SUM(SB2.B2_QATU) QTD "
			cQuery += "	    FROM  "+RetSqlName('SB5')+" SB5, "+RetSqlName('SB1')+" SB1, "+RetSqlName('SB2')+" SB2 "
			cQuery += "	   WHERE  SB1.B1_COD = SB5.B5_COD AND  SB5.B5_COD = SB2.B2_COD "
			cQuery += "	     AND  SB2.B2_COD = SB1.B1_COD AND  SB2.B2_QATU > 0 "
			cQuery += "	     AND  SB1.B1_GRUPO <> '" + cGruVei + "' AND SB1.B1_GRUPO <> '" + cGruSrv + "' AND SB2.B2_LOCAL <= '50' "
			cQuery += "      AND  SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
			cQuery += "      AND  SB2.B2_FILIAL = '"+xFilial('SB2')+"' "
			cQuery += "      AND  SB5.B5_FILIAL = '"+xFilial('SB5')+"' "
			cQuery += "      AND  SB5.B5_LOCALI2 = '"+cTamB5_LOCALI2+"' "
			cQuery += "	     AND  SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ = ' ' AND SB5.D_E_L_E_T_ = ' ' "
			cQuery += " GROUP BY  SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_CODITE, SB1.B1_DESC "
			cQuery += "UNION ALL "
			cQuery += "   SELECT  SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_CODITE, SB1.B1_DESC, SUM(B2_QATU) QTD "
			cQuery += "     FROM  "+RetSqlName('SB1')+" SB1, "+RetSqlName('SB2')+" SB2 "
			cQuery += "    WHERE  SB1.B1_COD not in (SELECT DISTINCT B5_COD FROM "+RetSqlName('SB5')+" B5 WHERE B5.D_E_L_E_T_ = ' ' and B5.B5_FILIAL = '"+xFilial('SB5')+"' ) "
			cQuery += "      AND  SB2.B2_COD = SB1.B1_COD AND SB2.B2_QATU > 0 "
			cQuery += "	     AND  SB1.B1_GRUPO <> '" + cGruVei + "' AND SB1.B1_GRUPO <> '" + cGruSrv + "' AND SB2.B2_LOCAL <= '50' "
			cQuery += "      AND  SB1.B1_FILIAL = '"+xFilial('SB1')+"' "
			cQuery += "      AND  SB2.B2_FILIAL = '"+xFilial('SB2')+"' "
			cQuery += "	     AND  SB1.D_E_L_E_T_ = ' ' AND SB2.D_E_L_E_T_ = ' ' "
			cQuery += " GROUP BY SB1.B1_COD, SB1.B1_GRUPO , SB1.B1_CODITE , SB1.B1_DESC "
		Endif

		If MV_PAR04 == 1
			cQuery += " ORDER BY 2,3 " //Ordena a coluna 2 e 3 - Grupo e Código
		EndIf
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSB1, .T., .T. )
		SetRegua(RecCount())
		Do While !( cAliasSB1 )->( Eof() )
			IncRegua()
			lNotSB5 := .T.
			
			nLin++
			if nLin >= 48
				nLin := 1
				nLin := Cabec(cTitulo,cCabec1,cCabec2,cNomProg, cTamanho,nCaracter)+1
				@ nlin, 001 pSay STR0007   //"Locacao    Grup Codigo                     Descricao                  Quantidade"
				nLin++
				@ nLin, 001 pSay STR0026
				nLin++
			Endif
			@ nLin, 001 pSay if(lNotSB5,STR0008,substr(SB5->B5_LOCALI2,1,10))+" "+( cAliasSB1 )->B1_GRUPO+space(1)+( cAliasSB1 )->B1_CODITE+substr(( cAliasSB1 )->B1_DESC,1,27)+transform(( cAliasSB1 )->QTD,"@E 999,999")

			dbSelectArea(cAliasSB1)
			( cAliasSB1 )->(dbSkip())

		Enddo
		( cAliasSB1 )->( dbCloseArea() )
	Endif

	Eject

	Set Printer to
	Set device to Screen

	MS_FLUSH()

	If aReturn[5] == 1
		
		OurSpool(cNomeRel)
		
	EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ Ricardo Farinelli  º Data ³  05/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg
	Local _sAlias := Alias()
	Local aRegs   := {}
	Local i,j

	dbSelectArea("SX1")
	dbSetOrder(1)
	cPerg := "OFR320"
	cPerg := PADR(cPerg,LEN(SX1->X1_GRUPO))

	// Endereco DE
	aAdd(aRegs,{cPerg,"02",STR0018,"","","mv_ch2","C", 50,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	// Endereco ATE
	aAdd(aRegs,{cPerg,"03",STR0019,"","","mv_ch3","C", 50,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	//Ordernar por
	aAdd(aRegs,{cPerg,"04",STR0027,"","","mv_ch4","N", 1 ,0,1,"C","","mv_par04",STR0028,STR0028,STR0028,"","",STR0029,STR0029,STR0029,"","","","","","","","","","","","","","","","","",""})
	
	For i:=1 to Len(aRegs)
		If !dbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j <= Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next

	dbSelectArea(_sAlias)
Return

