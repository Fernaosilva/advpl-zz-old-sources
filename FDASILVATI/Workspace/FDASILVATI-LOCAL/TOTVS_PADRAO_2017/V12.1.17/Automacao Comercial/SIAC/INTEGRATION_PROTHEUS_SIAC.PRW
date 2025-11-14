#INCLUDE "DEF_INTEGRATION_PROTHEUS_SIAC.CH"
#INCLUDE "STR_INTEGRATION_PROTHEUS_SIAC.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"

#DEFINE LOG 1
#DEFINE XML 2

#DEFINE PATH_XML "\SIAC_XML\"
#DEFINE PATH_LOG "\SIAC_LOG\"
	
WsService INTEGRATION_PROTHEUS_SIAC Description 'Integracao Protheus x SIAC'
	WsData preSale		   	  			As StructPreSale			OPTIONAL	// [consultaPreVenda / executarBaixaPreVenda] Estrutura de Pre-venda
	WsData preSalesView	 	  			As RetPreSales				OPTIONAL	// [consultaPreVenda] Retorno de pre-venda
	WsData retorno		 	  			As StRetornoTransacao		OPTIONAL	// [executarBaixaPreVenda]Retorno de transacao pre-venda
	WsData codLoja			   			As Integer					OPTIONAL	// [consultaCliente] Codigo da Loja
	WsData tipoDocumento	  			As Integer					OPTIONAL	// [consultaCliente] Tipo de documento
	WsData cgcCli			  			As String					OPTIONAL	// [consultaCliente] CPF do cliente
	WsData empconv			   			As Integer					OPTIONAL	// [consultaCliente] Codigo da empresa conveniada
	WsData customerView		   			As ReturnCustomer			OPTIONAL	// [consultaCliente] Objeto de retorno do cliente
	WsData codEmpresa					As String								// [consultaCliente] Grupo de Empresa para abertura do ambiente WS
	WsData codFilial					As String								// [consultaCliente] Filial para abertura do ambiente WS
	WsData listaCupom	   	  			As StCupons								// [enviarVenda] Lista de cupons fiscais
	WsData listaRecebto	   	   			As StRecebimentos						// [enviarRecebimento] Lista de recebimentos
	WsData listaRecarga	  	  			As StRecargas							// [enviarRecargaCelular] Lista de recargas de celualares
	WsData listaSangria	  	   			As StSangrias							// [enviarSangria] Lista de sangrias de caixa
	WsData listaEstornoRecbto 			As StEstornosRecebimentos				// [estornoRecebimento] Lista de estornos de recebimentos
	WsData listaRetorno					As StRetornos				   			// [Retorno] Lista de retornos
	WsData retTransacao		   			As StRetornoTransacao		   			// [Retorno Transacao] Estrutura de retorno da transacao
	WsData listaEntradaNumerario		As StEntradasNumerarios		   			// [Entrada de Numerario] Lista de suprimentos de caixa
	WsData listaReducaoZ				As StReducoesZ							// [Reducao Z] Lista de Reducoes Z

	WsMethod consultaCliente			Description 				  			'Consulta Clientes'
	WsMethod consultaPreVenda			Description 							'Consulta PreVenda'
	WsMethod executarBaixaPreVenda		Description		 						'Baixa Pre-Vendas/Orcamento'
	WsMethod enviarVenda				Description 							'Importa Venda do SIAC Store'
	WsMethod enviarRecebimento			Description 							'Importa Recebimentos do SIAC Store'
	WsMethod enviarRecargaCelular		Description 							'Importa Recarga de Celular'
	WsMethod enviarEstornoRecebimento	Description 							'Importa Estornos de Recebimentos'
	WsMethod enviarSangria				Description 							'Importa Sangria do SIAC Store'
	WsMethod enviarEntradaNumerario		Description 							'Importa Reforco de Caixa do SIAC Store'
	WsMethod enviarReducaoZ				Description 							'Importa Reducao Z do SIAC Store'
EndWsService


//--------------------------------------------------------
/*/{Protheus.doc} consultaCliente
Metodo responsavel em retornar os dados do cliente ao SIAC. Este metodo e executado diretamente do PDV, para identificacao do cliente
@param   cgcCli		CPF/CNPJ do cliente
@param   empConv	Indica se e empresa conveniada (nao usado)
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  retornoCliente		Estrutura RetornoCliente
@obs     Se o cliente nao for encontrado, o SIAC utilizara o cliente default
/*/
//--------------------------------------------------------
WSMethod consultaCliente WSReceive cgcCli, empConv, codEmpresa, codFilial WSSend customerView WSService INTEGRATION_PROTHEUS_SIAC

Local nRet		:= 0	// retorno da funcao LjBuscaCliente
Local lEnable	:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::codEmpresa, ::codFilial)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Realiza o tratamento do parametro e verifica se o cliente|
	//| existe. Se nao existir, posiciona no cliente padrao		|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := LJBuscaCliente(::cgcCli)

	If nRet = 0
		LjSIACWrite(STR0006) //"Preparar para validar o cliente"
		If LJValidaCliente()
			::customerView:CUSTOMER	:= LJGetCliente()
			::customerView:RETORNO 	:= LoadORetTrn(0, STR0007) //"Cliente localizado"
		Else
			LjSIACWrite(STR0010) //"Cliente não validado"
			::customerView:RETORNO := LoadORetTrn(19, STR0010)
		EndIf
	ElseIf nRet = 1
		LjSIACWrite(STR0106) //"Cliente Não Localizado"
		::customerView:RETORNO := LoadORetTrn(19, STR0106)
	Else
		LjSIACWrite(STR0011)	//"Cliente requisitado e cliente padrão não localizados"
		::customerView:RETORNO := LoadORetTrn(19, STR0011)
	EndIf
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	::customerView:RETORNO := LoadORetTrn(10, STR0002) //"Integração Protheus x SIAC desabilitada"
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} consultaPreVenda
Metodo responsavel em retornar os dados de um orcamento ao SIAC
@param   preVenda	Estrutura StPreVenda 
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  retornoPreVenda	Estrutura StRetornoPreVenda carregada com os dados do orcamento
/*/
//--------------------------------------------------------
WsMethod consultaPreVenda WsReceive preSale WsSend preSalesView WsService INTEGRATION_PROTHEUS_SIAC

Local nTamL1Num	:= 0	// Tamanho do campo L1_NUM
Local lEnable	:=.F.	// indica se a Integracao Protheus x SIAC esta ativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Multiplicamos os campos referentes a valores e quantidades, devido a uma caracteristica|
//|  do SIAC. Porem segundo o Claudio, isso logo deixara de ser uma caracteristica.		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::preSale:CODEMPRESA, ::preSale:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta habilitada
lEnable := LJCheckIntegracaoAtiva()

If lEnable

	nTamL1Num	:= TamSX3("L1_NUM")[1]	//Tamanho do campo L1_NUM

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos atributos chaves|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::preSale:ORCAMENTO	:= StrZero(::preSale:ORCAMENTO	, nTamL1Num)
	
	DbSelectArea("SL1")
	SL1->( DbSetOrder(1) )	//L1_FILIAL + L1_NUM
	
	//Registro no log o Alias|IndexOrd|Index Key
	LjSIACWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (::preSale:CODFILIAL + ::preSale:ORCAMENTO) )
	
	If SL1->( DbSeek(::preSale:CODFILIAL + ::preSale:ORCAMENTO) )

		//verifica se o orcamento eh valido
		If LJValidaOrcamento()
		
			DbSelectArea("SL2")
			SL2->( DbSetOrder(1) )	//L2_FILIAL + L2_NUM
			SL2->( DbGoTop() )

			//Registro no log o Alias|IndexOrd|Index Key
			LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (::preSale:CODFILIAL + ::preSale:ORCAMENTO) )
		
			If SL2->( DbSeek(::preSale:CODFILIAL + ::preSale:ORCAMENTO) )
				//Carga do RetornoPreVenda
				::preSalesView := LJLoadPreVenda(::preSalesView)
				LjSIACWrite(STR0013) //"Orçamento carregado com sucesso"
				::preSalesView:RETORNO := LoadORetTrn(0, STR0013)
			Else
				LjSIACWrite(STR0004)	//"Registro não localizado"
				LjSIACWrite(STR0015)	//"Os Itens do orçamento não foram encontrados"
				::preSalesView:RETORNO := LoadORetTrn(3, STR0015)
			EndIf
		Else
			LjSIACWrite(STR0014) //"Orçamento não validado"
			::preSalesView:RETORNO := LoadORetTrn(3, STR0014)
		EndIf
	Else
		LjSIACWrite(STR0004)	//"Registro não localizado"
		LjSIACWrite(STR0016) 	//"Orçamento não localizado"
		::preSalesView:RETORNO := LoadORetTrn(3, STR0016)
	EndIf
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	::preSalesView:RETORNO := LoadORetTrn(3, STR0002)	//"Integracao Protheus x SIAC desabilitada"
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} executarBaixaPreVenda
Funcao responsavel em efetuar a baixa da pre-venda assim que finalizada no PDV
@param   preSale	Estrutura de venda - StructPreSale
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  retorno	Objeto da estrutura Retorno
@obs	 Se o orcamento for efetivado, esse metodo somente grava alguns campos para que o orcamento nao esteja mais disponivel ate que a venda seja enviado pelo metodo enviarVenda.
/*/
//--------------------------------------------------------
WsMethod executarBaixaPreVenda WsReceive preSale WsSend retorno WsService INTEGRATION_PROTHEUS_SIAC

Local nTamL1Num	:= 0	// Tamanho do campo L1_NUM
Local nTamL1Doc	:= 0	// Tamanho do campo L1_DOC
Local nTamLGCod	:= 0	// Tamanho do campo LG_CODIGO
Local lEnable	:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::preSale:CODEMPRESA, ::preSale:CODFILIAL)

LjSIACWrite( STR0001 + ProcName(0) ) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable

	nTamL1Num	:= TamSX3("L1_NUM")[1]		// Tamanho do campo L1_NUM
	nTamL1Doc	:= TamSX3("L1_DOC")[1]		// Tamanho do campo L1_DOC
	nTamLGCod	:= TamSX3("LG_CODIGO")[1]	// Tamanho do campo LG_CODIGO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento dos atributos chaves|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::preSale:ORCAMENTO	:= StrZero(::preSale:ORCAMENTO, nTamL1Num)
	::preSale:COO		:= LJTransformaValor(::preSale:COO, "COO") 
	::preSale:PDV		:= Strzero(::preSale:PDV, nTamLGCod)
	::preSale:DATAMOV 	:= LJTransformaValor(::preSale:DATAMOV, "DDMMYY")
	
	DbSelectArea("SL1")
	SL1->( DbSetOrder(1) ) //L1_FILIAL + L1_NUM
	
	//Registro no log o Alias|IndexOrd|Index Key
	LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (::preSale:CODFILIAL + ::preSale:ORCAMENTO) )

	If SL1->( DbSeek(::preSale:CODFILIAL + ::preSale:ORCAMENTO) )
		If ( Empty(L1_DOC) .AND. Empty(L1_SERIE) )
			Begin Transaction
				If RecLock("SL1",.F.)
					SL1->L1_TIPO       	:= "V"
					SL1->L1_SERIE      	:= "TMP" //a serie real sera atribuida no metodo enviarVenda
					SL1->L1_DOC    		:= ::preSale:COO
					SL1->L1_ESTACAO		:= ::preSale:PDV
					SL1->L1_EMISNF		:= ::preSale:DATAMOV
					SL1->( MsUnLock() )
	
					LjSIACWrite(STR0019) //"Orçamento finalizado com sucesso"
					::RETORNO := LoadORetTrn(0, STR0019)
				Else
					LjSIACWrite(STR0020) //"Falha ao tentar reservar o registro"
					::RETORNO := LoadORetTrn(3, STR0020)
				EndIf
			End Transaction
		Else
			LjSIACWrite(STR0018) //"Orçamento já finalizado"
			::RETORNO := LoadORetTrn(3, STR0018)
		EndIf
	Else
		LjSIACWrite(STR0004)	//"Registro não localizado"
		LjSIACWrite(STR0016)	//"Orçamento não localizado"
		::RETORNO := LoadORetTrn(3, STR0016)
	EndIf
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	::RETORNO := LoadORetTrn(10, STR0002) //"Integração Protheus x SIAC desabilitada"
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} enviarVenda
Metodo responsavel por importar vendas do SIAC
@param   listaCupom	Lista de estruturas de cupons fiscais
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  .T.	Sempre verdadeiro (fixo). Utilizado para saber se o metodo foi executado por completo
/*/
//--------------------------------------------------------
WsMethod enviarVenda WsReceive listaCupom WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local nTamL1Fil		:= 0	// Tamanho do campo no SX3
Local nTamL1Doc		:= 0	// Tamanho do campo no SX3
Local nTamLGCod		:= 0	// Tamanho do campo no SX3
Local nTamLGCro		:= 0	// Tamanho do campo no SX3
Local nTamL1Ven 	:= 0	// Tamanho do campo no SX3
Local nTamLFSiac	:= 0	// Tamanho do campo no SX3
Local cSeek	   		:= ""	// Chave do dbSeek
Local lVenda   		:= .T.	// Indica se e uma venda ou um cancelamento de cupom
Local lRet	   		:= .F. 	// Retorno da funcao
Local nI	   		:= 0	// Contador do For
Local nX	   		:= 0	// Contador do For do aLK9
Local nY	   		:= 0    // Contador do For do aStructLK9
Local nZ			:= 0	// Contador de formas de pagamento
Local aLK9	  		:= {}	// Contem os dados da tabela LK9 (Logs Anvisa)
Local aLK9Aux  		:= {}	// Array auxiliar para preenchimento do aLK9
Local aStructLK9	:= {}	// Estrutura da tabela LK9
Local lEnable		:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet:= {}		// Informacoes que pertencem ao objeto de retorno
Static lSBZ		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaCupom:CODEMPRESA, ::listaCupom:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable
	//carregamos a variavel estatica lSBZ, pois AliasIndic degrada a performance
	lSBZ := AliasIndic("SBZ")
	
	nTamL1Fil	:= TamSX3("L1_FILIAL")[1]
	nTamL1Doc	:= TamSX3("L1_DOC")[1]
	nTamLGCod   := TamSX3("LG_CODIGO")[1]
	nTamLGCro	:= TamSX3("LG_CRO")[1]
	nTamL1Ven   := TamSX3("L1_VEND")[1]
	nTamLFSiac	:= TamSX3("LF_CODSIAC")[1]
	
	//Validacoes do webservice funcionam conforme o modulo SIGALOJA
	nModulo 	:= 12 
	
	For nI := 1 To Len(::listaCupom:CUPONS)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega o array estatico aDadosRet para ser utilizado no objeto Retorno|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LoadARet(::listaCupom:CUPONS[nI]:CABCUPOM)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos atributos chaves³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		::listaCupom:CUPONS[nI]:CABCUPOM:NUMSEQOPERACAO 				:= LJTransformaValor(::listaCupom:CUPONS[nI]:CABCUPOM:NUMSEQOPERACAO	, "COO"		)
		::listaCupom:CUPONS[nI]:CABCUPOM:NUMTERMINAL					:= StrZero(::listaCupom:CUPONS[nI]:CABCUPOM:NUMTERMINAL				, nTamLGCod	)
		::listaCupom:CUPONS[nI]:CABCUPOM:CODOPERADOR					:= StrZero(::listaCupom:CUPONS[nI]:CABCUPOM:CODOPERADOR				, nTamLFSiac)
		::listaCupom:CUPONS[nI]:CABCUPOM:DATAMOVTO						:= LJTransformaValor(::listaCupom:CUPONS[nI]:CABCUPOM:DATAMOVTO		, "AAAA-MM-DD")
		::listaCupom:CUPONS[nI]:CABCUPOM:DTHRFIMVENDA					:= LJTransformaValor(::listaCupom:CUPONS[nI]:CABCUPOM:DTHRFIMVENDA		, "HORA"	)
		::listaCupom:CUPONS[nI]:CABCUPOM:NUMCONTADORREINICIOOPERACAO	:= StrZero(::listaCupom:CUPONS[nI]:CABCUPOM:NUMCONTADORREINICIOOPERACAO, nTamLGCro	)
	
		LjSIACWrite(STR0025 + listaCupom:CUPONS[nI]:CABCUPOM:NUMSEQOPERACAO) //"COO: "
		
		lVenda := ::listaCupom:CUPONS[nI]:CABCUPOM:CODTIPOCUPOM == 1
		If lVenda
			LjSIACWrite(STR0021)	//"Operação de Venda"
		Else
			LjSIACWrite(STR0022)	//"Opercação de Cancelamento"
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida o cabecalho e os itens da venda³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjSIACWrite(STR0023) //"Preparando para validar venda"
		If lVenda .AND. !LJValidaVenda(::listaCupom:CUPONS[nI])
			LjSIACWrite(STR0024) //"Venda não validada"
			Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0024) ) //"Venda não validada"
			Loop
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³posiciona no cliente a ser utilizado na venda³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LJBuscaCliente(::listaCupom:CUPONS[nI]:CABCUPOM:IDPRIMARIACLIENTE)
		
		//Montamos a chave para realizar o DbSeek( L1_ESTACAO + L1_DOC + L1_EMISNF )
		cSeek := AllTrim(::listaCupom:CUPONS[nI]:CABCUPOM:NUMTERMINAL + PadR(::listaCupom:CUPONS[nI]:CABCUPOM:NUMSEQOPERACAO, TamSX3("L1_DOC")[1]) + DToS(::listaCupom:CUPONS[nI]:CABCUPOM:DATAMOVTO))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o orcamento existe³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL1")
		SL1->( DbSetOrder(15) ) //L1_FILIAL + L1_ESTACAO + L1_DOC + L1_EMISNF
	
		//Registro no log o Alias|IndexOrd|Index Key
		LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SL1") + cSeek) )
	
		If SL1->( DbSeek(xFilial("SL1") + cSeek) )
			If lVenda .AND. (AllTrim(SL1->L1_SERIE) <> 'TMP') .AND. !Empty(L1_DOC) .AND. !Empty(L1_SERIE) .AND. L1_STATUS <> "D" .AND. L1_STATUS <> "F" .AND. (FieldPos("L1_STATUES") = 0 .Or. Empty(L1_STATUES))
				LjSIACWrite(STR0018) //"Orçamento já finalizado"
				Aadd( listaRetorno:RETORNOS, LoadORet(2, STR0018) )
				Loop
			EndIf
	
			cSerie := LJGetSerie( ::listaCupom:CUPONS[nI]:CABCUPOM:NUMTERMINAL, ::listaCupom:CUPONS[nI]:CABCUPOM:NUMCONTADORREINICIOOPERACAO , .T.)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Finalizacao de Orcamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVenda .AND. cSerie <> SL1->L1_SERIE
				LjSIACWrite(STR0026) 	//"Finalizando Orçamento"
				lRet := LJLoadVenda(::listaCupom:CUPONS[nI], .T.) //.T. finalizacao de orcamento existente
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Abre o controle de transacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BeginTran()
	
				If lRet
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o orcamento possui log de medicamentos controlados.               		|
					//³Se existir, carregamos aLK9, pois criaremos um novo registro, assim como no FrontLoja|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aArea := GetArea()
	
					DbSelectArea("LK9")
					LK9->( DbSetOrder(4) )	//LK9_FILIAL+LK9_DATA+LK9_NUMORC			
					
					//Registro no log o Alias|IndexOrd|Index Key
					LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (DtoS(SL1->L1_EMISSAO) + SL1->L1_NUM) )
					
					If LK9->( DbSeek(xFilial("LK9") + DtoS(SL1->L1_EMISSAO) + SL1->L1_NUM) )
	
						LjSIACWrite(STR0030) //"Orçamento possui medicamento controlado"
	
						aStructLK9 := DbStruct() //retorna a estrutura da tabela
						
						While LK9->LK9_FILIAL == SL1->L1_FILIAL .AND. LK9->LK9_NUMORC == SL1->L1_NUM
							For nY := 1 to Len(aStructLK9)
								Aadd( aLK9Aux, &(aStructLK9[nY][1]) )
							Next nY
							Aadd(aLK9, aLK9Aux)
							aLK9Aux := {}
							LK9->( DbDelete() ) //apagamos o orcamento, pois criaremos um novo registro
							LK9->( DbSkip() )
						End
					Else
						LjSIACWrite(STR0004) //"Registro não localizado"
					EndIf
	
					RestArea(aArea)
					
					If Len(aLK9) > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inserimos um novo registro com os mesmos dados dos registros que foram deletados	|
						//³ anteriormente, porem com algumas alteracoes, assim como o FrontLoja				³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aArea := GetArea()
						
						DbSelectArea("LK9")
						For nX := 1 To Len(aLK9)
							RecLock("LK9", .T.)
							
							For nY := 1 to Len(aStructLK9)
								If aStructLK9[nY][1] == "LK9_SITUA"
									aLK9[nX][nY] := "RX"				
								ElseIf aStructLK9[nY][1] == "LK9_NUMORC"
									aLK9[nX][nY] := CriaVar("LK9_NUMORC")			
								ElseIf aStructLK9[nY][1] == "LK9_STATUS"
									aLK9[nX][nY] := "3"		//da mesma forma que uma venda no FrontLoja sobe para a Ret
								ElseIf aStructLK9[nY][1] == "LK9_DOC"
									aLK9[nX][nY] := SL1->L1_DOC 
								ElseIf aStructLK9[nY][1] == "LK9_SERIE"
									aLK9[nX][nY] := SL1->L1_SERIE
								EndIf
							
								REPLACE &(aStructLK9[nY][1]) WITH aLK9[nX][nY]
							Next nY
	
							LK9->( MsUnlock() )						
						Next nX
	
						RestArea(aArea)
					EndIf
				Else
					DisarmTransaction()
					MsUnlockAll()
					LjSIACWrite(STR0031) //"Erro ao finalizar orçamento"
					Aadd( listaRetorno:RETORNOS, LoadORet(2, STR0031) )
					Loop
				EndIf
	
				For nZ := 1 To Len(listaCupom:CUPONS[nI]:PAGAMENTOS)
					
					If lRet .AND. AllTrim(listaCupom:CUPONS[nI]:PAGAMENTOS[nZ]:CODFINALIZINTEGRACAO) == "NCC"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Executa a baixa da NCC³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lRet := LJBaixaNCC() 
						If !lRet
							DisarmTransaction()
							MsUnlockAll()
							LjSIACWrite(STR0033) //"Erro ao baixar a NCC"
							Aadd( listaRetorno:RETORNOS, LoadORet(2, STR0033) )
							Loop
						EndIf
					EndIf
	
				Next nZ
	
				If lRet
					EndTran()
					MsUnlockAll()
					LjSIACWrite(STR0019) //"Orçamento finalizado com sucesso"
					Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0019) )
					Loop
				EndIf
	
			ElseIf !lVenda .AND. (cSerie == SL1->L1_SERIE .OR. SL1->L1_SERIE == "TMP")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cancelamento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
				LjSIACWrite(STR0034) //"Cancelando orçamento"
				lRet := LJ140Grava(.T., Nil, Nil, Nil, Nil, Nil, SL1->L1_NUM)
				If lRet
					LjSIACWrite(STR0035) //"Orçamento cancelado com sucesso"
					Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0035) )
					Loop			
				Else
					LjSIACWrite(STR0036) //"Falha ao cancelar o orçamento
					Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0086) )
					Loop
				EndIf
			Else
				Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0037) ) //"Série inválida"
				Loop
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄ¿
			//³Nova Venda³
			//ÀÄÄÄÄÄÄÄÄÄÄÙ
			If lVenda
				LjSIACWrite(STR0038) //"Realizando uma nova venda"
				lRet := LJLoadVenda(::listaCupom:CUPONS[nI], .F.) //.F. - Venda Nova
				If lRet
					LjSIACWrite(STR0039) //"Venda gravada com sucesso"
					Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0039) )
					Loop			
				Else
					LjSIACWrite(STR0040) //"Erro ao incluir uma nova venda"
					Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0040) )
					Loop
				EndIf
			Else
				LjSIACWrite(STR0041) //"Não foi possível localizar o orçamento para excluí-lo"
				Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0041) )
			EndIf
		EndIf
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	
	For nI := 1 To Len(::listaCupom:CUPONS)
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno
		LoadARet(::listaCupom:CUPONS[nI]:CABCUPOM)

		//retornamos o mesmo erro para todos os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} enviarRecebimento
Metodo responsavel por realizar o recebimento de titulos
@param   listaRecebto	Lista de estruturas de recebimento
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  .T.	Sempre verdadeiro. Utilizado para indicar que o metodo foi executado por completo
/*/
//--------------------------------------------------------
WsMethod enviarRecebimento WsReceive listaRecebto WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local nTamE1Num 	:= 0	// Tamanho do campo no SX3
Local nTamE1Dup 	:= 0	// Tamanho do campo no SX3
Local nTamLGCro 	:= 0	// Tamanho do campo no SX3
Local nTamLGCod 	:= 0	// Tamanho do campo no SX3
Local nTamLFSiac	:= 0	// Tamanho do campo LF_CODSIAC
Local nTamE1Filial	:= 0	// Tamanho do campo no SX3
Local cSerie 		:= ""	// Numero de serie
Local nI 			:= 0	// Contador do For cabecalhos
Local nX 			:= 0	// Contador do For itens
Local aTitulo		:= {}	// Array de gravacao do titulo
Local nTamNSUSiac	:= 0	// Tamanho do campo no SX3 (E1_DOCTEF)
Local lEnable		:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaRecebto:CODEMPRESA, ::listaRecebto:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable
	
	//atribuimos valor as variaveis que controlam o tamanho dos campos
	nTamE1Num 	 := TamSX3("E1_NUM")[1]
	nTamE1Filial := TamSX3("E1_FILIAL")[1]
	nTamE1Dup 	 := TamSX3("E1_PARCELA")[1]
	nTamLGCro 	 := TamSX3("LG_CRO")[1]
	nTamLGCod 	 := TamSX3("LG_CODIGO")[1]  
	nTamNSUSiac	 := TamSx3("E1_DOCTEF")[1]
	nTamLFSiac	 := TamSX3("LF_CODSIAC")[1]
	
	For nI := 1 to Len( listaRecebto:RECEBIMENTOS )
		LoadARet(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO)
		
		aTitulo := {}
	
		For nX := 1 To Len(listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO)
	
			If listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:CODTIPORECEBTO == 1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recebimento de Titulo Proprio³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(listaRetorno:RETORNOS, LoadORet(3, STR0077) )
				//"A Integração não está preparada para o recebimento de Títulos Próprios"
			Else
				LjSIACWrite(STR0078) //"Recebimento de Correspondente Bancário"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recebimento de Correspondente Bancario³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(aTitulo, "CORBAN"																				   								 		)   //1
				Aadd(aTitulo, StrZero(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO:NUMSEQOPERACAO,nTamE1Num)			 							  		)	//2
				Aadd(aTitulo, StrZero(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO:NUMCONTADORREINICIOOPERACAO, nTamLGCro)							  		)	//3
				Aadd(aTitulo, Space(nTamE1Dup)																		  								 		) 	//4 - LjParcela( 1, SuperGetMV("MV_1DUP") )
				Aadd(aTitulo, StrZero(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO:NUMTERMINAL, nTamLGCod)				 							 		)	//5
				Aadd(aTitulo, StrZero(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO:CODOPERADOR, nTamLFSiac) )
				Aadd(aTitulo, listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:VALORDOC - listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:VALORDESC	)	//7
				Aadd(aTitulo, listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:VALORJUROS								   						  	 	)	//8
				Aadd(aTitulo, listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:VALORDESC								 							  		)	//9
				Aadd(aTitulo, listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:VALORMULTA							   		   					  		)	//10
				Aadd(aTitulo, listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO:VALORTROCO	   							   								  		)	//11
				Aadd(aTitulo, LJTransformaValor(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO:DATAMOVTO, "AAAA-MM-DD")					  					)	//12
				Aadd(aTitulo, LJTransformaValor(listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[nX]:DTVENCIMENTO, "AAAA-MM-DD") 		   					)	//13		
				Aadd(aTitulo, SuperGetMV("MV_CLIPAD", .F., "000001" )									 		   	 										)	//14		
				Aadd(aTitulo, StrZero(Val(listaRecebto:RECEBIMENTOS[nI]:ITENSRECEBIMENTO[1]:NUMNSUHOST), nTamNSUSiac)										)	//15		
	
				If LJTrocaSerieAutomatica(aTitulo[NUMPDV], aTitulo[NUMCOO], aTitulo[NUMCRO])
					cSerie := LJGetSerie(aTitulo[NUMPDV], aTitulo[NUMCRO], .T.)
					
					DbSelectArea("SE1")
					SE1->( DbSetOrder(21) ) //SIX_ORDEM = L
					SE1->( DbGoTop() )
					
					//Registro no log o Alias|IndexOrd|Index Key
					LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SE1") + aTitulo[NSUSIAC]) )
					
					If !SE1->( DbSeek(xFilial("SE1") + aTitulo[NSUSIAC]) )
						If !LjIncTitBx( listaRecebto:RECEBIMENTOS[nI], aTitulo )
							LjSIACWrite(STR0079) //"Falha ao gravar o Recebimento de Título"
							Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0079) )
							Loop
						Else
							LjSIACWrite(STR0080)	//"Recebimento de Título efetuado com sucesso"
							Aadd(listaRetorno:RETORNOS, LoadORet(0, STR0080))
						EndIf
					Else
						If E1_SALDO > 0 .OR. E1_STATUS <> "B"
							LjSIACWrite(STR0081)	//"Titulo já existe e está em aberto"
							Aadd(listaRetorno:RETORNOS, LoadORet(3, STR0081))
							Loop
						Else
							LjSIACWrite(STR0082)	//"Titulo já existe e está finalizado"
							Aadd(listaRetorno:RETORNOS, LoadORet(3, STR0082)) 
							Loop
						EndIf
					EndIf
				Else                                         
					aTitulo := {}
					LjSIACWrite(STR0037) //"Série Inválida"
					Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0037) )
					Loop
				EndIf
			EndIf
	
		Next nX
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"

	For nI := 1 to Len( listaRecebto:RECEBIMENTOS )
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno
		LoadARet(listaRecebto:RECEBIMENTOS[nI]:CABRECEBIMENTO)	
		
		//retornamos o mesmo erro para todas os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.
                

//--------------------------------------------------------
/*/{Protheus.doc} enviarRecargaCelular
Metodo responsavel por realizar a gravacao de recargas de celular
@param   listaRecarga	Lista de estruturas de recargas de celular
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  .T.	Sempre verdadeiro. Utilizado para indicar que o metodo foi executado por completo
/*/
//--------------------------------------------------------
WsMethod enviarRecargaCelular WsReceive listaRecarga WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local aTitulo 		:= {}  	// Array com os dados do objeto aRecarga
Local nI			:= 0 	// Contador do For
Local nTamE1Num 	:= 0	// Tamanho do campo no SX3
Local nTamLGCro 	:= 0	// Tamanho do campo no SX3
Local nTamE1Dup 	:= 0	// Tamanho do campo no SX3
Local nTamLGCod 	:= 0  	// Tamanho do campo no SX3
Local nTamE1Filial 	:= 0 	// Tamanho do campo no SX3
Local nTamLFSiac	:= 0	// Tamanho do campo no SX3
Local nTamNSUSiac	:= 0	// Tamanho do campo E1_DOCTEF
Local lEnable		:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaRecarga:CODEMPRESA, ::listaRecarga:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable

	nTamE1Filial	:= TamSX3("E1_FILIAL")[1]
	nTamE1Num		:= TamSX3("E1_NUM")[1]	
	nTamLGCro		:= TamSX3("LG_CRO")[1]	
	nTamE1Dup		:= TamSX3("E1_PARCELA")[1]
	nTamLGCod	 	:= TamSX3("LG_CODIGO")[1]
	nTamLFSiac		:= TamSX3("LF_CODSIAC")[1] 
	nTamNSUSiac		:= TamSX3("E1_DOCTEF")[1]
	
	For nI := 1 To Len(listaRecarga:RECARGAS)
		LoadARet(listaRecarga:RECARGAS[nI]:RECARGACELULAR)
		
		aTitulo := {}
	
		Aadd(aTitulo, "RECCEL")
		Aadd(aTitulo, StrZero(listaRecarga:RECARGAS[nI]:RECARGACELULAR:NUMSEQOPERACAO, nTamE1Num))
		Aadd(aTitulo, StrZero(listaRecarga:RECARGAS[nI]:RECARGACELULAR:NUMCONTADORREINICIOOPERACAO, nTamLGCro))
		Aadd(aTitulo, Space(nTamE1Dup))
		Aadd(aTitulo, StrZero(listaRecarga:RECARGAS[nI]:RECARGACELULAR:NUMTERMINAL, nTamLGCod))
		Aadd(aTitulo, StrZero(listaRecarga:RECARGAS[nI]:RECARGACELULAR:CODOPERADOR, nTamLFSiac))
		Aadd(aTitulo, listaRecarga:RECARGAS[nI]:RECARGACELULAR:VALORRECARGA)
		Aadd(aTitulo, 0)
		Aadd(aTitulo, 0)
		Aadd(aTitulo, 0)
		Aadd(aTitulo, 0)
		Aadd(aTitulo, LJTransformaValor(listaRecarga:RECARGAS[nI]:RECARGACELULAR:DATAMOVTO, "AAAA-MM-DD"))
		Aadd(aTitulo, aTitulo[12])
		Aadd(aTitulo, SuperGetMV("MV_CLIPAD", .F., "000001" ))
		Aadd(aTitulo, StrZero(Val(listaRecarga:RECARGAS[nI]:RECARGACELULAR:NUMNSUHOST), nTamE1DocTef))
		
		If LJTrocaSerieAutomatica(aTitulo[NUMPDV], aTitulo[NUMCOO], aTitulo[NUMCRO])
			If !LjIncTitBx( listaRecarga:RECARGAS[nI], aTitulo )			
				LjSIACWrite(STR0084) //"Falha ao gravar a Recarga de Celular"
				Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0084) )
				Loop
			EndIf
			LjSIACWrite(STR0083) //"Recarga de Celular efetuada com sucesso"
			Aadd(listaRetorno:RETORNOS, LoadORet(0, STR0083))
		Else
			LjSIACWrite(STR0037) //"Série Inválida"
			Aadd(listaRetorno:RETORNOS, LoadORet(3, STR0037))
			Loop
		EndIf
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"

	For nI := 1 To Len(listaRecarga:RECARGAS)		
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno
		LoadARet(listaRecarga:RECARGAS[nI]:RECARGACELULAR)	

		//retornamos o mesmo erro para todos os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} enviarSangria
Grava as sangrias de caixa
@param   listaSangria	Lista de estruturas de sangria
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  .T.	Quando executado o fluxo por completo
/*/
//--------------------------------------------------------
WsMethod enviarSangria WsReceive listaSangria WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local nTamE5Num		:= 0	// Tamanho do campo
Local nTamLGCro 	:= 0	// Tamanho do campo
Local nTamLGCod		:= 0	// Tamanho do campo
Local cCxOrigem		:= ""	// Caixa de origem
Local cCxDestin		:= ""	// Caixa de destino
Local aFormaPgto	:= {}	// Array com formas de pagamento e valores
Local nDinheiro		:= 0	// Forma de pagamento
Local nCheque  		:= 0	// Forma de pagamento
Local nCartao  		:= 0	// Forma de pagamento
Local nDebito  		:= 0	// Forma de pagamento
Local nFinan   		:= 0	// Forma de pagamento
Local nConven  		:= 0	// Forma de pagamento
Local nVales   		:= 0	// Forma de pagamento
Local nOutros  		:= 0	// Forma de pagamento
Local nY			:= 0	// Contador de formas de pagamento
Local nX 			:= 0	// Contador de finalizacoes da sangria
Local nI			:= 0	// Contador geral   
Local cPrefixo		:= ""	// Prefixo (serie) da chave
Local aArea			:= {}	// Save da area de trabalho
Local nTamE5Fil 	:= 0	// Tamanho do campo
Local nTamLFSiac	:= 0	// tamanho do campo LF_CODSIAC
Local lEnable		:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet		 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaSangria:CODEMPRESA, ::listaSangria:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable
	
	nTamE5Num 		 := TamSx3("E5_NUMERO")[1]					// Tamanho do campo
	nTamLGCro 		 := TamSx3("LG_CRO")[1]						// Tamanho do campo
	nTamLGCod 		 := TamSx3("LG_CODIGO")[1]					// Tamanho do campo
	nTamE5Fil		 := TamSx3("E5_FILIAL")[1]					// Tamanho do campo
	nTamLFSiac		 := TamSx3("LF_CODSIAC")[1]					// Tamanho do campo
	
	cCxDestin		 := Substr( SuperGetMv("MV_CXLOJA"),1,3 )	// Caixa de destino
	
	For nI := 1 To Len(::listaSangria:Sangrias)	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega o array aDadosRet(de Retorno)|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LoadARet(::listaSangria:SANGRIAS[nI])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reinicia as variaveis|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDinheiro := 0
		nCheque   := 0
		nCartao   := 0
		nDebito   := 0
		nFinan    := 0
		nConven   := 0
		nVales    := 0
		nOutros   := 0
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos atributos chaves|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		::listaSangria:Sangrias[nI]:NUMSEQOPERACAO 					:= LJTransformaValor(::listaSangria:Sangrias[nI]:NUMSEQOPERACAO	, "COO"	)
		::listaSangria:Sangrias[nI]:NUMCONTADORREINICIOOPERACAO 	:= StrZero(::listaSangria:Sangrias[nI]:NUMCONTADORREINICIOOPERACAO	, nTamLGCro )
		::listaSangria:Sangrias[nI]:NUMTERMINAL						:= StrZero(::listaSangria:Sangrias[nI]:NUMTERMINAL					, nTamLGCod )
		::listaSangria:Sangrias[nI]:CODOPERADORSANGRIA 				:= StrZero(::listaSangria:Sangrias[nI]:CODOPERADORSANGRIA			, nTamLFSiac)
		::listaSangria:Sangrias[nI]:DATAMOVTO		 				:= LJTransformaValor(::listaSangria:Sangrias[nI]:DATAMOVTO			, "AAAA-MM-DD" )
	
		LJSIACWrite(STR0025 + listaSangria:Sangrias[nI]:NUMSEQOPERACAO) //"COO: "
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carregamos a variavel com o codigo do Caixa Protheus|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCxOrigem := LjGetCaixa(::listaSangria:SANGRIAS[nI]:CODOPERADORSANGRIA)	
		If Empty(cCxOrigem)
			LjSIACWrite(STR0054)	//"Operador SIAC não cadastrado no Protheus"
			Loop
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carregamos a variavel publica CESTACAO, pois a funcao Frt050Grv a utiliza para gravar o campo E5_PREFIXO|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CESTACAO :=	::listaSangria:Sangrias[nI]:NUMTERMINAL	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a variavel CUSERNAME, pois a funcao Frt050Grv utiliza a funcao xNumCaixa()|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjSetUserName(cCxOrigem)
	
			cPrefixo	:= LJGetSerie(::listaSangria:Sangrias[nI]:NUMTERMINAL, ::listaSangria:Sangrias[nI]:NUMCONTADORREINICIOOPERACAO , .T.)
			cSeek 	 	:= cPrefixo + ::listaSangria:Sangrias[nI]:NUMSEQOPERACAO + cCxOrigem + "SG"
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a sangria já existe³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SE5")
			aArea := SE5->( GetArea() )
			SE5->( DbSetOrder(18) )
			
			//Registro no log o Alias|IndexOrd|Index Key
			LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SE5") + cSeek) )
	
			If SE5->( DbSeek(xFilial("SE5") + cSeek) )
				LjSIACWrite(STR0085) //"Sangria já existe"
				Aadd( listaRetorno:RETORNOS, LoadORet(2, STR0085 ) ) //"Sangria já existente"
				Loop
			EndIf
			RestArea(aArea)
	
			For nX := 1 To Len(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES)
	
				Do Case
					Case AllTrim(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:CODFINALIZINTEGRACAO) $ "R$"
					    nDinheiro += ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ
					    
					Case AllTrim(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:CODFINALIZINTEGRACAO) $ "CH"                      	
					    nCheque += ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ
					    
			   		Case AllTrim(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:CODFINALIZINTEGRACAO) $ "CC"
					    nCartao += ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ
			
					Case AllTrim(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:CODFINALIZINTEGRACAO) $ "CD"
					    nDebito += ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ
			
					Case AllTrim(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:CODFINALIZINTEGRACAO) $ "FI"
					    nFinan  += ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ
			
					Case AllTrim(::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:CODFINALIZINTEGRACAO) $ "CO"
					    nConven += ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ		    
			
					OtherWise
						nOutros	+= ::listaSangria:Sangrias[nI]:LISTASANGRIAFINALIZACOES[nX]:VALORFINALIZ
				EndCase
			Next nX
	
			aFormaPgto :=	{	{"R$"	,nDinheiro	},;
								{"CH"	,nCheque	},;
								{"CC"	,nCartao	},;
								{"CD"	,nDebito	},;
								{"FI"	,nFinan		},;
								{"CO"	,nConven	},;
								{"VA"	,nVales		},;
								{"OU"	,nOutros	} }
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se Sangria, varremos todos os elementos do aNumerarios,|
			//³caso contrario utilizamos somente R$(Dinheiro)         |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nY := 1 To Len(aFormaPgto)
				If aFormaPgto[nY][2] > 0
					Frt050Grv(cCxOrigem								,;	// Caixa de origem
						1											,; 	// Tipo = 1-Sangria
						"P"											,; 	// P = Pagar
						aFormaPgto[nY]								,; 	// Array de formas de pagamento e valor
						{}											,;	// Modulo Sigaloja = False
						.F.											,; 	// Array de simbolos de moedas (vazio)
						::listaSangria:Sangrias[nI]:NUMSEQOPERACAO 	,;	// COO da operacao
						::listaSangria:Sangrias[nI]:DATAMOVTO		)	// Data da Sangria
	
					Frt050Grv(cCxDestin								,;	// Caixa de destino
						1											,;	// Tipo = 1-Sangria
						"R"											,; 	// R = Receber
						aFormaPgto[nY]								,;	// Array de formas de pagamento e valor
						{}											,;	// Modulo Sigaloja = False
						.F.											,; 	// Array de simbolos de moedas (vazio)
						::listaSangria:Sangrias[nI]:NUMSEQOPERACAO ,;	// COO da operacao
						::listaSangria:Sangrias[nI]:DATAMOVTO		)	// Data da Sangria
				EndIf				
			Next nY
			
			LjSIACWrite(STR0086)	//"Sangria gravada com sucesso" 
			Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0086) ) 
		Else
			LjSIACWrite(STR0087) //"Código de Caixa não encontrado na tabela SA6"
			Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0087) )
			Exit
		EndIf
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	
	For nI := 1 To Len(::listaSangria:Sangrias)		
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno
		LoadARet( ::listaSangria:SANGRIAS[nI] )

		//retornamos o mesmo erro para todos os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI	
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} enviarEstornoRecebimento
Desfaz operacao de recebimento
@param   listaEstornoRecbto	Lista de estruturas de estorno de recebimento
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  .T.	Quando executado o fluxo por completo
/*/
//--------------------------------------------------------
WsMethod enviarEstornoRecebimento WsReceive listaEstornoRecbto WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local nTamL1Est 	:= 0		// Tamanho do campo no SX3
Local nTamLGCro 	:= 0		// Tamanho do campo no SX3
Local nTamE1Fil		:= 0		// Tamanho do campo no SX3
Local nTamE1Num		:= 0		// Tamanho do campo no SX3
Local aSE1 			:= {}		// Array de gravacao do SE1
Local cPrefixo 		:= ""		// Prefixo do titulo
Local nSE1Recno		:= 0		// Numero do R_E_C_N_O_ no SE1, que identifica 
Local cMdmLote 		:= ""		// Lote da tabela MDM
Local nI			:= 0		// Contador FOR
Local nX			:= 0		// Contador FOR
Local nTamNSUSiac	:= 0   		// Tamanho do campo no SX3
Local lRet			:= .T.		// Retorno da funcao
Local cNSUReceb		:= ""		// NSU SIAC do recebimento
Local lEnable		:= .F.		// indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaEstornoRecbto:CODEMPRESA, ::listaEstornoRecebto:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite(HttpOtherContent(), PATH_XML, XML)

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable

	nTamL1Est 	:= TamSx3("L1_ESTACAO")[1]
	nTamLGCro 	:= TamSx3("LG_CRO")[1]
	nTamE1Fil	:= TamSx3("E1_FILIAL")[1]
	nTamE1Num	:= TamSx3("E1_NUM")[1]
	nTamNSUSiac	:= TamSx3("E1_DOCTEF")[1]
	cPrefixo	:= CriaVar("E1_PREFIXO")
	
	                                                       
	For nI := 1 to Len(listaEstornoRecebto:ESTORNOSRECEBIMENTOS)   
	
		LoadARet(listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos atributos chaves³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMSEQOPERACAO 	 			:= StrZero( listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMSEQOPERACAO				, nTamE1Num )
		listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMTERMINAL					:= StrZero( listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMTERMINAL	  				, nTamL1Est )
		listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMCONTADORREINICIOOPERACAO 	:= StrZero( listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMCONTADORREINICIOOPERACAO	, nTamLGCro )
		
		If Select("E1TEMP") > 0
			DbSelectArea("E1TEMP")
			E1TEMP->( DbCloseArea() )
		EndIf
	
		cPrefixo := LJGetSerie( listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMTERMINAL, listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO:NUMCONTADORREINICIOOPERACAO, .T. )
		listaEstornoRecbto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOITENSRECEBIMENTO[1]:NUMNSUHOSTORIGEM := StrZero(Val(listaEstornoRecbto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOITENSRECEBIMENTO[1]:NUMNSUHOSTORIGEM), nTamNSUSiac)
	
		BeginSQL Alias 'E1TEMP'
			SELECT
				DISTINCT SE1.R_E_C_N_O_,
				MDM.MDM_LOTE,
				MDM.MDM_ESTORN
			FROM
				%table:SE1% SE1
			LEFT JOIN
				%table:MDM% MDM
			ON	SE1.E1_FILIAL		= MDM.MDM_BXFILI
				AND SE1.E1_PREFIXO	= MDM.MDM_PREFIX
				AND SE1.E1_NUM		= MDM.MDM_NUM
				AND SE1.E1_PARCELA	= MDM.MDM_PARCEL
				AND SE1.E1_TIPO		= MDM.MDM_TIPO
				AND SE1.D_E_L_E_T_	= MDM.D_E_L_E_T_	
			WHERE SE1.%notDel%
				AND SE1.E1_DOCTEF	= %exp:listaEstornoRecbto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOITENSRECEBIMENTO[1]:NUMNSUHOSTORIGEM% 
		EndSQL
		
		//gravamos no siac_ddmmaaaa.log, a query que eh executada
		LjSIACWrite( GetLastQuery()[2] )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza o Estorno do Titulo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Select("E1TEMP") > 0 .AND. E1TEMP->( !Eof() )
			DbSelectArea("E1TEMP")
			nSE1Recno	:= E1TEMP->R_E_C_N_O_
			
			DbSelectArea("SE1")
			SE1->( DbGoTo(nSE1Recno) )
	
			aSE1 :=	{	{"E1_FILIAL"	, SE1->E1_FILIAL	, Nil },;
						{"E1_PREFIXO"	, SE1->E1_PREFIXO	, Nil },;
						{"E1_NUM"		, SE1->E1_NUM		, Nil },;
						{"E1_PARCELA"	, SE1->E1_PARCELA	, Nil },;
						{"E1_TIPO"		, SE1->E1_TIPO		, Nil },;
						{"E1_CLIENTE"	, SE1->E1_CLIENTE	, Nil },;
						{"E1_LOJA"		, SE1->E1_LOJA		, Nil } }						
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravamos no siacddmmaaaa.log o registro a ser estornado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 To Len(aSE1)
				LjSIACWrite(aSE1[nX][1] + " = " + LJGeraString(aSE1[nX][2]))
			Next nX
			        
			If !Type("lMsErroAuto") == "L"
				Private lMsErroAuto := .F.    
			EndIf
	
			LjSIACWrite(STR0067 + "FINA070")	//"Executando MsExecAuto"
			MsExecAuto( {|x, y, z, v| FINA070(x, y, z, v)}, aSE1, 5) //5 - estorno do titulo
	
			If lMsErroAuto
				cMsgErro := MostraErro()
				LjSIACWrite(cMsgErro)
				DisarmTransaction()
				LjSIACWrite(STR0088) //"Falha ao estornar o título recebido"
				Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0088) )
				Loop
			Else
				lRet := .T.
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui o titulo gerado pela baixa³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If E1TEMP->MDM_ESTORN == "2" .AND. E1TEMP->MDM_LOTE <> Nil
				LjSIACWrite(STR0090)	//"Excluindo Títulos gerados pela baixa"
				cMdmLote := E1TEMP->MDM_LOTE
	
				DbSelectArea("MDN")
				MDN->( DbSetOrder(2) ) //MDN_FILIAL + MDN_LOTE
				
				//Registro no log o Alias|IndexOrd|Index Key
				LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDN") + cMdmLote) )
	
				If MDN->( DbSeek(xFilial("MDN") + cMdmLote) )
					
					While MDN->( !EoF() ) .AND. cMdmLote == MDN->MDN_LOTE
	
						aSE1  := {	{"E1_FILIAL"	, MDN->MDN_GRFILI	,Nil},;
									{"E1_PREFIXO"	, MDN->MDN_PREFIX  	,Nil},;
									{"E1_NUM"	  	, MDN->MDN_NUM		,Nil},;
									{"E1_PARCELA" 	, MDN->MDN_PARCEL	,Nil},;
									{"E1_TIPO"	 	, MDN->MDN_TIPO	   	,Nil} }
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Gravamos no siacddmmaaaa.log o registro a ser excluído³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                                                 
						For nX := 1 To Len(aSE1)
							LjSIACWrite(aSE1[nX][1] + " = " + LJGeraString(aSE1[nX][2]))
						Next nX
			
						LjSIACWrite(STR0067 + "FINA040") //"Executando MsExecAuto"
						MsExecAuto({|x,y| Fina040(x,y)},aSE1, 5) //5 - exclusao do titulo
		
						If lMsErroAuto
							cMsgErro := MostraErro()
							LjSIACWrite(cMsgErro)
							DisarmTransaction()
							lRet := .F.
							LjSIACWrite(STR0089) //"Falha ao excluir o título"
							Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0089) )
							Exit
						Else
							MDN->( DbSkip() )
						EndIf	
					End	
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Marcamos o titulo como estornado no Log³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lRet
						DbSelectArea("MDM")
						MDM->( DbSetOrder(2) ) //MDM_FILIAL + MDM_LOTE
						RecLock("MDM", .F.)
							Replace MDM->MDM_ESTORN with "1"
						MDM->( MsUnlock() )
					EndIf
	
				Else
					LjSIACWrite(STR0004)	//"Registro não localizado"
					Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0004) )
				EndIf
			Else
				LjSIACWrite(STR0091)	//"Título já estornado ou não há títulos a serem excluídos"
		    EndIf
		Else
			LjSIACWrite(STR0092) //"A consulta não retornou nenhum registro"
			Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0092) )
		EndIf
	
		If lRet
			LjSIACWrite(STR0093)	//"Estorno de Recebimento efetuado com sucesso"
			Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0094) )
		EndIf
	
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"

	For nI := 1 to Len(listaEstornoRecebto:ESTORNOSRECEBIMENTOS)   
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno	
		LoadARet(listaEstornoRecebto:ESTORNOSRECEBIMENTOS[nI]:ESTORNOCABRECEBIMENTO)

		//retornamos o mesmo erro para todas os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fechamos a tabela temporaria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("E1TEMP") > 0
	DbSelectArea("E1TEMP")
	E1TEMP->( DbCloseArea() )
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} enviarEntradaNumerario
Grava operacoes de Suprimento de caixa
@param	 listaEntradaNumerario	Lista de estrutura de suprimentos de caixa
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 .T.	Quando executado todos o fluxo
/*/
//--------------------------------------------------------
WsMethod enviarEntradaNumerario WsReceive listaEntradaNumerario WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local cCxOrigem	:= ""   // Caixa de origem
Local cCxDestin	:= ""   // Caixa de destino
Local aFormaPgto:= 0    // Array com formas de pagamento e valores
Local nI		:= 0  	// Contador de entradas numerario
Local aArea		:= {}	// Save da area de trabalho
Local cPrefixo	:= ""	// Prefixo do SE5
Local cSeek		:= "" 	// Seek do SE5
Local nTamE5Num	:= 0	// Tamanho do campo no SX3
Local nTamLGCro	:= 0	// Tamanho do campo no SX3
Local nTamLGCod	:= 0	// Tamanho do campo no SX3
Local nTamLFSiac:= 0	// Tamanho do campo no SX3
Local nTamE5Fil	:= 0	// Tamanho do campo no SX3
Local lEnable	:= .F.	// indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaEntradaNumerario:CODEMPRESA, ::listaEntradaNumerario:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite( HttpOtherContent(), PATH_XML, XML )

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable

	nTamE5Num	:= TamSx3("E5_NUMERO")[1]						// Tamanho do campo
	nTamLGCro	:= TamSx3("LG_CRO")[1]							// Tamanho do campo
	nTamLGCod	:= TamSx3("LG_CODIGO")[1]						// Tamanho do campo
	nTamE5Fil	:= TamSx3("E5_FILIAL")[1]						// Tamanho do campo
	nTamLFSiac	:= TamSx3("LF_CODSIAC")[1]						// Tamanho do campo
	
	cCxOrigem	:= Substr( SuperGetMv("MV_CXLOJA"), 1, 3 ) 		// Caixa de destino
	
	For nI := 1 To Len(listaEntradaNumerario:ENTRADASNUMERARIOS)  
		LoadARet(listaEntradaNumerario:ENTRADASNUMERARIOS[nI])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos atributos chaves|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMSEQOPERACAO 				:= StrZero(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMSEQOPERACAO				, nTamE5Num	)
		::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMCONTADORREINICIOOPERACAO	:= StrZero(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMCONTADORREINICIOOPERACAO	, nTamLGCro	)
		::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMTERMINAL					:= StrZero(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMTERMINAL					, nTamLGCod	)
		::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:CODOPERADOR		 			:= StrZero(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:CODOPERADOR					, nTamLFSiac)
		::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:DATAMOVTO		 			:= LJTransformaValor(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:DATAMOVTO			, "AAAA-MM-DD")
	
		LJSIACWrite(STR0025 + listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMSEQOPERACAO) //"COO: "
		
	 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carregamos a variavel com o codigo do Caixa Protheus|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCxDestin := LjGetCaixa(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:CODOPERADOR)
		If Empty( cCxDestin )
			LjSIACWrite(STR0054)	//"Operador SIAC não cadastrado no Protheus"
			Loop
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificamos se a entrada de numerario ja foi enviada|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cPrefixo	:= LJGetSerie(::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMTERMINAL, ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMCONTADORREINICIOOPERACAO , .T.)
		cSeek 	 	:= cPrefixo + ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMSEQOPERACAO + cCxDestin + "TC"
		
		aArea := SE5->( GetArea() )
		DbSelectArea("SE5")
		SE5->( DbSetOrder(18) )
		
		//Registro no log o Alias|IndexOrd|Index Key
		LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SE5") + cSeek) )
		
		If SE5->( DbSeek(xFilial("SE5") + cSeek) )
			LjSIACWrite(STR0095) //"Entrada de Numerário já existente"
			Aadd( listaRetorno:RETORNOS, LoadORet(2, STR0095) )
			Loop
		EndIf

		RestArea(aArea)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carregamos a variavel publica CESTACAO, pois a funcao Frt050Grv a utiliza para gravar o campo E5_PREFIXO|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CESTACAO :=	::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMTERMINAL	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|Seta a variavel CUSERNAME, pois a funcao Frt050Grv utiliza a funcao xNumCaixa()|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjSetUserName(cCxDestin)
					
			If ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:VALORENTRADANUMERARIO > 0
				aFormaPgto := {"R$", ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:VALORENTRADANUMERARIO}
	
				Frt050Grv(cCxOrigem															,;	// Caixa de origem
						  2																	,;	// Tipo = 2-Suprimento
						  "P"																,;	// P = Pagar
						  aFormaPgto														,;	// Array de formas de pagamento e valor
						  {}																,;	// Modulo Sigaloja = False
						  .F.																,;	// Array de simbolos de moedas (vazio)
						  ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMSEQOPERACAO		,;	// COO da operacao
	  				      ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:DATAMOVTO			)	// Data do Movimento
		
				Frt050Grv(cCxDestin															,;	// Caixa de Destino
						  2																	,;	// Tipo = 2-Suprimento
						  "R"																,;	// R = Receber
						  aFormaPgto														,;	// Array de formas de pagamento e valor
					      {}																,;	// Modulo Sigaloja = False
					      .F.																,;	// Array de simbolos de moedas (vazio)
					      ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:NUMSEQOPERACAO		,;	// COO da operacao
					      ::listaEntradaNumerario:ENTRADASNUMERARIOS[nI]:DATAMOVTO			)	// Data do Movimento
		   		
	   	
  				LjSIACWrite(STR0096) //"Entrada de Numerário efetuada com sucesso"
		   		Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0096) )	
			Else
				LjSIACWrite("Entrada de Numerário com valor igual a 0") //"Entrada de Numerário com valor igual a 0"
		   		Aadd( listaRetorno:RETORNOS, LoadORet(0, "Entrada de Numerário com valor igual a 0") )
			EndIf
		Else 
			LjSIACWrite(STR0087) //"Código de Caixa não encontrado na tabela SA6"
			Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0087) )
		EndIf
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	
	For nI := 1 To Len(listaEntradaNumerario:ENTRADASNUMERARIOS)  
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno
		LoadARet( listaEntradaNumerario:ENTRADASNUMERARIOS[nI] )

		//retornamos o mesmo erro para todos os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} enviarReducaoZ
Processa operacoes de Reducao Z
@param	 listaReducaoZ	Lista de estruturas de Reducao Z
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 .T.	Quando executado todos o fluxo
/*/
//--------------------------------------------------------
WsMethod enviarReducaoZ WsReceive listaReducaoZ WsSend listaRetorno WsService INTEGRATION_PROTHEUS_SIAC

Local nTamFIFil		:= 0	//tamanho do campo FI_FILIAL
Local nTamFIPdv		:= 0	//tamanho do campo LG_CODIGO
Local nTamFICro		:= 0	//tamanho do campo FI_CRO
Local nTamNRedZ		:= 0 	//tamanho do campo FI_NUMREDZ
Local nTamLGPdv		:= 0 	//tamanho do campo LG_PDV
Local nI			:= 0   	//contador do For
Local cSeek			:= ""	//chave utilizada no DbSeek
Local lEnable		:= .F.	//indica se a Integracao Protheus x SIAC esta ativa

Static aDadosRet	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Prepara o WebService para nao consumir licenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjPreparaWs(::listaReducaoZ:CODEMPRESA, ::listaReducaoZ:CODFILIAL)

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//grava o xml da requisicao na pasta system(StartPath do appserver.ini)
LjSIACWrite( HttpOtherContent(), PATH_XML, XML )

//verifica se a Integracao Protheus x SIAC esta ativa
lEnable := LJCheckIntegracaoAtiva()

If lEnable

	nTamFIFil	:= TamSx3("FI_FILIAL")[1]
	nTamFIPdv	:= TamSx3("FI_PDV")[1]
	nTamFICro	:= TamSx3("FI_CRO")[1]
	nTamNRedZ	:= TamSx3("FI_NUMREDZ")[1]
	nTamLGPdv	:= TamSx3("LG_PDV")[1]
	
	For nI := 1 To Len(listaReducaoZ:REDUCOESZ)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Na estrutura StReducaoZ, nao existem os atributos numSeqOperacao e numSeqOperacaoEntrada, no lugar|
		//| gravaremos numSeqOperacaoFechamentoZ e numSeqOperacaoAbertura, por isso passamos o segundo param.|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LoadARet(::listaReducaoZ:REDUCOESZ[nI], .T.)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos campos chaves³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		listaReducaoZ:REDUCOESZ[nI]:DATAMOVTO 					:= LJTransformaValor(listaReducaoZ:REDUCOESZ[nI]:DATAMOVTO, "AAAA-MM-DD"	)
		listaReducaoZ:REDUCOESZ[nI]:NUMTERMINAL					:= PadR( StrZero(listaReducaoZ:REDUCOESZ[nI]:NUMTERMINAL, nTamLGPdv), nTamFIPdv)
		listaReducaoZ:REDUCOESZ[nI]:NUMCONTADORREINICIOOPERACAO	:= StrZero(listaReducaoZ:REDUCOESZ[nI]:NUMCONTADORREINICIOOPERACAO	, nTamFICro)
		listaReducaoZ:REDUCOESZ[nI]:NUMSEQOPERACAOABERTURA		:= LJTransformaValor( listaReducaoZ:REDUCOESZ[nI]:NUMSEQOPERACAOABERTURA	, "COO", TamSX3("FI_NUMINI")[1]	)
		listaReducaoZ:REDUCOESZ[nI]:NUMSEQOPERACAOFECHAMENTOZ	:= LJTransformaValor( listaReducaoZ:REDUCOESZ[nI]:NUMSEQOPERACAOFECHAMENTOZ	, "COO", TamSX3("FI_NUMFIM")[1]	)
		listaReducaoZ:REDUCOESZ[nI]:NUMFECHAMENTOZ				:= PadR( cValToChar(listaReducaoZ:REDUCOESZ[nI]:NUMFECHAMENTOZ), nTamNRedZ )
		listaReducaoZ:REDUCOESZ[nI]:NUMSERIEIMPRESSORA			:= AllTrim(listaReducaoZ:REDUCOESZ[nI]:NUMSERIEIMPRESSORA)	
	
		LJSIACWrite(STR0025 + listaReducaoZ:REDUCOESZ[nI]:NUMSEQOPERACAOFECHAMENTOZ	)	//"COO: "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o registro existir, o deletamos, pois o segundo registro pode ser uma correcao do movimento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SFI")
		SFI->( DbSetOrder(1) ) //FI_FILIAL + FI_DTMOVTO + FI_PDV + FI_NUMREDZ
		cSeek := DtoS(listaReducaoZ:REDUCOESZ[nI]:DATAMOVTO) + listaReducaoZ:REDUCOESZ[nI]:NUMTERMINAL + listaReducaoZ:REDUCOESZ[nI]:NUMFECHAMENTOZ
		
		//Registro no log o Alias|IndexOrd|Index Key
		LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SFI") + cSeek) )
		
		If SFI->( DbSeek( xFilial("SFI") + cSeek ) )
			LjSIACWrite(STR0097)	//"Movimento da Redução Z reenviado"
			RecLock("SFI", .F.)
				SFI->( DbDelete() )
			SFI->( MsUnlock() )
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao responsavel por montar a ReducaoZ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := LJGravaReducaoZ(listaReducaoZ:REDUCOESZ[nI])
		If !lRet
			LjSIACWrite(STR0098) //"Falha ao gravar Redução Z"
			Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0098) )
			Loop
		EndIf
		
		LjSIACWrite(STR0099) //"Reducao Z efetuada com sucesso"
		Aadd( listaRetorno:RETORNOS, LoadORet(0, STR0099) )	
	Next nI
Else
	LjSIACWrite(STR0002) //"Integração Protheus x SIAC desabilitada"
	
	For nI := 1 To Len(listaReducaoZ:REDUCOESZ)
		//carrega o array estatico aDadosRet para ser utilizado no objeto Retorno
		LoadARet(::listaReducaoZ:REDUCOESZ[nI], .T.)

		//retornamos o mesmo erro para todos os movimentos enviados
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0002) )	
	Next nI
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc} LJGetCliente
Funcao responsavel em carregar o objeto Cliente, que e utilizado no metodo consultaCliente
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 oCliente Objeto do tipo StCliente carregado
/*/
//--------------------------------------------------------
Static Function LJGetCliente()

Local oCliente	:= WsClassNew("StructCustomer")	// Estrutura de cliente
Local aVlrLimite:= {}	//Vetor com os valores de limite de credito do cliente

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

oCliente:CGC			:= SA1->A1_CGC
oCliente:NOME			:= PadR(SA1->A1_NOME,80,"")
oCliente:ENDERECO		:= PadR(SA1->A1_END,50,"")
oCliente:BAIRRO			:= PadR(SA1->A1_BAIRRO,30,"")
oCliente:MUNICIPO		:= PadR(SA1->A1_MUN,80,"")
oCliente:ESTADO			:= SA1->A1_EST
oCliente:CEP			:= Val(SA1->A1_CEP)	
oCliente:DDD			:= Val(SA1->A1_DDD)
oCliente:FONE			:= Val(Substr(AllTrim(SA1->A1_TEL),1,9))
oCliente:CONTATO		:= SubStr(AllTrim(SA1->A1_CONTATO),1,15)
oCliente:INSCRMUN		:= Substr(AllTrim(SA1->A1_INSCRM),1,14)
oCliente:INSCREST		:= Substr(AllTrim(SA1->A1_INSCR), 1,14)
oCliente:PARCELAMENTO 	:= "N" //indicPermiteParcelamentoConvenio

//------------------------------------------------------------------
//o codigo do grupo de vendas(categoria) nao deve ser maior que 9999
//------------------------------------------------------------------
If Empty(SA1->A1_GRPVEN)
	LjSIACWrite("Cliente sem Categoria")
ElseIf Val(SA1->A1_GRPVEN) > 9999
	LjSIACWrite("Grupo de Vendas inválido, o mesmo não deve ter um valor maior que 9999")
Else
	oCliente:CATEGORIA 	:= Right(SA1->A1_GRPVEN,4)
EndIf

//Se for Cliente Cooperado, preenchemos os atributos referentes aos Limites de Credito
If SA1->A1_TPCONVE == "3"			//tipo do Cliente = cooperado
	aVlrLimite := SCGetTpCli(2, SA1->A1_LCFIN, SA1->A1_SALFIN)
	oCliente:TIPO			:= "01"
	oCliente:SALDOPERIODO	:= aVlrLimite[1]
	oCliente:LIMITEPERIODO	:= aVlrLimite[2]
	oCliente:PERCESTOURO	:= aVlrLimite[3]
Else
	oCliente:TIPO			:= "00"	//tipo do Cliente = normal
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o cliente esta bloqueado(indicLiberacaoCompra)|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(SA1->A1_MSBLQL) .OR. SA1->A1_MSBLQL == "2"
	oCliente:LIBCOMPRA := "S"
Else
	oCliente:LIBCOMPRA := "N"
EndIf

oCliente:MENSBLOQ := Space(0)

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return oCliente
                   

//--------------------------------------------------------
/*/{Protheus.doc} LJValidaCliente
Funcao responsavel em verificar se todos os campos obrigatorios do cliente para o SIAC estao preenchidos
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 lRet	Indica se o registro e valido ou nao
/*/
//--------------------------------------------------------
Static Function LJValidaCliente()

Local lRet := .T.	// Retorno da funcao

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

BEGIN SEQUENCE

	If Empty(SA1->A1_CGC)
		LjSIACWrite(STR0008 + "A1_CGC" + STR0009) //"Campo: " #"não preenchido"
		BREAK
	EndIf
	
	If Empty(SA1->A1_BAIRRO)
		LjSIACWrite(STR0008 + "A1_BAIRRO" + STR0009) //"Campo: " #"não preenchido"
		BREAK
	EndIf
	
	If Empty(SA1->A1_CEP)
		LjSIACWrite(STR0008 + "A1_CEP" + STR0009) //"Campo: " #"não preenchido"
		BREAK
	EndIf
	
	If Empty(SA1->A1_PESSOA)
		LjSIACWrite(STR0008 + "A1_PESSOA" + STR0009)  //"Campo: " #"não preenchido"
		BREAK
	EndIf
	
	If SA1->A1_PESSOA == "J" .AND. Empty(SA1->A1_INSCR)
		LjSIACWrite(STR0008 + "A1_INSCR" + STR0009)  //"Campo: " #"não preenchido"
		BREAK
	EndIf
	
	If SA1->A1_TPCONVE == "3"
		//se o cliente for conveniado, ele deve ter uma empresa conveniada
		If Empty(SA1->A1_EMPCONV)
			LjSIACWrite(STR0008 + "A1_EMPCONV" + STR0009)  //"Campo: " #"não preenchido"
			BREAK
	    EndIf
	EndIf	

RECOVER
	lRet := .F.
	
END SEQUENCE

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJValidaOrcamento
Funcao responsavel em validar o orcamento antes que o mesmo seja enviado ao SIAC
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	Indica se o orcamento e valido
@obs	 Se for PAF-ECF e necessario realizar outras validacoes
/*/
//--------------------------------------------------------
Static Function LJValidaOrcamento()

Local lRet	:= .T. // Retorno da funcao

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0012)	//"Preparar para validar o orçamento"

BEGIN SEQUENCE

	If SL1->L1_DTLIM < dDataBase
		LjSIACWrite(STR0017) //"Orçamento expirado"
		preSalesView:RETORNO := LoadORetTrn(3,STR0017)
		BREAK
	EndIf
	
	If !Empty( SL1->L1_SERIE + SL1->L1_DOC + SL1->L1_PDV)
		LjSIACWrite(STR0018) //"Orçamento já finalizado"
		preSalesView:RETORNO := LoadORetTrn(3, STR0018)
		BREAK
	EndIf

RECOVER
	lRet := .F.

END SEQUENCE

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJLoadPreVenda
Funcao responsavel em carregar a estrutura StRetornoPreVenda que sera retornada ao SIAC
@param   oStRetOrc	estrutura StRetornoPreVenda que sera carregada
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  oStRetOrc	estrutura StRetornoPreVenda carregada que sera enviada ao SIAC
/*/
//--------------------------------------------------------
Static Function LJLoadPreVenda(oPreVenda)

Local aVlrLimite	:= {}	//Vetor com os dados referentes ao Tipo do Cliente

Default oPreVenda 	:= WsClassNew("RetPreSales")

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PreVendaCliente|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
SA1->( DbSetOrder(1) ) //A1_FILIAL + A1_COD + A1_LOJA

//Registro no log o Alias|IndexOrd|Index Key
LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA) )

SA1->( DbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA) )
oPreVenda:CLIENTE 					:= WsClassNew("StructCustomerPreSales")
	oPreVenda:CLIENTE:CGC				:= Val(SA1->A1_CGC)
	oPreVenda:CLIENTE:NOME				:= PadR(SA1->A1_NOME,80,"")
	oPreVenda:CLIENTE:ENDERECO		   	:= PadR(SA1->A1_END,50,"")
	oPreVenda:CLIENTE:BAIRRO	   		:= PadR(SA1->A1_BAIRRO,30,"")
	oPreVenda:CLIENTE:MUNICIPO			:= PadR(SA1->A1_MUN,80,"")
	oPreVenda:CLIENTE:ESTADO			:= SA1->A1_EST
	oPreVenda:CLIENTE:CEP	   			:= Val(SA1->A1_CEP)
	oPreVenda:CLIENTE:DDD				:= Val(SA1->A1_DDD)
	oPreVenda:CLIENTE:FONE				:= Val(SA1->A1_TEL)
	oPreVenda:CLIENTE:INSCRMUN			:= Substr( AllTrim(SA1->A1_INSCRM),1,15 )
	oPreVenda:CLIENTE:INSCREST			:= Substr( AllTrim(SA1->A1_INSCR) ,1,14 )	
	oPreVenda:CLIENTE:TIPOMENS1			:= Space(0)
	oPreVenda:CLIENTE:MENSAGEM1			:= Space(0)
	oPreVenda:CLIENTE:TIPOMENS2			:= Space(0)
	oPreVenda:CLIENTE:MENSAGEM2			:= Space(0)
	oPreVenda:CLIENTE:TIPOMENS3			:= Space(0)
	oPreVenda:CLIENTE:MENSAGEM3			:= Space(0)
	oPreVenda:CLIENTE:TIPOMENS4  		:= Space(0)
	oPreVenda:CLIENTE:MENSAGEM4			:= Space(0)
	oPreVenda:CLIENTE:CATEGORIACLIENTE	:= Val(SA1->A1_GRPVEN)

	//Se for Cliente Cooperado, preenchemos os atributos referentes aos Limites de Credito
	If SA1->A1_TPCONVE == "3"
		aVlrLimite := SCGetTpCli(1, SA1->A1_LCFIN, SA1->A1_SALFIN)
		oPreVenda:CLIENTE:TIPOCLIENTE		:= "01"	//cliente cooperado
		oPreVenda:CLIENTE:VALORSALDOPERIODO	:= aVlrLimite[1]
	Else
		oPreVenda:CLIENTE:TIPOCLIENTE		:= "00"	//cliente normal
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PreVendaDetalhe|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
oPreVenda:DETALHE:= WsClassNew("StructDetalhePreSales")
	oPreVenda:DETALHE:LOJA 						:= Val(SL1->L1_FILIAL)
	oPreVenda:DETALHE:TIPOPEDIDO 				:= 1 	// 1 - permite add mais itens ao importar o orcamento / 2 - nao permite
	oPreVenda:DETALHE:ORIGEMPEDIDO				:= 0	//
	oPreVenda:DETALHE:CONSISTEDATA				:= "N"	//
	oPreVenda:DETALHE:CODPRODDELIVERY			:= 0	//
	oPreVenda:DETALHE:PRECOTAXADELIVERY			:= 0	//
	oPreVenda:DETALHE:PREVENDACOMFINALIZADORA	:= "N"	//as finalizadoras nao serao determinadas pelo pre-pedido
	oPreVenda:DETALHE:INDICADORFINALIZACAO		:= "1"	//esse valor so tem efeito quando "preVendaComFinalizadora" == "S"

//WARNING - SIAC nao trabalha com desconto no total da venda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³StPreVendaItem|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPreVenda:DETALHE:LISTAPRODUTOS	:= {}
While SL2->( !EoF() ) .AND. SL1->L1_NUM == SL2->L2_NUM
	Aadd( oPreVenda:DETALHE:LISTAPRODUTOS, LJLoadItensPreVenda(WsClassNew("StructItemPreSale")) )
	SL2->( DbSkip() )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³StFinalizadora|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oPreVenda:DETALHE:LISTAFINALIZADORAS := {}

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return oPreVenda


//--------------------------------------------------------
/*/{Protheus.doc} LJLoadItensPreVenda
Funcao responsavel em carregar o objeto StItemPreVenda
@param   oStSL2	Estrutura StItemPreVenda que representa cada item da venda (SL2)
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  oStSL2	Estrutura StItemPreVenda carregada com os dados do SL2
@obs	 O objeto oStSL2 sera adicionado ao atributo DetalhePreVenda:Itens que e um array de estruturas StItemPreVenda.
/*/
//--------------------------------------------------------
Static Function LJLoadItensPreVenda(oStSL2)

Default oStSL2 := WsClassNew("StructItemPreSale")

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

oStSL2:PRODUTO					:= Val(SL2->L2_PRODUTO)
oStSL2:QUANTIDADE				:= (SL2->L2_QUANT * 1000)
oStSL2:PRCUNITARIO	  			:= (SL2->L2_PRCTAB * 100)
oStSL2:PRCPROMO					:= 0
oStSL2:DESCRICAO				:= (SL2->L2_DESCRI)
oStSL2:VENDEDOR					:= Val(SL2->L2_VEND)
oStSL2:TPENTREGA	   			:= 0
oStSL2:RESERVA					:= 0
oStSL2:CRM						:= 0
oStSL2:TPDESCONTO				:= 3
oStSL2:CODPROMOCAO				:= 0
oStSL2:NIVELPROMOCAO			:= 0
oStSL2:CATEGORIA				:= 0
oStSL2:PERCDESCONTO				:= 0
oStSL2:VLRTOTALDESCONTO			:= (SL2->L2_VALDESC * 100)

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return oStSL2


//------------------------------------------------------------------------
/*/{Protheus.doc} LJCheckIntegracaoAtiva
Funcao responsavel em verificar se a Integracao Protheus x SIAC esta ativa 
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet Indica se a integracao esta habilitada
/*/
//------------------------------------------------------------------------
Static Function LJCheckIntegracaoAtiva()

Local lRet		:= .T.	//retorno da funcao
Local lMvLjSIAC	:= .F.	//valor do parametro MV_SCINTEG

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//verifica se o parametro MV_SCINTEG esta habilitado
lMvLjSIAC := SuperGetMv("MV_SCINTEG", .F., .F.)

If !lMvLjSIAC
	lRet := .F.
	LjSIACWrite(STR0002 + ". " + STR0110)
	//"Integração Protheus x SIAC desabilitada" #"Verifique se o parâmetro MV_SCINTEG está habilitado"
EndIf


LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJLoadVenda
Carrega os arrays: aSL1, aSL2 e aSL4Aux para atualizarem um registro existente ou serem passados como parametro pelo AutoExec().
@param   oStVenda	Estrutura de venda
@param   lExist		Indica se e um orcamento ja existente
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	Retorna .T. quando gravado OK
/*/
//--------------------------------------------------------
Static Function LJLoadVenda(oStVenda, lExist)

Local aSL1 		:= {}  								// Cabecalho da Venda
Local aSL2 		:= {}  								// Itens da Venda
Local aSL2Aux	:= {}								// Array Auxiliar de Itens da Venda
Local aSL4 		:= {} 								// Pagamentos da Venda
Local aSL4Aux	:= {}								// Array Auxiliar de Pagamentos
Local lRet		:= .T.								// Retorno da funcao
Local nI		:= 0								// Contador do For
Local nX		:= 0								// Contador do For
Local nY		:= 0								// Contador do For

//CABECALHO DA VENDA
Local cL1Num	:= "000000"							// A funcao GeraL1L2L4 ira atribuir um numero automaticamente
Local cOperador := ""								// Codigo do operador
Local cSerie	:= ""								// Num de Serie - Alimentada logo abaixo, pois depende de uma verificacao
Local nVendedor	:= Val( SuperGetMv("MV_VENDPAD",,"000001") )	// Codigo do Vendedor

//VALORES
Local nL1ValMerc:= 0								// L1_VALMERC
Local nL1ValBrut:= 0								// L1_VALBRUT
Local nL1DescNF := 0								// L1_DESCNF
Local cL1NumOrig:= Space(0)							// L1_NumOrig
Local cL1Operaca:= Space(0)							// L1_Operaca

//ITENS DA VENDA                        	
Local nL2VrUnit := 0								// L2_VRUNIT
Local nL2VlrItem:= 0								// L2_VLRITEM
Local dL2Entrega:= Space(0)							// L2_ENTRETGA

//PAGAMENTO
Local dL4Data  			:= dDataBase				// Dados do SL4 - data do sistema
Local cL4Forma 			:= Space(0)					// Dados do SL4
Local cL4AdmFin			:= Space(0)					// Dados do SL4
Local cL4NumCart		:= Space(0)					// Dados do SL4
Local cL4CodAut			:= Space(0)					// Dados do SL4
Local cL4DocTef			:= Space(0)					// Dados do SL4
Local cL4NsuTef			:= Space(0)					// Dados do SL4
Local cL4InsTitu		:= Space(0)					// Dados do SL4
Local nQtdParc 			:= 0       					// Quantidade de parcelas
Local cSeekSF4 			:= ""						// Chave para buscar o codigo da TEF
Local nTamL1Ven 		:= TamSX3("L1_VEND")[1]		// Tamanho do campo

Local nL1DINHEIR 		:= 0						// Valor do campo na SL1
Local nL1CHEQUES 		:= 0						// Valor do campo na SL1
Local nL1FINANC 		:= 0   						// Valor do campo na SL1
Local nL1CONVENI	 	:= 0						// Valor do campo na SL1
Local nL1CREDITO	 	:= 0						// Valor do campo na SL1
Local nL1CARTAO 		:= 0						// Valor do campo na SL1
Local nL1VLRDEBI		:= 0    					// Valor do campo na SL1
Local nTotalItensDesc 	:= 0    					// Soma dos descontos dados nos itens 
Local nParcelas			:= 0						// Controle do numero de parcelas utilizadas na venda
Local cL1CgcCli			:= ""						// CPF do cliente

Default oStVenda	:= WsClassNew("StVenda")
Default lExist		:= .F.

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se orcamento existe, o array e preenchido de forma diferente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExist 
	cL1Operaca 	:= "C"
	cL1NumOrig 	:= SL1->L1_NUM
	cL2Entrega 	:= "2"
EndIf

lRet := LJTrocaSerieAutomatica(oStVenda:CABCUPOM:NUMTERMINAL, oStVenda:CABCUPOM:NUMSEQOPERACAO, oStVenda:CABCUPOM:NUMCONTADORREINICIOOPERACAO)

If lRet
	//o terceiro pararametro, forca pegar serie, mesmo inativa, pois pode ter venda antiga que pode ser enviada
	cSerie := LJGetSerie(oStVenda:CABCUPOM:NUMTERMINAL, oStVenda:CABCUPOM:NUMCONTADORREINICIOOPERACAO, .T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtemos o CPF digitado na venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(oStVenda:CABCUPOM:IDSECUNDARIACLIENTE) .AND. Val(oStVenda:CABCUPOM:IDSECUNDARIACLIENTE) > 0
		cL1CgcCli := Right(oStVenda:CABCUPOM:IDSECUNDARIACLIENTE,11)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtemos o codigo do caixa Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cOperador := LJGetCaixa(oStVenda:CABCUPOM:CODOPERADOR)

	aSL1 :=	{	{"L1_FILIAL"	, xFilial("SL1")     			   		},;
				{"L1_NUM"		, cL1Num						  		},;
				{"L1_COMIS"		, 0	        					  		},;
				{"L1_CLIENTE"  	, SA1->A1_COD					 		},;
				{"L1_LOJA"  	, SA1->A1_LOJA					 		},;
				{"L1_TIPOCLI"  	, SA1->A1_TIPO					  		},;
				{"L1_VLRTOT"  	, oStVenda:CABCUPOM:VALORVENDA 			},;
				{"L1_VLRLIQ"  	, oStVenda:CABCUPOM:VALORVENDA			},;
				{"L1_DESCONT"  	, oStVenda:CABCUPOM:VALORDESCSUBTOTAL	},;
				{"L1_TROCO1"  	, oStVenda:CABCUPOM:VALORTROCO	  		},;
				{"L1_DOC"  		, oStVenda:CABCUPOM:NUMSEQOPERACAO 		},;
				{"L1_NUMCFIS"	, oStVenda:CABCUPOM:NUMSEQOPERACAO 		},;			
				{"L1_SERIE"  	, cSerie						   		},;
				{"L1_ESTACAO"	, oStVenda:CABCUPOM:NUMTERMINAL	  		},;
				{"L1_PDV"  		, oStVenda:CABCUPOM:NUMTERMINAL	  		},;	
				{"L1_EMISSAO"  	, oStVenda:CABCUPOM:DATAMOVTO	   		},;
				{"L1_DTLIM"  	, oStVenda:CABCUPOM:DATAMOVTO	   		},;
				{"L1_EMISNF"	, oStVenda:CABCUPOM:DATAMOVTO	   		},;
				{"L1_OPERADO"	, cOperador						  		},;
				{"L1_HORA"		, oStVenda:CABCUPOM:DTHRFIMVENDA  		},;
				{"L1_CONFVEN"	, "SSSSSSSSNSSS   "				  		},;
				{"L1_TIPO"  	, "V"									},;
				{"L1_IMPRIME"	, "1N"						 			},;
				{"L1_OPERACA"	, cL1Operaca					  		},;	
				{"L1_NUMORIG"	, cL1NumOrig					  		},;
				{"L1_STATUS"	, ""							  		},;
				{"L1_SITUA"		, "00"							  		},;
				{"L1_CGCCLI"	, cL1CgcCli								},;
				{"L1_CONDPG"	, "CN"							 		} ;				
			}                     
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MONTAGEM DOS ITENS DE VENDA ³
	//³aSL2[1][nI] Contem os campos³
	//|aSL2[2][nI] Contem os dados |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Aadd( aSL2,	{	"L2_FILIAL"		, "L2_NUM"			, "L2_ITEM"		, "L2_PRODUTO"	,;
					"L2_DESCRI"		, "L2_LOCAL"		, "L2_UM"		, "L2_TES"		,;
					"L2_CF"			, "L2_EMISSAO"		, "L2_VEND"		, "L2_DOC"    	,;
					"L2_SERIE" 		, "L2_PDV"			, "L2_QUANT"  	, "L2_VRUNIT"	,;
					"L2_VLRITEM"	, "L2_PRCTAB"		, "L2_VALDESC"	, "L2_DESCPRO"	,;
					"L2_SITTRIB"	, "L2_VENDIDO"		, "L2_GRADE"	, "L2_TABELA"	,;
					"L2_NUMORIG"	, "L2_RESERVA"		, "L2_ENTREGA"	, "L2_SITUA"	,;
					"L2_ITEMSD1"	, "L2_DESC"		 									})
					

	DbSelectArea("SB1")   
	SB1->( DbSetOrder(1) )	

	If lSBZ
		DbSelectArea("SBZ") 
		SBZ->( DbSetOrder(1) )
	EndIf
	                  
	nTotalItensDesc := 0

	For nI := 1 To Len(oStVenda:ITENSCUPOM)

		aSL2Aux := {}
		
		//se o vendedor for diferente do padrao, utilizamos ele
		If Type("oStVenda:ITENSCUPOM[nI]:CODVENDEDOR") == "N" .AND. oStVenda:ITENSCUPOM[nI]:CODVENDEDOR <> nVendedor
			nVendedor := oStVenda:ITENSCUPOM[nI]:CODVENDEDOR
		EndIf

		//WARNING - verificar se e necessario tratar o atributo, pois isso ja foi feito na funcao LJValidaVenda
		oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO	:= cValToChar(oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO)
		nL2VrUnit	:= oStVenda:ITENSCUPOM[nI]:VALORPRECOUNITARIO - ((oStVenda:ITENSCUPOM[nI]:VALORDESC + oStVenda:ITENSCUPOM[nI]:VALORDESCSUBTOTAL) / oStVenda:ITENSCUPOM[nI]:QTDEITEMVENDA)
		nL2VlrItem	:= (oStVenda:ITENSCUPOM[nI]:VALORVENDA - (oStVenda:ITENSCUPOM[nI]:VALORDESC + oStVenda:ITENSCUPOM[nI]:VALORDESCSUBTOTAL))
		dL2Entrega	:= ""

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao verifico se as informacoes existem (If DbSeek), |
		//³pois isso ja foi realizado na funcao LJValidaVenda  |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->( DbGoTop() )
		SB1->( MsSeek(xFilial("SB1") + oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO) )

		If lSBZ
			SBZ->( DbGoTop() )
			SBZ->( MsSeek(xFilial("SBZ") + oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO) )
			cSeekSF4 := SBZ->BZ_TS
		EndIf

		If Empty(cSeekSF4) 
			cSeekSF4 := IIF(Empty(SB1->B1_TS), SuperGetMv("MV_TESSAI", .F., "501"), SB1->B1_TS)
		EndIf   		

		SF4->( DbSetOrder(1) )	//F4_FILIAL + F4_CODIGO
		SF4->( MsSeek(xFilial("SF4") + cSeekSF4) )	

		Aadd( aSL2Aux,	xFilial()				   					) // L2_FILIAL
		Aadd( aSL2Aux,	cL1Num					  					) // L2_NUM
		Aadd( aSL2Aux,	StrZero(nI,2)				  				) // L2_ITEM
		Aadd( aSL2Aux,	SB1->B1_COD				 					) // L2_PRODUTO
		Aadd( aSL2Aux,	SB1->B1_DESC								) // L2_DESCRI
		Aadd( aSL2Aux,	SB1->B1_LOCPAD				   				) // L2_LOCAL
		Aadd( aSL2Aux,	SB1->B1_UM				 					) // L2_UM
		Aadd( aSL2Aux,	SF4->F4_CODIGO								) // L2_TES
		Aadd( aSL2Aux,	SF4->F4_CF				   					) // L2_CF
		Aadd( aSL2Aux,	oStVenda:CABCUPOM:DATAMOVTO		 			) // L2_EMISSAO
		Aadd( aSL2Aux,	StrZero(nVendedor, nTamL1Ven) 				) // L2_VEND
		Aadd( aSL2Aux,	oStVenda:CABCUPOM:NUMSEQOPERACAO 	  		) // L2_DOC
		Aadd( aSL2Aux,	cSerie 					   					) // L2_SERIE
		Aadd( aSL2Aux,	oStVenda:CABCUPOM:NUMTERMINAL		  		) // L2_PDV
		Aadd( aSL2Aux,	oStVenda:ITENSCUPOM[nI]:QTDEITEMVENDA		) // L2_QUANT
		Aadd( aSL2Aux,	nL2VrUnit									) // L2_VRUNIT
		Aadd( aSL2Aux,	nL2VlrItem				  					) // L2_VLRITEM
		Aadd( aSL2Aux,	oStVenda:ITENSCUPOM[nI]:VALORPRECOUNITARIO	) // L2_PRCTAB
		Aadd( aSL2Aux,	oStVenda:ITENSCUPOM[nI]:VALORDESC			) // L2_VALDESC
		Aadd( aSL2Aux,	oStVenda:ITENSCUPOM[nI]:VALORDESCSUBTOTAL	) // L2_DESCPRO
		Aadd( aSL2Aux,	oStVenda:ITENSCUPOM[nI]:CODLEGENDATRIB		) // L2_SITTRIB
		Aadd( aSL2Aux,	"S"											) // L2_VENDIDO
		Aadd( aSL2Aux,	"N"											) // L2_GRADE
		Aadd( aSL2Aux,	"1"											) // L2_TABELA
		Aadd( aSL2Aux,	cL1NumOrig									) // L2_NUMORIG
		Aadd( aSL2Aux,	Space(0)			  						) // L2_RESERVA
		Aadd( aSL2Aux,	dL2Entrega			   						) // L2_ENTREGA
		Aadd( aSL2Aux,	"04"										) // L2_SITUA
		Aadd( aSL2Aux,	"000000"									) // L2_ITEMSD1
		Aadd( aSL2Aux,	oStVenda:ITENSCUPOM[nI]:VALORDESC * 100 / ;
						(oStVenda:ITENSCUPOM[nI]:VALORPRECOUNITARIO * oStVenda:ITENSCUPOM[nI]:QTDEITEMVENDA)) // L2_DESC

		//adiciona item ao array aSL2
		Aadd( aSL2, aSL2Aux )

		nL1ValMerc 		+= oStVenda:ITENSCUPOM[nI]:VALORVENDA
		nTotalItensDesc += oStVenda:ITENSCUPOM[nI]:VALORDESC		

	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos percorrer todos os itens, temos o valor de L1_VALMERC e consequentemente| 
	//|os valores de L1_VALBRUT e L1_DESCNF, logo atribuimos eles ao array aSL1.	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nL1ValBrut 	:= nL1ValMerc
	nL1DescNF 	:= (100 * oStVenda:CABCUPOM:VALORDESCSUBTOTAL) / (nL1ValBrut - nTotalItensDesc)
	
	Aadd( aSL1,	{"L1_VALMERC"	, nL1ValMerc					} )
	Aadd( aSL1,	{"L1_VALBRUT"	, nL1ValBrut - nTotalItensDesc	} )
	Aadd( aSL1,	{"L1_DESCNF"	, nL1DescNF						} )
	Aadd( aSL1,	{"L1_VEND"		, StrZero(nVendedor, nTamL1Ven)	} )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MONTAGEM DOS PAGAMENTOS	   ³
	//³aSL4[1][nI] Contem os campos³
	//|aSL4[2][nI] Contem os dados |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aSL4, 	{	"L4_FILIAL"	, "L4_NUM"		, "L4_FORMA"	, "L4_VALOR"	,;
					"L4_CGC"	, "L4_SITUA"	, "L4_DATA"		, "L4_ADMINIS"	,;
					"L4_NUMCART", "L4_AGENCIA"	, "L4_CONTA"	, "L4_TELEFON"	,; 
					"L4_DATATEF", "L4_HORATEF"	, "L4_DOCTEF"	, "L4_AUTORIZ"	,;
					"L4_NSUTEF"	, "L4_INSTITU"	, "L4_VENDTEF"	, "L4_ACRSFIN"	} )
	                                        
	// reseta os valores  
	nParcelas 	:= 0
	nL1DINHEIR 	:= 0
	nL1CHEQUES 	:= 0
	nL1FINANC	:= 0
	nL1CONVENI 	:= 0
	nL1CREDITO 	:= 0
	nL1CARTAO 	:= 0
	nL1VLRDEBI	:= 0
	
	For nI := 1 To Len(oStVenda:PAGAMENTOS)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for NCC, nao geramos SL4, pois na explosao do GrvBatch ele nao pode gerar um titulo para NCC³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oStVenda:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO	 == "NCC"
			Aadd( aSL4Aux, xFilial("SL4"))			// L4_FILIAL
			Aadd( aSL4Aux, cL1Num)					// L4_NUM	
			Aadd( aSL4Aux, "")						// L4_FORMA
			Aadd( aSL4Aux, 0 )						// L4_VALOR
			Aadd( aSL4Aux, "")						// L4_CGC
			Aadd( aSL4Aux, "")						// L4_SITUA
			Aadd( aSL4Aux, CriaVar("L4_DATA") )		// L4_DATA
			Aadd( aSL4Aux, "")						// L4_ADMINIS
			Aadd( aSL4Aux, "")	   					// L4_NUMCART
			Aadd( aSL4Aux, "")				   		// L4_AGENCIA
			Aadd( aSL4Aux, "")						// L4_CONTA	
			Aadd( aSL4Aux, "")						// L4_TELEFON
			Aadd( aSL4Aux, "")						// L4_DATATEF
			Aadd( aSL4Aux, "")	   			  		// L4_HORATEF
			Aadd( aSL4Aux, "")						// L4_DOCTEF
			Aadd( aSL4Aux, "")	   					// L4_AUTORIZ
			Aadd( aSL4Aux, "")	   					// L4_NSUTEF
			Aadd( aSL4Aux, "")						// L4_INSTITU
			Aadd( aSL4Aux, "")	   					// L4_VENDTEF
			Aadd( aSL4Aux, 0 )						// L4_ACRSFIN
			
			//adiciona pagamento ao array aSL4
			Aadd( aSL4, aSL4Aux )
			aSL4Aux := {}

			Loop
		EndIf

		nParcelas++	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento dos dados recebidos pelo Web Services³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cL4Forma 	:= oStVenda:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO		
		cL4CodAut	:= PadR(oStVenda:PAGAMENTOS[nI]:CODAUTORIZACAO, TamSx3("L4_AUTORIZ")[1])
		cL4DocTef	:= PadR(oStVenda:PAGAMENTOS[nI]:CODAUTORIZACAO, TamSx3("L4_DOCTEF")[1] )
		cL4NsuTef	:= PadR(oStVenda:PAGAMENTOS[nI]:CODAUTORIZACAO, TamSx3("L4_NSUTEF")[1] )
		cL4Institu	:= Space(0)
		nQtdParc	:= oStVenda:PAGAMENTOS[nI]:QTDEPARCELA		//utilizado para gerar n parcelas em casos de TEF

		If AllTrim(cL4Forma) $ "CH|CC|CD|FI|CO"
			If AllTrim(cL4Forma) $ "CH|CC|CD"
				dL4Data	:= LJTransformaValor(oStVenda:PAGAMENTOS[nI]:DTDEPOSITO, "AAAA-MM-DD")
			Else
				dL4Data	:= oStVenda:CABCUPOM:DATAMOVTO
			EndIf

			If cL4FORMA == "CH"
				cL4AdmFin	:= cValToChar(oStVenda:PAGAMENTOS[nI]:NUMBANCO)
				cL4NumCart	:= cValtoChar(oStVenda:PAGAMENTOS[nI]:NUMCHEQUE)
			Else //WARNING - verificar se o tratamento abaixo e necessario, pois isso ja e feito na funcao LJValidaVenda
				cL4AdmFin	:= StrZero(Val(oStVenda:PAGAMENTOS[nI]:CODADMINISTRADORAINTEGRACAO), TamSx3("AE_COD")[1])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se depender de Adm. Financeira, posiciona no SAE. Nao verifico	|
				//³se AE_COD existe, pois isso ja foi feito na funcao LJValidaVenda.|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SAE->( DbSetOrder(1) )	//AE_FILIAL + AE_COD
				SAE->( MsSeek(xFilial("SAE") + cL4AdmFin) )
				cL4NumCart	:= oStVenda:PAGAMENTOS[nI]:NUMCARTAO
				cL4Institu	:= SAE->AE_DESC
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta aSL1 com as info de pagamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case AllTrim(cL4Forma) $ "R$"
				nL1DINHEIR 	+= oStVenda:PAGAMENTOS[nI]:VALORFINALIZ - oStVenda:CABCUPOM:VALORTROCO
	
			Case AllTrim(cL4Forma) $ "CH"
			    nL1CHEQUES 	+= oStVenda:PAGAMENTOS[nI]:VALORFINALIZ - oStVenda:PAGAMENTOS[nI]:VALORENCARGO
	
	   		Case AllTrim(cL4Forma) $ "FI"  
	   	   		nL1FINANC  	+= oStVenda:PAGAMENTOS[nI]:VALORFINALIZ
	
			Case AllTrim(cL4Forma) $ "CO" 
				nL1CONVENI  += oStVenda:PAGAMENTOS[nI]:VALORFINALIZ
	
			Case AllTrim(cL4Forma) $ "BT"
				nL1CREDITO  += oStVenda:PAGAMENTOS[nI]:VALORFINALIZ
				Loop
	
			Case AllTrim(cL4Forma) $ "CC|CD"
				Aadd( aSL1, {"L1_DOCTEF"	, cL4DocTef}	)
				Aadd( aSL1, {"L1_AUTORIZ"	, cL4CodAut}	)
				Aadd( aSL1, {"L1_NSUTEF"	, cL4NsuTef}	)
				Aadd( aSL1, {"L1_INSTITU"	, cL4Institu}	)
				Aadd( aSL1, {"L1_VENDTEF"	, "S"}			)		
				
				If AllTrim(cL4FORMA) $ "CC"
					nL1CARTAO  	+= oStVenda:PAGAMENTOS[nI]:VALORFINALIZ
				Else 
					nL1VLRDEBI  += oStVenda:PAGAMENTOS[nI]:VALORFINALIZ
				EndIf
		EndCase
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³A funcao LJCriaParcelas, retorna os dados de cada parcela³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim(cL4Forma) $ "CC|CD|CO|FI"
			aParcelas := LJCriaParcelas( cL4Forma	, (oStVenda:PAGAMENTOS[nI]:VALORFINALIZ - oStVenda:PAGAMENTOS[nI]:VALORENCARGO),;
										 dL4Data	, nQtdParc		, cL4AdmFin	)
		Else
			aParcelas := LJCriaParcelas( cL4Forma	, (oStVenda:PAGAMENTOS[nI]:VALORFINALIZ - oStVenda:PAGAMENTOS[nI]:VALORENCARGO),;
								 		 dL4Data	 )
		EndIf

		For nX := 1 to Len(aParcelas)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alimenta aSL4Aux³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd( aSL4Aux, xFilial("SL4")  												   						 			)	// L4_FILIAL
			Aadd( aSL4Aux, cL1Num		   														 							)	// L4_NUM	
			Aadd( aSL4Aux, cL4Forma																  							)	// L4_FORMA
			Aadd( aSL4Aux, aParcelas[nX][1]																					)	// L4_VALOR
			Aadd( aSL4Aux, SA1->A1_CGC	  																					)	// L4_CGC
			Aadd( aSL4Aux, Space(0)		   											 		 								)	// L4_SITUA
			Aadd( aSL4Aux, aParcelas[nX][3]														 							)	// L4_DATA
			Aadd( aSL4Aux, cL4AdmFin	   														  							)	// L4_ADMINIS
			Aadd( aSL4Aux, PADR(oStVenda:PAGAMENTOS[nI]:NUMCARTAO, TamSx3("L4_NUMCART")[1])			  					)	// L4_NUMCART
			Aadd( aSL4Aux, PADR(oStVenda:PAGAMENTOS[nI]:NUMAGENCIA, TamSx3("L4_AGENCIA")[1])	   							)	// L4_AGENCIA
			Aadd( aSL4Aux, PADR(oStVenda:PAGAMENTOS[nI]:NUMCONTACORRENTE, TamSx3("L4_CONTA")[1])  							)	// L4_CONTA	
			Aadd( aSL4Aux, PADR(oStVenda:PAGAMENTOS[nI]:NUMTELEFONE, TamSx3("L4_TELEFON")[1])								)	// L4_TELEFON
			Aadd( aSL4Aux, LJGeraString(LJTransformaValor(oStVenda:PAGAMENTOS[nI]:DTHRTRANSACAO, "AAAA-MM-DD", , .T.))		)	// L4_DATATEF
			Aadd( aSL4Aux, LJTransformaValor(oStVenda:PAGAMENTOS[nI]:DTHRTRANSACAO, "HORA", , .T.)	   						)	// L4_HORATEF
			Aadd( aSL4Aux, cL4DocTef														 								)	// L4_DOCTEF
			Aadd( aSL4Aux, cL4CodAut														  								)	// L4_AUTORIZ
			Aadd( aSL4Aux, cL4NsuTef															 							)	// L4_NSUTEF
			Aadd( aSL4Aux, cL4Institu															  							)	// L4_INSTITU
			Aadd( aSL4Aux, IIF(AllTrim(cL4Forma) $ "CC|CD", "S", "")										   				)	// L4_VENDTEF
			Aadd( aSL4Aux, oStVenda:PAGAMENTOS[nI]:VALORENCARGO	/ oStVenda:PAGAMENTOS[nI]:QTDEPARCELA						)	// L4_ACRSFIN
			
			Aadd( aSL4, aSL4Aux )
			aSL4Aux := {}
		Next nX                     
	Next nI                                  

	// Grava pagamento na tabela SL1
	Aadd( aSL1, {"L1_DINHEIR"	, nL1DINHEIR})
	Aadd( aSL1, {"L1_CHEQUES"	, nL1CHEQUES})
	Aadd( aSL1, {"L1_FINANC"	, nL1FINANC	})
	Aadd( aSL1, {"L1_CONVENI"	, nL1CONVENI})
	Aadd( aSL1, {"L1_CREDITO"	, nL1CREDITO})
	Aadd( aSL1, {"L1_CARTAO"	, nL1CARTAO	})
	Aadd( aSL1, {"L1_VLRDEBI"	, nL1VLRDEBI})
	
	//Adiciona um valor ao campo L1_PARCELA³
	Aadd( aSL1, {"L1_PARCELA"	, nParcelas	})
	  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra todos os campos que serao gravados em SL1/SL2/SL4|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(aSL1)
		LjSIACWrite(aSL1[nI][1] + " = " + LJGeraString(aSL1[nI][2]))
	Next nI
	
	For nI := 2 To Len(aSL2)
		For nY := 1 To Len(aSL2[1])
			LjSIACWrite(aSL2[1][nY] + " = " + LJGeraString(aSL2[nI][nY]))
		Next nY
	Next nI

	For nI := 2 To Len(aSL4)
		For nY := 1 To Len(aSL4[1])
			LjSIACWrite(aSL4[1][nY] + " = " + LJGeraString(aSL4[nI][nY]))
		Next nY
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a gravacao das tabelas SL1/SL2 e SL4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumRet := GeraL1L2L4(aSL1, aSL2, aSL4, oStVenda:CABCUPOM:NUMTERMINAL)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a venda foi incluida com exito³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := Substr(cNumRet, 1, 2) == "OK"
	If lRet
		LjSIACWrite(STR0050)	//Grava o _SITUA para que a venda seja consumida pelo GrvBatch
		ConfL1L2L4(Substr(cNumRet, 4, 6 ), oStVenda:CABCUPOM:NUMTERMINAL)
	Else
		LjSIACWrite(STR0049)  //"Falha ao gravar as tabelas SL1/SL2 e SL4"
	EndIf                                                                
Else
	LjSIACWrite(STR0037) //"Série inválida"
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJGetSerie
Retornar um novo numero de serie quando ha alteracao de CRO
@param   cEstacao	Codigo da Estacao
@param   cCRO		Numero de CRO
@param   lDisable	Indica se pode procurar por series desabilitadas
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  cSerie	Numero de serie disponibilizado
/*/
//--------------------------------------------------------
Static Function LJGetSerie(cEstacao, cCRO, lDisable)

Local cSerie	:= ""						// Numero de serie 
Local aArea		:= GetArea()				// Armazena o alias ativo
Local nLGCod	:= TamSx3("LG_CODIGO")[1]	//tamanho do campo LG_CODIGO
Local nLGCro	:= TamSx3("LG_CRO")[1]		//tamanho do campo LG_CRO

Default cEstacao := CriaVar("LG_CODIGO")
Default cCRO	 := 0
Default lDisable := .F.	//indica se pode procurar por series desabilitadas

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0104) //"Obtendo a série cadastrada na estação"

cEstacao := StrZero( Val(cEstacao)	, nLGCod )
cCRO	 := StrZero( Val(cCRO)		, nLGCro )

DbSelectArea("SL6")
SL6->( dbOrderNickName("SIAC_CRO") )

DbSelectArea("SLG")
SLG->( DbSetOrder(1) )	//LG_FILIAL + LG_ESTACAO

If SLG->( DbSeek(xFilial("SLG") + cEstacao) )
	If cCRO == SLG->LG_CRO
		cSerie := SLG->LG_SERIE
		LjSIACWrite(STR0027 + cSerie)	//"Série: "
	ElseIf lDisable .AND. SL6->( DbSeek(xFilial("SL6") + cEstacao + cCRO) )
		cSerie := SL6->L6_SERIE
		LjSIACWrite(STR0028 + cSerie)	//"Série desabilitada: "
	Else
		cSerie := ""
		LjSIACWrite(STR0029)	//"Série não corresponde ao CRO enviado"
	EndIf
Else
	//Registro no log o Alias|IndexOrd|Index Key
	LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SLG") + cEstacao) )
	LjSIACWrite(STR0004) //"Registro não localizado"
EndIf

RestArea(aArea)                  

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return cSerie


//--------------------------------------------------------
/*/{Protheus.doc} LJBuscaCliente
Posiciona o SA1 de acordo com o CPF, ou no cliente padrao
@param   cCgc		CPF/CNPJ do cliente
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. quando posicionado corretamente
/*/
//--------------------------------------------------------
Static Function LJBuscaCliente(cCgc)

Local cMvCliPad		:= SuperGetMV("MV_CLIPAD", .F., "000001" )	// Parametro Cliente padrao
Local cMvLojaPad	:= SuperGetMV("MV_LOJAPAD", .F., "01")		// Parametro Loja padrao
Local nRet			:= 0	//0-Localizado / 1-Cliente Nao Localizado / 2-Cliente e Cliente Padrao nao Localizado

Default cCGC		:= ""

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

cCgc := StrTran(StrTran(StrTran(AllTrim(cCgc), "/", ""), ".", ""), "-", "")
LjSIACWrite(STR0003 + cCGC ) //"CPF formatado: "

If CGC( Right(cCgc, 11), , .F. )
	cCgc := Right(cCgc, 11)
ElseIf CGC( Right(cCgc, 14), , .F. )
	cCgc := Right(cCgc, 14)
EndIf

DbSelectArea("SA1")
SA1->( DbSetOrder(3) )	//A1_FILIAL + A1_CGC

//Registro no log o Alias|IndexOrd|Index Key
LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SA1") + cCgc) )

If !SA1->( DbSeek(xFilial("SA1") + cCgc) )
	LjSIACWrite(STR0004) //"Registro não localizado"
	nRet := 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao localizar o cliente, utilize o cliente padrao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LjSIACWrite(STR0005 + cMVClipad + cMVLojaPad) //"Realizando a busca por cliente e loja padrão: "
	
	SA1->( DbSetOrder(1) )	//A1_FILIAL + A1_COD + A1_LOJA
	
	//Registro no log o Alias|IndexOrd|Index Key
	LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SA1") + cMVCliPad + cMvLojaPad) )
	
	If !SA1->( DbSeek(xFilial("SA1") + cMVCliPad + cMvLojaPad) )
		nRet := 2
		LjSIACWrite(STR0011) //"Cliente requisitado e cliente padrão não localizados"
	EndIf
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return nRet


//--------------------------------------------------------
/*/{Protheus.doc} LJValidaVenda
Valida as informacoes passadas da venda antes de gravar nas tabelas do SIGALOJA
@param   oStVenda	Estrutura de venda
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. quando a venda foi validada
/*/
//--------------------------------------------------------
Static Function LJValidaVenda(oStVenda)

Local nTamAECod		:= TamSx3("AE_COD")[1]	   				// Tamanho do campo no Sx3
Local cTes			:= ""					   				// TES de Saida do Produto
Local lRet			:= .T.					   				// Retorno da funcao
Local nI			:= 0 					  				// Contador
Local nTamCodigo	:= SuperGetMv("MV_SCTMCOD", .F., 7)	// Qtd de digitos do codigo de produto

Default oStVenda	:= WsClassNew("StVenda")

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

BEGIN SEQUENCE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a venda possui um valor total|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oStVenda:CABCUPOM:VALORVENDA <= 0
		LjSIACWrite(STR0052)	//"Venda da venda é menor ou igual a zero"
		BREAK
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a venda possui itens e pagamentos|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(oStVenda:ITENSCUPOM) .OR. Empty(oStVenda:PAGAMENTOS)
		LjSIACWrite(STR0053)	//"Venda sem itens ou formas de pagamento"
		BREAK
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo de operador do SIAC existe na tabela de caixas do Protheus|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( LJGetCaixa(oStVenda:CABCUPOM:CODOPERADOR) )
		LjSIACWrite(STR0054)	//"Operador SIAC não cadastrado no Protheus"
		BREAK
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se os produtos estao cadastrados no Protheus|
	//| e se todos possuem uma TES de saida cadastrada.     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To Len(oStVenda:ITENSCUPOM) //array de Itens da Venda

		oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO := StrZero(oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO, nTamCodigo )
		
		//verifica se o produto esta cadastrado
		DbSelectArea("SB1")	
		SB1->( DbSetOrder(1) )	//B1_FILIAL + B1_COD
		If !SB1->( MsSeek(xFilial("SB1") + oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO) )
			LjSIACWrite(STR0108 + oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO) //"Produto não cadastrado: "
			BREAK
		EndIf
		
		If lSBZ
			LjSIACWrite(STR0055)	//"Procurando pela TES de Saida na tabela SBZ"
			DbSelectArea("SBZ")
			SBZ->( DbSetOrder(1) )	//BZ_FILIAL + BZ_COD
			If SBZ->( MsSeek(xFilial("SBZ") + oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO) )	
				cTes := SBZ->BZ_TS
			EndIf
		EndIf
		
		If Empty(cTes)
			LjSIACWrite(STR0056)	//"Procurando pela TES de Saida na tabela SB1"
			If !Empty(SB1->B1_TS) //( MsSeek(xFilial("SB1") + oStVenda:ITENSCUPOM[nI]:CODINTERNOPRODUTO) )
				cTes := SB1->B1_TS
			Else
				LjSIACWrite(STR0057)	//"Procurando pela TES de Saida no parametro MV_TESSAI"
				cTes := SuperGetMV("MV_TESSAI",,,"501")
			EndIf
		EndIf
		
		DbSelectArea("SF4")
		SF4->( DbSetOrder(1) )	//F4_FILIAL + F4_CODIGO 
		If !SF4->( MsSeek(xFilial("SF4") + cTes) )
			LjSIACWrite(STR0058) //"A TES de Saída do produto não está cadastrada na tabela SF4"
			BREAK
		EndIf

	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for uma venda que exija Adm. Financeira, verificamos|
	//|se o codigo recebido esta cadastrado na tabela SAE     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	DbSelectArea("SAE")
	SAE->( DbSetOrder(1) )	//AE_FILIAL + AE_COD
	
	For nI := 1 To Len(oStVenda:PAGAMENTOS)		//array de Pagamentos

		If !Empty(oStVenda:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO)
			If AllTrim(oStVenda:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO) $ "CC|CD|FI|CO"
				If !Empty(oStVenda:PAGAMENTOS[nI]:CODADMINISTRADORAINTEGRACAO)
					oStVenda:PAGAMENTOS[nI]:CODADMINISTRADORAINTEGRACAO := StrZero(Val(oStVenda:PAGAMENTOS[nI]:CODADMINISTRADORAINTEGRACAO), nTamAECod)

					If Empty(oStVenda:PAGAMENTOS[nI]:CODADMINISTRADORAINTEGRACAO) .OR. ;
					!SAE->( MsSeek(xFilial("SAE") + oStVenda:PAGAMENTOS[nI]:CODADMINISTRADORAINTEGRACAO) )
						LjSIACWrite(STR0061)	//"Administradora Financeira não localizada"
						BREAK
					EndIf

				Else
					LjSIACWrite(STR0059)	//"codAdministradoraIntegracao não enviado"
					BREAK
				EndIf
			EndIf
		Else
			LjSIACWrite(STR0060)	//"codFinalizIntegracao não enviado"
			BREAK
		EndIf

	Next nI

RECOVER
	lRet := .F.

END SEQUENCE

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJTransformaValor
Converte valores o dado forncecido para o tipo desejado
@param   xParam			Dado de origem
@param   xMask			Tipo de dado para ser convertido
@param   nTam			Tamanho do campo para retorno
@param   lForcarString	Indica se o retorno deve ser forcado a ser do tipo String
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  xRet			Dado convertipo para o tipo indicado
/*/
//--------------------------------------------------------
Static Function LJTransformaValor(xParam, xMask, nTam, lForceSTR)

Local xRet			:= ""		// Retorno da funcao
Local cYear			:= ""		// Ano

Default xParam 		:= ""		// Variavel de origem
Default xMask		:= ""		// Mascara do valor
Default nTam		:= 6		// indica a quantidade de caracteres a ser utilizado
Default lForceSTR	:= .F.		// se a variavel for Nil, retorna um espaco em branco

If xParam == Nil
	xParam := ""
EndIf

Do Case
	Case xMask == "AAAA-MM-DD"		//converte em AAAAMMDD
		xRet := StoD( SubStr(StrTran(AllTrim(xParam), "-", ""), 01 ,08) )
	Case xMask == "AAAAMMDD"		//converte em AAAA-MM-DD
		xRet := StrZero(Year(xParam), 4) + "-" + StrZero(Month(xParam), 2) + "-" + StrZero(Day(xParam), 2)
	Case xMask == "HORA"			//converte em HHMM
		xRet := SubStr( StrTran(AllTrim(xParam), "-", ""), 10, 13 )
	Case xMask == "VLR"
		xRet := Round( xParam/100, 4 )
	Case xMask == "QTD"
		xRet := Round( xParam/1000,	2 )
	Case xMask == "COO"				//adizionar 0 a esquerda
		xRet := StrZero(xParam, nTam)
	Case xMask == "DDMMYY"
		//retorna os dois primeiros digitos do ano - ex: 2012 -> 20
		cYear := SubStr(cValToChar(Year(dDataBase)), 1, 2)
		xRet := CtoD( SubStr(xParam, 1,2) + "/" + SubStr(xParam, 3,2) + "/" + cYear + SubStr(xParam, 5,2) )
	OtherWise
		xRet := xParam
EndCase

If lForceSTR .AND. (xRet == Nil .OR. Empty(xRet))
	xRet := ""
EndIf

Return xRet


//--------------------------------------------------------
/*/{Protheus.doc} LJGetCaixa
Retorna o codigo de caixa do Protheus, de acordo com o codigo do operador
@param   cCodSiac	Codigo de operador do SIAC
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  cCaixa		Codigo do caixa no Protheus
/*/
//--------------------------------------------------------
Static Function LJGetCaixa(cCodSiac)

Local cCaixa		:= ""			//Codigo do Caixa
Local aArea			:= GetArea()	//Armazena a area ativa
Default cCodSiac	:= 0			//Codigo de Operador SIAC

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0047) //Obtendo o caixa Protheus
                               
DbSelectArea("SLF")
SLF->( DbSetOrder(2) ) //LF_FILIAL + LF_CODSIAC

//Registro no log o Alias|IndexOrd|Index Key
LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SLF") + cCodSiac) )
	
If SLF->( DbSeek(xFilial("SLF") + cCodSiac) )
	cCaixa := SLF->LF_COD
	LjSIACWrite(STR0048 + cCaixa) //"Caixa Protheus: "
Else
	LjSIACWrite(STR0004) //"Registro não localizado"
EndIf

RestArea(aArea)

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return cCaixa


//--------------------------------------------------------
/*/{Protheus.doc} LJBaixaNCC
Executa baixa da NCC
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. quando a baixa foi realizada com sucesso
/*/
//--------------------------------------------------------
Static Function LJBaixaNCC()

Local lRet		:= .T.									// Retorno da funcao
Local cSitua	:= "OK"									// MDJ_SITUA
Local cDocCred	:= ""									// DOC gerado pela NCC
Local nValorGer	:= 0									// Valor gerado pela NCC
Local nRecnoSE1	:= 0									// R_E_C_N_O_ da SE1
Local aMDK		:= {}									// Array de gravacao da MDK
Local aMDJValue := {}									// Valores da MDJ
Local aMDKValue := {}									// Valores da MDK
Local aArea		:= GetArea()   							// Armazena a area corrente

Private lMsErroAuto := .F.

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0032)	//"Realizando a baixa da NCC"

BEGIN SEQUENCE
	If AliasIndic("MDJ") .AND. AliasIndic("MDK")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizamos os campos MDJ/MDK com os dados do cupom fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aMDJValue := {	{"MDJ_DOC"	 , SL1->L1_DOC   	},;
						{"MDJ_SERIE" , SL1->L1_SERIE 	},;
						{"MDJ_OPERAD", SL1->L1_OPERADO	}}

		aMDKValue := {	{"MDK_DOC"	 , SL1->L1_DOC  	},;
						{"MDK_SERIE" , SL1->L1_SERIE } }

		DbSelectArea("MDJ")
		MDJ->( DbSetOrder(3) ) //MDJ_FILIAL + MDJ_NUMORC

		//Registro no log o Alias|IndexOrd|Index Key		
		LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDJ") + SL1->L1_NUM) )

		If MDJ->( DbSeek(xFilial("MDJ") + SL1->L1_NUM) ) .AND. MDJ->MDJ_SITUA == "NP"

			If !FRTGeraSL("MDJ", aMDJValue, .F.) //.F. indica que se trata de uma alteracao
				LjSIACWrite(STR0062 + "MDJ") //"Falha ao atualizar a tabela"
				BREAK
			EndIf

			DbSelectArea("MDK")
			MDK->( DbSetOrder(2) ) //MDK_FILIAL + MDK_NUMORC

			//Registro no log o Alias|IndexOrd|Index Key
			LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDK") + SL1->L1_NUM) )

			If MDK->( DbSeek(xFilial("MDK") + SL1->L1_NUM) )
				
				While MDK->( !EoF() ) .AND. MDJ->MDJ_FILIAL + MDJ->MDJ_NUMORC == MDK->MDK_FILIAL + MDK->MDK_NUMORC

					If !FRTGeraSL("MDK", aMDKValue, .F.)
						LjSIACWrite(STR0062 + "MDK") //"Falha ao atualizar a tabela"
						BREAK		
					EndIf

					MDK->( DbSkip() )
				End

			Else
				LjSIACWrite(STR0004) //"Registro não localizado"
				BREAK
			EndIf
		Else
			LjSIACWrite(STR0004) //"Registro não localizado"
			BREAK
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Baixamos as NCCs pendentes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MDJ->( DbSetOrder(1) )	//MDJ_FILIAL + MDJ_DOC + MDJ_SERIE + MDJ_CLIENT + MDJ_LOJA

		//Registro no log o Alias|IndexOrd|Index Key
		LjSiacWrite( STR0105 + "MDJ" + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDJ") + SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA) )
			
		//Localiza o cabecalho da NCC vinculada a venda
		If MDJ->( DbSeek(xFilial("MDJ") + SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA) ) .AND. MDJ->MDJ_SITUA == "NP"
				
			// Procura os itens da NCC
			MDK->( DbSetOrder(1) )	//MDK_FILIAL + MDK_DOC + MDK_SERIE + MDK_CLIENTE + MDK_LOJA + MDK_SITUA

			//Registro no log o Alias|IndexOrd|Index Key
			LjSiacWrite( STR0105 + "MDK" + "|" + cValToChar(IndexOrd()) + "|" + (MDJ->MDJ_FILIAL + MDJ->MDJ_DOC + MDJ->MDJ_SERIE + MDJ->MDJ_CLIENT + MDJ->MDJ_LOJA) )
			
			If MDK->( DbSeek(MDJ->MDJ_FILIAL + MDJ->MDJ_DOC + MDJ->MDJ_SERIE + MDJ->MDJ_CLIENT + MDJ->MDJ_LOJA) )
				//Localiza os itens da NCC vinculada a venda
				While MDK->( !EoF() ) .AND.(MDK->MDK_FILIAL+MDK->MDK_DOC+MDK->MDK_SERIE+MDK->MDK_CLIENT+MDK->MDK_LOJA==;
									MDJ->MDJ_FILIAL+MDJ->MDJ_DOC+MDJ->MDJ_SERIE+MDJ->MDJ_CLIENT+MDJ->MDJ_LOJA)				
					
					//Adiciona os dados para o aMDK(aNccItens)
					AAdd(aMDK ,{ .T.			, MDK->MDK_SALDO	, MDK->MDK_TITULO, 	MDK->MDK_DTNCC	,;
								MDK->MDK_NUMREC	, MDK->MDK_SALDO2	, MDK->MDK_MVMOED,	MDK->MDK_MOEDA	,;
								MDK->MDK_PREFIX	, MDK->MDK_PARCEL	, MDK->MDK_TIPO						})
	               	MDK->( DbSkip() )
			    End
			Else
				LjSIACWrite(STR0004) //"Registro não localizado"
			EndIf

			If Len(aMDK) > 0

				//Verifica qual vai ser a operacao
				If MDJ->MDJ_OPER == "B"

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gera nova NCC para o cliente, caso seja necessario³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If MDJ->MDJ_NCCGER > 0
						lRet := StaticCall( WSFRTNCC		, FrtIncluiNCC		,;
											aMDK			, MDJ->MDJ_NCCUSA	, MDJ->MDJ_NCCGER	, MDJ->MDJ_DOC		,;
											MDJ->MDJ_SERIE	, MDJ->MDJ_OPERAD	, MDJ->MDJ_EMIS		, MDJ->MDJ_CLIENT	,;
											MDJ->MDJ_LOJA	, @nValorGer		)
						If !lRet
							LjSIACWrite(STR0063 + "FrtIncluiNCC")	//"Erro ao executar a função :"
							BREAK
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inclui tipo CR para as NCCs usadas na venda³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lRet := StaticCall( WSFRTNCC		, FrtIncluiCR		,;
										MDJ->MDJ_SERIE	, @cDocCred			, @nRecnoSE1		, MDJ->MDJ_DOC		,;
										MDJ->MDJ_SERIE	, MDJ->MDJ_CLIENT	, MDJ->MDJ_LOJA		, MDJ->MDJ_CREDIT	,;
										MDJ->MDJ_OPERAD	, MDJ->MDJ_NCCUSA	, MDJ->MDJ_NCCGER 	, aMDK				)

					If lRet
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Inclui a compensacao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lRet := StaticCall( WSFRTNCC	, FrtInMovNCC	,;
											aMDK		, nRecnoSE1		, MDJ->MDJ_OPERAD )
						If !lRet
							LjSIACWrite(STR0063 + "FrtInMovNCC")	//"Erro ao executar a função: "
							BREAK
						EndIf
					Else
						LjSIACWrite(STR0063 + "FrtIncluiCR")	//"Erro ao executar a função: "
						BREAK
					EndIf

					If !lRet
						cSitua := "ER"
					EndIf					

					Frt060MDJok(MDJ->MDJ_DOC,MDJ->MDJ_SERIE,MDJ->MDJ_CLIENT,MDJ->MDJ_LOJA, cSitua)

					MDJ->( DbSetOrder(3) )
					
					//Registro no log o Alias|IndexOrd|Index Key
					LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDJ") + SL1->L1_NUM) )
					
					If MDJ->( DbSeek(xFilial("MDJ") + SL1->L1_NUM) )
						RecLock("MDJ", .F.)
							MDJ->( DbDelete() )
						MDJ->( MsUnlock() )

						MDK->( DbSetOrder(2) )						
						//Registro no log o Alias|IndexOrd|Index Key
						LjSiacWrite( STR0105 + "MDK" + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDK") + SL1->L1_NUM) )
						
						If MDK->( DbSeek(xFilial("MDK") + SL1->L1_NUM) )
							While MDK->( MDK_FILIAL + MDK_NUMORC ) == xFilial("MDK") + SL1->L1_NUM
								RecLock("MDK", .F.)
									MDK->( DbDelete() )
								MDK->( MsUnlock() )
								MDK->( DbSkip() )
							End
						EndIf
					EndIf

				Else
					LjSIACWrite(STR0064) //"Não se trata de uma operação de baixa"
					BREAK
				EndIf

			EndIf

		Else
			LjSIACWrite(STR0004)	//"Registro não localizado"
			BREAK
		EndIf

	Else
		LjSIACWrite(STR0065)	//"As tabelas MDJ e MDK não existem"
		BREAK
	EndIf

RECOVER
	lRet := .F.

END SEQUENCE

RestArea( aArea )

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------------
/*/{Protheus.doc} LjIncTitBx
Funcao que cria o titulo a ser baixado (correspondente bancario)
@param   oRecbto	Estrutura de recebimento    7
@param   aTitulo	Array de gravacao do titulo
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. Quando o titulo foi gerado com sucesso
/*/
//--------------------------------------------------------------
Static Function LjIncTitBx( oRecbto, aTitulo )

Local lRet			:= .T.										// Retorno da funcao
Local aSE1			:= {}										// Array de gravacao do SE1
Local cPrefixo		:= Criavar("E1_PREFIXO")					// Prefixo do titulo
Local cTipo			:= PadR("FI", TamSx3("E1_TIPO")[1])		// Tipo do titulo
Local cNatureza		:= "FINAN"									// Warning - depende do E1_TIPO
Local cCodCli		:= SuperGetMV("MV_CLIPAD"	,, "000001")	// Codigo do cliente padrao
Local cLojaCli		:= SuperGetMV("MV_LOJAPAD"	,, "01")		// Codigo da loja padrao
Local nX			:= 0										// Contador de campos
Local nI			:= 0										// Contador principal

Default oRecbto		:= WsClassNew("StRecebimento")
Default aTitulo		:= {}

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0066) //"Preparando para incluir o título"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtemos o prefixo do titulo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPrefixo := LJGetSerie( aTitulo[NUMPDV], aTitulo[NUMCRO] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtemos o codigo do Operador³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPortado := LJGetCaixa( aTitulo[CXSIAC] )
If Empty(cPortado)
	LjSIACWrite(STR0054)	//"Operador SIAC não cadastrado no Protheus"
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Setamos a variavel CUSERNAME, pois o MsExecAuto utiliza a variavel CUSERNAME³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LJSetUserName(cPortado)
	LjSIACWrite(STR0087)	//"Código de Caixa não encontrado na tabela SA6"
	lRet := .F.
EndIf

If lRet
	aSE1 := {	{ "E1_PREFIXO"	, cPrefixo						, Nil},;
				{ "E1_NUM"	  	, aTitulo[NUMCOO]				, Nil},;
				{ "E1_PARCELA" 	, aTitulo[NROPARCELA]			, Nil},;
				{ "E1_TIPO"	 	, AllTrim(cTipo)				, Nil},;
				{ "E1_NATUREZ" 	, cNatureza						, Nil},;
	          	{ "E1_CLIENTE" 	, cCodCli						, Nil},;
	           	{ "E1_LOJA"	  	, cLojaCli						, Nil},;
	          	{ "E1_EMISSAO" 	, aTitulo[DTEMISSAO]			, Nil},;
		       	{ "E1_VENCTO"  	, aTitulo[DTVENCTO]				, Nil},;
		       	{ "E1_VENCREA" 	, DataValida(aTitulo[DTVENCTO])	, Nil},;
		       	{ "E1_HIST" 	, aTitulo[HISTORICO]			, Nil},;
		       	{ "E1_MOEDA" 	, 1								, Nil},;
				{ "E1_ORIGEM"	, "INTSIAC"						, Nil},;
				{ "E1_FLUXO"	, "S"							, Nil},;
			   	{ "E1_VALOR"	, aTitulo[VALOR]				, Nil},;                
			   	{ "E1_PORTADO"	, cPortado						, Nil},;
			   	{ "E1_DOCTEF"	, aTitulo[NSUSIAC]				, Nil} }
	
	If !Type("lMsErroAuto") == "L"
		Private lMsErroAuto := .F.
	EndIf
	
	LjSIACWrite(STR0067) //"Executando MsExecAuto"
	MsExecAuto( {|x,y| Fina040( x, y )}, aSE1, 3 ) //o ultimo parametro se trata de INCLUSAO
	
	If lMsErroAuto
		LjSIACWrite( MostraErro() )
		DisarmTransaction()
		lRet := .F.
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0068) ) //"Falha na Inclusão do Título"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Baixa o titulo de Correspondente Bancario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If !LjBxTitBx( oRecbto, aTitulo, cPrefixo, cTipo, cPortado )
		LjSIACWrite(STR0069)  //"Falha na Baixa do Título"
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0071) )
		lRet := .F.
	EndIf
EndIf

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet
                  

//--------------------------------------------------------
/*/{Protheus.doc} LjBxTitBx
Funcao que executa a baixa do titulo
@param   oRecbto	Estruturas de recebimento
@param   aTitulo	Array de gravacao do titulo
@param   cPrefixo	Prefixo do SE1
@param   cTipo		Tipo do titulo
@param   cPortado	E1_PORTADO
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. Quando o titulo foi gerado com sucesso
/*/
//--------------------------------------------------------
Static Function LJBxTitBx(oRecbto, aTitulo, cPrefixo, cTipo, cPortado)

Local nTamE1Tipo	:= TamSx3("E1_TIPO")[1]					// Tamanho do campo no SX3
Local nTamMDNLt		:= TamSx3("MDN_LOTE")[1]				// Tamanho do campo no SX3
Local lRet			:= .T.		   							// Retorno da funcao
Local cLoteBx		:= Space(0)	  							// Numero do lote do titulo
Local nSE1Recno		:= 0	   								// Utilizado na funcao GeraTit para reposicionar no titulo baixado por essa funcao
Local nSE5Recno		:= 0									// Utilizado na funcao GeraTit para reposicionar no titulo baixado por essa funcao
Local nI			:= 0		 							// Contador do For
Local nX			:= 0		  							// Contador do For
Local aMDM			:= {} 									// Array de gravacao da tabela MDM
Local cMvLjReceb	:= SuperGetMv("MV_LJRECEB",.F.,"1")	// Parametro de controle do Recebimento
Local nTroco 		:= 0									// Valor de troco

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ATENCAO: Na fase do 1 Projeto, um Recebimento nao pode conter mais de 1 item|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0070)	//"Preparando para baixar o título"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicionamos no cliente(SA1), pois somente o objeto	|
//| Pagamentos e passado para a funcao InsertTit.		|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJBuscaCliente( aTitulo[IDPRIMARIA] )

If Type("oRecbto:CABRECEBIMENTO:VALORTROCO") == "N"   
	// armazena troco do pagamento da conta
	nTroco := oRecbto:CABRECEBIMENTO:VALORTROCO
Else
	// recarga de celular nao tem troco
	nTroco := 0
EndIf	

For nI := 1 to Len(oRecbto:PAGAMENTOS)

	oRecbto:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO	:= PadR(oRecbto:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO, nTamE1Tipo)
	oRecbto:PAGAMENTOS[nI]:NUMCHEQUE			:= cValToChar(oRecbto:PAGAMENTOS[nI]:NUMCHEQUE)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a baixa do titulo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := StaticCall(	LOJXREC				, LjRecBXSE1			, cMvLjReceb			, cPrefixo										,;
						aTitulo[NUMCOO]  	, aTitulo[NROPARCELA]	, aTitulo[DTVENCTO]		, aTitulo[VALOR]								,;
						aTitulo[MULTA]		, aTitulo[JUROS]		, aTitulo[DESCONTO]		, oRecbto:PAGAMENTOS[nI]:VALORFINALIZ - nTroco	,;
						cTipo			  	, Nil					, cFilAnt				, oRecbto:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO	,;
						Nil			   		, Nil					, Nil					, Nil											,;
						Nil			 		, Nil					, .F.					, cPortado										,;
						0				 	, Nil					, Nil					, oRecbto:PAGAMENTOS[nI]:NUMCHEQUE				,;
						Nil			 		, aTitulo[TROCO]		, 1 )						
	
	If !lRet
		LjSIACWrite(STR0063 + "LjRecBXSE1") //"Falha na execução da função: "
	EndIf
					
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Zeramos" a MULTA, JUROS, DESCONTO E TROCO, pois somente serao utilizados uma vez³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTitulo[MULTA] := aTitulo[JUROS] := aTitulo[DESCONTO] := aTitulo[TROCO] := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclui um titulo a receber para a forma de pagamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lRet .AND. AllTrim(oRecbto:PAGAMENTOS[nI]:CODFINALIZINTEGRACAO) $ "CH|CC|CD|FI|CO"		
		LjSIACWrite(STR0071) //"A Forma de Pagamento gera novos Títulos a Receber"
		
		If Empty(cLoteBx)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravamos na tabela MDM(Log de Titulos Baixados) as informacoes do correspondente bancario³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DBSelectArea("MDN")
			MDN->( DbSetOrder(2) )	//MDM_FILIAL + MDM_LOTE

			//Registro no log o Alias|IndexOrd|Index Key
			LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("MDN") + Replicate("Z", nTamMDNLt)) )	

			MDN->( DbSeek(xFilial("MDN") + Replicate("Z", nTamMDNLt), .T.) )
			MDN->( DbSkip(-1) )

			//Gera numero do lote somando + 1 no ultimo lote encontrado
			cLoteBx	:= StrZero( (Val(MDN->MDN_LOTE) + 1), nTamMDNLt )
		
			aMDM := {	{"MDM_FILIAL"	, xFilial( "MDM" )	},;
						{"MDM_BXFILI"	, SE1->E1_FILIAL	},;
						{"MDM_PREFIX"	, SE1->E1_PREFIXO	},;
						{"MDM_NUM"		, SE1->E1_NUM		},;
						{"MDM_PARCEL"	, SE1->E1_PARCELA	},;
						{"MDM_TIPO"		, SE1->E1_TIPO		},;
						{"MDM_SEQ"		, SE5->E5_SEQ		},;
						{"MDM_DATA"		, SE1->E1_EMISSAO  	},;
						{"MDM_LOTE"		, cLoteBx			},;
						{"MDM_ESTORN"	, "2"				} ;
					}

			LjSIACWrite(STR0072) //"Gravação do título a ser baixado que gerou novos títulos a receber"
			RecLock("MDM", .T.)
			For nX := 1 To Len(aMDM)
				REPLACE &("MDM->" + aMDM[nX][1]) WITH aMDM[nX][2]
			Next nX
			MDM->( MsUnlock() )

		EndIf

		If !LjIncTitRec( oRecbto:PAGAMENTOS[nI], cPortado, cLoteBx )
			LjSIACWrite(STR0076)	 //"Falha na Inclusão do Título a Receber"
			lRet := .F.
			Exit
		EndIf
	EndIf
Next nI

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//----------------------------------------------------------------
/*/{Protheus.doc} LjIncTitRec
Funcao que cria um titulo a receber a partir da forma de pagamento
Exemplo: Se o titulo foi pago com CC, devemos criar um
titulo a receber para a administradora financeira
@param   oPagamento	Estruturas de formas de pagamentos
@param   cPortado	E1_PORTADO
@param   cLoteBx	Numero do lote do titulo
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet	.T. Quando o titulo foi gerado com sucesso
/*/
//----------------------------------------------------------------
Static Function LjIncTitRec( oPagamento , cPortado , cLoteBx )

Local nTamMDNLt	:= TamSX3("MDN_LOTE")[1]   			// Tamanho do campo no SX3
Local nTamE1Num	:= TamSX3("E1_NUM")[1]	  			// Tamanho do campo no SX3
Local nTamAECod	:= TamSX3("AE_COD")[1]	  			// Tamanho do campo no SX3
Local lRet		:= .T.					  			// Retorno da funcao
Local aSE1		:= {}					  			// Array de gravacao do SE1
Local aMDM		:= {}						 		// Array de gravacao da MDM
Local aMDN		:= {}						 		// Array de gravacao da MDN
Local aParcelas	:= {}								// Array de controle de parcelas
Local cPrefixo	:= SuperGetMV("MV_LJTITGR",,"REC")	// Prefixo de gravacao do titulo
Local cNumTitulo:= Space(0)							// Numero do titulo
Local cNatureza	:= Space(0)							// Natureza do titulo
Local cFormaPgto:= Space(0)							// Forma de pagamento do titulo
Local nI		:= 0								// Contador do For
Local nX		:= 0								// Contador do For   
Local cBcoChq	:= ""								// Banco do cheque
Local cAgeChq	:= ""								// Agencia do cheque
Local cContaChq	:= ""								// Conta-corrente do cheque

Default	oPagamento	:= WsClassNew("StPagamento")
Default cPortado	:= CriaVar("E1_PORTADO")
Default cLoteBx		:= ""

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0073) //"Preparando para gravar o Título a Receber"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento dos Objetos Chaves|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(oPagamento:CODFINALIZINTEGRACAO) == "CH"
	oPagamento:CODADMINISTRADORAINTEGRACAO := ""
Else
	oPagamento:CODADMINISTRADORAINTEGRACAO := StrZero(Val(oPagamento:CODADMINISTRADORAINTEGRACAO), nTamAECod)
EndIf

oPagamento:DTHROPERACAO := LJTransformaValor(oPagamento:DTHROPERACAO, "AAAA-MM-DD")
oPagamento:NUMBANCO		:= cValToChar(oPagamento:NUMBANCO)
oPagamento:NUMAGENCIA	:= cValToChar(oPagamento:NUMAGENCIA)
cFormaPgto				:= oPagamento:CODFINALIZINTEGRACAO

If AllTrim(cFormaPgto) $ "CC|CD|CO|FI"
	aParcelas := LJCriaParcelas( cFormaPgto				, oPagamento:VALORFINALIZ, oPagamento:DTHROPERACAO	,;
								 oPagamento:QTDEPARCELA	, oPagamento:CODADMINISTRADORAINTEGRACAO			)
Else
	aParcelas := LJCriaParcelas( cFormaPgto				, oPagamento:VALORFINALIZ, oPagamento:DTHROPERACAO )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtemos o numero do titulo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SE1")
SE1->( DbSetOrder(1) ) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO

//Registro no log o Alias|IndexOrd|Index Key
LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SE1") + cPrefixo + Replicate("Z", nTamE1Num)) )

SE1->( DbSeek(xFilial("SE1") + cPrefixo + Replicate("Z", nTamE1Num), .T.) )
SE1->( DbSkip(-1) )	

cNumTitulo := StrZero( (Val(SE1->E1_NUM) + 1), nTamE1Num )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtemos a natureza atraves do tipo de titulo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case AllTrim(cFormaPgto) == "CC"
		cNatureza	:= &(SuperGetMV("MV_NATCART"))
	Case AllTrim(cFormaPgto) == "CH"
		cNatureza	:= &(SuperGetMV("MV_NATCHEQ"))							
		cBcoChq		:= oPagamento:NUMBANCO
		cAgeChq		:= oPagamento:NUMAGENCIA
		cContaChq	:= oPagamento:NUMCONTACORRENTE
	Case AllTrim(cFormaPgto) == "CD"
		cNatureza	:= SuperGetMV("MV_NATTEF")
    	If SubStr(cNatureza,1,1) == "&"
	    	cNatureza := SubStr( cNatureza, 2, Len(cNatureza) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se MV_NATTEF Iniciar com & passo o conteudo apartir do segundo byte para ser expandido via macro,  ³
			//³ senao passo o label para na expansao pegar o conteudo                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	cNatureza := &(cNatureza)
	    ElseIf SubStr(cNatureza, 1, 1) == "'"		// Tratamento no caso de o parametro MV_NATTEF ter sido definido com aspas
    		cNatureza := &(SuperGetMV("MV_NATTEF"))
	    EndIf
	Case AllTrim(cFormaPgto) == "CO"
		cNatureza := &(SuperGetMV("MV_NATCONV"))
	Case AllTrim(cFormaPgto) == "FI"
		cNatureza := &(SuperGetMV("MV_NATFIN"))
EndCase


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa a inclusao do titulo a receber |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 To Len(aParcelas)

	aSE1 := {	{"E1_FILIAL"	,	xFilial("SE1")					,Nil},;
				{"E1_PREFIXO"	,	cPrefixo						,Nil},;
				{"E1_NUM"	  	,	cNumTitulo						,Nil},;
				{"E1_PARCELA" 	,	aParcelas[nI][4] 				,Nil},;
				{"E1_TIPO"	 	,	AllTrim(cFormaPgto)				,Nil},;
				{"E1_NATUREZ" 	,	cNatureza						,Nil},;
				{"E1_PORTADO" 	,	cPortado						,Nil},;
	    	   	{"E1_CLIENTE" 	,	aParcelas[nI][5]				,Nil},;
	        	{"E1_LOJA"	  	,	aParcelas[nI][6]				,Nil},;
			    {"E1_EMISSAO" 	,	oPagamento:DTHROPERACAO			,Nil},;
				{"E1_VENCTO"  	,	aParcelas[nI][3]				,Nil},;
				{"E1_VENCREA" 	,	DataValida(aParcelas[nI][3])	,Nil},;
				{"E1_MOEDA" 	,	1								,Nil},;
				{"E1_ORIGEM"	,	"INSTSIAC"						,Nil},;
				{"E1_FLUXO"		,	"S"								,Nil},;
				{"E1_VALOR"	  	,	aParcelas[nI][1]				,Nil},;
				{"E1_VLRREAL"  	,	aParcelas[nI][2]				,Nil},;
				{"E1_HIST"		,	""								,Nil},;
				{"E1_BCOCHQ" 	,	cBcoChq							,Nil},;
				{"E1_AGECHQ" 	,	cAgeChq							,Nil},;
				{"E1_CTACHQ" 	,	cContaChq						,Nil} }


	LjSIACWrite(STR0067) //"Executando MsExecAuto FINA040"
	MsExecAuto({|x,y| Fina040(x,y)},aSE1, 3) //Inclusao
	
	If lMsErroAuto
		LjSIACWrite(STR0068) //"Falha na Inclusão do Título"
		LjSIACWrite(MostraErro())			   	
		DisarmTransaction()
		lRet := .F.
		Exit
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravamos as informacoes do titulo gerado na tabela MDN(Log de Titulos Gerados)|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                        	
		aMDN := { 	{"MDN_FILIAL"	, xFilial("MDN")	},;     			
					{"MDN_GRFILI"	, xFilial("SE1")	},;
					{"MDN_PREFIX"	, cPrefixo			},;
					{"MDN_NUM"		, cNumTitulo		},;
					{"MDN_PARCEL"	, AllTrim(Str(nI))	},;
					{"MDN_TIPO"		, cFormaPgto		},;
					{"MDN_LOTE"		, cLoteBx			} ;
				}
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava informações dos titulos a receber gerados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjSIACWrite(STR0074)	//"Gravação dos títulos a receber que foram gerados a partir da forma de pagamento"
		RecLock("MDN" , .T.)
		For nX := 1 to Len(aMDN)
			REPLACE &("MDN->" + aMDN[nX][1]) WITH aMDN[nX][2]
		Next nX
		MDN->( MsUnlock() )

		If AllTrim(cFormaPgto) $ "CH"
			LjSIACWrite(STR0075) //"Gravação das informações do cheque"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravamos os dados do CHeque³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LJRecGrvCH(	oPagamento:NUMBANCO		, oPagamento:NUMAGENCIA	, oPagamento:NUMCONTACORRENTE	, oPagamento:NUMCHEQUE	,;
						aParcelas[nI][1]		, aParcelas[nI][3]		, ""							, ""					,;
						oPagamento:NUMTELEFONE	, .F.					, cPrefixo						, cNumTitulo			,;
						aParcelas[nI][4]		, cFormaPgto			, aParcelas[nI][5]				, aParcelas[nI][6]		)
		EndIf
	EndIf
Next nI

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJCriaParcelas
Funcao que cria as parcelas da forma de pagamento
@param   cFormaPgto	Forma de pagamento
@param   nTotal		Total do pagamento
@param   dData		Data do pagamento
@param   nQtdParc	Quantidade de parcelas
@param   cCodAdm	Codigo da administradora financeira
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  aParcelas	Array de parcelas a serem gravadas
/*/
//--------------------------------------------------------
Static Function LJCriaParcelas(	cFormaPgto, nTotal, dData, nQtdParc, cCodAdm )

Local nTamE1Dup := TamSX3("E1_PARCELA")[1]	// Tamanho do campo no SX3
Local aParcelas	:= {}						// Array de parcelas do pagamento
Local aArea		:= {}						// Armazena a area ativa
Local nVlrSobra	:= 0						// Resto do total apos ter dividido as parcelas
Local nVlrParc	:= 0						// Valor de cada parcela
Local nVlrReal	:= 0						// Valor Real sem as taxas cobradas pela administradora financeira
Local nTaxa	 	:= 0						// Taxa cobrada pela Adm.Fin.
Local nDias	 	:= 0						// Data com a adicao de dias da virada do recebimento
Local cCodCli	:= SA1->A1_COD				// Codigo do cliente
Local cLojCli	:= SA1->A1_LOJA				// Loja do cliente
Local cNomeCli	:= SA1->A1_NOME				// Nome do cliente
Local nI		:= 0						// Contador do For

Default cFormaPgto := "R$"
Default nTotal	 := 0
Default dData 	 := DDATABASE
Default nQtdParc := 1
Default cCodAdm	 := CriaVar("AE_COD")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|		-ESTRUTURA aParcelas-		|
//|aParcelas[1] VALOR PARCELA		|		
//|aParcelas[2] VALOR REAL			|		
//|aParcelas[3] DATA DE VENCIMENTO	|
//|aParcelas[4] PARCELA				|
//|aParcelas[5] COD. CLIENTE		|
//|aParcelas[6] LOJA CLIENTE		|
//|aParcelas[7] NOME CLIENTE		|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

If nQtdParc == 0
	nQtdParc := 1
EndIf

If AllTrim(cFormaPgto) $ "CC|CD|FI|CO"
	aArea := GetArea()

	LjSIACWrite(STR0051)	//"Pesquisando pela Administradora Financeira"
	DbSelectArea("SAE")
	SAE->( DbSetOrder(1) ) //AE_FILIAL + AE_COD
	
	//Registro no log o Alias|IndexOrd|Index Key
	LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SAE") + cCodAdm) )
	
	If SAE->( DbSeek(xFilial("SAE") + cCodAdm) )
		If SAE->AE_FINPRO == "N"
			nDias		:= SAE->AE_DIAS
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a administradora financeira nao estiver cadastrado|
			//| como cliente a funcao L070IncSAI a inclui           |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			L070IncSA1()
			cCodCLi		:= SAE->AE_COD
			cLojCli		:= "01"
			cNomeCli	:= SAE->AE_DESC
		EndIf
		nTaxa := SAE->AE_TAXA
	Else
		LjSIACWrite(STR0004)	 //"Registro não localizado"
	EndIf
	RestArea(aArea)
EndIf

nVlrReal	:= nTotal								// Valor Real sem as taxas cobradas pela administradora financeira
nVlrParc 	:= Round( (nTotal / nQtdParc), 2 ) 	// Valor de cada parcela
nVlrSobra 	:= nTotal - (nVlrParc * nQtdParc) 		// Resto do total apos ter dividido as parcelas
dData 		+= nDias								// Data com a adicao de dias da virada do recebimento

For nI := 1 To nQtdParc
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A partir da segunda parcela, adicionamos 30d a data de cada parcela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nI > 1
		dData += 30
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adicionamos a sobra ao valor da ultima parcela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nI == nQtdParc
		nVlrParc += nVlrSobra
	EndIf

	Aadd( aParcelas,	{	nVlrParc   			,;
							nVlrReal			,;
							dData				,;
							PadL(nI, nTamE1Dup)	,;
							cCodCli				,;
							cLojCli				,;
							cNomeCli			})

Next nI

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return aParcelas
  

//--------------------------------------------------------
/*/{Protheus.doc} LoadORet
Grava informacoes de retorno generico do webservice   
@param   nCodRecep	Codigo do retorno
@param   cMensagem	Mensagem de retorno
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  oRetorno	Objeto de retorno do webservice
/*/
//--------------------------------------------------------
Static Function LoadORet(nCodRecep, cMensagem)

Local oRetorno 		:= WsClassNew("StRetorno") // Objeto de retorno generico

Default nCodRecep 	:= 99
Default cMensagem	:= Space(0)

If !Empty(aDadosRet)
	oRetorno:DATAMOVTO						:= aDadosRet[1]
	oRetorno:CODLOJA						:= aDadosRet[2]
	oRetorno:NUMTERMINAL					:= aDadosRet[3]
	oRetorno:NUMCONTADORREINICIOOPERACAO	:= aDadosRet[4]
	oRetorno:NUMSEQOPERACAOENTRADA			:= aDadosRet[5]
	oRetorno:NUMSEQOPERACAO					:= aDadosRet[6]
	oRetorno:CODRECEPCAO					:= nCodRecep
	oRetorno:MSGREJEICAO			 		:= cMensagem
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Limpamos aDadosRet, pois e uma variavel estatica|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDadosRet := {}
EndIf

Return oRetorno


//--------------------------------------------------------
/*/{Protheus.doc} LoadARet
Funcao responsavel em carregar o array estatico aDadosRet, que contera os dados do Retorno.
@param	 oOrigem	Objeto que tera os dados do retorno clonado para aDadosRet
@param	 lReducaoZ	.T. quando se trata de Reducao Z
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 Nil
/*/
//--------------------------------------------------------
Static Function LoadARet(oOrigem, lReducaoZ)

Default oOrigem 	:= WsClassNew("StRetorno")	// Instancia de novo retorno generico
Default lReducaoZ	:= .F.						// Indica se o retorno refere-se a Reducao Z

Aadd(aDadosRet, oOrigem:DATAMOVTO) 
Aadd(aDadosRet, oOrigem:CODLOJA)
Aadd(aDadosRet, oOrigem:NUMTERMINAL) 
Aadd(aDadosRet, oOrigem:NUMCONTADORREINICIOOPERACAO) 

If lReducaoZ
	Aadd(aDadosRet, oOrigem:NUMSEQOPERACAOABERTURA)
	Aadd(aDadosRet, oOrigem:NUMSEQOPERACAOFECHAMENTOZ)
Else
	Aadd(aDadosRet, oOrigem:NUMSEQOPERACAOENTRADA) 
	Aadd(aDadosRet, oOrigem:NUMSEQOPERACAO) 
EndIf

Return Nil


//--------------------------------------------------------
/*/{Protheus.doc} LoadORetTrn
Funcao responsavel em carregar o objeto oRetTran (retorno de transacao)
@param	 nCodRecep	Codigo do retorno
@param	 cMensagem	Mensagem de retorno
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 oRetTran
/*/
//--------------------------------------------------------
Static Function LoadORetTrn(nCodRecep, cMensagem)

Local oRetTran := WsClassNew("StRetornoTransacao")	// Instancia novo objeto de retorno de transacao

Default nCodRecep 	:= 99
Default cMensagem 	:= Space(0)

oRetTran:CODIGO		:= nCodRecep
oRetTran:DESCRICAO	:= cMensagem
oRetTran:TRACE		:= cMensagem								// Como pegar um erro de funcao?
oRetTran:LOJA		:= 0										// Variavel publica que retorna a filial em uso
oRetTran:IPSERVIDOR	:= ""										// Qual a funcao de framework
oRetTran:DATAHORA	:= ( DtoC(Date()) + Space(1) + Time() )	// dd/mm/aaaa hh:mm:ss
oRetTran:detalhes	:= {}

Return oRetTran


//--------------------------------------------------------
/*/{Protheus.doc} LJGravaReducaoZ
Grava operacoes de Reducao Z
@param	 oReducaoZ	Estrutura de Reducao Z
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 lRet	.T. quando processado com sucesso
/*/
//--------------------------------------------------------
Static Function LJGravaReducaoZ(oReducaoZ)

Local nGtCancel	:= 0				// Grande Total Cancelamento
Local nGtDescon	:= 0				// Grande Total Desconto
Local nAliqInt	:= 0				// Aliquota Inteira ex: 12.50 > 12
Local nAliqDec	:= 0				// Aliquota Decimal ex: 12.50 > 0.50
Local nOutrosR	:= 0				// Total de recebimentos onde a aliquota e igual a zero
Local nBase001	:= 0				// Total de recebimentos onde a aliquota e igual a 0.01
Local aSitTrib	:= {}				// Lista com os totais tributados em cada situacao tributaria ex: T|S|F|I|N
Local aReducao	:= {}				// Lista com os dados a serem gravados na SFI
Local aField	:= {}				// Lista com os nomes dos campos e totais das aliquotas tributadas inTegralmente
Local cCampo	:= Space(0)			// Nome do campo a ser adicionado na lista aField
Local cLegTrib	:= Space(0)			// Legenda tributaria : ex: T0 ou T
Local cCodAliq	:= Space(0)			// Codigo da Aliquota Tributaria ex: T18 T05
Local nX		:= 0				// Contador

//pode-se descartar
Local dDataMovto:= DDATABASE		// Data de Movimento
Local cCOOIni	:= Space(0)			// COO Inicial
Local cPafMD5	:= Space(0)			// Codigo do PAF (MD5)
Local nGtIni	:= 0				// GT Inicial
Local lRet		:= .T.				// Retorno da funcao

Default oReducaoZ := Nil

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a somatoria dos GTs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
nGtCancel := cValToChar(oReducaoZ:GTCANCELFINAL - oReducaoZ:GTCANCELINICIAL	)
nGtDescon := cValToChar(oReducaoZ:GTDESCFINAL - oReducaoZ:GTDESCINICIAL		)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Separamos as aliquotas por situacao tributaria³
//³Ex: AliqRet[T] | [F] | [I] | [N] | [S] | [CTB]|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSitTrib := LJGetSituacaoTributaria(oReducaoZ:LISTATRIBUTACAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Separamos as aliquotas por campo, para serem gravados na SFI	³
//|Ex: FI_BAS18 = Valor de imposto sobre a aliquota de 18%		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
For nX := 1 To Len(aSitTrib[T])
	If aSitTrib[T][nX][1] == 0 .AND. LjAnalisaLeg(16)[1]
		nOutrosR	+= aSitTrib[T][nX][2]	
	ElseIf aSitTrib[T][nX][1] == 0 .AND. LjAnalisaLeg(16)[1]
		nBase001	:= aSitTrib[T][nX][2]
	Else
		cCampo 		:= "FI_BAS"
		nAliqInt	:= Int(aSitTrib[T][nX][1])
		cCampo 		+= cValToChar(nAliqInt)		

		If (aSitTrib[T][nX][1] - nAliqInt) > 0
			nAliqDec	:= Round( (aSitTrib[T][nX][1] - nAliqInt), 2 )
			cCampo 		+= cValtoChar(nAliqDec)
		EndIf
				
		Aadd( aField, {cCampo, aSitTrib[T][nX][2]} )
		
		If Len(cCampo) == 7 .OR. Len(cCampo) == 9
			cLegTrib := "T0"
		Else
			cLegTrib := "T"
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Codigo da Aliquota³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodAliq 	:= cLegTrib + StrTran(cCampo, "FI_BAS") + "00"
		cCampo 		:= "FI_COD" + ( StrTran(cCampo, "FI_BAS") )

		Aadd( aField, {cCampo, cCodAliq} )
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acumulamos os valores referentes a registradores nao-fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(oReducaoZ:LISTAREGISTRADORES)
	If oReducaoZ:LISTAREGISTRADORES[nX]:CODTIPOREGISTRADOR == 1 //Registrador Nao-Fiscal
		nOutrosR += oReducaoZ:LISTAREGISTRADORES[nX]:VALORREGISTRADORNAOFISCAL
	EndIf
Next nX
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem do aReducao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aReducao, Nil										) 	//	Nil							//1
Aadd(aReducao, oReducaoZ:NUMTERMINAL					) 	//	NUMTERMINAL					//2	
Aadd(aReducao, oReducaoZ:NUMSERIEIMPRESSORA				)	//	NUMSERIEIMPRESSORA			//3
Aadd(aReducao, oReducaoZ:NUMFECHAMENTOZ					)	//	NUMFECHAMENTOZ				//4
Aadd(aReducao, cValToChar(oReducaoZ:GTVENDAFINAL)	 	)	//	GTVENDAFINAL				//5
Aadd(aReducao, Nil										)	//								//6
Aadd(aReducao, oReducaoZ:NUMSEQOPERACAOFECHAMENTOZ		)	//	NUMSEQOPERACAOFECHAMENTOZ	//7
Aadd(aReducao, nGtCancel								)	//  GTCANCELFINAL-INICIAL		//8
Aadd(aReducao, cValToChar(aSitTrib[6])					)	//	VALOR CONTABIL				//9
Aadd(aReducao, nGtDescon								)	//	GTDESCFINAL-INICIAL			//10
Aadd(aReducao, cValToChar(aSitTrib[F])					)	//	SUBSTITUICAO TRIBUTARIA		//11
Aadd(aReducao, cValToChar(aSitTrib[I])					)	//	ISENTO						//12
Aadd(aReducao, cValToChar(aSitTrib[N])					)	//	NAO TRIBUTADO				//13
Aadd(aReducao, Nil										)	//	USADO NA ARGENTINA			//14
Aadd(aReducao, oReducaoZ:NUMSEQOPERACAOFECHAMENTOZ		)	//	COO DA REDUCAO Z			//15
Aadd(aReducao, cValToChar(nOutrosR)						)	//	RECEBIMENTOS NAO FISCAIS	//16
Aadd(aReducao, cValToChar(aSitTrib[S])					)	//	ISS							//17
Aadd(aReducao, oReducaoZ:NUMCONTADORREINICIOOPERACAO	)	//	CONTADOR REINICIO OPERACAO	//18

dDataMovto	:= oReducaoZ:DATAMOVTO
cCOOIni		:= oReducaoZ:NUMSEQOPERACAOABERTURA
nGtIni      := oReducaoZ:GTVENDAINICIAL
cPafMD5		:= oReducaoZ:CODMD5

//melhoria - adicionar um bloco de erro
Lj160Grv(	dDataMovto	, cCOOIni			, nGTIni	, aReducao		, ;
		 	nOutrosR	, nBase001			, aField	, aSitTrib[7]	, ;
			cPafMD5		)

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet
			           

//--------------------------------------------------------
/*/{Protheus.doc} LJGetSituacaoTributaria
Obtem a lista de sitaucoes tributarias da Reducao Z
@param	 aListaTrib	Lista de tributacao da Reducao Z
@author	 Vendas & CRM
@version P11.5
@since   27/06/2012
@return	 aSitTrib	Lista de tributacoes com seus totais
/*/
//--------------------------------------------------------
Static Function LJGetSituacaoTributaria(aListaTrib)

Local aSitTrib	:= {}	// Retorno - lista com os totais de cada situacao tributaria ex: T|S|I|F|N
Local aCodTribT	:= {}  	// Lista com os totais de cada aliquota que foram com o codigo da Sit.Tributaria T
Local nTotS		:= 0	// Valor total de Servico
Local nTotI		:= 0	// Valor total de Isento
Local nTotF		:= 0	// Valor total de Substituicao Tributaria
Local nTotN		:= 0	// Valor total de Nao Tributado
Local nVlrCon	:= 0 	// Valor total das bases de calculos, com excecao de ISSQN(servico)
Local nImpDeb	:= 0	// Valor total tributado por ICMS[T] ex: BC 100.00 |Aliquota: 18%| Imposto Debitado 18.00
Local nPos		:= 0	// Posicao do array
Local nX		:= 0	// Contador

Default aListaTrib := {}

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "

For nX := 1 To Len(aListaTrib)
	LjSIACWrite('nX = ' + LJGeraString(nX))	
	If SubStr(aListaTrib[nX]:CODLEGENDATRIB, 1, 1) == "T"
		nVlrCon	+= aListaTrib[nX]:VALORBASECALCULO
		nImpDeb += aListaTrib[nX]:VALORIMPOSTO
		nPos	:= Ascan( aCodTribT, {|x| x[1] == aListaTrib[nX]:VALORALIQUOTATRIB} )
	
		If nPos > 0
			aCodTribT[nPos][2]	+= 	aListaTrib[nX]:VALORBASECALCULO
		Else
			Aadd( aCodTribT, {aListaTrib[nX]:VALORALIQUOTATRIB, aListaTrib[nX]:VALORBASECALCULO} )
		EndIf
	
	ElseIf SubStr(aListaTrib[nX]:CODLEGENDATRIB, 1, 1) == "F"
		nVlrCon 	+= aListaTrib[nX]:VALORBASECALCULO
		nTotF		+= aListaTrib[nX]:VALORBASECALCULO
	
	ElseIf SubStr(aListaTrib[nX]:CODLEGENDATRIB, 1, 1) == "I"
		nVlrCon 	+= aListaTrib[nX]:VALORBASECALCULO        
		nTotI  		+= aListaTrib[nX]:VALORBASECALCULO	
		
	ElseIf SubStr(aListaTrib[nX]:CODLEGENDATRIB, 1, 1) == "N"
		nVlrCon		+= aListaTrib[nX]:VALORBASECALCULO        
		nTotN		+= aListaTrib[nX]:VALORBASECALCULO
	
	ElseIf SubStr(aListaTrib[nX]:CODLEGENDATRIB, 1, 1) == "S"
		nTotS		+= aListaTrib[nX]:VALORBASECALCULO
	Else
		Aadd( listaRetorno:RETORNOS, LoadORet(3, STR0101) )
		LjSIACWrite(STR0101 + aListaTrib[nX]:CODLEGENDATRIB) //"Legenda de Situação Tributária não reconhecida: "
	EndIf
Next nX

Aadd(aSitTrib, aCodTribT	)	//aRetorno[T]
Aadd(aSitTrib, nTotS		)	//aRetorno[S]
Aadd(aSitTrib, nTotF		)	//aRetorno[I]
Aadd(aSitTrib, nTotI		)	//aRetorno[F]
Aadd(aSitTrib, nTotN		)	//aRetorno[N]
Aadd(aSitTrib, nVlrCon		)	//aRetorno[6]
Aadd(aSitTrib, nImpDeb		)	//aRetorno[7]

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return aSitTrib


//--------------------------------------------------------
/*/{Protheus.doc} LJTrocaSerieAutomatica
Troca a serie da estacao automaticamente
@param   cEstacao	Codigo da estacao
@param   cDoc		Numero do cupom
@param   cCRO		Numero do CRO do cupom
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  lRet		.T. quando executada com sucesso
/*/
//--------------------------------------------------------
Static Function LJTrocaSerieAutomatica( cEstacao, cDoc, cCRO )   

Local aArea 		:= GetArea()		// Area
Local cCOO			:= '999999'			// Numero maximo do COO
Local cDocAtu		:= ""				// Numero do documento com 6 digitos
Local lRet			:= .F.				// Retorno da funcao 

Default cCRO		:= "0"				// Valor do Contador de Reinicio de Operacao
Default cEstacao 	:= ""				// Codigo da estacao
Default cDoc 		:= ""				// Numero do DOC

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0042)	//"Verificando se é necessário trocar a série da estação"

DbSelectArea("SLG")
SLG->( DbSetOrder(1) )

//Registro no log o Alias|IndexOrd|Index Key
LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SLG") + cEstacao) )

If SLG->( DbSeek(xFilial("SLG") + cEstacao) )	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³- verifica se a Integracao Protheus x SIAC esta ativa, pois se tiver usaremos o campo LG_CRO|
	//³- caso o campo LG_CRO esteja em branco, atribuimos a ele o valor atual do CRO.			   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(SLG->LG_CRO)
		LjSIACWrite(STR0008 + "LG_CRO" + STR0009)	//"Campo" #"não preenchido"
		LjSIACWrite(STR0043 + cCRO) //"Atribuindo a estação, um novo CRO: "
		SLG->( RecLock( "SLG", .F. ) )
			Replace SLG->LG_CRO	with cCRO
		SLG->( MsUnlock() )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compara se o numero do cupom e o ultimo numero antes de zerar o COO.               ³
	//³(L6_STATUS == 1 -> serie disponivel pra uso. L6_STATUS == 2 -> serie utilizada.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	cDocAtu := LjValcDoc( cDoc )

 	If Val(cDocAtu) == Val(SubStr(cCOO,1, Len(SLG->LG_TAMSER) ));
	.OR. ( cCRO > SLG->LG_CRO )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inativa a serie atual do PDV na tabela SL6, para reservar a proxima            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjSIACWrite(STR0044) //"Desativando a série atual da estação"
		DbSelectArea("SL6")
		SL6->( DbSetOrder(1) )	//L6_FILIAL + L6_SERIE + L6_ESTACAO

		//Registro no log o Alias|IndexOrd|Index Key
		LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SL6") + SLG->LG_SERIE + cEstacao) )

        If SL6->( DbSeek(xFilial("SL6")	 + SLG->LG_SERIE + cEstacao) )
 	    	RecLock("SL6", .F.)
				Replace L6_STATUS with '2'
				Replace L6_CRO with SLG->LG_CRO
	    	SL6->( MsUnlock() )
	    	lRet := .T.
	  	Else  
		  	LjSIACWrite(STR0004) //"Registro não localizado"
	  		lRet := .F.
 	    EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reserva a proxima serie disponivel para a Estacao. Caso nenhuma serie estiver disponivel³
		//³para a estacao, o sistema devera informar ao usuario.                                   ³
		//³Status: 1-Disponivel para uso 2- utilizado.                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			SL6->( DbSetOrder(2) ) //L6_FILIAL + L6_ESTACAO + L6_STATUS
			
			//Registro no log o Alias|IndexOrd|Index Key
			LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SL6") + cEstacao + '1') )	
			
	 	    If SL6->( DbSeek(xFilial("SL6") + cEstacao + '1') )
	 	    	SLG->( RecLock("SLG", .F.) )
		 			Replace SLG->LG_SERIE with SL6->L6_SERIE
		 			Replace SLG->LG_CRO with cCRO
		 		SLG->( MsUnlock() )
		 	Else
		 		lRet := .F.
		 		LjSIACWrite(STR0045)  //"Não há números de séries reservas"
		    EndIf
		EndIf
	Else
		lRet := .T.
		LjSIACWrite(STR0046)	//"Número de série não alterado"
	EndIf
Else
	lRet := .F.
	LjSIACWrite(STR0004)	//"Registro não localizado"
EndIf

RestArea(aArea)

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LJGeraString
Transforma qualquer tipo de dado em string
@param   xValor		Dado de entrada
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  cRet		Dado convertido em string
/*/
//--------------------------------------------------------
Function LJGeraString(xValor)

Local cRet := ""	// Retorno da funcao
	
If ValType(xValor) == "C"
	cRet := xValor
ElseIf ValType(xValor) == "N"
	cRet := CValToChar(xValor)
ElseIf ValType(xValor) == "D"
	cRet := DToC(xValor)
ElseIf ValType(xValor) == "U"
	cRet := ""
ElseIf ValType(xValor) == "L"
	cRet := IIF(xValor, ".T.", ".F.")
EndIf

Return cRet


//--------------------------------------------------------
/*/{Protheus.doc} LJSetUserName
Obtem o nome de usuario do caixa
@param   cOperador	Codigo do caixa
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
@return  cRet		Username do caixa
/*/
//--------------------------------------------------------
Static Function LJSetUserName(cOperador)

Local lRet 			:= .T.					// Retorno da funcao
Local aArea			:= GetArea()			// Save da area de trabalho
Local nTamA6Cod		:= TamSX3("A6_COD")[1]	// 

Default cOperador	:= CriaVar("A6_COD")

LjSIACWrite(STR0001 + ProcName(0)) //"Executando o método/função: "
LjSIACWrite(STR0102) //"Atribuindo o nome do usuário a CUSERNAME"

cOperador := PadR( AllTrim(cOperador), nTamA6Cod )

DbSelectArea("SA6")
SA6->( DbSetOrder(1) )	//A6_FILIAL + A6_COD

//Registro no log o Alias|IndexOrd|Index Key
LjSiacWrite( STR0105 + Alias() + "|" + cValToChar(IndexOrd()) + "|" + (xFilial("SA6") + cOperador) )

If SA6->( DbSeek(xFilial("SA6") + cOperador) )
	CUSERNAME := SA6->A6_NOME
	LjSIACWrite( STR0103 + CUSERNAME) //"CUSERNAME: "
Else
	LjSIACWrite(STR0004) //"Registro não localizado"
	lRet := .F.	
EndIf

RestArea(aArea)

LjSIACWrite(STR0107 + ProcName(0)) //"Fim do método/função: "

Return lRet


//--------------------------------------------------------
/*/{Protheus.doc} LjSIACWrite
Gravacao de LOG e XML
@param	cText	Texto a ser impresso no documento
@param	cPath	caminho da pasta
@param	nTipo	tipo do arquivo a ser gravado (LOG ou XML)

@author  Vendas & CRM
@version P11.5
@since   12/09/2012
@return  Nil
/*/
//--------------------------------------------------------
Function LjSIACWrite(cText, cPath, nTipo)

Local cPreFile	:= ""		//prefixo do nome do arquivo
Local cDateFile	:= "_" + StrZero(Day(dDataBase), 2) + StrZero(Month(dDataBase), 2) + StrZero(Year(dDataBase), 4) //data do arquivo
Local cExtFile	:= ""		//extensao do arquivo
Local nRetDir	:= 0		//retorno da criacao do diretorio
Local nHandle	:= 0		//variavel de controle

Default cText	:= ""
Default cPath	:= PATH_LOG	//constante
Default nTipo	:= LOG		//constante

//MELHORIA: podemos declarar uma variavel estatica para LMVLOGSIAC apos a execucao do LJPREPARAWS

BEGIN SEQUENCE

	//saimos da rotina se for gravacao de log e o param estiver desabilitado
	If nTipo == LOG .AND. !SuperGetMV("MV_SCLOG",,.F.)
		BREAK
	EndIf

	//se o diretorio nao existir, criaremos ele no StartPath configurado no appserver.ini
	If !ExistDir(cPath)
		//criamos o diretorio
		nRetDir := MakeDir(cPath)
	
		If nRetDir <> 0
			conout(STR0109) //"Não foi possível localizar o diretório"
		EndIf
	EndIf
	
	If nTipo == LOG
		cPreFile := "SIAC"
		cExtFile := ".log"
		cText := DtoC(dDataBase) + Space(1) + Time() + Space(1) + ProcName(1) + "(" + cValToChar( ProcLine(1) ) + ")	> " + cText
		// conteudo do arquivo (ex: 01/01/2001 12:00 PluProd (53)	>  Transimitindo produto 000001...)
	Else
		cPreFile := ProcName(1)		//metodo que fez a chamada para gravacao do XML
		cExtFile := ".xml"
	EndIf

	//verifica se o arquivo existe
	If File(cPath + cPreFile + cDateFile + cExtFile)
		//abre o arquivo modo readwrite
		nHandle := FOpen(cPath + cPreFile + cDateFile + cExtFile, 2)
		
		//ajuste a partir do final do arquivo	
		FSeek (nHandle, 0, 2)
	Else
		//cria um novo arquivo
		nHandle := FCreate(cPath + cPreFile + cDateFile + cExtFile)
	EndIf
	
	//verifica se conseguiu abrir/criar o arquivo
	If nHandle <> -1
		FWrite( nHandle, cText + Chr(13)+Chr(10), Len(cText)+ 2 )
		FClose( nHandle )
	Else
		conout( "FError - " + Str(FError(),4) )
	EndIf

END SEQUENCE

Return Nil

//--------------------------------------------------------
/*/{Protheus.doc} SCGetTpCli
Funcao responsavel em retornar os dados de limites de credito, utilizados na forma de pagamento Cooperado
@param	 nTipo		Tipo da consulta (1-consultaPreVenda 2-consultaCliente)
@param	 nLimite	Limite total do cliente
@param	 nSaldo		Saldo do limite do cliente
@author	 Vendas & CRM
@version P11.5
@since   02/09/2013
@return	 aRet	Vetor com o [1]Saldo,[2]Limite e [3]Percentual de Estouro
/*/
//--------------------------------------------------------
Static Function SCGetTpCli(nTipo, nLimite, nSaldo)

Local lLjSCPE01 := ExistBlock("LJSCPE01")   //verifica se o ponto de entrada LJSCPE01 existe
Local aRetPE	:= {}						//retorno do PE LJSCPE01
Local aRet		:= {}						//retorno da funcao

Default nTipo	:= 1						//1-consultaPreVenda 2-consultaCliente
Default nLimite	:= 0
Default nSaldo	:= 0

If nTipo == 1 .AND. lLjSCPE01
	//executa o Ponto de Entrada responsavel por retornar o Saldo do Periodo
	aRetPE := ExecBlock( "LJSCPE01",.F.,.F. )

	//Atualmente, so utilizaremos o Saldo do Periodo para a consultaPreVenda, 
	//porem se no futuro for necessario utilizar Limite do Periodo e Percentual de Estouro, 
	//basta acrescentar um elemento ao array de retorno do Ponto de Entrada
	If ValType(aRetPE) == "A" .AND. Len(aRetPE) > 0	.AND. ValType(aRetPE[1]) == "N"
		Aadd(aRet, aRetPE[1] * 100)	//Saldo do Periodo
	Else
		Aadd(aRet, 0)
	EndIf
Else
	//Para que o controle de Limite de Credito seja realizado utilizando os campos A1_LCFIN e A1_SALFIN,
	// devemos cadastrar um tipo de titulo (FINA015) com o conteudo do campo ES_SALDUP como "Secundario"
	If (nLimite - nSaldo) < 0
		Aadd( aRet, 0 )
	Else
		Aadd( aRet, (nLimite - nSaldo) * 100 )
	EndIf
EndIf

Aadd(aRet, nLimite)	//Limite do Periodo
Aadd(aRet, 0)		//percentualEstouro - nao criaremos um campo para definir % de estouro

Return aRet
