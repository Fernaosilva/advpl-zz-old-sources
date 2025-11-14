#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT103FIM  º Autor ³ Alberto            º Data ³  26/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualizar o campo CDA_IFCOMP para que o registro C197 do   º±±
±±º          ³ SPED Fiscal de Aruma seja gerado corretamente. Essa        º±±
±±º          ³ solucao eh temporaria pois existe chamado em aberto na     º±±
±±º          ³ TOTVS para a solucao definitiva.Chamado 206519 Projeto     º±±
±±º          ³ SPED FISCAL Aruma.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ Data   ³Chamado | Motivo da Alteracao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRicardo Lima³25/06/14³ 299519 ³Grava dados bancarios do fornecedor paraº±±
±±º            ³        ³        ³Visualizacao na geracao de bordero      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRicardo Lima³12/08/14³302798  ³ colocado busca para quando nao exitir  º±±
±±º            ³        ³        ³ a geracao do titulo do SE2             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³06/10/14³ 306464 ³ RETIRADO FILTRO PARA NOTA DO TIPO "N"  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³30/10/14³ 306464 ³ RETIRADO FILTRO DE OPCAO DE CONFIRMA   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³10/12/14³ 310844 ³ GRAVA CENTRO CUSTO DA NOTA NO TITULO   º±±
±±º            ³        ³        ³ CASO O CAMPO FOR VAZIO                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³10/12/14³ 310844 ³ GRAVA DATA DIGITACAO DA NOTA NO TITULO º±±
±±º            ³        ³        ³ CASO O CAMPO FOR VAZIO, CAMPO NOVO NA  º±±
±±º            ³        ³        ³ TABELA SE2, E2_A_DTDIG                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRICARDO LIMA³23/12/14³ 311816 ³ AJUSTE NA GRAVACAO DO CENTRO DE CUSTO  º±±
±±º            ³        ³        ³ DO PEDIDO, GERAVA ERRO                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³EDUARDO TOTV³06/01/17³359059 ³tratamento para exclusao de nota         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³06/02/17³358797 ³Tratamento para nota de devoluçao        ³±±
±±³            ³        ³       ³vinculado ao processo de devolução       ³±±
±±³            ³        ³       ³realizado pela area de assist. tecnica   ³±±
±±³            ³        ³       ³e criacao de NDF contra fornecedor       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³10/05/17³364041 ³Adicionado condicao para baixar  titulo  ³±±
±±³            ³        ³       ³do financeiro somente do tipo PR         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³31/05/17³364345 ³Ajustado codigo para atualizar tabela    ³±±
±±³            ³        ³       ³contendo a nt fiscal de cliente          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³21/08/17³362811 ³Chamado 362811. Protheus 12. Estava      ³±± 
±±³            ³        ³       ³apresentando error.log na chamada do     ³±±
±±³            ³        ³       ³empenho. Comentar GeraOP.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT103FIM()

	Local nOpcao	:= PARAMIXB[1]		// Ricardo Lima - 25/06/2014
	Local nConfirma	:= PARAMIXB[2]		// Ricardo Lima - 25/06/2014
	Local _XAlias	:= GetArea()
	Local _nCC		:= Ascan( aHeader, { |x| AllTrim( x[2] ) == "D1_CC" } )  // RICARDO LIMA - 10/12/14

	//Andre (MRC) 06/02/17 - Chamado : 358797
	//	Descric..: Variavel responsável por atualizar tabela de devolução e se codigo de incidente cria ndf
	LOCAL cNumSE2		:= SPACE( 09 )
	LOCAL nCont			:= 1
	LOCAL cGrupo		:= ""

	LOCAL colD1ARMC		:= Ascan( aHeader, { |x| AllTrim( x[2] ) == "D1_XARMC" } )
	LOCAL colD1PROD		:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_COD"} )
	LOCAL colD1TOTAL	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_TOTAL"} )

	LOCAL aMatSE2 		:= {}
	LOCAL lCompleto		:= .F.

	PRIVATE lMsErroAuto := .F.

	dbSelectArea("CDA")
	If dbSeek( xFilial("CDA")+"E"+SF1->F1_ESPECIE+SF1->F1_FORMUL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
		While !EOF() .AND. CDA_FILIAL+CDA_TPMOVI+CDA_ESPECI+CDA_FORMUL+CDA_NUMERO+CDA_SERIE+CDA_CLIFOR+CDA_LOJA = xfilial("CDA")+"E"+SF1->F1_ESPECIE+SF1->F1_FORMUL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA
			If EMPTY( CDA_IFCOMP )
				RecLock("CDA",.F.)
				CDA_IFCOMP := "000001"
				MsUnlock()
			Endif
			dbSkip()
		Enddo
	Endif

	// Ricardo Lima - 30/10/14
	// Ricardo Lima - 25/06/2014
	If nConfirma = 1  // RICARDO LIMA - 16/12/14
		If nOpcao == 5

			//PROJETO: TOTVS COLABORCAÇÃO
			//CHAMADO: 359059
			//USUARIO: EDUARDO HUBSCH (TOTVS SP)
			//DESCRIC: TRATAMENTO PARA EXCLUSAO DA NOTA

			//FSW - tratamento para exclusao de nota
			U_F0100304()

		Endif

		If nOpcao = 3 .OR. nOpcao = 4   // RICARDO LIMA - 16/12/14
			dbSelectArea("SA2")
			dbSetOrder(1)
			If dbSeek(xFilial("SA2") + SF1->F1_FORNECE + SF1->F1_LOJA )
				dbSelectArea("SE2")
				dbSetOrder(6)
				If dbSeek(xFilial("SE2") + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_SERIE + SF1->F1_DOC ) // Ricardo Lima - 12/08/14 - Chamado: 302798
					RecLock("SE2",.F.)
					SE2->E2_A_BCFOR := SA2->A2_BANCO
					SE2->E2_A_AGFOR := SA2->A2_AGENCIA
					SE2->E2_A_CTFOR := SA2->A2_NUMCON
					MsUnlock()
				Endif
			Endif

			// RICARDO LIMA - 10/12/14
			If DbSeek(xFilial("SE2") + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_SERIE + SF1->F1_DOC )
				If EMPTY(SE2->E2_A_CC)
					RecLock("SE2",.F.)
					// RICARDO LIMA - 23/12/14
					//SE2->E2_A_CC := ALLTRIM(Acols[n,_nCC])
					SE2->E2_A_CC := ALLTRIM( Posicione("SD1", 1, xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA, "D1_CC" ) )
					MsUnlock()
				Endif
				// RICARDO LIMA - 16/12/14
				RecLock("SE2",.F.)
				SE2->E2_A_DTDIG := SF1->F1_DTDIGIT  // RICARDO LIMA - 16/12/14
				MsUnlock()
			Endif

			//Andre (MRC) 06/02/17 - Chamado..: 358797
			//	Descric..: Atualizando Tabela Devolução, campo ZA4->ZA4_OKNFE e ZA4->ZA4_STATUS. Dessa forma o processo de devolução fica indisponivel para utilização
			If cTipo == "D" .AND. Alltrim( FunName() ) == "MATA103" .AND. cFormul = "N"
				For nCont := 1 TO LEN( aCols )

					lCompleto	:= .T.
					cGrupo 		:= GetAdvFVal("SB1", "B1_GRUPO", xFilial("SB1") + aCols[ nCont ][ colD1PROD ], 1, "" )

					dbSelectArea("SBM")
					dbSetOrder( 1 )
					If dbSeek( xFilial("SBM") + cGrupo )
						If SBM->BM_A_TIPO $ "L|T"
							dbSelectArea("ZA4")
							dbSetOrder( 1 )
							If dbSeek( xFilial("ZA4") + aCols[ nCont ][ colD1ARMC ] )

								//Chamado : 364345 - Data : 31/05/17
								//Atualizando campo que informa que nota fiscal cliente já foi relacionada ao processo de devolução
								dbSelectArea("ZB8")
								dbSetOrder( 2 )
								If dbSeek( xFilial("ZB8") + aCols[ nCont ][ colD1ARMC ] + cNFISCAL )
									If RecLock("ZB8", .F. )
										ZB8->ZB8_OK = "1"				//{1=Nf já utilizada ; 2=Nf não utilizada}
										MsUnLock()
									Endif

									//Verificando se todas as notas do cliente já foram utilizadas para o processo de devolução
									dbSelectArea("ZB8")
									dbSetOrder( 1 )
									If dbSeek( xFilial("ZB8") + aCols[ nCont ][ colD1ARMC ] )
										While !EOF() .AND. ZB8->ZB8_FILIAL = ZA4->ZA4_FILIAL .AND. ZB8->ZB8_CODIGO = aCols[ nCont ][ colD1ARMC ]
											If ZB8->ZB8_OK = "2"		//{1=Nf já utilizada ; 2=Nf não utilizada}
												lCompleto := .F.
											Endif

											dbSelectArea("ZB8")
											dbSkip()
										Enddo

										//Atualizando Status Devolucao
										If lCompleto
											If RecLock("ZA4", .F.)
												ZA4->ZA4_OKNFE	:= "1"
												ZA4->ZA4_STATUS	:= "5"
												MsUnlock()
											Endif
										Endif
									Endif

								Endif

								//Andre (MRC) 06/02/17 - Chamado..: 358797
								//	Descric..: Verifica se o codigo de incidente gera ndf
								dbSelectArea("ZA3")
								dbSetOrder( 1 )
								If dbSeek( xFilial("ZA3") + ZA4->ZA4_CODINC )
									If ZA3->ZA3_GNDF == "1" .AND. !Empty( ZA4->ZA4_CODFOR )
										//Andre (MRC) 06/02/17 - Chamado..: 358797
										//	Descric..: Verifica no parâmetro se habilita a geração do título no financeiro tipo NDF
										If GetMV("CE_GERNDF")

											lMsErroAuto := .F.
											cNumSE2		:= U_CRWCBV03()
											aMatSE2		:= {}

											aMatSE2 := { { "E2_FILIAL"		, xFilial("SE2")																				, NIL }, ;
														 { "E2_PREFIXO"		, SF1->F1_SERIE																					, NIL }, ;
											             { "E2_NUM"			, SF1->F1_DOC																					, NIL }, ;
											             { "E2_PARCELA"		, "0"																							, NIL }, ;
											             { "E2_FORNECE"		, ZA4->ZA4_CODFOR																				, NIL }, ;
											             { "E2_LOJA"		, ZA4->ZA4_LOJFOR																				, NIL }, ;
											             { "E2_NOMFOR"		, GetAdvFVal("SA2", "A2_NREDUZ", xFilial("SA2") + ZA4->ZA4_CODFOR + ZA4->ZA4_LOJFOR, 1, "" )	, NIL }, ;
											             { "E2_NATUREZ"		, GetAdvFVal("SA2", "A2_NATUREZ", xFilial("SA2") + ZA4->ZA4_CODFOR + ZA4->ZA4_LOJFOR, 1, "" )	, NIL }, ;
											             { "E2_TIPO"		, "NDF"																							, NIL }, ;
											             { "E2_EMISSAO"		, dDataBase																						, NIL }, ;
											             { "E2_VENCTO"		, ( SE1->E1_VENCTO + 15 )																		, NIL }, ;
											             { "E2_VENCREA"		, DataValida( SE1->E1_VENCTO + 15 )																, NIL }, ;
											             { "E2_VALOR"		, aCols[ nCont ][ colD1TOTAL ]																	, NIL }, ;
											             { "E2_HIST"		, "NDF Criado Autom. pelo Processo Devolução " + ZA4->ZA4_CODIGO								, NIL }, ;
											             { "E2_ORIGEM"		, "MATA100"																						, NIL }, ;		//NECESSÁRIO CASO SEJA EXCLUIDO A NOTA A NDF AUTOMATICAMENTE TB SERA ESTORNADA
											             { "E2_A_CC"		, GetMV("CE_CCNDF")																				, NIL }, ;
											             { "E2_DIVERG"		, "N"																							, NIL } }

											MsExecAuto( { |x,y| FINA050(x, y) }, aMatSE2, , 3)		// 3 - Inclusao, 4 - Alteração, 5 - Exclusão

											If lMsErroAuto
											    MostraErro()
											Endif
										Endif
									Endif
								Endif

								//Andre (MRC) - Chamado: 364041 - Data : 10/05/17
								//Baixando título provisório para substituição ao título real gerado a partir da digitação da nota fiscal de devolução
								//Foi necessario realizar este tipo de atualização devido a forma que é tratado caso seja utilizado a função FA040Subst
								//  A função acaba baixando o titulo gerando contabilização e movimento financeiro. Não sendo possível tal operação
								//  para não prejudicar as movimentações financeiras
								dbSelectArea("SE1")
								dbSetOrder( 1 )
								If dbSeek( xFilial("SE1") + ZA4->ZA4_SERIE + ZA4->ZA4_NUM + ZA4->ZA4_PARCEL + MVPROVIS )
									If SE1->E1_STATUS != "B"
										If RecLock("SE1", .F.)
											SE1->E1_BAIXA	:= dDatabase
											SE1->E1_MOVIMEN	:= dDatabase
											SE1->E1_SALDO	:= 0
											SE1->E1_STATUS	:= "B"
											SE1->E1_A_DIVER	:= " "
											MsUnLock()
										Endif
									Endif
								Endif
							Endif
						Endif
					Endif
				Next
			Endif

		Endif
	Endif

	//Chama Funcao para gerar as Ops Intermediarias/Empenhos pois no Protheus 11 nao funciona mais o AUTEXPLODE
	//As OP's podem ter sido geradas nos PE's SF1100I e/ou SD1100I
	//U_GeraEmpOP(.F.)  - Alex Borges - 21/08/2017 - Chamado:362811

	RestArea(_xAlias)

Return