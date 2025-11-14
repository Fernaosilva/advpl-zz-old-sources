#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFATB7()       ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ SIGAFAT          ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por criar programações de entrega       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre    	 ³15/02/17³360714³Ajustado query para satisfazer condição ³±±
±±³          	 ³     	  ³      ³de pedido que foi eliminado residuo     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar³20/01/18³366903 ³Projeto O2P                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Edson Novaes	 |13/04/18|377878|A025/17 Implementação PIA Carteira de   ³±±
±±³				 |		  |		 |Pedidos								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function ALUFATB7()

LOCAL cFiltro		:= "TROK == '  ' AND C6_A_QTDPA != ZZJ_A_QTD"

PRIVATE aCampos		:= {}
PRIVATE aCpoBrw		:= {}
PRIVATE aRotina		:= {}
//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Alteração para 9, para atender nova coluna na MsNewGetDados
//             e inclusão de variáveis/função para identificar armazéns internos e externos
PRIVATE noBrowse	:= 9
PRIVATE cArmazInt	:= GetMV("CE_ARMZINT")
PRIVATE cArmazExt	:= fRetArmzExt()

PRIVATE cCadastro	:= "Planejamento de Carga"
PRIVATE cAliasSC6	:= GetNextAlias()
PRIVATE cAliasTRB	:= GetNextAlias()
PRIVATE cMarca		:= GetMark()
PRIVATE cArqTrabTRB
PRIVATE cArqTrabSC6
PRIVATE cArqTrabTMP

//Andre (MRC) 15/02/17
//	Chamado..: 360714
//	Descric..: Adicionado condição de filtro por cliente
PUBLIC	cCliDe		:= ""
PUBLIC	cCliAte		:= ""

AAdd( aRotina, {"Planejar"				, "U_fPlanDetalhe( (cAliasSC6)->C6_PRODUTO, (cAliasSC6)->C6_DESCRI, (cAliasSC6)->C6_A_DTCAR, (cAliasSC6)->C6_ENTREG, (cAliasSC6)->C6_XHRENT,(cAliasSC6)->C6_XTRANS, (cAliasSC6)->C6_A_QTDPA, (cAliasSC6)->C6_QTDVEN, (cAliasSC6)->PLANEJADO, (cAliasSC6)->RECNO )", 0, 2 } )
AAdd( aRotina, {"Firmar Planejamento"	, "U_fBrwUnitiza()", 0, 2 } )
AAdd( aRotina, {"Filtro Cliente"		, "U_fFilCliente()", 0, 2 } )

//Andre (MRC) 15/02/17
//	Chamado..: 360714
//	Descric..: Adicionado condição de filtro por cliente
U_fFilCliente()

mBrowse(08, 03, 16, 75, cAliasSC6, aCpoBrw, /*cCpo*/, /*nPar*/, /*cCorFun*/, /*nClickDef*/, /*aColors*/, /*cTopFun*/, /*cBotFun*/, /*nPar14*/, /*bInitBloc*/, /*lNoMnuFilter*/, /*lSeeAll*/, /*lChgAll*/, cFiltro /*cExprFilTop*/, /*nInterval*/, /*uPar22*/, /*uPar23*/ )

dbSelectArea( cAliasSC6 )
dbCloseArea()

//APAGANDO TABELA(S) TEMPORARIA(S)
If !Empty( cArqTrabSC6 )
	If File( cArqTrabSC6 + ".*" )
		FErase( cArqTrabSC6 + ".*" )
	Endif
Endif
If !Empty( cArqTrabTRB )
	If File( cArqTrabTRB + ".*" )
		FErase( cArqTrabTRB + ".*" )
	Endif
Endif
If !Empty( cArqTrabTMP )
	If File( cArqTrabTMP + ".*" )
		FErase( cArqTrabTMP + ".*" )
	Endif
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fMontaTabela()   ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por criar tabela temporaria contendo os ³±±
±±³          ³ os pedidos pendentes de geração de ordem de embarque       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fMontaTabela()

LOCAL cQuery	:= ""
LOCAL aStru		:= {}

cQuery	:= ""
cQuery	+= "SELECT "
cQuery	+= "	'  ' AS TROK, SC6.C6_FILIAL, SC6.C6_NUM, SC6.C6_CLI, SC6.C6_LOJA, SA1.A1_NREDUZ, SC6.C6_ITEM, SC6.C6_PRODUTO, SC6.C6_DESCRI,"
cQuery	+= "    SC6.C6_A_QTDPA, SC6.C6_QTDVEN, SC6.C6_A_DTCAR, SC6.C6_ENTREG,SC6.C6_XHRENT,SC6.C6_XTRANS, "
cQuery	+= "    ( SELECT "
cQuery	+= "          COALESCE( SUM(ZZJ_A_QTD), 0)"
cQuery	+= "      FROM " + RetSQLName("ZZJ") + " ZZJ"
cQuery	+= "      WHERE"
cQuery	+= "          ZZJ.ZZJ_A_PED  = SC6.C6_NUM"
cQuery	+= "      AND ZZJ.ZZJ_A_ITPE = SC6.C6_ITEM"
cQuery	+= "      AND ZZJ.ZZJ_A_PRPE = SC6.C6_PRODUTO"
cQuery	+= "      AND ZZJ.ZZJ_FILIAL = SC6.C6_FILIAL"
cQuery	+= "      AND ZZJ.D_E_L_E_T_ = ' '"
cQuery	+= "    ) ZZJ_A_QTD,"
cQuery	+= "    ( SELECT "
cQuery	+= "          COALESCE( SUM(ZZJ_A_QTPA), 0)"
cQuery	+= "      FROM " + RetSQLName("ZZJ") + " ZZJ"
cQuery	+= "      WHERE"
cQuery	+= "          ZZJ.ZZJ_A_PED  = SC6.C6_NUM"
cQuery	+= "      AND ZZJ.ZZJ_A_ITPE = SC6.C6_ITEM"
cQuery	+= "      AND ZZJ.ZZJ_A_PRPE = SC6.C6_PRODUTO"
cQuery	+= "      AND ZZJ.ZZJ_FILIAL = SC6.C6_FILIAL"
cQuery	+= "      AND ZZJ.D_E_L_E_T_ = ' '"
cQuery	+= "    ) PLANEJADO,"
cQuery	+= "    ( SELECT "
cQuery	+= "          SC6.C6_A_QTDPA - COALESCE( SUM(ZZJ_A_QTPA), 0)"
cQuery	+= "      FROM " + RetSQLName("ZZJ") + " ZZJ"
cQuery	+= "      WHERE"
cQuery	+= "          ZZJ.ZZJ_A_PED  = SC6.C6_NUM"
cQuery	+= "      AND ZZJ.ZZJ_A_ITPE = SC6.C6_ITEM"
cQuery	+= "      AND ZZJ.ZZJ_A_PRPE = SC6.C6_PRODUTO"
cQuery	+= "      AND ZZJ.ZZJ_FILIAL = SC6.C6_FILIAL"
cQuery	+= "      AND ZZJ.D_E_L_E_T_ = ' '"
cQuery	+= "    ) ZZJ_A_QTPA,"
cQuery	+= "    SC6.R_E_C_N_O_ RECNO "
cQuery	+= "FROM " + RetSQLName("SC5") + " SC5, " + RetSQLName("SC6") + " SC6, " + RetSQLName("SA1") + " SA1, " + RetSQLName("SB1") + " B1 "
cQuery	+= "WHERE"
cQuery	+= "        SC5.C5_FILIAL   = '" + xFilial("SC5") + "'"
cQuery	+= "    AND B1.B1_FILIAL    = '" + xFilial("SB1") + "'"
cQuery	+= "    AND SC6.C6_FILIAL   = '" + xFilial("SC6") + "'" // LUIZ CESAR
cQuery	+= "    AND SC5.C5_EMISSAO >= '" + DTOS( GetMV("CE_DTINI") ) + "'" 			//"'20161025'"		//DATA QUE INICIOU O PROJETO
cQuery	+= "    AND SC6.C6_NUM      = SC5.C5_NUM"
cQuery	+= "    AND SA1.A1_COD      = SC6.C6_CLI"
cQuery	+= "    AND SA1.A1_LOJA     = SC6.C6_LOJA"
cQuery	+= "    AND SC6.C6_QTDENT   < SC6.C6_QTDVEN"
cQuery	+= "    AND B1.B1_COD       = SC6.C6_PRODUTO"
cQuery	+= "    AND B1.B1_TIPO      = 'PA'"

//Andre (MRC) 15/02/17
//	Chamado..: 360714
//	Descric..: Adicionado condição de filtro por cliente
cQuery	+= "    AND SC6.C6_BLQ     != 'R'"

cQuery	+= "    AND SC6.C6_CLI     >= '" + cCliDe + "'"
cQuery	+= "    AND SC6.C6_CLI     <= '" + cCliAte + "'"
cQuery	+= "    AND ( SELECT"
cQuery	+= "              COALESCE( SUM(ZZJ_A_QTD), 0)"
cQuery	+= "          FROM " + RetSQLName("ZZJ") + " ZZJ"
cQuery	+= "          WHERE"
cQuery	+= "              ZZJ.ZZJ_A_PED  = SC6.C6_NUM"
cQuery	+= "          AND ZZJ.ZZJ_A_ITPE = SC6.C6_ITEM "
cQuery	+= "          AND ZZJ.ZZJ_A_PRPE = SC6.C6_PRODUTO"
cQuery	+= "          AND ZZJ.ZZJ_FILIAL = SC6.C6_FILIAL"
cQuery	+= "          AND ZZJ.D_E_L_E_T_ = ' '
cQuery	+= "        ) < SC6.C6_QTDVEN"
cQuery	+= "    AND SC5.D_E_L_E_T_  = ' ' "
cQuery	+= "    AND SC6.D_E_L_E_T_  = ' ' "
cQuery	+= "    AND SA1.D_E_L_E_T_  = ' ' "
cQuery	+= "    AND B1.D_E_L_E_T_   = ' ' "
cQuery	+= "GROUP BY"
cQuery	+= "    SC6.C6_FILIAL, SC6.C6_NUM, SC6.C6_CLI, SC6.C6_LOJA, SA1.A1_NREDUZ, SC6.C6_ITEM, SC6.C6_PRODUTO, SC6.C6_DESCRI,"
cQuery	+= "    SC6.C6_A_QTDPA, SC6.C6_QTDVEN, SC6.C6_QTDENT, SC6.C6_A_DTCAR, SC6.C6_ENTREG,SC6.C6_XHRENT,SC6.C6_XTRANS, SC6.R_E_C_N_O_ "
cQuery	+= "ORDER BY"
cQuery	+= "    SC6.C6_A_DTCAR, SC6.C6_NUM, SC6.C6_PRODUTO"				//cQuery	+= "    SC6.C6_NUM, SC6.C6_PRODUTO, SC6.C6_ITEM, SC6.C6_A_DTCAR"
cQuery	:= ChangeQuery( cQuery )

memowrite("ALUFATB7.SQL",cQuery) // luiz cesar

//CAMPOS DO MBROWSE
AAdd(aCpoBrw, {"Filial"			, "C6_FILIAL"	, "C", 02, 00, PesqPict("SC6", "C6_FILIAL")		} )
AAdd(aCpoBrw, {"Pedido"			, "C6_NUM"		, "C", 06, 00, PesqPict("SC6", "C6_NUM")		} )
AAdd(aCpoBrw, {"Cliente"		, "C6_CLI"		, "C", 06, 00, PesqPict("SC6", "C6_CLI")		} )
AAdd(aCpoBrw, {"Loja"			, "C6_LOJA"		, "C", 02, 00, PesqPict("SC6", "C6_LOJA")		} )
AAdd(aCpoBrw, {"Nome"			, "A1_NREDUZ"	, "C", 25, 00, PesqPict("SA1", "A1_NREDUZ")		} )
AAdd(aCpoBrw, {"Item"			, "C6_ITEM"		, "C", 02, 00, PesqPict("SC6", "C6_ITEM")		} )
AAdd(aCpoBrw, {"Produto"		, "C6_PRODUTO"	, "C", 15, 00, PesqPict("SC6", "C6_PRODUTO")	} )
AAdd(aCpoBrw, {"Descrição"		, "C6_DESCRI"	, "C", 20, 00, PesqPict("SC6", "C6_DESCRI")		} )
AAdd(aCpoBrw, {"Qtd Palete"		, "C6_A_QTDPA"	, "N", 05, 00, PesqPict("SC6", "C6_A_QTDPA")	} )
AAdd(aCpoBrw, {"Qtd Venda"		, "C6_QTDVEN"	, "N", 14, 04, PesqPict("SC6", "C6_QTDVEN")		} )
AAdd(aCpoBrw, {"Dt Carreg"		, "C6_A_DTCAR"	, "D", 08, 00, PesqPict("SC6", "C6_A_DTCAR")	} )
AAdd(aCpoBrw, {"Dt Entreg"		, "C6_ENTREG"	, "D", 08, 00, PesqPict("SC6", "C6_ENTREG")		} )  
AAdd(aCpoBrw, {"Hr Entreg"      , "C6_XHRENT"   , "C", 05, 00, PesqPict("SC6", "C6_XHRENT")     } )
AAdd(aCpoBrw, {"Sld a Prog."	, "ZZJ_A_QTPA"	, "N", 05, 00, PesqPict("ZZJ", "ZZJ_A_QTPA")	} )
AAdd(aCpoBrw, {"Qtd a Prog."	, "ZZJ_A_QTD"	, "N", 14, 04, PesqPict("ZZJ", "ZZJ_A_QTD")		} )
AAdd(aCpoBrw, {"RecnoSC6"		, "RECNO"		, "N", 14, 00, 									} )

AAdd(aStru, {"TROK"			, "C", 02, 00} )
AAdd(aStru, {"C6_FILIAL"	, "C", 02, 00} )
AAdd(aStru, {"C6_NUM"		, "C", 06, 00} )
AAdd(aStru, {"C6_CLI"		, "C", 06, 00} )
AAdd(aStru, {"C6_LOJA"		, "C", 02, 00} )
AAdd(aStru, {"A1_NREDUZ"	, "C", 25, 00} )
AAdd(aStru, {"C6_ITEM"		, "C", 02, 00} )
AAdd(aStru, {"C6_PRODUTO"	, "C", 15, 00} )
AAdd(aStru, {"C6_DESCRI"	, "C", 20, 00} )
AAdd(aStru, {"C6_A_QTDPA"	, "N", 05, 00} )
AAdd(aStru, {"C6_QTDVEN"	, "N", 14, 04} )
AAdd(aStru, {"C6_A_DTCAR"	, "D", 08, 00} )
AAdd(aStru, {"C6_ENTREG"	, "D", 08, 00} )
AAdd(aStru, {"C6_XHRENT"    , "C", 05, 00} )
AAdd(aStru, {"C6_XTRANS"    , "C", 06, 00} )
AAdd(aStru, {"PLANEJADO"	, "N", 05, 00} )
AAdd(aStru, {"ZZJ_A_QTPA"	, "N", 05, 00} )
AAdd(aStru, {"ZZJ_A_QTD"	, "N", 14, 04} )
AAdd(aStru, {"RECNO"		, "N", 14, 00} )

If Select( cAliasSC6 ) > 0
	dbSelectArea( cAliasSC6 )
	dbCloseArea()
Endif

cArqTrabSC6 := CriaTrab( aStru, .T.)
dbUseArea(.T., __LocalDriver, cArqTrabSC6, cAliasSC6, .T., .F.)
IndRegua( cAliasSC6, ( cArqTrabSC6 + "A" ), "TROK", , , "Indexando registros....")

dbClearIndex()

dbSetIndex( ( cArqTrabSC6 + "A" ) + OrdBagExt() )

Processa( {|| SqlToTrb( cQuery, aStru, cAliasSC6) } )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fPlanDetalhe()   ³ Autor ³ Andre (MRC)  ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por montar a janela de programação      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fPlanDetalhe( pC6_PRODUTO, pC6_DESCRI, pC6_A_DTCAR, pC6_ENTREG, pC6_XHRENT, pC6_XTRANS, pC6_A_QTDPA, pC6_QTDVEN, pPLANEJADO, pRECNO )

LOCAL nOpc			:= GD_INSERT+GD_DELETE+GD_UPDATE

PRIVATE cAliasTMP	:= GetNextAlias()
PRIVATE aCoBrowse	:= {}
PRIVATE aHoBrowse	:= {}
PRIVATE nQtd		:= pC6_A_QTDPA					//pC6_QTDVEN
PRIVATE nRECNO		:= pRECNO
PRIVATE nQtdPL		:= 0

SetPrvt("oPlanD", "oSay1", "oSAYB1_COD", "oSAYB1_DESC", "oSay2", "oSAYC6_A_DTCA", "oSay3", "oSAYC6_ENTREG", "oSay4", "oSAYC6_A_PALETE")
SetPrvt("oSay5", "oSAYC6_A_QTD", "oSay6", "oSAYSLDPROG", "oSay7", "oSAYC6_NUM", "oBrowse", "oBTNPlane", "oBTNCance","oSAYC6_XHRENT")

//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Ativa tecla F4 para exibir saldos/armazem
Set Key VK_F4 TO fSaldoF4()

//RESERVANDO REGISTRO SELECIONADO PARA PLANEJAMENTO
SC6->(dbGoTo( pRECNO ) )
IF !SC6->(DBRLock() )
	MsgInfo("Registro bloqueado por outro usuário", "A T E N Ç Ã O")
	Return
Endif

//VERIFICANDO SE JÁ FOI PLANEJADO O PEDIDO DE VENDA
dbSelectArea( cAliasTRB )
dbSetOrder( 1 )
If dbSeek( ( cAliasSC6 )->C6_NUM )
	While !EOF() .AND. ( cAliasSC6 )->C6_NUM == ( cAliasTRB )->PEDIDO .AND. ( cAliasSC6 )->C6_PRODUTO == ( cAliasTRB )->PRODUTO .AND. ( cAliasSC6 )->C6_ITEM == ( cAliasTRB )->ITEM
		nQtdPL := nQtdPL + ( cAliasTRB )->QTDPA
		dbSelectArea( cAliasTRB )
		dbSkip()
	Enddo
	If nQtdPL >= ( cAliasSC6 )->C6_A_QTDPA
		MsgInfo("Total do Pedido já planejado", "A T E N Ç Ã O")
		Return
	Else
		nQtd := nQtd - nQtdPL
	Endif
Endif

dbSelectArea("SC6")

oFontSAY		:= TFont():New( "MS Sans Serif", 0, -11, , .T., 0, , 700, .F., .F., , , , , , )

oPlanD			:= MSDialog():New( 091, 232, 571, 1000, "Planejamento de Carga - Detalhes", , , .F., , , , , , .T., , , .T. )
oSay1			:= TSay():New( 008, 012, {|| "Produto"}			, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 024, 008 )
oSAYB1_COD		:= TSay():New( 008, 044, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 120, 008 )

oSay7			:= TSay():New( 008, 200, {|| "Pedido/Item:"}	, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 035, 008 )
oSAYC6_NUM		:= TSay():New( 008, 235, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 042, 008 )

oSay2			:= TSay():New( 024, 012, {|| "Dt. Carregamento"}, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 055, 008 )
oSAYC6_A_DTCA	:= TSay():New( 024, 068, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 036, 008 )

oSay3			:= TSay():New( 024, 108, {|| "Dt. Entrega"}		, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 055, 008 )
oSAYC6_ENTREG	:= TSay():New( 024, 160, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 044, 008 )
//Luiz Cesar - 366903 - 20/01/2018 - Atualização em função do Processware O2P (Atualização da data de entrega no pedido)
oSay33			:= TSay():New( 024, 200, {|| "Hr. Entrega"}		, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 055, 008 )
oSAYC6_XHRENT	:= TSay():New( 024, 235, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 044, 008 )

oSay4			:= TSay():New( 040, 012, {|| "Qtd. Palete"}		, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 035, 008 )
oSAYC6_A_PALETE	:= TSay():New( 040, 068, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 042, 008 )


oSay5			:= TSay():New( 040, 108, {|| "Qtd. Latas"}		, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 035, 008 )
oSAYC6_A_QTD	:= TSay():New( 040, 155, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 042, 008 )

oSay6			:= TSay():New( 040, 200, {|| "Sld a Prog"}		, oPlanD, , oFontSAY, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 035, 008 )
oSAYSLDPROG		:= TSay():New( 040, 235, {|| ""}				, oPlanD, , 		, .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 042, 008 )

oSAYB1_COD:SetText( pC6_PRODUTO + " - " + AllTrim( pC6_DESCRI ) )
oSAYC6_NUM:SetText( "  " + ( cAliasSC6)->C6_NUM + " - " + ( cAliasSC6 )->C6_ITEM )
oSAYC6_A_DTCA:SetText( pC6_A_DTCAR )
oSAYC6_ENTREG:SetText( pC6_ENTREG )
//Luiz Cesar - 366903 - 20/01/2018 - Atualização em função do Processware O2P (Atualização da data de entrega no pedido)    
oSAYC6_XHRENT:SetText( pC6_XHRENT )                                                                  
//---------------------------------------------------------------------------------------------------
oSAYC6_A_PALETE:SetText( Transform( pC6_A_QTDPA, "@E 99999" ) )
oSAYC6_A_QTD:SetText( Transform( pC6_QTDVEN, "@E 999,999.9999" ) )
oSAYSLDPROG:SetText( Transform( ( pC6_A_QTDPA - pPLANEJADO - nQtdPL), "@E 99999" ) )

MHoBrowse()
MCoBrowse()

oBrowse		:= MsNewGetDados():New( 056, 012, 208, 380, nOpc, "U_fcLinhaOK()", "U_fcTudoOk()", "AllwaysTrue()",  /*aAlter*/, 01, 99, "U_fcFieldOk()", "", "U_fcDelOk()", oPlanD, aHoBrowse, aCoBrowse, /*uChange*/, /*cTela*/ )
			   //MsNewGetDados():New( /*nTop*/, /*nLeft*/, /*nBottom*/, /*nRight */, /*nStyle*/, /*cLinhaOk*/, /*cTudoOk*/, /*cIniCpos*/, /*aAlter*/, /*nFreeze*/, /*nMax*/, /*cFieldOk*/, /*cSuperDel*/, /*cDelOk*/, /*oWnd*/, /*aPartHeader*/, /*aParCols*/, /*uChange*/, /*cTela*/ )

U_fInitDados()

oBTNPlane	:= TButton():New( 216, 264, "&Planejar", oPlanD, { | | fOKPlan(), oPlanD:End() }, 037, 012, , , , .T., , "", , , , .F. )
oBTNCance	:= TButton():New( 216, 310, "&Cancelar", oPlanD, { | | fCAPlan(), oPlanD:End() }, 037, 012, , , , .T., , "", , , , .F. )

oPlanD:Activate(, , , .T. )

//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Desativa tecla F4
SET KEY VK_F4 TO

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MHoBrowse()      ³ Autor ³ Andre (MRC)  ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta aHeader da MsNewGetDados para o Alias:               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function MHoBrowse()

LOCAL aStrut := {}

AAdd( aStrut, {"ZZJ_A_PRPE"	, "C", 15, 00 } )
AAdd( aStrut, {"ZZC_A_HRIN"	, "C", 08, 00 } )
AAdd( aStrut, {"ZZJ_A_QTPA"	, "N", 05, 00 } )
AAdd( aStrut, {"ZZJ_A_QTD"	, "N", 14, 04 } )
AAdd( aStrut, {"ZZC_A_TRAN"	, "C", 06, 00 } )
AAdd( aStrut, {"ZZC_A_TRNO"	, "C", 25, 00 } )
AAdd( aStrut, {"ZZC_A_TPVE"	, "C", 03, 00 } )
AAdd( aStrut, {"ZZC_A_DTCA"	, "D", 08, 00 } )

AAdd( aHoBrowse, {"Produto"		, "ZZJ_A_PRPE"	, "@!"				, 15, 00, "", "", "C", "", "" } )
AAdd( aHoBrowse, {"Hr. Carreg"	, "ZZC_A_HRIN"	, "99:99:99"		, 08, 00, "", "", "C", "", "" } )
AAdd( aHoBrowse, {"Qtd. Palete"	, "ZZJ_A_QTPA"	, "@E 99999"		, 05, 00, "", "", "N", "", "" } )
AAdd( aHoBrowse, {"Qtd. Lata"	, "ZZJ_A_QTD"	, "@E 999,999.9999"	, 14, 04, "", "", "N", "", "" } )
AAdd( aHoBrowse, {"Transp"		, "ZZC_A_TRAN"	, "@!"				, 06, 00, "", "", "C", "", "" } )
AAdd( aHoBrowse, {"Nome"		, "ZZC_A_TRNO"	, "@!"				, 25, 00, "", "", "C", "", "" } )

//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão dos campos: ZZJ_LOCAL para preenchimento de Local de Armazenagem e
//             ZZJ_TPOE para informar se é armazém interno ou externo
AAdd( aHoBrowse, {"Armazém"		, "ZZJ_LOCAL"	, "@!"				, 02, 00, "", "", "C", "", "" } )
AAdd( aHoBrowse, {"Tipo O.E."	, "ZZJ_TPOE"	, "@!"				, 01, 00, "", "", "C", "", "" } )
AAdd( aHoBrowse, {"Tp. Veic."	, "ZZC_A_TPVE"	, "@!"				, 03, 00, "", "", "C", "", "" } )
AAdd( aHoBrowse, {"Dt. Carrega"	, "ZZC_A_DTCA"	, "99/99/99"		, 08, 00, "", "", "D", "", "" } )
//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Garanto que ao incluir novos campos em aHoBrowse, a variável Private noBrowse seja atualizada
If Len(aHoBrowse) <> noBrowse
	noBrowse := Len(aHoBrowse)
EndIf
If Select( cAliasTMP ) > 0
	dbSelectArea( cAliasTMP )
	dbCloseArea()
Endif

cArqTrabTMP := CriaTrab( aStrut, .T.)
dbUseArea(.T., __LocalDriver, cArqTrabTMP, cAliasTMP, .T., .F.)	//dbUseArea( /*lNew*/, /*cRdd*/, /*cArq*/, /*cAlias*/, /*lShare*/, /*lReadOnly*/ )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MCoBrowse()     ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta aCols da MsNewGetDados para o Alias:                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function MCoBrowse()

Local aAux := { }

AAdd( aCoBrowse, Array( noBrowse + 1 ) )
For nI := 1 TO noBrowse
   aCoBrowse[1][nI] := CriaVar( aHoBrowse[nI][2] )
Next

aCoBrowse[1][noBrowse+1] := .F.

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fOKPlan()       ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por gerar ordem de embarque             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fOKPlan()

	LOCAL nCont
	LOCAL nProxOE
	LOCAL nPosQtdPal
	LOCAL nPosQtd
	LOCAL nPosTran
	LOCAL nPosTPVE
	LOCAL nPosDTCA
	LOCAL nPosHRIN
	LOCAL nPosLocal
	LOCAL nPosTipoOE

	//LOCAL nPosDTEN

	nPosQtdPal	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTPA"	} )
	nPosQtd		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTD"	} )
	nPosTran	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRAN"	} )
	nPosTPVE	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TPVE"	} )
	nPosDTCA	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_DTCA"	} )
	nPosHRIN	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_HRIN"	} )
	//nPosDTEN	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_DTEN"	} )

	//Edson Novaes (MRC) 28/02/2018
	//	Chamado..: 377878
	//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
	//	Descric..: variáveis para identificar local e tipo de embarque
	nPosLocal	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_LOCAL"	} )
	nPosTipoOE	:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_TPOE"	} )

	//GERANDO ORDEM DE EMBARQUE
	For nCont := 1 TO LEN( oBrowse:aCols )
		//Edson Novaes (MRC) 09/03/2018
		//	Chamado..: 377878
		//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
		//	Descric..: Correção para não validar/calcular informações em linha excluída do aCols da GetDados
		If !GDDeleted(nCont,oBrowse:aHeader,oBrowse:aCols)
			If oBrowse:aCols[nCont][nPosQtd] > 0
				dbSelectArea( cAliasTRB )
				If RecLock( cAliasTRB, .T.)
					( cAliasTRB )->TROK		:= SPACE( 02 )
					( cAliasTRB )->EMPORI	:= SM0->M0_CODIGO
					( cAliasTRB )->FILORI	:= SM0->M0_CODFIL
					( cAliasTRB )->HRIN		:= oBrowse:aCols[nCont][nPosHRIN]
					( cAliasTRB )->CLIENTE	:= ( cAliasSC6 )->C6_CLI
					( cAliasTRB )->LOJA		:= ( cAliasSC6 )->C6_LOJA
					( cAliasTRB )->NOMEC	:= ( cAliasSC6 )->A1_NREDUZ        
					// Luiz Cesar - 09/12/2017
					( cAliasTRB )->TRANSP	:= if( alltrim( oBrowse:aCols[nCont][nPosTran] ) ="", ( cAliasSC6 )->C6_XTRANS ,oBrowse:aCols[nCont][nPosTran])
					( cAliasTRB )->TPVE		:= oBrowse:aCols[nCont][nPosTPVE]
					( cAliasTRB )->NOMET	:= GetAdvFVal("SA4", "A4_NREDUZ", xFilial("SA4") + oBrowse:aCols[nCont][nPosTran], 1, "" )
					( cAliasTRB )->DTCAR	:= oBrowse:aCols[nCont][nPosDTCA]
					( cAliasTRB )->ENTREG	:= ( cAliasSC6 )->C6_ENTREG
					( cAliasTRB )->PEDIDO	:= ( cAliasSC6 )->C6_NUM
					( cAliasTRB )->ITEM		:= ( cAliasSC6 )->C6_ITEM
					( cAliasTRB )->PRODUTO	:= ( cAliasSC6 )->C6_PRODUTO
					( cAliasTRB )->DESCPRO	:= ( cAliasSC6 )->C6_DESCRI
					( cAliasTRB )->QTDPA	:= oBrowse:aCols[nCont][nPosQtdPal]
					( cAliasTRB )->QTDVEN	:= ( oBrowse:aCols[nCont][nPosQtdPal] * GetAdvFVal("SB5", "B5_QPA", xFilial("SB5") + ( cAliasSC6 )->C6_PRODUTO, 1, "" ) )
					//Edson Novaes (MRC) 28/02/2018
					//	Chamado..: 377878
					//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
					//	Descric..: atualizar novos campos na tabela temporária
					( cAliasTRB )->LOCAL	:= oBrowse:aCols[nCont][nPosLocal]
					( cAliasTRB )->ZZJTPOE	:= oBrowse:aCols[nCont][nPosTipoOE]		// 'I'==Interno;'E'==Externo
					( cAliasTRB )->( MsUnLock() )
				Endif
			Endif
		Endif
	Next

	//RELOAD NA TABELA TEMPORARIA
	U_fMontaTabela()

	dbSelectArea( cAliasSC6 )
	RecLock( cAliasSC6, .F. )
	( cAliasSC6 )->TROK := "xX"
	MsUnLock()

	//DESTRAVANO REGISTRO DA TABELA SC6
	SC6->( dbGoTo( nRECNO ) )
	SC6->( DBRUnlock( nRECNO ) )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fCAPlan()       ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                 ³ Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por cancelar planejamento de carga      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fCAPlan()
	dbSelectArea( cAliasTMP )
	dbCloseArea()

	//DESTRAVANO REGISTRO DA TABELA SC6
	SC6->( dbGoTo( nRECNO ) )
	SC6->( DBRUnlock( nRECNO ) )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fInitDados()      ³ Autor ³ Andre (MRC) ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Utilizado para inicializar celula com cod. produto         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fInitDados()

LOCAL lEnd		:= .T.
LOCAL nY 		:= LEN( oBrowse:aCols )
LOCAL nPosCod
LOCAL nPosDTCA

nPosCod 					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_PRPE"	} )
nPosDTCA					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_DTCA"	} ) 
// Luiz Cesar - 366903 - 20/01/2018 - Posiciona a transportadora
nPosTRANS					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRAN"	} )
nPosTRNO					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRNO"	} )

oBrowse:aCols[nY][nPosCod]	:= ( cAliasSC6 )->C6_PRODUTO
oBrowse:aCols[nY][nPosDTCA]	:= ( cAliasSC6 )->C6_A_DTCAR
oBrowse:aCols[nY][nPosTRANS]:= ( cAliasSC6 )->C6_XTRANS
oBrowse:aCols[nY][nPosTRNO]	:= GetAdvFVal("SA4", "A4_NREDUZ", xFilial("SA4") + oBrowse:aCols[nY][nPosTrans], 1, "" )

Return( lEnd )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fcFieldOk()      ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Utilizado para validar campo e atualizar saldo             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fcFieldOk()

LOCAL lEnd		:= .T.
LOCAL nCont		:= 1
LOCAL nSoma		:= 0
LOCAL nY 		:= LEN( oBrowse:aCols )
LOCAL nPosCod
LOCAL nPosQtd
LOCAL nPosQtdPal
LOCAL nPosTrans
LOCAL nPosTPVE
LOCAL nPosDTCA
LOCAL nPosHRIN
LOCAL nPosTRNO
LOCAL cLocal		:= ""
LOCAL cTransCod		:= ""
LOCAL cTransNome	:= ""

nPosCod 					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_PRPE"	} )
nPosHRIN 					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_HRIN"	} )
nPosQtdPal					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTPA"	} )
nPosQtd						:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTD"	} )
nPosTrans					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRAN"	} )
nPosTRNO					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRNO"	} )
nPosTPVE					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TPVE"	} )
nPosDTCA					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_DTCA"	} )

oBrowse:aCols[nY][nPosCod]	:= ( cAliasSC6 )->C6_PRODUTO
oBrowse:aCols[nY][nPosQtd]	:= ( oBrowse:aCols[nY][nPosQtdPal] * GetAdvFVal("SB5", "B5_QPA", xFilial("SB5") + AllTrim( ( cAliasSC6 )->C6_PRODUTO ), 1, "" ) )
oBrowse:aCols[nY][nPosDTCA]	:= ( cAliasSC6 )->C6_A_DTCAR         
// oBrowse:aCols[nY][nPosTrans]:= ( cAliasSC6 )->C6_XTRANS   // CESAR
oBrowse:aCols[nY][nPosTRNO]	:= GetAdvFVal("SA4", "A4_NREDUZ", xFilial("SA4") + oBrowse:aCols[nY][nPosTrans], 1, "" )

//CALCULANDO O SALDO A PROGRAMAR
For nCont := 1 TO LEN( oBrowse:aCols )
	//Edson Novaes (MRC) 09/03/2018
	//	Chamado..: 377878
	//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
	//	Descric..: Verificar se linha está excluida
	If !GDDeleted(nCont,oBrowse:aHeader,oBrowse:aCols)
		If oBrowse:aCols[nCont][nPosQtdPal] > 0
			nSoma := nSoma + oBrowse:aCols[nCont][nPosQtdPal]
		Endif
		//Edson Novaes (MRC) 28/02/2018
		//	Chamado..: 377878
		//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
		//	Descric..: Inclusão de Local de Armazenagem
		If "ZZJ_LOCAL" $ ReadVar()
			cLocal 	:= GDFieldGet("ZZJ_LOCAL",nCont,.T.,oBrowse:aHeader,oBrowse:aCols)
			lEnd 	:= ExistCpo("SX5","Z1" + cLocal)
			If lEnd
				If Empty(cLocal)
					lEnd := .F.
					MsgInfo("Por favor, preencher o Armazém", "AVISO - ALUFATB7")
				ElseIf cLocal $ cArmazInt	// Armazém Interno
					GDFieldPut("ZZJ_TPOE","I",nCont,oBrowse:aHeader,oBrowse:aCols)
				ElseIf cLocal $ cArmazExt	// Armazem Externo
					GDFieldPut("ZZJ_TPOE","E",nCont,oBrowse:aHeader,oBrowse:aCols)
				Else
					lEnd := .F.
					MsgInfo("Por favor, verifique se o Armazém escolhido está definido como Armazém Interno ou Externo!", "AVISO - ALUFATB7")
				EndIf
			EndIf
		EndIf
		//Edson Novaes (MRC) 28/02/2018
		//	Chamado..: 377878
		//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
		//	Descric..: Correção do gatilho transportadora
		If "ZZC_A_TRAN" $ ReadVar()
			cTransCod	:= GDFieldGet("ZZC_A_TRAN",nCont,.T.,oBrowse:aHeader,oBrowse:aCols)
			cTransNome	:= GDFieldGet("ZZC_A_TRNO",nCont,.T.,oBrowse:aHeader,oBrowse:aCols)
			If Empty(cTransNome)
				cTransNome := Posicione("SA4", 1, xFilial("SA4") + cTransCod , "A4_NREDUZ" )
				GDFieldPut("ZZC_A_TRNO",cTransNome,nCont,oBrowse:aHeader,oBrowse:aCols)
			EndIf
		EndIf
	EndIf
Next

oSAYSLDPROG:SetText( Transform( ( nQtd - ( cAliasSC6 )->PLANEJADO - nSoma ), "@E 99999" ) )
oBrowse:Refresh()
Return( lEnd )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fcLinhaOk()      ³ Autor ³ Andre (MRC)  ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Acionado qdo definido seta para cima e pra baixo           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fcLinhaOK()

LOCAL lEnd		:= .T.
LOCAL nSoma		:= 0
LOCAL nY 		:= LEN( oBrowse:aCols )
LOCAL nCont		:= 1
LOCAL nPosQtdPal
LOCAL nPosQtd
LOCAL nPosTrans
LOCAL nPosTPVE
LOCAL nPosDTCA
LOCAL nPosTRNO

nPosHRIN		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_HRIN"	} )
nPosQtdPal		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTPA"	} )
nPosTrans		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRAN"	} )
nPosTRNO		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRNO"	} )
nPosTPVE		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TPVE"	} )
nPosDTCA		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_DTCA"	} )

oBrowse:aCols[nY][nPosTRNO]	:= GetAdvFVal("SA4", "A4_NREDUZ", xFilial("SA4") + oBrowse:aCols[nY][nPosTrans], 1, "" )

//VALIDANDO SE CAMPOS ESTÃO PREENCHIDOS
If Empty( oBrowse:aCols[nY][nPosTrans] )
	lEnd := .F.
	MsgInfo("Por favor, preencher codigo de transportadora", "AVISO - ALUFATB7")
ElseIf Substr( oBrowse:aCols[nY][nPosHRIN], 3, 1 ) != ":" .OR. Substr( oBrowse:aCols[nY][nPosHRIN], 6, 1 ) != ":" .OR. Substr( oBrowse:aCols[nY][nPosHRIN], 7, 2 ) != "00"
	lEnd := .F.
	MsgInfo("Por favor, preencher hora de carregamento", "AVISO - ALUFATB7")
ElseIf Empty( oBrowse:aCols[nY][nPosTPVE] )
	lEnd := .F.
	MsgInfo("Por favor, preencher tipo de veiculo", "AVISO - ALUFATB7")
ElseIf Empty( oBrowse:aCols[nY][nPosDTCA] )
	lEnd := .F.
	MsgInfo("Por favor, preencher data de carregamento", "AVISO - ALUFATB7")
Endif

//VALIDANDO SE QUANTIDADE PROGRAMADA É MAIOR QUE A QUANTIDADE DEFINIDA NO PEDIDO DE VENDA
//CALCULANDO O SALDO A PROGRAMAR
For nCont := 1 TO LEN( oBrowse:aCols )
	If oBrowse:aCols[nCont][nPosQtdPal] > 0
		nSoma := nSoma + oBrowse:aCols[nCont][nPosQtdPal]
	Endif
Next

oSAYSLDPROG:SetText( Transform( ( nQtd - ( cAliasSC6 )->PLANEJADO - nSoma ), "@E 99999" ) )

If ( nQtd - ( cAliasSC6 )->PLANEJADO - nSoma ) = 0
	lEnd := .F.
	MsgInfo("Quantidade Programada Total já realizada", "AVISO - ALUFATB7")
Endif

oBrowse:Refresh()

Return( lEnd )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fcTudoOk()      ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por controlar saldo a programar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fcTudoOk()

LOCAL lEnd		:= .T.

LOCAL nCont		:= 1
LOCAL nSoma		:= 0
LOCAL nY 		:= LEN( oBrowse:aCols )
LOCAL nPosTrans
LOCAL nPosTRNO
LOCAL nPosTPVE
LOCAL nPosDTCA
LOCAL nPosHRIN

nPosHRIN		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_HRIN"	} )
nPosTrans		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRAN"	} )
nPosTRNO		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TRNO"	} )
nPosTPVE		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_TPVE"	} )
nPosDTCA		:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZC_A_DTCA"	} )

//VALIDANDO SE CAMPOS ESTÃO PREENCHIDOS
If Empty( oBrowse:aCols[nY][nPosTrans] )
	lEnd := .F.
	MsgInfo("Por favor, preencher codigo de transportadora", "AVISO - ALUFATB7")
ElseIf Substr( oBrowse:aCols[nY][nPosHRIN], 3, 1 ) != ":" .OR. Substr( oBrowse:aCols[nY][nPosHRIN], 6, 1 ) != ":" .OR. Substr( oBrowse:aCols[nY][nPosHRIN], 7, 2 ) != "00"
	lEnd := .F.
	MsgInfo("Por favor, preencher hora de carregamento", "AVISO - ALUFATB7")
ElseIf Empty( oBrowse:aCols[nY][nPosTPVE] )
	lEnd := .F.
	MsgInfo("Por favor, preencher tipo de veiculo", "AVISO - ALUFATB7")
ElseIf Empty( oBrowse:aCols[nY][nPosDTCA] )
	lEnd := .F.
	MsgInfo("Por favor, preencher data de carregamento", "AVISO - ALUFATB7")
Endif

Return( lEnd )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fcDelOk()      ³ Autor ³ Andre (MRC)     ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por controlar saldo a programar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fcDelOk()

LOCAL lEnd		:= .T.
LOCAL nCont		:= 1
LOCAL nSoma		:= 0
LOCAL nY 		:= oBrowse:nAt
LOCAL nPosQtd
LOCAL nPosQtdPal

nPosQtdPal					:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTPA"	} )
nPosQtd						:= AScan( aHoBrowse, { |x| AllTrim( x[2] ) == "ZZJ_A_QTD"	} )

If oBrowse:aCols[nY][nPosQtd] > 0
	oBrowse:aCols[nY][nPosQtd]	:= 0
Else
	oBrowse:aCols[nY][nPosQtd]	:=  ( oBrowse:aCols[nY][nPosQtdPal] * GetAdvFVal("SB5", "B5_QPA", xFilial("SB5") + AllTrim( ( cAliasSC6 )->C6_PRODUTO ), 1, "" ) )
Endif

//CALCULANDO O SALDO A PROGRAMAR
For nCont := 1 TO LEN( oBrowse:aCols )
	If oBrowse:aCols[nCont][nPosQtd] > 0
		nSoma := nSoma + oBrowse:aCols[nCont][nPosQtdPal]
	Endif
Next

oSAYSLDPROG:SetText( Transform( ( nQtd - ( cAliasSC6 )->PLANEJADO - nSoma ), "@E 99999" ) )

Return( lEnd )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fTRBUnitiza      ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por criar tabela temporaria contendo os ³±±
±±³          ³ planejamentos realizados                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fTRBUnitiza()

LOCAL aArea		:= GetArea()
LOCAL aStru		:= {}

AAdd(aStru, {"TROK"		, "C", 02, 00 } )
AAdd(aStru, {"EMPORI"	, "C", 02, 00 } )
AAdd(aStru, {"FILORI"	, "C", 02, 00 } )
AAdd(aStru, {"HRIN"		, "C", 08, 00 } )
AAdd(aStru, {"CLIENTE"	, "C", 06, 00 } )
AAdd(aStru, {"LOJA"		, "C", 02, 00 } )
AAdd(aStru, {"NOMEC"	, "C", 25, 00 } )
AAdd(aStru, {"TRANSP"	, "C", 06, 00 } )
AAdd(aStru, {"NOMET"	, "C", 25, 00 } )
AAdd(aStru, {"TPVE"		, "C", 03, 00 } )
AAdd(aStru, {"DTCAR"	, "D", 08, 00 } )
AAdd(aStru, {"ENTREG"	, "D", 08, 00 } )
AAdd(aStru, {"PEDIDO"	, "C", 06, 00 } )
AAdd(aStru, {"ITEM"		, "C", 02, 00 } )
AAdd(aStru, {"PRODUTO"	, "C", 15, 00 } )
AAdd(aStru, {"DESCPRO"	, "C", 25, 00 } )
AAdd(aStru, {"QTDPA"	, "N", 05, 00 } )
AAdd(aStru, {"QTDVEN"	, "N", 14, 04 } )
//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão de novos campos
AAdd(aStru, {"LOCAL"	, "C", 02, 00 } )
AAdd(aStru, {"ZZJTPOE"	, "C", 01, 00 } )

If Select( cAliasTRB ) > 0
	dbSelectArea( cAliasTRB )
	dbCloseArea()
Endif

cArqTrabTRB := CriaTrab( aStru, .T.)
dbUseArea(.T., __LocalDriver, cArqTrabTRB, cAliasTRB, .T., .F.)
IndRegua( cAliasTRB, ( cArqTrabTRB + "A" ), "PEDIDO", , , "Indexando registros....")
IndRegua( cAliasTRB, ( cArqTrabTRB + "B" ), "PRODUTO", , , "Indexando registros....")
IndRegua( cAliasTRB, ( cArqTrabTRB + "C" ), "TROK", , , "Indexando registros....")

dbClearIndex()

dbSetIndex( ( cArqTrabTRB + "A" ) + OrdBagExt() )
dbSetIndex( ( cArqTrabTRB + "B" ) + OrdBagExt() )
dbSetIndex( ( cArqTrabTRB + "C" ) + OrdBagExt() )

RestArea( aArea )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fBrwUnitiza      ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel selecionar quais itens serão unitizados ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fBrwUnitiza()

//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão de legendas do tipo de Armazenagem
Local aCores	:= {}

PRIVATE aRotina	:= {}
PRIVATE aFields	:= {}

AAdd( aRotina, {"Não Unitizar"	, "U_fNAOUnitiza()", 0, 4 } )		//AAdd( aRotina, {"Não Unitizar"	, 'ExecBlock("fNAOUnitiza"), CloseBrowse()'	, 0, 4 } )
AAdd( aRotina, {"Unitizar"		, "U_fSIMUnitiza()", 0, 4 } )		//AAdd( aRotina, {"Unitizar"		, 'ExecBlock("fSIMUnitiza"), CloseBrowse()'	, 0, 4 } )
AAdd( aRotina, {"Legenda"		, "StaticCall(ALUFATB7,fShowLeg)" 	, 0, 4 } )

AAdd(aFields, {"TROK"		, " ", "  "					, " "	} )
AAdd(aFields, {"EMPORI"		, " ", "Empresa"			, "@!"	} )
AAdd(aFields, {"FILORI"		, " ", "Filial"				, "@!"	} )
AAdd(aFields, {"HRIN"		, " ", "Hr. Carreg"			, "@!"	} )
AAdd(aFields, {"CLIENTE"	, " ", "Cliente"			, "@!"	} )
AAdd(aFields, {"LOJA"		, " ", "Loja"				, "@!"	} )
AAdd(aFields, {"NOMEC"		, " ", "Nome"				, "@!"	} )
AAdd(aFields, {"TRANSP"		, " ", "Transportadora"		, "@!"	} )
AAdd(aFields, {"NOMET"		, " ", "Nome"				, "@!"	} )
AAdd(aFields, {"TPVE"		, " ", "Tp. Veiculo"		, "@!"	} )
AAdd(aFields, {"DTCAR"		, " ", "Dt. Carregamento"	, "@!"	} )
AAdd(aFields, {"ENTREG"		, " ", "Dt. Entrega"		, "@!"	} )
AAdd(aFields, {"PEDIDO"		, " ", "Pedido"				, "@!"	} )
AAdd(aFields, {"ITEM"		, " ", "Item"				, "@!"	} )
AAdd(aFields, {"PRODUTO"	, " ", "Produto"			, "@!"	} )
AAdd(aFields, {"DESCPRO"	, " ", "Descricao"			, "@!"	} )
AAdd(aFields, {"QTDPA"		, " ", "Qtd Palete"			, "@!"	} )
AAdd(aFields, {"QTDVEN"		, " ", "Quantidade"			, "@!"	} )
//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Inclusão de novos campos e legenda
AAdd(aFields, {"LOCAL"		, " ", "Aemazeném"			, "@!"	} )
AAdd(aFields, {"ZZJTPOE"	, " ", "Tipo de O.E."		, "@!"	} )
// cores da legenda
aAdd(aCores,{'ZZJTPOE=="I"'	,'BR_VERDE'		})	//interno
aAdd(aCores,{'ZZJTPOE=="E"'	,'BR_VERMELHO'	})	//externo

dbSelectArea( cAliasTRB )
dbGoTop()
If ( cAliasTRB )->( !EOF() )
	//Edson Novaes (MRC) 05/03/2018
	//	Chamado..: 377878
	//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
	//	Descric..: Correção das funções de marcação da MarkBrow e inclusão de legendas
	//MarkBrow( cAliasTRB, "TROK", /*cCpo*/, aFields, .F., cMarca, /*cCtrlM*/, /*uPar8*/, /*cExpIni*/, /*cExpFim*/, U_fMarkItem() /*cAval*/, U_fMarkItem() /*bParBloco*/, /*cExprFilTop*/, /*uPar14*/, /*aColors*/, /*uPar16 ]*/ )
	MarkBrow( cAliasTRB, "TROK", /*cCpo*/, aFields, .F., cMarca, "U_fMarkAll()" /*cCtrlM*/, /*uPar8*/, /*cExpIni*/, /*cExpFim*/, "U_fMarkItem()" /*cAval*/,/* bParBloco*/, /*cExprFilTop*/, /*uPar14*/, aCores /*aColors*/, /*uPar16 ]*/,,,.F.)
Else
	MsgInfo("Nenhum Planejamento realizado", "AVISO - ALUFATB7")
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fMarkItem       ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por marcar o item selecionad            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fMarkItem()

dbSelectArea( cAliasTRB )
RecLock( cAliasTRB, .F.)
If !Empty( ( cAliasTRB)->TROK )
	( cAliasTRB )->TROK := "  "
Else
	( cAliasTRB )->TROK := cMarca
EndIf

MsUnLock()

Return

/*/{Protheus.doc} fMarkAll
Funcao responsavel por marcar todos (inverter) os itens da markbrow
@author Edson M. Novaes
@since 05/03/2018
@version P12.1.017
/*/
USER Function fMarkAll()
	Local aArea := (cAliasTRB)->(GetArea())
	
	(cAliasTRB)->(dbGoTop())
	Do While !(cAliasTRB)->(eof())
		u_fMarkItem()
		(cAliasTRB)->(dbSkip())
	Enddo
	RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fSIMUnitiza      ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por alimentar dados na tabela ZZC e ZZJ ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fSIMUnitiza()

LOCAL aArea		:= GetArea()
LOCAL nProxOE
LOCAL cProduto	:= ""
Local aItemDt   := {}   // Luiz Cesar - 366903 - 20/01/2018  
Local aCabDt    := {}   // Luiz Cesar - 366903 - 20/01/2018  
Local __cFilial := ""

//Edson Novaes (MRC) 28/02/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..: Identificação das variáveis de controle do local do armazém:: "I"==interno; "E"==externo
Local aLocais	:= array(2)
aFill(aLocais,.F.)

dbSelectArea( cAliasTRB )
( cAliasTRB )->( dbGoTop() )
While ( cAliasTRB )->( !EOF() )

	If !Empty( ( cAliasTRB )->TROK )
		Do Case
		Case ( cAliasTRB )->ZZJTPOE == "I" // interno
			aLocais[1] := .T.
		Case ( cAliasTRB )->ZZJTPOE == "E" // externo
			aLocais[2] := .T.
		EndCase
	EndIf

	( cAliasTRB )->( dbSkip() )
Enddo
dbSetOrder( 3 )							//TROK
dbGoTop()
While ( cAliasTRB )->( !EOF() )
	If !Empty( ( cAliasTRB )->TROK )

		//RETORNANDO O PROXIMO NUMERO DE ORDEM DE EMBARQUE
		nProxOE	:= U_fProximoOE()

		//GRAVANDO CABECALHO DE ORDEM DE EMBARQUE
		dbSelectArea("ZZC")
		If RecLock("ZZC", .T.)
			ZZC->ZZC_A_OE	:= nProxOE
			ZZC->ZZC_A_DTIN	:= dDatabase
			ZZC->ZZC_A_HRIN	:= ( cAliasTRB )->HRIN
			ZZC->ZZC_A_CLI	:= ( cAliasTRB )->CLIENTE
			ZZC->ZZC_A_LJCL	:= ( cAliasTRB )->LOJA
			ZZC->ZZC_EMPORI	:= ( cAliasTRB )->EMPORI
			ZZC->ZZC_FILORI	:= ( cAliasTRB )->FILORI
			ZZC->ZZC_NOMORI	:= Alltrim( SM0->M0_FILIAL )
			ZZC->ZZC_A_TRAN	:= ( cAliasTRB )->TRANSP
			ZZC->ZZC_A_TPVE	:= ( cAliasTRB )->TPVE
			ZZC->ZZC_A_STCA	:= "0"
			ZZC->ZZC_A_DTCA	:= ( cAliasTRB )->DTCAR
			ZZC->ZZC_A_DTEN	:= ( cAliasTRB )->ENTREG
			//Edson Novaes (MRC) 28/02/2018
			//	Chamado..: 377878
			//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
			//	Descric..: Inclusão de novo campo na ZZC
			ZZC->ZZC_TPOE	:= if((aLocais[1].and.aLocais[2]),'M',If(aLocais[1],'I','E')) 	// 'I'==Interno;'E'==Externo;'M'==Misto
			MsUnLock()
		Endif
		aadd(aCabDt,{nProxOE,(cAliasTRB)->PEDIDO,dDatabase,(cAliasTRB)->HRIN,(cAliasTRB)->CLIENTE,(cAliasTRB)->LOJA,(cAliasTRB)->EMPORI,(cAliasTRB)->FILORI,Alltrim(SM0->M0_FILIAL),(cAliasTRB)->TRANSP,(cAliasTRB)->TPVE,(cAliasTRB)->DTCAR,(cAliasTRB)->ENTREG})
		//ATUALIZANDO TRANSPORTADORA NO PEDIDO DE VENDA
		dbSelectArea("SC5")
		dbSetOrder( 1 )
		If dbSeek( xFilial("SC5") + ( cAliasTRB )->PEDIDO )
			If RecLock("SC5", .F.)
				SC5->C5_TRANSP := ( cAliasTRB )->TRANSP
				MsUnLock()
			Endif
		Endif

		//GRAVANDO DADOS NA TABELA RESPONSAVEL PELA SINCRONIZAÇÃO COM SLIIC
		U_fGravaZZE( nProxOE, "I" )

		//DEFININDO ALIAS DE TRABALHO
		dbSelectArea( cAliasTRB )

		//GRAVANDO ITENS DE ORDEM DE EMBARQUE - DETALHES
		While !EOF() .AND. !Empty( ( cAliasTRB )->TROK )
			dbSelectArea("ZZJ")
			If RecLock("ZZJ", .T.)
				ZZJ->ZZJ_FILIAL := ( cAliasTRB )->FILORI
				ZZJ->ZZJ_A_OE	:= nProxOE
				ZZJ->ZZJ_A_PED	:= ( cAliasTRB )->PEDIDO
				ZZJ->ZZJ_A_ITPE	:= ( cAliasTRB )->ITEM
				ZZJ->ZZJ_A_PRPE	:= ( cAliasTRB )->PRODUTO
				ZZJ->ZZJ_A_QTPA	:= ( cAliasTRB )->QTDPA
				ZZJ->ZZJ_A_QTD	:= ( cAliasTRB )->QTDVEN
				//Edson Novaes (MRC) 28/02/2018
				//	Chamado..: 377878
				//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
				//	Descric..: Inclusão de novo campo na ZZJ
				ZZJ->ZZJ_LOCAL	:= ( cAliasTRB )->LOCAL
				ZZJ->ZZJ_TPOE	:= ( cAliasTRB )->ZZJTPOE
				MsUnLock()     
				// Luiz Cesar - 366903 - 20/01/2018 
                aadd(aItemDt,{(cAliasTRB)->FILORI,nProxOE,(cAliasTRB)->PEDIDO,(cAliasTRB)->ITEM,(cAliasTRB)->PRODUTO,(cAliasTRB)->QTDPA,(cAliasTRB)->QTDVEN})
			Endif
            __cFilial := ( cAliasTRB )->FILORI
			dbSelectArea( cAliasTRB )
			dbSkip()

		Enddo

	Endif

	//RETORNANDO AREA DE TRABALHO CONTENDO AS INFORMAÇÕES PARA UNITIZAÇÃO DE CARGA
	dbSelectArea( cAliasTRB )
	dbSkip()

Enddo

//Eduardo Souza - 10/12/2017 - Enviando a DT para O2P
//U_ALUFATD9(nProxOE, __cFilial)

//APAGANDO REGISTROS JÁ PROCESSADOS
dbSelectArea( cAliasTRB )
dbSetOrder( 3 )					//TROK
dbGoTop()
While !EOF()
	If !Empty( ( cAliasTRB )->TROK )
		RecLock( cAliasTRB , .F.)
		dbDelete()
		MsUnLock()
	Endif
	dbSkip()
Enddo

//FECHANDO AREA DE TRABALHO TEMPORARIA
dbSelectArea( cAliasTRB )
dbGoTop()
If EOF()

	//RELOAD NA TABELA TEMPORARIA
	U_fMontaTabela()

	//FECHANDO JANELA
	CloseBrowse()
Else
	//RELOAD NA TABELA TEMPORARIA
	U_fMontaTabela()
Endif

RestArea( aArea )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ fNAOUnitiza      ³ Autor ³ Andre (MRC)   ³ Data ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por alimentar dados na tabela ZZC e ZZJ ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³                                               ³±±
±±³              ³  /  /  ³                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function fNAOUnitiza()

LOCAL aArea		:= GetArea()
LOCAL nProxOE

dbSelectArea( cAliasTRB )
dbSetOrder( 3 )							//TROK
dbGoTop()
While ( cAliasTRB )->( !EOF() )
	If Empty( ( cAliasTRB )->TROK )

		//RETORNANDO O PROXIMO NUMERO DE ORDEM DE EMBARQUE
		nProxOE		:= U_fProximoOE()

		//GRAVANDO CABECALHO DE ORDEM DE EMBARQUE
		dbSelectArea("ZZC")
		If RecLock("ZZC", .T.)
			ZZC->ZZC_A_OE	:= nProxOE
			ZZC->ZZC_A_DTIN	:= dDatabase
			ZZC->ZZC_A_HRIN	:= ( cAliasTRB )->HRIN
			ZZC->ZZC_A_CLI	:= ( cAliasTRB )->CLIENTE
			ZZC->ZZC_A_LJCL	:= ( cAliasTRB )->LOJA
			ZZC->ZZC_EMPORI	:= ( cAliasTRB )->EMPORI
			ZZC->ZZC_FILORI	:= ( cAliasTRB )->FILORI
			ZZC->ZZC_NOMORI	:= Alltrim( SM0->M0_FILIAL )
			ZZC->ZZC_A_TRAN	:= ( cAliasTRB )->TRANSP
			ZZC->ZZC_A_TPVE	:= ( cAliasTRB )->TPVE
			ZZC->ZZC_A_STCA	:= "0"
			ZZC->ZZC_A_DTCA	:= ( cAliasTRB )->DTCAR
			ZZC->ZZC_A_DTEN	:= ( cAliasTRB )->ENTREG
			//Edson Novaes (MRC) 28/02/2018
			//	Chamado..: 377878
			//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
			//	Descric..: Inclusão de novo campo na ZZC
			//             quando NãoUnitizar, a legenda do cabeçado sempre será igual ao item
			ZZC->ZZC_TPOE	:= ( cAliasTRB )->ZZJTPOE
			MsUnLock()
		Endif

		//GRAVANDO ITENS DE ORDEM DE EMBARQUE - DETALHES
		dbSelectArea("ZZJ")
		If RecLock("ZZJ", .T.)
			ZZJ->ZZJ_FILIAL := ( cAliasTRB )->FILORI
			ZZJ->ZZJ_A_OE	:= nProxOE
			ZZJ->ZZJ_A_PED	:= ( cAliasTRB )->PEDIDO
			ZZJ->ZZJ_A_ITPE	:= ( cAliasTRB )->ITEM
			ZZJ->ZZJ_A_PRPE	:= ( cAliasTRB )->PRODUTO
			ZZJ->ZZJ_A_QTPA	:= ( cAliasTRB )->QTDPA
			ZZJ->ZZJ_A_QTD	:= ( cAliasTRB )->QTDVEN
			//Edson Novaes (MRC) 28/02/2018
			//	Chamado..: 377878
			//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
			//	Descric..: Inclusão de novo campo na ZZJ
			ZZJ->ZZJ_LOCAL	:= ( cAliasTRB )->LOCAL
			ZZJ->ZZJ_TPOE	:= ( cAliasTRB )->ZZJTPOE
			MsUnLock()
		Endif

		//ATUALIZANDO TRANSPORTADORA NO PEDIDO DE VENDA
		dbSelectArea("SC5")
		dbSetOrder( 1 )
		If dbSeek( xFilial("SC5") + ( cAliasTRB )->PEDIDO )
			If RecLock("SC5", .F.)
				SC5->C5_TRANSP := ( cAliasTRB )->TRANSP
				If ( cAliasTRB )->TRANSP $ GetMV("CE_A_TRFOB")
				 	SC5->C5_TPFRETE := "F"
				Endif
				MsUnLock()
			Endif
		Endif

		//GRAVANDO DADOS NA TABELA RESPONSAVEL PELA SINCRONIZAÇÃO COM SLIIC
		U_fGravaZZE( nProxOE, "I" )

	Endif

	dbSelectArea( cAliasTRB )
	dbSkip()

Enddo

//APAGANDO REGISTROS JÁ PROCESSADOS
dbSelectArea( cAliasTRB )
dbSetOrder( 3 )					//TROK
dbGoTop()
While !EOF()
	If Empty( ( cAliasTRB )->TROK )
		RecLock( cAliasTRB , .F.)
		dbDelete()
		MsUnLock()
	Endif
	dbSkip()
Enddo

//FECHANDO AREA DE TRABALHO TEMPORARIA
dbSelectArea( cAliasTRB )
dbGoTop()
If EOF()

	//RELOAD NA TABELA TEMPORARIA
	U_fMontaTabela()

	//FECHANDO JANELA
	CloseBrowse()
Else
	//RELOAD NA TABELA TEMPORARIA
	U_fMontaTabela()
Endif


RestArea( aArea )

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fParData ³ Autor ³ Andre (MRC)           ³ Data ³ 10/02/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Janela para digitação de parametro de pesquisa de cliente    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre     ³10/02/17³     6 ³ Criação da tela de parametro de filtro      ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function fFilCliente()

Local lOk	:= .F.

PRIVATE cGETCLIDe	:= SPACE( 06 )
PRIVATE cGETCLIAte	:= SPACE( 06 )

cGETCLIAte	:= "ZZZZZZ"

SetPrvt("oDlg", "oSAYCLDE", "oSAYCLATE", "oGETCLDE", "oGETCLATE", "oBTNOK")

//Edson Novaes (MRC) 10/04/2018
//	Chamado..: 377878
//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
//	Descric..:  Ajuste para evitar error.log caso usuário não confirme o filtro do cliente
While !lOk
	oDlg		:= MSDialog():New( 091, 232, 273, 567, "Filtro de Cliente", , , .F., , , , , , .T., , , .T. )

	oSAYCLDE	:= TSay():New( 016, 028, { || "Cliente DE ?"}, oDlg, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )
	oSAYCLATE	:= TSay():New( 037, 028, { || "Cliente ATE ?"}, oDlg, , , .F., .F., .F., .T., CLR_BLACK, CLR_WHITE, 032, 008 )

	oGETCLDE	:= TGet():New( 016, 068, { |u| If( PCount() >0, cGETCLIDe := u, cGETCLIDe ) }, oDlg, 060, 012, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "SA1", "cGETCLIDe", , )
	oGETCLDATE	:= TGet():New( 037, 068, { |u| If( PCount() >0, cGETCLIAte := u, cGETCLIAte ) }, oDlg, 060, 013, "@!", , CLR_BLACK, CLR_WHITE, , , , .T., "", , , .F., .F., , .F., .F., "SA1", "cGETCLIAte", , )

	oBTNOK   := TButton():New( 060, 068, "Confirma", oDlg, {|| lOk := .T., U_FiltroCli( cGETCLIDe, cGETCLIAte ), oDlg:End() }, 061, 012, , , , .T., , "", , , , .F. )

	oDlg:lEscClose := .F.
	oDlg:Activate( , , , .T.)
EndDo

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ OKFiltroCli ³ Autor ³ Andre (MRC)        ³ Data ³ 10/02/2017 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta janela para filtro de cliente para ser utilizada na qry ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre     ³10/02/17³       ³ Retorno do filtro                           ³±±
±±³          ³        ³       ³                                             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function FiltroCli( PAR01, PAR02 )

	cCliDe	:= PAR01
	cCliAte	:= PAR02

	//ATUALIZA JANELA COM O NOVO CODIGO DO CLIENTE
	MsAguarde( { || U_fMontaTabela() }	, "Aguarde...", "Selecionando Pedidos a Planejar", .T. )
	MsAguarde( { || U_fTRBUnitiza() }	, "Aguarde...", "Preparando Unitização de Carga", .T. )

Return

/*/{Protheus.doc} fSaldoF4
Funcao responsavel por exibir saldos do almoxarifado
>> Chamada padrão da tecla F4 do MATA010
@author Edson M. Novaes
@since 28/02/2018
@version P12.1.017
/*/
Static Function fSaldoF4()
    Local cFilBkp   := cFilAnt
    Local aArea     := GetArea()
    Local aAreaSB1  := SB1->(GetArea())
    Local nY 		:= len( oBrowse:aCols )
    Local cCodProd  := GDFieldGet("ZZJ_A_PRPE",nY,,oBrowse:aHeader,oBrowse:aCols)
    
    dbSelectArea("SB1")
    SB1->(dbSetOrder(1))

    If SB1->(MsSeek(xFilial("SB1") + cCodProd ))
        Set Key VK_F4 TO // desativa para evitar que o usuário não chame esta tela outra vez
        If FWModeAccess("SB1")=="E"
            cFilAnt := SB1->B1_FILIAL
        EndIf
        MaViewSB2(SB1->B1_COD)
        cFilAnt := cFilBkp
        Set Key VK_F4 TO fSaldoF4()
    EndIf
	RestArea(aAreaSB1)
	RestArea(aArea)
Return

/*/{Protheus.doc} fShowLeg
apresenta legenda Armazéns internos e/ou externos na tela de planejamento/unitizar/nao unitizar
@author Edson M. Novaes
@since 28/02/2018
@version P12.1.017
/*/
Static Function fShowLeg()

	Local aLegenda	:= {}
	Local cLegenda	:= "Local de Armazenagem"

	AADD(aLegenda,{"BR_VERDE" 	,"Armazém Interno" })
	AADD(aLegenda,{"BR_VERMELHO","Armazém Externo" })

	BrwLegenda(cLegenda, "Legenda", aLegenda)
Return

/*/{Protheus.doc} fRetArmzExt
Funcao responsavel por retornar os locais de armazénagem externas 
@author Edson M. Novaes
@since 02/03/2018
@version P12.1.017
/*/
Static Function fRetArmzExt()
    Local cAlias	:= GetNextAlias()
	Local cQuery    := ""
	Local cArmazExt	:= ""

	cQuery	:= "SELECT A1_DEPFECH"
	cQuery	+= "  FROM " + RetSQLName("SA1") + " SA1"
	cQuery	+= " WHERE SA1.A1_FILIAL   = '" + xFilial("SA1") + "'"
	cQuery	+= "   AND SA1.A1_DEPFECH <> '" + space( TamSX3("A1_DEPFECH")[1]) + "'" 
	cQuery	+= "   AND SA1.A1_A_OPER  <> '" + space( TamSX3("A1_A_OPER")[1]) + "'" 
	cQuery	+= "   AND SA1.D_E_L_E_T_  = ' '"
	
	DbUseArea( .T., "TopConn", TCGenQry(,,cQuery),cAlias, .F., .F. )

	Do While !(cAlias)->(eof())
		cArmazExt += (cAlias)->A1_DEPFECH + "/"
		(cAlias)->(dbSkip())
	Enddo
	(cAlias)->(dbCloseArea())
Return cArmazExt
