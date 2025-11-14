#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT410TOK ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 31/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Ponto de entrada no confirmacao de pedidos que valida TES e³±±
±±³          ³ CFOP X Tipo do Pedido								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Faturamento - Pedidos de Venda - Chamado: 228639			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³06/11/12³Chamado 240063-Incluida validacao para nao    ³±±
±±³               ³        ³utilizacao do TIPO B para TES que gerem       ³±±
±±³               ³        ³duplicata.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³23/07/14³ LIBERACAO PARA NOTA DE COMPLEMENTO DE IPI,   ³±±
±±³               ³        ³ ICM E DE PRECO  PARA                         ³±±
±±³               ³        ³ ENTRADA COM TES QUE GERA DUPLICATA.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³23/07/14³ retirado a alteração para incluir pedido     ³±±
±±³CH: 301844     ³        ³ de complemento com tes que gera financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Gilberto       ³08/07/2015³ retirado cfop 556 chamado 324832           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³08/12/15³CH:336887, VALIDA SE A TABELA DE PRECO ESTA   ³±±
±±³			      ³		   ³           APROVADA.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³18/10/16³354665, Adicionando FunName para não validar  ³±±
±±³			      ³		   ³ tabela de preco quando o ponto de entrada    ³±±
±±³			      ³		   ³ for acionado de outro lugar                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³18/10/16³354665, Adicionando validação Deposito        ³±±
±±³			      ³		   ³ Fechado quando preenchido Operação = D       ³±±
±±³			      ³		   ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³18/10/16³354665, Adicionando validação Triangular      ³±±
±±³			      ³		   ³ quando preenchido Operação = T, sera         ³±±
±±³			      ³		   ³ solicitado preenchimento do campo            ³±±
±±³			      ³		   ³ Cli.Entrega C5_CLIENT                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Andre (MRC)   ³17/01/17³359557 ³ Ajuste da condição da tabela de preço³±±
±±³               ³        ³       ³ Verificar se o mesmo necessita de    ³±±
±±³               ³        ³       ³ tabela                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Andre (MRC)   ³27/01/17³359924 ³ Trocado validação de campo C5_CLIENT ³±±
±±³               ³        ³       ³ para C5_CLIR                         ³±±
±±³               ³        ³       ³                                      ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function MT410TOK()

	//Variaveis Locais
	LOCAL _aAreaAnt		:= GetArea()
	LOCAL _aAreaSF4		:= SF4->(GetArea() )
	LOCAL _lRet			:= .T.
	LOCAL _cTpPed		:= M->C5_TIPO
	LOCAL _cPlaca		:= M->C5_A_PLACA
	LOCAL _cUFPlaca		:= M->C5_A_UFP
	LOCAL _cTabPreco	:= M->C5_TABELA  // RICARDO LIMA - 08/12/15
	LOCAL _cCodCli		:= M->C5_CLIENTE // RICARDO LIMA - 08/12/15
	LOCAL _cLoja		:= M->C5_LOJACLI // RICARDO LIMA - 08/12/15
	LOCAL _cCfVld		:= "201/202/553/410/412/413/660/661/662"						//Gilberto Franco Junior - Retirada do CFOP 556 - Chamado: 324832
	LOCAL _nPosTes		:= AScan( aHeader, {|x| Upper( AllTrim( x[2] ) ) == "C6_TES" } )
	LOCAL _nPosCfop		:= AScan( aHeader, {|x| Upper( AllTrim( x[2] ) ) == "C6_CF" } )
	LOCAL _nPosVALOR	:= AScan( aHeader, {|x| Upper( AllTrim( x[2] ) ) == "C6_VALOR" } )
	LOCAL _nPosPRCVEN	:= AScan( AHeader, {|x| Upper( AllTrim( x[2] ) ) == "C6_PRCVEN" } )
	LOCAL _lTES			:= .T.

	//Andre (MRC) 04/10/16
	//	Chamado..: 354665
	//	Projeto..: A003/15 Carteira de Pedido
	//	Descric..: Criação de variaveis para utilização no Projeto Carteira de Pedidos
	LOCAL cDeposito		:= GetMv("CE_DEPOSIT")
	LOCAL cBlqCred		:= ""
	LOCAL nTotalVenda	:= 0

	//Nao executa se o pedido estiver sendo cadastrado por outra rotina ou se for Exclusao
	If Alltrim( FunName() ) == "MATA410" .AND. ParamIXB[1] <> 1

		For _nI := 1 TO LEN( aCols )

			//Nao verifica linhas deletadas
			If aCols[ _nI, LEN( aHeader ) + 1 ] <> .T.

				//Posiciona TES
				dbSelectArea("SF4")
				dbSetOrder(1)
				If dbSeek( xFilial("SF4") + aCols[_nI,_nPosTes] ) .AND. SF4->F4_DUPLIC == "S" //Se gera Financeiro
					If SubStr( aCols[ _nI, _nPosCfop ], 2, 3 ) $ _cCfVld //Se CFOP eh de devolucao
						If _cTpPed <> "D" // Ricardo Lima - 14/08/2014 retirado a alteração para incluir pedido de complemento com tes que gera financeiro //Se o tipo do pedido eh diferente de devolucao, RICARDO LIMA - 23/07/14 - e complemento de ipi, icm e preco
							_lRet := .F.
							Aviso("Tipo Inválido", "Tipo de Pedido Inválido. Favor Verificar !!!", {"Ok"} )
							Exit
						EndIf
					EndIf
					//Alberto- 06/11/12- Nao permitir pedido de venda que gere duplicada quando o tipo do pedido for "B"  (Utiliza fornecedor)
					If _cTpPed ="B"
						_lRet := .F.
						Aviso("Tipo Inválido", "Tipo de Pedido Inválido para TES que gera duplicata. Favor Verificar !!!", {"Ok"} )
						Exit
					EndIf

					nTotalVenda := nTotalVenda + aCols[ _nI, _nPosVALOR ]

				EndIf

				//Valida Placa e UF da placa
				If !Empty( _cPlaca ) .AND. Empty( _cUFPlaca )
					_lRet := .F.
					Aviso("UF Placa", "Favor informar a UF da placa !!!", {"Ok"} )
				ElseIf Empty( _cPlaca ) .AND. !Empty( _cUFPlaca )
					_lRet := .F.
					Aviso("Placa", "Favor informar a placa !!!", {"Ok"} )
				EndIf

				//Andre (MRC) 04/10/16
				//	Chamado..: 354665
				//	Projeto..: A003/15 Carteira de Pedido
				//	Descric..: Valida se o campo CF foi preenchido
				If Empty( aCols[ _nI, _nPosCfop ] ) .AND. _cTpPed = "N"
					MsgStop("Classificação Fiscal não preenchido. Prescionar ENTER no campo TES", "AVISO - MT410TOK")
					_lTES := .F.
				Endif

			EndIf

		Next

		//Andre (MRC) 04/10/16
		//	Chamado: 354665
		//	Projeto: A003/15 Carteira de Pedido
		//	Descric: Realizando Análise de Regra Financeira informando o usuário que possivelmente tera problema no faturamento
		//           Não sera impeditivo de digitação do pedido
		If nTotalVenda > 0 .AND. _cTpPed = "N"

			lCredOk := MaAvalCred( _cCodCli, _cLoja, nTotalVenda, M->C5_MOEDA, .T., @cBlqCred )

			If !lCredOk
				If cBlqCred == "04"
					MsgInfo("Cliente com Limite de Crédito vencido" + CRLF+CRLF + "Contate Depto Comercial para liberação", "AVISO - MT410TOK")
				Else
					MsgInfo("Valor excede o Limite de Crédito do Cliente" + CRLF+CRLF + "Contate Depto Comercial para liberação", "AVISO - MT410TOK")
				Endif
			Endif
		Endif


		//Andre (MRC) 04/10/16
		//	Chamado..: 354665
		//	Projeto..: A003/15 Carteira de Pedido
		//	Descric..: Validando dados dependendo da Operação realizada na digitação do pedido.
		//             Operação CROWN = "T - Triangular", será obrigatório a digitação do Cliente Triangular "C5_CLIR"
		//             Operação CROWN = "D - Deposito Fechado/OnSite", será obrigatório a digitação do Dep. Fechado e Cliente Final
		//             Operação CROWN = "P - Deposito Externo/PIA", será obrigatório a digitação do Dep. Fechado e Operador Logístico
		If M->C5_CRWTIPO = "D" .AND. _cTpPed = "N"			//Operação CROWN = "D - Depósito Fechado/OnSite"
			If Empty( SA1->A1_A_FATUR )
				MsgInfo("Cadastro de Cliente incompleto" + CRLF+CRLF + "Preencher Cliente Depóstio Fechado/OnSite", "AVISO - MT410TOK")
				_lRet := .F.
			Else
				M->C5_DEPOSIT := SA1->A1_DEPFECH
				If Empty( M->C5_DEPOSIT )
					MsgInfo("Depósito Fechado não informado" + CRLF+CRLF + "Necessário informar um Depósito Fechado/OnSite válido", "AVISO - MT410TOK")
					_lRet := .F.
				Else
					If M->C5_DEPOSIT != SA1->A1_DEPFECH
						If !M->C5_DEPOSIT $ cDeposito	//TODO:validar junto a logistica essa necessidade. verificar se não pode buscar somente do cadastro do cliente
							MsgInfo("Depósito Fechado/OnSite diferente do configurado no Cadastro do Cliente" + CRLF+CRLF + "Contate o Depto Comercial", "AVISO - MT410TOK")
							_lRet := .F.
						Else
							_lRet := .T.
						Endif
					Else
						_lRet := .T.
					Endif
				Endif
			Endif
		ElseIf M->C5_CRWTIPO = "P" .AND. _cTpPed = "N"		//Operação CROWN = "P - Depósito Externo/PIA"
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
		ElseIf M->C5_CRWTIPO = "T" .AND. _cTpPed = "N"		//Operação CROWN = "T - Operação Triangular"
			//Andre (MRC) 27/01/17
			// Chamado: 359924
			// Ajuste : Alterado regra de validação de campo DE : C5_CLIENT PARA : C5_CLIR
			If Empty( M->C5_CLIR )
				MsgInfo("Operação Triangular" + CRLF + CRLF + " Necessário informar campo Cli.Remessa", "AVISO - MT410TOK")
				_lRet := .F.
			Endif
		Endif


		//RICARDO LIMA - 08/12/15 - Adicionado validação da tabela de preço
		//Andre (MRC) 04/10/16
		//	Chamado..: 354665
		//	Projeto..: A003/15 Carteira de Pedido
		//	Descric..: Adicionado validação do funname para executar função ValidaTabela somente através da chamada do MATA410 - Ped. Venda
		If Alltrim(FunName()) == "MATA410" .AND. _cTpPed = "N" .AND. INCLUI
			If !Empty( _cTabPreco )
				_lRet := ValidaTabela(_cTabPreco, _cCodCli, _cLoja)
			Endif
		Endif

		//Andre (MRC) 17/01/17
		//	Chamado..: 359557
		//	Projeto..: A003/15 Carteira de Pedido
		//	Descric..: Valida se Cliente exige Tabela de Preço
		If SA1->A1_A_TABP == "S" .AND. Empty( M->C5_TABELA ) .AND. _cTpPed = "N"
			MsgStop("Cliente exige utilização da Tabela de Preco. Verifique o campo Tabela", "AVISO - MT410TOK")
			_lRet := .F.
		Endif

		//Andre (MRC) 04/10/16
		//	Chamado..: 354665
		//	Projeto..: A003/15 Carteira de Pedido
		//	Descric..: Validando se foi preenchido o cliente de remessa para operação triangular
		//Andre (MRC) 27/01/17
		// Chamado: 359924
		// Ajuste : Alterado regra de validação de campo DE : C5_CLIENT PARA : C5_CLIR
		If Empty( M->C5_CLIR ) .AND. M->C5_CRWTIPO == "T"		//Operação CROWN = "T - Triangular"
			MsgInfo("Nessário preenchimento do Cliente Remessa (Cli.Remessa)" + CRLF+CRLF + "Quando Operação Triangular", "AVISO - MT410TOK")
			_lRet := .F.
		Endif

	Endif

	//Andre (MRC) 04/10/16
	//	Chamado..: 354665
	//	Projeto..: A003/15 Carteira de Pedido
	//	Descric..: Valida se o campo CF foi preenchido
	If !_lTES
		_lRet := .F.
	Endif

	RestArea( _aAreaSF4 )
	RestArea( _aAreaAnt )

Return( _lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidaTabelaºAutor  ³Luiz Alberto      º Data ³  21/03/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida Tabela                                              º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³        ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function ValidaTabela(_cTab,_cCodCli,_cLoja)

	Local _cret		:= .T.
	Local _cTabPre	:= ""
	Local _cCliDF	:= ""
	Local _cLojaDF	:= ""
	Local _cQueryN	:= ""
	Local nProxOE	:= 0

	DbSelectArea("SA1")
	DbSetOrder(1)
	IF DbSeek( xFilial("SA1") + _cCodCli + _cLoja )

		If SELECT( "TRBNUM")<>0
			TRBNUM->(DbCloseArea())
		EndIf

		_cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB FROM " + RetSqlName("SZR") + " ZR, " + RetSqlName("SZS") + " ZS"
		_cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
		_cQueryN  += " AND   ZR.D_E_L_E_T_ = ' '"

		//Esse campo identifica se o cliente é um deposito on site
		//Nesse caso deve ser utilizada a tabela de preco do cliente identificado nesse campo
		If empty(SA1->A1_A_FATUR)
			_cQueryN  += " AND   ZR_CLIENTE = '" + SA1->A1_COD + "'"
			_cQueryN  += " AND   ZR_LOJACLI = '" + SA1->A1_LOJA + "'"
		Else
			_cCliDF  := substr(SA1->A1_A_FATUR,1,6)
			_cLojaDF := substr(SA1->A1_A_FATUR,7,2)
			_cQueryN += " AND   ZR_CLIENTE = '"+_cCliDF+"'"
			_cQueryN += " AND   ZR_LOJACLI = '"+_cLojaDF +"'"
		Endif
		_cQueryN  += " AND    SubStr(ZR_DATADE,1,6) <= '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'"
		_cQueryN  += " AND    SubStr(ZR_DATAATE,1,6) >= '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'"
		_cQueryN  += " AND   ZR_CODTAB = ZS_CODTAB "
		_cQueryN  += " AND   ZS_CODTAB = '" + _cTab + "'"
		_cQueryN  += " AND   ZR_STATUS = 'A' "
		_cQueryN  += " AND   ZS.D_E_L_E_T_ <> '*' "
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
		_cTabPre  := TRBNUM->ZR_CODTAB

		If Empty(_cTabPre)
			Alert("Tabela de Preço não Encontrada ou Não Aprovada, Consulte o Setor Comercial!!!")
			_cRet := .F.
		Endif
	Endif

Return(_cRet)