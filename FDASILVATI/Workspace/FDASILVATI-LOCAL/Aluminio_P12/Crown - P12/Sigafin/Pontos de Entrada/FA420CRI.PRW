#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³FA420CRI  ³AUTOR: ³Andre                  ³DATA: ³ 25/11/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para bloquear o re-envio de border“ ao    ³±±
±±³          ³ banco.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Border“ a pagar - CROWN Embalagens            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³CHAMADO³ ALTERACAO OCORRIDA 	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC     ³25/11/16³357464 ³ PROJETO A021/14 - INTEGRACAO FINNET  ³±±
±±³               ³        ³       ³Validação para não enviar bordero     ³±±
±±³               ³        ³       ³já enviado ao banco                   ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION FA420CRI()

//Declaracao da variaveis utilizadas no programa
Local _aAreaAtu  := GetArea()
Local _aAreaSEA  := SEA->(GetArea())
Local _aAreaSE2  := SE2->(GetArea())
Local _nRetBlq   := .T.
Local _nOpcA     := 0
Local _nQtDiaVan := GetNewPar("CE_QDIAVAN",3) //Felipe - Chamado 346263 - 27/14/16 - Qtd dias para o vencimento
Local _dDtVenVan := Date() //Felipe - Chamado 346263 - 27/04/16 - Data inicial do vencto p/ titulos via van
Local cQuery	 := ""

dbSelectArea("SEA")
dbSetOrder( 1 )
If dbSeek( xFilial("SEA") + MV_PAR01 )
	//Felipe - 01/04/16 - Chamado 346263 - Nao gera arquivo se o bordero estiver bloqueado
	If SEA->EA_A_APROV == "N"
		_nRetBlq := .F. //Abandona rotina
		MsgInfo( "O Bordero " + SEA->EA_NUMBOR + ", não foi aprovado e por isso o arquivo não será gerado. Efetuar liberação antes de gerar o arquivo!!!" , "Não Permitido" )
	Else

		//Marcos Vieira - 21/05/16 - Chamado 346263 - Nao gera arquivo se o tipo de pagamento for 22
		If SEA->EA_TIPOPAG == "22"
			_nRetBlq := .F. //Abandona rotina
			MsgInfo( "O Tipo de pagamento do bordero " + SEA->EA_NUMBOR + " não permite geração de arquivo." , "Não Permitido" )
		Else

			If SELECT("TRBCNAB") > 0
				dbSelectArea("TRBCNAB")
				dbCloseArea()
			Endif

			cQuery := ""
			cQuery += " SELECT "
		    cQuery += "    EA_FILIAL, EA_NUMBOR, EA_TRANSF, R_E_C_N_O_"
		    cQuery += " FROM " + RetSQLName("SEA") + " SEA "
		    cQuery += " WHERE "
		    cQuery += "     EA_FILIAL  = '" + xFilial("SEA") + "'"
		    cQuery += " AND EA_NUMBOR  = '" + SEA->EA_NUMBOR + "'"
		    cQuery += " AND EA_TRANSF  = 'S'"
		    cQuery += " AND D_E_L_E_T_ = ' '"
			cQuery	:= ChangeQuery( cQuery )
			MemoWrite("F420CHK.SQL", cQuery )
			dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBCNAB", .F., .F. )
			dbSelectArea("TRBCNAB")
			If !EOF()
				MSGSTOP("O BORDERÔ NÚMERO: " + SEA->EA_NUMBOR + " JÁ FOI ENVIADO AO BANCO. NÃO SERÁ POSSÍVEL UM NOVO ENVIO DO MESMO BORDERÔ.")
				_nRetBlq := .F.
			Else

				//Felipe - 27/04/16 - Chamado 346263 - Nao permite gerar arquivo caso o menor vencimento seja inferior ao parametrizado
				If SEA->EA_TIPOPAG == "21"

					For _nI := 1 To _nQtDiaVan
						_dDtVenVan := _dDtVenVan + 1
						_dDtVenVan := DataValida(_dDtVenVan)
					Next _nI

					If SELECT("TRBCNAB") > 0
						dbSelectArea("TRBCNAB")
						dbCloseArea()
					Endif

					cQuery := ""
					cQuery += " SELECT "
				    cQuery += "    E2_FILIAL, E2_NUM, E2_NUMBOR, E2_VENCREA, R_E_C_N_O_"
				    cQuery += " FROM " + RetSQLName("SE2") + " SE2 "
				    cQuery += " WHERE "
				    cQuery += "     E2_FILIAL  = '" + xFilial("SE2") + "'"
				    cQuery += " AND E2_NUMBOR  = '" + SEA->EA_NUMBOR + "'"
				    cQuery += " AND E2_VENCREA < '" + DTOS( _dDtVenVan )+ "'"
				    cQuery += " AND D_E_L_E_T_ = ' '"
					cQuery	:= ChangeQuery( cQuery )
					MemoWrite("F420CHK.SQL", cQuery )
					dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBCNAB", .F., .F. )
					dbSelectArea("TRBCNAB")
					If !EOF()
						MsgInfo( "O Título " + Alltrim( TRBCNAB->E2_NUM ) + ", está com Vencimento em " + DTOC( STOD( TRBCNAB->E2_VENCREA ) ) + ", que é menor que o permitido e por isso o arquivo não será gerado!!!" , "Bordero: " + SEA->EA_NUMBOR )
						_nRetBlq := .F.
					Endif

				EndIf

			Endif

		EndIf

	EndIf

Endif

//Retorna configuracao anterior
RestArea(_aAreaSE2)
RestArea(_aAreaSEA)
RestArea(_aAreaAtu)

Return( _nRetBlq )