#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFATB8 ³AUTOR: ³ Andre (MRC)           ³DATA: ³ 04/10/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Realizar validação referente a regra comercial             ³±±
±±³          ³ Caso alguma regra retorne .F. não deixa continuar          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAFAT - Pedido de Venda                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista      ³  Data  ³Chamado³ Manutencao Efetuada                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Andre (MRC)   ³17/01/17³359557 ³ Ajuste da condição da tabela de preço³±±
±±³               ³        ³       ³ Verificar se o mesmo necessita de    ³±±
±±³               ³        ³       ³ tabela                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Andre (MRC)   ³24/01/17³359825 ³ Ajuste da condição da tabela de preço³±±
±±³               ³        ³       ³ Não esta retornando corretamente o   ³±±
±±³               ³        ³       ³ valor qdo existe mais de uma linha   ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³ Andre (MRC)   ³27/01/17³359924 ³ Trocado validação de campo C5_CLIENT ³±±
±±³               ³        ³       ³ para C5_CLIR                         ³±±
±±³               ³        ³       ³                                      ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±³ Luiz Cesar    ³08/03/17³361599 ³ Correcao tratamento CIF/FOB          ³±±
±±³               ³        ³       ³                                      ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ALUFATB8( pCabecalho, pLinha)

LOCAL aArea			:= GetArea()
LOCAL cCliente		:= M->C5_CLIENTE
LOCAL cLoja			:= M->C5_LOJACLI
LOCAL cTabela		:= ""
LOCAL cCondPag		:= ""
LOCAL cQuery		:= ""
LOCAL lRet			:= .T.
LOCAL lIntegraGFE	:= GetMV("MV_INTGFE")
LOCAL lCE_FLAGPC	:= GetMV("CE_FLAGPC")
LOCAL lNotFound		:= .T.
LOCAL colPRODUTO	:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_PRODUTO"	} )
LOCAL colTES		:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_TES"		} )
LOCAL colQTDVEN		:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_QTDVEN"	} )
LOCAL colA_QTDPA	:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_A_QTDPA"	} )
LOCAL colPRCVEN		:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_PRCVEN"	} )
LOCAL colPRUNIT		:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_PRUNIT"	} )
LOCAL colVALOR		:= AScan( aHeader, {|x| AllTrim( x[2] ) == "C6_VALOR"	} )
LOCAL cA1_A_FATUR	:= ""

cA1_A_FATUR			:= POSICIONE("SA1", 1, xFilial("SA1") + cCliente + cLoja, "A1_A_FATUR")

M->C5_LOJAENT		:= cLoja
M->C5_TABELA		:= SA1->A1_TABELA
lNotFound			:= .T.

//Andre (MRC) 04/10/16
//	Chamado: 354665
//	Projeto: A003/15 Carteira de Pedido
//	Descric: Valida Pedido de Venda somente se o mesmo for NORMAL
If AllTrim( FunName() ) == "MATA410" .AND. M->C5_TIPO = "N"

	//Andre (MRC) 04/10/16
	//	Chamado: 354665
	//	Projeto: A003/15 Carteira de Pedido
	//	Descric: Processa validação somente para operações de V-VENDA, D-DEPOSITO FECHADO, P-DEPOSITO EXTERNO, T-TRIANGULAR
	If M->C5_CRWTIPO $ "VDPTR"

		If SELECT("TRBTabela") > 0
			dbSelectArea("TRBTabela")
			dbCloseArea()
		Endif

		cQuery  := " SELECT "
		cQuery	+= "     SZR.ZR_CODTAB, SZR.ZR_DATADE, SZR.ZR_DATAATE, SZR.ZR_CONDPAG, SZR.ZR_CLIENTE, SZR.ZR_LOJACLI, "
		cQuery	+= "     SZR.ZR_STATUS, SZR.ZR_A_TPFRE, SZR.ZR_A_TES, SZR.ZR_A_TES1, ZR_TESPIA, SZR.ZR_A_MENNF, SZR.ZR_A_FRETE, "
		cQuery	+= "     SZR.ZR_PTAX, SZR.ZR_A_TES2, SZS.ZS_ITEM, SZS.ZS_CODPRO, SZS.ZS_PRCVEN, DA1.DA1_PRCVEN, SZS.ZS_A_PEDCL, SZS.ZS_A_ITPCL, SZS.ZS_TESPRIO, "
		cQuery	+= "	 SA1.A1_COD, SA1.A1_LOJA, SA1.A1_EST, SA1.A1_A_PTXD1, SA1.A1_A_PEPTX, "
		cQuery	+= "	 B1.B1_COD, B1.B1_DESC, B1.B1_GRUPO, "
		cQuery	+= "	 SBM.BM_GRUPO, SBM.BM_A_PCPTA, "
		cQuery	+= "	 PBS.PBS_A_CODT, PBS.PBS_A_CODG, PBS.PBS_A_PVUS, PBS.PBS_A_PVRL, PBS.PBS_A_PRUS, PBS.PBS_A_PRRL, PBS.PBS_A_TIPG, PBS.PBS_A_TPFR, PBS.PBS_A_VLPR, PBS.PBS_A_VLFR "
		cQuery	+= " FROM " + RetSQLName("SZR") + " SZR, " + RetSqlName("SZS") + " SZS, " + RetSqlName("DA0") + " DA0, " + RetSqlName("SA1") + " SA1, " + RetSqlName("SB1") + " B1, " + RetSqlName("SBM") + " SBM, " + RetSqlName("PBS") + " PBS, " + RetSqlName("DA1") + " DA1 "
		cQuery	+= " WHERE "
		cQuery	+= "     SZR.ZR_FILIAL  = '" + xFilial("SZR") + "'"
		cQuery	+= " AND SZS.ZS_FILIAL  = SZR.ZR_FILIAL"
		cQuery	+= " AND DA0.DA0_FILIAL = SZR.ZR_FILIAL"
		
		 // Luiz Cesar - ch 361599 - correcao busca tabela preco na PBS
		cQuery	+= " AND PBS.PBS_FILIAL = SZR.ZR_FILIAL"
		cQuery	+= " AND DA1.DA1_FILIAL = DA0.DA0_FILIAL"
		cQuery	+= " AND SA1.A1_FILIAL  = '" + xFilial("SA1") + "'"
		cQuery	+= " AND B1.B1_FILIAL   = SZR.ZR_FILIAL"
		cQuery	+= " AND SBM.BM_FILIAL  = B1.B1_FILIAL"
		cQuery	+= " AND SZS.ZS_CODTAB  = SZR.ZR_CODTAB"
		cQuery	+= " AND DA0.DA0_CODTAB = SZR.ZR_CODTAB"
		cQuery	+= " AND DA1.DA1_CODTAB = DA0.DA0_CODTAB"
		cQuery	+= " AND SA1.A1_COD     = SZR.ZR_CLIENTE"
		cQuery	+= " AND SA1.A1_LOJA    = SZR.ZR_LOJACLI"
		cQuery	+= " AND B1.B1_COD      = SZS.ZS_CODPRO"
		cQuery	+= " AND SBM.BM_GRUPO   = B1.B1_GRUPO"
		cQuery	+= " AND DA1.DA1_CODPRO = SZS.ZS_CODPRO"
		cQuery	+= " AND PBS.PBS_A_CODT = SZR.ZR_CODTAB"
		cQuery	+= " AND PBS.PBS_A_CODG = B1.B1_GRUPO"
		cQuery	+= " AND SZR.ZR_DATADE  <= '" + DTOS( dDatabase )+ "'"
		cQuery	+= " AND SZR.ZR_DATAATE >= '" + DTOS( dDatabase )+ "'"

		//Andre (MRC) 04/10/16
		//	Chamado: 354665
		//	Projeto: A003/15 Carteira de Pedido
		//	Descric: Valida se Faturamento Deposito Fechado/OnSite, deve-se pegar o Código do Cliente Final que esta definido no campo A1_A_FATUR
		If !Empty( cA1_A_FATUR )
			cQuery	+= " AND SZR.ZR_CLIENTE = '" + Substr( cA1_A_FATUR, 01, 06 ) + "'"
			cQuery	+= " AND SZR.ZR_LOJACLI = '" + Substr( cA1_A_FATUR, 07, 02 ) + "'"
		Else
			cQuery	+= " AND SZR.ZR_CLIENTE = '" + cCliente + "'"
			cQuery	+= " AND SZR.ZR_LOJACLI = '" + cLoja + "'"
		Endif

		cQuery	+= " AND SZR.ZR_STATUS  = 'A'"
		cQuery	+= " AND SZR.D_E_L_E_T_ = ' '"
		cQuery	+= " AND SZS.D_E_L_E_T_ = ' '"
		cQuery	+= " AND DA0.D_E_L_E_T_ = ' '"
		cQuery	+= " AND SA1.D_E_L_E_T_ = ' '"
		cQuery	+= " AND B1.D_E_L_E_T_  = ' '"
		cQuery	+= " AND SBM.D_E_L_E_T_ = ' '"
		cQuery	+= " AND PBS.D_E_L_E_T_ = ' '"
		cQuery	+= " AND DA1.D_E_L_E_T_ = ' '"
		cQuery	+= " GROUP BY "
		cQuery	+= "     SZR.ZR_CODTAB, SZR.ZR_DATADE, SZR.ZR_DATAATE, SZR.ZR_CONDPAG, SZR.ZR_CLIENTE, SZR.ZR_LOJACLI, "
		cQuery	+= "     SZR.ZR_STATUS, SZR.ZR_A_TPFRE, SZR.ZR_A_TES, SZR.ZR_A_TES1, ZR_TESPIA, SZR.ZR_A_MENNF, SZR.ZR_A_FRETE, "
		cQuery	+= "     SZR.ZR_PTAX, SZR.ZR_A_TES2, SZS.ZS_ITEM, SZS.ZS_CODPRO, SZS.ZS_PRCVEN, DA1.DA1_PRCVEN, SZS.ZS_A_PEDCL, SZS.ZS_A_ITPCL, SZS.ZS_TESPRIO, "
		cQuery	+= "	 SA1.A1_COD, SA1.A1_LOJA, SA1.A1_EST, SA1.A1_A_PTXD1, SA1.A1_A_PEPTX, "
		cQuery	+= "	 B1.B1_COD, B1.B1_DESC, B1.B1_GRUPO, "
		cQuery	+= "	 SBM.BM_GRUPO, SBM.BM_A_PCPTA, "
		cQuery	+= "	 PBS.PBS_A_CODT, PBS.PBS_A_CODG, PBS.PBS_A_PVUS, PBS.PBS_A_PVRL, PBS.PBS_A_PRUS, PBS.PBS_A_PRRL, PBS.PBS_A_TIPG, PBS.PBS_A_TPFR, PBS.PBS_A_VLPR, PBS.PBS_A_VLFR "
		cQuery	+= " ORDER BY "
		cQuery	+= "     SZS.ZS_CODPRO"
		cQuery	:= ChangeQuery( cQuery )

		MemoWrite("ALUFATB8.SQL", cQuery )

		dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBTabela", .F., .F. )

		dbSelectArea("TRBTabela")

		If !EOF()
			If AllTrim( FunName() ) == "MATA410"

				//Andre (MRC) 04/10/16
				//	Chamado: 354665
				//	Projeto: A003/15 Carteira de Pedido
				//	Descric: Definindo TES configurada na Tabela de Preço e Tipo de Frete configurado na Tabela PBS  
				
                If SA1->A1_EST != "EX"
                   aCols[ N ][ colTES ] := TRBTabela->ZR_A_TES
                Else
                   aCols[ N ][ colTES ] := TRBTabela->ZR_A_TES2
                Endif				
				
				If !Empty( M->C5_TRANSP )
					If M->C5_TRANSP $ GetMV("CE_A_TRFOB")
						M->C5_TPFRETE := "F"
					Else
						M->C5_TPFRETE := TRBTabela->PBS_A_TPFR
					Endif
				Else
					M->C5_TPFRETE := TRBTabela->PBS_A_TPFR
				Endif

				If pCabecalho

					//Andre (MRC) 17/01/17
					//	Chamado: 359557
					//	Projeto..: A003/15 Carteira de Pedido
					//	Descric..: Valida se Cliente exige Tabela de Preço
					If SA1->A1_A_TABP == "S"
						//Andre (MRC) 04/10/16
						//	Chamado: 354665
						//	Projeto: A003/15 Carteira de Pedido
						//	Descric: Valida se Tabela de Preço esta válida
						If TRBTabela->ZR_CODTAB != SA1->A1_TABELA
							MsgInfo("Tabela de Preço " + SA1->A1_TABELA + ", definido no Cliente esta fora de Vigência" + CRLF+CRLF + "Contate Depto. Comercial" + CRLF+CRLF + "Tabela Válida: " + TRBTabela->ZR_CODTAB, "AVISO - ALUFATB8")
							If MsgYesNo("Deseja redefinir Tabela de Preço no Cadastro de Cliente" + CRLF+CRLF + "com base na Tabela Vigente?", "Aviso - MT410TOK") //.AND. SA1->A1_A_TABP == "S"
								RecLock("SA1", .F.)
								SA1->A1_TABELA := TRBTabela->ZR_CODTAB
								MsUnLock()

								M->C5_TABELA := TRBTabela->ZR_CODTAB
							Else
								Return .F.
							Endif
						Endif
					Else
						//Andre (MRC) 17/01/17
						//	Chamado: 359557
						RecLock("SA1", .F.)
						SA1->A1_TABELA := SPACE( 06 )
						MsUnLock()
						M->C5_TABELA := SPACE( 06 )
					Endif

					//Andre (MRC) 04/10/16
					//	Chamado: 354665
					//	Projeto: A003/15 Carteira de Pedido
					//	Descric: Validando se Transportadora esta Cadastrado no GFE
					If lIntegraGFE
						dbSelectArea("GU3")
						dbSetOrder( 12 )	//GU3_FILIAL+GU3_CDERP+GU3_CDCERP
						If !dbSeek( xFilial("GU3") + cCliente + cLoja )
							MsgInfo("Cliente não Cadastrado como Emitente do GFE" + CRLF+CRLF + "Contate Depto Logística", "Aviso - MT410TOK")
							Return .F.
						Else
							While !EOF() .AND. GU3->GU3_CDERP = cCliente .AND. GU3->GU3_CDCERP = cLoja
								If GU3->GU3_CLIEN = "1"
									lRet := .T.
								Endif
								dbSkip()
							Enddo
						Endif
						If !lRet
							MsgInfo("Cliente não Cadastrado como Emitente do GFE" + CRLF+CRLF + "Contate Depto Logística", "Aviso - MT410TOK")
							Return .F.
						Endif

					Endif

					//Andre (MRC) 04/10/16
					//	Chamado: 354665
					//	Projeto: A003/15 Carteira de Pedido
					//	Descric: Validando se Condição de Pagamento esta preenchido na Tabela de Preço
					If Empty( TRBTabela->ZR_CONDPAG )
						MsgInfo("Condição de Pagamento não preenchido na Tabela de Preço: " + TRBTabela->ZR_CODTAB + CRLF+CRLF + "Contate Depto Comercial", "Aviso - MT410TOK")
						lRet := .F.
						Return .F.
					Else
						M->C5_CONDPAG := TRBTabela->ZR_CONDPAG
					Endif

					//Andre (MRC) 04/10/16
					//	Chamado: 354665
					//	Projeto: A003/15 Carteira de Pedido
					//	Descric: Validando se TES esta preenchido na Tabela de Preço
					If Empty( TRBTabela->ZR_A_TES )
						MsgInfo("TES não preenchido na Tabela de Preço: " + TRBTabela->ZR_CODTAB + CRLF+CRLF + "Contate Depto Comercial", "Aviso - MT410TOK")
						lRet := .F.
						Return .F.
					Endif

					//Andre (MRC) 04/10/16
					//	Chamado: 354665
					//	Projeto: A003/15 Carteira de Pedido
					//	Descric: Validando se TES esta preenchido na Tabela de Preço
					cCondPag := TRBTabela->ZR_CONDPAG
					If lCE_FLAGPC == "S"
						cTESPauta := TRBTabela->ZR_A_TES1
					Else
						cTESPauta := TRBTabela->ZR_A_TES
					Endif

					If Empty( TRBTabela->ZS_TESPRIO )
						cTESAliq := TRBTabela->ZR_A_TES
					Else
						cTESAliq := TRBTabela->ZR_TESPRIO
					Endif

					M->C5_MENNOTA	:= TRBTabela->ZR_A_MENNF
					M->C5_TABELA	:= TRBTabela->ZR_CODTAB

					//Andre (MRC) 04/10/16
					//	Chamado: 354665
					//	Projeto: A003/15 Carteira de Pedido
					//	Descric: Validando se Produto é exportação, se for verifica se foi digitado dados de exportação (Local de Exportação)
					If SA1->A1_EST == "EX"
						If SM0->M0_CODIGO + SM0->M0_CODFIL == "0101"
							M->C5_A_LOEMB := "13226"
						ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0102"
							M->C5_A_LOEMB := "41173"
						ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0104"
							M->C5_A_LOEMB := "42285"
						ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0105"
							M->C5_A_LOEMB := "32441"
						ElseIf SM0->M0_CODIGO + SM0->M0_CODFIL == "0106"
							M->C5_A_LOEMB := "23205"
						EndIf
					EndIf

					//Andre (MRC) 04/10/16
					//	Chamado..: 354665
					//	Projeto..: A003/15 Carteira de Pedido
					//	Descric..: Valida campo Deposito Fechado na digitação do pedido de venda
					If M->C5_CRWTIPO = "D"		//Operação CROWN = "D - Depóstio Fechado/OnSite"
						If Empty( SA1->A1_A_FATUR )
							MsgInfo("Cadastro de Cliente incompleto" + CRLF+CRLF + "Preencher Cliente Depóstio Fechado/OnSite", "AVISO - MT410TOK")
							_lRet := .F.
						Else
							M->C5_DEPOSIT := SA1->A1_DEPFECH
							If Empty( M->C5_DEPOSIT )
								MsgInfo("Depósito Fechado/OnSite não informado" + CRLF+CRLF + "Necessário informar um Depósito Fechado/OnSite válido" + CRLF+CRLF + "Ajustar Cadastro de Cliente", "AVISO - MT410TOK")
								_lRet := .F.
							Else
								If M->C5_DEPOSIT != SA1->A1_DEPFECH
									MsgInfo("Depósito Fechado/OnSite diferente do configurado no Cadastro do Cliente" + CRLF+CRLF + "Contate o Depto Comercial", "AVISO - MT410TOK")
									_lRet := .F.
								Else
									_lRet := .T.
								Endif
							EndIf
						Endif
					ElseIf M->C5_CRWTIPO = "P"		//Operação CROWN = "P - Depósito Externo/PIA"
						If Empty( SA1->A1_A_OPER )
							MsgInfo("Cadastro de Cliente incompleto" + CRLF+CRLF + "Preencher Operador Logístico Depósito Externo/PIA", "AVISO - MT410TOK")
							_lRet := .F.
						Else
							M->C5_DEPOSIT := SA1->A1_DEPFECH
							If Empty( M->C5_DEPOSIT )
								MsgInfo("Depósito Externo/PIA não informado" + CRLF+CRLF + "Necessário informar um Depósito Externo/PIA válido" + CRLF+CRLF +"Ajustar Cadastro de Cliente", "AVISO - MT410TOK")
								_lRet := .F.
							Else
								If M->C5_DEPOSIT != SA1->A1_DEPFECH
									MsgInfo("Depósito Externo/PIA diferente do configurado no Cadastro do Cliente" + CRLF+CRLF + "Contate o Depto Comercial", "AVISO - MT410TOK")
									_lRet := .F.
								Else
									_lRet := .T.
								Endif
							Endif
						Endif
					ElseIf M->C5_CRWTIPO = "T"		//Operação CROWN = "T - Triangular"
						//Andre (MRC) 04/10/16
						//	Chamado..: 354665
						//	Projeto..: A003/15 Carteira de Pedido
						//	Descric..: Validando se foi preenchido o cliente de remessa para operação triangular
						//Andre (MRC) 27/01/17
						// Chamado: 359924
						// Ajuste : Alterado regra de validação de campo DE : C5_CLIENT PARA : C5_CLIR
						If Empty( M->C5_CLIR )
							MsgInfo("Nessário preenchimento do Cliente Remessa (Cli.Remessa)" + CRLF+CRLF + "Quando Operação Triangular", "AVISO - MT410TOK")
							_lRet := .F.
						Endif

						dbSelectArea("SC5")

					Endif

				Endif

				//Andre (MRC) 04/10/16
				//	Chamado: 354665
				//	Projeto: A003/15 Carteira de Pedido
				//	Descric: Aplicando regras de validação abaixo quando edição da linha do pedido de venda
				If pLinha
					//Andre (MRC) 04/10/16
					//	Chamado: 354665
					//	Projeto: A003/15 Carteira de Pedido
					//	Descric: Verificando se Produto digitado pertence a Tabela de Preço
					If M->C5_CRWTIPO $ "DPVTR"
						dbSelectArea("TRBTabela")
						dbGoTop()
						While !EOF()
							If TRBTabela->ZS_CODPRO = M->C6_PRODUTO

								//Andre (MRC) 24/01/17
								// Chamado..: 359825
								// Descri...: Atribuindo preco de venda originado da tabela de preço Crown a coluna Preço Venda e Preço Unitario
								aCols[ N ][ colPRCVEN ] := TRBTabela->ZS_PRCVEN
								aCols[ N ][ colPRUNIT ] := TRBTabela->ZS_PRCVEN

								lNotFound := .F.
								Exit
							Endif
							dbSkip()
						Enddo

						If SA1->A1_A_TABP == "S"
							If lNotFound
								MsgInfo("Produto não pertence a Tabela de Preço: " + TRBTabela->ZR_CODTAB + CRLF+CRLF + "Contate Depto Comercial", "Aviso - MT410TOK")
								lRet := .F.
								Return .F.
							Endif
						Endif

						//Andre (MRC) 04/10/16
						//	Chamado..: 354665
						//	Projeto..: A003/15 Carteira de Pedido
						//	Descric..: Retornando TES Operação Triangular e validando se a mesma esta preenchida
						//Andre (MRC) 27/01/17
						// Chamado: 359924
						// Ajuste : Alterado regra de validação de campo DE : C5_CLIENT PARA : C5_CLIR
						If !Empty( M->C5_CLIR )
							dbSelectArea("ZZG")
							dbSetOrder( 1 )
							If dbSeek( xFilial("ZZG") + cCliente + cLoja )
								If ZZG->ZZG_A_TRIA == "S" .AND. Empty( ZZG->ZZG_A_TES4 )
									MsgInfo("TES Operacao Triangular não preenchido no Cadastro de Clientes Adicionais", "AVISO - MT410TOK")
									_lRet := .F.
								Else
									If ZZG->ZZG_A_TRIA != "S"
										MsgInfo("Tipo de Pedido definido como Operacao Triangular" + CRLF+CRLF+ "Ajustar Cadastro de Clientes Adicionais", "AVISO - MT410TOK")
										_lRet := .F.
									Else
										//Andre (MRC) 04/10/16
										//	Chamado: 354665
										//	Projeto: A003/15 Carteira de Pedido
										//	Descric: Definindo TES configurada na tabela de preço
										dbSelectArea("SF4")
										dbSetOrder( 1 )
										If dbSeek( xFilial("SF4") + ZZG->ZZG_A_TES4 )
											//Andre (MRC) 04/10/16
											//	Chamado: 354665
											//	Projeto: A003/15 Carteira de Pedido
											//	Descric: Verificando se TES informada atualiza estoque
											If SF4->F4_ESTOQUE = "S" .AND. SB1->B1_TIPO == "PA" .AND. M->C5_CRWTIPO = "T"
												MsgInfo("TES informada na Tabela de Preço: " + TRBTabela->ZR_CODTAB + CRLF+CRLF + "atualiza estoque. Ajustar TES para que não atualize estoque" + CRLF+CRLF + "Contate Depto Comercial", "Aviso - MT410TOK")
												lRet := .F.
												Return .F.
											Endif

											aCols[ N ][ colTES ] := ZZG->ZZG_A_TES4

										Endif

									Endif
								Endif
							Else
								//Andre (MRC) 04/10/16
								//	Chamado: 354665
								//	Projeto: A003/15 Carteira de Pedido
								//	Descric: Definindo TES configurada na tabela de preço

                                If SA1->A1_EST != "EX"
                                   aCols[ N ][ colTES ] := TRBTabela->ZR_A_TES
                                Else
                                   aCols[ N ][ colTES ] := TRBTabela->ZR_A_TES2
                                Endif
							Endif
						Else
							//Andre (MRC) 04/10/16
							//	Chamado: 354665
							//	Projeto: A003/15 Carteira de Pedido
							//	Descric: Definindo TES configurada na tabela de preço
							If M->C5_CRWTIPO == "P"
								aCols[ N ][ colTES ] := TRBTabela->ZR_TESPIA
							Else

                                If SA1->A1_EST != "EX"
                                   aCols[ N ][ colTES ] := TRBTabela->ZR_A_TES
                                Else
                                   aCols[ N ][ colTES ] := TRBTabela->ZR_A_TES2
                                Endif

							Endif
						Endif
					Endif
				Endif
			Endif
		Else
			//Andre (MRC) 17/01/17
			//	Chamado: 359557
			//	Projeto..: A003/15 Carteira de Pedido
			//	Descric..: Valida se Cliente exige Tabela de Preço
			If SA1->A1_A_TABP == "N"
				RecLock("SA1", .F.)
				SA1->A1_TABELA := SPACE( 06 )
				MsUnLock()
				M->C5_TABELA := SPACE( 06 )
			Else
				MsgInfo("Tabela de Preço vigente não encontrada " + CRLF+CRLF + "para o período de digitação do pedido" + CRLF+CRLF + "Contate Depto Comercial", "Aviso - MT410TOK")
				lRet := .F.
			Endif
		Endif
	Endif
Endif

RestArea( aArea )
GetdRefresh()
Return( lRet )