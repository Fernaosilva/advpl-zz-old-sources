#INCLUDE "LOJA701C.CH"         
#INCLUDE "PROTHEUS.CH"
#INCLUDE "CRDDEF.CH"
#INCLUDE "AUTODEF.CH"

#DEFINE _MOEORIPGT					2  		//Moeda origem da venda
#DEFINE _FORMAPGTO					3  		//Posicao do campo Forma de Pgto no array aPgtos(Localizacoes)
#DEFINE _MOEDA						6  		//Posicao do campo Moeda no array aPgtos(Localizacoes)
#DEFINE TEF_NAO_USADO				"1"		//Nao Utiliza TEF
#DEFINE TEF_SEMCLIENT_DEDICADO  	"2"     //Utiliza TEF Dedicado Troca de Arquivos                      
#DEFINE TEF_COMCLIENT_DEDICADO  	"3"		//Utiliza TEF Dedicado com o Client
#DEFINE TEF_DISCADO             	"4"		//Utiliza TEF Discado 
#DEFINE TEF_LOTE                	"5"		//Utiliza TEF em Lote
#DEFINE TEF_CLISITEF				"6"		//Utiliza a DLL CLISITEF
#DEFINE TEF_CENTROPAG				"7"		//Utiliza a DLL CENTRO DE PAGOS 
#DEFINE _FORMATEF					"CC;CD" //Formas de pagamento que utilizam operação TEF para validação
#DEFINE CTRL Chr(10)+Chr(13)              	//Pula linha
#DEFINE	 CFD_SEPARA					"----------------------------------------"  

#DEFINE GDP_NO			"0" 				//Nao sera gerada guia de despacho.Quando a venda não tem item reservado com entrega do tipo 3 - Release 11.5 -  Chile - F2CHI
#DEFINE GDP_PARCIAL    	"1"					//Sera gerada guia de despacho parcial.Quando a venda possui pelo menos um item reservado com entrega do tipo 3 - Release 11.5 -  Chile - F2CHI
#DEFINE GDP_TOTAL		"2"					//Sera gerada guia de despacho total.Quando todos os itens da venda estao reservados e com entrega do tipo 3 - Release 11.5 -  Chile - F2CHI

Static cGetCliDir      // Guarda o caminho do rootPath
Static cProfStr1       // Guarda o Retorno da Funcao GetPvProfString
Static cprofStr2       // Guarda o Retorno da Funcao GetPvProfString
Static lHomTEF			:= FindFunction("LJHOMTEF") .AND. LJMSSM0(SM0->M0_CGC)
Static lAmbOff	 		:= SuperGetMv("MV_LJOFFLN", Nil, .F.)	//Verifica se o ambiente esta em off-line	
Static lMVLJPDVPA 		:= FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2] //Indica se é pdv    
Static lR5				:= GetRpoRelease("R5") 	// Indica se o release e 11.5   
Static lCenVenda		:= SuperGetMv("MV_LJCNVDA",,.F.)						// Indica se a integracao com o cenario de vendas esta ativa
Static lR6 				:= GetRpoRelease("R6") .AND. cPaisLoc == "AUS" //Release 11.6 e pais Australia


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Paises:Chile/Colombia - F1CHI		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static lCFolLocR5:=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL" .AND.;				
					!lFiscal
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este DEFINE deve ser obrigatoriamente o ultimo a ser declarado pois se for declarado      ³
//³antes dos outros os demais nao sao identIficados. ***VerIficar com a Tecnologia***        ³
//³Este Log é um recurso a ser habilitado pelo departamento de desenvolvimento para averigua-³
//³ção de possíveis problemas de transações TEF.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE LOG_TEF  Lj7GetLog()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Defines para tratamento do Array aItens utilizado pela funcao LJ7RecTrib.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE __RECNO		01
#DEFINE __ITEM		02
#DEFINE __QUANT		03
#DEFINE __VRUNIT	04
#DEFINE __VLRITEM	05
#DEFINE __DESCPRO	06
#DEFINE __DESCFIN	07
#DEFINE __ACRSFIN	08
#DEFINE __DESCISS	09
#DEFINE __PREMIO	10
#DEFINE __PRCTAB	11
#DEFINE __TES		12
#DEFINE __PRODUTO	13
#DEFINE __DESCITEM	14

STATIC aCrdCliente := {"",""}				//Informacao do cliente p/Private Label [1]-CNPJ/CPF [2]-Numero do Cartao Private Label 
STATIC aRecCrd     := {}                   //Array com as parcelas do financiamento impressas no comprovante de financiamento
STATIC cContrato                           	//Numero do contrato de financiamento
STATIC aContratos  := {}          			// Numero de contrato gerado pela venda. Utilizado nos casos em que deve cancelar o contrato pendente
STATIC lAvalBotao  := .F.                  	//Controla se a avaliacao de credito ja foi acionada pelo botao da toolbar
STATIC aContraTmp  := {}                   	//Array com os numeros do contrato de financiamento(temporario), utilizado para cancelar 
											//um contrato caso este nao seja associado a um orcamento ou venda
STATIC aInfMA7  := {}	                    //Array com dados do MA7 para controle de "backup" caso o usuario nao confirme a operacao
STATIC aInfMAH  := {}                      	//Array com dados do MAH para controle de "backup" caso o usuario nao confirme a operacao
STATIC aInfMAL  := {}                      	//Array com dados do MAL para controle de "backup" caso o usuario nao confirme a operacao
                                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada no SELF-LIQUIDATE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC aPremio		:= {}  				   	// Array com os premios resgatados pelo cliente				
STATIC nTotPremio  	:= 0					// Total a pagar de Self-Liquidate											
STATIC aLibera      := {}					// Array com os dados do responsavel pela liberacao do premio.
STATIC lCupFiscal	:= .F. 					// Controla se o cupom foi impresso
STATIC cTextoErro   := ""					// Armazena o texto contido no objeto do error.log para ser mostrado ao usuário
STATIC lTelaTefPed	:= .F.					// Controla se o retorno falso da função Lj7Pedido é da tela do TEF, e assim não será mostrado ao usuário nenhum erro
STATIC lTefCanc 	:= .F.					// Controla se o comando de desfazimento do Tef foi feito
STATIC lImpTefIpdv 	:= .F. 	                // Controla se a impressão do Cupom Tef foi feita para a modalidade IPDV
STATIC lFisLivro    := (SuperGetMV("MV_LJLVFIS",,1) == 2)		// Utiliza novo conceito para geracao do SF3
STATIC nValSubTot   := 0       	            // Controla o valor do subtotal se o tef ocorreu erro.

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GravacaoºAutor  ³Vendas Clientes    º Data ³  09/23/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chama das funcoes de gravacao.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³voi Lj7Gravacao( ExpN1, ExpN2, ExpN3 )                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Incica se a funcao foi chamada via                  º±±
±±º          ³      1 - Salvar como orcamento                             º±±
±±º          ³      2 - Salvar como venda                                 º±±
±±º          ³      3 - Salvar como pedido                                º±±
±±º          ³ExpN2 - Indica a opcao escolhida na rotina (aRotina)        º±±
±±º          ³ExpN3 - Controle do semaforo (SX8)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Rotina do aFuncoes via Loja701                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Gravacao(	nTipo	,nOpc	   ,nSaveSx8, lSair		,;
						nHandle	,aDocDev   ,lAtuData, lTemTefPend	,;
						aTefBKP ,lDefPagto ,cLQFrete, nVlrAcrsFi ,;
						cEspDoc	,cDocFo)
              
Local lReserva 		:= .F.							// Controla se eh uma venda com reserva
Local lFinalizou 	:= .F.							// Controle para ver ser a venda foi ou nao finalizada.
Local lRet			:= .T.							// Retorno do ponto de entrada LJ7001
Local lFinanceiro 	:= .T.							// Indica se gera movimentacao financeira
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI"})][2]	// Posicao da Descricao do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade
Local nPosVlrItem   := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do Valor Total do Item
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})			// Posicao do codigo da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})				// Posicao do local (armazem)
Local nPosTes		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_TES"})				// Posicao da TES
Local nPosQtd	  	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade    
Local cCondPad      := SuperGetMV( "MV_CONDPAD" )												// Condicao de pagamento padrao
Local cConfCli      := SuperGetMV( "MV_CONFCLI" ) 												// Utiliza configuracoes do cliente
Local cCond         := ""                      													// Condicao de pagamento DEFAULT utilizada
Local nX 			:= 0																		// Variavel auxiliar
Local lEstNeg		:= (SuperGetMv("MV_ESTNEG") == "S")										// Indica se permite ou nao estoque negativo
Local cMsg			:= ""																		// Mensagem com o codigo e o produto
Local lTrocoLoc     := .F.																		// Valida se tem troco
Local nDecsTroco    := 0																		// Decimais do troco
Local aAreaMAD      := {}																		// Salva area do MAD
Local cMay          := ""																		// Codigo que sera utilizado para a gravacao do endereco do Consumidor Final
Local nTent			:= 0																		// Numero de tentativas, para gerar numero sequencial
Local nTotGeral     := 0																		// Soma total geral
Local lFisNota      := (SuperGetMV("MV_FISNOTA",,.F.) .OR. nModulo == 5 ) 										// Parametro que habilita (.T.) a emissao de NF na venda
Local lEmiteNF      := .F.   																	// Flag para emissao de NF na venda
Local nDocSai       := 1     																	// Variavel para controle do documento emitido: 1=Cupom;2=Nota;3=Retorna a venda         
Local lCartao       := .F.   																	// Flag de controle se as parcelas sao TEF
Local nI			:= 0     																	// Variavel auxiliar
Local cEstCob 		:= SM0->M0_ESTCOB															// Estado de cobranca do SIGAMAT.EMP porque e o estado onde o cliente Microsiga sera tributado.	
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.) 											// Utiliza Fidelizacao de cliente ??
Local cGrupoProd	:= ""																		// Grupo de produto
Local aProdCri		:= {}																		// Array com os produtos para analise de criterio de pontos
Local nPosVlItem    := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do Valor Total do Item
Local lPagVale 		:= .F. 																		// VerIfica se utilizou vale compra para pagamento de contas
Local aSldProdutos	:= {}																		// Array usada para validar o saldo de todos os produtos
Local nPosSldProd	:= 0																		// Variavel auxiliar para busca do codigo do produto no array para considerar os saldos
Local nQuantidade	:= 0																		// Variavel auxiliar para verIficar o saldo do produto
Local lLog1       	:= SubStr(LJGetProfile("LOGERRO"),1,1) == "S" 								// Tem Log de Erro
Local lLog4         := SubStr(LJGetProfile("LOGERRO"),4,1) == "S" 								// Log de Recuperacao, grava as parcelas
Local nTroco		:= 0																		// Valor do troco
Local nTotPgtos		:= 0																		// Soma o total do array a Pgtos
Local lLJ7042		:= .T.																		// Retorno do ponto de entrada LJ7042()
Local cMvCrdForm	:= SuperGetMV("MV_CRDFORM",,"VA") 											// Forma de pagamento nao considerada na pontuacao do CRD
Local cMvSimb		:= SuperGetMV("MV_SIMB"+Alltrim(STR(nMoedaCor)))							// Variavel que recebe o parametro MV_SIMB1
Local lAutoExC 		:= IsBlind()																// Verifica se a rotina sera executada via execauto ou na

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array para tratamento de Consumidor Final - Loc. Argentina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
Local aDadosCF    := {}      																	//Dados do Cupom Fiscal

//*** Local lAvalPremio := .F.																	// VerIfica se deve fazer analise de pontuacao do cliente
Local nUsado	  := 0																			//Pontos usados no resgate de premios
Local nTotPontos  := 0                                                  

Local cMV_CLIPAD    := SuperGetMV("MV_CLIPAD")           										// Cliente padrao
Local cMV_LOJAPAD   := SuperGetMV("MV_LOJAPAD")          										// Loja do cliente padrao
Local cPgVc 		:= ""																		// Informa que houve pagamento com vale-compra
Local nPag			:= 0																		// Total de pagamento dIferente de vale-compra
Local nParamTipo    := 0                                                                        // Parametro do PE LJ7001
Local lRetPedido	:= .F.																		// IdentIfica se o pedido foi gravado corretamente
Local cDoc			:= Space(TamSx3("L1_DOC")[1])												// Numero do cupom fiscal
Local cPdv			:= Space(TamSx3("L1_PDV")[1])												// Numero do equipamento
Local cSerie 		:= ""																		// Serie do documento
Local lTefOk	    := .F.																		// Valida se o TEF foi OK
Local aReb     		:= {}
Local aParcTef 		:= {}
Local lMsgTEF		:= .F.																				// Identifica se deve mostrar a mensagem de tef para cancelamento
Local lLibEmiteNF   := .F.                                                                  			// Controla se esta liberado para emitir apenas NF
Local nAcrescimo	:= 0																				// Acrescimo da venda
Local nSubTotal		:= 0																				// Sub-Total da venda
Local nVlrParcelas	:= 0 																				// Total das parcelas
Local lPrepOrc		:= .F. 																				// Verifica se o orcamento foi gravado com sucesso
Local nTotParcs		:= 0																				// Total de parcelas convertida para a moeda corrente
Local nDIf          := 0                                                                        		// Diferenca entre o valor da venda e de parcelas
Local nTPCompNCC    := SuperGetMV("MV_LJCPNCC",,1)														// Tratamento para compensacao de NCC 1-Compensacao atual 2 - Nova Compensacao
Local lEmisNF		:= (LjEmiteNF(SM0->M0_CGC,lLibEmiteNF) .OR. nModulo == 5) 												// Verifica se a empresa se enquadra na LjEmiteNF
Local cNumSerie 	:= If(SLG->(FieldPos("LG_SERPDV"))>0, Space(TamSx3("LG_SERPDV")[1]), Space(20))	// Numero de serie do PDV
Local nRet			:= 1																			// Retorno da funcao da dll
Local lExistCpOr	:= SLQ->(FieldPos("LQ_NUMORC")) > 0												// Indica se existe o campo com o numero do orcamento
Local lImpNfArg		:= .F.																			// Valida se pode ser imprimir NF (Localizado Argentina)
Local cTipoCli		:= ""                                                                           // Tipo do Cliente
Local cCondSA1		:= ""                                                                           // Condicao de pagamento do Cliente
Local lUsafdOff		:= SuperGetMV("MV_FRTCRD",,.F.)                                                // Verifica se crd é off Line
Local oSWB			:= Nil																			// Faz baixa crd
Local nPontos 		:= 0 																			// Numero de pontos CRD 
Local cCGCCli		:= ""																			// CGC do cliente selecionado
Local cNomeCli		:= ""																			// Nome do cliente slecionado
Local lNfManual		:= .F.																			// Nota fiscal manual
Local lImpReserva	:= .F.																			// Se irá emitir cupum de itens de reserva quando orçamento filho
Local nFatorRes		:=	1 																			// Fator reserva
Local nFatorVen		:=	1																			// Fator venda
Local nTotalCF		:= 0																			// Valor total do Cupom Fiscal (diferente da NF)
Local nFlagLegSP	:= 0																			// Flag que indica qual tipo de aviso sera dado no controle da legislacao paulista que bloqueia CF em 10.000,00
Local lExLegSP10	:= FindFunction("Lj950SP10OK")													// Verifica a existencia da funcao que valida a legislacao paulista que limita o cupom fiscal em 10.000,00
Local lExTotalCF	:= FindFunction("LJXTotalCF")											// Verifica a existencia da funcao que calcula o total do cupom fiscal
Local lTefManuPed	:= .T.																			// Verifica se utiliza TEF Manual e se será executado o cancelamento da venda qdo pedido.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacao Chile - F1CHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDescEspFo	:= ""										//Descricao da especie de documento fiscal selecionada no inicio da venda
Local cSigEspFo		:= ""										//Sigla da especie de documento fiscal selecionada no inicio da venda

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³			Lista de Presentes		       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLstPresAt    := SuperGetMV("MV_LJLSPRE",.F.,.F.) .AND. IIf(FindFunction("LjUpd78Ok"),LjUpd78Ok(),.F.)
Local nOpcProc		:= 0           // Numero da Operacao
Local cDocPed		:= ""
Local cSeriePed		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para efetuar o fechamento da tela               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
DEFAULT lSair	  	:= .F.
DEFAULT aDocDev   	:= {}
DEFAULT lDefPagto   := .F.   		// Se .T. passou pela tela de definição de pagamento 
DEFAULT cLQFrete    := ""			// Recebe valor do campo LQ_TPFRET 1- CIf 2- FOB  
DEFAULT cEspDoc		:= ""			//Especie do documento
DEFAULT cDocFo		:= ""


lCupFiscal	:= .F. 

If lFiscal .AND. cPaisLoc == "BRA"
	nRet := IFPegSerie(nHdlECF, @cNumSerie)
	If nRet == 1
		MsgStop(STR0115)	// "Erro de comunicação com a impressora fiscal."
		Return NIL
	EndIf
	
	If SLG->(FieldPos("LG_SERPDV")) > 0 .AND. !AllTrim(UPPER(cNumSerie)) == AllTrim(UPPER(LJGetStation("LG_SERPDV")))
		MsgStop(STR0116)	// "O número de Série do equipamento é diferente do cadastrado na estação."
		Return NIL
	EndIf
EndIf
                 
If !LjEcfXData()
	Return NIL
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o cliente esta alocado para outro usuario , caso esteja   	³
//³ nao da procedencia a finalizacao da venda .								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->(DbSetOrder(1))
If ( M->LQ_CLIENTE + M->LQ_LOJA <> cMV_CLIPAD + cMV_LOJAPAD ) .AND. SA1->( DbSeek( xFilial("SA1") + M->LQ_CLIENTE+M->LQ_LOJA ) )
	cTipoCli := SA1->A1_TIPO
	cCondSA1 := SA1->A1_COND
	cNomeCli := SA1->A1_NOME
	cCGCCli	 := SA1->A1_CGC
	If SA1->A1_COD+SA1->A1_LOJA <> cMV_CLIPAD+cMV_LOJAPAD
		If SA1->(Rlock())
			SA1->(MsUnlock())
		Else
			If !lAutoExC     
				Aviso(STR0007+", "+STR0129, STR0130+M->LQ_CLIENTE+STR0131+M->LQ_LOJA+STR0132, {STR0005}) 
				//"Atencao"##"Impossível Finalizar"#"O Registro do Cliente: "#" está alocado por outro usuario do sistema."#"Ok"
			Else
				ConOut(STR0130+M->LQ_CLIENTE+STR0131+M->LQ_LOJA+STR0132) // O Registro do Cliente: está alocado por outro usuario do sistema.
			EndIf
			Return NIL				
		EndIf
	EndIf
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios				 ³
//³Se for cliente padrao e a especie do formulario		 ³
//³for igual a FCT-FACTURA ou FCX-FACTURA EXENTA         ³
//³a venda sera abortada.                                ³
//³Paises:Chile/Colombia - F1CHI		  				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCFolLocR5
	nRecnoSFP := LjGRecFo()
	LjxDadosFo(nRecnoSFP,NIL,@cSigEspFo,@cDescEspFo)//Obter dados do controle/lote de formulario selecionado
	If (M->LQ_CLIENTE + M->LQ_LOJA == cMV_CLIPAD + cMV_LOJAPAD) .AND. (cSigEspFo=="FCT" .OR. cSigEspFo=="FCX") 
		If !lAutoExC		
			MsgStop(STR0158 + cDescEspFo)//"Cliente padrao não permitido para documento fiscal do tipo "		
		Else
			Conout(STR0158 + cDescEspFo)//"Cliente padrao não permitido para documento fiscal do tipo "		
		Endif
		Return NIL
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita SetKeys      									 ³                                    ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7SetKeys(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica se eh finalizacao da venda. Se afirmativo, grava o ³
//³ status ORCMOK no arquivo de log.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog1 .AND. lLog4 .AND. nHandle >= 0 .AND. nOpc == 4
	nSize    := FSeek( nHandle, 0, 2 )
	cRBuffer := Space( nSize )

	FSeek( nHandle, 0, 0 )
	FRead( nHandle, @cRBuffer, nSize )

	cRBuffer := Encript( cRBuffer, 1 )
	If !("#ORCMOK#" $ cRBuffer)
		cRBuffer := cRBuffer + "#ORCMOK#"
	EndIf

	FSeek( nHandle, 0, 0 )
	FWrite( nHandle, Encript( cRBuffer, 0 ) )
EndIf            

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso a venda seja paga com NCC cria uma linha no aPgtos soh com a  ³
//³condicao de pagamento e data (o valor fica zerado)                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	Len( aPgtos ) == 1 .AND. aPgtos[1][1] == CtoD(Space(8)) .AND. aPgtos[1][2] == 0 .AND. ;
	Empty( aPgtos[1][3] ) .AND. ( nTipo == 1 .OR. nNccUsada > 0 )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Utiliza a condicao de pagamento DEFAULT do cliente, caso esteja habilitado para usa-lo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cConfCli == "S"
		cCond := cCondSA1
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a condicao estiver vazia, utilizar a condicao DEFAULT do parametro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( cCond ) .OR. nNCCUsada > 0
		cCond := cCondPad
	EndIf
	                          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizo campo de codigo de condicao de pagamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->LQ_CONDPG := cCond

	If nTipo == 1 //Gravar como Orcamento
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a variavel do tipo STATIC no LOJA701B.prw³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7lAtuCond( .T. )	
	EndIf
	Lj7CondPg( 2, cCond,, ( ! nNCCUsada > 0 ))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta a variavel na tela do Troco                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7AjustaTroco()	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica se foi efetuada alguma reserva, não realiza quando possui orçamento origem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(SL1->L1_ORCRES)
	aEval( aColsDet, { |x| If( !Empty(x[nPosDtReserva]),(lReserva := .T.),Nil ) } ) 
Else
	lImpReserva := .T.
EndIf

If cPaisLoc == "BRA"        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento para emissao de NF na venda                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipo == 2             
		If !lRecebe
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se anteriormente foi selecionado a opcao de NF ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lEmiteNF := (LjNFFimVd() .OR. nModulo == 5) 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Legislacao de Goias que verifica se todos os produtos sao do tipo Vacina , caso sim pode emitir NF ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lEmiteNF .AND. lFisNota .AND. Lj950CliEmis(SM0->M0_ESTCOB,.T.)
				nDocSai := Aviso(STR0053,STR0054,{STR0055, STR0056, STR0058}) //"Documento Fiscal de Saida"##"Qual Documento Fiscal de Saida sera impresso na venda?"##"Cupom"##"Nota"##"Cancela"
				If nDocSai == 2  
					lEmiteNF := .T. 	// Caso escolha NF								
				EndIf
			EndIf  			
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Limitacao de 10.000,00 - Legislacao Paulista 	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//
			If lExLegSP10 .AND. lExTotalCF
				nTotalCF := LJXTotalCF(Nil, .T.)	 			// Recebe valor total do cupom fiscal considerando os descontos e acrescimos
				If !LjNFFimVd() .AND. !Lj950SP10OK(nTotalCF, 0)
					If Lj950RegraNF(SM0->M0_CGC) .AND. LjCanUseNF(SM0->M0_CGC)
						nFlagLegSP := 3							// Questiona se pode finalizar em NF 
					Else
						nFlagLegSP := 1							// Bloqueia e exibe detalhes da legislacao
					EndIf
					If Lj950SP10OK(nTotalCF, nFlagLegSP)		// Pergunta se deseja prosseguir imprimindo na Nota Fiscal
						lEmiteNF := .T.			 				// Alterna variavel de controle para emitir a NF
						lEmisNF  := .T.			 				// Alterna variavel de controle para emitir a NF
					Else
						Lj7SetKeys(.T.)			  				// Retorna ao sistema
				    	Return NIL        
					EndIf
				EndIf    
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para usuario nao fiscal verifica se tem liberacao para a emissao de NF ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If !lFiscal .AND. lEmiteNF   
				If !lEmisNF				
					lEmiteNF := .F.				
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄ¿
			//³Emite NF³
			//ÀÄÄÄÄÄÄÄÄÙ
			If lEmiteNF
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nota fiscal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				nDocSai := 2
				If !lFiscal .AND. lReserva			    // Nao eh usuario fiscal e possui reserva
					If !lAutoExC     
						Aviso(STR0007,STR0139,{STR0005})	//"Atencao"##"Para finalizar a venda com reserva, é necessário que o usuário utilize impressora fiscal."##"Ok"
		       			Lj7SetKeys(.T.)
					Else
						ConOut(STR0139)	//"Atencao"##"Para finalizar a venda com reserva, é necessário que o usuário utilize impressora fiscal."##"Ok"
					EndIf
	    			Return NIL                  
				EndIf
				If LjNfUsaTef(SM0->M0_CGC)
					lCartao := .F.
               	Else
               		lCartao := LJXVERTEF(.F.)
               	EndIf
				If lUsaTEF								// Usa TEF. Se a condicao de pagamento possue TEF nao emite NF
					If lCartao
						Aviso(STR0007, STR0057, {STR0005})    //"Atencao"##"Vendas TEF devem ser encerradas na Impressora Fiscal"##"Ok"
		       			Lj7SetKeys(.T.)
		    			Return NIL                  			    
					EndIf
				EndIf    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Emite Cupom³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Cupom Fiscal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nDocSai := 1			
				If !lFiscal								// nao eh usuario fiscal
					Aviso(STR0007, STR0043, {STR0005})	//"Atencao"##"Para finalizar uma venda, e necessario que o usuario tenha permissäo para usar impressora fiscal."##"Ok"
	       			Lj7SetKeys(.T.)
	    			Return NIL                  
				EndIf
			EndIf
		Else
			If !lFiscal
				If !lEmisNF
					Aviso(STR0007, STR0043, {STR0005})	//"Atencao"##"Para finalizar uma venda, e necessario que o usuario tenha permissäo para usar impressora fiscal."##"Ok"		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Habilita as teclas de atalho                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7SetKeys(.T.)
					Return NIL         
				EndIf
			EndIf		
		EndIf  	
	EndIf  
Else
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Estrutura do array aDadosCF     ³
   //³ 1-Numero do Doc. Cons. Final    ³   
   //³ 2-Tipo do Doc. Cons. Final      ³   
   //³ 3-Codigo da Provincia do Doc.   ³   
   //³ Carteira de Identidade(CI)      ³   
   //³ 4-Nome do cliente Cons. Final   ³   
   //³ 5-Codigo do endereco            ³   
   //³ 6-Endereco                      ³   
   //³ 7-Venda Consumidor Final(logico)³                        
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If cPaisLoc == "ARG" 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o usuario nao seja fiscal, emite mensagem e nao³
		//³deixa finalizar a venda                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lFiscal .AND. nTipo == 2 .AND. !Lj7ImpNf(@lImpNfArg)
			Aviso(STR0007, STR0043, {STR0005})	//"Atencao"##"Para finalizar uma venda, e necessario que o usuario tenha permissäo para usar impressora fiscal."##"Ok"		
			Lj7SetKeys(.T.)
			Return NIL         
		EndIf

		aDadosCF  :={	Space(TamSX3("LS_DOCCF")[1]),"",Space(TamSX3("LS_TIPOCI")[1]),;
						Space(TamSX3("LS_CLIECF")[1]),GetSxeNum("MAD","MAD_CODEND"),;
						Space(TamSX3("MAD_END")[1]),.F.}		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tela para indicar tipo e numero de documento quando consumidor ³
		//³final e venda maior que o determinado no parametro MV_LIMCFIS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	nTipo == 2 .AND. cTipoCli == "F" .AND.;
			Lj7T_Total(2) >= SuperGetMV("MV_LIMCFIS")       
	     	
			If !Lj7DocsCF(@aDadosCF)   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Habilita as teclas de atalho                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7SetKeys(.T.)
				Return Nil
			EndIf
	   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera o codigo que sera utilizado para a gravacao do endereco do consumidor final³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMay := Alltrim( xFilial("MAD") ) + aDadosCF[5]
			FreeUsedCode()				
				
			DbSelectArea("MAD")
			aAreaMAD := GetArea()
			DbSetOrder(1)

			While DbSeek( xFilial("MAD") + aDadosCF[5] ) .OR. !MayIUseCode( cMay )
				If ++nTent > 20
					MsgStop(STR0035)                 //"Nao foi possivel gerar numero sequencial de endereco corretamente."
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Habilita as teclas de atalho                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7SetKeys(.T.)
					Return Nil
				EndIf
				
				While (GetSX8Len() > nSaveSx8)
					ConfirmSx8()
				End
				aDadosCF[5] := GetSxeNum("MAD","MAD_CODEND")
				FreeUsedCode()
				cMay := Alltrim( xFilial("MAD") ) + aDadosCF[5]
			End
			RestArea(aAreaMAD)
			aDadosCF[7] := .T.
		EndIf	   
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se foi utilizado o troco localizado. Caso tenha sido utilizado verIfica se o troco ³
	//³foi atribuido na sua totalidade, caso contrario não permite que a venda seja encerrada    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SuperGetMV("MV_LJTRLOC")
		For nX := 1 To Len( aMoedas )
			nDecsTroco := MsDecimais(aMoedas[nX][06])

			If (aMoedas[nX][02] <> 0) .AND. (Round(aMoedas[nX][02],nDecsTroco) <> Round(aMoedas[nX][05],nDecsTroco))
				MsgAlert(STR0027)  //"Para que o orcamento/venda seja concluido e necessario que o troco seja totalmente informado ou que os valores ja atribuidos sejam zerados."
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Habilita as teclas de atalho                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7SetKeys(.T.)
				Return Nil
			Else

				If aMoedas[nX][02] <> 0 .AND. Lj7T_Troco(2) > 0
					MsgAlert(STR0027)  //"Para que o orcamento/venda seja concluido e necessario que o troco seja totalmente informado ou que os valores ja atribuidos sejam zerados."
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Habilita as teclas de atalho                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7SetKeys(.T.)
					Return Nil
				EndIf

				If Lj7T_Troco(2) <> 0 .AND. (aMoedas[nX][03] <> 0)
					lTrocoLoc := .T.
				EndIf
			EndIf
		Next nX

		If !lTrocoLoc
			For nX := 1 To Len( aPgtos )
			    
			    If Empty(aPgtos[nX][_FORMAPGTO])
			       Loop
			    EndIf
			    
				If aPgtos[nX][_MOEDA] <> nMoedaCor .AND. Lj7T_Troco(2) > 0
					MsgAlert(STR0028) //"Existe uma ou mais parcelas com moeda dIferente da moeda corrente da venda. Por favor informe o valor a ser dado como troco, para que o orcamento/venda possa ser encerrado."
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Habilita as teclas de atalho                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7SetKeys(.T.)
					Return Nil
				EndIf
				
				If !IsMoney(aPgtos[nX][_FORMAPGTO]) .AND. Lj7T_Troco(2) > 0
					MsgAlert(STR0029) //"Existe uma ou mais parcelas com forma de pagamento dIferente de dinheiro. Por favor informe o valor a ser dado como troco, para que o orcamento/venda possa ser encerrado."
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Habilita as teclas de atalho                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7SetKeys(.T.)
					Return Nil
				EndIf
			Next nX
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analise de credito do cliente selecionado                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 2 .AND. !LJ7AvalCred(nTipo)[1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as teclas de atalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7SetKeys(.T.)
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz as consistencias no aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRecebe .AND. !Lj7TudOk( nTipo )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as teclas de atalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7SetKeys(.T.)
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica se o caixa esta aberto, senao nao deixa finalizar a venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nTipo == 2 ) .AND. ( !ljCxAberto(.T.,xNumCaixa()) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as teclas de atalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7SetKeys(.T.)
	Return Nil
EndIf

//Recalcula as parcelas                        
aEval( aPgtos, {|x| nVlrParcelas+=x[2] })
Lj7T_TotPar(2, nVlrParcelas + nNCCUsada)   
nDIf   := Lj7T_Total( 2 ) - Lj7T_TotPar( 2 ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Converte os valores do aPgtos para a moeda corrente da          ³
//³venda. Necessario isso para posteriormente realizar a comparacao³
//³entre o total da venda com o total das parcelas                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA"
	nTotParcs := Lj701CvPgt() + nNCCUsada
	nDIf      :=  Lj7T_Total(2) - nTotParcs
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Critica se nao foi informado pagamento (qdo nao for orcamento) /   ³
//³valida tbem as notas de credito                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cPaisLoc == "BRA" .AND. Lj7T_TotPar(2) < Lj7T_Total(2)) .OR.;
   (cPaisLoc <> "BRA" .AND. (nDIf > 0) .AND. ;
   nDIf > (1 / (10 ^ MsDecimais(nMoedaCor))))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se o cliente possui abatimento de ISS na venda - pois caso possua o valor³ 
	//³ total sera dIferente do pago													  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !LJ220AbISS()
	    If lAutoExC     
	        Conout(STR0001)		//"O total de parcelas para pagamento é menor que o valor total da venda."
	    Else
			If lR6
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Quando houver mais de uma forma de pagamento no aPgtos ou se a unica forma de pgto³ 
				//³ for diferente de dinheiro e o valor pago menor que o valor total da venda, o	  ³
				//| sistema exibe a mensagem                                                          |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If Len(aPgtos) > 1 .OR. !IsMoney(aPgtos[1][3])
					//"O total de parcelas para pagamento é menor que o valor total da venda.","Total das Parcelas - Total da Venda: "
					MsgStop( 	STR0001 + Chr( 13 ) + ;
								STR0104 + cMvSimb + " " + AllTrim( Transform( ( nDIf ), PesqPict( "SL1", "L1_VLRTOT",, nMoedaCor ) ) ) )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Habilita as teclas de atalho                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Lj7SetKeys(.T.)
					Return Nil						
				EndIf		
			Else
				//"O total de parcelas para pagamento é menor que o valor total da venda.","Total das Parcelas - Total da Venda: "
				MsgStop( 	STR0001 + Chr( 13 ) + ;
							STR0104 + cMvSimb + " " + AllTrim( Transform( ( nDIf ), PesqPict( "SL1", "L1_VLRTOT",, nMoedaCor ) ) ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Habilita as teclas de atalho                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7SetKeys(.T.)
				Return Nil
			EndIf		
		Endif
		Return Nil
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³LOG TEF                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If !lAutoExC     
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'LOJ701C'+Replicate('-',40))
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verfica se nao permite vender com o estoque negativo quando nao    ³
//³for orcamento                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRecebe .AND. !lEstNeg .AND. nTipo <> 1 .AND. !lMVLJPDVPA
	cMsg := ""

	For nX := 1 to Len( aCols )
		If !aCols[nX][Len(aCols[nX])]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Somente verIfica o estoque caso nao tenha sido feita a reserva do produto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(aColsDet[nX][nPosDtReserva])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Vai adicionando os produtos em um array para considerar a quantidade de   ³
				//³ todas as linhas do mesmo produto. Considera sempre o produto + local para ³
				//³ a pesquisa no SB2                                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosSldProd := aScan( aSldProdutos, { |x| x[1] == aCols[nX][nPosProd] + aColsDet[nX][nPosDtLocal] } )
				If nPosSldProd > 0
					nQuantidade := aCols[nX][nPosQuant] + aSldProdutos[ nPosSldProd ][ 2 ]
					aSldProdutos[ nPosSldProd ][ 2 ] := nQuantidade
				Else
					nQuantidade := aCols[nX][nPosQuant]
					aAdd( aSldProdutos, { aCols[nX][nPosProd] + aColsDet[nX][nPosDtLocal], nQuantidade } )
				EndIf				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Devo passar a quantidade de cada item e nao o total do produto, pois, na            ³
				//³funcao Lj7VerEst ja estou varrendo o acols e totalizando  a quantidade do produto   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(Lj7VerEst( aCols[nX][nPosProd]	, aColsDet[nX][nPosDtLocal]	, aCols[nX][nPosQuant]	, .F.	,;
								nX					, aColsDet[nX][nPosTes] ))				
					cMsg := cMsg + Alltrim(aCols[nX][nPosProd]) + "-" + Alltrim(aCols[nX][nPosDesc]) + " | "
				EndIf
			EndIf
		EndIf
	Next nX
	
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'VerIfica Estoque - N / N / ' + AllTrim(Str(nTipo)) + ' / ' + cMsg)
	EndIf
	
	If !Empty(cMsg)	
		MsgStop(STR0002 + Chr(10) +; //"Não será permitido finalizar a venda pois os produtos abaixo não possuem saldo em estoque."
				Subst(cMsg,1,Len(cMsg)-3) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita as teclas de atalho                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7SetKeys(.T.)
		Return Nil
	EndIf
EndIf

nTroco := Lj7T_Troco(2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checagem do valor de credito ao cliente                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNCCUsada > 0
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma os valores colocados na condição de pagamento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nTotGeral := 0              
	aEval(aPgtos, { |x| nTotGeral += x[2] })
	nTotPgtos	:= nTotGeral
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desconta o valor total da venda e os impostos (PIS/COFINS/CSLL).³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                           
	If LJ220AbISS()
		nTotGeral  := ( LJ7T_Total(2) - nTotGeral - ( LJPCCRet() + MaFisRet(,'NF_VALISS') ) )
	Else                                                                                                           
		nTotGeral  := ( LJ7T_Total(2) - nTotGeral - ( LJPCCRet() ) )	
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se existe troco e conteudo no aPgtos, signIfica que teve pagamento em dinheiro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ao realizar o cálculo para saber o valor da nova NCC a gerar, ³
	//³considera o desconto além do troco maior que zero,            ³
	//³devido ao exemplo abaixo:                                     ³
	//³                                                              ³
	//³Primeira tela (produtos) da Venda Assistida                   ³
	//³Total de produtos 100,00                                      ³
	//³Desconto no Total 30,00                                       ³
	//³Total da venda 70,00                                          ³
	//³                                                              ³
	//³Com a alteração realizada, verIfica se o Troco é maior que    ³
	//³zero OU Desconto realizado maior que zero                     ³
	//³E total de parcelas igual a zero.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nTroco > 0 .OR. Lj7T_DescV(2) > 0 ) .AND. nTotPgtos == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula a nova NCC a ser gerada. Substraindo o que ja foi usado de NCC com o que sobrou no nTotGeral.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNCCGerada := Abs( nNCCUsada - nTotGeral )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente mostra a msg que ira restar um credito de NCC quando for     ³
	//³ finalizacao da venda (nTipo == 2). Quando for finalizacao do orcamen-³
	//³ to (nTipo ==1), faz o calculo para que o campo L1_CREDITO seja       ³
	//³ gravado apenas com o valor da NCC que sera utilizada (para o caso de ³
	//³ utilizacao parcial da NCC)                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nNCCGerada > 0 .AND. nTipo == 2 ) .AND. ( ( nTPCompNCC <> 3 ) .AND. ( nTPCompNCC <> 4 ) ) .AND. !lMVLJPDVPA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³VerIfica se pode gerar uma NCC  com o valor do saldo restante³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Substr(SuperGetMV("MV_USACRED"),1,1) == "S"
			If !lAutoExC     
				Aviso(STR0003, STR0004 + SuperGetMV("MV_SIMB1") + " " + ;
				AllTrim(Transform(nNccGerada,PesqPict("SE1","E1_VALOR"))), {STR0005}) //"Nota de Crédito ao Cliente"###"Irá restar um crédito no valor de: "###"Ok"
			Else
				ConOut(STR0004 + SuperGetMV("MV_SIMB1") + " " + AllTrim(Transform(nNccGerada,PesqPict("SE1","E1_VALOR"))))
			EndIf
		Else
			If !lAutoExC     
				MsgAlert(STR0105+STR0106)    //Não é possivel gerar uma Nota de Crédito com o valor restante ## VerIficar o parâmetro MV_USACRED 
			Else
				ConOut(STR0105+STR0106)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Habilita as teclas de atalho         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Lj7SetKeys(.T.)
			Return Nil
		EndIf	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para validacao no final da venda (antes das gravacoes)  ³
//³ Envia como parametro o nTipo (1-orcamento  2-venda  3-pedido)            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de chamada de Ponto de Entrada - especIfico Template            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 2 .AND. lReserva
   nParamTipo  := 3
Else   
   nParamTipo  := nTipo
EndIf
If ExistTemplate("LJ7001")
	lRet := ExecTemplate( "LJ7001", .F., .F., {nParamTipo, aDocDev, nDocSai,nOpc} )
	
	If !Empty(LOG_TEF)                                                 
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'P.E. LJ7001 - ' + If( lRet, 'S', 'N' ))
	EndIf

	If !lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita as teclas de atalho                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7SetKeys(.T.)
		Return Nil
	EndIf
EndIf
If ExistBlock("LJ7001")
	lRet := ExecBlock( "LJ7001", .F., .F., {nParamTipo, aDocDev, nDocSai} )
	
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'P.E. LJ7001 - ' + If( lRet, 'S', 'N' ))
	EndIf

	If !lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Habilita as teclas de atalho                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7SetKeys(.T.)
		Return Nil
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica se eh finalizacao da venda e se eh um orcamento feito por       ³
//³ outra loja. Se afirmativo fecha a venda sem gerar financeiro.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 4
	If !Empty(SL1->L1_ORCRES) .AND. !Empty(SL1->L1_FILRES)
		lFinanceiro := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa reserva sem estoque ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3" .AND. !lMVLJPDVPA    
	If FindFunction("LA590GerSC")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz solicitacao de compras para itens da reserva sem estoque     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		LA590GerSC()
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica qual o tipo de gravacao devera ser feito                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If HasTemplate("OTC") .AND. nOpc == 4
	lReserva := .F.
EndIf
If nTipo == 2 .AND. lReserva .AND. lFinanceiro

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Inicio Gravação - 2 / S / S')
	EndIf
	
	If Lj7PrepOrc( nOpc  	, nTipo		, nHandle	, lReserva	,;
			   	   lAtuData	) 
		Begin Transaction 
		
			bOldError := ErrorBlock( {|x| LjVerIfErro(x) } ) // muda code-block de erro
						                                                   
			Begin Sequence
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Transforma o orcamento para pedido                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRetPedido := Lj7Pedido(aDadosCF	, nTipo		, nHandle	, @lTemTefPend,;
										 @aTefBKP	, NIL		, @nFatorRes, @nFatorVen,;
										 NIL		,NIL		,cEspDoc	,cDocFo,;
										 nOpc		,@cDocPed	,@cSeriePed	,@lTefManuPed)
			


				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento de lista de presentes  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FindFunction("Lj843GrvMv") .AND. lLstPresAt .AND. lRetPedido
					nOpcProc := Lj843GrvMv(SL1->L1_NUM,cDocPed,cSeriePed)
				Endif
				

				If !lRetPedido 
					DisarmTransaction()      
				EndIf
			Recover   
				DisarmTransaction()      
				lRetPedido := .F.
			End Sequence
			
			ErrorBlock( bOldError ) // Restaura rotina de erro anterior
			
		End Transaction

		If !lRetPedido
		    If !lEmiteNF
			    nRet := IfPegPDV( nHdlECF, @cPdv )		    	
				If cPaisLoc <> "ARG"
					nRet := IfPegCupom( nHdlECF, @cDoc ) 
					cSerie 	:= LjGetStation("LG_SERIE")				   				
				Else   
					nRet :=	Lj7PegCupArg(nHdlECF, @cDoc ) 
				   cSerie   := Lj7SerArg()
				EndIf   
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nota - A numeracao da Nota/Serie sera atribuida pela funcao LJGRVTUDO()³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else                		
			    cPdv    := ""
			    cDoc    := ""
				cSerie  := ""			    
			EndIf	                   

			lmsgTEF := .F.		                
			

			If cTipTef == TEF_CLISITEF			
				For nI := 1 To Len( aPgtosSint )
					If AllTrim( aPgtosSint[nI][1] ) $ _FORMATEF
						lmsgTEF := .T.
					EndIf
				Next nI
			Else
				For nI := 1 to Len( aPgtos )
					If Alltrim( aPgtos[nI][3] ) $ _FORMATEF
						lmsgTEF := .T.
					EndIf					
				Next nI
			EndIf	
			
			If lTefManuPed
				Lj7CancVenda(STR0082, 	cDoc, 	cSerie, 	cPdv, .F., .F.)//"Erro na Gravação da Venda!"
			EndIf			
			
		Else
			   								
			MBrChgLoop(If(nOpc==3,.T.,.F.))
			If nOpc == 3
				While (GetSX8Len() > nSaveSx8)
					ConfirmSx8()
				End
			EndIf
	
			If LJXVERTEF(.F.) .AND. lUsaTef
				Lj701ImpTr(nHandle) //Aguarde... Impressão do Tef 
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta a variavel para indicar que finalizou a venda e chamar o ponto de entrada abaixo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lSair	   := .T.
			lFinalizou := .T.
			nValSubTot := 0
		EndIf
	EndIf	
ElseIf nTipo == 1

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Inicio Gravação - 1')
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salvar como orcamento                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Lj7PrepOrc( nOpc		, nTipo		, Nil		, Nil		,;
				   lAtuData , @lDefPagto )
		If FindFunction("LjTemGeraNOrc") .AND. !lAutoExC     
    		lTemGeraNOrc := LjTemGeraNOrc()	
 		Else
    		lTemGeraNOrc := .F.
    	EndIf
    	
    	If LjNfPafEcf(SM0->M0_CGC) 
			If cPaisLoc == "BRA" .AND. lTemGeraNOrc .AND. lExistCpOr
				If lAutoExC     
					Conout(STR0109 + M->LQ_NUMORC)		
				Else
					MsgInfo(STR0109 + M->LQ_NUMORC) //"Gerado Orcamento "
				EndIf 
			EndIf 
		Else			
			If LJAnalisaLeg(37)[1] .AND. lTemGeraNOrc .AND. !lAutoExC     
				If lAutoExC     
					Conout(STR0109 + M->LQ_NUMORC)
				Else
					MsgStop(STR0109 + M->LQ_NUM) //"Gerado Orcamento "
				Endif
			EndIf 
		EndIf			
		MBrChgLoop(If(nOpc==3,.T.,.F.))
		If nOpc == 3
			While (GetSX8Len() > nSaveSx8)
				ConfirmSx8()
			End
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta a variavel para indicar que finalizou a venda e chamar o ponto de entrada abaixo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lSair	   := .T.
		lFinalizou := .T.
		nValSubTot := 0
	EndIf
ElseIf nTipo == 2

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Inicio Gravação - 2')
	EndIf  
	
	nSubTotal     := Lj7T_Subtotal(2)
	nAcrescimo    := Abs(Lj7T_Total(2) - nSubTotal)
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validação do acrescimo com Cupon Fiscal                                             ³
	//³Caso o acrescimo seja maior ou igual a venda(sub-total ) não é gravada a venda.     ³
	//³Se o valor do acrescimo for menor que a venda ou se for NF grava normalmente a venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`Ù
	If nAcrescimo == 0 .OR. nAcrescimo < nSubTotal .OR. lEmiteNF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salvar como venda                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	If 	Lj7PrepOrc( nOpc  		, nTipo	, Nil		, Nil		,;
	   					lAtuData	, Nil	, @cNomeCli	, @cCGCCli  ,;
	   					@lNfManual	,cEspDoc) .AND.;
			Lj7GrvVenda(lFinanceiro ,NIL		,aDadosCF	,nHandle 		,;
						lEmiteNF    ,nOpc		,nTipo		,@lTemTefPend	,;
						@aTefBKP 	,Nil    	,cLQFrete	,Nil			,;
						nVlrAcrsFi	,cCgcCli	,cNomeCli	,lNfManual		,;
						lImpReserva ,nFatorRes  ,nFatorVen	,Nil			,;
						cEspDoc		,cDocFo)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento de lista de presentes  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FindFunction("Lj843GrvMv") .AND. lLstPresAt
				nOpcProc := Lj843GrvMv(SL1->L1_NUM)
			Endif
		
			If FindFunction("LjTemGeraNOrc")
    			lTemGeraNOrc := LjTemGeraNOrc()	
	 		Else
    			lTemGeraNOrc := .F.
    		EndIf
			
			If LjNfPafEcf(SM0->M0_CGC) 			
				If nOpc == 2 .AND. cPaisLoc == "BRA" .AND. lTemGeraNOrc .AND. lExistCpOr
					If lAutoExC     
						Conout(STR0109 + M->LQ_NUMORC)
					Else
						MsgInfo(STR0109 + M->LQ_NUMORC) //"Gerado Orcamento "
					EndIf	
				EndIf	
	        Else
				If nOpc == 2 .AND. LJAnalisaLeg(37)[1] .AND. lTemGeraNOrc
					If lAutoExC     
						Conout(STR0109 + M->LQ_NUM)
					Else
						MsgInfo(STR0109 + M->LQ_NUM) //"Gerado Orcamento "
					Endif
				EndIf	
			EndIf				
			MBrChgLoop(If(nOpc==3,.T.,.F.))
			If nOpc == 3
				While (GetSX8Len() > nSaveSx8)
					ConfirmSx8()
				End
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta a variavel para indicar que finalizou a venda e chamar o ponto de entrada abaixo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lSair	   := .T.
			lFinalizou := .T.
			nValSubTot := 0
		EndIf
	Else
		MsgAlert(STR0114)  	//"Valor do Acréscimo(Acréscimo Financeiro + Frete-FOB) deve ser menor que a venda, por restrição da Impressora Fiscal.   Favor rever esses valores e tente finalizar a venda novamente!!"                                                                                                                                                                                                                                                                                                                            
		lSair	   := .F.
		lFinalizou := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao LJ7002 para Pontuacao no processo de Fidelizacao       ³
//³ Envia como parametro o nTipo (1-orcamento  2-venda  3-pedido)            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFinalizou .AND. FindFunction( "LJ7002()" )
	If (nTipo == 2) .AND.(lReserva)
		LJ7002(3)
	Else
		LJ7002(nTipo)
	EndIf	
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VALE COMPRA - Se o sistema estiver configurado para trabalhar com Vale Compra,         ³
//³faz a chamada das rotinas  para somar pontos e também verIfica se o cliente tem direito³
//³a resgate de Vale.                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFinalizou .AND. nTipo == 2

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para validar o cliente, se deve ou nao pontuar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("LJ7042")
		lLJ7042	:=	ExecBlock( "LJ7042", .F., .F., { M->LQ_CLIENTE,M->LQ_LOJA } )
		If ValType( lLJ7042 ) <> "L"
			lLJ7042 := .T.
		EndIf
	EndIf
	
	If CrdxInt() .AND. lUsaFd .AND. (M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o retorno do ponto de entrada LJ7042 for true, soma os pontos ³
		//³da venda para o cliente.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	lLJ7042 
			For nX := 1 to Len(aCols)
				If !aCols[nX][Len(aCols[nX])]
					cGrupoProd :=  Posicione("SB1",1,xFilial("SB1") + aCols[nX][nPosProd],"SB1->B1_GRUPO")
					AADD ( aProdCri, { aCols[nX][nPosProd], cGrupoProd , aCols[nX][nPosVlItem] , aCols[nX][nPosQtd]} )
				EndIf				
			Next nX
			
			For nX := 1 to Len( aPremio )                                                                    
				If aPremio[nX][2] == "3" .AND. aPremio[nX][5] > 0
					cGrupoProd :=  Posicione("SB1",1,xFilial("SB1") + aPremio[nX][3],"SB1->B1_GRUPO")
					AADD ( aProdCri, { aPremio[nX][3], cGrupoProd , aPremio[nX][5] } )
				EndIf
	     	Next nX
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para pagamento com vale-compra deve ser calcula pontos    ³
			//³somente sobre a dIferença. se o pagamento for integral com³
			//³vale compra nao deve pontuar.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 to Len( aPgtos )		   
				If Alltrim( aPgtos[nX][3] ) $ cMvCrdForm
					cPgVc := "1"
				Else
					nPag	+= aPgtos[nX][2]
				EndIf	
			Next nX		    
			    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a chamada da funcao para calcular os pontos referente a venda.³
			//³A regra de pontuacao esta na tabela MAT.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsafdOff

				oSWB := WSFRTCRDBX():New()
				oSWB :_URL := "http://"+AllTrim(LJGetStation("WSSRV"))+"/FRTCRDBX.apw"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria o array dentro do metodo ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSWB:oWSACRDVALEC:oWSVERARRBX 						:= FRTCRDBX_ARRAYOFWSCRDVABX():New()																				   
				oSWB:oWSACRDVALEC:OWSVerArrBX:oWSWSCRDVABX 			:= Array( Len(aPremio) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Antes de chamar o metodo, atribui os valores ³
				//³as propriedades (passagem de parametros)     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To Len(aPremio)
					
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX] := FRTCRDBX_WSCRDVABX():New()
																		
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:NCRDPRE1			:=	aPremio[nX][1]
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:cCRDPRE2			:=	aPremio[nX][2]
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:cCRDPRE3			:=	aPremio[nX][3]
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:cCRDPRE4			:=	aPremio[nX][4]
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:nCRDPRE5			:=	aPremio[nX][5]
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:nCRDPRE6			:=	aPremio[nX][6]
					oSWB:oWSACRDVALEC:OWSVerArrBX:OWSWSCRDVABX[nX]:nCRDPRE7			:=	aPremio[nX][7]
					nPontos += aPremio[nX][1]
				Next nX
			    
				If len(aLibera) > 0
					cMotivo := aLibera[nX][3] 
				EndIf
				
				oSWB:FRTCRD02( , M->LQ_CLIENTE, M->LQ_LOJA , nPontos, cDoc, "", /*cMotivo*/ "")  								
			
			Else
				If	Crd240_002(	"1"				,;	//01 Tipo da operacao 1 = Venda       
								M->LQ_CLIENTE	,; 	//02 Codigo do cliente
								M->LQ_LOJA		,;	//03 Loja
								aProdCri		,;	//04 Produtos da venda
							    nPag			,;	//05 Valor pago
							    SL1->L1_DOC		,;	//06 Numero do documento
							    SL1->L1_SERIE	,;	//06 Serie
							    NIL				,; 	//07 Numero da nota original (Troca/Exclusao)
								NIL				,; 	//08 Serie da nota original  (Troca/Exclusao)	
								NIL				,; 	//09 Origem (Se LOJA =NULL OU TMK)
								.T.				,; 	//10 Grava pontos no MAX
								nTotPontos		,;	//11 Total de pontos	
								cPgVc			,; 	//12 Indica se e pagamento com vale compra		
								.F.				,; 	//13 Exclui os pontos gerados pela Troca / Devolucao
								aPremio)			//14 Indica se foi resgatado
	
	
	
		        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava na tabela MAZ quem liberou o resgate.³
					//³Status = 1 -> Liberacao no resgate         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len( aLibera ) > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³PARAMETROS:                         ³
						//³Supervisor, Nro Vale, Motivo, Status³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nX := 1 To Len( aLibera )
							Crd240GrvMaz( aLibera[nX][1], aLibera[nX][2], aLibera[nX][3], "1" )     
						Next nX
					EndIf	 
		      
					If Len( aPremio ) > 0		       
		
						For nX := 1 to Len( aPremio )
							nUsado += aPremio[nX][1]				
		           		Next nX
		           		           			 
						If	Crd240FinRes(	M->LQ_CLIENTE	,;	//01 Codigo do cliente
					 						M->LQ_LOJA		,;	//02 Loja do cliente
					 						aPremio			,;	//03 Array com os premios (altera o status do vale-compra e grava may)  
					 						nUsado			,;	//04 Pontos utilizados para resgatar os premios     
					 						SL1->L1_DOC		,; 	//05 Nro do documento
					 						SL1->L1_SERIE)		//06 Serie do documento
					 	EndIf
					EndIf			
				EndIf
			EndIf	                          
		Else     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altera o status do vale-compra para resgatado e grava os produtos³
			//³resgatados na tabela MAY                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aPremio ) > 0					
				CRD240BxPr( M->LQ_CLIENTE	,;	//01 Codigo do cliente 
							M->LQ_LOJA		,;	//02 Loja do cliente
							aPremio			,;	//03 Array com os premios (altera o status do vale-compra e grava may)
							SL1->L1_DOC		,;	//04 Nro do documento
							SL1->L1_SERIE)  	//05 Serie do documento
			EndIf
		EndIf
		Lj7AtuPremio(.T.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para validacao no final da venda (apos as gravacoes)    ³
//³ Envia como parametro o nTipo (1-orcamento  2-venda  3-pedido)            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de chamada de Ponto de Entrada - especIfico Template            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFinalizou .AND. ExistTemplate("LJ7002")
	ExecTemplate( "LJ7002", .F., .F., { nParamTipo, aDocDev } )
EndIf
If lFinalizou .AND. ExistBlock("LJ7002")
	ExecBlock( "LJ7002", .F., .F., { nParamTipo, aDocDev, 1 } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Se usar os modulos de gestao de concessionarias chama a funcao que grava os relacionamentos.  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV("MV_VEICULO") == "S" .AND. !Empty(SL1->L1_VEICTIP) .AND. !Empty(SL1->L1_VEIPESQ)
    FG_DEVLOJA(SL1->L1_VEICTIP,SL1->L1_VEIPESQ, SL1->L1_DOC, SL1->L1_SERIE)
Endif

If lFinalizou .AND. nTipo == 2 .AND. !lRecebe .AND. !lReserva
	//Envia os dados da venda para integração
	If FindFunction("Lj7AtuInte") .AND. lAmbOff
		Lj7AtuInte()
	EndIf		
	If FindFunction("LjProIntVe")
		LjProIntVe()
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do Status TUDOOK, apos passar pelo PE, para gravacao de campos especIficos do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog1 .AND. lLog4 .AND. nHandle >= 0
	nSize    := FSeek( nHandle, 0, 2 )
	cRBuffer := Space( nSize )
	
	FSeek( nHandle, 0, 0 )
	FRead( nHandle, @cRBuffer, nSize )

	cRBuffer := Encript( cRBuffer, 1 )
	If !("#TUDOOK#" $ cRBuffer)
		cRBuffer := cRBuffer + "#TUDOOK#"
	EndIf

	FSeek( nHandle, 0, 0 )
	FWrite( nHandle, Encript( cRBuffer, 0 ) )
EndIf

If !Empty(LOG_TEF)
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'LOJ701C'+Replicate('-',40))
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Final Gravação - ' + If( lFinalizou, 'S', 'N' ))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao fiscal de finalização de Calculo              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MaFisFound("NF") .AND. lFinalizou
	MaFisEnd()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Libera o Registro do SE1   						             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRecebe .AND. !(nModulo == 12 .AND. lMVLJPDVPA)   //Quando Recebimento de titulo via WebService(VA-PDV), nao realiza o Lock do registro
	If Len(aTitulo) > 0
		For nI := 1 To Len(aTitulo)
			UnLockByName(aTitulo[nI][21],.T.,.F.,.T. )
		Next nI
	EndIf 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita as teclas de atalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7SetKeys(.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7GrvOrc ºAutor  ³Vendas Clientes     º Data ³  17/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a gravacao do 'pacote' de arquivos para a rotina de     º±±
±±º          ³venda assistida                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1 := Lj7GrvOrc( ExpA2, ExpA3 [, ExpA4, ExpL1, ExpL2,    º±±
±±º          ³                    ExpC1 ] )                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA2 - Array com as informacoes do SL1 no formato          º±±
±±º          ³        [1] - Nome do campo                                 º±±
±±º          ³        [2] - Valor a ser gravado                           º±±
±±º          ³                                                            º±±
±±º          ³ExpA3 - Array com as informacoes do SL2 no formato          º±±
±±º          ³        [1] - Nome do campo                                 º±±
±±º          ³        [2] - Valor a ser gravado                           º±±
±±º          ³                                                            º±±
±±º          ³ExpA4 - Array com as informacoes do SL4 no formato          º±±
±±º          ³        [1] - Nome do campo                                 º±±
±±º          ³        [2] - Valor a ser gravado                           º±±
±±º          ³                                                            º±±
±±º          ³ExpL1 - Variavel que indica se a rotina ira ter tratamento  º±±
±±º          ³        de tela, isto e, se nao sera uma rotina automatica  º±±
±±º          ³        .T. - Mostra as mesnagens na tela                   º±±
±±º          ³        .F. - Nao mostra mensagens na tela                  º±±
±±º          ³                                                            º±±
±±º          ³ExpL2 - Indica se eh para gerar um numero de orcamento ou   º±±
±±º          ³        nao. (valor DEFAULT .F.). Se esse parametro for .F. º±±
±±º          ³        o campo L1_NUM devera ser informado                 º±±
±±º          ³                                                            º±±
±±º          ³ExpC1 - Codigo da filial onde sera gravado o orcamento. Se  º±±
±±º          ³        nao for informado sera grava na filial local        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpA1 - Array contendo:                                     º±±
±±º          ³        [1] - T / F. Indica se fez ou nao a gravacao        º±±
±±º          ³        [2] - Numero do orcamento gerado                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7GrvOrc( aSL1		, aSL2		,	aSL4,	lTela,;
					lGeraNumOrc	, cFilOrc	, 	lJob )

Local aRet 			:= { .F., Space(TamSx3("L1_NUM")[1]) }		// Array com retorno da funcao, se gerou o SL e num do orcamento
Local nX			:= 0										// Variavel auxiliar do for
Local nPos 			:= 0										// Posicao dos campos no array aSL
Local nCont 		:= 0										// Contador dos itens do SL4
Local cNumOrc		:= Space(TamSX3("L1_NUM")[1])				// Numero do orcamento L1_NUM
Local cFilAux		:= ""										// Grava a filial anterior, utiliza como auxiliar
Local lOperacao		:= .T.										// Variavel que indicara se eh uma inclusao ou exclusao de um orcamento
Local lContinua		:= .T.										// Valida se continua a gravacao do SL
Local lRet 			:= .F.										// Variavel logica de retorno da funcao utilizada no array aRet
Local lAlteraFil 	:= (cFilOrc<>Nil)							// VerIfica se tem filial dIferente para gravacao o orcamento
Local nTent 		:= 0										// Tentativas para gravacao do SL1 com a numeracao do orcamento
Local cMay			:= ""										// Conteudo da filial e orcamento para nao haver duplicacao
Local nSaveSx8 		:= GetSx8Len()								// Numeracao do SX8
Local nRestDiv      := 0										// Calcula dIferenca do resto da divisao
Local lVendaPerdida	:= SuperGetMV ("MV_LJMVPE",,.F.)			// Habilita gravacao de movimento de venda perdida
Local oMoviVp 	   												// Objeto do movimento de venda perdida

DEFAULT aSL4 		:= {}										// Array do SL4
DEFAULT lTela		:= .T.										// Valida se existe tela na transacao
DEFAULT lGeraNumOrc	:= .F.										// VerIfica se eh para gerar numero do orcamento
DEFAULT cFilOrc		:= xFilial("SL1")							// Filial do orcamento
DEFAULT lJob		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for informada a filial para gravacao do orcamento troca o ³
//³ valor de cFilAnt para que os semaforos possam pegar as       ³
//³ informacoes da filial correta                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAlteraFil
	cFilAux := cFilAnt
	cFilAnt := cFilOrc
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acerta o campo filial dos arrays                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos 	:= aScan( aSL1, {|x| Alltrim( Upper( x[1] ) ) == "L1_FILIAL" } )

If nPos == 0
	aAdd( aSL1, { "L1_FILIAL", cFilOrc } )
Else
	aSL1[nPos][2] := cFilOrc
EndIf

For nX := 1 to Len( aSL2 )
	nPos 	:= aScan( aSL2[nX], {|x| Alltrim( Upper( x[1] ) ) == "L2_FILIAL" } )
	If nPos == 0
		aAdd( aSL2[nX], { "L2_FILIAL", cFilOrc } )
	Else
		aSL2[nX][nPos][2] := cFilOrc
	EndIf
Next nX

For nX := 1 to Len( aSL4 )
	nPos 	:= aScan( aSL4[nX], {|x| Alltrim( Upper( x[1] ) ) == "L4_FILIAL" } )
	If nPos == 0
		aAdd( aSL4[nX], { "L4_FILIAL", cFilOrc } )
	Else
		aSL4[nX][nPos][2] := cFilOrc
	EndIf
	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checar se eh para gerar um numero de orcamento               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGeraNumOrc

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CriaVar do L1_NUM ira chamar a GetSxeNum()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !LJTemGeraNOrc()
    	cNumOrc := CriaVar( "L1_NUM" )
    Else
    	cNumOrc := GetSxENum("SL1","L1_NUM")
    EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o SXE e o SXF estejam corrompidos o numero do orcamento estava se repetindo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMay := Alltrim( xFilial( "SL1" ) ) + cNumOrc
	FreeUsedCode()
	SL1->( DbSetOrder( 1 ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se dois orcamentos iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTent := 0
	While SL1->( DbSeek( xFilial( "SL1" ) + cNumOrc ) ) .OR. !MayIUseCode( cMay )
		If ++nTent > 20
			MsgStop(STR0006) //"Impossivel gerar número sequencial de orçamento correto. Informe ao administrador do sistema."
			Return aRet
		EndIf
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSx8()
		End
		If !LJTemGeraNOrc()
			cNumOrc := CriaVar( "L1_NUM" )
		Else
			cNumOrc := GetSxENum("SL1","L1_NUM")
		EndIf
		FreeUsedCode()
		cMay := Alltrim( xFilial( "SL1" ) ) + cNumOrc
	End
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta o array aSL1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos 	:= aScan( aSL1, {|x| Alltrim( Upper( x[1] ) ) == "L1_NUM" } )
	If nPos == 0
		aAdd( aSL1, { "L1_NUM", cNumOrc } )
	Else
		aSL1[nPos][2] := cNumOrc
	EndIf

	If lJob
		nPos 	:= aScan( aSL1, {|x| Alltrim( Upper( x[1] ) ) == "L1_RESERVA" } )
		If nPos == 0
			aAdd( aSL1, { "L1_RESERVA", "S" } )
		Else
			aSL1[nPos][2] := "S"
		EndIf

		nPos 	:= aScan( aSL1, {|x| Alltrim( Upper( x[1] ) ) == "L1_SERPED" } )
		If nPos == 0
			aAdd( aSL1, { "L1_SERPED", "" } )
		Else
			aSL1[nPos][2] := ""
		EndIf
		nPos 	:= aScan( aSL1, {|x| Alltrim( Upper( x[1] ) ) == "L1_SITUA" } )
		If nPos == 0
			aAdd( aSL1, { "L1_SITUA", "" } )
		Else
			aSL1[nPos][2] := ""
		EndIf		
		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta o array aSL2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len( aSL2 )
		nPos 	:= aScan( aSL2[nX], {|x| Alltrim( Upper( x[1] ) ) == "L2_NUM" } )
		If nPos == 0
			aAdd( aSL2[nX], { "L2_NUM", cNumOrc } )
		Else
			aSL2[nX][nPos][2] := cNumOrc
		EndIf
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta o array aSL4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nX := 1 to Len( aSL4 )
		nPos 	:= aScan( aSL4[nX], {|x| Alltrim( Upper( x[1] ) ) == "L4_NUM" } )
		If nPos == 0
			aAdd( aSL4[nX], { "L4_NUM", cNumOrc } )
		Else
			aSL4[nX][nPos][2] := cNumOrc
		EndIf	
	Next nX
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica se o numero informado jah existe na base            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cNumOrc )
	nPos 	:= aScan( aSL1, {|x| Alltrim( Upper( x[1] ) ) == "L1_NUM" } )

	If nPos > 0 .AND. !Empty( aSL1[nPos][2] )
		cNumOrc	:= aSL1[nPos][2]
	EndIf
EndIf

DbSelectArea( "SL1" )
DbSetOrder( 1 )

If DbSeek( xFilial( "SL1" ) + cNumOrc )

	If Empty( SL1->L1_DOC )
		lOperacao := .F.
	Else
		If lTela
			Aviso( STR0007, STR0008 + cNumOrc + STR0009, {"Ok"} ) //"Atenção"###"O orçamento informado ("###") já está vinculado a um documento fiscal."
		Else
			Conout( STR0008 + cNumOrc + STR0009, {STR0005} ) //"O orçamento informado ("###") já está vinculado a um documento fiscal."###"Ok"
		EndIf
		lContinua := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se foi pedido para gerar o numero de orcamento. Tenta ateh encontrar um numero valido.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGeraNumOrc
			While SL1->( DbSeek( xFilial( "SL1" ) + cNumOrc ) ) .AND. !Empty( SL1->L1_DOC )
				While ( GetSX8Len() > nSaveSx8 )
					ConfirmSx8()
				End
				If !LJTemGeraNOrc()
					cNumOrc := CriaVar( "L1_NUM" )
				Else
					cNumOrc := GetSxENum("SL1","L1_NUM")
				EndIf
			End
			lContinua := .T.
		EndIf
		
	EndIf
Else
	lOperacao := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do 'pacote'³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a gravacao do SL1                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL1")
	Lj7GeraSL( "SL1", aSL1, lOperacao, If(lAlteraFil,.T.,.F.) )
	If lOperacao
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSx8()
		End
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a gravacao do SL2                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "SL2" )
	DbSetOrder( 1 )
	If DbSeek( xFilial( "SL2" ) + SL1->L1_NUM )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for alteracao deleta o SL2 antes de fazer a gravacao      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !Eof() .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM
			Begin Transaction 
		
			//Exclui a mensagem no SYP caso exista - Mensagem da Lista de Presentes
			If SL2->(FieldPos("L2_MSMLPRE")) > 0 .AND. !Empty(SL2->L2_MSMLPRE)
				MSMM(SL2->L2_MSMLPRE,,,,2,,,"SL2","L2_MSMLPRE")
			EndIf
		
			//Exclui a mensagem no SYP caso exista - Remetente da Lista de Presentes
			If SL2->(FieldPos("L2_REMLPRE")) > 0 .AND. !Empty(SL2->L2_REMLPRE)
				MSMM(SL2->L2_REMLPRE,,,,2,,,"SL2","L2_REMLPRE")
			EndIf
			RecLock("SL2",.F.)
			DbDelete()
			MsUnlock()
			
			End Transaction
			DbSkip()          
		End
	EndIf
	         
	For nX := 1 to Len( aSL2 )
		Lj7GeraSL( "SL2", aSL2[nX], .T. )
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a gravacao do SL4                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCont := 1
	DbSelectArea( "SL4" )
	DbSetOrder( 1 )
	DbSeek( xFilial( "SL4" ) + SL1->L1_NUM )

	While !Eof() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial( "SL4" ) + SL1->L1_NUM  .AND. Empty( SL4->L4_ORIGEM )
		If nCont <= Len( aSL4 )
	    	Lj7GeraSL( "SL4", aSL4[nCont] )
	 	Else       
			Begin Transaction 
			
	 		RecLock("SL4",.F.)
	 		DbDelete()
	 		MsUnlock()
	 		
	 		End Transaction 
	 	EndIf
    	SL4->( DbSkip() )
		nCont ++
	End

	For nX := nCont to Len( aSL4 )
		Lj7GeraSL( "SL4", aSL4[nX], .T. )
	Next nX
	
    lRet := .T.
    cNumOrc := aSL1[aScan(aSL1,{|x|x[1]=="L1_NUM"})][2]
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava movimento de venda perdida durante a gravacao do orcamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If !lMVLJPDVPA .AND. lR5 .AND. lVendaPerdida .AND. FindFunction("LA701GetVp")    				
		oMoviVp 	:= LA701GetVp() //OBTER OBJETO DE MOVIMENTO DE VENDA PERDIDA, ATIVO NO LOJA701
		If oMoviVp	!= NIL
			LA701GrvVp (oMoviVp,aSL1[aScan(aSL1,{|x|x[1]=="L1_NUMORC"})][2])                          
		EndIf		
	EndIf    
Else

	cNumOrc := Space( TamSX3( "L1_NUM" )[1] )
	If lGeraNumOrc
		RoolBackSx8()
	EndIf

EndIf

aRet := { lRet, cNumOrc }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Volta o valor original da cFilAnt se necessario              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAlteraFil
	cFilAnt := cFilAux
EndIf


Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7PrepOrcºAutor  ³Vendas Clientes     º Data ³  18/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Prepara os dados para a gravacao do orcamento               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpL1 := Lj7PrepOrc()                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL1 - .T. se a gravacao foi concluida com exito           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PrepOrc( nOpc     ,nTipo     , nHandle	, lReserva	,;
					 lAtuData ,lDefPagto , cNomeCli	, cCGCCli	,;
					 lNfManual,cEspDoc)
Local aArea			:= GetArea()				// Guarda a area atual
Local aSL1			:= {}						// Array com os campos do SL1
Local aSL2			:= {}						// Array com os campos do SL2
Local aSL4			:= {}						// Array com os campos do SL4
Local aAux 			:= {}						// Array auxiliar
Local aCamposU		:= {}						// Array com os campos de usuario (custom.)
Local aFormas       := {}             			// Array das formas de pagto
Local aRetCrd       := {}						// Array de retorno com informacoes de credito do cliente(SIGACRD) 
Local aCposTroco	:= {}						// Array com os campos de troco controlados pelo sistema

Local nTotalDIfForm := 0						// Total de dIferencas
Local nPosRet       := 0						// Posicao retornada
Local nX	 		:= 0						// Variav. auxiliar em For...Next
Local nY	 		:= 0						// Variav. auxiliar em For...Next
Local nPos 			:= 0						// Posicao dentro de um array
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]		// Posicao do Codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI"})][2]			// Posicao da Descricao do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]			// Posicao da Quantidade
Local nPosVrUnit	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VRUNIT"})][2]			// Posicao do Valor unitario do item
Local nPosVlrItem   := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]		// Posicao do Valor Total do Item
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESC"})][2]			// Posicao do percentual de desconto
Local nPosValDesc	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VALDESC"})][2]		// Posicao do valor de desconto
Local nPosEntrega   := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ENTREGA"})][2]		// Posicao da Entrega
Local nPosProvEnt	:= Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PROVENT"})					// Posicao da provincia de entrega
Local nPosMostruario:= 0																			// FLAG se eh mostruario/Saldao/Normal
Local nPosObsMostrua:= 0																			// Observacoes do mostruario/Saldao
Local nPosSerie		:= 0																			// Posicao da Quantidade		
Local nPosGarant	:= 0																			// Posicao garantia
Local nPosVend		:= 0																			// Posicao do vendedor
Local nDtEntr		:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_FDTENTR"})
Local nDtMont		:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_FDTMONT"})
Local nPContato 	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_CODCONT"})
Local nPosLista		:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_CODLPRE"})					//Posicao do codigo da lista de presente
Local nPosItLista	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITLPRE" })					//posicao do item da lista de presente
Local nPosMsgLPre	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_MSGLPRE"})					//Mensagem do Comprador
Local nPosRevLPre	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_REVLPRE"})					//Mensagem do Remetente
Local nPosMsmLPre	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_MSMLPRE"})					//Codigo da mensagem do Comprador
Local nPosRemLPre	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_REMLPRE"})					//Codigo da mensagem do Remetente
Local nPosDtEntr	:= 0					   														// Posicao da Data de Entrega
Local nPosDtMont	:= 0					   														// Posicao da Data de Montagem
Local nPosContato	:= 0																			// Posicao da Contato do Cliente
Local nPosDtTes		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_TES"})						// Posicao do Codigo do TES
Local nPosDtCF		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_CF" })						// Posicao do Codigo do CF 
Local nPosDtTabela	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_TABELA" })					// Posicao da Tabela de precos
Local nPosDtDProp	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_DESCPRO" })				// Posicao do Desconto proporcional
Local nPosDtPrcTab  := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_PRCTAB" })					// Posicao do Preco de Tabela
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA" })				// Posicao do codigo da reserva
Local nPosDtLojaRes	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOJARES"	})				// Posicao do codigo da reserva
Local nPosNumSerie	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_NSERIE"	})				// Posicao do codigo do serial
Local nPosLoteCTL 	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOTECTL"	})				// Posicao do codigo do Sub Lote
Local nPosLote   	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_NLOTE"	})				// Posicao do codigo numero do Lote
Local nPosLocaliz	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCALIZ" })				// Posicao do codigo da localizacao
Local nPosDtValid	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_DTVALID"})				// Posicao da validade do lote
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})					// Posicao do local (armazem)
Local nPosValePre	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALEPRE"})				// Posicao do codigo do Vale Presente
Local nPosCodReg	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CODREG"})  				// Posicao do campo do codigo da Regra de desconto              
Local nPosVlDesR	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VLDESRE"})				// Posicao do campo do valor consedido pela regra de desconto   
Local nPosTurno		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TURNO"})			     	// Posicao do codigo do Vale Presente
Local nPosStTrib	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_SITTRIB"})			     	// Posicao do codigo do Situacao Tributaria
Local nPosEnvelo    := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_ENVELO"})			     	// Posicao do codigo do Envelope
Local nPosKit       := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_KIT"})			     	// Posicao do campo que indica se o item eh kit
Local nPosBrinde    := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_BRINDE"})			     	// Posicao do codigo do "Prod. Brinde
Local nPosCliEnv    := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CLIENV"})			     	// Posicao do codigo do Cliente do Envelope
Local nPosLojEnv   	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOJENV"})			     	// Posicao do codigo da Loja do Envelopre
Local nPosPa2Item   := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PA2ITEM"})			    // Posicao do codigo do Item do Envelope
Local nDinheiro		:= 0								// Valor em dinheiro
Local nCheque 		:= 0								// Valor em cheque
Local nCartao 		:= 0								// Valor em Cartao de Credito
Local nVlrDebi 		:= 0								// Valor em Cartao de Debito
Local nConveni		:= 0								// Valor em Convenio
Local nVales 		:= 0								// Valor em Vales
Local nFinanc		:= 0								// Valor em Financiamento
Local nOutros 		:= 0								// Valor pago de outras formas
Local nVlrEntrada 	:= 0								// Valor de Entrada
Local nVlrFSD		:= 0								// Valor do frete + seguro + despesas
Local nVlrTroco		:= Lj7T_Troco(2)					// Valor do troco
Local nPercProp		:= 0								// Percentual ref. a proporcao do valor do item no total da venda
Local nVlrItens		:= 0								// Valor total dos itens
Local nMoedaParc    := 1								// Moeda corrente
Local nRestDiv      := 0                        		// Resto da divisao
Local nVlrTrcAux    := 0                              	// Troco convertido para moeda da parcela
Local nItensRT      := 0								// Valor de rateio de ISS
Local nPRT          := 0								// Preco rateado
Local nDescAcres    := 0								// Desconto financeiro
Local nRet          := 0								// retorna status 
Local nVlrParc      := 0                           		// Valor da parcela calculado quando troco desabilitado
Local nTrocoEnt     := 0                          		// Valor que deve ser subtraido da entrada, caso o troco nao esteja habilitado
Local nVlrDescFin	:= 0 								// Valor referente ao desconto financeiro
Local nVlrAcreFin	:= 0 								// Valor referente ao acrescimo financeiro
Local nPerDescFin	:= 0 								// Valor referente ao desconto financeiro
Local nPerAcrsFin	:= 0 								// Valor referente ao acrescimo financeiro
Local nTotAux		:= 0								// Total do nTotPremio
Local nPrcTab											// Valor do Preco de Tabela do Item do SL2
Local nDIf          := 0                                // DIferenca entre o valor da venda e de parcelas
Local nTamOrc		:= 0								// Tamanho do campo de orcamento (LQ_NUMORC)

Local cNumOrc		:= Space(TamSx3("L1_NUM")[1])			// Nr. do orcamento
Local cItem			:= StrZero(0,TamSx3("L2_ITEM")[1],0)	// Item
Local cCampo		:= ""									// Guarda o campo do SLQ
Local cCondPgto     := ""									// Condicao de pagto
Local cMV_FormCRD   := SuperGetMV("MV_FORMCRD",,"CH/FI") 	// Formas de pagamento para as quais deve avaliar credito - SIGACRD
Local cMV_CLIPAD    := SuperGetMV("MV_CLIPAD")           	// Cliente padrao
Local cMV_LOJAPAD   := SuperGetMV("MV_LOJAPAD")          	// Loja do cliente padrao
Local cMV_CRDAVAL   := SuperGetMV("MV_CRDAVAL",,"13|22|43")	// Parametro que define os modulos e processos que tem analise de credito
Local cMsg          :="" 									// Mensagem a exibir
Local cRetorno      :=Space(10)								// string de retorno da DLL
Local cTabCnVda 	:= ""									// Tabela de preco padrao
Local cTpComiss		:= SuperGetMv("MV_LJTPCOM",,"1")		// Tipo de calculo de comissao utilizado (1-Para toda a venda (padrao),2-Por item)
Local cVend			:= ""									// Vendedor gravado no item

Local dDataOrc		:= Ctod(Space(8))						// Data do orcamento
Local dDataVal		:= Ctod(Space(8))						// Data de validade do orcam.

Local lLog1       	:= SubStr(LJGetProfile("LOGERRO"),1,1) == "S" 		// Tem Log de Erro
Local lLog4         := SubStr(LJGetProfile("LOGERRO"),4,1) == "S" 		// Log de Recuperacao, grava as parcelas
Local lVAssConc		:= LjVassConc()									//Indica se o cliente utiliza a Vda Assistida Concomitante
Local lCondNeg     	:= ( Trim( SL1->L1_CONDPG ) == "CN" )				// VerIfica se eh condicao negociada
Local lRet          := .F. 												// Retorno da funcao
Local lTemParcFI    := .F.												// Controla se tem alguma parcela financiada para avaliacao de credito
Local lHabTroco     := SL1->( FieldPos( "L1_TROCO1" ) ) > 0 .AND. SuperGetMV( "MV_LJTROCO", ,.F. )   //Determina que o controle de troco esta habilitado
Local lForcada		:= .F.											// Indica se a venda foi off-line ou on-line quando integra com SIGACRD
Local lTemFinanc    := .F.											// Determina se tem alguma parcela financiada para chamar a tela 
												   					// de Adm. Financeira na gravacao do orcamento quando SIGACRD integrado
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.) 				// Utiliza Fidelizacao de cliente ??
Local nMoedExist    := MoedFin()									// Recebe a Quantidade de moedas cadastradas
Local nTPCompNCC    := SuperGetMV("MV_LJCPNCC",,1)													//Tratamento para compensacao de NCC 1-Compensacao atual 2 - Nova Compensacao
Local lTemGeraNOrc	:= .F.																			//Se tem funcao diferenciada para geracao de numero de orcamento
Local lObrigatorio	:= .F.																			//Se os campos obrigatórios da tela estão preenchidos
Local lLj7052		:= FindFunction("U_LJ7052")														// VerIfica se existe o Ponto de Entrada
Local cFormVale		:= IIf(SuperGetMV("MV_LJVALEP",,.F.),"VA|VP","VA")								// Utiliza Vale Presente
Local lDelete       := .F.
Local lImpCupFis    := !LjNFFimVd()                                                                 // Indica que eh referente ao cupom fiscal
Local nMVDtlimit    := SuperGetMV("MV_DTLIMIT")                                                     // Variavel auxiliar para receber o conteudo do parametro MV_DTLIMIT
Local cBasImpCam	:= ""																			// contem a descrição dos campos para base de impostos
Local cValImpCam	:= ""																			// contem a descrição dos campos para valor de impostos
Local lR5           := GetRpoRelease("R5")    					                                    // Indica se o release e 11.5
Local nPosSolCom    := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_SOLCOM"})			        // Posicao do numero da solicitacao de compra gerado para reserva sem estoque
Local nPosVldProd   := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VLGAPRO"})			  	// Posicao do numero de dias de validade do produto 
Local nCartFid      := 0																			// Valor em Cartao Fidelidade
Local cCampUsr      := ""                                                                           // Campo de usuario 
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )												// Indica qual desconto sera' utilizado 0 - Antigo / 1 - Novo (objeto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Carrtao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosNumcFi	:= 0																		    // Posicao do numero do cartao fidelidade
Local nPosDtsdFi    := 0																		    // Posicao da data de validade do saldo inserido no cartao fidelidade
Local nPosVlrcFi    := 0			    															// Posicao do valor do saldo inserido no cartao fidelidade
Local aRecSaldo  	:= {}																			// Array com os dados da recarga do cartão fidelidade
Local lLjcFid 		:= SuperGetMv("MV_LJCFID",,.F.) .AND. CrdxInt() .AND. lR5						//Indica se a recarga de cartao fidelidade esta ativa
Local lVerEmpres    := Lj950Acres(SM0->M0_CGC)														// Verifica as filiais da trabalharam com acrescimento separado

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11..5 - Localizacoes³
//³Paises: Chile/Colombia-F1CHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLocR5        :=  GetRpoRelease ("R5") .AND. cPaisLoc$"CHI|COL"

DEFAULT lReserva	:= .F.
DEFAULT nHandle		:= -1
DEFAULT lAtuData	:= .T.
DEFAULT lDefPagto   := .F.			// VerIfica se passou pela tela de definição de Pagamentos
DEFAULT cEspDoc		:= .T.

// Cria proteção para campos incluidos no fonte loja701
If lR5
	If Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_NSERIE"}) > 0 
		nPosSerie		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_NSERIE"})][2]		// Posicao da Quantidade		
	EndIf
	
	If Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"}) > 0
		nPosGarant	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_GARANT"})][2]
	EndIf
EndIf

If SLR->(FieldPos("LR_VDMOST")) > 0
	nPosMostruario:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VDMOST"})][2]
EndIf
If SLR->(FieldPos("LR_VDOBS")) > 0
	nPosObsMostrua:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VDOBS"})][2]
EndIf
If SLR->( FieldPos( "LR_FDTENTR" ) ) > 0  	.AND. LjPedVen(.F.)								// VerIfica se esta preparado para pedido de Venda
	nPosDtEntr	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_FDTENTR"})][2]	// Posicao da Data de Entrega
EndIf
If SLR->( FieldPos( "LR_FDTMONT" ) ) > 0  	.AND. LjPedVen(.F.)								// VerIfica se esta preparado para pedido de Venda
	nPosDtMont	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_FDTMONT"})][2]	// Posicao da Data de Entrega
EndIf
If SLR->( FieldPos( "LR_CODCONT" ) ) > 0	.AND. LjPedVen(.F.)								// VerIfica se esta preparado para pedido de Venda
	nPosContato	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_CODCONT"})][2]	// Posicao da Contato do Cliente
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade                                   ³
//³Caso a funcionalidade de recarga de cartao fidelidade estiver ativa³
//³serao acrescentadas as colunas que armazenarao os dados            ³
//³da recarga informados na tela de inclusao de saldo (LOJXFUNH)      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLjcFid
	If SLR->( FieldPos( "LR_NUMCFID" ) ) > 0  													// VerIfica existencia do campo
		nPosNumcFi	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NUMCFID"})			// Posicao do numero do cartao fidelidade
	EndIf
	
		If SLR->( FieldPos( "LR_DTSDFID" ) ) > 0  												// VerIfica existencia do campo
		nPosDtsdFi	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DTSDFID"})			// Posicao da data de validade do saldo inserido no cartao fidelidade
	EndIf

	If SLR->( FieldPos( "LR_VLRCFID" ) ) > 0  													// VerIfica existencia do campo
		nPosVlrcFi	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VLRCFID"})			// Posicao do valor do saldo inserido no cartao fidelidade
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³				    Posicao do Vendedor  				     ³
//³Criado cTpComiss = "3" para controle de comissao por Item ³
//³        e integridade de Vendedores/Usuarios              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpComiss == "2" .OR. cTpComiss == "3"
	nPosVend := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VEND"})][2]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permite alteração de Nome e NIT - BOLIVIA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BOL" .AND. nTipo == 2 .AND. SF3->(FieldPos("F3_NIT")) > 0 .AND. SF3->(FieldPos("F3_RAZSOC")) > 0
	If M->LQ_CLIENTE+M->LQ_LOJA == cMV_CLIPAD+cMV_LOJAPAD
		cNomeCli 	:= ""
		cCGCCli		:= ""
	EndIf
	LjNitCli(@cNomeCli,@cCGCCli,@lNfManual)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela utilizara para o cenario de vendas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCenVenda
	cTabCnVda 	:= LjXETabPre(M->LQ_CLIENTE,M->LQ_LOJA)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica a obrigatoriedade dos campos da enchoice                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("LjTemGeraNOrc")
	lTemGeraNOrc := LjTemGeraNOrc()	
Else
	lTemGeraNOrc := .F.
EndIf

If LjNfPafEcf(SM0->M0_CGC)             
	If cPaisLoc <> "BRA" .OR. !lTemGeraNOrc
		lObrigatorio := lRecebe .OR. Obrigatorio( aGets, aTela )
	Else
		lObrigatorio := .T.
	EndIf  
Else
	If !LJAnalisaLeg(37)[1] .OR. !lTemGeraNOrc
		lObrigatorio := lRecebe .OR. Obrigatorio( aGets, aTela )
	Else
		lObrigatorio := .T.
	EndIf  
EndIf  

If !lRecebe .AND. !lObrigatorio

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'VerIficação de campos obrigatórios - N / N')
	EndIf
	
	Return .F.
EndIf

If nDtEntr > 0
	nPosDtEntr	:= aPosCpo[nDtEntr][2]			// Posicao da Data de Entrega
EndIf

If nDtMont > 0
	nPosDtMont	:= aPosCpo[nDtMont][2]			// Posicao da Data de Entrega
EndIf
If nPContato > 0
	nPosContato	:= aPosCpo[nPContato][2]		// Posicao da Contato do Cliente
EndIf

If nPosProvEnt > 0
	nPosProvEnt	:= aPosCpo[nPosProvEnt][2]		// Posicao da provincia de entrega
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ VerIfica as variaveis do cabecalho do orcamento                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRecebe

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Geração Orçamento - N')
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta os arrays utilizados na gravacao dos impostos...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"
		Lj7PrepGrvImp()
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao considerar os premios quando grava como orcamento                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CrdXint() .AND. lUsafd .AND. nTipo == 1
	
		If Len( aPremio ) > 0                 
			
			nTotAux := nTotPremio
			
			nX := 1
			
			While nTotAux > 0
				
				nDIf := aPgtos[nX][2] - nTotAux
				
				If nDIf > 0
					aPgtos[nX][2] := nDIf
					Exit
				ElseIf nDIf == 0
					aDel(aPgtos,nX) 
					aSize(aPgtos, Len(aPgtos) - 1)
					Exit
				Else
					nTotAux := ABS( nDIf )					
					aDel(aPgtos,nX) 
					aSize(aPgtos, Len(aPgtos) - 1)
				EndIf
			End		                   
			Lj7T_TotPar(2, Lj7T_TotPar(2) - Lj7AtuPremio() )
			Lj7T_Subtotal( 2, Lj7T_Subtotal(2) - Lj7AtuPremio() )
			Lj7T_Total(2, Lj7T_Total(2) - Lj7AtuPremio(.T.))
		EndIf	
	EndIf

	If LjNfPafEcf(SM0->M0_CGC) 
	    If cPaisLoc <> "BRA" .OR. !lTemGeraNOrc
			cNumOrc 	:= M->LQ_NUM
		Else
			If nOpc <> 4
				M->LQ_NUM := GetSxENum("SL1","L1_NUM")
				ConfirmSx8()
			EndIf
		EndIf	
	Else
	    If !LJAnalisaLeg(37)[1] .OR. !lTemGeraNOrc
			cNumOrc 	:= M->LQ_NUM
		Else
			If nOpc <> 4
				M->LQ_NUM := GetSxENum("SL1","L1_NUM")
				ConfirmSx8()
			EndIf
		EndIf	
	EndIf		
	cNumOrc 	:= M->LQ_NUM
	dDataOrc	:= If(lAtuData,dDatabase,M->LQ_EMISSAO)
	dDataVal 	:= M->LQ_DTLIM
	nVlrFSD		:= Lj7CalcFrete()
	cCondPgto   := If(!lLayAway,If(Empty(M->LQ_CONDPG),"CN",M->LQ_CONDPG),"LAY")

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Geração Orçamento - N / ' + cNumOrc + ' / ' + DToC(dDataOrc))
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³***                                       se ecf                se nota fiscal                               ³
	//³***cConfVenda :=  SubStr(cConfVenda,1,7)+If(nCheck==1,"S","N")+If(nCheck==2,"S","N")+SubStr(cConfVenda,10,3) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Analise de credito integrada com SIGACRD                                 ³
    //³No Finaliza Venda, a analise serah feita na rotina de gravacao da venda  ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If CrdxInt() 
       For nX := 1 to Len(aPgtos)
          If AllTrim(aPgtos[nX][3]) $ cMV_FormCRD
             lTemParcFI  := .T.
          EndIf
          If !IsMoney(Alltrim(aPgtos[nX][3])) .AND. AllTrim(aPgtos[nX][3]) <> AllTrim(MVCHEQUE)    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³VerIfica se deve analisar credito para a forma de pagamento e para o processo Orcamento do SIGALOJA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
             If AllTrim(aPgtos[nX][3]) $ cMV_FormCRD .AND. "11" $ cMV_CRDAVAL
                lTemFinanc  := .T.
                Exit   
             EndIf   
          EndIf   
       Next nX
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³Chama a tela para selecionar a Adm. Financeira quando grava orcamento,   ³
       //³tiver ao menos uma parcela em que avalia o credito e SIGACRD integrado   ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
       If lTemFinanc
	      Lj7InfPgtos(nTipo)         
       EndIf       
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³Se for finalizacao de venda, verIfica se ja ha algum contrato pendente.  ³
       //³Se tiver, utiliza este mesmo contrato para o cliente e atualiza os dados ³
       //³Busca os dados do cliente se tiver parcela financiada 					  ³          
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ              
       If nOpc == 4 .AND. lTemParcFI
          If Empty(aCrdCliente[1]+aCrdCliente[2]) .AND. M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD          
             
             Conout("1.LOJA701C - Lj7PrepOrc - Tem Parcela Financiada - " +;
             		" Orcamento: " +  M->LQ_NUM +;
             		" Cliente+LOJA : " + M->LQ_CLIENTE + M->LQ_LOJA + ;
             		"  Chama a funcao CrdInfClie(M->LQ_CLIENTE, M->LQ_LOJA) ")
             		
             aCrdCliente   := AClone(CrdInfClie(M->LQ_CLIENTE, M->LQ_LOJA))
             
          Else      
               	Conout("2.LOJA701C - Lj7PrepOrc - " + ;
               		"  Orcamento: " +  M->LQ_NUM +;
               		"  Cliente+Loja: " + M->LQ_CLIENTE+M->LQ_LOJA + ;
          			"  aCrdCliente[1] e [2] : " +;
          			If(Empty(aCrdCliente[1]), ";", aCrdCliente[1]) + ;
          			If(Empty(aCrdCliente[2]), ";", aCrdCliente[2]) )  
          			
          EndIf   
       Else
       	   Conout("3.LOJA701C - Lj7PrepOrc - " 		+;
               	" Orcamento: " +  M->LQ_NUM 		+;
       			" nOpc = " + Alltrim(Str(nOpc)) 	+;
       			" lTemParcFI = " + If (lTemParcFI, ".T.", ".F.") )      
       EndIf           
              
	   Conout("4.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM     +;
	   			"  Contrato: " + If( Empty(cContrato), " ", cContrato )+;
	   			"  Total: " + Str( Lj7T_Total(2) ) +;
       			"  Chamada da funcao AprovaCrd: Lj7AprovCRD " )      
	  
       aRetCrd   := AClone(Lj7AprovCRD( "1"   ,@cContrato ,Lj7T_Total(2) ,NIL   ,;
                                         NIL   ,"11"       ,.F.           ))
       If Len(aRetCrd) > 1 
          If aRetCrd[5]            //Venda rejeitada
	          Conout("5.LOJA701C - Lj7PrepOrc - " +;
	               " Orcamento: " +  M->LQ_NUM +;
	               " Contrato : " + If( Empty(cContrato), " ", cContrato )  +;		
	      		   " VENDA REJEITADA.. Return(.F.) " )
	         Return (.F.)
	      ElseIf aRetCrd[1] == 2  //Aprovacao off-line                     
	      	 Conout("6.LOJA701C - Lj7PrepOrc - " +;
	      	 	   " Orcamento: " +  M->LQ_NUM +;
	      	       " Contrato : " + If( Empty(cContrato), "", cContrato ) +;		
	      		   " Aprovacao OFF-LINE " )
	         lForcada  := .T.									
	      Else
	      	 Conout("7.LOJA701C - Lj7PrepOrc - " +;
	      	 	   " Orcamento: " +  M->LQ_NUM +;
	      	       " Contrato : " + If( Empty(cContrato), "", cContrato ) )		
	      	   	Conout(" aRetCrd[1] = " + If( Empty(aRetCrd[1]), "", Alltrim(STR(aRetCrd[1])))) 
	      	 	Conout(" aRetCrd[2] = " + If( Empty(aRetCrd[2]), "", Alltrim(STR(aRetCrd[2]))))
	      	 	Conout(" aRetCrd[3] = " + If( Empty(aRetCrd[3]), "", Alltrim(STR(aRetCrd[3]))))
	      	 	Conout(" aRetCrd[4] = " + If( Empty(aRetCrd[4]), "", aRetCrd[4]) )
	      	 	Conout(" aRetCrd[5] = " + If( Empty(aRetCrd[5]), "", If(aRetCrd[5],".T.",".F.")))

	      EndIf    
	   Else
	      Conout("8.LOJA701C - Lj7PrepOrc - "  +;
	      		   " Orcamento: " + M->LQ_NUM  +;
	               " Contrato : " + If( Empty(cContrato), " ", cContrato) +;		
	      		   " Tamanho do array aRetCrd : " + Str(Len(aRetCrd)) )
       EndIf
    Else
    	Conout("9.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM + "  Sem Integracao com o CRD")
    EndIf    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o SA1                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o SA3                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+M->LQ_VEND)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do orcamento                                                    ³
	//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
	//³ A gravacao dos valores dos campos L1_VLRTOT, L1_DESCONT, L1_VLRLIQ,      ³
	//³ L1_VALBRUT, L1_VALMERC serao ajustadas na funcao LJRecTrib durante o     ³
	//³ fechamento da venda                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o array aSL1                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aAdd( aSL1, { "L1_FILIAL", 		xFilial("SL1") } )
	aAdd( aSL1, { "L1_EMISSAO", 	dDataOrc } )
	If lMVLJPDVPA 
		aAdd( aSL1, { "L1_EMISNF", 		dDatabase } )
	EndIf
	aAdd( aSL1, { "L1_NUM",	 		cNumOrc } )
	aAdd( aSL1, { "L1_COMIS",		SA3->A3_COMIS } )
	aAdd( aSL1, { "L1_VEND2",       SA3->A3_SUPER })
	aAdd( aSL1, { "L1_VEND3",       SA3->A3_GEREN })
	aAdd( aSL1, { "L1_CLIENTE",		SA1->A1_COD } )
	aAdd( aSL1, { "L1_LOJA",		SA1->A1_LOJA } )
	aAdd( aSL1, { "L1_TIPOCLI",		SA1->A1_TIPO } )
	aAdd( aSL1, { "L1_DESCNF",		Lj7T_DescP(2) } )
	If nOpc == 3 .AND. nMVDtlimit != 0  
		aAdd( aSL1, { "L1_DTLIM",	M->LQ_EMISSAO + nMVDtlimit } ) // Data limite de validade do orcamento segundo o MV_DTLIMIT	
	Else
		aAdd( aSL1, { "L1_DTLIM",	M->LQ_DTLIM } )                // Data limite de validade do orcamento 	
	EndIf			
	aAdd( aSL1, { "L1_PARCELA",		Len(aPgtos) } )
	aAdd( aSL1, { "L1_CONDPG",		cCondPgto } )
	aAdd( aSL1, { "L1_TIPOJUR",		M->LQ_TIPOJUR } )
	aAdd( aSL1, { "L1_FORMPG",		aPgtos[1][3] } )
	aAdd( aSL1, { "L1_CONFVEN",		"SSSSSSSSNSSS" } )
	aAdd( aSL1, { "L1_HORA",		Time() } )
	aAdd( aSL1, { "L1_TPFRET",		If(Empty(M->LQ_TPFRET),"",If(M->LQ_TPFRET=="1","C","F")) } )
	aAdd( aSL1, { "L1_FRETE", 		M->LQ_FRETE } )
	aAdd( aSL1, { "L1_SEGURO", 		M->LQ_SEGURO } )
	aAdd( aSL1, { "L1_DESPESA", 	M->LQ_DESPESA } )
	aAdd( aSL1, { "L1_IMPRIME",	 	"1N" } )
	aAdd( aSL1, { "L1_TIPODES", 	Str(aDesconto[1],1,0) } )
	aAdd( aSL1, { "L1_ESTACAO", 	cEstacao } )
	aAdd( aSL1, { "L1_FATOR",		M->LQ_FATOR } )
	aAdd( aSL1, { "L1_ADMFIN", 		M->LQ_ADMFIN } )
	If ( LjConcNota() .OR. !lFiscal ) .AND. SL1->(FieldPos("L1_IMPNF")) > 0
		aAdd( aSL1, { "L1_IMPNF", 	LjNFFimVd() } )
	EndIf
	If cPaisLoc <> "BRA"
	   aAdd( aSL1, { "L1_MOEDA", 	nMoedaCor } )	   
	   aAdd( aSL1, { "L1_TXMOEDA", 	nTxMoeda  } )	   	   
		If SL1->( FieldPos( "L1_PROVENT" ) ) > 0 .AND. SLQ->( FieldPos( "LQ_PROVENT" ) ) > 0
			aAdd( aSL1, { "L1_PROVENT", M->LQ_PROVENT } )
		EndIf
	EndIf
	If lCenVenda .AND. SL1->(FieldPos("L1_TABELA")) > 0
		aAdd( aSL1, { "L1_TABELA", 	cTabCnVda } )
	EndIf

	If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJRGMID",,0))) $ "1|2"    
   		aAdd( aSL1, { "L1_MIDIA", M->LQ_MIDIA } )
	EndIf  
	
	If cPaisLoc == "AUS" .AND. SL1->(FieldPos("L1_ARRED")) > 0
		aAdd( aSL1, { "L1_ARRED", LjxRetArr(.T.) } )	
	EndIf
	
	If SL1->(FieldPos("L1_NUMORC")) > 0 .AND. SL1->(FieldPos("L1_TPORC")) > 0 
		If Empty(M->LQ_NUMORC)
			aSequencia := {}
			If LjNfPafEcf(SM0->M0_CGC) 
				If !lMVLJPDVPA
					nTamOrc		:= TamSX3("LQ_NUMORC")[1] 
				    If SuperGetMv("MV_LJPRVEN",,.T.)
				    	LjxDNota(	SuperGetMv("MV_LJSERPRE",,"PRE")	, 1				, .T.	, 1		,;
				    			 	@aSequencia							, Space(nTamOrc), nil	, 1		,;
				    			 	999									, .F.			, ""	, Nil	,;
				    			 	nTamOrc								, .T. )           
				    	aAdd( aSL1, { "L1_TPORC", 	"P" } )	   
				    Else                                                                  
				    	LjxDNota(	SuperGetMv("MV_LJSERDAV",,"DAV")	, 1				, .T.	, 1		,;
				    				@aSequencia							, Space(nTamOrc), nil	, 1		,;
				    				999									, .F.			, ""	, Nil	,;
				    				nTamOrc								, .T. )
				    	aAdd( aSL1, { "L1_TPORC", 	"D" } )	   
				    EndIf
			        If Len(aSequencia) > 0
						M->LQ_NUMORC := aSequencia[1][2]
						aAdd( aSL1, { "L1_NUMORC", 	M->LQ_NUMORC } )
					EndIf
				EndIf
			Else			
			    If SuperGetMv("MV_LJPRVEN",,.T.)
			    	LjxDNota(SuperGetMv("MV_LJSERPRE",,"PRE"), 1, .T., 1, @aSequencia, nil, nil, 1, 999, .F., "", Nil)
			    	aAdd( aSL1, { "L1_TPORC", 	"P" } )	   
			    Else                                                                  
			    	LjxDNota(SuperGetMv("MV_LJSERDAV",,"DAV"), 1, .T., 1, @aSequencia, nil, nil, 1, 999, .F., "", Nil)
			    	aAdd( aSL1, { "L1_TPORC", 	"D" } )	   
			    EndIf
	
		        If Len(aSequencia) > 0
					aAdd( aSL1, { "L1_NUMORC", 	aSequencia[1][2] } )	   	         
				EndIf	
			EndIf
		Else                    
			If SuperGetMv("MV_LJPRVEN",,.T.)		                       
				aAdd( aSL1, { "L1_TPORC", 	"P" } )	   
			Else                                               
				aAdd( aSL1, { "L1_TPORC", 	"D" } )	   
			EndIf				
			aAdd( aSL1, { "L1_NUMORC", 	M->LQ_NUMORC } )	   	                                                                          
			
		EndIf			
    EndIf
  
	lCondNeg := (Trim( cCondPgto ) == "CN")				// VerIfica se eh condicao negociada

	If !lCondNeg
		DbSelectArea( "SE4" )
		DbSetOrder( 1 )
		DbSeek( xFilial( "SE4" ) + cCondPgto )
	
		nPerDescFin   := E4_DESCFIN                                    	//Valor do desconto financeiro
		nPerAcrsFin   := E4_ACRSFIN                                    	//Valor do acrescimo financeiro
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso exista um desconto financeiro (apenas por condicao de pagamento)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPerDescFin > 0
	    If nOpc <> 4
	 		If nMvLjTpDes <> 2
				nVlrDescFin += NoRound( ( ( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) ) * nPerDescFin) / 100, TamSx3("L2_VRUNIT")[2] )  		
			Else	
	          	nVlrDescFin += A410Arred( ( ( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) ) * nPerDescFin) / 100, "D2_DESCON" )
	        EndIf
		Else
			Lj7T_DescV(2,0)
			Lj7T_DescP(2,0)
			
			If nMvLjTpDes <> 2
				nVlrDescFin += NoRound( ( ( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) ) * nPerDescFin) / 100, TamSx3("L2_VRUNIT")[2] )  		
			Else	
	          	nVlrDescFin += A410Arred( ( ( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) ) * nPerDescFin) / 100, "D2_DESCON" )
	        EndIf
	        			
        EndIf
		If lVAssConc
			Lj7T_DescV(2,nVlrDescFin)
			Lj7T_DescP(2,nPerDescFin)
		EndIf
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tira o valor do acrescimo financeiro do total porque nao deve incidir ³
	//³ impostos, pois trata-se de um acrescimo condicional (dado na condicao ³
	//³ de pagamento)                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPerAcrsFin > 0
     	If nMvLjTpDes <> 2
			nVlrAcreFin += NoRound( (MaFisRet(,"NF_TOTAL") * nPerAcrsFin) / 100, TamSx3("L2_VALDESC")[2] )  		
		Else	
          	nVlrAcreFin += A410Arred((MaFisRet(,"NF_TOTAL") * nPerAcrsFin) / 100, "D2_VALACRS")
        EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Localizacoes                      ³
	//³Somar o calculo de juros ao acrescimo financeiro.³
	//³Paises: Chile / Colombia  - F1CHI                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lLocR5 .AND. lCondNeg .AND. M->LQ_JUROS > 0
		nVlrAcreFin += NoRound( (MaFisRet(,"NF_TOTAL") * M->LQ_JUROS) / 100, TamSx3("L2_VALDESC")[2] )  		
	EndIf
	
		
	If MaFisFound("NF") .AND. !(nRotina == 4 .AND. !Empty(SL1->L1_ORCRES))
		
		If cPaisLoc <> "BRA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³L1_DESCONT -> Desconto sobre o Total sem Desc. Fin.                                           ³
			//³L1_VLRTOT  -> Total dos Itens (com Descontos aplicados) + Acresc. Fin. - Desc. Fin. - nVlrFSD ³
			//³L1_VALBRUT -> Total dos Itens (com Descontos aplicados) + Acresc. Fin. - Desc. Fin. - nVlrFSD ³
			//³L1_VLRLIQ  -> Valor das Mercadorias com Descontos e sem Imposto                               ³
			//³L1_VALMERC -> Valor das Mercadorias com Descontos e sem Imposto                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd( aSL1, { "L1_DESCONT"	, Lj7T_DescV(2) } )
			aAdd( aSL1, { "L1_VLRTOT"	, A410Arred( ( MaFisRet(,"NF_TOTAL") + nVlrAcreFin - nVlrDescFin - nVlrFSD ), "L1_VALIMP1",nMoedaCor) } ) 
			aAdd( aSL1, { "L1_VALBRUT"	, A410Arred( ( MaFisRet(,"NF_TOTAL") + nVlrAcreFin - nVlrDescFin - nVlrFSD ), "L1_VALIMP1",nMoedaCor) } ) 
			aAdd( aSL1, { "L1_VLRLIQ"	, MaFisRet(,"NF_TOTAL") } )
			aAdd( aSL1, { "L1_VALMERC"	, MaFisRet(,"NF_TOTAL") } )
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajuste da gravacao dos dados do SL1 para a venda                                       ³
			//³                                                                                        ³
			//³ Exemplo de gravavao dos campos                                                         ³
			//³ Venda de 1 item de R$100,00 com:                                                       ³
			//³                          L1_VLRTOT   L1_DESCONT   L1_VLRLIQ   L1_VALBRUT   L1_VALMERC  ³
			//³ Acresc.financ de 10%        100.00         0.00      110.00      110.00       100.00   ³
			//³ Descon.financ de 10%        100.00        10.00       90.00       90.00       100.00   ³
			//³ Descon.total  de 10%         90.00        10.00       90.00       90.00       100.00   ³
			//³ Descon.item   de 10%         90.00         0.00       90.00       90.00       100.00   ³
			//³	                                                                                       ³
			//³ Obs.1: A gravacao dos campos tem como base a gravacao da Venda Balcao para mantermos   ³
			//³ o legado das customizacoes.                        ³                                   ³
			//³                                                                                        ³
			//³ Obs.2: Nao eh necessario dar um RecLock no SL1, pois esta preso desde o da rotina      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd( aSL1, { "L1_VLRTOT",	( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) ) })
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se trabalhar com o conceito de acrescimo separado, ³
			//³não grava o acrescimo no valor do cupom, pois o    ³
			//³mesmo sera gravado no Contas a receber (SE1)       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")
				aAdd( aSL1, { "L1_VLRLIQ",	( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) + nVlrFSD - nVlrDescFin) } )
		   		aAdd( aSL1, { "L1_VALBRUT",	( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) + nVlrFSD - nVlrDescFin) } )
			Else
		   		aAdd( aSL1, { "L1_VLRLIQ",	( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) + nVlrAcreFin + nVlrFSD - nVlrDescFin) } )
		   		aAdd( aSL1, { "L1_VALBRUT",	( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) + nVlrAcreFin + nVlrFSD - nVlrDescFin) } )
			Endif

			aAdd( aSL1, { "L1_VALMERC",	MaFisRet(,"NF_VALMERC") } )
			aAdd( aSL1, { "L1_DESCONT",		Lj7T_DescV(2) } ) // Desconto sobre o Total

			aAdd( aSL1, { "L1_VALICM",	MaFisRet(,"NF_VALICM" ) } )
			aAdd( aSL1, { "L1_VALIPI",	MaFisRet(,"NF_VALIPI" ) } )
			aAdd( aSL1, { "L1_VALISS",	MaFisRet(,"NF_VALISS" ) } )
		
			If SL1->( FieldPos("L1_VALPIS")) > 0 .AND. ;
		       SL1->( FieldPos("L1_VALCOFI")) > 0 .AND. ;
		       SL1->( FieldPos("L1_VALCSLL")) > 0
	       
				aAdd(aSL1, {"L1_VALPIS" , If( LJPCCRet(1) > 0, LJPCCRet(1), MaFisRet(,'NF_VALPIS') ) })
				aAdd(aSL1, {"L1_VALCOFI", If( LJPCCRet(2) > 0, LJPCCRet(2), MaFisRet(,'NF_VALCOF') ) })
				aAdd(aSL1, {"L1_VALCSLL", If( LJPCCRet(3) > 0, LJPCCRet(3), MaFisRet(,'NF_VALCSL') ) })

		 	EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se existir o campo L1_ABTOPCC (onde é gravado o valor de abatimento de PIS/COFINS/CSLL)³
			//³ grava o valor abatido do total da venda.                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SL1->(FieldPos("L1_ABTOPCC")) > 0
				aAdd(aSL1, { "L1_ABTOPCC", LJPCCRET() })
			EndIf
			aAdd( aSL1, { "L1_BRICMS",	MaFisRet(,"NF_BASESOL" ) } )
			aAdd( aSL1, { "L1_ICMSRET",	MaFisRet(,"NF_VALSOL" ) } )
		EndIf   
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valoriza os campos referentes aos impostos variáveis...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA"                                      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a gravacao do troco em sua respectiva moeda...³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 To nMoedExist
			If ( ( nPos := aScan( aMoedas,{ |x| x[6] == nY } ) )  > 0 )
				AAdd(aSL1,{"L1_TROCO" + Alltrim(Str(nY)), aMoedas[nPos][3]})
			EndIf
		Next nY

		For nY := 1 to Len(aImpsSL1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³tratamento para clientes responsaveis inscritos, porque ³
			//³o calculo dos impostos na ecf sao feitos de maneira     ³
			//³diferente para esses clientes.	                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			nPos := Ascan(aSL1,{|x| Trim(x[1]) == aImpsSL1[nY][2]})
			
            If cPaisLoc == "ARG" .AND. ALLTRIM(SA1->A1_TIPO) == "I"
                If nPos > 0
					aSL1[nPos][2] += A410Arred(aImpsSL1[nY][8],"L1_VALIMP1")   //Valor do imposto
                Else
	               	Aadd(aSL1,{aImpsSL1[nY][2],A410Arred(aImpsSL1[nY][8],"L1_VALIMP1")})   //Valor do imposto
	            EndIf   	
            Else 
                If nPos > 0
 					aSL1[nPos][2] += A410Arred(aImpsSL1[nY][3],"L1_VALIMP1",nMoedaCor)   //Valor do imposto
    	      	Else
	 		      	Aadd(aSL1,{aImpsSL1[nY][2],A410Arred(aImpsSL1[nY][3],"L1_VALIMP1",nMoedaCor)})   //Valor do imposto  
 		      	EndIf	
	      	EndIf 

			nPos := Ascan(aSL1,{|x| Trim(x[1]) == aImpsSL1[nY][4]})
            If nPos > 0
				aSL1[nPos][2] += aImpsSL1[nY][5]   //Base do imposto
            Else
				Aadd(aSL1,{aImpsSL1[nY][4],aImpsSL1[nY][5]})   //Base do imposto
            EndIf
	    	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acerta o valor liquido abatendo o valor dos impostos...³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	  	If aImpsSL1[nY][06] == "1"
				nPos := Ascan(aSL1,{|x| Trim(x[1]) == "L1_VLRLIQ"})				
				If nPos > 0 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  		//³ Subtrai do total o valor do imposto sem arredondamento     ³
			  		//³e depois pega apenas a parte inteira para nao dar dIferenca ³
			 		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aSL1[nPos][2] -= aImpsSL1[nY][8]                                

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³tratamento para clientes responsaveis inscritos, porque ³
					//³o calculo dos impostos na ecf sao feitos de maneira     ³
					//³diferente para esses clientes.	                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		            If cPaisLoc == "ARG" .AND. ALLTRIM(SA1->A1_TIPO) == "I"                  
          				aSL1[nPos][2]:=  A410Arred(aSL1[nPos][2],"L1_VALIMP1")
                    Else                                                                      
						aSL1[nPos][2]:=  NoRound(aSL1[nPos][2],TamSx3("L1_VALIMP1")[2]) 
					EndIf                                                                 	  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³No caso do recuperamento da Venda que foi gravada   ³
					//³como orcamento verIfica os valores (Arredondamento) ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					nDIf := 1 / (10 ^ nDecimais) 
					If ( SL1->L1_VALMERC > 0 ) .AND. ABS((SL1->L1_VALMERC - aSL1[nPos][2])) <= nDIf  
						aSL1[nPos][2] := SL1->L1_VALMERC
					EndIf
		  		EndIf
		  	EndIf                                                
  		Next nI   



		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Implementação continua. VerIfica a existencia dos elementos na Array³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Ascan(aSL1,{|x| Trim(x[1]) == "L1_VALMERC"}) > 0 .AND. Ascan(aSL1,{|x| Trim(x[1]) == "L1_VLRLIQ"}) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acerta o valor da mercadoria com base no valor liquido da venda...³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VALMERC"})][2] := aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VLRLIQ"})][2]
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe os campos de base e valor de impostos	   ³
		//³se nao tem carregado na array aSL1 incluir zerado para nao  ³
		//³ficar sujeira quando e' modificado um orçamento ja gravado  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To 9
			cValImpCam := "L1_VALIMP" + StrZero(nX,1)
			cBasImpCam := "L1_BASIMP" + StrZero(nX,1)
			If SL1->( FieldPos( cValImpCam ) ) > 0 .AND. SL1->( FieldPos( cBasImpCam ) ) > 0
				If Ascan(aSL1,{|x| AllTrim(x[1]) == cValImpCam}) == 0 .AND. Ascan(aSL1,{|x| AllTrim(x[1]) == cBasImpCam}) == 0
					Aadd(aSL1,{cValImpCam,0})   //Valor do imposto
					Aadd(aSL1,{cBasImpCam,0})   //Base de imposto
				EndIf
			EndIf
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria a lista de campos de troco. Essa lista é utilizada para³
		//³bloquear a adição automática desses campos no aSL1          ³
		//³pois eles são adicionados manualmente.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To nMoedExist
			aAdd( aCposTroco, "L1_TROCO" + Alltrim(Str(nX)) )
		Next nX		
	Else

		If nTPCompNCC <> 4 .AND. nNCCUsada > Lj7T_Total(2)
			nVlrTroco := 0
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para o caso do Brasil, existe apenas a gravacao do Troco em 1 moeda³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SL1->( FieldPos( "L1_TROCO1" ) ) > 0 .AND. GetNewPar( "MV_LJTROCO", .F. ) .AND. nVlrTroco >= 0 
			AAdd( aSL1, { "L1_TROCO1", nVlrTroco } )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria a lista de campos de troco. Essa lista é utilizada para³
		//³bloquear a adição automática desses campos no aSL1          ³
		//³pois eles são adicionados manualmente.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aCposTroco, "L1_TROCO1" )
	EndIf
	
	If CrdXInt() 
	   If SL1->(FieldPos("L1_CONTRA")) > 0
	      aAdd( aSL1, { "L1_CONTRA", cContrato })                       
	      
	      Conout("10.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " adiciona CONTRATO no array SL1. " )
	      
	   EndIf   
	   If SL1->(FieldPos("L1_FORCADA")) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controlar se a venda foi off-line (1) ou uma venda on-line (2) - WebService³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  If lForcada
		     aAdd( aSL1, {"L1_FORCADA", Str(FORCADA,1) } )
		     
		     Conout("11.LOJA701C - Lj7PrepOrc - " +;
		     	   " Orcamento: " +  M->LQ_NUM +;
	               " Contrato : " + If (Empty(cContrato), "", cContrato) +;		
	      		   " adiciona L1_FORCADA array SL1. " )
		     
			 If SL1->(FieldPos("L1_CGCCART")) > 0 
			    If Empty(aCrdCliente[1]+aCrdCliente[2]) .AND. M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD          
			         aCrdCliente  := AClone(CrdInfClie(M->LQ_CLIENTE, M->LQ_LOJA)) 
			    EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava no campo L1_CGCCART o Numero do CGC/CPF ou Numero do Cartao do Cliente, o que tiver sido ³
				//³informado.                                                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AADD( aSL1, {"L1_CGCCART", If(!Empty(aCrdCliente[1]), aCrdCliente[1], aCrdCliente[2]) } )
				
				Conout("12.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM +;
			            " Cliente+Loja : " + M->LQ_CLIENTE+M->LQ_LOJA +;
	               		" Contrato :  " + If (Empty(cContrato), "", cContrato) +;		
	               		" L1_CGCCART: " + If(!Empty(aCrdCliente[1]), aCrdCliente[1], aCrdCliente[2])+;
	               		" Preenche aSL1(L1_CGCCART) . " )
				
			 EndIf
		  Else                                           
	    
	          Conout("13.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM +;
		            " Cliente+Loja : " + M->LQ_CLIENTE+M->LQ_LOJA +;
               		" Contrato: " + If (Empty(cContrato), "", cContrato) +;		
      		   		" Preenche aSL1(FORCADA)=NAOFORCADA e  aSL1(CGCCART)= " )
		     
		     aAdd( aSL1, {"L1_FORCADA", Str(NAOFORCADA,1) } )
			 aAdd( aSL1, {"L1_CGCCART", "" } )	   
			 
			 	     
		  EndIf   
	   EndIf
    Else
    	Conout("14.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM + "  Sem Integracao com o CRD")
    EndIf

	aAux := {	"L1_VEND"	, "L1_JUROS"	, "L1_TIPOJUR"	, "L1_TRANSP"	,;
				"L1_ENDCOB"	, "L1_BAIRROC"	, "L1_MUNC"		, "L1_CEPC"		,;
				"L1_ESTC"	, "L1_ENDENT"	, "L1_BAIRROE"	, "L1_MUNE"		,;
				"L1_CEPE"	, "L1_ESTE"		, "L1_VOLUME"	, "L1_ESPECIE"	,;
				"L1_MARCA"	, "L1_NUMERO"	, "L1_PLIQUI"	, "L1_PBRUTO"	,;
				"L1_PLACA"	, "L1_UFPLACA"	, "L1_FRETE"	, "L1_SEGURO"	,;
				"L1_DESPESA" }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta o array aSL1                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aAux)
		cCampo := "M->LQ_"+Trim(Substr(aAux[nX],4,Len(aAux[nX])))
		aAdd( aSL1, { aAux[nX], &(cCampo) } )
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se existem campos de usuario que estao sendo utilizados para    ³
	//³ gravacao do SL1                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(2))
	DbSelectArea("SL1")
	DbSetOrder(1)
	For nX := 1 to FCount()
		cCampo := FieldName(nX)
		If SX3->( DbSeek(PadR(cCampo,10," ")) )
			If	SX3->X3_PROPRI $ "UT" .AND. X3Uso(SX3->X3_USADO)
				If Ascan(aSL1,{|x| AllTrim(x[1]) == AllTrim(cCampo)}) == 0
					If !FieldName(nX) $ "L1_NUMORC|L1_TPORC|L1_PAFMD5"
						cCampo := "M->LQ_"+	Trim(Substr(FieldName(nX),4,Len(FieldName(nX))))
						aAdd( aSL1, { FieldName(nX), &(cCampo) } )
					EndIf
				EndIf									
			EndIf
		EndIf
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se existem campos de usuario que estao sendo utilizados para    ³
	//³ gravacao do SL2                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCamposU := {}
	SX3->(DbSetOrder(2))
	For nX := 1 to len(aHeader)
		If SX3->(DbSeek(aHeader[nX][2]))
			If SX3->X3_PROPRI $ "UT" .AND. X3Uso(SX3->X3_USADO)
				aAdd( aCamposU, SX3->X3_CAMPO )
			EndIf
		EndIf
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Analisa as proporcoes dos itens                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrItens := 0
	aEval( aCols, {|x| If(!x[Len(x)], nVlrItens += x[nPosVlrItem], Nil) } )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rateio de ISS - Inicio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nItensRT := 0
	nPRT     := 0
	
	aEval(aCols, { |x, y| If( ! x[Len(x)], ;
	                           If( Posicione("SF4", 1, xFilial("SF4") + aColsDet[y,nPosDtTes], "SF4->F4_ISS") == "S" .AND. LjAnalisaLeg(8)[1], ;
	                                nPRT += If( Lj7T_DescV(2) > 0, NoRound(( ( x[nPosVlrItem] / nVlrItens ) * 100 ), nDecimais), 0 ), ;
	                                nItensRT ++ ), Nil ) })

	If nPRT > 0 .AND. nItensRT > 0
		nPRT := NoRound(( nPRT / nItensRT ), nDecimais)
	Else
		nPRT := 0
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se ha algum item deletado no aCols.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == 4 .AND. cPaisLoc <> "BRA"
		For nX := 1 To Len(aCols)
			If aCols[nX][Len(aCols[nX])]
				lDelete := .T.   
				Exit
			EndIf		
		Next nX
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rateio de ISS - Final³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o array aSL2                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aCols)
		If !aCols[nX][Len(aCols[nX])]

            If cTpComiss == "1"
				cVend := M->LQ_VEND 
			Else
				cVend := aCols[nX][nPosVend]
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se existe reserva                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aColsDet[nX][nPosDtReserva])
				lReserva := .T.
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona o SB1 , SF4 e SB0                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+ aCols[nX][nPosProd])) 
			
			SF4->(DbSetOrder(1))              
			SF4->(DbSeek(xFilial("SF4")+ aColsDet[nX][nPosDtTes]))
					
			SB0->(DbSetOrder(1))               	
			SB0->(DbSeek(xFilial("SB0")+ aCols[nX][nPosProd]))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa o percentual da proporcao do item ref. ao todo.                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ! ( Posicione("SF4", 1, xFilial("SF4") + aColsDet[nX][nPosDtTes], "SF4->F4_ISS") == "S" .AND. LjAnalisaLeg(8)[1] )
				nPercProp := NoRound(( ( ( aCols[nX][nPosVlrItem] / nVlrItens ) * 100 ) + nPRT ), nDecimais )
			Else
				nPercProp := 0
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua o Calculo do Preco de Tabela que sera gravado no SL2              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(aColsDet[nX][nPosDtPrcTab])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se foi escolhida uma tabela zerada para alteração, grava o valor  ³
				//³ digitado no preco unitario do item.                               ³
				//³ Caso tenha o desconto no item, este deve ser somado para que o    ³
				//³ valor de preco de tabela fique correto							  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPrcTab := aCols[nX][nPosVrUnit] + (aCols[nX][nPosValDesc] / aCols[nX][nPosQuant])
			Else
				If cPaisLoc <> "BRA"
					If lCenVenda 
						LjxeValPre(	@nPrcTab	, aCols[nX][nPosProd], M->LQ_CLIENTE, M->LQ_LOJA,;
									nMoedaCor	)
					Else
						If SB0->(DbSeek(xFilial("SB0") + aCols[nX][nPosProd]))		//COD. PRODUTO
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿           
							//³ Se existir o campo (B0_MOEDA + Tabela utilizada), verIfica se a ³
							//³ moeda da tabela e'a moeda corrente. Se nao for, faz a conversao ³
							//³ e grava o valor na moeda corrente.                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    	    		If SB0->(FieldPos("B0_MOEDA" + aColsDet[nX][nPosDtTabela])) > 0
				            	If  &("SB0->B0_MOEDA" + aColsDet[nX][nPosDtTabela]) <> nMoedaCor
									nPrcTab := 	xMoeda(	aColsDet[nX][nPosDtPrcTab],;
														&("SB0->B0_MOEDA" + aColsDet[nX][nPosDtTabela]),;
														nMoedaCor,;
														dDataBase,;
														nDecimais)
		        		    	Else
									nPrcTab	:= aColsDet[nX][nPosDtPrcTab]
					    		EndIf
				    	  	Else
		        		   		nPrcTab := aColsDet[nX][nPosDtPrcTab]
				            EndIf
						Else
	        		   		nPrcTab := aColsDet[nX][nPosDtPrcTab]
						EndIf
					EndIf
				Else
					nPrcTab := aColsDet[nX][nPosDtPrcTab]
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o array aSL2                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd( aSL2, {} )
		
			cItem := SomaIt( cItem )
			aAdd( aSL2[Len(aSL2)], { "L2_FILIAL"	, xFilial("SL2") } )
			aAdd( aSL2[Len(aSL2)], { "L2_NUM"		, cNumOrc } )
			aAdd( aSL2[Len(aSL2)], { "L2_ITEM"		, cItem } )
			aAdd( aSL2[Len(aSL2)], { "L2_PRODUTO"	, aCols[nX][nPosProd] } )
			aAdd( aSL2[Len(aSL2)], { "L2_DESCRI"	, aCols[nX][nPosDescri] } )
			aAdd( aSL2[Len(aSL2)], { "L2_QUANT"		, aCols[nX][nPosQuant] } )
			aAdd( aSL2[Len(aSL2)], { "L2_VRUNIT"	, If(cPaisLoc <> "BRA" .AND. (aColsDet[nX][nPosDtDProp] <> 0 .OR. aDadosJur[1] <> 0), MaFisRet(nX, "IT_PRCUNI"), aCols[nX][nPosVrUnit]) } )

			//Campos de itens Mostruario/Saldao
			If SL2->(FieldPos("L2_VDMOST")) > 0 .AND. nPosMostruario > 0
				aAdd( aSL2[Len(aSL2)], { "L2_VDMOST"		, aCols[nX][nPosMostruario] } )
			EndIf
			If SL2->(FieldPos("L2_VDOBS")) > 0 .AND. nPosObsMostrua > 0
				aAdd( aSL2[Len(aSL2)], { "L2_VDOBS"			, aCols[nX][nPosObsMostrua] } )
			EndIf

			If cPaisLoc == "BRA"
				aAdd( aSL2[Len(aSL2)], { "L2_VLRITEM"	, aCols[nX][nPosVlrItem]  } )
			Else
				If nOpc <> 4 .AND. aColsDet[nX][nPosDtDProp] <> 0 .OR. aDadosJur[1] <> 0 
					aAdd( aSL2[Len(aSL2)], { "L2_VLRITEM"	, MaFisRet(nX, "IT_VALMERC")  } )  
				Else                                                                           
				    If (lDelete .AND. aColsDet[nX][nPosDtDProp] <> 0) .OR. (Lj7GetDescAnt() <> Lj7T_DescV(2) .AND. Lj7T_DescV(2) > 0) 
					    aAdd( aSL2[Len(aSL2)], { "L2_VLRITEM"	, MaFisRet(nX, "IT_VALMERC")  } )  
					Else    
						aAdd( aSL2[Len(aSL2)], { "L2_VLRITEM"	, aCols[nX][nPosVlrItem]  } )
					EndIf	
				EndIf
			EndIf               

			aAdd( aSL2[Len(aSL2)], { "L2_ENTREGA"	, aCols[nX][nPosEntrega] } )
			If nPosDtEntr > 0
				aAdd( aSL2[Len(aSL2)], { "L2_FDTENTR"	, aCols[nX][nPosDtEntr] } )
			EndIf
			If nPosDtMont > 0
				aAdd( aSL2[Len(aSL2)], { "L2_FDTMONT"	, aCols[nX][nPosDtMont] } )
			EndIf                                                                   			
			If nPosContato > 0
				aAdd( aSL2[Len(aSL2)], { "L2_CODCONT"	, aCols[nX][nPosContato] } )
			EndIf
			If nPosTurno > 0 .AND. LJAnalisaLeg(47)[1]
				aAdd( aSL2[Len(aSL2)], { "L2_TURNO"	, aColsDet[nX][nPosTurno] } )
			EndIf
			If nPosStTrib > 0 .AND. LjVassConc()
				Lj7AjustSt(@aColsDet[nX][nPosStTrib])
				aAdd( aSL2[Len(aSL2)], { "L2_SITTRIB"	, aColsDet[nX][nPosStTrib] } )
			EndIf
			aAdd( aSL2[Len(aSL2)], { "L2_LOCAL"		, aColsDet[nX][nPosDtLocal] } )
			aAdd( aSL2[Len(aSL2)], { "L2_UM"		, SB1->B1_UM } )

	   		If SL2->(FieldPos( "L2_SEGUM" )) > 0 
				aAdd( aSL2[Len(aSL2)], { "L2_SEGUM"		, SB1->B1_SEGUM } )
			EndIf
			
			If SL2->(FieldPos( "L2_DTVALID" ) ) > 0 .AND. nPosDtValid > 0 .AND. !Empty( aColsDet[nX][nPosDtValid] )
				aAdd( aSL2[Len(aSL2)], { "L2_DTVALID"		, aColsDet[nX][nPosDtValid] } )	
			EndIf	
			
			aAdd( aSL2[Len(aSL2)], { "L2_DESC"			, aCols[nX][nPosDesc] } )
			aAdd( aSL2[Len(aSL2)], { "L2_VALDESC"		, aCols[nX][nPosValDesc] } )
			aAdd( aSL2[Len(aSL2)], { "L2_TES"			, aColsDet[nX][nPosDtTes] } )
			aAdd( aSL2[Len(aSL2)], { "L2_CF"			, aColsDet[nX][nPosDtCF] } )
			aAdd( aSL2[Len(aSL2)], { "L2_EMISSAO"		, dDataOrc } )
			aAdd( aSL2[Len(aSL2)], { "L2_GRADE"		, "N" } )
			aAdd( aSL2[Len(aSL2)], { "L2_VEND"		, cVend } )
			aAdd( aSL2[Len(aSL2)], { "L2_TABELA"	, aColsDet[nX][nPosDtTabela] } )
			aAdd( aSL2[Len(aSL2)], { "L2_RESERVA"	, aColsDet[nX][nPosDtReserva] } )
			aAdd( aSL2[Len(aSL2)], { "L2_LOJARES"	, aColsDet[nX][nPosDtLojaRes] } )
			aAdd( aSL2[Len(aSL2)], { "L2_NSERIE"	, aColsDet[nX][nPosNumSerie] } )
			aAdd( aSL2[Len(aSL2)], { "L2_LOTECTL"	, aColsDet[nX][nPosLoteCTL] } )
			aAdd( aSL2[Len(aSL2)], { "L2_NLOTE"		, aColsDet[nX][nPosLote] } )
			aAdd( aSL2[Len(aSL2)], { "L2_LOCALIZ"	, aColsDet[nX][nPosLocaliz] } )
			
			// Cria proteção para campos incluidos no fonte loja701
			If lR5
				If nPosSerie > 0 
					aAdd( aSL2[Len(aSL2)], { "L2_NSERIE"  		, aCols[nX][nPosSerie] } )
				EndIf
				If nPosGarant > 0			
					aAdd( aSL2[Len(aSL2)], { "L2_GARANT"  		, aCols[nX][nPosGarant] } )
	            EndIf
	    	EndIf
			
			If cPaisLoc <> "BRA"
				aAdd( aSL2[Len(aSL2)], { "L2_DESCPRO"	, aColsDet[nX][nPosDtDProp]} )
				If SL2->( FieldPos( "L2_PROVENT" ) ) > 0 .AND. SLR->( FieldPos( "LR_PROVENT" ) ) > 0 .AND. nPosProvEnt > 0
					aAdd( aSL2[Len(aSL2)], { "L2_PROVENT"	, aCols[nX][nPosProvEnt] } )
				EndIf
			EndIf   
			
			If SL2->( FieldPos("L2_ITEMSD1")) > 0
				aAdd( aSL2[Len(aSL2)], { "L2_ITEMSD1", "000000" } )
			EndIf
			aAdd( aSL2[Len(aSL2)], { "L2_PRCTAB"	,	nPrcTab 					} )
			If nPosValePre > 0
				aAdd( aSL2[Len(aSL2)], { "L2_VALEPRE", aColsDet[nX][nPosValePre]} )
			EndIf
			If SL2->( FieldPos("L2_CODREG")) > 0  
				aAdd( aSL2[Len(aSL2)], { "L2_CODREG", aColsDet[nX][nPosCodReg]} )
            EndIf
			If SL2->( FieldPos("L2_VLDESRE")) > 0  
				aAdd( aSL2[Len(aSL2)], { "L2_VLDESRE", aColsDet[nX][nPosVlDesR]} )
			EndIf 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava campos especificos do SIGAPHOTO.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nModulo == 72 
				If nPosEnvelo > 0   
					aAdd( aSL2[Len(aSL2)], {"L2_ENVELO", aColsDet[nX][nPosEnvelo]} )
				EndIf
				
				If nPosKit > 0
					aAdd( aSL2[Len(aSL2)], {"L2_KIT", aColsDet[nX][nPosKit]} )
				EndIf
					
				If nPosBrinde > 0
					aAdd( aSL2[Len(aSL2)], {"L2_BRINDE", aColsDet[nX][nPosBrinde]} )
				EndIf
				
				If nPosCliEnv > 0
					aAdd( aSL2[Len(aSL2)], {"L2_CLIENV", aColsDet[nX][nPosCliEnv]} )
				EndIf
				
				If nPosLojEnv > 0
					aAdd( aSL2[Len(aSL2)], {"L2_LOJENV", aColsDet[nX][nPosLojEnv]} )
				EndIf 
			
				If nPosPa2Item > 0
					aAdd( aSL2[Len(aSL2)], {"L2_PA2ITEM", aColsDet[nX][nPosPa2Item]} )
				EndIf 
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se usa reserva sem estoque. Se usar Grava numero da solicitacao de compra  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
			If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3"  
				If nPosSolCom > 0   
					aAdd( aSL2[Len(aSL2)], {"L2_SOLCOM", aColsDet[nX][nPosSolCom]} )
				EndIf 
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿  
			//³ Grava Qtde dias da validade da garantia do produto   ³   
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			If lR5 .AND. nPosVldProd > 0
				aAdd( aSL2[Len(aSL2)], {"L2_VLGAPRO", aColsDet[nX][nPosVldProd]} )
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Cartao fidelidade				³
			//³Gravacao dos campos especificos para recarga	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If lLjcFid .AND. LaFunhProd(aCols[nX][nPosProd])  			
				If nPosNumcFi > 0
					aAdd( aSL2[Len(aSL2)], {"L2_NUMCFID", aColsDet[nX][nPosNumcFi]} )
				EndIf
				If nPosDtsdFi > 0
					aAdd( aSL2[Len(aSL2)], {"L2_DTSDFID", aColsDet[nX][nPosDtsdFi]} )
				EndIf            
				If nPosVlrcFi > 0
					aAdd( aSL2[Len(aSL2)], {"L2_VLRCFID", aColsDet[nX][nPosVlrcFi]} )						
				EndIf				                                                    
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recarga do cartao fidelidade processada: ³				
				//³B - Via processo batch (LJGRVBATCH)      ³
				//³W - Via WebService(LJCCARFID) 		    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
				If  (nModulo == 23) .OR. (nModulo ==12 .AND. lMvLjPdvPa)										
					If Ca280CkWs ()                                          
						//Via WebService(LJCCARFID)
						aAdd( aSL2[Len(aSL2)], {"L2_PROCFID", "W"} )	
					Else
						//Via processo batch (LJGRVBATCH)
						aAdd( aSL2[Len(aSL2)], {"L2_PROCFID", "B"} )	
					EndIf						
				ElseIf nModulo ==12 .AND. !lMvLjPdvPa 
					//Via processo batch (LJGRVBATCH)
					aAdd( aSL2[Len(aSL2)], {"L2_PROCFID", "B"} )	
				EndIf							
				
		  	EndIf
		  	
			If nPosLista > 0
				aAdd( aSL2[Len(aSL2)], {"L2_CODLPRE", aCols[nX][nPosLista]} )
			EndIf

			If nPosItLista > 0
				aAdd( aSL2[Len(aSL2)], {"L2_ITLPRE", aCols[nX][nPosItLista]} )
			EndIf
			
			If nPosMsgLPre > 0
				aAdd( aSL2[Len(aSL2)], {"L2_MSGLPRE", aCols[nX][nPosMsgLPre]} )
			EndIf
			
			If nPosRevLPre > 0
				aAdd( aSL2[Len(aSL2)], {"L2_REVLPRE", aCols[nX][nPosRevLPre]} )
			EndIf
			
			If nPosMsmLPre > 0
				aAdd( aSL2[Len(aSL2)], {"L2_MSMLPRE", aCols[nX][nPosMsmLPre]} )
			EndIf
			
			If nPosRemLPre > 0
				aAdd( aSL2[Len(aSL2)], {"L2_REMLPRE", aCols[nX][nPosRemLPre]} )
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ VerIfica a gravacao dos impostos no SL2                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If MaFisFound("IT",nX) .AND. !(nRotina == 4 .AND. !Empty(SL1->L1_ORCRES))

				If cPaisLoc == "BRA"

					aAdd( aSL2[Len(aSL2)], { "L2_VALIPI",	MaFisRet(nX,"IT_VALIPI") } )
					aAdd( aSL2[Len(aSL2)], { "L2_VALICM",	MaFisRet(nX,"IT_VALICM") } )
					aAdd( aSL2[Len(aSL2)], { "L2_VALISS",	MaFisRet(nX,"IT_VALISS") } )
					
					If cPaisLoc == "BRA" .AND. SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100 .AND. SB0->B0_ALIQRED > 0 .AND. lImpCupFis .AND. SuperGetMV("MV_MAPARES") == "N"  
	   					aAdd( aSL2[Len(aSL2)], { "L2_BASEICM",	MaFisRet(nX, "IT_TOTAL") } )
					Else
	   					aAdd( aSL2[Len(aSL2)], { "L2_BASEICM",	MaFisRet(nX,"IT_BASEICM") } )
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso exista os campos no Itens do orcamento, gravo seus respectivos valores³
					//³ref. a PIS/COFINS de Retencao ou Apuracao                                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Regra para o cAlculo do PIS/COFINS/CSLL                                            ³
					//³=======================================                                            ³
					//³O calculo podera ser realizado de duas formas:                                     ³
					//³                                                                                   ³
					//³1) Por Apuracao: Neste caso e` rodado no faturamento um programa                   ³
					//³para fazer a apuracao dos impostos: L2_VALPS2,  L2_VALCF2 etc, onde                ³
					//³Na venda o sistema verIfica se a TES calcula PIS/COFINS/CSLL e alimenta            ³
					//³os campos referente a estes impostos na tabela SL2.                                ³
					//³                                                                                   ³
					//³2) Por Retencao: Neste caso o calculo e` realizado na emissão da nota;             ³
					//³Regra para retenção:                                                               ³
					//³====================                                                               ³
					//³Criar uma natureza que calcule PIS/COFINS/CSLL;         							  ³
					//³Amarrar esta natureza no cadastro do cliente;                                      ³
					//³Preencher um ou todos os Campos:A1_RECPIS, A1_RECCOF e A1_RECCSLL com o valor "SIM"³
					//³                                                                                   ³ 
					//³Importante: Para Retencao, somente sera calculado os impostos se o produto tambem  ³
					//³ Tiver retencao de PIS/COFINS/CSLL.                                                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calculo do PIS/COFINS/CSLL por Retencao                                          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ										
					If SL2->(FieldPos("L2_VALPIS")) >0 	.AND. SL2->(FieldPos("L2_VALCOFI"))>0 .AND.	;
					   SL2->(FieldPos("L2_VALCSLL"))>0 .AND. SL2->(FieldPos("L2_VALPS2")) >0 .AND.	;
					   SL2->(FieldPos("L2_BASEPS2"))>0	.AND. SL2->(FieldPos("L2_ALIQPS2"))>0 .AND.	;
					   SL2->(FieldPos("L2_VALCF2")) >0	.AND. SL2->(FieldPos("L2_BASECF2"))>0 .AND.	;
					   SL2->(FieldPos("L2_ALIQCF2"))>0	.AND. ;
					   ( SA1->A1_RECPIS == "S" .OR. SA1->A1_RECCOFI == "S" .OR. SA1->A1_RECCSLL == "S" )

						aAdd( aSL2[Len(aSL2)], { "L2_VALPIS ", MaFisRet(nX,"IT_VALPIS") } )
						aAdd( aSL2[Len(aSL2)], { "L2_VALCOFI", MaFisRet(nX,"IT_VALCOF") } )
						aAdd( aSL2[Len(aSL2)], { "L2_VALCSLL", MaFisRet(nX,"IT_VALCSL") } )
					
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula PIS/COFINS/CSLL por Apuracao, onde o sistema verIfica se  ³
					//³a TES calcula os impostos                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAdd( aSL2[Len(aSL2)], { "L2_BASEPS2", MaFisRet(nX,"IT_BASECF2") } )
					aAdd( aSL2[Len(aSL2)], { "L2_BASECF2", MaFisRet(nX,"IT_BASECF2") } )
					
					aAdd( aSL2[Len(aSL2)], { "L2_VALPS2" , MaFisRet(nX,"IT_VALPS2") } )
					aAdd( aSL2[Len(aSL2)], { "L2_VALCF2" , MaFisRet(nX,"IT_VALCF2") } )
					
					aAdd( aSL2[Len(aSL2)], { "L2_ALIQPS2", MaFisRet(nX,"IT_ALIQPS2") } )
					aAdd( aSL2[Len(aSL2)], { "L2_ALIQCF2", MaFisRet(nX,"IT_ALIQCF2") } )
					
					aAdd( aSL2[Len(aSL2)], { "L2_BRICMS", 	MaFisRet(nX,"IT_BASESOL") } )
					aAdd( aSL2[Len(aSL2)], { "L2_ICMSRET",	MaFisRet(nX,"IT_VALSOL") } )

				EndIf	  

				aAdd( aSL2[Len(aSL2)], { "L2_VALFRE",	MaFisRet(nX,"IT_FRETE") } )
				aAdd( aSL2[Len(aSL2)], { "L2_SEGURO",	MaFisRet(nX,"IT_SEGURO") } )
				aAdd( aSL2[Len(aSL2)], { "L2_DESPESA",  MaFisRet(nX,"IT_DESPESA") } )				

				If lMVLJPDVPA .AND. (SL1->( FieldPos( "L1_NUMORIG" ) ) > 0)
					aAdd( aSL2[Len(aSL2)], { "L2_NUMORIG",  SL1->L1_NUMORIG } )
				EndIf
			EndIf
               
			If cPaisLoc <> "BRA"
		        For nY := 1 To Len(aImpsSL2[nX][3])
		        	If aImpsSL2[nX][3][nY][4] > 0 .AND. aImpsSL2[nX][3][nY][3] > 0
			        	Aadd(aSL2[Len(aSL2)],{aImpsSL2[nX][3][nY][6],aImpsSL2[nX][3][nY][4]})   //Valor do imposto
		                Aadd(aSL2[Len(aSL2)],{aImpsSL2[nX][3][nY][7],aImpsSL2[nX][3][nY][3]})   //Base do imposto         
		                Aadd(aSL2[Len(aSL2)],{"L2_ALQIMP"+Substr(aImpsSL2[nX][3][nY][7],10,1),aImpsSL2[nX][3][nY][2]})   //Aliquota do imposto                           
	            	EndIf
	            Next nY
	        EndIf   
               
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³VerIfica os campos de usuario ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nY := 1 to Len(aCamposU)
				nPos := aScan(aHeader,{|x| Trim(x[2])==Trim(aCamposU[nY]) })
				If nPos > 0 
					cCampUsr := AllTrim("L2_"+SubStr(aCamposU[nY],4))
					If Ascan( aSL2[Len(aSL2)],{|x| AllTrim(x[1]) == cCampUsr } ) == 0
						aAdd( aSL2[Len(aSL2)],{ cCampUsr , aCols[nX][nPos] } )
					EndIf 
				EndIf
			Next nY
		EndIf
	Next nX                           	
Else
	If (LjNfPafEcf(SM0->M0_CGC) .AND. lTemGeraNOrc) .OR. (LJAnalisaLeg(37)[1] .AND. lTemGeraNOrc)
		If !lRecebe
			M->LQ_NUM := GetSxENum("SL1","L1_NUM")
			ConfirmSx8()
		EndIf
	EndIf	
EndIf
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VerIfica se existe condicoes de pagamento que geram troco.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len( aPgtos )
	If IsMoney(aPgtos[nX][3]) .OR. Trim(aPgtos[nX][3]) == "VA"	
		If Empty( aFormas ) .OR. aScan( aFormas, {|ExpA1| ExpA1[1] == aPgtos[nX][3] })== 0
			If cPaisLoc == "BRA"
				AAdd( aFormas , { aPgtos[nX][3] , 0 } )
			Else                                       
				AAdd( aFormas , { aPgtos[nX][3] , 0, aPgtos[nX][6] } )
			EndIf
		EndIf
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o Rateio dos valores para geracao do troco por forma de pgto. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotalDIfForm := Lj7AjustaTroco(.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SignIfica que o usuário utilizou o troco localizado, por isso nao deve ser realizado nenhum tipo de ³
//³acerto nos totais da venda.                                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA" .AND. nTotalDIfForm == 0
	nVlrTroco := 0
EndIf
For nX := 1 To Len( aFormas )
	If nTotalDIfForm > 0               
		If cPaisLoc == "BRA"
			aFormas[nX][2] := nTotalDIfForm
		Else                               
			aFormas[nX][2] := Round(xMoeda(nTotalDIfForm	, nMoedaCor	, aFormas[nX][3]	, dDatabase	,;
											MsDecimais(aFormas[nX][3])+1),MsDecimais(aFormas[nX][3]))
		EndIf
		nTotalDIfForm -= nTotalDIfForm
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array aSL4         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrEntrada := 0
For nX := 1 to Len(aPgtos)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o valor da parcela quando o troco nao esta habilitado. Nao permite gerar parcela com valor zero³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lHabTroco
	   nVlrParc  := aPgtos[nX][2]	   	
	Else
	   nVlrParc  := Round(Max(aPgtos[nX][2] - IIf(aPgtos[nX][6] <> nMoedaCor, xMoeda( nVlrTroco, nMoedaCor, aPgtos[nX][6], dDatabase ), nVlrTroco), 0), MsDecimais(aPgtos[nX][6]))
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Considera a linha zerada quando for pagto com nota de credito³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (aPgtos[nX][2] <> 0 .AND. nVlrParc <> 0 ) .OR. ( aPgtos[nX][2] == 0 .AND. Len(aPgtos) == 1 .AND. nNCCUsada > 0 )
		If !lRecebe
			aAdd( aSL4, {} )
			aAdd( aSL4[Len(aSL4)], { "L4_FILIAL"	, xFilial("SL4") } )
			aAdd( aSL4[Len(aSL4)], { "L4_NUM"		, cNumOrc	} )
			aAdd( aSL4[Len(aSL4)], { "L4_DATA"		, aPgtos[nX][1] } )
		EndIf
		If IsMoney(aPgtos[nX][3]) .OR. aPgtos[nX][3] == "VA"
			If !lRecebe
				If cPaisLoc == "BRA"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Utilizado para a gravacao de troco em qualquer            |
					//³ numerario. Se for NCC nao deixa o L4_VALOR ficar negativo |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aAdd( aSL4[Len( aSL4 )], { "L4_VALOR", nVlrParc } )
				Else
					If lR6 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Nao gera troco quando aPgtos conter somente dinheiro  |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
						If Len(aPgtos) > 1 .OR. !IsMoney(aPgtos[1][3])
							nVlrTrcAux := Round(xMoeda(nVlrTroco	, nMoedaCor	, aPgtos[nX][6]	, dDatabase	,;
												MsDecimais(aPgtos[nX][6])+1),MsDecimais(aPgtos[nX][6]))
						EndIf					
					Else			 
						nVlrTrcAux := Round(xMoeda(nVlrTroco	, nMoedaCor	, aPgtos[nX][6]	, dDatabase	,;
											MsDecimais(aPgtos[nX][6])+1),MsDecimais(aPgtos[nX][6]))
					EndIf
					
					aAdd( aSL4[Len(aSL4)], { "L4_VALOR", 	aPgtos[nX][2] - nVlrTrcAux } )				
				EndIf
				nVlrTroco -= If( nVlrTroco > 0, Lj7T_Troco( 2 ), 0 )
			EndIf
			
			If cPaisLoc == "BRA"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Utilizado para a gravacao de troco em qualquer	          |
				//³ numerario.                                                |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lHabTroco
					nVlrParcela := aPgtos[nX][2]				
				Else
					nVlrParcela := aPgtos[nX][2] - nVlrTroco
				EndIf
			Else
				nVlrParcela := aPgtos[nX][2] - nVlrTrcAux
			EndIf

			If nVlrTroco > 0
				nVlrTroco   -= LJ7T_Troco( 2 )
			EndIf
		Else
			If !lRecebe
				aAdd( aSL4[Len(aSL4)], { "L4_VALOR", 	aPgtos[nX][2] } )
			EndIf
			nVlrParcela := aPgtos[nX][2]
		EndIf
		If !lRecebe
			aAdd( aSL4[Len(aSL4)], { "L4_FORMA",		aPgtos[nX][3] } )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Guarda o valor do troco caso o campo exista na base³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If !Empty( aFormas )
				If cPaisLoc == "BRA"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Utilizado para a gravacao de troco em qualquer	|
					//³ numerario se este estiver habilitado	        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lHabTroco
						nPosRet := aScan( aFormas, { |ExpA1| ExpA1[1] == aPgtos[nX][3] } )
	
						If nPosRet > 0
							AAdd( aSL4[Len( aSL4 )], { "L4_TROCO", aFormas[nPosRet][2] } )
						EndIf
					EndIf
				Else
					nPosRet := aScan( aFormas, { |ExpA1| ExpA1[1] == aPgtos[nX][3] } )

					If nPosRet > 0
						AAdd( aSL4[Len( aSL4 )], { "L4_TROCO", aFormas[nPosRet][2] } )
					EndIf
				EndIf
			Else
				AAdd( aSL4[Len(aSL4)], { "L4_TROCO", 0 } )
			EndIf

			If cPaisLoc <> "BRA"
			   aAdd( aSL4[Len(aSL4)], { "L4_MOEDA",		aPgtos[nX][_MOEDA] } )			
		       nMoedaParc  := aPgtos[nX][_MOEDA]  			   
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Novo tratamento de visualização sintetizada e para quando nao for recebimento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lVisuSint 
				aAdd( aSL4[Len(aSL4)], { "L4_FORMAID",	aPgtos[nX][8] } )
			EndIf
	
			If cPaisLoc == "ARG" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0)
				aAdd( aSL4[Len(aSL4)], { "L4_CHEQID",	aPgtos[nX][9] } )
			EndIf
	
			If cPaisLoc == "ARG" .AND. (SL4->(FieldPos("L4_VLMOED1")) > 0)
				aAdd( aSL4[Len(aSL4)], { "L4_VLMOED1",	aPgtos[nX][10] } ) 
			EndIf			
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Checa os numerarios        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If IsMoney(aPgtos[nX][3]) 
			nDinheiro += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
								nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf Alltrim(aPgtos[nX][3]) == Alltrim(MVCHEQUE)
			nCheque += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf Alltrim(aPgtos[nX][3]) == "CC"
			nCartao += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf Alltrim(aPgtos[nX][3]) == "CD"
			nVlrDebi += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf Alltrim(aPgtos[nX][3]) == "CO"
			nConveni += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf Alltrim(aPgtos[nX][3]) $ cFormVale
			nVales += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf Alltrim(aPgtos[nX][3]) == "FI"
			nFinanc += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
										nDecimais+1,,nTxMoeda),nDecimais)
		ElseIf lLjcFid .AND. Alltrim(aPgtos[nX][3]) == "FID"
			nCartFid	+= Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		Else
			nOutros += Round(xMoeda(aPgtos[nX][2]	, nMoedaParc	, nMoedaCor	, dDatabase	,;
							nDecimais+1,,nTxMoeda),nDecimais)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o array aSL4         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aPgtos[nX][1] == dDatabase
			nVlrEntrada += Round(xMoeda(nVlrParcela	, nMoedaParc	, nMoedaCor	, dDatabase	,;
								nDecimais+1,,nTxMoeda),nDecimais)
		EndIf
	ElseIf IsMoney(aPgtos[nX][3]) .OR. aPgtos[nX][3] == "VA"
	   nVlrTroco -= If( nVlrTroco > 0, Lj7T_Troco( 2 ), 0 )
	EndIf	
Next nX

If !lRecebe
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta o SL1. VerIfica se eh ou nao um orcamento gerado atraves da rotina de     ³
	//³reserva. Caso afirmativo nao grava os valores no SL1 para nao gerar financeiro   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nOpc <> 4) .OR. (nOpc == 4 .AND. Empty(SL1->L1_ORCRES) .AND. Empty(SL1->L1_FILRES))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o troco estiver desabilitado, os campos L1_DINHEIR e L1_ENTRADA nao devem ³
		//³considerar o valor recebido a mais(troco)									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		nVlrTroco           := 0
	    If cPaisLoc == "BRA" .AND. !lHabTroco
	       nVlrTroco		:= Lj7T_Troco(2)					
	    EndIf   	    
	    If nVlrEntrada > 0
	       nVlrEntrada  := nVlrEntrada 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se tem parcela em Dinheiro, atualiza o valor da entrada ³
			//³considerar o valor recebido a mais(troco)									³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		       
	       If cPaisLoc == "BRA" .AND. !lHabTroco 
	          If nDinheiro - nVlrTroco >= 0
	             nTrocoEnt  := nVlrTroco
	          Else 
	             nTrocoEnt  := nDinheiro	          
	          EndIf
	          nVlrEntrada  := MAX(nVlrEntrada - nTrocoEnt,0)   
	       EndIf
	    EndIf
	    
		aAdd( aSL1, { "L1_DINHEIR" ,MAX(nDinheiro - nVlrTroco, 0) } )
		aAdd( aSL1, { "L1_CHEQUES" ,nCheque } )
		aAdd( aSL1, { "L1_CARTAO"  ,nCartao } )
		aAdd( aSL1, { "L1_VLRDEBI" ,nVlrDebi } )
		aAdd( aSL1, { "L1_CONVENI" ,nConveni } )
		aAdd( aSL1, { "L1_VALES"   ,nVales } )
		aAdd( aSL1, { "L1_FINANC"  ,nFinanc } )
		aAdd( aSL1, { "L1_OUTROS"  ,nOutros } )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja Release 11.5                                        ³
		//³Caso seja Cartão Fidelidade Ativo                             ³
		//³Inclui a opção de Cartão Fidelidade no Array para contabilizar³
		//³as operações por Cartão Fidelidade.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lLjcFid
			aAdd( aSL1, { "L1_CARTFID" ,nCartFid } )
		EndIf
		aAdd( aSL1, { "L1_ENTRADA" ,nVlrEntrada })
		aAdd( aSL1, { "L1_CREDITO" ,If(nNCCUsada - (LJ7T_Total(2)- ( LJPCCRet() + If( LJ220AbISS(), MaFisRet(,'NF_VALISS'), 0 ) - nNCCGerada )) > 0,  (LJ7T_Total(2)- ( LJPCCRet() + If( LJ220AbISS(), MaFisRet(,'NF_VALISS'), 0 ) - nNCCGerada )), nNCCUsada - nNCCGerada) } )
		aAdd( aSL1, { "L1_RESERVA" ,If(lReserva,"S","") } )
	ElseIf (nOpc == 4) .AND. lReserva .AND. Empty(SL1->L1_DOCPED)
		aAdd( aSL1, { "L1_CREDITO" , 0 } )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama as rotinas de gravacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lGrava := Lj7GrvOrc( aSL1, aSL2, aSL4 )[1]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos confirmar a gravacao do Orcamento pergunta               ³   
	//³Se o usuario deseja cancelar o cupom                          ³
 	//³ Faz o cancelamento do Cupom quando for concomitante qdo sair ³
	//³ da venda. Nao faz essa verIficacao qdo eh visualizacao       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGrava .AND. nTipo == 1 .AND. lVAssConc
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ VerIfica se ha um cupom em aberto. Caso afirmativo, faz o    ³
	   //³ cancelamento antes da abertura de outro                      ³
	   //³ .T. pergunta antes de cancelar o cupom                       ³		   
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   nRet := IfStatus( nHdlECF, '5', @cRetorno )
       If nRet == 7                                            
          cMsg := STR0079 // "Existe um Cupom Fiscal em aberto, deseja efetuar o cancelamento e abandonar a venda ?" 
          lRet := MsgYesNo( cMsg, STR0007 )	 //###'Atenção'           
       	  If lRet   
	       	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //³Validação de superior³
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	       	 If LjProfile(8)
	       	 	nRet := IfCancCup( nHdlECF )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³dá um tempo para a impressora fazer a impressao do cancelamento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        Inkey(8)   
		        lGrava := .T. 
		     Else    
		        lGrava := .F. 
		     EndIf   
		  Else
  			 lGrava := .F.   
          EndIf   
       EndIf 
	EndIf	

	If CrdxInt() .AND. nTipo == 1 .AND. lGrava
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³Cancela o contrato caso nao seja associado ao orcamento           ³
	   //³Se tiver alguma parcela financiada, nao verIfica se deve cancelar ³	   
	   //³o contrato, caso contrario, verIfica para nao deixar contrato pen-³	   	   
	   //³dente															    ³	   	   	   
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   	
	   If Len(aContraTmp) > 0	      
	   
 	      Conout("15.LOJA701C - Lj7PrepOrc - "  +;
	      		   " Orcamento: " + M->LQ_NUM  +;
	               " Contrato : " + If( Empty(cContrato), " ", cContrato) +;		
	      		   " If Len(aContraTmp) executa CrdAtuPend : " )
	
	      CrdAtuPend( "SL1"   ,10    ,aContraTmp   ,lTemParcFI   ,;
	                  .F.     )   
	   Else                                                     
	   		Conout("16.LOJA701C - Lj7PrepOrc - "  +;
	      		   " Orcamento: " + M->LQ_NUM  +;
	               " Contrato : " + If( Empty(cContrato), " ", cContrato) +;		
	      		   " If Len(aContraTmp) <= 0 " )
	   EndIf
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Se for gravacao de orcamento, inicializa aCrdCliente e cContrato	³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   
	   Lj7SetCRDClie(.T.)
	   
       Conout("17.LOJA701C - Lj7PrepOrc - "  +;
	   		   " Orcamento: " + M->LQ_NUM  +;
	           " Contrato : " + If( Empty(cContrato), " ", cContrato) +;		
	     	   " Executa Lj7SetCRDClie " )
    Else
    	Conout("18.LOJA701C - Lj7PrepOrc - Orcamento: " +  M->LQ_NUM + "  Sem Integracao com o CRD")    

	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao fiscal de finalização de Calculo              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(MaFisFound("NF"))
		MaFisEnd()
	EndIf
Else
	lGrava := .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada que possibilita efetuar gravacoes de campos no momento ³
//³ de finalizacao do orcamento ou quando ocorre algum erro de comunicacao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLj7052
	U_LJ7052( nOpc , nTipo , lGrava)
EndIf

If !Empty(LOG_TEF)
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Finalização Geração Orçamento - ' + If( lGrava, 'S', 'N' ))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa a variavel cFormaAus quando for localizacao Australia  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "AUS" .AND. FindFunction("Lj701LimpVar")
	Lj701LimpVar()		
EndIf

RestArea( aArea )
Return lGrava

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GrvVendaºAutor ³Vendas Clientes     º Data ³  20/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a efetivacao da venda e a impressao do cupom fiscal     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpL1 := Lj7GrvVenda( ExpL2, ExpL3, ExpA4, ExpN5, ExpL6,;   º±±
±±º			 ³                      ExpN7, ExpN8)       				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpL2 - lFinanceiro - Indica se eh para gerar a movimentacaoº±±
±±º          ³        financeira ao gravar a venda                        º±±
±±º          ³ExpL3 - lRecTrib - Chama a funcao de recalculo das tributa- º±±
±±º          ³        coes.                                               º±±
±±º          ³ExpA4 - Array com os dados do consumidor Final(Loc. Arg)    º±±
±±º          ³ExpN5 - Handle do arquivo de log							  º±±
±±º          ³ExpL6 - .T. Emite NF/.F. Emite Cupom                        º±±
±±º          ³ExpN7 - Opcao do aRotina 									  º±±
±±º          ³ExpN8 - Tipo da operacao: 1-orcamento;2-venda				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL1 - Indica se conseguiu ou nao fazer a gravacao         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GrvVenda(	lFinanceiro ,lRecTrib  ,aDadosCF  ,	nHandle  	,;
						lEmiteNF    ,nOpc      ,nTipo     ,	lTemTefPend	,;
						aTefBKP		,nDescOrc  ,cLQFrete  , lJob		,;
						nVlrAcrsFi 	,cCgcCli   ,cNomeCli  , lNfManual	,;
						lImpReserva	,nFatorRes ,nFatorVen , lTefPed		,;
						cEspFo		,cDocFo	   ,cTpGeraGdp)

Local aArea			:= Lj7GetArea( {"SL1","SL2","SL4"} )		// Salva area do SL1, SL2 e SL4
Local aRet          := {.T.,'',''}				// Array com retorno do TEF, Cupom e numero do orcamento
Local lRet 			:= .F.						// Retorno da funcao
Local lConfCRD      := .F.						// Controla se houve confirmacao da transacao do SIGACRD
Local cDoc			:= ""						// Numero do cupom
Local cPdv 			:= ""						// Numero do PDV
Local cSerie 		:= ""						// Serie do documento
Local cMV_CLIPAD    := SuperGetMV("MV_CLIPAD")	// Codigo do cliente padrao
Local cMV_LOJAPAD   := SuperGetMV("MV_LOJAPAD")	// Loja do cliente padrao
Local aSL1			:= {}						// Array com os dados do SL1 a serem gravados no arquivo  
Local aSL2			:= {}						// Array com os dados do SL2 a serem gravados no arquivo
Local aSL4			:= {}						// Array com os dados do SL4 a serem gravados no arquivo
Local aSLS          := {}						// Array com os dados do SLS a serem gravados no arquivo (Loc. Argentina)
Local aMAD          := {}						// Array com os dados do MAD a serem gravados no arquivo (endereco)
Local aReservas	 	:= {}						// Array com os dado da reserva
Local aNumLay       := {}						// Numero do Lay-Away para baixa (Loc. Porto Rico)
Local aRetCrd       := {}						// Array de retorno com informacoes de credito do cliente(SIGACRD) 
Local aDadosTefNF	:= {}						// Array com informacoes do TEF enviados para impressao de NF
Local i, nI, nX 	:= 0						// Controle de loop
Local nCont 		:= 0						// Contador
Local nVlrTroco 	:= 0						// Valor do troco
Local nVlrAux 		:= 0						// Valor auxiliar, utilizado para as NCCs
Local nPosLay       := 0						// Posicao do numero do Lay-Away
Local nPosItLay     := 0						// Posicao do item do Lay-Away
Local nRecnoSL2     := 1						// Recno do SL2
Local nOutros       := 0						// Conteudo do L1_OUTROS
Local nPosVlItem    := 0						// Posicao do Valor Total do Item
Local nPosProd		:= 0						// Posicao da codigo do produto
Local nPosQtd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade
Local nPosStTrib	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_SITTRIB"})		   	// Posicao do codigo do Vale Presente
Local nTotalItem    := 0						// Totalizador do item
Local nTotalLay     := 0						// Retorno da funcao a800Total()
Local nVlrTrcAux    := 0						// Troco convertido para a moeda da parcela
Local lTefOk	    := .F.						// Valida se o TEF foi OK
Local lCartao       := .F.						// Uso do TEF
Local lTEFFat       := .F.						// Uso do TEF dentro do modulo Faturamento
Local lCompensa     := .F.						// Compensacao do Lay-Away(Loc. POR|EUA)
Local lLayTotal     := .T.						// Valida se o nTotalItem eh igual nTotalLay ou se MV_LWPARC esta Falso
Local lImpNF		:= .T.						// Indica se a NF foi impressa corretamente
Local cTotRecNFis   := ""
Local cNumCupom     := Space(TamSx3("L1_DOC")[1])	// Numero do cupom fiscal
Local cNumPdv 		:= Space(TamSx3("L1_PDV")[1])	// Numero do PDV  
Local lErroCF		:= .F.						// Valida se houve erro na impressao do cupom fiscal
Local lLj7019       := ExistBlock("LJ7019")		// VerIfica se existe o PE LJ7019        
Local xRet										// Retorno do Execblock LJ7019
Local lErrCupTEF	:= .F.						// Valida se houve erro no cupom TEF
Local lGaveta       := ( ! Empty(LJGetStation("GAVETA")) )	// Valida se a estacao utiliza gaveta
Local nRestDiv      := 0						// Calcula dIferenca do resto da divisao
Local lAbtoAll      := .F.						// Valida se houve abatimento de PIS / COFINS
Local cMvSimb1		:= SuperGetMv("MV_SIMB1")	// Simbolo da moeda principal
Local cAdminis		:= Space(TamSX3("L4_ADMINIS")[1])// Variavel com a administradora financeira
Local cStatus       := ""						// Status do contrato
Local lLog1       	:= SubStr(LJGetProfile("LOGERRO"),1,1) == "S" // Tem Log de Erro
Local lLog4         := SubStr(LJGetProfile("LOGERRO"),4,1) == "S" // Log de Recuperacao, grava as parcelas
Local lForcada		:= .F.						// Indica se a venda foi off-line ou on-line quando integra com SIGACRD
Local lHabTroco     := SL1->( FieldPos( "L1_TROCO1" ) ) > 0 .AND. SuperGetMV( "MV_LJTROCO", ,.F. )   //Determina que o controle de troco esta habilitado
Local nSize         := 0						// Tamanho do arquivo de LOG de recuperacao
Local cRBuffer      := ""						// Buffer com conteudo da linha do log txt
Local nPos			:= 0						// Posicao do campo no array
Local nVlrEntrada	:= 0						// Valor de entrada
Local nVlrParc      := 0						// Valor da parcela calculado quando troco desabilitado
Local cMV_CRDAVAL   := SuperGetMV("MV_CRDAVAL",,"13|22|43")		// Parametro que define os modulos e processos que tem analise de credito
Local aImpCheque    := {}						// Controla se os cheques da venda foram impressos
Local lGrvPon		:= .F.						// Valida se grava pontos
Local cMsgResg   	:= ""						// Imprime no Rodape do cupom os vales resgatados
Local aProdCri		:= {}						// Array com os produtos para analise de criterio de pontos
Local cGrupoProd	:= ""						// Variavel com o grupo do produto
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.)	// Parametro que define se o cliente utiliza Vale Compra
Local nDIf			:= 0						// DIferenca de espacos para gravacao do tudook#
Local aVlrAcres		:= {}						// Array para incremento do acrescimo por item
Local nVlrAcreFin	:= 0						//Total do Acrescimo Financeiro.
Local nTamE1_NUM	:= TamSX3("E1_NUM")[1]		// Tamanho do campo E1_NUM - performance
Local lVAssConc	    := LjVassConc()				//Indica se o cliente utiliza a Venda Assistida Concomitante
Local lLj7040       := ExistBlock("LJ7040")		// VerIfica se existe o PE LJ7040         
Local cMvCrdForm	:= SuperGetMV("MV_CRDFORM",,"VA") 		// Forma de pagamento nao considerada na pontuacao do CRD
Local nTamF2Esp     := TamSX3("F2_ESPECIE")[1]              // Tamanho no SX3 da especie do documento
Local lLojR860A		:= ExistBlock("LOJR860A") .And. SuperGetMv("MV_LJLOCNC",.F.,.F.)	// Verifica a utilização do ponto de entrada para a impressão da NCC // Roberto

Local lAvalPremio   := .F.									// VerIfica se deve fazer analise de pontuacao do cliente
Local nTotPontos    := 0  									// Total de pontos
Local cPgVc 		:= ""									// Informa que houve pagamento com vale-compra
Local nPag			:= 0									// Total de pagamento dIferente de vale-compra
Local aRecnoSE1     := {}                                  // Array com os recnos do SE1 para compensacao do Lay-Away
Local lTefManual    := .F.									// Controla, no caso de recibimento, se selecionou TEF Manual
Local cRetorno		:= ""									// Retorno da Impressora
Local lAterSl2		:= .F.									// Se altera SL2
Local lSemRede		:= .F.									// Variavel que retorna se a rede selecioda no TEF existe na base
Local lMVTELAFIN	:= SuperGetMv("MV_TELAFIN",,.T.)		// Define se mostra a tela de administradora
Local lVendaCup		:= .T.									// Se a venda eh proveniente de Cupom ou Nota Fiscal
Local nFrete		:= MaFisRet(, "NF_FRETE") 				//Valor do frete na venda
Local nSeguro		:= MaFisRet(, "NF_SEGURO")				//Valor do Seguro na venda
Local nDespesa		:= MaFisRet(, "NF_DESPESA")				//valor das despesas na venda
Local nNumItens		:= 0 									//Total de itens da venda
Local cSeqTrans		:= ""									//Tratamento da sequencia do TEF
Local nFreDesSeg	:= Lj7CalcFrete()                       // Soma Frete despesas e seguro
Local lMvTmkLoj     := SuperGetMV("MV_TMKLOJ",,.F. ) 		// verIfica se ha integracao com o Callcenter
Local nSomaPgtos	:= 0									// Soma as paracelas do aPgtos
Local nY			:= 1									// Contador de for...
Local aAreaJob  	:= {}
Local aAcrFin		:= {}									// Array para armazenar o acrescimo financeiro proporcional por item
Local aUsado		:= {}
Local cContDoc      := ""              					    // Contador de Cupom Fiscal  
Local lProcBaixa 	:= .T.									// Verifica se procura baixa
Local cValidRec		:= "1"
Local lPergGrCFD	:= (SuperGetMv("MV_CFDUSO" , ,"0") == "1")			// Indica se deve perguntar pela geracao do CFD.
Local lGrvPCFD		:= .T.									// indica se Grava CFD quando 
Local aMsgCert		:= {}
Local oDlg
Local oMemo
Local oFont
Local lLOGTEF       := SLG->(FieldPos("LG_LOGTEF"))>0				// Verifica se existe o campo LG_LOGTEF
Local lAchouSLG     := .F.
Local cPath         := ""
Local lUsafdOff		:= SuperGetMV("MV_FRTCRD",,.F.) 				// verifica se usa crd(fidelizacao) por Ws
Local cMsg          := ""
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )													// Indica qual desconto sera' utilizado 0 - Antigo / 1 - Novo (objeto)
Local aLockSA1		:= {}
Local aAreaSA1		:= {}
Local oLJCLocker := If( FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILVLO",,"2" ) == "1", LJCGlobalLocker():New(), )
Local cNumCart		:= "" 									//Armazena numero do cartao conforme padrao de seguranca PCI(6 primeiros + 4 ultimos numeros do cartao)
Local aVales		:= {}						// Vale Compra     
Local lExistNF		:= .F.									//Verifica a existencia de nota fiscal duplicada
Local cDescErro		:= ""									//Descricao do erro ocorrido
Local lSped         := .F.                                 	// Verifica se a especie eh SPED
Local cEspecie      := Space(nTamF2Esp)       				// Especie do documento
Local cEspecNf      := Space(nTamF2Esp)       				// Especie do documento
Local dData			:= dDatabase							// Data para atualiza L4_data com dias de vencimento do sar 
Local nValRes		:= 0
Local oWSV													// Objeto webservice de atualizacao do status do Vale Compra
Local lVendaPerdida	:= SuperGetMV ("MV_LJMVPE",,.F.)		// Habilita gravacao de movimento de venda perdida 
Local aDescNCC		:= {}                                   // Itens da NCC
Local cL1Doc        := ""                                   // Numero do Doc da NCC
Local cL1Serie      := ""                                   // Numero da Serie
Local lTemImpressao := .T.									//Quando PAF-ECF, verifica se possui item sem reserva. 
Local aAreaSL2		:= {}									//Salva area SL2
Local lTemReserva   := .F.									//Sinaliza que possui item de reserva.
Local aSitTrib		:= {}									// Array com a situacao trib dos itens
Local aNewNCC		:= {}									// Array referente a NCC que será gerada. Roberto
Local lVerEmpres    := Lj950Acres(SM0->M0_CGC)				// Verifica as filiais da trabalharam com acrescimento separado
Local lAutoExC 		:= IsBlind()	   						// Verifica se a rotina sera executada via execauto ou nao


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 		:= SuperGetMv("MV_LJCFID",,.F.) .AND.;	
						CrdxInt() .AND. lR5 	   			//Indica se a recarga de cartao fidelidade esta ativa
Local cNumFid		:= ""									//Numero do cartao fidelidade
Local cLojaFid		:= ""									//Loja da recarga/venda (cartão fidelidade)
Local dDataFid		:= ""									//Data de validade da recarga do cartao fidelidade
Local nValFid		:= 0									//Valor de venda com cartao fidelidade
Local nValRecFid	:= 0									//Valor de recarga cartao fidelidade
Local lProcFidWs	:= .F.									//Indica se a recarga/venda (cartao fidelidade) sera processada via WebService
Local lRecFid		:= .F.									//Indica se o movimento de cartao fidelidade sera do tipo recarga
Local lLjDespa		:= SuperGetMv("MV_LJDESPA",NIL,.F.) .AND. lR5	 	//Habilita desconto por Adm e banco

Local aTaxJuros		:= {0,0}											//Recebe a porcentagem de juros da administradora
Local nValJuros		:= 0												//Recebe o valor de juros da administradora
Local lMvLjJurCC	:= SuperGetMv("MV_LJJURCC",NIL,.F.) .AND. lR5		//Habilita o juros por administradora de cartao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios       ³
//³Paises: Chile/Colombia  - F1CHI              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aBreakNota	:= {}									//Notas geradas a partir da venda quando o numero de itens de venda exceder o limite - Release 11.5 - Chile
Local lNumcFis		:= .T. 									//Indica se grava o numero do documento no campo L1_NUMCFIS
Local lCFolChiR5	:= GetRpoRelease ("R5") .AND. ;
						SuperGetMv("MV_CTRLFOL",.F.,.F.) .AND. ;
						cPaisLoc$"CHI" .AND. !lFiscal       //Localizao CHILE, Release 11.5, Controle de Formulariios Ativo,Usuario nao fiscal

DEFAULT lFinanceiro	:= .T.
DEFAULT lRecTrib 	:= .T.
DEFAULT nHandle     := -1
DEFAULT nOpc        := 3              
DEFAULT nTipo       := 2
DEFAULT cLQFrete	:= ""
DEFAULT lJob 		:= .F.
DEFAULT nVlrAcrsFi	:= 0
DEFAULT cNomeCli	:= ""
DEFAULT cCgcCli		:= ""
DEFAULT lNfManual	:= .F.
DEFAULT lImpReserva := .T.
DEFAULT nFatorRes	:= 1
DEFAULT nFatorVen	:= 1
DEFAULT lTefPed		:= .F.
DEFAULT cEspFo		:= ""                   //Especie do documento escolhido pelo usuario no inici da venda - Release 11.5 - Chile
DEFAULT cDocFo		:= ""					//Numero de Nota definida pelo usuário no inicio da venda - Release 11.5 - Chile
DEFAULT	cTpGeraGdp	:= GDP_NO  

If !LjRecVlEmul(cValidRec)
   Return .F.      
EndIf

If nNccUsada = 0 .OR. nNccUsada < Lj7T_Total(2)
	For nX := 1 To Len( aPgtos )
		If	cPaisLoc == "ARG" .AND. (aPgtos[nX][1] == CtoD(Space(8)) .OR. aPgtos[nX][2] == 0 .OR.;
		Empty(aPgtos[nX][3]))
			cMsg := STR0117		// "Para confirmar a gravação é necessário definir a forma de pagamento."
			aAreaSA1 := SA1->(GetArea())
			DbSelectArea("SA1")
			DbSetOrder(1)
			If DbSeek( xFilial("SA1") + M->LQ_CLIENTE + M->LQ_LOJA ) .AND. !Empty(SA1->A1_COND)
				cMsg += CTRL
				cMsg += STR0140	// "Observação: A condição de pagamento padrão do cliente é: "
				cMsg += SA1->A1_COND
			EndIf
			RestArea(aAreaSA1)
			If lAutoExC     
				Conout(cMsg)
			Else
				MsgInfo(cMsg)
			Endif
			Return .F.
		EndIf
	Next nX
EndIf

If lFinanceiro .AND. ( SL1->L1_CLIENTE + SL1->L1_LOJA <> cMV_CLIPAD + cMV_LOJAPAD )
	If !Softlock("SA1")
		If lAutoExC     
			Conout( STR0145 )
		Else
			MsgAlert( STR0145 )	// "Cadastro de cliente em modo de edição."
		Endif
		Return .F.
	EndIF	
EndIF
Default lEmiteNF := .F.
If !lJob
	nVlrTroco 	:= Lj7T_Troco(2)			// Valor do troco
	cSeqTrans	:= M->LQ_NUM				//Tratamento da sequencia do TEF	
	
	nPosVlItem  := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do Valor Total do Item
	nPosProd	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto		
	nPosQtd	  	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade    
    If cProfStr2 == NIL	
		cProfStr2 := GetPvProfString("Recebimento Titulos", "Totalizadores", "01", cGetCliDir+"SIGALOJA.INI")
	EndIf
	cTotRecNFis   := cProfStr2

Else 
	nVlrTroco 	:= SL1->L1_TROCO1			// Valor do troco
	cSeqTrans	:= SL1->L1_NUM				//Tratamento da sequencia do TEF		
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso do recebimento de titulos de MG  eh      ³
//³necessario preencher o numero da transacao do TEF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cSeqTrans) .AND. lRecebe .AND. LJAnalisaLeg(37)[1]
	If Len(aTitulo) > 0
		cSeqTrans := aTitulo[1][3]
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no registro do orcamento corrente.               ³
//³                                                           ³
//³este processo é utilizado devido a algumas vezes o registro³
//³nao estar posicionado.                                     ³
//³                                                           ³
//³este processo nao deve ser removido                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Sl1->L1_TIPO <> "P"
	SL1->(DbSetOrder(1))
	SL1->(DbSeek(xFilial("SL1")+M->LQ_NUM))
EndIf

If !Empty(LOG_TEF)
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Inicio Gravação da Venda')
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VerIfica se foram informadas as formas de pagamento. Caso negativo nao    ³
//³permite finalizar a venda.                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFinanceiro .OR. lMVLJPDVPA

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Gravação da Venda - S')
	EndIf

	nVlrAux := nNCCUsada
	aEval( aPgtos, {|x| nVlrAux+=x[2] } )
	If nVlrAux == 0
		Aviso( STR0007, STR0010, {STR0005} ) //"Atenção"###"Não foram informadas as formas de pagamento. Impossível fechar a venda."###"OK"
		Return lRet
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se necessario abre a tela para para pedir os dados dos       ³
	//³ cheque / financiadora                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Lj7InfPgtos( nTipo	, @aVales, NIL, NIL,;
					 NIL	, @aTaxJuros )
	
		If !Empty(LOG_TEF)
			LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Tela Digitação de Dados do Pagamento - N')
		EndIf

		Return .F.
	EndIf
	
	// Valida caso não for faturamento - venda direta
	
	If !LjNfUsaTef(SM0->M0_CGC)
		lCartao := LJXVERTEF(.F.)	
	Else
		cTipTef := LjGetStation("TIPTEF") 
        lTefFAT	:= LJXVERTEF(.F.)
   		lCartao := .F.
	EndIf
	
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Tem parcelas CC/CD/MH ? - ' + If( lCartao, 'S', 'N' ))
	EndIf
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³Analise de credito integrada com SIGACRD                           ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If CrdxInt()
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³Se for a opcao Atendimento->Gravacao Venda, nao selecionou analise ³
       //³pelo botao da toolbar e o contrato estiver pendente para ser finali³       
       //³zado ou liberado pelo Credito, preencher cContrato para a confirma-³
       //³cao da transacao. Nao necessita de nova avaliacao                  ³
       //³Se nao estiver configurado para avaliar credito no orcamento, deve ³       
       //³avaliar neste momento 											 ³              
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                    
       If !Empty(cContrato) .AND. nOpc == 3 .AND. "11" $ cMV_CRDAVAL        
          
          
  		  Conout("19.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " nOpc==3 E 11 $ MV_CRDAVAL - Chama a funcao CrdStContr " )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Conteudo do MAH_STATUS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          cStatus    := CrdStContr(cContrato,M->LQ_CLIENTE,M->LQ_LOJA)  
          
		  Conout("20.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: "+ If( Empty(cContrato), "", cContrato) +;		
	               " Status : " + If( Empty(cStatus), "", cStatus) )
          
          If !(Val(cStatus) == ST_PEND .OR. Val(cStatus) == ST_LIB)   
			 Conout("21.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: "+If (Empty(cContrato), "", cContrato) +;		
	               " Status : " +If( Empty(cStatus), "", cStatus) +; 
	      		   " Status=Pendente ou Liberado " )
          
             cStatus    := ""
             cContrato  := Space(TamSx3("MAH_CONTRA")[1])                                		                       
          EndIf             
       EndIf   
       If Empty(cStatus)
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Se nao for a opcao Atendimento->Gravacao Venda ou selecionou a ana-³ 
          //³lise pelo botao da toolbar, deve re-avaliar o credito. Se ja tiver ³        
          //³um contrato associado a um orcamento, utiliza este contrato  		³                  
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                    
          If !Empty(cContrato)               
           
           	 Conout("22.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Contrato !empty " )

          
             If Empty(aCrdCliente[1]+aCrdCliente[2]) .AND. M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD          
                
                aCrdCliente   := AClone(CrdInfClie(M->LQ_CLIENTE, M->LQ_LOJA))
             Else
             
   				Conout("23.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato)  +;		
	      		   " aCrdCliente [1] e [2]: "  + ;
	      		   If( Empty(aCrdCliente[1]), "", aCrdCliente[1] )  +;
				   If( Empty(aCrdCliente[2]), "", aCrdCliente[2] ) )

             EndIf   
          EndIf                                                     
		  Conout("24.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	             " Contrato: " + If (Empty(cContrato), "", cContrato)  +;			           
                 " Validacao: Chamou Lj7AprovCrd CCONTRATO ")
                 
          aRetCrd   := AClone(Lj7AprovCRD( "1"  ,@cContrato  ,Lj7T_Total(2)  ,NIL  ,;
                                            NIL  ,"13"        ,.F. ))
          If Len(aRetCrd) > 1 
            If aRetCrd[5]         
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Venda rejeitada        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            	Conout("25.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Venda Rejeitada " )
             
	           Return (.F.)
	         
	        ElseIf aRetCrd[1] == 2  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Aprovacao off-line    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	            lForcada  := .T.									
			 	
			 	Conout("26.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Venda Aprovada Off-Line " )
			Else
			    Conout("27.LOJA701C - Lj7GrvVenda - " +;
	      	 	   " Orcamento: " +  M->LQ_NUM +;
	      	       " Contrato : " + If( Empty(cContrato), "", cContrato ) )		
	      	   	Conout(" aRetCrd[1] = " + If( Empty(aRetCrd[1]), "", Alltrim(STR(aRetCrd[1])))) 
	      	 	Conout(" aRetCrd[2] = " + If( Empty(aRetCrd[2]), "", Alltrim(STR(aRetCrd[2]))))
	      	 	Conout(" aRetCrd[3] = " + If( Empty(aRetCrd[3]), "", Alltrim(STR(aRetCrd[3]))))
	      	 	Conout(" aRetCrd[4] = " + If( Empty(aRetCrd[4]), "", aRetCrd[4]) )
	      	 	Conout(" aRetCrd[5] = " + If( Empty(aRetCrd[5]), "", If(aRetCrd[5],".T.",".F.")))
			  
			EndIf   
			Reclock("SL1",.F.)
			SL1->L1_CLIENTE	:= M->LQ_CLIENTE
			SL1->L1_LOJA	:= M->LQ_LOJA
			SL1->(MsUnlock())
		  Else
		  	Conout("28.LOJA701C - Lj7GrvVenda - " +;
	      	 	   " Orcamento: " +  M->LQ_NUM +;
	      	       " Contrato : " + If( Empty(cContrato), "", cContrato ) +;
	      	       " Validacao: aRetCrd =0 " ) 		   
	      EndIf
	   Else
	   	  Conout("29.LOJA701C - Lj7GrvVenda - " +;
	       	   	" Orcamento: " +  M->LQ_NUM +;
	      	    " Contrato : " + If( Empty(cContrato), "", cContrato ) +;
	      	    " Status " + cStatus ) 		   
       EndIf
       lGrvPon := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³SELF-LIQUIDATE                                                ³
		//³-----------------------------                                 ³
		//³Faz a chamada da rotina para escolha dos premios que o cliente³
		//³tem direito. Inclui Brinde, Vale-Compra e Self-Liquidate      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   If lUsaFd   .AND. (M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD )

		  lAvalPremio := Len(aPremio) == 0
		
		  If lAvalPremio

			 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //³Monta array com os produtos comprados para  calcular os³
			 //³pontos dessa Venda                                     ³
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 For nX := 1 to Len(aCols)                                 
				If !aCols[nX][Len(aCols[nX])]                                   
					cGrupoProd :=  Posicione("SB1",1,xFilial("SB1") + aCols[nX][nPosProd],"SB1->B1_GRUPO")
					AADD ( aProdCri, { aCols[nX][nPosProd], cGrupoProd , aCols[nX][nPosVlItem] , aCols[nX][nPosQtd]} ) 
			
				EndIf				
			 Next nX      

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para pagamento com vale-compra deve ser calcula pontos    ³
			//³somente sobre a dIferença. se o pagamento for integral com³
			//³vale compra nao deve pontuar.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
			For nX := 1 to Len( aPgtos )		   
				If Alltrim( aPgtos[nX][3] ) $ cMvCrdForm
					cPgVc	:= "1"
				Else
					nPag	+= aPgtos[nX][2]
				EndIf	
			Next nX
			
					 
			 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //³Faz a chamada da funcao para calcular os pontos referente a venda.³
			 //³A regra de pontuacao esta na tabela MAT.                          ³
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			 
			If lUsafdOff
				aPremio := AClone(Frt271ECrd(M->LQ_CLIENTE,M->LQ_LOJA, nTotPontos, @aLibera, Lj7T_Total(2)))     
		    Else
		    	Crd240_002(	"1"		    ,M->LQ_CLIENTE	,M->LQ_LOJA		,aProdCri		,;
						 nPag			,NIL		    ,NIL            ,NIL            ,;
						 NIL            ,NIL            ,.F.            ,@nTotPontos	,;
						 cPgVc  )

				
				 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				 //³Chama a rotina de resgate dos pontos. A regra que verIfica    ³
				 //³quantos vales o cliente tem direito esta na tabela MAU.       ³
				 //³                                                              ³	
				 //³Esta funcao devera retornar:							      ³
				 //³ aDados:{nPontosUsados,  	  							      ³
				 //³			Tipo do Premio(1-Vale,2-Brinde,3-Self-Liquidate), ³
				 //³			Produto,		                                  ³
				 //³			Nro Vale Compra,                                  ³
				 //³			Valor,                               			  ³ 
				 //³         % Desconto)			                              ³
				 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ             
				 If !Empty(aCrdCliente[2])
					aPremio := AClone(Crd240Resgate( aCrdCliente[2], M->LQ_CLIENTE, M->LQ_LOJA, Nil, ;
													 nTotPontos, @aLibera, Lj7T_Total(2) ))
				 Else
					aPremio := AClone(Crd240Resgate( "", M->LQ_CLIENTE, M->LQ_LOJA, Nil, ;
												 nTotPontos, @aLibera, Lj7T_Total(2) ))
			     EndIf
			EndIf
		
			 nTotPremio := 0


			For nX := 1 to Len(aPremio)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se for Self-Liquidate soma o valor³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aPremio[nX][2] == "2" .OR. aPremio[nX][2]=="3"
					If(aPremio[nX][5]<> 0)
						nTotPremio += aPremio[nX][5]
					Else
						nTotPremio += 0.01          
						aPremio[nX][5] = 0.01
					EndIf	
				EndIf
			 Next nX
		                                 
			 If nTotPremio > 0          
			    		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o Subtotal da Venda³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7T_Subtotal( 2, LJ7T_Subtotal(2) + nTotPremio)				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza o total da venda³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Lj7T_Total(2, Lj7T_Total(2) + nTotPremio)				

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄ--ÄÄ¿
				//³Atualiza Forma de pagamento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄ--Ù
				Lj7CondPg(	2	, M->LQ_CONDPG  , Nil, 	Nil, ;
							Nil	, Nil			, Nil, 	LJ7T_Subtotal(2), ;
							nOpc, .F.    , .T.,	.T. )


				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Retorna a tela de pagamentos para selecionar nova condicao de acordo com novo valor da venda ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				Return (.F.)
				EndIf	
		  	Else
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravacao dos itens do selfliquidate e Brinde no aSL2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 Lj7GrvPremio()
	      	EndIf	      	      	      
		EndIf    
    Else
    	Conout("30.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM + "  Sem Integracao com o CRD")
	EndIf    
EndIf
                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a Gaveta de Dinheiro  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGaveta
	AbreGaveta()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa antes da Trn TEF   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCCS     := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apos ser realizado a impressao do cupom TEF, eh gerado um  |
//³ arquivo para a sua reimpressao, exceto VISANET. Este       |
//³ arquivo deve ser apagado sempre que iniciar uma nova venda |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
L010DelImp()

If lLj7040
   ExecBlock("LJ7040",.F.,.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a Transacao TEF                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTef .AND. (lCartao .OR. (LjNfUsaTef(SM0->M0_CGC) .AND. lTEFFat)) .AND. cTipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO+";"+TEF_CLISITEF+";"+TEF_CENTROPAG

	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Inicio Transação TEF - S / S / ' + cTipTEF)
	EndIf

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Tratamento Parce                                             ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cOrcamen := SL1->L1_NUM
	aReb     := {}
	aParcTef := {}
	
	//Monta os array's para validação do tef
	LjMnReb(@aReb, @aParcTef)
	
	If cTipTef == TEF_CLISITEF
		If !lTefPed 
			oTEF:Operacoes("V", 		aReb, 	@lTemTefPend, 	@aTefBKP, ;
							cSeqTrans, 	NIL,	@aPgtos,		@aPgtosSint, ;
							@oPgtos, 	@oPgtosSint	)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Guarda a transacao TEF, logo após sua finalização, caso ³
			//³haja algum problema será possível exttorná-la.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LJTEFConfRW(cGetCliDir + "CLISITEF."+StrZero(oTEF:nIDTermina,3), .T., oTEF:cCupom, oTEF:cData, oTEF:cHora)
			lTefOk := oTef:lTefOk
		Else
   			lTefOk := lTefPed	
		EndIf
	ElseIf cTipTef == TEF_CENTROPAG  
		oTef:Operacoes(aReb)
		lTefOk := oTef:lTefOk	
	Else
		lTefOk := LOJA010T(	"V", 	Nil,	aReb, 	Nil, ;
							Nil, 	Nil, 	Nil	, 	Nil, ;
							Nil, 	Nil, 	Nil	, 	@lSemRede)
	EndIf
	
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Venda TEF - ' + If( ValType(lTefOK) == "L", If( lTefOK, 'S', 'N' ), lTefOk ))
	EndIf

	If !Valtype(lTefOk ) == "L"
		lTefOk := .F.
	ElseIf !lTefOk
		If cTipTef <> TEF_CLISITEF

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³HOMOLOGACAO: Enviar o desfazimento da operação TEF para impedir transações pendentes no Sitef³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TEF_lEnvDF()
	
				If !Empty(LOG_TEF)
					LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Envio Desfazimento TEF')
				EndIf
	
				If LOJA010T("F","D")
	
					If !Empty(LOG_TEF)
						LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Transação TEF não efetuada!')
					EndIf
	
					MsgAlert(STR0047) 	//"Transação TEF não efetuada!"
	
				EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar enviei o desfazimento, respeito as versoes anteriores do Sitef³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf !(SuperGetMV("MV_TEFVERS") == "03.00") .OR. SuperGetMV("MV_TEFMULT",,.F.)
				If !Empty(LOG_TEF)
					LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Envio Cancelamento TEF - ' + SuperGetMV("MV_TEFVERS") + ' / ' + ;
					       If( GetNewPar("MV_TEFMULT", .F.), 'S', 'N' ))
				EndIf
	
				If LOJA010T("F","N")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Antigamente esta função nao retornava verdadeiro ou falso ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(LOG_TEF)
						LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Transação TEF não efetuada!')
					EndIf
					MsgAlert(STR0047) 	//"Transação TEF não efetuada!"
				EndIf				
			EndIf
		EndIf    
	
	EndIf

	If !lTefOk
		If cTipTef == TEF_CLISITEF
	        lAchouSLG := LJVerifSLG()								// Verifica se existe registro na tabela SLG
			If lLOGTEF .AND. lAchouSLG
				If !Empty(SLG->LG_LOGTEF)
					RecLock("SLG",.F.)
					REPLACE SLG->LG_LOGTEF WITH "" 
					MsUnLock()
				Endif
			Else
			    cPath  := GetClientDir()
			    If File(cPath + "CLISITEF." + StrZero(oTEF:nIDTermina, 3) )
					FErase( cPath + "CLISITEF." + StrZero(oTEF:nIDTermina, 3) )
				EndIf
			Endif
        Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Foi colocado um parametro para determinar se o cliente utiliza ou nao esta pergunta ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !SuperGetMV("MV_TEFMANU",,.T.)
			aRet[1]	:= .F. 	
		Else
			If !lTemTEFPend
				If lSemRede
					aRet[1] := .F.
				Else
					aRet[1] := LojaOk(STR0011) 	//"Continua Manualmente?"
					lTefManual := aRet[1]
					If cTipTef == TEF_CLISITEF .AND. lTefManual
						oTEF:FinalTrn(0)
					EndIf
				EndIf
			Else
				aRet[1] 	:= .F.
				lTefManual 	:= aRet[1]
			EndIf
		EndIf			
		
		If !aRet[1]  
		   nValSubTot  := Lj7T_Subtotal(2) 
		EndIf
		
		If !Empty(LOG_TEF)
			LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Continua Manualmente - ' + If( aRet[1], 'S', 'N' ))
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o recalculo das tributacoes da venda nas seguintes situacoes:     ³
//³1. Caixa nao tem acesso para usar TEF									           ³
//³2. Sucesso na transacao TEF												           ³
//³3. Forma de pagamento dIferente de cartao de credito                      |
//³4. Pagamento em cartao e estacao nao utiliza TEF	- BOPS 147684			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lUsaTef .OR. lTefOk .OR. !lCartao .OR. lTefManual .OR. ( lCartao .AND. cTipTef == TEF_NAO_USADO )
	If !lRecebe .AND. lRecTrib .AND. cPaisLoc == "BRA"
		//Quando existir RESERVA com RETIRA manda o valor nValRes
		nValRes := IIf ( !lJob .AND. !lMVLjPdvPa .AND. nFatorRes < 1,( Lj7T_Total(2) - Lj7CalcFrete() ) * nFatorRes, nValRes )
		Lj7RecTrib(	@aVlrAcres, nDescOrc, nFreDesSeg, cLQFrete,;
					NIL,		lEmiteNf, nVlrAcrsFi, @aAcrFin,;
					nValRes )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o Log de Recuperacao, caso esteja habilitado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog1 .AND. lLog4 .AND. nHandle >= 0
	nSize 		:= FSeek( nHandle, 0, 2 )
	cRBuffer 	:= Space( nSize )
	
	FSeek( nHandle, 0, 0 )
	FRead( nHandle, @cRBuffer, nSize )
						
	cRBuffer := Encript( cRBuffer, 1 )
	If !("#TEF" $ cRBuffer)
		If lTefOk
			cRBuffer := cRBuffer + "#TEFS#"
		Else                                                       
			cRBuffer := cRBuffer + "#TEFN#"
		EndIf
	EndIf

	FSeek( nHandle, 0, 0 )
	FWrite( nHandle, Encript( cRBuffer, 0 ) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza a Impressao do Cheque. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(LjGetStation("IMPCHQ")) .AND. !Empty(LjGetStation("PORTCHQ"))
	LJ7ImpCH(@aImpCheque)
EndIf
		
If !lRecebe                       
	If lMVLJPDVPA
		lTemImpressao	:= .F.
		aAreaSL2		:= SL2->(GetArea())		
		
		DbSelectArea("SL2")
		DbSetOrder(1)
		If DbSeek(xFilial("SL2")+SL1->L1_NUM)
			While !EOF() .AND. (SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM) .AND. !lTemImpressao
				lTemImpressao := Empty(SL2->L2_ENTREGA) .OR. (SL2->L2_ENTREGA == "2")
				DbSkip()
			End              			
			RestArea(aAreaSL2)                				
		EndIf		
	EndIf                       
 
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa L1_TIPODES para não recalcular desconto na retaguarda LJGRVBATCH	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If lTemReserva .AND. ( !Empty(SL1->L1_TIPODES) .OR. (SL1->L1_TIPODES == "1"))
		RecLock("SL1",.F.)
		REPLACE SL1->L1_TIPODES WITH "" 
		MsUnLock()    	
    EndIf
	

	If lFiscal .AND. !lEmiteNF    
	    If cPaisLoc == "ARG" 
		    nRet := Lj7PegCupArg(nHdlECF, @cNumCupom)
		Else
			nRet := IfPegCupom( nHdlECF, @cNumCupom )
		EndIf
	 	If !Lj7VerCmd( nRet ) .AND. lVAssConc
	       aRet[1]  := .F.
		   aRet[2]  := " "
		   aRet[3]  := STR0110   //"Falha em pegar o numero do Cupom"
	    EndIf
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Para venda concomitante, ja pegou o numero do cupom na inclusao ³
	    //³do primeiro item da venda									   ³	    
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lVAssConc
            cNumCupom := PadR( StrZero(Val(cNumCupom),Len(cNumCupom)) , TamSx3("L1_DOC")[1] )
 		Else
            cNumCupom := PadR( StrZero(Val(cNumCupom)+1,Len(cNumCupom)) , TamSx3("L1_DOC")[1] )
		EndIf   
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Pega o numero do PDV                                         ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    nRet := IfPegPDV( nHdlECF, @cNumPdv )
	    If !Lj7VerCmd( nRet )
	       aRet[1]  := .F.
		   aRet[2]  := " "
		   aRet[3]  := STR0072   //"Falha em pegar o numero do PDV"
	    EndIf		
		If cPaisLoc <> "ARG"		
		   cSerie   := LjGetStation("LG_SERIE")
		Else 
		   cSerie   := Lj7SerArg()		
		EndIf   

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³VerIfica Se o Cupom Ja Foi Processado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF2->(DbSetOrder(1))
		If SF2->(DbSeek(xFilial("SF2")+cNumCupom+cSerie))
			aRet[1] := .F.
			aRet[2] := " "
			aRet[3] := STR0044 +SL1->L1_NUM+Chr(10)+ STR0045 +SL1->L1_DOC+SL1->L1_SERIE       //"Orcamento: " "DOC e SERIE ja existente no SF2: "	
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz a impressao do cupom fiscal                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "ARG"
				If cTipTef == TEF_CLISITEF .AND. lTefOk .AND. !lMVTELAFIN
					aRet[1] := LJVERADM( @lSemRede, lTefOk )
					If !aRet[1]
						lTefOK 	:= .F.
						lTemTEFPend := .T.
					EndIf
				EndIf

				If aRet[1] .AND. lTemImpressao

					
					If lR5 .AND. (SuperGetMv("MV_LJIMPGF",,.F.) .AND. SB1->B1_TIPO == SuperGetMV("MV_LJTPGAR",,"GE")) .AND. !lImpReserva
						nValRes += SL2->L2_VLRITEM
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Faz a impressao do Cupom Nao fiscal - CNF (comprovante da venda) no Caso de Garantia Estendida	 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
						LjMsgRun( STR0013,, {|| Lj7ImpCNF( Nil, Nil ) } ) //"Aguarde ... imprimindo o comprovante de venda ...."  
					Else
						nValRes += SL2->L2_VLRITEM
					EndIf		
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Trata os valores com reserva ³        
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nValRes > 0
						nFatorVen := Lj7FatRes(nValRes, SL1->L1_VLRLIQ + SL1->L1_DESCONT)[1]
						nFatorRes := Lj7FatRes(nValRes, SL1->L1_VLRLIQ + SL1->L1_DESCONT)[2]
					EndIf
					While .T.
						LjMsgRun( STR0012,, {|| (aRet := Lj7ImpCF(	lTefOk    	, cNumCupom	, cNumPdv		, cMsgResg	,;
																	aVlrAcres 	, cLQFrete  , nVlrAcrsFi	, lCartao	,;
																	@aSitTrib	, nFatorRes , nFatorVen 	, aTaxJuros )) } ) 	//"Aguarde ... Imprimindo o cupom fiscal ...."
						lErroCF := !aRet[1]
						If lErroCF
							If !Empty(aRet[3])                   // ""Atencao!" ### "Tentar imprimir novamente?" ### "&Sim" "&Não" ### "Impressora não responde!"
								cMsg := aRet[3] + CTRL + STR0050
							Else
								cMsg  := STR0050
							EndIf
 
							If Aviso(STR0031,cMsg,{STR0051,STR0052},,STR0049) == 1 // ""Atencao!" ### "Sim" ### "Nao" ### "Impressora nao responde!"
								Loop
							EndIf 
						Else
							lCupFiscal := .T.
						EndIf
						Exit	
					End
				EndIf		
	    	Else		
				If aRet[1]
					LjMsgRun( STR0012,, {|| (aRet := Lj7ImpCFArg()) } ) //"Aguarde ... imprimindo o cupom fiscal ...." 
				 	lErroCF := !aRet[1] 
					If lErroCF .AND. cPaisLoc == "ARG" 
						cDoc := aRet[2][1]
						cPdv := aRet[2][2]
				   	EndIf 
				EndIf
			EndIf
		EndIf                          	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna o Contador de Cupom Fiscal  ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjNfPafEcf(SM0->M0_CGC) .AND. lCupFiscal
			nRet := IFStatus(nHdlECF, "35", @cContDoc)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Não possui emissão de Cupom Fiscal mas precisa guardar o PDV onde finalizou o orçamento  ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If (lMVLJPDVPA .AND. !lTemImpressao)		
			aRet[2] := {"",cNumPdv}
		EndIf
	EndIf	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza o(s) Recebimento Nao-Fiscal e a Autenticacao do(s) documento(s) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!lUsaTef) .OR. (lUsaTef .AND. !lCartao) .OR. ;
		(lUsaTef .AND. lCartao .AND. ( lTefOk .OR. lTefManual ) )
	
		For nI := 1 To Len(aTitulo)
	
			If !File( cGetCliDir+"SIGALOJA.INI" )
				WritePProString("Recebimento Titulos", "Totalizadores", "01", cGetCliDir+"SIGALOJA.INI")
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³VerIfica se existe o PE Lj7019, atraves do qual podera ser realizada³
			//³a impressão de um comprovante de pagamento do título.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lLj7019                                            
				xRet := ExecBlock( "LJ7019",.F.,.F.,{cTotRecNFis, aTitulo[nI][10], &(SuperGetMV("MV_NATRECE")), nI} )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso ocorra algum problema na impressão do comprovante o PE   ³
				//³poderá retornar .F. e a gravação do recebimento será abortada.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(xRet) == "L"
					lRet := xRet
				EndIf
			EndIf
		Next nI

	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao dos dados (SL1, SL2 e SL4) #DADOSOK#³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRecebe 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando for recebimento via transacao TEF a gravacao so   ³
	//³ podera ser feita se a transacao foi efetuada com sucesso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaTef .AND. lCartao
		If lTefOk .OR. lTefManual
			LJGrvRec(aPgtos)
		Else
			//"Transação Tef não concluída. Não será possível efetuar o Recebimento!"
			//"Atencao!"
			MsgStop(STR0075, STR0031)
		EndIf				
	Else
		If LJAnalisaLeg(35)[1]
			dbSelectArea("SFI")
			dbSetOrder(1)
			
			If !dbSeek(xFilial("SFI") + DtoS(dDatabase) + LJGetStation("PDV"))
				LJGrvRec(aPgtos)
			Else
				LJMsgLeg(LjAnalisaLeg(35))
			EndIf
		Else
			LJGrvRec(aPgtos)
		EndIf		
	EndIf                   
	lRet := .T.	
Else
	If aRet[1]	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa o numero do COO, do PDV e da Serie                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA" .OR. (cPaisLoc <> "BRA" .AND. lFiscal)

			//ÚÄÄÄÄÄ¿
			//³Cupom³
			//ÀÄÄÄÄÄÙ
		    If !lEmiteNF .AND. lTemImpressao
				cDoc 	:= aRet[2][1]
				cPdv	:= aRet[2][2]
				If cPaisLoc <> "ARG"
				   cSerie 	:= LjGetStation("LG_SERIE")				   				
				Else   
				   cSerie   := Lj7SerArg()
				EndIf   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nota - A numeracao da Nota/Serie sera atribuida pela funcao LJGRVTUDO()³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else                		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Salva PDV para sinalizar que orcamento foi importado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If lMVLJPDVPA 
					cPdv	:= aRet[2][2]
				Else
				    cPdv    := ""
				EndIf
			    cDoc    := ""
				cSerie  := ""			    
			EndIf	
		Else
			If cPaisLoc == "ARG" .AND. !lFiscal
				cSerie := Lj7SerArg()
			EndIf  	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Controle de Formularios       ³
			//³Obter numero e serie do formulario informado ³
			//³pelo usuario no inicio da venda.             ³
			//³                                             ³
			//³Paises: Chile/Colombia  - F1CHI              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCFolLocR5 
				lNumcFis := .F.
				If !Empty(cDocFo) .AND. LjGRecFo() > 0
					cDoc := cDocFo
					nRecnoSFP := LjGRecFo()
   					LjxDadosFo(nRecnoSFP,NIL,NIL,NIL,@cSerie)
				EndIf				
			EndIf		
			 			
		EndIf   

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao do SL1                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aSL1, { "L1_NUM"    ,SL1->L1_NUM } )
		aAdd( aSL1, { "L1_DOC"    ,cDoc } )
		
		If lNumcFis
			aAdd( aSL1, { "L1_NUMCFIS",cDoc } )
		EndIf
		aAdd( aSL1, { "L1_PDV"    ,cPdv } )
		aAdd( aSL1, { "L1_SERIE"  ,cSerie } )
		aAdd( aSL1, { "L1_TIPO"   ,"V" } ) 
		aAdd( aSL1, { "L1_OPERADO",xNumCaixa() } )                
		aAdd( aSL1, { "L1_EMISNF" ,dDataBase } )
		
		aAdd( aSL1, { "L1_LOJA" ,SL1->L1_LOJA } )
		
		If SL1->(FieldPos("L1_CONTDOC")) > 0
			aAdd( aSL1, { "L1_CONTDOC", cContDoc} )       			         
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja SP/SC(Joinville), e trabalhe com a NF Paulista,³
		//³ grava o CGC no campo L1_CGCCLI                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjAnalisaLeg(30)[1] .OR. LjAnalisaLeg(46)[1]
			If SL1->(FieldPos("L1_CGCCLI")) > 0	
				If Type("M->LQ_CGCCLI") <> "U"	.AND. LJ7DImpCpf()
					Aadd(aSL1,{ "L1_CGCCLI" , IIf(!Empty(M->LQ_CGCCLI) ,M->LQ_CGCCLI ,SA1->A1_CGC) } )					
				EndIf
			EndIf
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se Existir o Campo L1_NumMov,Grava o Numero do Ultimo Movimento do SLW ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If SL1->(FieldPos("L1_NUMMOV"))>0 .AND. !nModulo == 5
			AAdd( aSL1, { "L1_NUMMOV", LJNumMov()} )	
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os campos L1_EMISSAO e L1_EMISNF     ³
		//³se a database do sistema for dIferente da data³
		//³cronologica da impressora                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If lFiscal .AND. lTemImpressao
			nRet := IfStatus( nHdlECF, '2', @cRetorno )
			If nRet == 0 .AND. (CtoD(cRetorno) <> dDataBase)
				aAdd( aSL1, { "L1_EMISSAO" ,dDataBase } )		
				aAdd( aSL1, { "L1_EMISNF" ,dDataBase } )						
		    	lAterSl2 := .T.
		    EndIf
		EndIf		
        
		If cPaisLoc == "BRA" .OR. (cPaisLoc <> "BRA" .AND. lFiscal)
		    If lEmiteNF .AND. lTemImpressao
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ emite NF  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd( aSL1, { "L1_IMPRIME","2S" } ) // 1-Cupom | 2-Nota | 3-Cupom de Venda | 4-Nao Imprimir		    
		    Else  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ emite cupom  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd( aSL1, { "L1_IMPRIME","1S" } ) // 1-Cupom | 2-Nota | 3-Cupom de Venda | 4-Nao Imprimir
			EndIf	
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 Chile/ Colombia.                            ³
			//³Se LjProfile(28) == .T. então grava no campo L1_IMPRIME =³
			//³4S nao imprime.                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If GetRpoRelease("R5") .AND. LjProFile(28) .AND. cPaisLoc$"CHI|COL"
				aAdd( aSL1, { "L1_IMPRIME","4S" } ) // 1-Cupom | 2-Nota | 3-Cupom de Venda | 4-Nao Imprimir
		    Else
				aAdd( aSL1, { "L1_IMPRIME","2S" } ) // 1-Cupom | 2-Nota | 3-Cupom de Venda | 4-Nao Imprimir
			EndIf
		EndIf

	    If CrdXInt() 
	       If SL1->(FieldPos("L1_CONTRA")) > 0
	          aAdd( aSL1, { "L1_CONTRA", cContrato })  
	          
	          Conout("31.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " adiciona CONTRATO no array SL1. " )
	                    
	       EndIf   
	       
	       If SL1->(FieldPos("L1_FORCADA")) > 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controlar se a venda foi off-line (1) ou uma venda on-line (2) - WebService³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		      If lForcada
			     aAdd( aSL1, {"L1_FORCADA", Str(FORCADA,1) } )
			     
			     Conout("32.LOJA701C - Lj7GrvVenda - " +;
		     	   " Orcamento: " +  M->LQ_NUM +;
	               " Contrato : " + If (Empty(cContrato), "", cContrato) +;		
	      		   " adiciona L1_FORCADA array SL1. " )
			     
			     
			     If SL1->(FieldPos("L1_CGCCART")) > 0 
			        If Empty(aCrdCliente[1]+aCrdCliente[2]) .AND. M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD          
			           aCrdCliente  := AClone(CrdInfClie(M->LQ_CLIENTE, M->LQ_LOJA))
			        EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava no campo L1_CGCCART o Numero do CGC/CPF ou Numero do Cartao do Cliente, o que tiver sido informado.  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    AADD( aSL1, {"L1_CGCCART", If(!Empty(aCrdCliente[1]), aCrdCliente[1], aCrdCliente[2]) } )
				    
				    	Conout("33.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
 		            	" Cliente+Loja : " + M->LQ_CLIENTE+M->LQ_LOJA +;
	               		" CrdCliente : " + If (Empty(cContrato), "", cContrato) +;		
	               		" L1_CGCCART: " +  If(!Empty(aCrdCliente[1]), aCrdCliente[1], aCrdCliente[2])+;
	               		" Preenche aSL1(L1_CGCCART) . " )
				    
			     EndIf
		      Else
	    	        Conout("34.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
		            " Cliente+Loja : " + M->LQ_CLIENTE+M->LQ_LOJA +;
               		" Contrato: " + If (Empty(cContrato), "", cContrato) +;		
      		   		" Preenche aSL1(FORCADA)=NAOFORCADA e  aSL1(CGCCART)= " )

		      
			     aAdd( aSL1, {"L1_FORCADA", Str(NAOFORCADA,1) } )
			  EndIf   
		   EndIf
        Else
    		Conout("35.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM + "  Sem Integracao com o CRD")   
	    EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando os valores totais da venda, % em juros e CC      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If (lMvLjJurCC) .AND. (Len(aTaxJuros) > 0)
    		aAdd( aSL1, {"L1_JUROS" , aTaxJuros[1] + SL1->L1_JUROS } ) 
	    	aAdd( aSL1, {"L1_VALBRUT", aTaxJuros[2] + SL1->L1_VLRTOT } ) 
	    	aAdd( aSL1, {"L1_VLRLIQ", aTaxJuros[2] + SL1->L1_VLRLIQ } )	    	
	    	aAdd( aSL1, {"L1_CARTAO", aTaxJuros[2] + SL1->L1_CARTAO } )  
	    	aTaxJuros[1] := 0
	    	aTaxJuros[2] := 0
	    EndIf                                                             

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao do SL2                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2")
		DbSetOrder(1)
		DbSeek(xFilial("SL2") + SL1->L1_NUM)
		nRecnoSL2  := Recno()         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valor para dar baixa no Lay-Away  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOutros    := SL1->L1_OUTROS  	
		While !EOF() .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM

			aSL2 := {}
			If nPosStTrib > 0 .AND. Len(aSitTrib) > 0
				nPos := aScan( aSitTrib,{|x| x[1]== SL2->L2_ITEM+SL2->L2_PRODUTO }) 
				If nPos > 0 
					Lj7AjustSt(@aSitTrib[nPos][2]) 
					aAdd( aSL2, { "L2_SITTRIB",aSitTrib[nPos][2]} )
				EndIf	
            EndIf 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os dados da SL2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Lj7GeraSL( "SL2", aSL2 )	  
			
			aSL2 := {}
			aAdd( aSL2, { "L2_VENDIDO", 	"S" } )	// Gravar como "S" somente quando !Empty(L1_DOC)
			aAdd( aSL2, { "L2_DOC",  		cDoc } )
			aAdd( aSL2, { "L2_SERIE", 		cSerie } )
			aAdd( aSL2, { "L2_PDV", 		cPdv } ) 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os campos L2_EMISSAO e L1_EMISNF     ³
			//³se a database do sistema for dIferente da data³
			//³cronologica da impressora                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAterSl2
				aAdd( aSL2, { "L2_EMISSAO",	dDataBase } ) 			
			EndIf
            

			If !Empty(SL2->L2_RESERVA) .AND. !lMVLJPDVPA
				aAdd( aReservas, { SL2->L2_RESERVA, SL2->L2_PRODUTO, SL2->L2_LOCAL } )
			EndIf	     
		  
		    If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3" .AND. SL2->(FieldPos("L2_SOLCOM")) > 0 
				aAdd( aSL2, { "L2_SOLCOM",	SL2->L2_SOLCOM } )
			Endif
		    
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Cartao fidelidade 			³
			//³Gravacao dos campos especificos para	recarga ³			
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If lLjcFid .AND. LaFunhProd(SL2->L2_PRODUTO)                          			 			
			 	aAdd( aSL2, { "L2_PRODUTO", 	SL2->L2_PRODUTO } ) 
				aAdd( aSL2, { "L2_NUMCFID", 	SL2->L2_NUMCFID } ) 
				aAdd( aSL2, { "L2_DTSDFID", 	SL2->L2_DTSDFID } ) 
				aAdd( aSL2, { "L2_VLRCFID", 	SL2->L2_VLRCFID } )			
				
				lRecFid		:= .T.
				cLojaFid	:= SL1->L1_LOJA
				cNumFid 	:= SL2->L2_NUMCFID 
				dDataFid 	:= SL2->L2_DTSDFID
				nValRecFid 	:= SL2->L2_VLRCFID		
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Recarga do cartao fidelidade processada: ³				
				//³B - Via processo batch (LJGRVBATCH)      ³
				//³W - Via WebService(LJCCARFID) 		    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If  (nModulo == 23) .OR. (nModulo ==12 .AND. lMvLjPdvPa)										
					If Ca280CkWs ()                                          
						//W - Via WebService(LJCCARFID)                 
						aAdd( aSL2, { "L2_PROCFID", "W" } )										
						lProcFidWs := .T.				
					Else
						//B - Via processo batch (LJGRVBATCH)       
						aAdd( aSL2, { "L2_PROCFID", "B" } )				
						lProcFidWs := .F.				
					EndIf						
				ElseIf nModulo ==12 .AND. !lMvLjPdvPa 
					//B - Via processo batch (LJGRVBATCH)
					aAdd( aSL2, { "L2_PROCFID", "B" } )
					lProcFidWs := .F.				
				EndIf
			EndIf			
		
		
		
			DbSelectArea("SL2")
			DbSkip()
		End

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta as reservas qdo necessario                            ³
		//³ O SC0 esta sendo deletado aqui pq a B2AtuComD2 faz a atualiza³
		//³ cao do SB2->B2_RESERVA mas nao mata o SC0                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aReservas ) .AND. !lMVLJPDVPA
			DbSelectArea( "SC0" )
			DbSetOrder( 1 ) // filial + numero + produto + local

			For nX := 1 To Len( aReservas )
				If DbSeek( xFilial( "SC0" ) + aReservas[nX][1] + aReservas[nX][2] + aReservas[nX][3] )
					BEGIN TRANSACTION 
				
					    RecLock( "SC0", .F. )
						DbDelete()
						MsUnlock()        
					
					END TRANSACTION
				EndIf
			Next nx
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao do SL4 somente se nao for orcamento gerado de um pedido ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( SL1->L1_FILRES ) .AND. Empty( SL1->L1_ORCRES )  .AND. (cTpGeraGdp == GDP_NO) 
		         
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Teve abatimento total no valor da venda (PIS/COFINS/CSLL)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aPgtos ) == 1 .AND. Empty( aPgtos[01,01] ) .AND. aPgtos[01,02] == ( LJPCCRet() + If( LJ220AbISS(), MaFisRet( , 'NF_VALISS' ), 0 ) )
				lAbtoAll := .T.
			EndIf
		
			// Verifica se existem pagamentos em Vale Presente e adiciona mais linhas à aPgtos neste caso
			For nX := 1 to Len( aPgtos )
				If Type( "aPgtos[nX][4][4]" ) == "A"
					For nY := 2 to Len( aPgtos[nX][4][4] )
						aAdd( aPgtos, aClone( aPgtos[nX] ) )
						aPgtos[Len(aPgtos)][2]		:= aPgtos[nX][4][4][nY][2]
						aPgtos[Len(aPgtos)][4][4]	:= aPgtos[nX][4][4][nY][1]
					Next nY
					
					aPgtos[nX][2]		:= aPgtos[nX][4][4][1][2]
					aPgtos[nX][4][4]	:= aPgtos[nX][4][4][1][1]
				EndIf
			Next nX
			For nX := 1 to Len( aPgtos )			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o valor da parcela quando o troco nao esta habilitado. Nao permite gerar parcela com valor zero³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lHabTroco                                                                                               
					nVlrParc  := aPgtos[nX][2]	   				
				Else
					nVlrParc  := Round(Max(aPgtos[nX][2] - IIf(aPgtos[nX][6] <> nMoedaCor, xMoeda( nVlrTroco, nMoedaCor, aPgtos[nX][6], dDatabase ), nVlrTroco), 0), MsDecimais(aPgtos[nX][6]))
				EndIf
			    				
				If ( aPgtos[nX][2] <> 0 .AND. nVlrParc <> 0 )
					aAdd( aSL4, {} )
					aAdd( aSL4[Len( aSL4 )], { "L4_FILIAL",xFilial( "SL4" ) } )
					aAdd( aSL4[Len( aSL4 )], { "L4_NUM",	SL1->L1_NUM	} )
					aAdd( aSL4[Len( aSL4 )], { "L4_DATA",	If( lAbtoAll, dDataBase, aPgtos[nX][1] ) } )

					If IsMoney(aPgtos[nX][3]) .OR. aPgtos[nX][3] == "VA"
						If cPaisLoc == "BRA"					
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Utilizado para a gravacao de troco em qualquer	 |
							//³ numerario										 |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aAdd( aSL4[Len( aSL4 )], { "L4_VALOR", nVlrParc } )
						Else 
							If lR6
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Nao gera troco quando aPgtos conter somente dinheiro  |
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ													
								If Len(aPgtos) > 1 .OR. !IsMoney(aPgtos[1][3])						
									nVlrTrcAux := Round(xMoeda(nVlrTroco	, nMoedaCor	, aPgtos[nX][6]	, dDatabase	,;
														MsDecimais(aPgtos[nX][6])+1),MsDecimais(aPgtos[nX][6]))								
								EndIf							
							Else
								nVlrTrcAux := Round(xMoeda(nVlrTroco	, nMoedaCor	, aPgtos[nX][6]	, dDatabase	,;
													MsDecimais(aPgtos[nX][6])+1),MsDecimais(aPgtos[nX][6]))
							EndIf
							aAdd( aSL4[Len(aSL4)], { "L4_VALOR", 	aPgtos[nX][2] - nVlrTrcAux } )				
						EndIf

						nVlrTroco -= If( nVlrTroco > 0, Lj7T_Troco( 2 ), 0 )
					Else
						aAdd( aSL4[Len( aSL4 )], { "L4_VALOR", 	If( lAbtoAll, 0, aPgtos[nX][2] ) } )
					EndIf

					aAdd( aSL4[Len( aSL4 )], { "L4_FORMA",	If( lAbtoAll, cMVSimb1, aPgtos[nX][3] ) } )
				
					If !(IsMoney(aPgtos[nX][3])) .AND. Empty(SL1->L1_FILRES) .AND. Empty(SL1->L1_ORCRES) .AND.;
						!lLayAway
						
						If Trim(aPgtos[nX][3]) == "CH"
							aAdd( aSL4[Len( aSL4 )], { "L4_ADMINIS",	aPgtos[nX][4][04] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_NUMCART",	aPgtos[nX][4][07] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_AGENCIA",	aPgtos[nX][4][05] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_CONTA",	aPgtos[nX][4][06] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_RG",		aPgtos[nX][4][09] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_TELEFON",	aPgtos[nX][4][10] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_COMP",	aPgtos[nX][4][08] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_TERCEIR",	aPgtos[nX][4][12] } )
							aAdd( aSL4[Len( aSL4 )], { "L4_NOMECLI",	aPgtos[nX][4][14] } )
						Else
							If !lAbtoAll
								If Len(aPgtos[nX][4]) > 4
									If (Alltrim(aPgtos[nX][3]) $ _FORMATEF) .AND. (cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + TEF_DISCADO) .AND. lUsaTEF
 										If SL1->(FieldPos("L1_TEFBAND")) > 0
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³Primeiro faz comparacao entre administradora informada e bandeira da administradora³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 											cAdminis := LJ7ConfAdm( aPgtos[nX][4][5], aTefDados[1][18] )
 											If !( aTefDados[1][18] $ cAdminis )
												//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
												//³Se retorno for diferente, faz comparacao entre administradora informada e administradora retornada³
												//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 												cAdminis := LJ7ConfAdm( aPgtos[nX][4][5], aTefDados[1][8] )
 											EndIf
 										Else
 											cAdminis := LJ7ConfAdm( aPgtos[nX][4][5], aTefDados[1][8] )
 										EndIf
									ElseIf (Alltrim( aPgtos[nX][3] ) $ _FORMATEF) .AND. cTipTef == TEF_CLISITEF .AND. lUsaTEF
										For nY := 1 To Len(oTef:aRetCartao)
											If oTef:aRetCartao[nY]:DENTRADA == aPgtos[nX][1]	.AND. ;
														oTef:aRetCartao[nY]:NVLRENTRADA == aPgtos[nX][2] .AND. ;
														( AScan(aUsado , {|x| x[1] == nY } ) == 0 )
														
												cAdminis  := LJ7ConfAdm( aPgtos[nX][4][5], oTef:aRetCartao[nY]:cDescAdm , .F. , aPgtos[nX][_FORMAPGTO])
												AADD(aUsado	, {nY})
												Exit
											EndIf								
										Next nY 
										//Caso o Tef Tenha sido cancelado matem a admnistradora do Apagtos
										If Empty(AllTrim(cAdminis) ) 
											cAdminis  := aPgtos[nX][4][05]	
										EndIf
									Else
										cAdminis  := aPgtos[nX][4][05]
									EndIf
									aAdd( aSL4[Len( aSL4 )], { "L4_ADMINIS",	cAdminis } )
									If lLjDespa 
										If aPgtos[nX][4][10] .AND. aPgtos[nX][4][12] > 0
											aAdd( aSL4[Len( aSL4 )], { "L4_DESPRC",	aPgtos[nX][4][12] } ) 
									   	EndIf
										aAdd( aSL4[Len( aSL4 )], { "L4_BANPRC",		aPgtos[nX][4][11] } ) 																
									EndIf
								EndIf
								
						    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Grava o valor do acrescimo separado da parcela ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")
							    	If SL4->(FieldPos("L4_ACRSFIN")) > 0 
								   		aAdd( aSL4[Len( aSL4 )], { "L4_ACRSFIN", aPgtos[nX][9] } ) 
									Endif
								Endif								
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Release 11.5 - Cartao Fidelidade     ³
								//³Armazenar numero do cartao fidelidade³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
								If Len(aPgtos[nX][4]) > 0 .AND. lLjcFid .AND. AllTrim(aPgtos[nX][3]) = "FID" 																
									cLojaFid	:= SL1->L1_LOJA 
									cNumFid		:= aPgtos[nX][4][1]                             									
									nValFid 	:= aPgtos[nX][2]
									lRecFid		:= .F.
									
									aAdd( aSL4[Len( aSL4 )], { "L4_NUMCFID",	cNumFid } )		
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Recarga do cartao fidelidade processada: ³				
									//³B - Via processo batch (LJGRVBATCH)      ³
									//³W - Via WebService(LJCCARFID) 		    ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ											
									If  (nModulo == 23) .OR. (nModulo ==12 .AND. lMvLjPdvPa)																								
										If Ca280CkWs ()                         
											//W - Via WebService(LJCCARFID)
											aAdd( aSL4[Len( aSL4 )], { "L4_PROCFID", 	"W"} )
											lProcFidWs := .T.													
										Else
											//B - Via processo batch (LJGRVBATCH)
											aAdd( aSL4[Len( aSL4 )], { "L4_PROCFID", 	"B"} )
											lProcFidWs := .F.
										Endif						
									ElseIf nModulo ==12 .AND. !lMvLjPdvPa       
										//B - Via processo batch (LJGRVBATCH)
										aAdd( aSL4[Len( aSL4 )], { "L4_PROCFID", 	"B"} )
										lProcFidWs := .F.
									EndIf	
								EndIf								
								
								If Len(aPgtos[nX][4]) > 3
									cNumCart := ""

									If AllTrim(aPgtos[nX][3]) == "VP"
										cNumCart := aPgtos[nX][4][04]
									ElseIf !Empty(aPgtos[nX][4][04])  
										If Len(AllTrim(aPgtos[nX][4][04]))	>= 10
											//Armazena numero do cartao conforme permitido no padrao de seguranca PCI(6 primeiros + 4 ultimos numeros do cartao)
											cNumCart := Trim(SubStr(aPgtos[nX][4][04],1,6))
										
											If !Empty(SubStr(aPgtos[nX][4][04],7,Len(Trim(aPgtos[nX][4][04]))-10))
												cNumCart += EnCript( SubStr(aPgtos[nX][4][04],7,Len(Trim(aPgtos[nX][4][04]))-10),0)
											EndIf
											
											cNumCart += Trim(SubStr(aPgtos[nX][4][04],Len(Trim(aPgtos[nX][4][04]))-3,4))
										Else
										    cNumCart := Trim(aPgtos[nX][4][04])	
										EndIf
									EndIf								
									aAdd( aSL4[Len( aSL4 )], { "L4_NUMCART",	cNumCart } )													
								EndIf
								
								//Grava o banco associado ao cartao de credito								
								If cPaisLoc == "BOL" .AND. Len(aPgtos[nX][4]) >= 8 .AND. SL4->(FieldPos("L4_BCOCART")) > 0
									aAdd( aSL4[Len( aSL4 )], { "L4_BCOCART",	aPgtos[nX][4][8] } )
								EndIf

								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Faz tratamento quando usa adm financeira e usa Paf para gravar no sl4³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If Trim(aPgtos[nX][3]) $ "CC|VA|CO|CD|FI" .AND. lMVLJPDVPA
									SAE->( DbSetOrder( 1 ) )
									If SAE->( DbSeek( xFilial( "SAE" ) + SubStr( aPgtos[nX][4][05],1,3 ) ) )
										nPos	:= aScan( aSL4[nX], { |x| Alltrim( Upper( x[1] ) ) == "L4_DATA" } )
										dData	:= 	LJCalcVenc(.T., aPgtos[nX][1]) 
										If nPos > 0
											aSL4[nX][nPos][2] := dData
										Else
											aAdd( aSL4[Len( aSL4 )], { "L4_DATA",	dData } )
										EndIf
									EndIf


								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Se for Financiamento, verIfica se deve somar dias no vencimento³
								//³conforme informado no cadastro da administradora financeira    ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								ElseIf Trim(aPgtos[nX][3]) == "FI"
									SAE->( DbSetOrder( 1 ) )
									If SAE->( DbSeek( xFilial( "SAE" ) + SubStr( aPgtos[nX][4][05],1,3 ) ) )
										nPos	:= aScan( aSL4[nX], { |x| Alltrim( Upper( x[1] ) ) == "L4_DATA" } )
										If nPos > 0
											aSL4[nX][nPos][2]	:= aPgtos[nX][1] + SAE->AE_VENCFIN
										Else
											aAdd( aSL4[Len( aSL4 )], { "L4_DATA",	aPgtos[nX][1] + SAE->AE_VENCFIN } )
										EndIf
									EndIf
								EndIf

							EndIf
						EndIf
					EndIf
				
					If cPaisLoc <> "BRA"
						aAdd( aSL4[Len( aSL4 )], { "L4_MOEDA", 	aPgtos[nX][_MOEDA] } )   
					EndIf
				ElseIf IsMoney(aPgtos[nX][3]) .OR. aPgtos[nX][3] == "VA"
					nVlrTroco -= If( nVlrTroco > 0, Lj7T_Troco( 2 ), 0 )				   
				EndIf
				cAdminis := Space(TamSX3("L4_ADMINIS")[1])
			Next nX

			nCont := 1
			DbSelectArea("SL4")
			DbSetOrder(1)
			DbSeek( xFilial("SL4") + SL1->L1_NUM)
			While !Eof() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial("SL4") + SL1->L1_NUM .AND. Empty(SL4->L4_ORIGEM)			
				If nCont <= Len(aSL4)
			    	Lj7GeraSL( "SL4", aSL4[nCont] )
			 	Else            
 					Begin Transaction 	 	

			 		RecLock("SL4",.F.)
			 		DbDelete()
			 		MsUnlock()

			 		End Transaction 
			 	EndIf
		    	SL4->(DbSkip())
				nCont ++
			End
			For nX := nCont to Len(aSL4)
				Lj7GeraSL( "SL4", aSL4[nCont], .T. )
			Next nX
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava informações referentes ao Consumidor Final - Argentina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "ARG" .AND. aDadosCF[7]
			aAdd( aMAD, { "MAD_FILIAL",xFilial("MAD") })
			aAdd( aMAD, { "MAD_CODEND",aDadosCF[5] })	
			aAdd( aMAD, { "MAD_END"   ,aDadosCF[6] })	
			Lj7GeraSL( "MAD", aMAD, .T., .T.)
			
			aAdd( aSLS, { "LS_FILIAL" ,xFilial("SLS") } )
			aAdd( aSLS, { "LS_SERIE"  ,cSerie } )
			aAdd( aSLS, { "LS_DOC"    ,cDoc } )
			aAdd( aSLS, { "LS_TIPO"   ,"N" } )
			aAdd( aSLS, { "LS_DOCCF"  ,aDadosCF[1] } )
			aAdd( aSLS, { "LS_TPDOCCF",aDadosCF[2] } )
			aAdd( aSLS, { "LS_TIPOCI" ,aDadosCF[3] } )
			aAdd( aSLS, { "LS_CLIECF" ,aDadosCF[4] } ) 
			aAdd( aSLS, { "LS_CODEND" ,aDadosCF[5] } )
			Lj7GeraSL( "SLS", aSLS, .T., .T.)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa o Lay-Away - POR|EUA                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cPaisLoc$"EUA|POR" .OR. cPaisLoc$"MEX|COL" .OR. lR6  )  .AND. lLayAway
           nPosLay       := Ascan(aPosCpoDet,{|x| AllTrim(x[1]) == "LR_NUMLAY"}) 	// Posicao do numero do Lay-Away
           nPosItLay     := Ascan(aPosCpoDet,{|x| x[1] == "LR_ITEMLAY"})	        // Posicao do item do Lay-Away		
		   SL2->(DbSetOrder(1))		
		   SL2->(DbGoto(nRecnoSL2))	          			  		
		   For nX := 1 to Len(aCols)
	          If (aCols[nX][Len(aCols[nX])])
		         Loop
	          EndIf		      
			  If nPosLay > 0 .AND. nPosItLay > 0 .AND. !Empty(aColsDet[nX][nPosLay])
				 a800BxLay(aColsDet[nX][nPosLay],aColsDet[nX][nPosItLay],nX)  
				 lCompensa  := .T.
				 If Ascan(aNumLay,PadR(aColsDet[nX][nPosLay],nTamE1_NUM)) == 0
				    Aadd(aNumLay,PadR(aColsDet[nX][nPosLay],nTamE1_NUM)) 
				 EndIf   				 
				 nTotalItem  += aCols[nX][nPosVlItem] 
			  EndIf
	          SL2->(DbSkip())			  
		   Next nX
		EndIf				    				

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz a troca automatica da serie do checkout de acordo com a tabela SL6.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjAltSerie( cEstacao, cDoc )

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Confirmacao da transacao integrada ao SIGACRD                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   		   		   
		If CrdxInt() 
	   	   If !Empty(cContrato)
		   
		   
     		  Conout("36.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	               " Total : " + Str(Lj7T_Total(2)) +;
	      		   "  Chama a funcao AprovCrd " )
		   
		      aRetCrd := AClone(Lj7AprovCRD( "2"   ,cContrato  ,Lj7T_Total(2)  ,@lConfCRD  ,;
		                                      NIL   ,NIL        ,NIL            ))            
	          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	          //³Se nao confirmar a transacao de credito, cancela                  ³
	          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   			                                      
		      If !lConfCRD          
		      
		      	   Conout("37.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Retorno de lConfCRD = Falso " )

		      
		         DbSelectArea("MA7")
	             DbSetOrder(1)
	             If DbSeek(xFilial("MA7")+SL1->L1_CLIENTE+SL1->L1_LOJA) .AND. (!Empty(MA7->MA7_CONTRA) .OR. !Empty(cContrato))
	                If !Empty(MA7->MA7_CONTRA)		   
	                   cContrato  := MA7->MA7_CONTRA
	                EndIf
		            
            	   Conout("38.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " chama a funcao LJ7AprovCRD param1=3 " )

		            
		            aRetCrd    := AClone(Lj7AprovCRD( "3"   ,cContrato  ,Lj7T_Total(2)  ,NIL   ,;
		         								       NIL   ,NIL       ,NIL             ))            		   
		            MsgAlert(STR0069 + CTRL + ;   //"Nao foi possivel confirmar a transacao de credito! "     
		                     STR0070 + CTRL + ;   //"Favor reter o cupom e gerar uma Nota de Devolucao ou cancelar a venda atraves da rotina "    
		                     STR0071)             //"de cancelamento de cupom(LOJA140)."                    
		         EndIf   
		      Else
		         Conout("39.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Transacao confirmada " )

		      EndIf      
		      
		   EndIf   		                                      
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³Cancela o contrato caso nao seja associado a venda                ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			   	
	       If Len(aContraTmp) > 0
	       	
 	    	  Conout("40.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Chama a funcao CRDATUPEND " )
	
	       
	          CrdAtuPend( "SL1"   ,10    ,aContraTmp,.F.    ,;
	                      .F.     )
	       else
  	    	  Conout("41.LOJA701C - Lj7GrvVenda - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " aContraTmp <= 0 " )

	       EndIf		   
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³Inicializar aCrdCliente e cContrato apos gravacao da venda 	³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	       Lj7SetCRDClie(.T.)
		Else
    		Conout("42.LOJA701C - Lj7GrvVenda - Orcamento: " +;
    		If( Empty(M->LQ_NUM), "", M->LQ_NUM) + "  Sem Integracao com o CRD")
		EndIf		
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Atualiza o status do(s) Vale(s) Compra(s) caso o cliente tenha usado no pagamento³
	    //³Esta rotina funciona se o parametro para MV_LJUSAFD estiver habilitado           ³
      	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      	If lUsafd .AND. !Empty(aVales) 
			If lUsafdOff
	
				oWSV := WSFRTCRDPSVPG():New()
				oWSV :_URL := "http://"+AllTrim(LJGetStation("WSSRV"))+"/FRTCRDPSVPG.apw"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cria o array dentro do metodo ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oWSV:oWSVALES:oWSVERARRAY					:= FRTCRDPSVPG_ARRAYOFDADVALE():New()																			   
				oWSV:oWSVALES:oWSVERARRAY:oWSDADVALE		:= Array( Len(aVales) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Antes de chamar o metodo, atribui os valores ³
				//³as propriedades (passagem de parametros)     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nX := 1 To Len(aVales)
					
 					oWSV:oWSVALES:oWSVERARRAY:oWSDADVALE[nX]   				:= FRTCRDPSVPG_DADVALE():NEW()
																			
					oWSV:oWSVALES:oWSVERARRAY:oWSDADVALE[nX]:cCODVALE		:=	aVales[nX][1]
					oWSV:oWSVALES:oWSVERARRAY:oWSDADVALE[nX]:nVALOR	   		:=	aVales[nX][2]
					oWSV:oWSVALES:oWSVERARRAY:oWSDADVALE[nX]:dVALIDADE		:=	aVales[nX][3]
					oWSV:oWSVALES:oWSVERARRAY:oWSDADVALE[nX]:lRET			:=	aVales[nX][4]
				Next nX
				 
				lRet := oWSV:CRDUPDMAV()
						
				If !lRet
					If !lAutoExC		
						Aviso( STR0007, STR0073, {"OK"} ) //"Atencao" ### "Não foi possivel atualizar a pontuação do cliente."
					Else
						Conout( STR0007 + " - " + STR0073 ) //"Atencao" ### "Não foi possivel atualizar a pontuação do cliente."
					Endif
				EndIf
				 
 	   		Else
		  		If !Crd240UpdMAV( aVales, "3" )	
					If !lAutoExC		
						Aviso( STR0007, STR0073, {"OK"} )//"Atencao" ### "Não foi possivel atualizar a pontuação do cliente."
					Else
						Conout( STR0007 + " - " + STR0073 )//"Atencao" ### "Não foi possivel atualizar a pontuação do cliente."
					Endif
				Else
					For nY := 1 To Len( aVales )
						CRDA270Log( aVales[nY], "3", cDoc, cPdv, cSerie )
					Next nY	
				EndIf
			EndIf
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Aqui podemos fazer um tratamento para cada erro encontrado. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aRet) > 2 .AND. !Empty(aRet[3]) .AND. !lErroCF		
			MsgStop(aRet[3])
		EndIf
		If lErroCF
			MsgStop("Houve problemas na impressão do Cupom Fiscal.")
		EndIf
		
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a funcao LjGrvTudo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRecebe .AND. aRet[1]

	For nX := 1 to Len( aCols )
		If !aCols[nX][Len( aCols[nX] )]
			nNumItens++
		EndIf
	Next nX		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para inicializar as funcoes fiscais o tipo de documento deve³
	//³ser Nota e o numero de itens na venda tem que ser maior que ³
	//³o configurado para a quantidade de itens na nota.           ³
	//³Valore possiveis para Val(Left(SL1->L1_IMPRIME,1)):         ³
	//³1-Cupom Fiscal, 2-Nota Fiscal, 3-Recibo, 4-Nao Imprime      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Val(Left(SL1->L1_IMPRIME,1)) == 2 .AND. nNumItens > SuperGetMV( "MV_NUMITEN" ) .AND. MaFisFound()
		MaFisEnd( .T. )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao de gravacao do 'PACOTE'                                    ³
	//³ .T. = Mostrar as mensagens com MsgStop ou Help / .F. Mostrar com ConOut	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Quando o Primeiro .T. = Mostrar as mensagens com MsgStop ou Help / .F. Mostrar com ConOut

	If !(lMVLJPDVPA)
		lProcBaixa := len(aNCCItens) == 0  .AND. len(aReservas) == 0
	EndIf
	
	If (!SuperGetMV("MV_LJGRVON",,.T.) .AND. lProcBaixa) .OR. lMVLJPDVPA

		RecLock("SL1",.F.)           
		REPLACE L1_DOC WITH cDoc
		REPLACE L1_SERIE WITH LjGetStation("LG_SERIE")

		If FieldPos("L1_SERPDV") > 0
			REPLACE L1_SERPDV 	WITH LjGetStation("LG_SERPDV")		//Numero de fabricação do ECF
		EndIf
		
		// caso estive usando V.A como pdv é gravaso l1_situa como '00' para subir a venda so na retaguarda
		If lMVLJPDVPA
			REPLACE L1_SITUA 	WITH "00"
			REPLACE L1_OPERACA  WITH "C"		
        Else
        	REPLACE L1_SITUA WITH "RX"
		EndIf
		MsUnlock()		
		
		aAreaJob := GetArea()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os dados da SL1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Lj7GeraSL( "SL1", aSL1, .F., .F. )       
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao do SL2                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2")
		DbSetOrder(1)
		DbSeek(xFilial("SL2") + SL1->L1_NUM)
		nRecnoSL2  := Recno()         
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valor para dar baixa no Lay-Away  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOutros    := SL1->L1_OUTROS  	
		While !EOF() .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os dados da SL2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Lj7GeraSL( "SL2", aSL2 )	  
			
			// Efetua a gravação da venda do Vale Presente
	   		If SL2->( FieldPos("L2_VALEPRE") ) > 0 .AND. !Empty( SL2->L2_VALEPRE )
				LjGrVVlPre(	SL2->L2_VALEPRE	, SL1->L1_VEND  , SL2->L2_DOC , SL1->L1_ESTACAO,;
					   		SL2->L2_PDV		, SL1->L1_EMISNF, SL1->L1_HORA, SL1->L1_CLIENTE,;
							SL1->L1_LOJA )
			EndIf  	  
			DbSelectArea("SL2")
			DbSkip()
		End
		
		RestArea(aAreaJob)
		
		lVendaCup := .T.
   		lRet := .T.

		If !(lMVLJPDVPA) 
			If SuperGetMV("MV_LJGRVJB",,.T.)   		
		   		//Executa a gravacao da venda em thread
		   		StartJob("ljGrvJob",GetEnvServer(),.F.,cEmpAnt,cFilAnt, SL1->L1_NUM)
			Else
				ConOut(STR0111)//"Deve estar configurado o job ljGrvBatch para integracao com as tabelas do ERP")
		    EndIf
	    EndIf
	    //Efetua a baixa NCC via WebService
	    If lMVLJPDVPA .AND. nNccUsada <> 0
			Lj7BxNccWS()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³CRIACAO DE  NCC COM OS VALORES DOS DESCONTOS CONCEDIDOS³
		//³     PELO CENARIO DE VENDAS ATIVO/REGRAS DE DESCONTO.  ³
		//³				SOMENTE COM RELEASE 11.5 ATIVO			  ³
		//| 			  	PAF-ECF (SIGALOJA)			  		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lR5 .AND. lCenVenda .AND. FindFunction("LJSelIncTit")
			aDescNcc := LJGETCVAR()
  			If Len(aDescNcc) > 0
  				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³		EXECULTA FUNCAO LJSelIncTit QUE GERA TITULO		 ³
				//³		E VERIFICA SE EXECULTA VIA WEBSERVICE.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				LJSelIncTit(aDescNcc,"SL1")
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Cartao Fidelidade  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lLjcFid .AND. lMVLJPDVPA .AND. lProcFidWs		             	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava recarga/inclusao de saldo em cartao fidelidade neste³
			//³ponto da venda quando for identificada que a gravacao sera³
			//³via Webservice. 											 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If lRecFid
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusão do saldo do cartao fidelidade - Recarga³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If	!Empty(cNumFid) .AND. !Empty(dDataFid) .AND. (nValRecFid > 0)					
					Ca280Exec("CA280ISLD",cNumFid,dDataFid,nValRecFid,cDoc,cSerie,cLojaFid)										
				EndIf										
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizacao do saldo do cartao fidelidade - Venda³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				If	!Empty(cNumFid) .AND. (nValFid > 0)					
					Ca280Exec("Ca280ASld",cNumFid,,,cDoc,cSerie,cLojaFid,,nValFid)															
				Endif
			Endif
							
		EndIf	
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Controle de Formularios                 							              ³
		//³Novos parametros:																	          ³
		//³cDocFo - Nro do formulario informado pelo usuario no incio da venda (Controle de Formulario)   ³
		//³aBreakNota - Notas geradas a partir da venda quando o numero de itens de venda exceder o limite³
		//³Paises:Chile/Colombia - F1CHI		 					 						              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := LjGrvTudo( 	.T.       	,lFinanceiro	,nNCCUsada  ,aNCCItens  ,;
		                   	nNCCGerada 	,aImpCheque		,nMoedaCor  ,@aRecnoSE1 ,;
		                   	aVlrAcres  	,aSL1	        ,aSL2		, cDoc		,;
		                   	@lVendaCup 	,nNumItens		,nFrete		,nSeguro	,;
							nDespesa  	,cLQFrete		,aAcrFin	,NIL		,;
							cCgcCli   	,cNomeCli		,lNfManual	,@lExistNF  ,;
							@cDescErro  ,@cEspecNf		,cDocFo		,@aBreakNota,;
							@aNewNCC	,cTpGeraGdp		,nOpc)							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada utilizado para impressão da NCC com o valor do saldo restante   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Substr(SuperGetMV("MV_USACRED"),1,1) == "S"	
			If lLojR860A					
				ExecBlock('LOJR860A',.F.,.F.,{ aNewNCC, aNCCItens , (nNCCUsada - nNCCGerada) })			
			Endif 			                                                                    							
		Endif 			
	
	EndIf
	
	cEspecie := cEspecNf
	
	If AliasIndic("MDU") .AND. AliasIndic("MDT") .AND. FindFunction("LOJA7001") .AND. FindFunction("Lj7GetMot")  
		
		OGrvMtoDes := Lj7GetMot()
			
		If !OGrvMtoDes == Nil
			For nX := 1 to      OGrvMtoDes:oDadosCDes:Count()                   
					
				If OGrvMtoDes:oDadosCDes:Elements(nX):lAtivo
					
					DbSelectArea("MDU")
					
					RecLock("MDU",.T.)
					
					REPLACE MDU_FILIAL  WITH xFilial("MDU")
					REPLACE MDU_CODIGO  WITH OGrvMtoDes:oDadosCDes:Elements(nX):cCodigo
					REPLACE MDU_OBS  	WITH OGrvMtoDes:oDadosCDes:Elements(nX):cObs
					REPLACE MDU_PRODUTO WITH OGrvMtoDes:oDadosCDes:Elements(nX):cProduto
					REPLACE MDU_SERIE  	WITH cSerie
					REPLACE MDU_DOC  	WITH cDoc
					REPLACE MDU_DATA  	WITH dDatabase
					If OGrvMtoDes:oDadosCDes:ACOLECAO[nX][1] == 99999
						REPLACE MDU_TIPO WITH STR0143	//"VALOR"   
			       	Else
					 	REPLACE MDU_TIPO WITH STR0144	//"ITEM"
					EndIf
			   
					MsUnlock()			    
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicia o processo de integracao Off-Line³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   	If FindFunction("LJ7MovInt")
				   		LJ7MovInt()
				   	Endif		    
			    
			    EndIf
			Next
		
		EndIf
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera Objeto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
		OGrvMtoDes := Nil
		Lj7SetMot(@OGrvMtoDes)

	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tendo Integracao com o TMK atualiza os campos da tabela SUA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMvTmkLoj == "S"
		If SL1->(FieldPos("L1_NUMATEN"))>0
			DbSelectArea("SUA")
			DbSetOrder(1)
			If DbSeek(xFilial("SUA")+SL1->L1_NUMATEN)
				RecLock("SUA",.F.)
				REPLACE UA_OPER 	WITH "1"
				REPLACE UA_DOC  	WITH cDoc
				REPLACE UA_STATUS   WITH "NF"
				REPLACE UA_SERIE  	WITH cSerie
				REPLACE UA_EMISNF 	WITH dDatabase
				REPLACE UA_VEND		WITH SL1->L1_VEND
				MsUnlock()		
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Encerra o atendimento na lista de contatos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SU4")
			dbSetOrder(4)	//U4_FILIAL+U4_CODLIG
			If dbSeek(xFilial("SU4")+SL1->L1_NUMATEN) .And. SU4->U4_STATUS <> "2"
				RecLock("SU4",.F.)
				REPLACE SU4->U4_STATUS WITH "2"	//Status de encerrado
				MsUnlock()
			EndIf
		EndIf	
	EndIf				    

	If !lVendaCup
		//"A emissão da Nota Fiscal foi cancelada. Será gerado um orçamento para ser finalizado posteriormente.","Emissão de Nota Fiscal Cancelada"
		MsgAlert(STR0083,STR0084)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para gravar os campos   ³
		//³com os valores que tinham antes de ³
		//³passar pela função RecTrib ()      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2") 
		DbSetOrder(1)
		DbSeek(xFilial("SL2") + cSeqTrans)
		While !Eof() .AND. xFilial("SL2") + cSeqTrans == SL2->L2_FILIAL + SL2->L2_NUM
			RecLock("SL2", .F.) 
			If nMvLjTpDes <> 2
				REPLACE L2_VRUNIT  WITH L2_PRCTAB - Round((L2_VALDESC /	 L2_QUANT),MsDecimais(nMoedaCor))				
			Else 
				REPLACE L2_VRUNIT  WITH A410Arred(L2_PRCTAB - (L2_PRCTAB *(L2_DESC /100))  ,"LR_VLRITEM")   
			EndIf	
			REPLACE L2_VLRITEM WITH L2_VRUNIT * L2_QUANT 
			REPLACE L2_VALPS2  WITH 0
			REPLACE L2_VALCF2  WITH 0
			REPLACE L2_BASEPS2 WITH 0
			REPLACE L2_BASECF2 WITH 0
			MsUnLock()		
			DbSkip()
		End
		Return .T.	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a Gravacao da venda nao foi executada com sucesso  ³
	//³o cupom fiscal deve ser cancelado e caso exista alguma³
	//³transaçao tef deve ser desfeita                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRet  
		Lj7CancVenda(	STR0082	, cDoc		, cSerie	, cPdv			,;
						.F.		, lTefOk	, @lExistNF	, @cDescErro	,;
						.T.	)//"Erro na Gravação da Venda!"
		Return .F.
	EndIf        
    	
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava movimento de venda perdida durante a finalizacao da venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMVLJPDVPA .AND. !Empty(cDoc) .AND. !Empty(cSerie) .AND. lR5 .AND. lVendaPerdida .AND. FindFunction("LA701GetVp") 
		oMoviVp 	:= LA701GetVp() //OBTER OBJETO DE MOVIMENTO DE VENDA PERDIDA, ATIVO NO LOJA701
		If oMoviVp	<> NIL
			LA701GrvVp (oMoviVp,SL1->L1_NUMORC,cDoc,cSerie)								                          
		EndIf
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a gravacao do Log depois de ter gravado todas as tabelas referentes³
	//³a venda (SL1, SL2, SL4), para que nao haja perda dos dados da gravacao ³
	//³do SL4 com relacao ao TEF. BOPS: 86536                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLog1 .AND. lLog4 .AND. nHandle >= 0                    
		nSize 		:= FSeek( nHandle, 0, 2 )
		cRBuffer 	:= Space( nSize )
		
		FSeek( nHandle, 0, 0 )
		FRead( nHandle, @cRBuffer, nSize )
		
		cRBuffer := Encript( cRBuffer, 1 )
		If !("#DADOSOK#" $ cRBuffer)
			cRBuffer := cRBuffer + "#DADOSOK#"
		EndIf

		FSeek( nHandle, 0, 0 )
		FWrite( nHandle, Encript( cRBuffer, 0 ) )

		LjGrLogT(	SL1->L1_NUM			, cNumCupom			, xNumCaixa()		, aTefDados			,;
					SL1->L1_DINHEIRO	, SL1->L1_CHEQUES	, SL1->L1_CARTAO	, SL1->L1_VLRDEBI	,;
					SL1->L1_CONVENI		, SL1->L1_VALES		, SL1->L1_FINANC	, SL1->L1_OUTROS	,;
					SL1->L1_DESCONT		, SL1->L1_DESCNF	, cNumPdv			, cSerie )
	EndIf        
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nota fiscal eletronica Mexico             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If AliasIndic("MDL") .AND. cPaisLoc == "MEX"
		DBSelectArea("SF2")
		DBSetOrder(1)
		If DBSeek(XFilial("SF2") + SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA)	
			While lGrvPCFD
				LOJXGERCFD(lFiscal , lPergGrCFD , @aMsgCert)
				If !Empty(SF2->F2_NEXTDOC)
		
					If DBSeek(SF2->F2_FILIAL + SF2->F2_NEXTDOC + SF2->F2_SERIE + SF2->F2_CLIENTE + SF2->F2_LOJA)
						lGrvPCFD	:= .T.
						lPergGrCFD	:= .F.
					Else
						lGrvPCFD	:= .F.		
					EndIf
				Else
					lGrvPCFD	:= .F.				
				EndiF
			End
		LJXListFol(aMsgCert)
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama rotina para impressão da Nota Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando estiver usando o usuario manual (28) significa que não deve imprimir factura...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( lRet .AND. lEmiteNF ) .OR.;
		( lRet .AND. cPaisLoc <> "BRA" .AND. !lFiscal .AND. !LjProfile(28) .AND. (lAutoExC .OR. (!lAutoExC .AND. MsgYesNo(STR0041) ) ) )		

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta array com informacoes para impressao nos detalhes da NF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosTefNf := {}
			
		If lTefOk

			For nX := 1 to Len(oTef:aRetCartao)

				aAdd( aDadosTefNf , Array(7))
				
				aDadosTefNf[nX][1] := StoD(oTef:cData)				   	//"L4_DATATEF"
				aDadosTefNf[nX][2] := oTef:aRetCartao[nX]:cHoraTrans	//"L4_HORATEF"
				aDadosTefNf[nX][3] := oTef:aRetCartao[nX]:cNsuAutor	//"L4_DOCTEF"
				aDadosTefNf[nX][4] := oTef:aRetCartao[nX]:cAutoriza	//"L4_AUTORIZ"
				aDadosTefNf[nX][5] := oTef:aRetCartao[nX]:cDescAdm		//"L4_INSTITU"
				aDadosTefNf[nX][6] := oTef:aRetCartao[nX]:cNsuSitef	//"L4_NSUTEF"
				aDadosTefNf[nX][7] := oTef:aRetCartao[nX]:cTipCart		//"L4_TIPCART"

			Next nX

		EndIf		
		
      	// Verifica se a especie do documento eh SPED
      	If cEspecie == "SPED"
      		lSped := .T.
      	EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta array com informacoes para impressao nos detalhes da NF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FindFunction("LjNfVldImp") .AND. LjNfVldImp()
			LjMsgRun(STR0074,,{|| ExecBlock(GetMV("MV_SCRNOTA"),.F.,.F.,{SL1->L1_DOC,SL1->L1_SERIE })}) //"Aguarde ... imprimindo nota fiscal..."		
		ElseIf !(FindFunction("LjNImpSped") .AND. (lSped .AND. LjNImpSped(SM0->M0_CGC)))
			If cPaisLoc $ "CHI|COL" .AND. GetRpoRelease("R5") .AND. !LjProfile(28) .AND. !lJob
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Release 11.5 - Controle de Formularios - F2CHI 			³
				//³Impresssao Localizada: Comprovante / Factura				³
				//³Paises:Chile/Colombia		               				³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lImpNF := Lj7ImpLoc (aBreakNota,NIL,nOpc,.F.)							
			ElseIf !LjProfile(28)
				LjMsgRun(STR0074,,{|| lImpNF := LojR110( SL1->L1_DOC, SL1->L1_SERIE, aDadosTefNf ) } )	 	//"Aguarde ... imprimindo nota fiscal..."
			EndIf
		EndIf	
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cancela a transacao TEF se a nota fiscal nao for impressa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ValType(lImpNF) == "L"
			If !lImpNF .AND. lTefOk .AND. LjNfUsaTef(SM0->M0_CGC)
				Lj7CancVenda(STR0084, 	SL1->L1_DOC, 	SL1->L1_SERIE, 	/*cPdv*/"", .T., lTefOk) //"Emissão de Nota Fiscal Cancelada"
			EndIf
		Else
			lImpNF := .T.
		EndIf
    EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Compensa os titulos RA com a NF gerada na entrega - POR|EUA  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If (cPaisLoc$"EUA|POR" .OR. cPaisLoc$"MEX|COL" .OR. lR6) .AND. lLayAway    
	   nTotalItem += Lj7T_ImpsV("1",2)
	   For nX := 1 to Len(aNumLay)
	      cNumLay    := AllTrim(aNumLay[nX])
		  nTotalLay  += a800Total(.T.)
	   Next nX
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Compara o valor da venda e do Lay-Away para verIficar se tra-³
	   //³ ta de finalizacao total do Lay-Away                          ³		   
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   		   		   
	   lLayTotal   := nTotalItem == nTotalLay .OR. !SuperGetMV("MV_LWPARC")
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Chama a tela de compensacao quando entrega parcial ou o para-³
	   //³ metro MV_LWCPAUT = .F.(permite ou nao compensacao automatica ³		   
	   //³ na finalizacao do Lay-Away)                                  ³		   		   
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   		   
	   If lCompensa 
	      If !SuperGetMV("MV_LWCPAUT",,.T.) .OR. !lLayTotal
	         If Len(aRecnoSE1) > 0
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³ Posiciona no titulo NF gerado pela entrega do Lay-Away	    ³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   		   	         
	            SE1->(DbGoto(aRecnoSE1[1]))
		        a800Titulo(5,nOutros,aNumLay)		   
		     EndIf   
		  Else		        
			 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //³ Se for entrega total ja compensa os titulos de forma automatica   ³
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		   		   	         		   
		     If !a800CompAut(aNumLay)
		        Aviso(STR0031,STR0032+chr(13)+; //"Atencao!"###"Nao foi possivel fazer a compensacao dos titulos RA "
		        	  STR0033+chr(13)+;         //"gerados pelo Lay-Away. Fazer a compensacao manualmente atraves "
		              STR0034,{STR0005})        //"da rotina Compensacao Contas a Receber."###"Ok"
		     EndIf
		  EndIf   
	   EndIf
    EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Aqui podemos fazer um tratamento para cada erro encontrado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aRet ) > 2 .AND. !Empty( aRet[3] ) .AND. !lErroCF
		MsgStop( aRet[3] )
	EndIf

	If lErroCF
		// ### "Houve problemas na impressão do Cupom Fiscal."
		Lj7CancVenda(	STR0076	,	cDoc	,	cSerie	,	cPdv,;
					 	.T.		, 	lTefOk	,	Nil     ,  	Nil	,;
					 	Nil     , 	lErroCF	)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para gravar os campos   ³
		//³com os valores que tinham antes de ³
		//³passar pela funcao RecTrib ()      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			DbSelectArea( "SL1" ) 
			DbSetOrder( 1 )
			DbSeek( xFilial( "SL1" ) + cSeqTrans )
			If SL1->( !Eof() ) .AND. xFilial( "SL1" ) + cSeqTrans == SL1->L1_FILIAL + SL1->L1_NUM
				RecLock( "SL1", .F. ) 
				REPLACE L1_VALBRUT WITH Lj7T_Total(2)
				REPLACE L1_VLRLIQ  WITH Lj7T_Total(2)
				MsUnLock()		
			EndIf
	
			DbSelectArea( "SL2" ) 
			DbSetOrder( 1 )
			DbSeek( xFilial( "SL2" ) + cSeqTrans )
			While SL2->( !Eof() ) .AND. xFilial( "SL2" ) + cSeqTrans == SL2->L2_FILIAL + SL2->L2_NUM
				RecLock("SL2", .F.) 
				REPLACE L2_VRUNIT  WITH L2_PRCTAB - Round( ( L2_VALDESC / L2_QUANT ),MsDecimais( nMoedaCor ) ) 
				REPLACE L2_VLRITEM WITH L2_VRUNIT * L2_QUANT 
				REPLACE L2_VALPS2  WITH 0
				REPLACE L2_VALCF2  WITH 0
				REPLACE L2_BASEPS2 WITH 0
				REPLACE L2_BASECF2 WITH 0
				MsUnLock()		
				DbSkip()
			End	
		EndIF
		Return .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a impressao do cupom TEF e grava as informacoes do TEF nas tabelas SL1, SL2 e SL4 #TEFOK#³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRecebe .AND. lRet .AND. !lTemReserva

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava a milhas do cupom para o cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaTef .AND. GetNewPar( "MV_TEFMILH", .F. ) .AND. cTipTEF $ "2;3;4"
       LOJA010T( "P", "AO", aRet )
	EndIf        

	LjGrvImpTEF(@lTefOk, 		lCartao, 	aRet, 	   	@nSize, ;
				@cRBuffer, 		nHandle, 	@lAbtoAll, 	@cAdminis,; 
		    	@oTef, 	 		cSerie, 	lLog1, 	   	lLog4,; 
				@lErrCupTEF)

	// Se for faturamento e a nota foi impressa, confirma a transacao TEF
	If (!ValType(lImpNF) == "U") .AND. lImpNF .AND. LjNfUsaTef(SM0->M0_CGC) .AND. lTefOk 

		oTEF:FinalTrn(1)
		oTef:lImprimiu := .T.
		lTefOk := oTEF:lTefOk := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o campo LG_LOGTEF existe e verifica³
		//³se posicionou no registro                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SLG->(FieldPos("LG_LOGTEF"))>0 .AND. LJVerifSLG()
			If !Empty(SLG->LG_LOGTEF)
				RecLock("SLG",.F.)
				REPLACE SLG->LG_LOGTEF WITH "" 
				SLG->(MsUnLock())
			Endif
		Else
			If File(GetClientDir() + "CLISITEF." + StrZero(oTEF:nIDTermina, 3) ) .And. oTef:lTefOk
				FErase( GetClientDir() + "CLISITEF." + StrZero(oTEF:nIDTermina, 3) )
			EndIf
		Endif
	EndIf
EndIf

If !Empty(LOG_TEF)
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Finalização da Gravação Venda - ' + If( lRet, 'S', 'N' ))
EndIf

If lRet                         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controla o valor subtotal se o Tef ocorreu erro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValSubTot  := 0			
EndIf

Lj7RestArea(aArea)

If( FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILVLO",,"2" ) == "1")
	oLJCLocker:ReleaseLock( "LOJA701AILLock" )
	Sleep(300)
 	If !oLJCLocker:GetLock( "LOJA701AILLock" )
	 	If ModType(nModulo) == 'L'
			FinishLoja(.T.)
		EndIf
 		nModulo := 0 // Impede que o final rode o FinishLoja novamente.
 		DbCloseAll() // Fecha todas as tabela para que a carga possa ser efetuada.
		Final(STR0141)	// "O sistema será encerrado, pois foi solicitado a carga de dados nesse terminal."	
	EndIF
Endif


Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7Pedido ºAutor  ³Vendas Clientes     º Data ³  24/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz as gravacoes no SL1 e SL2 que transforma o orcamento    º±±
±±º          ³em pedido                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpL1 := Lj7Pedido()                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL1 - Indica se conseguiu ou nao fazer a gravacao         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7Pedido( aDadosCF	, nTipo		,nHandle	, lTemTefPend, ;
					aTefBKP 	, lJob		,nFatorRes	, nFatorVen, ;
					lAlterOrc	, aProdAlter,cEspDoc	,cDocFo,;
					nOpc		,cDocPed	,cSeriePed	, lTefManuPed)
Local lRet 			:= .T.											// Retorno da Funcao

Local aRetCNF		:= {.T., {"", ""}} 							// Array com o retorno da funcao Lj7ImpCNF()
Local aArquivos 	:= {}											// Array com o retorno da funcao Lj7GeraOrc()
Local aArqAux		:= {}											// Array auxiliar
Local aArqAux2		:= {}											// Array auxiliar
Local aLojas		:= {}											// Array com as lojas que podem ser feitas as reservas
Local aSL1			:= {}											// Array com os dados do SL1
Local aSL2			:= {}											// Array com os dados do SL2
Local aSL4			:= {}											// Array com os dados do SL4
Local aOrcLocal		:= {}											// Array com a posicao 2 do aRet
Local aCloCols		:= {}											// Array com o Clone do aColsDet

Local nI			:= 0											// Auxiliar do For
Local nX 			:= 0											// Auxiliar do For
Local nY			:= 0											// Auxiliar do For
Local nPos 			:= 0											// Posicao da loja reservada no array aLojas
Local nNumPai    	:= 0											// Numero do registro no SL1 do "pedido"
Local nSize			:= 0											// Tamanho da linha do LOG txt
Local nPosCols		:= 0											// Retorno da posicao no aColsDet da item + produto
Local nVlrEntrada	:= 0											// Valor de Entrada
Local nPosCpo		:= 0											// Posicao do campo da reserva
Local nDescOrc		:= 0 											// Desconto do Orcamento
Local nConta		:= 0											// Auxiliar do For
Local nPos1			:= 0 											// Posiciona o array de produtos
Local nPos2			:= 0 											// Posiciona o array de produtos

Local cLojaRes 		:= ""											// Loja da Reserva
Local cRBuffer		:= ""											// Buffer com conteudo da linha do log txt
Local cNumPai    	:= 0											// Numero do registro no SL1 do "pedido"
Local cSerie		:= LjGetStation( "LG_SERIE" )					// Serie que estah cadastrada na estacao
Local cMVTEFVERS    := SuperGetMV("MV_TEFVERS")						// Versao do TEF
Local cImpFisc		:= LjGetStation( "LG_IMPFISC" )					// Retorna a impressora fiscal

Local lCartao 		:= .F.											// Flag de controle se as parcelas sao TEF
Local lTefOk		:= .F.											// Flag de controle do TEF
Local lLog1       	:= SubStr(LJGetProfile("LOGERRO"),1,1) == "S"	// Tem Log de Erro
Local lLog4         := SubStr(LJGetProfile("LOGERRO"),4,1) == "S"	// Log de Recuperacao, grava as parcelas
Local lTransTEF		:= .F.											// Valida se a Transacao do TEF foi OK
Local lSemRede		:= .F.											// Variavel que retorna se a rede selecioda no TEF existe na base
Local lMVTELAFIN	:= SuperGetMv("MV_TELAFIN",,.T.)				// Define se mostra a tela de administradora
Local cSeqTrans		:= ""											// Tratamento da sequencia do TEF
Local cQuebra		:= ""											// Quebra para geracao dos Pedidos de Venda
Local cLojaLocal	:= ""											// Loja local no Cadastro de Lojas
Local cTpQuebra		:= SuperGetMV("MV_LJTPPED", NIL, "1")			// Define o Tipo de Quebra para os Pedidos de Venda:
Local cFdtEntr		:= ""											// Data de Entrega
Local cCodCont		:= ""											// Codigo do Contato
Local lFdtEntr		:= (SL2->(FieldPos("L2_FDTENTR")) > 0)			// VerIfica se o Campo Data de Entrega existe
Local lFdtMont		:= (SL2->(FieldPos("L2_FDTMONT")) > 0)			// VerIfica se o Campo Data de Entrega existe
Local lCodCont		:= (SL2->(FieldPos("L2_CODCONT")) > 0)			// VerIfica se o Campo Codigo do Contato existe
Local lTurno		:= (SL2->(FieldPos("L2_TURNO")) > 0)			// VerIfica se o Campo Codigo do Contato existe
Local lLj7049		:= FindFunction("U_LJ7049")						// VerIfica se existe o Ponto de Entrada
Local xRet															// Retorno do PE LJ7049
Local aBkpLoja		:= {}											// Guarda uma copia do aLojas caso ocorra algum erro no PE LJ7049
Local aAuxaPgtos	:= {}											// Array auxiliar baseado no aPgtos
Local nAuxNcc		:= 0											// NCC
Local aAuxNcc		:= 0											// Array com os item NCC
Local nNccAux    	:= 0											// NCC usada
Local aAcrFin		:= {}											// Array para armazenar o valor do acrescimo financeiro proporcional por item
Local aAreaL1Ant	:= {}											// Pega a Area anterior do SL1
Local aAreaL2Ant	:= {}											// Pega a Area anterior do SL2
Local aAreaL4Ant	:= {}											// Pega a Area anterior do SL4
Local aAreaL1Des	:= {}											// Pega a Area depois do SL1
Local aAreaL2Des	:= {}											// Pega a Area depois do SL2
Local aAreaL4Des	:= {}											// Pega a Area depois do SL4
Local lVendErro		:= .F.											// Indica se ocorreu algum erro na Venda
Local nVlrAcrsFi	:= 0											// Valor do Acrescimo Financeiro
Local lLJ7058		:= ExistBlock("LJ7058")							// Se existe o PE LJ7058. Esse ponto de entrada tem como objetivo permitir que o cliente crie uma única OS para todo o pedido, evitando a quebra da OS pelo parâmetro MV_LJTPPED
Local lLjInTec    := (SuperGetMV("MV_LJINTEC",,'2') == '1') // Define se existe integracao com Field Service
Local cTurno		:= ""
Local cNumVenda := ""
Local nTamOrc		:= 0											// Tamanho do campo de orcamento (LQ_NUMORC)
Local nValRes		:= 0											// Valor dos itens com reserva
Local nA            := 0                                           	// Variavel auxiliar  
Local lAchou        := .F.                                         	// Variavel de Controle para alt. orçamento
Local lContinua     := .T.											// Variavel verificação de comparação para alt. orçamento
Local lVerEmpres    := Lj950Acres(SM0->M0_CGC)				    	// Verifica as filiais da trabalharam com acrescimento separado
Local lItLstPresC	:= .F.											// Item de lista de presente de CREDITO
Local cTMP			:= ""											// String temporaria
Local cCodProGar	:= ""                                           // Produto Garantia.
Local lAutoExC		:= IsBlind()									// Verifica se a rotina sera executada via execauto ou nao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Guia de Despacho - Chile - F2CHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTpGeraGdp	:= GDP_NO						              	//Informa como sera gerada Guia de Despacho a partir do pedido de venda.
Local nItens		:= 0											//Total de itens da venda
Local cDocPai 		:= ""											//Numero do documento do orcamento pai
Local cSeriePai		:= ""											//Serie do documento do orcamento pai
Local lImpCNFLoc		:= .F.										//Indica que sera impresso o comprovante nao fiscal
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista de Presentes - Ativa					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLstPre    	:= SuperGetMV("MV_LJLSPRE",.F.,.F.) .AND. IIf(FindFunction("LjUpd78Ok"),LjUpd78Ok(),.F.)
Local lFecVenLst	:= .F. 											// Variavel que fecha a venda da lista de presentes sem SLJ cadastrado
Local lVerLojLst    := .F.                                          // Variavel que verifica se existe loja cadastrada.

DEFAULT nHandle 	:= -1											// Handle do arquivo
DEFAULT lJob		:= .F.											// IdentIfica se a rotina e' chamada via JOB ou nao
DEFAULT nFatorRes	:= 1
DEFAULT nFatorVen	:= 1
DEFAULT lTefManuPed	:= .F.

DEFAULT lAlterOrc   := .F.
DEFAULT aProdAlter  := {}
DEFAULT cDocFo		:= ""
DEFAULT nOpc		:= 3
DEFAULT cDocPed		:= ""
DEFAULT cSeriePed  	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Chile - Guia de Despacho - F2CHI   	³
//³Verificar no orcamento PAI como sera gerada a Guia	³ 
//³de Despacho, de acordo com o tipo de entrega de cada	³
//³item da venda.          								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCFolLocR5 .AND. cPaisLoc == "CHI"
	If !lJob
		cTpGeraGdp := Lj7ChkGdp(M->LQ_NUM,.F.)
	Else
		cTpGeraGdp := Lj7ChkGdp(SL1->L1_NUM,.T.)
	EndIf
EndIf


If lJob 
	cSeqTrans := SL1->L1_NUM
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando for o JOB INTEGRACAO_ERP, a array aAuxaPgots   ³
	//³devera ser alimentado atraves da tabela SL4           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ7aAuxPgtos( @aAuxaPgtos)
	aPgtos 	   := aClone(aAuxaPgtos)
	nAuxNcc    := 0
	aAuxNcc	   := {}
    nNccAux	   := 0
Else
	cSeqTrans  := M->LQ_NUM
	nAuxNcc	   := nNccUsada
	aAuxNcc	   := aNccItens 
	nNccAux	   := nNccGerada
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a tela para para pedir os dados dos cheque / financiadora           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Lj7InfPgtos( nTipo		, NIL, NIL, lJob,;
				 aAuxaPgtos )

	If !lJob
		If !Empty(LOG_TEF)
			LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Transf. Orçamento em Pedido - N')
		EndIf
	EndIf
	lTelaTefPed := .T.
	Return .F.
EndIf                        	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o ponto de entrada LJ7058 existir, significa que o cliente³
//³irá criar a ordem de serviço para todo o pedido.             ³
//³Essa criação não pode ser feita pelo módulo padrão, pois     ³
//³entregas e montagens em endereços diferentes não pode ser    ³
//³agendado no field service. Esse ponto de entrada foi criado  ³
//³específicamente para a Etna, pois ela trata o agendamento da ³
//³OS de modo customizado.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLJ7058
	ExecBlock( "LJ7058", .F., .F. )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o array com as informacoes dos orcamentos das outras lojas         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLojas := {}

DbSelectArea("SLJ")
DbSetOrder(3)		//Filial + Empresa + Filial

If DbSeek(xFilial("SLJ") + cEmpAnt + cFilAnt)
	cLojaLocal := SLJ->LJ_CODIGO
Else 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificação Lista de Presentes                   ³
	//³Se estiver vendendo um item da Lista de Presentes³
	//³sem a Identificação de Lojas Cadastrada (SLJ) a	³
	//³Venda nao sera concluida.						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLstPre .AND. !(lJob)
    	lVerLojLst := .T.
    EndIf
EndIf

//Seleciona o indice para pesquisa dentro do Loop
DbSetOrder(1)		//Filial + Codigo

DbSelectArea("SL2")
DbSetOrder(1)
DbSeek( xFilial("SL2") + SL1->L1_NUM )
cNumVenda := SL1->L1_NUM
While !Eof() .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM    

	If Len(aProdAlter) > 0 .AND. lAlterOrc
		For nA := 1 To Len(aProdAlter)	
			If !(lAchou)
				If (aProdAlter[nA][1] + aProdAlter[nA][2] == SL2->L2_ITEM + SL2->L2_PRODUTO) 
					lAchou    := .T.
					lContinua := .T.
				Else
					lContinua := .F.
				EndIf
			EndIf
		Next nA
		lAchou := .F.
	EndIf	
		
    If lContinua
		If Empty(SL2->L2_LOJARES)
			cLojaRes	:= cLojaLocal
		Else                                                                          
			cLojaRes	:= SL2->L2_LOJARES
		EndIf                                                                         

		//Inclui a Loja na Chave de Pesquisa
		cQuebra := cLojaRes
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quebra por lista de presentes  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL2->(FieldPos("L2_CODLPRE")) > 0 .AND. lAutoExC .AND. SL2->L2_ENTREGA <> "2"
		cQuebra += Alltrim(SL2->L2_CODLPRE)
	Endif

		//Inclui o Tipo de Entrega
		If Empty(SL2->L2_ENTREGA)
			cQuebra += "2"
		Else
			cQuebra += SL2->L2_ENTREGA
		EndIf

		If lFdtEntr .AND. (!Empty(SL2->L2_ENTREGA) .AND. SL2->L2_ENTREGA <> "2")
			cFdtEntr := DtoS(SL2->L2_FDTENTR)
		Else
			cFdtEntr := Space(8)
		EndIf

		If lFdtMont .AND. (!Empty(SL2->L2_ENTREGA) .AND. SL2->L2_ENTREGA <> "2")
			cFdtMont := DtoS(SL2->L2_FDTMONT)
		Else
			cFdtMont := Space(8)
		EndIf	

		If lTurno .AND. (!Empty(SL2->L2_ENTREGA) .AND. SL2->L2_ENTREGA <> "2")
			cTurno	:= SL2->L2_TURNO
		Else
			cTurno	:= ""
		EndIf    
	
		// Loja + Tipo de Entrega + Contato
		If cTpQuebra == "2" .AND. lCodCont
		
			//Inclui o Codigo do Contato
			cQuebra	+= SL2->L2_CODCONT
			nPos := Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[8] == cQuebra})
	
			//Loja + Tipo de Entrega + Data Entrega
		ElseIf cTpQuebra == "3" .AND. lFdtEntr
				
			//Inclui a Data de Entrega
			cQuebra	+= cFdtEntr
			nPos := Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[7] == cQuebra})
			
			//Loja + Tipo de Entrega + Contato + Data Entrega
		ElseIf cTpQuebra == "4" .AND. lCodCont .AND. lFdtEntr
			
			//Inclui a Data de Entrega + o Codigo do Contato
			cQuebra	+= cFdtEntr + SL2->L2_CODCONT
			nPos	:= Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[7] + x[8] == cQuebra})
			//Loja + Tipo de Entrega + Data Montagem
		ElseIf cTpQuebra == "5" .AND. lFdtMont
			
			//Inclui a Data de Montagem
			cQuebra	+= cFdtMont
			nPos	:= Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[10] == cQuebra})
			//Loja + Tipo de Montagem + Contato + Data Montagem
		ElseIf cTpQuebra == "6" .AND. lCodCont .AND. lFdtMont
			
			//Inclui a Data de Montagem + o Codigo do Contato
			cQuebra	+= cFdtMont + SL2->L2_CODCONT
			nPos	:= Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[10] + x[8] == cQuebra})
			//Loja + Tipo de Entrega + Contato + Data de entrega + Data Montagem
		ElseIf cTpQuebra == "7" .AND. lCodCont .AND. lFdtEntr .AND. lFdtMont
			
			//Inclui Codigo do Contato + Data de entrega + Data de Montagem
			cQuebra	+= cFdtEntr + cFdtMont + SL2->L2_CODCONT
			nPos	:= Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[7] + x[10] + x[8] == cQuebra})		
			//Loja + Tipo de Entrega + Contato + Data Entrega + Turno
		ElseIf cTpQuebra == "8" .AND. lCodCont .AND. lFdtEntr .AND. lTurno
			//Inclui a Data de Entrega + o Codigo do Contato + Turno
			cQuebra	+= cFdtEntr + SL2->L2_CODCONT + cTurno
			nPos	:= Ascan(aLojas, {|x| x[3] + x[12] + x[6] + x[7] + x[8] + x[11] == cQuebra})
			//Loja + Tipo de Entrega
		Else
			nPos	:= Ascan(aLojas, {|x| x[3] + x[12] + x[6] == cQuebra})
		EndIf
		
		//Posiciona na Loja da Reserva
		If !(SLJ->(DbSeek(xFilial("SLJ") + cLojaRes)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificação Lista de Presentes                   ³
			//³Se estiver vendendo um item da Lista de Presentes³
			//³sem a Identificação de Lojas Cadastrada (SLJ) a	³
			//³Venda nao sera concluida							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lLstPre .AND. !(lJob)
    			lVerLojLst := .T.
            EndIf
        EndIf
		
		If lCodCont
			cCodCont	:= SL2->L2_CODCONT
		EndIf
		
		If nPos == 0
			Aadd( aLojas,{	SL1->L1_FILIAL	,;		// Filial do orcamento original
			SL1->L1_NUM		,;						// Numero do orcamento original
			cLojaRes		,;						// Codigo da loja da reserva (SLJ)
			SLJ->LJ_RPCFIL	,;						// Codigo da filial da reserva
			{SL2->L2_ITEM}	,;						// Array com os itens de cada loja (filial)
			IIF(Empty(SL2->L2_ENTREGA),"2",SL2->L2_ENTREGA)	,;	// Tipo de Entrega
			cFdtEntr		,;						// Data Entrega
			cCodCont		,;						// Codigo do Contato
			SL2->L2_RESERVA	,;						// Reserva
			cFdtMont		,;						// Data Montagem
			cTurno			,;						// Turno de Entrega
			IIf(SL2->(FieldPos("L2_CODLPRE")) > 0 .AND. lAutoExC .AND. SL2->L2_ENTREGA <> "2",Alltrim(SL2->L2_CODLPRE),"")})// Codigo da lista
		Else
			If Len(aProdAlter) == 0
				Aadd(aLojas[nPos][5], SL2->L2_ITEM)
			EndIF	
		EndIf
		
		If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2"	// Armazena o valor dos itens de reserva
			nValRes += SL2->L2_VLRITEM
		EndIf
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina Garantia Estendida para tratamento, se caso seja ³
		//³produto Garantia Estendida, soma o Valor do mesmo aos   ³
		//³totalizadores nValRes de valor de Reserva para constar  ³
		//³no Cupom Não fiscal.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lR5 .AND. (SuperGetMv("MV_LJIMPGF",,.F.) .AND. !Empty(SL2->L2_GARANT)) .OR. !Empty(cCodProGar)
			If Empty(cCodProGar)
				cCodProGar := SL2->L2_GARANT 
		   	ElseIf cCodProGar == SL2->L2_PRODUTO
		   		nValRes += SL2->L2_VLRITEM
		   		cCodProGar := ""
		   	EndIf
		EndIf	

	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Controle de Formularios - F2CHI         		  ³
	//³Verificar quais os tipos de entrega sao validos para impressao ³
	//³de comprovante de venda para cada pais localizado.             ³
	//³Paises: Chile/Colombia                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCFolLocR5 .AND. !lJob
		Do Case
		Case cPaisLoc == "COL"
			If SL2->L2_ENTREGA $ "1|3"
				lImpCNFLoc := .T.						
			EndIf
		Case cPaisLoc == "CHI"
			If SL2->L2_ENTREGA ==  "1"
				lImpCNFLoc := .T.						
			EndIf
		EndCase
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificação Lista de Presentes                   ³
	//³Se estiver vendendo um item da Lista de Presentes³
	//³sem a Identificação de Lojas Cadastrada (SLJ) a	³
	//³Venda nao sera concluida							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVerLojLst .AND. (SL2->(FieldPos("L2_CODLPRE")) > 0) .AND. !Empty(SL2->L2_CODLPRE) .AND. !(lJob)
		lFecVenLst := .T.
	EndIf
	//
	SL2->(DbSkip())		
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista de Presentes                                         ³
//³Caso tenha encontrado algum produto que seja de Lista      ³
//³de Presentes e não tenha identificacao de lojas cadastrada.³
//³Exibe mensagem ao usuário e Finaliza operacao sem          ³
//³completar a Venda.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFecVenLst
	If !lAutoExC		
		MsgStop(STR0159) 
	Else
    	Conout(STR0159) 
 	Endif
    Return .F.
EndIf

Begin Sequence
	//Ponto de Entrada para geracao de quebras nos Orcamentos Filho
	If lLj7049
		aBkpLoja	:= aClone(aLojas)
		xRet		:= U_LJ7049(aLojas)
		If ValType(xRet) == "A"
			aLojas	:= aClone(xRet)
		EndIf
	EndIf
Recover   
	aLojas := aClone(aBkpLoja)
End Sequence
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava os dados da reserva antes da impressao do cupom fiscal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumPai := SL1->L1_NUM

If !lJob
	aCloCols	:= AClone(aColsDet)
	aCloCols	:= aSort( aCloCols,,,{|x,y| x[1] + x[2] < y[1] + y[2] } )
	nPosCpo		:= aScan( aHeaderDet,{|x| Trim(x[2]) == "LR_RESERVA" } )
EndIf
	
DbSelectArea("SL2")
DbSetOrder(1)									// filial + num + item + produto
For nY := 1 to Len(aLojas)
	For nX := 1 To Len(aLojas[nY][5])
		If DbSeek(xFilial("SL2") + cNumPai + aLojas[nY][5][nX])
			If !lJob
				nPosCols := aScan( aCloCols, {|x| AllTrim(x[1]) == Alltrim(aLojas[nY][5][nX])})
				If nPosCols > 0
					aAdd( aSL2, { "L2_FILRES", aLojas[nY][4] } )
					aAdd( aSL2, { "L2_RESERVA", aCloCols[nPosCols][nPosCpo] } )
				EndIf
			Else 
				aAdd( aSL2, { "L2_FILRES", aLojas[nY][4] } )
				aAdd( aSL2, { "L2_RESERVA", SL2->L2_RESERVA} )			
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Chile - Guia de Despacho - F2CHI             ³
			//³Limpar L2_DOC e L2_SERIE dos itens do orcamento pai,        ³
			//³pois os dados da factura com os itens de venda em que o     ³
			//³tipo de entrega seja 3 serao atualizados no orcamento filho.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCFolLocR5 .AND. cPaisLoc == "CHI"  .AND. (cTpGeraGdp $ GDP_PARCIAL + ";" + GDP_TOTAL)
				aAdd( aSL2, { "L2_DOC", "" } )	
				aAdd( aSL2, { "L2_SERIE", "" } )	
			EndIf
			Lj7GeraSL( "SL2", aSL2 )
		EndIf
	Next nX
Next nY

Reclock( "SL1", .F. )
REPLACE SL1->L1_TIPO 	WITH "P"  
SL1->( MsUnlock() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso L1_DOCPED em branco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aLojas) > 0
	If Empty(SL1->L1_DOCPED) .AND. lJob

		For nX := 1 to Len(aLojas)
			If !Empty(aLojas[nX][9]) .AND. aLojas[nX][6] <> "2"
				lVendErro := .T.
			EndIf
		Next nX
		
		If lVendErro .AND. SL1->L1_VENDTEF == "N"
		
			Reclock( "SL1", .F. )
			REPLACE SL1->L1_STATUS 	WITH "T"  
			SL1->( MsUnlock() )
			
			aBkpLoja := {}
			
			For nX := 1 to Len(aLojas)
				If aLojas[nX][6] == "2"
					Aadd(aBkpLoja,aLojas[nX])
				EndIf
			Next nX
			
			If Len(aBkpLoja) > 0
				aLojas := {}
				aLojas := aClone(aBkpLoja)
			EndIf
		EndIf
	
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera os arrays antes do recalculo dos valores                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aLojas)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o orcamento no original³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL1")
	DbSetOrder(1)	
	SL1->(DbSeek(aLojas[nX][1]+aLojas[nX][2]))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera os arrays (aSL1, aSL2 e aSL4) com os dados de cada orcamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aArquivos := Lj7GeraOrc( aLojas[nX][5], lJob, aAuxaPgtos, aLojas[nX][6], lAlterOrc)
	
	aAdd( aArqAux, { aClone(aLojas[nX]), aArquivos } )

Next nX

If !lJob
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o tratamento da variavel lCartao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lCartao
		lCartao := LJXVERTEF(.F.)
	EndIf
	
	If lUsaTef .AND. lCartao .AND. cTipTEF $	TEF_SEMCLIENT_DEDICADO 	+ ";" + ;
												TEF_COMCLIENT_DEDICADO 	+ ";" + ;
												TEF_DISCADO 			+ ";" + ;
												TEF_CLISITEF
	
		If !Empty( LOG_TEF )
			LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Inicio Transação TEF - S / S / ' + cTipTEF )
		EndIf
	
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Tratamento Parce                                             ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRecebe
		    cOrcamen := SL1->L1_NUM
		EndIf
		aReb     := {}
		aParcTef := {}
	
		If cTipTef == TEF_CLISITEF
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pegando os dados totalizados de cartões a serem enviados para a transacao TEF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 To Len( aPgtosSint )
				If AllTrim( aPgtosSint[nI][1] ) $ _FORMATEF
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verica o valor da primeira parcela a ser enviada para a transação TEF³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos := Ascan( aPgtos,{|x| AllTrim(x[3]) + AllTrim(x[8]) == AllTrim( aPgtosSint[nI][1] ) + AllTrim( aPgtosSint[nI][4] ) } )
					nVlrEntrada := If( nPos > 0,aPgtos[nPos][2],0 )
	
			        Aadd(aReb,{ aPgtosSint[nI][5],;											//Data
				        	    Val(StrTran(StrTran(aPgtosSint[nI][3],",",""),".",""))/100,;	//Valor
				        	    aPgtosSint[nI][1],;												//Forma
				        	    aPgtosSint[nI][4],;												//ID para identIficação da forma de pagamento na operação TEF
				        	    aPgtosSint[nI][2],;												//Qtde de Parcelas
								nVlrEntrada,;													//Valor Entrada
				        	    {	Space(03), Space(03), Space(04),Space(10),;
				        	    	Space(07), Space(15), Space(15)}}) //Dados do Cheque
				EndIf
			Next nI
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se a estacao utilizar consulta de cheques pegar os dados analíticos de todos os cheques a serem consultados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If At("S",LjGetStation("TEFCONS")) <> 0
	
				For nI := 1 To Len( aPgtos )
					If AllTrim( aPgtos[nI][3] ) == AllTrim( MVCHEQUE )
						Aadd(aReb,{ aPgtos[nI][1],;											//Data
									aPgtos[nI][2],;												//Valor
									aPgtos[nI][3],;												//Forma
									aPgtos[nI][8],;												//ID para identIficação da forma de pagamento na operação TEF
									1,;															//Quantidade de Parcelas
									0,;															//Valor de Entrada
									{	aPgtos[nI][4][8], aPgtos[nI][4][4],;
										aPgtos[nI][4][5], aPgtos[nI][4][6],;
										aPgtos[nI][4][7], aPgtos[nI][4][9],;
										aPgtos[nI][4][10]}}) //Dados do Cheque
					EndIf
				Next nI
		    EndIf
	
		Else
	
		    For nI := 1 to Len( aPgtos )
		    		If Alltrim( aPgtos[nI][3] ) == Alltrim( MVCHEQUE )
				        Aadd(aReb    , {aPgtos[nI][1],aPgtos[nI][2],aPgtos[nI][3],aPgtos[nI][4][7],;
				        				aPgtos[nI][4][4], aPgtos[nI][4][5], aPgtos[nI][4][6],nI})
				    Else
				        Aadd(aReb    , {aPgtos[nI][1],aPgtos[nI][2],aPgtos[nI][3],aPgtos[nI][4][5],nI,aPgtos[nI][4][7]})
				    EndIf
			        Aadd(aParcTef, {aPgtos[nI][1],aPgtos[nI][2],aPgtos[nI][3],1,aPgtos[nI][4][5]})
	
	    	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    	//³Monta ¡tens do ComboBox  ³
			    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    		aCartoes := ljxDLerCarta(aPgtos[nI,3])
		    	If Alltrim( aPgtos[nI][3] ) $ _FORMATEF
		    		If Empty( aPgtos[nI][4][5])
						cCartao := aCartoes[1]
					Else                                                                        
						cCartao := aPgtos[nI][4][5]
					EndIf
			    Else
		    	   cCartao	:= ""
		        EndIf
	        
	    	Next nI
	
		EndIf
	
		If cTipTef == TEF_CLISITEF
			oTEF:Operacoes("V", 		aReb, 	@lTemTefPend, 	@aTefBKP, ;
							cSeqTrans, 	NIL,	@aPgtos,		@aPgtosSint, ;
							@oPgtos, 	@oPgtosSint	)
							
			lTefOk := oTef:lTefOk
			If !lMVTELAFIN
				If !LJVERADM( @lSemRede, lTefOk )
					LjCancTEF() 
					lTefOk := .F.
				EndIf
			EndIf
		Else
			lTefOk := LOJA010T( "V" , ,aReb)
		EndIf
		
		If !Empty( LOG_TEF )
			LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Venda TEF - ' + If( ValType(lTefOK) == "L", If( lTefOK, 'S', 'N' ), lTefOk ) )
		EndIf
		
		If !Valtype(lTefOk ) == "L"
			lTefOk := .F.
	
		ElseIf !lTefOk
			If cTipTef <> TEF_CLISITEF
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³HOMOLOGACAO: Enviar o desfazimento da operação TEF para impedir transações pendentes no Sitef³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If TEF_lEnvDF()
				
					If !Empty( LOG_TEF )
						LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Envio Desfazimento TEF' )
					EndIf
				
					If LOJA010T("F","D")
		
						If !Empty( LOG_TEF )
							LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Transação TEF não efetuada!' )
						EndIf
						MsgAlert(STR0047) 	//"Transação TEF não efetuada!"
		
		
					EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar enviei o desfazimento, respeito as versoes anteriores do Sitef³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ElseIf !(cMVTEFVERS == "03.00")
				
					If !Empty( LOG_TEF )
						LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Envio Cancelamento TEF - ' + cMVTEFVERS )
					EndIf
		
					If LOJA010T("F","N")	//Antigamente esta função nao retornava verdadeiro ou falso
		
						If !Empty( LOG_TEF )
							LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Transação TEF não efetuada!' )
						EndIf
						MsgAlert(STR0047) 	//"Transação TEF não efetuada!"
					EndIf				
				EndIf
			EndIf
	
		EndIf
	
		If !lTefOk
			If !SuperGetMV("MV_TEFMANU",,.T.) .OR. lSemRede
				If lHomTef
					lTelaTefPed := .F.			
				Else
					lTelaTefPed := .T.				
				EndIf
				Return .F.
			Else
				If !LojaOk(STR0011) //"Continua Manualmente?"
					If !Empty(LOG_TEF)
						LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Continua Manualmente - N')
					EndIf
					lTelaTefPed := .T.			
					lTefManuPed := .F.
					Return .F.
				EndIf
				If !Empty(LOG_TEF)
					LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Continua Manualmente - S')
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o recalculo das tributacoes da venda (aqui serao utilizados os    ³
//³arrays aSL1 e aSL2                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	Lj7RecTrib(	NIL,	NIL,	NIL,		NIL,;
				lJob,	NIL, 	nVlrAcrsFi, @aAcrFin,;
				@nValRes)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
//³ Trata os valores com reserva ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ              
If nValRes > 0
	nFatorVen := Lj7FatRes(nValRes, SL1->L1_VLRLIQ)[1] 
	nFatorRes := Lj7FatRes(nValRes, SL1->L1_VLRLIQ)[2] 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera os arrays depois do recalculo dos valores (aqui sera utilizado o     ³
//³array aSL4 e os aSL1 e aSL2 para gravacao do orcamento na loja onde       ³
//³originou o orcamento                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aLojas)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o orcamento no original³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL1")
	DbSetOrder(1)	
	SL1->(DbSeek(aLojas[nX][1]+aLojas[nX][2]))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera os arrays (aSL1, aSL2 e aSL4) com os dados de cada orcamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aArquivos := Lj7GeraOrc( aLojas[nX][5], lJob, aAuxaPgtos, aLojas[nX][6], lAlterOrc, nFatorVen, nFatorRes )
	
	aAdd( aArqAux2, { aClone(aLojas[nX]), aArquivos } )

Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se o log estah habilitado e se o arquivo existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog1 .AND. lLog4 .AND. nHandle >= 0
	nSize 		:= FSeek( nHandle, 0, 2 )
	cRBuffer 	:= Space( nSize )
	
	FSeek( nHandle, 0, 0 )
	FRead( nHandle, @cRBuffer, nSize )
						
	cRBuffer := Encript( cRBuffer, 1 )
	If !("#TEF" $ cRBuffer)
		If lTefOk
			cRBuffer := cRBuffer + "#TEFS#"
		Else                                                       
			cRBuffer := cRBuffer + "#TEFN#"
		EndIf
	EndIf
	
	FSeek( nHandle, 0, 0 )
	FWrite( nHandle, Encript( cRBuffer, 0 ) )
EndIf

If lCFolLocR5                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Controle de Formularios - F2CHI   ³
	//³Imprime comprovante de venda para as localizacoes³
	//³mesm sem a obrigacao de ter uma impressora fiscal³
	//³configurada.                                     ³
	//³Paises: Chile/Colombia                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aRetCNF[1]  .AND. !lJob
		aRetCNF := Lj7ImpCNF( lTefOk, nFatorRes )		
		If lImpCNFLoc .AND. !LjProfile(28)
			If !Lj7ImpLoc (NIL,aRetCNF,nOpc,lImpCNFLoc)
				If !lAutoExC		
					Aviso( STR0007, STR0014, {STR0005} ) //"Atenção"###"Houve erros na impressão do comprovante de venda. VerIfique a impressora."###"Ok"
				Else
					Conout( STR0007 + " - " +STR0014 ) //"Atenção"###"Houve erros na impressão do comprovante de venda. VerIfique a impressora."###"Ok"
				Endif
				Return .F.
			EndIf
						
		EndIf
	EndIf
ElseIf aRetCNF[1] .AND. !Empty( cImpFisc ) .AND. !lJob
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a impressao do cupom nao fiscal (comprovante da venda) e se houver impressora configurada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If !lAutoExC		
		LjMsgRun( STR0013,, {|| (aRetCNF := Lj7ImpCNF( lTefOk, nFatorRes )) } ) //"Aguarde ... imprimindo o comprovante de venda ...."
	Else
		aRetCNF := Lj7ImpCNF( lTefOk, nFatorRes )
	EndIf
EndIf

If lLog1 .AND. lLog4 .AND. nHandle >= 0
	nSize 		:= FSeek( nHandle, 0, 2 )
	cRBuffer 	:= Space( nSize )
	
	FSeek( nHandle, 0, 0 )
	FRead( nHandle, @cRBuffer, nSize )

	cRBuffer := Encript( cRBuffer, 1 )
	If !("#DADOSOK#" $ cRBuffer)
		cRBuffer := cRBuffer + "#DADOSOK#"
	EndIf
	
	FSeek( nHandle, 0, 0 )
	FWrite( nHandle, Encript( cRBuffer, 0 ) )

	LjGrLogT(	SL1->L1_NUM			, aRetCNF[2][1]		, xNumCaixa()		, NIL				,;
				SL1->L1_DINHEIRO	, SL1->L1_CHEQUES	, SL1->L1_CARTAO	, SL1->L1_VLRDEBI	,;
				SL1->L1_CONVENI		, SL1->L1_VALES		, SL1->L1_FINANC	, SL1->L1_OUTROS	,;
				SL1->L1_DESCONT		, SL1->L1_DESCNF	, aRetCNF[2][2]		, cSerie )
EndIf

If !aRetCNF[1]
	Aviso( STR0007, STR0014, {STR0005} ) //"Atenção"###"Houve erros na impressão do comprovante de venda. VerIfique a impressora."###"Ok"
	
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Erro na Impressão do Comprovante de Venda.')
	EndIf
	
	Return .F.
EndIf

If lJob
	aRetCNF[2][1] := SL1->L1_DOCPED
	aRetCNF[2][2] := SL1->L1_PDV 
EndIf                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do SL1                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !lJob
	aAdd( aSL1, {"L1_EMISNF"	, dDataBase	} )					// Data de Emissao do pedido
EndIf
aAdd( aSL1, {"L1_TIPO"		, "P"} )						// Indica que tem reserva
aAdd( aSL1, {"L1_RESERVA"	, "S"} )						// Indica que tem reserva
aAdd( aSL1, {"L1_OPERADO"	, IIf(!lJob,xNumCaixa(),SL1->L1_OPERADO)} )	// Operador
aAdd( aSL1, {"L1_PDV"		, aRetCNF[2][2]} )				// Numero do PDV
aAdd( aSL1, {"L1_DOCPED"	, aRetCNF[2][1]} )				// Numero do cupom nao fiscal (pedido)

cDocPed		:= aRetCNF[2][1]

If lCFolLocR5 .AND. !Empty(SuperGetMV("MV_LOJAPED"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Controle de Formularios       ³
	//³Obter numero do documento e serie informados ³
	//³no parametro MV_LOJAPED.     	            ³
	//³Paises: Chile/Colombia                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	aAdd( aSL1, {"L1_SERPED", If(Len(aRetCNF[2])==3 .AND. !Empty(aRetCNF[2]),aRetCNF[2][3],SuperGetMV("MV_LOJAPED"))} ) // Numero do serie do cupom nao fiscal (pedido)
Else	
	aAdd( aSL1, {"L1_SERPED", If(Len(aRetCNF[2])==3,aRetCNF[2][3],LjGetStation("LG_SERIE"))} )	// Numero do serie do cupom nao fiscal (pedido)
	cSeriePed 	:= If(Len(aRetCNF[2])==3,aRetCNF[2][3],LjGetStation("LG_SERIE"))
EndIf                    

If lJob
	If FieldPos("L1_NUMFRT") > 0
		aAdd( aSL1, {"L1_NUMFRT"	, SL1->L1_NUMFRT} )
	EndIf
	aAdd( aSL1, {"L1_SITUA"		, "FR"} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Chile - Guia de Despacho - F2CHI                        ³
	//³Quando o job estiver em execucao subindo a venda de um item            ³
	//³com entrega do tipo 3 , guardar L1_DOC e L1_SERIE do orcamento         ³
	//³pai pois estes de dados serao utilizados na geracao do orcamento filho.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCFolLocR5 .AND. cPaisLoc == "CHI" .AND. (cTpGeraGdp $ GDP_PARCIAL + ";" + GDP_TOTAL)
		cDocPai 	:= SL1->L1_DOC
		cSeriePai	:= SL1->L1_SERIE	
		aAdd( aSL1, {"L1_DOC"		, ""} )
		aAdd( aSL1, {"L1_SERIE"		, ""} )	
		aAdd( aSL1, {"L1_IMPRIME"	, "1N"} )
	EndIf
EndIf

If lUsaTef .AND. lTefOk 
	If cTipTef == TEF_CLISITEF

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua a alteracao das datas e conf. de ADM informadas durante o processamento do TEF		           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjTEFAceParc()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gerando os dados do TEF para a tabela SL1													   		   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSL1 := LjTEFGeraSL(aSL1,"SL1")

	ElseIf cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + TEF_DISCADO
		aAdd( aSL1, { "L1_VENDTEF","S"})
		aAdd( aSL1, { "L1_DATATEF",aTefDados[1][2]})
		aAdd( aSL1, { "L1_HORATEF",aTefDados[1][3]})
		aAdd( aSL1, { "L1_DOCTEF" ,aTefDados[1][4]})
		aAdd( aSL1, { "L1_AUTORIZ",aTefDados[1][5]})
		aAdd( aSL1, { "L1_INSTITU",aTefDados[1][8]})
		aAdd( aSL1, { "L1_DOCCANC",aTefDados[1][6]})
		aAdd( aSL1, { "L1_DATCANC",aTefDados[1][12]})
		aAdd( aSL1, { "L1_HORCANC",aTefDados[1][7]})
		aAdd( aSL1, { "L1_NSUTEF" ,aTefDados[1][9]})
		aAdd( aSL1, { "L1_TIPCART",aTefDados[1][10]})
		If !Empty(aTefDados[1][15])
			aAdd( aSL1, { "L1_FORMPG",aTefDados[1][15]})
		EndIf    
		If SL1->(FieldPos("L1_TEFBAND"))>0
			aAdd(aSL1,{"L1_TEFBAND"	, aTefDados[1][18]})
		EndIf		
	EndIf
EndIf                                 

If !lJob
	If !Empty( LOG_TEF )
		LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Gera SL1' )
	EndIf
EndIf

Lj7GeraSL( "SL1", aSL1, .F., .F. )

If !lJob
	If !Empty(LOG_TEF)
		LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Gera SL4' )
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do SL4                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aPgtos )
	aAdd( aSL4, {} )
	aAdd( aSL4[nX], { "L4_FILIAL"	, xFilial("SL4") } )
	aAdd( aSL4[nX], { "L4_NUM"		, SL1->L1_NUM	} )
	aAdd( aSL4[nX], { "L4_DATA"		, aPgtos[nX][1] } )
	aAdd( aSL4[nX], { "L4_VALOR"	, aPgtos[nX][2] } )
	aAdd( aSL4[nX], { "L4_FORMA"	, aPgtos[nX][3] } )

	If !IsMoney(aPgtos[nX][3]) .AND. !lLayAway
		If Trim(aPgtos[nX][3]) == "CH"
			aAdd( aSL4[nX], { "L4_ADMINIS"	, aPgtos[nX][4][04] } )
			aAdd( aSL4[nX], { "L4_NUMCART"	, aPgtos[nX][4][07] } )
			aAdd( aSL4[nX], { "L4_AGENCIA"	, aPgtos[nX][4][05] } )
			aAdd( aSL4[nX], { "L4_CONTA"	, aPgtos[nX][4][06] } )
			aAdd( aSL4[nX], { "L4_RG"		, aPgtos[nX][4][09] } )
			aAdd( aSL4[nX], { "L4_TELEFON"	, aPgtos[nX][4][10] } )
			aAdd( aSL4[nX], { "L4_COMP"   	, aPgtos[nX][4][08] } )
			aAdd( aSL4[nX], { "L4_TERCEIR"	, aPgtos[nX][4][12] } )
			aAdd( aSL4[nX], { "L4_NOMECLI"	, aPgtos[nX][4][14] } )
		Else
			If Len(aPgtos[nX][4]) >= 5
				aAdd( aSL4[nX], { "L4_ADMINIS"	, aPgtos[nX][4][05] } )
				aAdd( aSL4[nX], { "L4_NUMCART"	, aPgtos[nX][4][04] } )
			EndIf
		EndIf
	EndIf
	
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o valor do acrescimo separado da parcela ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")
    	If SL4->(FieldPos("L4_ACRSFIN")) > 0 
			aAdd( aSL4[nX], { "L4_ACRSFIN"	, aPgtos[nX][4][13] } )
		Endif
	Endif
	//****************************************************************************
	//***     ALTERACAO PARA GRAVACAO DOS DADOS DO TEF NO SL4
	//****************************************************************************
	aAdd( aSL4[nX], { "L4_VENDTEF","N" })
	
	If lUsaTef .AND. lTefOk 
		If cTipTef == TEF_CLISITEF

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gerando os dados do TEF para a tabela SL4													   		   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSL4 := LjTEFGeraSL( 	aSL4			, "SL4"	, Nil, aPgtos[nX, 3]	, ;
									aPgtos[nX, 8]	, Nil	, Nil, Nil				, ;
									Nil				, nX )

		ElseIf cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + TEF_DISCADO

			If (nPos := Ascan( aTefMult,{|x| Ascan(x[10],StrZero(nX,2))>0 }) ) <> 0
				If Len( aTefMult[nPos][7] ) > 0
					aTefDados:=aClone(aTefMult[nPos][7])
					aAdd( aSL4[nX], { "L4_VENDTEF","S"})
					aAdd( aSL4[nX], { "L4_DATATEF",aTefDados[1][2]})
					aAdd( aSL4[nX], { "L4_HORATEF",aTefDados[1][3]})
					aAdd( aSL4[nX], { "L4_DOCTEF" ,aTefDados[1][4]})
					aAdd( aSL4[nX], { "L4_AUTORIZ",aTefDados[1][5]})
					aAdd( aSL4[nX], { "L4_INSTITU",aTefDados[1][8]})
					aAdd( aSL4[nX], { "L4_DOCCANC",aTefDados[1][6]})
					aAdd( aSL4[nX], { "L4_DATCANC",aTefDados[1][12]})
					aAdd( aSL4[nX], { "L4_HORCANC",aTefDados[1][7]})
					aAdd( aSL4[nX], { "L4_NSUTEF" ,aTefDados[1][9]})
					aAdd( aSL4[nX], { "L4_TIPCART",aTefDados[1][10]})
					If !Empty(aTefDados[1][15])
						aAdd( aSL4[nX], { "L4_FORMPG",aTefDados[1][15]})
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	If cPaisLoc <> "BRA"
	   aAdd( aSL4[nX], { "L4_MOEDA", 	aPgtos[nX][_MOEDA] } )   
	EndIf
	
	//****************************************************************************
	//***     FIM DA ALTERACAO PARA GRAVACAO DOS DADOS DO TEF NO SL4
	//****************************************************************************
Next nX

nCont := 1
DbSelectArea("SL4")
DbSetOrder(1)
DbSeek( xFilial("SL4") + SL1->L1_NUM )
While !Eof() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial("SL4") + SL1->L1_NUM .AND. Empty( SL4->L4_ORIGEM )
	If nCont <= Len( aSL4 )
    	Lj7GeraSL( "SL4", aSL4[nCont] )
 	Else       
		Begin Transaction 
		
 		RecLock("SL4",.F.)
 		DbDelete()
 		MsUnlock()
 		
		End Transaction 
 	EndIf
   	SL4->(DbSkip())
	nCont ++
End
For nX := nCont to Len( aSL4 )
	Lj7GeraSL( "SL4", aSL4[nCont], .T. )
Next nX
                                                      
If !lJob
	If !Empty(LOG_TEF)
		LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', 'Gera SE1 / SE5')
	EndIf
EndIf

aAreaL1Ant	:= SL1->(GetArea())
aAreaL2Ant	:= SL2->(GetArea())
aAreaL4Ant	:= SL4->(GetArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao dos orcamentos nas filiais correspondentes                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aArqAux )
	aLojas := aClone(aArqAux[nX][1])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pega os arrays depois do recalculo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aArquivos := aClone(aArqAux[nX][2])

	//Atribui o desconto calculados no Orcamento
	nPos1 = Ascan(aArquivos[1],{|x| Alltrim(Upper(x[1])) == "L1_DESCONT"})
	nPos2 = Ascan(aArqAux2[nX][2][1],{|x| Alltrim(Upper(x[1])) == "L1_DESCONT"})
	aArquivos[1][nPos1][2] = aArqAux2[nX][2][1][nPos2][2]
	
	//Atribui o valor do frete calculado no Orcamento
	nPos1 = Ascan(aArquivos[1],{|x| Alltrim(Upper(x[1])) == "L1_FRETE"})
	nPos2 = Ascan(aArqAux2[nX][2][1],{|x| Alltrim(Upper(x[1])) == "L1_FRETE"})
	aArquivos[1][nPos1][2] = aArqAux2[nX][2][1][nPos2][2]

	// Caso nao for job e nao for PDVPAF
	If !lJob .AND. !lMVLjPdvPa 
		//Atribui o Valor Liquido, o Valor Bruto e o Valor ICMS calculado no Orcamento		
		nPos1 = Ascan(aArquivos[1],{|x| Alltrim(Upper(x[1])) == "L1_VLRLIQ"})
		nPos2 = Ascan(aArqAux2[nX][2][1],{|x| Alltrim(Upper(x[1])) == "L1_VLRLIQ"})
		aArquivos[1][nPos1][2] = aArqAux2[nX][2][1][nPos2][2]

		nPos1 = Ascan(aArquivos[1],{|x| Alltrim(Upper(x[1])) == "L1_VALBRUT"})
		nPos2 = Ascan(aArqAux2[nX][2][1],{|x| Alltrim(Upper(x[1])) == "L1_VALBRUT"})
		aArquivos[1][nPos1][2] = aArqAux2[nX][2][1][nPos2][2]

		nPos1 = Ascan(aArquivos[1],{|x| Alltrim(Upper(x[1])) == "L1_VALICM"})
		nPos2 = Ascan(aArqAux2[nX][2][1],{|x| Alltrim(Upper(x[1])) == "L1_VALICM"})
		aArquivos[1][nPos1][2] = aArqAux2[nX][2][1][nPos2][2]
	EndIf
	For nConta = 1 to len(aArquivos[2])
        //Atribui o desconto calculados nos itens apos a proporcao
		nPos1 = Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) == "L2_DESCPRO"})
		nPos2 = Ascan(aArqAux2[nX][2][2][nConta],{|x| Alltrim(Upper(x[1])) == "L2_DESCPRO"})
		aArquivos[2][nConta][nPos1][2] = aArqAux2[nX][2][2][nConta][nPos2][2]
				     
		//Atribui o Valor Unitario e o Valor Item calculados nos itens apos a proporcao

		If !lJob
			nPos1 = Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 		== "L2_VRUNIT"})
			nPos2 = Ascan(aArqAux2[nX][2][2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_VRUNIT"})
			aArquivos[2][nConta][nPos1][2] = aArqAux2[nX][2][2][nConta][nPos2][2]
			
			nPos1 = Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 		== "L2_VLRITEM"})
			nPos2 = Ascan(aArqAux2[nX][2][2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_VLRITEM"})
			aArquivos[2][nConta][nPos1][2] = aArqAux2[nX][2][2][nConta][nPos2][2]		
			
            // Caso nao for job e nao for PDVPAF
			If !lMVLjPdvPa 
				//Atribui a Base e Valor de ICMS e Frete calculados nos itens apos a proporcao
    			nPos1 = Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 		== "L2_BASEICM"})
				nPos2 = Ascan(aArqAux2[nX][2][2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_BASEICM"})	
				aArquivos[2][nConta][nPos1][2] = aArqAux2[nX][2][2][nConta][nPos2][2]

				nPos1 = Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 		== "L2_VALICM"})
				nPos2 = Ascan(aArqAux2[nX][2][2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_VALICM"})	
				aArquivos[2][nConta][nPos1][2] = aArqAux2[nX][2][2][nConta][nPos2][2]

				nPos1 = Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 		== "L2_VALFRE"})
               	nPos2 = Ascan(aArqAux2[nX][2][2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_VALFRE"})	
				aArquivos[2][nConta][nPos1][2] = aArqAux2[nX][2][2][nConta][nPos2][2]

          	EndIf
		EndIf 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Chile - Guia de Despacho - F2CHI        		³
		//³Atualiza L1_DOC,L1_SERIE,L2_DOC e L2_SERIE do novo orcamento ³
		//³que sera gerado.Estes dados atualizados indicam que sera ge-	³
		//³rada a Factura para os itens de venda com entrega tipo 3 e q ³
		//³os mesmos serao incluidos na Guia de Despacho pelo SIGAFAT   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lCFolLocR5 .AND. lJob .AND. cPaisLoc == "CHI" .AND. cTpGeraGdp $ GDP_PARCIAL + ";" + GDP_TOTAL
			nPos1 := Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_ENTREGA"})
			If aArquivos[2][nConta][nPos1][2] <> "1"			
				//ÚÄÄÄ¿
				//³SL2³
				//ÀÄÄÄÙ
				nPos2 := Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_DOC"})
			    aArquivos[2][nConta][nPos2][2] := cDocPai		    
			    
			    nPos2 := Ascan(aArquivos[2][nConta],{|x| Alltrim(Upper(x[1])) 	== "L2_SERIE"})
			    aArquivos[2][nConta][nPos2][2] := cSeriePai
                
				//ÚÄÄÄ¿
				//³SL1³
				//ÀÄÄÄÙ
				nPos1 := aScan( aArquivos[1], {|x| Alltrim(Upper(x[1]))=="L1_DOC"} )
				aArquivos[1][nPos1][2] := cDocPai
	
				nPos1 := aScan( aArquivos[1], {|x| Alltrim(Upper(x[1]))=="L1_SERIE"} )
				aArquivos[1][nPos1][2] := cSeriePai					
			Else
				//ÚÄÄÄ¿
				//³SL1³
				//ÀÄÄÄÙ
				nPos1 := aScan( aArquivos[1], {|x| Alltrim(Upper(x[1]))=="L1_DOC"} )
				aArquivos[1][nPos1][2] := ""
	
				nPos1 := aScan( aArquivos[1], {|x| Alltrim(Upper(x[1]))=="L1_SERIE"} )
				aArquivos[1][nPos1][2] := ""	
			EndIf
		EndIf
	Next nConta   
			

	aArquivos[3] := aClone(aArqAux2[nX][2][3])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o orcamento no original³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
	SL1->( DbSeek( aLojas[1] + aLojas[2] ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Altera o campo L4_OBS antes de enviar o array³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nPos := aScan( aArquivos[3][1], {|x| Alltrim(Upper(x[1]))=="L4_OBS" } )

    If nPos == 0
    	aAdd( aArquivos[3][1], { "L4_OBS", STR0018 + aRetCNF[2][1] + STR0019 + aRetCNF[2][2] } ) //"COO:"###" PDV:"
    Else
        aArquivos[3][1][nPos][2] := STR0018 + aRetCNF[2][1] + STR0019 + aRetCNF[2][2] //"COO:"###" PDV:"
    EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se deve gerar um novo numero de Orcamento, ³
	//³ou se utiliza o numero gerado pela rotina de Reserva³
	//³Off Line.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAmbOff
		nPos := Ascan(aArquivos[01], {|x| AllTrim(x[01]) == "L1_NUM"})
	
		If nPos > 0
			lCriaOrc := Empty(aArquivos[01][nPos][02])
		Else
			lCriaOrc := .T.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao para gravar os arrays gerando SL1, SL2 e SL4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If !lMVLJPDVPA
		aRet := LJ7GrvOrc(	aArquivos[1]	, aArquivos[2]	,	aArquivos[3], IIF(lAutoExC,.F.,.T.),;
							.T.			 	, aLojas[4]		, 	lJob)
	
		If lVendErro .AND. aRet[1]
			Reclock( "SL1", .F. )
			REPLACE SL1->L1_STATUS 	WITH "D"  
			SL1->( MsUnlock() )	
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Validar se os itens do orcamento nao sao de lista de ³
		//³presente do tipo CREDITO, que nao devem gerar        ³
		//³PEDIDO DE VENDA e/ou DOC. DE SAIDA.                  ³
		//³(Apenas para processos JOB)                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lItLstPresC := .F.
		If SL2->(FieldPos("L2_CODLPRE")) > 0 .AND. lAutoExC
			If !Empty(aLojas[12])
				If !Empty(cTMP := GetAdvfVal("ME1","ME1_TIPO",xFilial("ME1") + SL2->L2_CODLPRE,2))
					//Verificar se o tipo da lista eh de credito
					If AllTrim(AllToChar(cTMP)) == "1"
						lItLstPresC := .T.
					Endif
				Endif
			Endif
		Endif
		ConOut(STR0157 + cValToChar(lItLstPresC)) //"Lista de presente de credito - "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz a gravação do Pedido de Venda.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lItLstPresC
			If aLojas[6] == "3" .AND. aRet[1] .AND. !(lMVLJPDVPA)			 
				aRet := Lj7GeraEnt(	aArquivos[1],	aArquivos[2],	aLojas[4], aRet[2],;
								   	lJob, lAlterOrc )
			EndIf
    	Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera número de DAV para orçamento que possui item Retira Posterior³
		//³aLojas[6]: 1-Retira Posterior, 2-Retira, 3-Entrega				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If (SL1->(FieldPos("L1_NUMORC")) > 0) .AND. aLojas[6] == "1" .AND. aRet[1] .AND. LjNfPafEcf(SM0->M0_CGC) .AND. !(lMVLJPDVPA)
			aSequencia	:= {}		                      
			nTamOrc		:= TamSX3("LQ_NUMORC")[1] 			

		    If SuperGetMv("MV_LJPRVEN",,.T.)
		    	LjxDNota(	SuperGetMv("MV_LJSERPRE",,"PRE")	, 1				, .T.	, 1		,;
		    			 	@aSequencia							, Space(nTamOrc), nil	, 1		,;
		    			 	999									, .F.			, ""	, Nil	,;
		    			 	nTamOrc								, .T. )           
		    Else                                                                  
		    	LjxDNota(	SuperGetMv("MV_LJSERDAV",,"DAV")	, 1				, .T.	, 1		,;
		    				@aSequencia							, Space(nTamOrc), nil	, 1		,;
		    				999									, .F.			, ""	, Nil	,;
		    				nTamOrc								, .T. )
		    EndIf           
		    
			Reclock( "SL1", .F. )
					
			If Len(aSequencia) > 0
				REPLACE SL1->L1_NUMORC	WITH aSequencia[1][2]
				REPLACE SL1->L1_SERIE	WITH ""
			EndIf        
			
			SL1->( MsUnlock() )		
		EndIf 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera a ordem de serviço desse orçamento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ										
		If !lLJ7058 .And. FindFunction("Lj7HasDtEM") .And. Lj7HasDtEM() .And. lLjInTec
			Lj7CriaEntrMont( aLojas[5], cNumPai )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata o retorno da Lj7GrvOrc³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aRet[1]
			aSL2 := {}
			DbSelectArea("SL2")
			DbSetOrder(1)								// filial + num + item + produto
	
			For nY := 1 to Len( aLojas[5] )
				If DbSeek( xFilial("SL2") + cNumPai + aLojas[5][nY] )
					aAdd( aSL2, { "L2_ORCRES", aRet[2] } )	
					aAdd( aSL2, { "L2_FILRES", aLojas[4] } )
					Lj7GeraSL( "SL2", aSL2 )
				EndIf
			Next nY
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de controle para gerar arquivo de Log, para monitorar a impressao de cupons fiscais indevidos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	(aLojas[3] == cLojaLocal .AND. If(SL2->(FieldPos("L2_ENTREGA"))>0,(aLojas[6] == "2" .OR. Empty(aLojas[6])),.T.)) .OR. ;
				(aLojas[3] == cLojaLocal .AND. If(SL2->(FieldPos("L2_ENTREGA"))>0,(aLojas[6] == "1"),.T.) .AND. (SuperGetMV("MV_LJFINEN")))
				If (aLojas[1] == aLojas[4]) .AND. !(lMVLJPDVPA)
	 				aAdd( aOrcLocal, aRet[2] )
	 			ElseIf lMVLJPDVPA
					aAdd( aOrcLocal, cNumVenda ) 			
	 			EndIf
			ElseIf (SL2->(FieldPos("L2_ENTREGA"))>0 ) .AND. ( (aLojas[6] == "2" .OR. Empty(aLojas[6])) .OR. aLojas[6] == "1") .AND. lMVLJPDVPA
		 			aAdd( aOrcLocal, cNumVenda ) 
			EndIf
		Else
			lRet := .F.
			Exit
		EndIf 
	Else                                     
		aAdd( aOrcLocal, cNumVenda ) 
	EndIf
Next nX
	
If lRet
	If !lMVLJPDVPA
		aAreaL1Des	:= SL1->(GetArea())
		aAreaL2Des	:= SL2->(GetArea())
		aAreaL4Des	:= SL4->(GetArea())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Restauro a area do SL1, SL2, SL4 da venda original,³
		//³necessario para geracao do SE1                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RestArea(aAreaL1Ant)
		RestArea(aAreaL2Ant)
		RestArea(aAreaL4Ant)
	EndIf
	If !(lVendErro) .AND. !(lMVLJPDVPA)  
		lRet := LjGrvFin( !lJob , NIL, nAuxNcc, aAuxNcc, ;
	    	     	      nNccAux )
    EndIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restauro a area do SL1, SL2, SL4 da geracao dos pedidos,³
	//³para continuar o processo                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lMVLJPDVPA
		RestArea(aAreaL1Des)
		RestArea(aAreaL2Des)
		RestArea(aAreaL4Des)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao para fechamento do orcamento (filial atual)               ³
	//³ (Imprime o CFiscal, gera os arquivos de notas e atualiza os estoques)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If Len( aOrcLocal ) > 0
			For nX := 1 to Len( aOrcLocal )
				DbSelectArea("SL1")
				DbSetOrder(1)
				If DbSeek( xFilial("SL1") + aOrcLocal[nX] ) .AND. IIf (lJob, !Empty( SL1->L1_DOC ), Empty( SL1->L1_DOC ) .AND.  IIF( !(lMVLJPDVPA)  , Empty( SL1->L1_DOCPED )  , .t.)      )
					If MaFisFound("NF")
						MaFisEnd()	
						MaFisIni( SL1->L1_CLIENTE, SL1->L1_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "LOJA701" )
					
						DbSelectArea( "SL2" )
						DbSetOrder(1)              
						DbSeek( xFilial("SL1") + aOrcLocal[nX] )
					
						If SL1->L1_TPFRET == "F"  // FOB
							MaFisAlt( "NF_FRETE"	, SL1->L1_FRETE )
							MaFisAlt( "NF_SEGURO"	, SL1->L1_SEGURO )
							MaFisAlt( "NF_DESPESA"	, SL1->L1_DESPESA )    
						EndIf
					
						//Inicializa a variavel que acumula o desconto
						nDescOrc := 0
		
						While !Eof() .AND. xFilial("SL1") + aOrcLocal[nX] == SL2->L2_FILIAL + SL2->L2_NUM
							If MaFisFound("NF")
								MaFisAdd( SL2->L2_PRODUTO,;	// Produto
										  SL2->L2_TES   ,;	// Tes
										  SL2->L2_QUANT ,;	// Quantidade
										  SL2->L2_PRCTAB,;	// Preco unitario
										  SL2->L2_VALDESC,;	// Valor do desconto
										  "",; 						// Numero da NF original
										  "",; 						// Serie da NF original
										   0,;						// Recno da NF original
										   0,; 						// Valor do frete do item
										   0,; 						// Valor da despesa do item
										   0,; 						// Valor do seguro do item
										   0,; 						// Valor do frete autonomo
										   SL2->L2_VALDESC,;        // Valor da mercadoria
										   0 )						// Valor da embalagem			
								nDescOrc += SL2->L2_DESCPRO
							EndIf			
							
							DbSelectArea( "SL2" )
							DbSkip()
						End
					EndIf					
					DbSelectArea( "SL1" )
					
					If lJob
						lRet := LjGrvTudo( .F. ,NIL,NIL,NIL,;
		                   					NIL,NIL,NIL,NIL,;
		                   					NIL,NIL,NIL,NIL,;
		                   					NIL,NIL,NIL,NIL,;
		                   					NIL,NIL,NIL,.T. )
					Else
					
						lRet := LJ7GrvVenda( 	.F.	,!lMVLJPDVPA,aDadosCF	,nHandle,;
												NIL	,NIL		,NIL		,NIL,;
												NIL	,nDescOrc	,  ""      	,lJob,;
												NIL	,NIL     	,NIL     	,NIL,;
												Nil, nFatorRes  , nFatorVen ,	lTefOk)
					EndIf
				EndIf
			Next nX
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama a funcao fiscal antes da funcao de gravacao da venda para o recal- ³
			//³ culo dos impostos para o orcamento que foi gerado em outras lojas        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If MaFisFound("NF")
				MaFisEnd()	
				If !lJob
					MaFisIni( M->LQ_CLIENTE, M->LQ_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "LOJA701" )
				Else                                                                                       
					MaFisIni( SL1->L1_CLIENTE, SL1->L1_LOJA, "C", "S", NIL, NIL, NIL, .F., "SB1", "LOJA701" )			
				EndIf	
				
				For nX := 1 to Len(aArquivos[2])
						
					If MaFisFound("NF")
						MaFisAdd( aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_PRODUTO" } )][2],;			// Produto
									aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_TES" } )][2],;			// Tes
									aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_QUANT" } )][2],;			// Quantidade
									aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_PRCTAB" } )][2],;		// Preco unitario
									aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_VALDESC" } )][2],;		// Valor do desconto
									"",; 						// Numero da NF original
									"",; 						// Serie da NF original
									0,;							// Recno da NF original
									0,; 						// Valor do frete do item
									0,; 						// Valor da despesa do item
									0,; 						// Valor do seguro do item
									0,; 						// Valor do frete autonomo
									aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_VLRITEM" } )][2] + aArquivos[2][nX][aScan( aArquivos[2][nX], { |x| Alltrim(Upper(x[1])) = "L2_VALDESC" } )][2],; // Valor da mercadoria
									0 )							// Valor da embalagem			
					EndIf
				Next nX
				If !lJob
					If M->LQ_TPFRET == "2"  // FOB
						MaFisAlt("NF_FRETE",   M->LQ_FRETE)
						MaFisAlt("NF_DESPESA", M->LQ_DESPESA)
						MaFisAlt("NF_SEGURO",  M->LQ_SEGURO)
					EndIf
				Else
					If SL1->L1_TPFRET == "2"  // FOB
						MaFisAlt("NF_FRETE",   SL1->L1_FRETE)
						MaFisAlt("NF_DESPESA", SL1->L1_DESPESA)
						MaFisAlt("NF_SEGURO",  SL1->L1_SEGURO)
					EndIf
				EndIf
			EndIf	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera SE5 para o troco pela função AtuaTroco (LOCXFUN) quando 	³
			//³ venda com apenas Itens-Pedido ou apenas Itens-Retira Posterior	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA" .AND. SuperGetMV( "MV_LJTROCO", ,.F. )
				RestArea(aAreaL1Ant)
				If SL1->( FieldPos("L1_TROCO1") ) > 0
					AtuaTroco( 	SL1->L1_TROCO1	, 1				, 2					, SL1->L1_CLIENTE, ;
								SL1->L1_LOJA	, /*aTitulo*/	, SL1->L1_OPERADO )
				EndIf
				RestArea(aAreaL1Des)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Guia de Despacho - Chile - F2CHI            ³
			//³Gerar factura pra itens com tipo de entrega 3, que serao   ³
			//³futuramento incluidos na Guia de Despacho gerada no SIGAFAT³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCFolLocR5 .AND. cPaisLoc == "CHI" .AND. !(cTpGeraGdp $ GDP_NO)			
				If lJob
						lRet := LjGrvTudo( .F. 			,NIL		,NIL,NIL,;
		                   					NIL			,NIL		,NIL,NIL,;
		                   					NIL			,NIL		,NIL,NIL,;
		                   					NIL			,NIL		,NIL,NIL,;
		                   					NIL			,NIL		,NIL,.T.)
				Else
			    		lRet := LJ7GrvVenda( .F.	,!lMVLJPDVPA,aDadosCF	, 	nHandle,;
										NIL		,NIL		,NIL		, NIL,;
										NIL		,nDescOrc	,""      	, lJob,;
										NIL		, NIL       ,NIL     	, NIL,;
										Nil		, nFatorRes ,nFatorVen 	, .T.,;		    
										cEspDoc	,cDocFo		,cTpGeraGdp)			   
				EndIf
			EndIf
	    EndIf
	EndIf
EndIf


If !lJob
	If !Empty( LOG_TEF )
		LjWriteLog( LOG_TEF + M->LQ_NUM + '.TXT', 'Finalização da Geração do Pedido - ' + If( lRet, 'S', 'N' ) )
	EndIf
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GeraSL ºAutor  ³Vendas Clientes     º Data ³  28/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a gravacao dos arquivos                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GeraSL( cAlias, aArray, lAppend, lUnlock )
Local cOldAlias := Alias()
Local lRet	    := .T.
Local nX        := 0

//Variaveis para o tratamento dos campos memo do projeto lista de presentes
Local nPosMsmLPre	:= aScan(aArray,{|x| Alltrim(x[1]) == "L2_MSMLPRE"})	//Codigo da mensagem do Comprador
Local nPosMsgLPre	:= aScan(aArray,{|x| Alltrim(x[1]) == "L2_MSGLPRE"})	//Mensagem do Comprador
Local nPosRemLPre	:= aScan(aArray,{|x| Alltrim(x[1]) == "L2_REMLPRE"})	//Codigo da mensagem do Remetente
Local nPosRevLPre	:= aScan(aArray,{|x| Alltrim(x[1]) == "L2_REVLPRE"})	//Mensagem do Remetente
DEFAULT lAppend := .F.
DEFAULT lUnlock := .T.

DbSelectArea(cAlias)

Begin Transaction

lRet := RecLock(cAlias, lAppend)
If lRet
	For nX := 1 To Len(aArray)
		//As posicoes dos campos MEMO nao serao atualizados por aqui
		If nX <> nPosMsmLPre .AND. nX <> nPosMsgLPre .AND. nX <> nPosRemLPre .AND. nX <> nPosRevLPre
			&(aArray[nX, 1]) := aArray[nX, 2]
		EndIf
	Next nX
	DbCommit()
	If lUnlock
		MsUnLock()
	EndIf
	//Atualiza os campos da mensagem do convidado
	If nPosMsmLPre > 0 .AND. nPosMsgLPre > 0
		//Caso a mensagem esteja em branco e o codigo preenchido exclui o SYP
		If Empty(aArray[nPosMsgLPre, 2]) .AND. !Empty(aArray[nPosMsmLPre,2])
			MSMM(SL2->L2_MSMLPRE,,,,2,,,"SL2","L2_MSMLPRE")
		ElseIf !Empty(aArray[nPosMsgLPre, 2])
			MSMM(SL2->L2_MSMLPRE,,,aArray[nPosMsgLPre, 2],1,,,"SL2","L2_MSMLPRE")
		EndIf
	EndIf

	//Atualiza os campos da mensagem do convidado
	If nPosRemLPre > 0 .AND. nPosRevLPre > 0
		//Caso a mensagem esteja em branco e o codigo preenchido exclui o SYP
		If Empty(aArray[nPosMsgLPre, 2]) .AND. !Empty(aArray[nPosMsmLPre,2])
			MSMM(SL2->L2_REMLPRE,,,,2,,,"SL2","L2_REMLPRE")
		ElseIf !Empty(aArray[nPosMsgLPre, 2])
			MSMM(SL2->L2_REMLPRE,,,aArray[nPosRevLPre, 2],1,,,"SL2","L2_REMLPRE")
		EndIf
	EndIf
EndIf 
     
End Transaction

DbSelectArea(cOldAlias)
Return(lRet)
            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GeraOrcºAutor  ³Vendas Clientes     º Data ³  24/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta os arrays para a gravacao do orcamento                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1 := LJ7GeraOrc( ExpA2 )                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpA1 - Array contendo:                                     º±±
±±º          ³        [1] - .T./.F. Se consegiu ou nao fazer a gravacao   º±±
±±º          ³        [2] - Numero do orcamento gerado                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA2 - Array unidimensional contendo os numeros dos itens  º±±
±±º          ³        (L2_ITEM) que deverao gerar os orcamentos           º±±
±±º          ³        Exemplo: {01,02,04}                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObservacao³O SL1 deve estar posicionado no orcamento pai (pedido)      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LJ7Pedido  (Loja701)                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GeraOrc( aItens, lJob, aAuxaPgtos, cEntrega, ;
						lAlterOrc, nFatorVen, nFatorRes )
Local aArea			:= Lj7GetArea({"SL1","SL2","SL4"})			// GetArea
Local aRet 			:= {}										// Array com retorno
Local aSL1			:= {}										// Campos SL1
Local aSL2			:= {}										// Campos SL2
Local aSL4			:= {}										// Campos SL4
Local aSL4Aux		:= {}										// Auxiliar para o array aSL4
Local nX 			:= 0										// Contador de For
Local nY			:= 0										// Contador de For
Local nVlrFSD		:= 0										// Valor
Local nVlrTotSl4	:= 0										// Valor total do SL4
Local nVlrOrcam 	:= 0 										// Valor do orcamento
Local nValMerc		:= 0										// Valor da Mercadoria
Local nValorTotal	:= 0										// Valor total
Local nVlrBrIcms	:= 0										// Valor ICM
Local nVlrIcmsRet	:= 0										// Valor retencao
Local nVlrTBrIcms	:= 0										// Valor total ICMS
Local nVlrTIcmsRet	:= 0										// Valor total retencao
Local nVlrIcms		:= 0										// ICMS
Local nVlrIpi		:= 0										// Valor IPI
Local nVlrIss		:= 0										// Valor ISS
Local nVlrDescPro	:= 0										// Valor produto
Local lGravaImps	:= .F.										// Grava imposto
Local cNumDoc	    := Space(TamSx3("L1_DOC")[1])				// L1_DOC
Local cNum 		    := Space(TamSx3("L1_NUM")[1])				// L1_NUM
Local cStatus	    := Space(TamSx3("L1_STATUS")[1])			// L1_STATUS
Local nAuxRotina	:= 0										// Rotina
Local nAuxNcc		:= 0										// NCC
Local nDecsAux		:= 2										// Numero de casas decimais
Local cMvSimb1		:= SuperGetMv("MV_SIMB1")	// Simbolo da moeda principal

Local nVlrFre		:= 0
Local nVlrSeg		:= 0
Local nVlrDes		:= 0
Local nVlrTotDes	:= 0         								// Valor total do desconto
Local aTesImpInf	:= {} 										//Dados da TES
Local nImp			:= 0                                        //Contador

DEFAULT lJob		:= .F.
DEFAULT aAuxaPgtos  := {}
DEFAULT cEntrega  	:= ""										//1=Retira Posterior / <branco> ou 2=Retira / 3=Entrega
DEFAULT lAlterOrc   := .F.                                                                                              
DEFAULT nFatorVen	:=	1 																			// Fator reserva
DEFAULT nFatorRes	:=	1 																			// Fator reserva

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo L2_ENTREGA vazio é item de Retira ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cEntrega)
	cEntrega := "2"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o array aSL1                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL1")
For nX := 1 to FCount()
	aAdd( aSL1, { Trim(FieldName(nX)), FieldGet(nX) } )
Next nX

aSL1[aScan(aSL1,{|x|x[1]=="L1_FILRES" })][2]	:= cFilAnt
aSL1[aScan(aSL1,{|x|x[1]=="L1_ORCRES" })][2]	:= SL1->L1_NUM
aSL1[aScan(aSL1,{|x|x[1]=="L1_NUM"    })][2]	:= cNum
aSL1[aScan(aSL1,{|x|x[1]=="L1_DINHEIR"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_CHEQUES"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_CARTAO" })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_VLRDEBI"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_CONVENI"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_VALES"  })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_FINANC" })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_OUTROS" })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_ENTRADA"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_DOCPED" })][2]	:= cNumDoc
aSL1[aScan(aSL1,{|x|x[1]=="L1_STATUS" })][2]	:= cStatus
If cEntrega <> "2" 
	aSL1[aScan(aSL1,{|x|x[1]=="L1_DOC" })][2]	:= cNumDoc
EndIf   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando carrega os dados para aSl1 os campos estao preenchidos             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAlterOrc
	aSL1[aScan(aSL1,{|x|x[1]=="L1_PDV" })][2]	:= ""
	aSL1[aScan(aSL1,{|x|x[1]=="L1_OPERADO" })][2]	:= ""
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o SL2 para gerar o array aSL2                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL2")
DbSetOrder(1)
For nX := 1 to Len( aItens )
	If DbSeek(xFilial("SL2")+SL1->L1_NUM+aItens[nX])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona o SF4                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SF4->(DbSetOrder(1))
		SF4->(DbSeek(xFilial("SF4")+SL2->L2_TES))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o tratamento dos campos do SL2                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aSL2, {} )
		For nY := 1 to FCount()
			aAdd( aSL2[Len(aSL2)], { FieldName(nY), FieldGet(nY) } )
		Next nY
		nVlrBrIcms 	+= SL2->L2_BRICMS
		// VerIfica se agrega solidario. (Se o valor do imposto incide ou nao no total da venda)
		If SF4->F4_INCSOL <> "N"
			nVlrTBrIcms 	+= SL2->L2_BRICMS
		EndIf
		nVlrIcmsRet	+= SL2->L2_ICMSRET
		// VerIfica se agrega solidario. (Se o valor do imposto incide ou nao no total da venda)
		If SF4->F4_INCSOL <> "N"
			nVlrTIcmsRet	+= SL2->L2_ICMSRET
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acumula as variaveis para a gravacao do SL1                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlrIss		+= SL2->L2_VALISS
		nVlrIpi		+= SL2->L2_VALIPI
		nVlrIcms	+= SL2->L2_VALICM
		// Checa o SF4->F4_INCSOL - Agrega solidario (se inclui o valor do imp.solidario no total da venda)
		If SF4->F4_INCSOL <> "N"
			nVlrOrcam 	+= SL2->L2_VLRITEM + SL2->L2_ICMSRET
		Else		
			nVlrOrcam 	+= SL2->L2_VLRITEM					
		EndIf                             
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Localizacoes - F2CHI                   ³
		//³Somar o total de impostos quando for executado via Job³
		//³Paises: Chile / Colombia                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		If GetRpoRelease ("R5") .AND. cPaisLoc$"CHI|COL" .AND. lJob			
			nTotImpIt	:= 0                     
			aTesImpInf  := TesImpInf(SL2->L2_TES)
		   	For nImp := 1 to Len(aTesImpInf)	   
		    	If aTesImpInf[nX][3] == "1"  //Incide na NF			   
		     		nTotImpIt  += SL2->(FieldGet(FieldPos("L2_"+Substr(aTesImpInf[nX][2],4,7))))				     		
		      	EndIf   
		   	Next nX 	
			nVlrOrcam 	+= nTotImpIt											
		EndIf
		nValMerc	+= SL2->L2_PRCTAB * SL2->L2_QUANT
		nValorTotal	+= SL2->L2_VLRITEM
		nVlrDescPro	+= SL2->L2_DESCPRO
		nVlrFre		+= SL2->L2_VALFRE
		nVlrSeg		+= SL2->L2_SEGURO
		nVlrDes		+= SL2->L2_DESPESA
    EndIf
Next nX
If !lJob
	nVlrTotDes := IIf ( nFatorVen < 1 .AND. !lMVLjPdvPa, 0, Lj7T_DescV(2))  // Valor total do desconto
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alterando os valores especIficos para a loja destino                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SL1->L1_TPFRET == "F"
	nVlrFSD := IIf (nFatorVen < 1 .AND. !lMVLjPdvPa .AND. !lJob , nVlrFre + nVlrSeg + nVlrDes, SL1->L1_FRETE + SL1->L1_SEGURO + SL1->L1_DESPESA)
EndIf
aSL1[aScan(aSL1,{|x|x[1]=="L1_FILRES" })][2]	:= cFilAnt
aSL1[aScan(aSL1,{|x|x[1]=="L1_ORCRES" })][2]	:= SL1->L1_NUM
aSL1[aScan(aSL1,{|x|x[1]=="L1_NUM"    })][2]	:= Space(TamSx3("L1_NUM")[1])
aSL1[aScan(aSL1,{|x|x[1]=="L1_DINHEIR"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_CHEQUES"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_CARTAO" })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_VLRDEBI"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_CONVENI"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_VALES"  })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_FINANC" })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_OUTROS" })][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_ENTRADA"})][2]	:= 0
aSL1[aScan(aSL1,{|x|x[1]=="L1_DESCONT"})][2]	:= nVlrDescPro
aSL1[aScan(aSL1,{|x|x[1]=="L1_FRETE" })][2]	:= nVlrFre
aSL1[aScan(aSL1,{|x|x[1]=="L1_SEGURO"})][2]	:= nVlrSeg
aSL1[aScan(aSL1,{|x|x[1]=="L1_DESPESA"})][2]	:= nVlrDes
If lJob
	nAuxRotina := 3
	nAuxNcc	   := 0
	nDecsAux   := MsDecimais(1)
	aPgtos     := aClone(aAuxaPgtos)
Else
	nAuxRotina := nRotina	
	nAuxNcc	   := nNccUsada	   
	nDecsAux   := nDecimais	
EndIf
If MaFisFound("NF") .AND. !(nAuxRotina == 4 .AND. !Empty(SL1->L1_ORCRES)) .AND. cPaisLoc <> "BRA"
	aSL1[aScan(aSL1,{|x|x[1]=="L1_VLRTOT" })][2]	:=	If(!lJob,( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) - nVlrFSD) ,SL1->L1_VLRTOT)
	lGravaImps := .T.
Else
 	aSL1[aScan(aSL1,{|x|x[1]=="L1_VLRTOT" })][2]	:= If(!lJob,nValorTotal + nVlrFSD - nVlrTotDes + nVlrTIcmsRet, SL1->L1_VLRLIQ)
EndIf
aSL1[aScan(aSL1,{|x|x[1]=="L1_VLRLIQ" })][2]	:= If(!lJob,nValorTotal + nVlrFSD - nVlrTotDes + nVlrTIcmsRet,SL1->L1_VLRLIQ)
If lGravaImps
	aSL1[aScan(aSL1,{|x|x[1]=="L1_VALBRUT"})][2]	:=	If(!lJob,( MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2) - nVlrFSD ),SL1->L1_VALBRUT)
Else
	aSL1[aScan(aSL1,{|x|x[1]=="L1_VALBRUT"})][2]	:= If(!lJob,nValorTotal + nVlrFSD - nVlrTotDes + nVlrTIcmsRet,SL1->L1_VALBRUT)
EndIf
aSL1[aScan(aSL1,{|x|x[1]=="L1_VALMERC"})][2]	:= nValMerc
aSL1[aScan(aSL1,{|x|x[1]=="L1_VALICM" })][2]	:= nVlrIcms
aSL1[aScan(aSL1,{|x|x[1]=="L1_VALIPI" })][2]	:= nVlrIpi
aSL1[aScan(aSL1,{|x|x[1]=="L1_VALISS" })][2] 	:= nVlrIss
aSL1[aScan(aSL1,{|x|x[1]=="L1_BRICMS" })][2] 	:= nVlrBrIcms
aSL1[aScan(aSL1,{|x|x[1]=="L1_ICMSRET"})][2] 	:= nVlrIcmsRet

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alterando os valores especIficos para a loja destino                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aSL2 )
	aSL2[nX][aScan(aSL2[nX],{|x|x[1]=="L2_NUM"})][2]    := Space(TamSx3("L2_NUM")[1])
	aSL2[nX][aScan(aSL2[nX],{|x|x[1]=="L2_ITEM"})][2]   := FR271BPegaIT(nX)
	aSL2[nX][aScan(aSL2[nX],{|x|x[1]=="L2_LOJARES"})][2]:= Space(TamSx3("L2_LOJARES")[1])
Next nX     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array aSL4  /  Faz o rateio dos valores das parcelas             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL4")
DbSetOrder(1)
DbSeek(xFilial("SL4")+SL1->L1_NUM)
While !Eof() .AND. SL4->L4_FILIAL+SL4->L4_NUM  == xFilial("SL4")+SL1->L1_NUM .AND. Empty(SL4->L4_ORIGEM)
	If cPaisLoc <> "BRA"
	   	aAdd( aSL4Aux, { SL4->L4_DATA, SL4->L4_VALOR, SL4->L4_FORMA, 0, 0, SL4->L4_MOEDA } )
	Else
		aAdd( aSL4Aux, { SL4->L4_DATA, SL4->L4_VALOR, SL4->L4_FORMA, 0, 0 } )
	EndIf
	nVlrTotSl4 += SL4->L4_VALOR
	DbSkip()
End
// Adiciona o valor do frete para a correta impressao do cupom fiscal quando for venda com Retira e Reserva e não for PDVPAF
nVlrOrcam += IIf (nFatorVen < 1 .AND. !lMVLjPdvPa .AND. !lJob , nVlrFSD,0)
// Proporcionaliza os valores
For nX := 1 to Len(aSL4Aux)
	aSL4Aux[nX][4] := NoRound( aSL4Aux[nX][2] / (nVlrTotSl4 + nAuxNcc), 18 )
	If !lGravaImps
		aSL4Aux[nX][5] := NoRound( nVlrOrcam * aSL4Aux[nX][4], nDecsAux )
	Else
		aSL4Aux[nX][5] := NoRound( MaFisRet(,"NF_TOTAL") * aSL4Aux[nX][4], nDecsAux )	
	EndIf
Next nX

// VerIfica se eh necessario fazer arredondamento
nVlrTotSl4 := 0
aEval( aSL4Aux, { |x| nVlrTotSl4 += x[5] } )
If nVlrOrcam <> nVlrTotSl4 .AND. Len(aSL4Aux) >= 1 .AND. !lGravaImps
	aSL4Aux[1][5] += nVlrOrcam - nVlrTotSl4
EndIf

// Grava os valores do aSL4
If Len(aSL4Aux) > 0
	For nX := 1 to Len(aSL4Aux)
		aAdd( aSL4, {} )
		aAdd( aSL4[Len(aSL4)], { "L4_FILIAL"  ,xFilial("SL4") } )
		aAdd( aSL4[Len(aSL4)], { "L4_DATA"    ,aSL4Aux[nX][1] } )
		aAdd( aSL4[Len(aSL4)], { "L4_VALOR"   ,aSL4Aux[nX][5] } )
		aAdd( aSL4[Len(aSL4)], { "L4_FORMA"   ,aSL4Aux[nX][3] } )	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao desses campos direto do aPgtos pois a funcao Lj7GeraOrc   ³
		//³ foi chamada antes da gravação desses campos no SL4                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !IsMoney(aPgtos[Len(aSL4)][3]) 
			If Trim(aPgtos[Len(aSL4)][3]) == "CH"
				aAdd( aSL4[Len(aSL4)], { "L4_ADMINIS"	, aPgtos[Len(aSL4)][4][04] } )
				aAdd( aSL4[Len(aSL4)], { "L4_NUMCART"	, aPgtos[Len(aSL4)][4][07] } )
				aAdd( aSL4[Len(aSL4)], { "L4_AGENCIA"	, aPgtos[Len(aSL4)][4][05] } )
				aAdd( aSL4[Len(aSL4)], { "L4_CONTA"		, aPgtos[Len(aSL4)][4][06] } )
				aAdd( aSL4[Len(aSL4)], { "L4_RG"		, aPgtos[Len(aSL4)][4][09] } )
				aAdd( aSL4[Len(aSL4)], { "L4_TELEFON"	, aPgtos[Len(aSL4)][4][10] } )
				aAdd( aSL4[Len(aSL4)], { "L4_COMP"		, aPgtos[Len(aSL4)][4][08] } )
				aAdd( aSL4[Len(aSL4)], { "L4_TERCEIR"	, aPgtos[Len(aSL4)][4][12] } )
				aAdd( aSL4[Len(aSL4)], { "L4_NOMECLI"	, aPgtos[Len(aSL4)][4][14] } )
			Else
				If Len(aPgtos[Len(aSL4)][4]) >= 5
					aAdd( aSL4[Len(aSL4)], { "L4_ADMINIS"	, aPgtos[Len(aSL4)][4][05] } )
					aAdd( aSL4[Len(aSL4)], { "L4_NUMCART"	, aPgtos[Len(aSL4)][4][04] } )
				EndIf
			EndIf
		EndIf
		If cPaisLoc <> "BRA"
		   aAdd( aSL4[Len(aSL4)], { "L4_MOEDA"   ,aSL4Aux[nX][_MOEDA] } )	
		EndIf
	Next nX
Else
	aAdd( aSL4, {} )
	aAdd( aSL4[Len(aSL4)], { "L4_FILIAL"  ,xFilial("SL4") } )
	aAdd( aSL4[Len(aSL4)], { "L4_DATA"    ,dDataBase } )
	aAdd( aSL4[Len(aSL4)], { "L4_VALOR"   ,0 } )
	aAdd( aSL4[Len(aSL4)], { "L4_FORMA"   ,cMVSimb1 } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa DAV de orçamento filho  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lJob .AND. SL1->(FieldPos("L1_NUMORC")) > 0
	aSL1[aScan(aSL1,{|x|x[1]=="L1_NUMORC"})][2] := ''
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array de retorno                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := { aSL1, aSL2, aSL4 }

Lj7RestArea( aArea )
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o    ³ LJ701AtCartao ³ Autor ³Vendas Clientes³ Data ³ 15/06/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Atualiza a descrição da administradora de cartões em uma  ³±±
±±³           ³ transação TEF quando é selecionado um cartão e passado    ³±±
±±³           ³ outro.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ Venda Assistida.                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function LJ701AtCartao()
Local nI 	  := 0		//controle de loop
Local cCartao := ""
Local lFound  := .F.
                    
//-- Se o array aTefMult for maior que zero não preciso fazer a alteração por aqui, pois será feito na gravação do SL4.
If Len(aTefMult) > 0
	Return .T.
EndIf

For nI := 1 To Len(aPgtos)

	If Alltrim(aPgtos[nI,03]) $ _FORMATEF .AND. ! ( If( ExistBlock("LJ7022") .AND. ExecBlock("LJ7022", .F., .F.), ;
	                                                  Upper(Alltrim(aTefDados[01,08])) $ Upper(Alltrim(SubStr(aPgtos[nI,04,05], 7))), ;
	                                                  Upper(Alltrim(SubStr(aPgtos[nI,04,05], 7))) == Upper(Alltrim(aTefDados[01,08])) ) )

		cCartao := aPgtos[nI,04,05]
		lFound  := .T.
		Exit
	EndIf
Next nI
                                             
If lFound
	SAE->(DbSetOrder(1))
	SAE->(DbSeek(xFilial("SAE")))
	While ! SAE->(EOF())
		If Upper(Alltrim(aTefDados[01,08])) == Upper(Alltrim(Left(SAE->AE_DESC, 16)))
			Exit
		EndIf
		SAE->(DbSkip())
	End
	
	If ! SAE->(EOF())
		aEval(aPgtos, { |x| If( x[03] $ _FORMATEF .AND. x[04,05] == cCartao, ;
		                         x[04,05] := SAE->AE_COD + " - " + SAE->AE_DESC, .T. ) })
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7RecTribºAutor  ³Vendas Clientes     º Data ³  10/21/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Recalculo dos valores totais para atualizacao do orcamento  º±±
±±º          ³e rateio dos itens                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBSERVACAO³Devido a essa funcao ser chamada para recalculo dos orcamen-º±±
±±ºIMPORTANTE³tos que sao finalizados pela funcao "Finaliza Venda" e tam- º±±
±±º          ³bem pela funcao que finaliza os orcamentos gerados pela     º±±
±±º          ³rotina de reservas/pedido, os valores como totais, descontosº±±
±±º          ³acrescimos, devem sempre ser lidos dos arquivos e nao da    º±±
±±º          ³memoria.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7RecTrib( aVlrAcres, 	nDescTotal, nFreDesSeg, cLQFrete,;
							lJob,		lEmiteNf, 	nVlrAcrsFi, aAcrFin	,;
							nValRes)							
							
Local nVlrDescTot  	:= nDescTotal								// Valor total do desconto
Local nVlrSubTot   	:= 0                                     	// Valor do Subtotal
Local lCondNeg     	:= ( Trim( SL1->L1_CONDPG ) == "CN" )    	// VerIfica se eh condicao negociada
Local nPos         	:= 0                                	    // Posicao do produto nos itens do MatxFis
Local nPerDescFin  	:= 0                                     	// Percentual do desconto financeiro
Local nPerAcrs  	:= 0                                     	// Percentual do acrescimo financeiro
Local nPercProduto 	:= 0                                     	// Valor em percentual do produto sobre o valor total
Local nVlrNegoc    	:= 0                                     	// Valor da taxa - condicao negociada
Local nVlUnit      	:= 0					                    // Valor do Item
Local nAcumVlRat   	:= 0                                	    // Valor acumulado do desconto para que seja
Local nVlrTot 	   	:= 0										// Valor total da venda
Local nSomItens    	:= 0										// Valor da soma dos itens para possiveis rateios
Local aSL1 			:= {}										// Array para gravar as informacoes no SL1
Local aItens		:= {}										// Array auxiliar para controlar os arredondamentos
Local nVlrNCCUnit	:= 0										// Valor da NCC "por item"
Local nItensRT      := 0										// Quantidade de Itens para Rateio
Local nPRT          := 0										// Valor para Rateio
Local nVlrDesc		:= 0 										// Valor referente ao desconto financeiro
Local nVlrAcrs		:= 0 										// Valor referente ao acrescimo financeiro
Local nVlrIPI		:= 0										// Valor referente ao IPI
Local nValIPI		:= 0										// Valida IPI
Local nDescTot		:= 0										// Valor do Desconto Total
Local nDescItens	:= 0										// Soma os descontos aplicados nos itens
Local nAuxVlrTot	:= 0										// Variavel auxiliar para o Valor Total
Local nDesct		:= 0										// Acumula desconto proporcional para testar arredondamento
Local nDIfDesc		:= 0										// DIferenca do desconto proporcional   
Local nDecVrUnit 	:= TamSx3("L2_VRUNIT")[2]					// Qde de casas decimais no campo L2_VRUNIT
Local nDecDPro		:= TamSX3("L2_DESCPRO")[2]					// Numero de Decimais do campo L2_DESCPRO
Local nItens		:= 0										// Quantidade de Itens para Rateio
Local nQtdItens		:= 0										// Quantidade de Itens da Venda
Local lPosPremio	:= SL2->(FieldPos("L2_PREMIO")) > 0			// VerIfica se o campo L2_PREMIO existe
Local lPremio       := .F.										// Informa se o item do orcamento faz parte de algum tipo de bonIficacao
Local lDescPg		:= Val(SL1->L1_TIPODES) == 1				// Se o Desconto foi aplicado antes da Condicao de Pgto.
Local nAuxNcc		:= 0										// NCC
Local nDecsAux		:= 2										// Numero de casas decimais
Local lCalcFin		:= (SuperGetMv("MV_CALCFIN",,"M")== "F")  	// Variavel para controle do parametro MV_CALCFIN = [F]inanciado
Local lAtuDesc		:= .T.                                      // Atauliza o valor do desconto
Local nTotItens     := 0										// Valor total dos itens
Local nSomaAux		:= 0 										// soma do acrescimo rateado
Local nVlrSomAcr	:= 0
Local nVrSomIt		:= 0
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )
Local lVerEmpres    := Lj950Acres(SM0->M0_CGC)					// Verifica as filiais da trabalharam com acrescimento separado
Local lR5           := GetRpoRelease("R5")    					                                    // Indica se o release e 11.5
Local nSomAcrRnd	:= 0										// Soma acresimos arredondados
Local nSomItRnd		:= 0										// Soma itens arredondados
Local nAcrDifere	:= 0										// Diferenca dos arredondamentos do acrescimo (nSomaAux - nSomAcrRnd)
Local nItDifere		:= 0 										// Diferenca dos arredondamentos dos itens (LJ7Total() - nSomItRnd)
Local lDistrPrCi	:= .F.										// Define o modo de distribuicao da diferença nas parcelas - de cima para baixo ou ao contrario
Local lOrcFilVen   	:= .F.										// Define se o orcamento for RETIRA mas foi gerado de um orçamento PAI contendo RESERVA e RETIRA
Local nDesFinDif    := 0                                        // Diferenca no valor do desconto financeiro
Local nSomDesFin    := 0                                        // Soma do desconto financeiro 

DEFAULT aVlrAcres	:= {}										// Devera conter o valor do acrescimo por item (proporcionalizado) 
DEFAULT cLQFrete	:= ""										// Recebe conteudo do campo LQ_TPFRETE 1- CIf 2- FOB
DEFAULT nFreDesSeg	:= 0										// Frete + Seguro + Despesas
DEFAULT lJob		:= .F.
DEFAULT lEmiteNF	:= .F.										// Se esta emitando nota ou cupom
DEFAULT nVlrAcrsFi  := 0 										// variavel para calculo de juros sobre valor financiado
DEFAULT aAcrFin	:= {}										// array para calculo de juros sobre valor financiado proporcional ao item
DEFAULT nValRes 	:= 0

If nDescTotal == Nil
	nVlrDescTot := If(!lJob,Lj7T_DescV(2),SL1->L1_DESCONT)								// Valor total do desconto
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega o valor total da venda                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrTot	:= If(!lJob,Round(Lj7T_Total( 2 ), nDecimais),SL1->L1_VLRTOT) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retiro o SubTotal da Venda. Se for finalizacao da venda de um orcamento³
//³filho pega o valor da funcao Lj7or finalizacao da venda de um orcamento³
//|Soma o valor do desconto ao valor total porque o desconto ja foi       |
//|aplicado ao campo L1_VLRTOT.                                           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SL1->L1_ORCRES)
	nVlrSubTot   := SL1->L1_VLRTOT + SL1->L1_DESCONT 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o Valor Total da Venda no caso de o aCols possuir produtos com e sem reserva ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrTot		 := SL1->L1_VLRTOT + NoRound((SL1->L1_JUROS * SL1->L1_VLRTOT)/100,nDecVrUnit)
ElseIf nValSubTot > 0
	nVlrSubTot := Round(Lj7T_SubTotal( 2 ),nDecimais)
Else
	If MaFisFound("NF")
		nVlrSubTot   := MaFisRet(,"NF_TOTAL")
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono os registros e faco o calculo do acrescimo/desconto para     ³
//³a condicao de pagamento selecionada ou acrecimo                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lCondNeg
	DbSelectArea( "SE4" )
	DbSetOrder( 1 )
	DbSeek( xFilial( "SE4" ) + SL1->L1_CONDPG )
	
	nPerDescFin	:= E4_DESCFIN                                    	//Valor do desconto financeiro
	nPerAcrs   	:= E4_ACRSFIN                                    	//Valor do acrescimo financeiro
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se houve acrescimo por fator financeiro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->L1_FATOR > 0
		nPerAcrs := ((SL1->L1_FATOR - 1) * 100)
		If nPerAcrs < 0
			nPerAcrs := 0
		EndIf
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se trabalhar com o conceito de acrescimo separado, ³
	//³nao grava o acrescimo no valor do cupom, pois o    ³
	//³mesmo sera gravado no Contas a receber (SE1)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA") 
		nPerAcrs := 0
	Endif
Else
	nPerAcrs	:= SL1->L1_JUROS
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciono no 1 item do orcamento para efetuar o rateio dos calculos    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL2")
DbSetOrder(1)
DbSeek(xFilial("SL2") + SL1->L1_NUM)

nQtdItens  := 0
nTotItens  := 0

While !Eof() .AND. xFilial("SL2") + SL1->L1_NUM == SL2->L2_FILIAL + SL2->L2_NUM

	lDescISS	:= Posicione("SF4", 1, xFilial("SF4") + SL2->L2_TES, "SF4->F4_ISS") == "S" .AND. LjAnalisaLeg(8)[1]

	If lPosPremio
		lPremio		:= !Empty(SL2->L2_PREMIO)
	EndIf
   	If !lPremio
		nSomItens += SL2->L2_VLRITEM
		nItens ++			// Quantidade de Itens para Rateio
	EndIf

	Aadd(aItens, {	SL2->(Recno()),;          	// [01] Numero do Registro
					SL2->L2_ITEM,;             	// [02] Item da Venda
					SL2->L2_QUANT,;            	// [03] Quantidade
					SL2->L2_VRUNIT,;			// [04] Valor Unitario
					SL2->L2_VLRITEM,;			// [05] Valor do Item
					0,;							// [06] Desconto proporcional ao Item
					NoRound((nPerDescFin	*   (SL2->L2_VLRITEM - nVlrDescTot))/100, TamSx3("L2_VALDESC")[2]),;		// [07] Valor do Desconto Financeiro
					0,;							// [08] Valor do Acrescimo Financeiro
					lDescISS,;                	// [09] Desconsidera desconto?
					lPremio,;					// [10] Premiacao?
					SL2->L2_PRCTAB,;			// [11] Preco de Tabela
					SL2->L2_TES,;				// [12] TES do produto
					SL2->L2_PRODUTO,;			// [13] Codigo do Produto
					SL2->L2_VALDESC	+ NoRound((nPerDescFin	*   (SL2->L2_VLRITEM - nVlrDescTot))/100, TamSx3("L2_VALDESC")[2]) ,;			// [14] desconto Item			
					} )
	If lDescISS
		If nVlrDescTot > 0
			nPRT += NoRound((nVlrDescTot * ((SL2->L2_VLRITEM + SL2->L2_VALIPI) / (SL1->L1_VLRTOT + SL1->L1_CREDITO))), nDecDPro)
		EndIf
	Else
		nItensRT ++
	EndIf
	
	If SL2->(FieldPos( "L2_PREMIO" )) > 0 
		If SL2->L2_PREMIO <> "1"
			nDescItens += SL2->L2_VALDESC
		EndIf
	ElseIf !lJob
		nDescItens += SL2->L2_VALDESC
    EndIf

	nQtdItens := nQtdItens + 1
	nTotItens += (SL2->L2_PRCTAB * SL2->L2_QUANT) - (SL2->L2_VALDESC + SL2->L2_DESCPRO)

	DbSkip()
End

If lJob
	//Recalcula a funcao fiscal
	LjRecalFis(aItens, lJob,lEmiteNF)
	If MaFisFound("NF")
		nVlrSubTot   := MaFisRet(,"NF_TOTAL")
	EndIf	
	nVlrNegoc := nVlrTot - ( nVlrSubTot - nVlrDescTot )	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando este orcamento nao for RESERVA mas foi gerado de um orçamento PAI contendo³
//³ RESERVA e RETIRA, deve ser tratado de forma diferenciado am alguns calculos      ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob .AND. !lMvLjPdvPa .AND. SL1->L1_RESERVA = 'S' .AND. ;
	!EMPTY(SL1->L1_FILRES + SL1->L1_ORCRES) .AND. EMPTY(SL1->L1_PEDRES)
    lOrcFilVen := .T. 
EndIf

If nPRT > 0 .AND. nItensRT > 0
	nPRT := NoRound(( nPRT / nItensRT ), nDecDPro)
Else
	nPRT := 0
EndIf

If lJob
	nAuxNcc	   := 0
	nDecsAux   := MsDecimais(1)
Else
	nAuxNcc	   := nNccUsada	   
	nDecsAux   := nDecimais	
EndIf 

For nPos := 1 to nQtdItens
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³VerIfica a proporcao ref. a cada item da venda                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPercProduto	:= (aItens[nPos][__VLRITEM] / nSomItens) * 100
	nVlUnit			:= aItens[nPos][__VRUNIT]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ4ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³VerIfica a proporcao ref. a NCC utilizada (a NCC nao deverah entrar no ³
	//³calculo de juros do montante restante.)                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrNCCUnit := Round((nAuxNcc * nPercProduto) / 100, nDecsAux)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Checa se o desconto total foi efetuado antes ou depois de informada a  ³
	//³condicao de pagamento. Para os casos de arredontamento da venda.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (lDescPg .OR. AllTrim(SL1->L1_TIPODES) == "0") .AND. !aItens[nPos][__PREMIO]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faco a proporcao do desconto no total para cada item da venda          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aItens[nPos][__DESCISS]
			aItens[nPos][__DESCPRO] := Round((((nVlrDescTot * nPercProduto) / 100) + nPRT), nDecsAux)
		EndIf
		If !lOrcFilVen .AND. !lJOB
			nVlUnit := (((nVlUnit * aItens[nPos][__QUANT]) - aItens[nPos][__DESCPRO]) / aItens[nPos][__QUANT])
		EndIf
	EndIf  

	//Incluir no array de acrescimo o item da venda
	Aadd(aVlrAcres, 0)

	If nPerDescFin > 0
		aItens[nPos][__DESCFIN]	:= NoRound((( nVlUnit * aItens[nPos][__QUANT]) * nPerDescFin) / 100, nDecVrUnit)
		nVlUnit					-= NoRound( ( nVlUnit * nPerDescFin) / 100, nDecVrUnit)
	ElseIf nPerAcrs > 0
		If lCalcFin
			aItens[nPos][__ACRSFIN]	:= NoRound(((nVlrAcrsFi / SL1->L1_VLRTOT) * (nVlUnit * aItens[nPos][__QUANT])), nDecVrUnit)
			nVlUnit     			+= NoRound(((nVlrAcrsFi / SL1->L1_VLRTOT) * nVlUnit), nDecVrUnit)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alimenta o array de acrescimo proporcional ao item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdd(aAcrFin, aItens[nPos][__ACRSFIN])
		Else
			If SL1->L1_TIPOJUR == 1 
				aItens[nPos][__ACRSFIN]	:= NoRound(((((nVlUnit + nValIPI) - (nVlrNCCUnit/aItens[nPos][__QUANT])) * aItens[nPos][__QUANT]) * nPerAcrs) / 100, nDecVrUnit)
				nVlUnit	+= NoRound( (( ((nVlUnit + nValIPI) - (nVlrNCCUnit/aItens[nPos][__QUANT])) * nPerAcrs ) / 100), nDecVrUnit )
			Else 
				aItens[nPos][__ACRSFIN]	:= NoRound( ( (aAcrescimo[1] * nPercProduto)  / 100) , nDecVrUnit)
				nVlUnit	+= NoRound( ( (aAcrescimo[1] / aItens[nPos][__QUANT] * nPercProduto)  / 100), nDecVrUnit )
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Checa se o desconto total foi efetuado antes ou depois de informada a  ³
	//³condicao de pagamento. Para os casos de arredontamento da venda.       ³
	//³VerIfica tbem se ha desconto financeiro para efetuar a proporcionaliza-³
	//³cao                                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Val(SL1->L1_TIPODES) == 2 .AND. (Lj7T_Subtotal(2) - Lj7T_Total(2) > 0) .AND. !aItens[nPos][__PREMIO]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faco a proporcao do desconto no total para cada item da venda          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !aItens[nPos][__DESCISS]
			aItens[nPos][__DESCPRO]	:= Round((((nVlrDescTot * nPercProduto) / 100) + nPRT),nDecsAux)
		EndIf
		nVlUnit := (nVlUnit * aItens[nPos][__QUANT] - aItens[nPos][__DESCPRO]) / aItens[nPos][__QUANT]
	EndIf

    If nVlUnit <> aItens[nPos][__VRUNIT] .AND. nMvLjTpDes <> 2
		//Atualiza o Valor Unitario do Item
		aItens[nPos][__VRUNIT]	:= nVlUnit

		//Atualiza o Valor Total do Item
		aItens[nPos][__VLRITEM]	:= nVlUnit * aItens[nPos][__QUANT]

    ElseIf nVlUnit <> aItens[nPos][__VRUNIT] 
    	//Atualiza o Valor Unitario do Item
		aItens[nPos][__VRUNIT]	:= A410Arred(nVlUnit,"D2_TOTAL")

		//Atualiza o Valor Total do Item
		aItens[nPos][__VLRITEM]	:= A410Arred(nVlUnit * aItens[nPos][__QUANT],"D2_TOTAL")
	EndIf
    
	//Acumula total dos Itens
	nAcumVlRat	+= aItens[nPos][__VLRITEM]

	//Acumula total do Desconto Proporcional
	nDesct	+= aItens[nPos][__DESCPRO] + aItens[nPos][__DESCFIN]

	// Atualiza a matriz de acrescimo.
	aVlrAcres[Len(aVlrAcres)] := aItens[nPos][__ACRSFIN]
Next nPos

For nPos := 1 to Len(aVlrAcres)
	nSomaAux += aVlrAcres[nPos]
Next nPos

nVlrSomAcr := nVlrAcrsFi - nSomaAux

If Abs(nVlrSomAcr) <= (1/(10 ** nDecsAux))
	aVlrAcres[Len(aVlrAcres)] += nVlrSomAcr
	aItens[Len(aItens)][__ACRSFIN] := NoRound( ( aItens[Len(aItens)][__ACRSFIN] + nVlrSomAcr ), nDecVrUnit )
EndIf

If nVlrAcrsFi > 0 .AND. Lj7T_DescV(2) == 0
	For nPos := 1 to Len(aItens)
		nVrSomIt += aItens[nPos][__VLRITEM]
	Next nPos
	
	nVlrSomAcr := ( Lj7T_Total(2) ) - nVrSomIt
	
	If nVlrSomAcr <> 0
		aItens[Len(aItens)][__VLRITEM] := A410Arred( aItens[Len(aItens)][__VLRITEM] + nVlrSomAcr,"D2_TOTAL",nMoedaCor)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a dIferenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDIfDesc	:=	nVlrDescTot - nDesct

If (nVlrDescTot == nDifDesc) .AND. nVlrDescTot > 0 .AND. lJob
	nDifDesc := 0
	lAtuDesc := .F.
	nDescTot := nVlrDescTot
EndIf
If nDIfDesc > 0
	lDistrPrCi := nDIfDesc <= (2 / (10 ** nDecsAux))
	nPos := IIf (lDistrPrCi, nItens, 1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Distribui a dIferenca entre os itens ate que a mesma seja³
	//³eliminada                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !(nDIfDesc == 0) .AND. (nPos <= nItens)
		If !aItens[nPos][__PREMIO]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso o sistema esteja utilizando 2 casas decimais e a dIferença seja menor    ³
			//³do que isso (por exemplo: 0,008 nao deve proporcionalizar, pois dara dIferenca³
			//³no momento da impressao, e com isso ocorrera erro.                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nDIfDesc >= (1 / (10 ** nDecsAux))
				If NoRound((aItens[nPos][__VLRITEM] - nDIfDesc) / aItens[nPos][__QUANT], nDecsAux) < (1 / (10 ** nDecsAux))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se o valor do item e' pequeno faz o ajuste deixando 1 centavo no VrUnit³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aItens[nPos][__VRUNIT] := (1 / (10 ** nDecVrUnit))

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Subtrai da variavel somente a dIferenca que sera ajustada aqui.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDIfDesc -= (aItens[nPos][__VLRITEM] - (aItens[nPos][__VRUNIT] * aItens[nPos][__QUANT]))

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona ao desconto proporcional a dIferenca que foi utilizada aqui.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aItens[nPos][__DESCPRO] += (aItens[nPos][__VLRITEM] - (aItens[nPos][__VRUNIT] * aItens[nPos][__QUANT]))

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Recalcula o valor total do item de acordo com o VrUnit*Qtd³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aItens[nPos][__VLRITEM] := (aItens[nPos][__VRUNIT] * aItens[nPos][__QUANT])
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se o valor do item permite entao faz o ajuste total                    ³
					//³Soma a dIferenca no desconto desse item porque o ajuste sera feito aqui³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aItens[nPos][__DESCPRO] += nDIfDesc

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se aumentou o desconto entao diminui o valor do item na mesma proporcao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aItens[nPos][__VLRITEM] -= nDIfDesc
					nAcumVlRat -= nDIfDesc
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Recalcula o valor unitario do item de acordo com o VrTotItem/Qtd³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aItens[nPos][__VRUNIT] := NoRound(aItens[nPos][__VLRITEM] / aItens[nPos][__QUANT], nDecVrUnit)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Como toda a dIferenca foi utilizada entao zera a variavel para sair do laco (while)³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDIfDesc := 0
				EndIf
			EndIf
		EndIf
		IIf (lDistrPrCi, nPos --, nPos ++)
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui o valor do Frete,Seguro e Despesas na variavel nAcumVlRat       ³
//³Se lOrcFilVen for TRUE o Frete deve vir do SL1 e nao da Memoria		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAcumVlRat += Lj7CalcFrete(lJob .OR. lOrcFilVen) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui o valor do ICMS solidario na variavel nAcumVlRat                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAcumVlRat += If( MaFisFound("NF"), MafisRet(,"NF_VALSOL"), 0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui o valor do IPI na variavel nAcumVlRat                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAcumVlRat += If( MaFisFound("NF"), MafisRet(,"NF_VALIPI"), 0 )

nAcumVlRat := A410Arred(nAcumVlRat,"D2_TOTAL",nMoedaCor)

If nAcumVlRat < nVlrTot
	nAuxVlrTot	:= nVlrTot

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o valor acumulado for dIferente do valor total, verIfica antes no SL4 se o orcamento nao eh com reserva³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SL4")
	DbSetOrder(1)
	DbSeek(xFilial("SL4")+SL1->L1_NUM)
	nVlrTot := 0
	While SL4->(!Eof()) .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial("SL4") + SL1->L1_NUM
		nVlrTot	+= SL4->L4_VALOR
		DbSkip()
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o valor continuar a ser menor, mantem o valor TOTAL do retorno da funcao Lj7T_Total() ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nAcumVlRat < nVlrTot
    	nVlrTot := nAuxVlrTot
    EndIf

	nDIferenca 	:= NoRound((nVlrTot - nAcumVlRat) / nQtdItens, nDecsAux)
	nResto 		:= ((nVlrTot - nAcumVlRat) - (nDIferenca * nQtdItens))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compara o valor do item*qtde baseado no SL2 com o valor gerado na soma do aCols (Arredondado), ³
	//³se dIferente faz o ajuste do arredondamento.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nPos := 1 to nQtdItens
   		If !aItens[nPos][__PREMIO] .AND. aItens[nPos][__VLRITEM] <> Round(aItens[nPos][__VRUNIT] * aItens[nPos][__QUANT], nDecsAux)
			aItens[nPos][__VLRITEM] += nDIferenca
			If nResto > 0
				aItens[nPos][__VLRITEM]	+= 0.01
				nResto 			-= 0.01
			EndIf
			aItens[nPos][__VRUNIT] := NoRound(aItens[nPos][__VLRITEM] / aItens[nPos][__QUANT], nDecVrUnit)
		EndIf	
	Next nPos
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Arredonda o acrescimo dos itens, do mesmo modo que sera gravado na MatxFis	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	For nPos = 1 To Len(aItens)
		aItens[nPos][__ACRSFIN]	:= A410Arred(aItens[nPos,__ACRSFIN], "F3_VALOBSE")
		aVlrAcres[nPos] 		:= aItens[nPos][__ACRSFIN]
		nSomAcrRnd				+= aVlrAcres[nPos]
		nSomItRnd				+= A410Arred(aItens[nPos,__VLRITEM], "D2_TOTAL") - MaFisRet(nPos,"IT_DEDICM") 
   		nSomDesFin 				+= aItens[nPos][__DESCFIN]
	Next nPos
	                                            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Armazena a dizima do valor cheio menos o valor arredondado	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nMvLjTpDes <> 2
		nAcrDifere := Round(NoRound(nSomaAux, nDecsAux) - nSomAcrRnd, nDecsAux)
	  	nDesFinDif := Round(NoRound(((MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2))* nPerDescFin) / 100, TamSx3("L2_VRUNIT")[2]) - nSomDesFin, nDecVrUnit )
    Else
		nAcrDifere := Round(A410Arred(nSomaAux, nDecsAux) - nSomAcrRnd, nDecsAux)
		nDesFinDif := Round(A410Arred(((MaFisRet(,"NF_TOTAL") - Lj7T_DescV(2))* nPerDescFin) / 100, "D2_DESCON" ) - nSomDesFin , nDecVrUnit)
	EndIf
	
	nItDifere  := Round((Lj7T_Total(2) - Lj7CalcFrete(lJob)) - nSomItRnd, nDecsAux)
	// Subtrai o Valor da Reserva para calcular a diferença correta quando for Orcamento Filho Retira 
	nItDifere := IIf (lOrcFilVen, nItDifere - nValRes, nItDifere)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Aplica ajuste da dizima de acrescimo ou desconto financeiro no ultimo item	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nAcrDifere <> 0 
		aItens[Len(aItens)][__ACRSFIN] 	+= nAcrDifere           
		aVlrAcres[Len(aItens)] 			+= nAcrDifere           
	ElseIf nDesFinDif <> 0 
        aItens[Len(aItens)][__DESCFIN] 	+= nDesFinDif
        aItens[Len(aItens)][__DESCITEM] := aItens[Len(aItens)][__DESCFIN] 
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Aplica ajuste da dizima do valor dos itens no ultimo item	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItDifere <> 0  
		aItens[Len(aItens)][__VLRITEM] 	+= nItDifere
		aItens[Len(aItens)][__VRUNIT] 	:= A410Arred(aItens[Len(aItens)][__VLRITEM] / aItens[Len(aItens)][__QUANT], "D2_TOTAL")
	EndIf
	
EndIf	
//Recalcula a funcao fiscal
LjRecalFis(aItens, lJob, lEmiteNF, nQtdItens, IIf (!lJob,nSomItRnd,nTotItens), lOrcFilVen )

//Inicializa nValRes para receber total de itens reserva atualizado com descontos proporcionais
nValRes := 0
Begin Transaction
For nPos := 1 to nQtdItens
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona TES para verIficar se a apuracao eh pelo bruto ou liquido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SF4")
	DbSetOrder(1) // F4_FILIAL+F4_CODIGO
	DbSeek(xFilial("SF4") + aItens[nPos][__TES])
	
	DbSelectArea("SL2")
	DbGoto(aItens[nPos][__RECNO])			// Posiciona no Item da Venda

	RecLock("SL2", .F.)
	
	If lAtuDesc
		REPLACE L2_VRUNIT  WITH aItens[nPos][__VRUNIT]
		REPLACE L2_VLRITEM WITH aItens[nPos][__VLRITEM]
		REPLACE L2_DESCPRO WITH aItens[nPos][__DESCPRO] + aItens[nPos][__DESCFIN]		//Desconto Total + Desconto Financeiro
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizacao dos campos do SL2 com o calculo dos impostos retornados   ³
	//³ pela MATXFIS                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisFound("IT", nPos)
		//Apos a atualizacao, retiro os valores de ISS, ICMS e IPI para atualizacao da base
		REPLACE L2_VALISS  WITH MaFisRet(nPos,"IT_VALISS")
		REPLACE L2_BASEICM WITH MaFisRet(nPos,"IT_BASEICM")
		REPLACE L2_VALICM  WITH MaFisRet(nPos,"IT_VALICM")
		REPLACE L2_VALIPI  WITH MaFisRet(nPos,"IT_VALIPI")
		REPLACE L2_BRICMS  WITH MaFisRet(nPos,"IT_BASESOL")
		REPLACE L2_ICMSRET WITH MaFisRet(nPos,"IT_VALSOL")
		REPLACE L2_VALFRE  WITH MaFisRet(nPos,"IT_FRETE")
		REPLACE L2_SEGURO  WITH MaFisRet(nPos,"IT_SEGURO")
		REPLACE L2_DESPESA WITH MaFisRet(nPos,"IT_DESPESA")
		REPLACE L2_CF 	   With MaFisRet(nPos,"IT_CF")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para o acerto de PIS e COFINS (retencao e apuracao pelo liquido), faz-se necessario alterar           ³
		//³a base de calculo atraves da funcao MAFISALT, visto que valores que sao acrescidos aos itens vendidos,³
		//³sao escolhidos apos ja' ter sido calculado o imposto.                                                 ³
		//³Acerta valores de Cofins, quando retencao ou apuracao pelo liquido                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If (SL2->(FieldPos("L2_BASECF2"))  > 0 .AND. SL2->(FieldPos("L2_VALCF2")) > 0);
        	.AND. (SA1->A1_RECCOFI == "S" .OR. SF4->F4_COFBRUT <> "1") .AND. SF4->F4_PISCOF <> "4"
			REPLACE L2_BASECF2 WITH MaFisRet(nPos,"IT_BASECF2")
			REPLACE L2_VALCF2  WITH MaFisRet(nPos,"IT_VALCF2")
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acerta valores de Pis, quando retencao ou apuracao pelo liquido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SL2->(FieldPos("L2_BASEPS2")) > 0 .AND. SL2->(FieldPos("L2_VALPS2")) > 0);
			.AND. (SA1->A1_RECPIS == "S" .OR. SF4->F4_PISBRUT <> "1") .AND. SF4->F4_PISCRED <> "3"
			REPLACE L2_BASEPS2 WITH MaFisRet(nPos,"IT_BASEPS2")
			REPLACE L2_VALPS2  WITH MaFisRet(nPos,"IT_VALPS2")
        EndIf
	EndIf
	MsUnlock()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acumula os Descontos / Acrescimos para gravacao do SL1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDescTot += aItens[nPos][__DESCPRO]  					// Desconto Total
	nVlrDesc += aItens[nPos][__DESCFIN]						// Desconto Financeiro
	nVlrAcrs += aItens[nPos][__ACRSFIN]						// Acrescimo Financeiro

	If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2"	// Armazena o valor dos itens de reserva
		nValRes += SL2->L2_VLRITEM
	EndIf
Next nPos

End Transaction

If MaFisFound("NF")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajuste da gravacao dos dados do SL1 para a venda                                                 ³
	//³                                                                                                  ³
	//³ Exemplo de gravavao dos campos                                                                   ³
	//³ Venda de 1 item de R$100,00 com:                                                                 ³
	//³                          L1_VLRTOT   L1_DESCONT   L1_VLRLIQ   L1_VALBRUT   L1_VALMERC  L1_JUROS  ³
	//³ Acresc.financ de 10%        100.00         0.00      110.00      110.00       100.00      10.00  ³
	//³ Descon.financ de 10%        100.00         0.00       90.00       90.00       100.00       0.00  ³
	//³ Descon.total  de 10%         90.00        10.00       90.00       90.00       100.00       0.00  ³
	//³ Descon.item   de 10%         90.00         0.00       90.00       90.00       100.00       0.00  ³
	//³	                                                                                                 ³
	//³ Obs.1: A gravacao dos campos tem como base a gravacao da Venda Balcao para mantermos             ³
	//³ o legado das customizacoes.                        ³                                             ³
	//³                                                                                                  ³
	//³ Obs.2: Nao eh necessario dar um RecLock no SL1, pois esta preso desde o da rotina                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrIPI	:= MaFisRet(,"NF_VALIPI")
	
	DbSelectArea( "SL1" )
	aSL1 := {}
	aAdd( aSL1, { "L1_VLRTOT",		SL1->L1_VALMERC - nDescItens - nDescTot + nVlrIPI })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se trabalhar com o conceito de acrescimo separado, ³
	//³nao grava o acrescimo no valor do cupom, pois o    ³
	//³mesmo sera gravado no Contas a receber (SE1)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")
		aAdd( aSL1, { "L1_VLRLIQ",		SL1->L1_VALMERC + nFreDesSeg - nVlrDesc - nDescTot - nDescItens + nVlrIPI })
		aAdd( aSL1, { "L1_VALBRUT",		SL1->L1_VALMERC + nFreDesSeg - nVlrDesc - nDescTot - nDescItens + nVlrIPI })
	Else
		aAdd( aSL1, { "L1_VLRLIQ",		SL1->L1_VALMERC + nVlrAcrs + nFreDesSeg - nVlrDesc - nDescTot - nDescItens + nVlrIPI })
		aAdd( aSL1, { "L1_VALBRUT",		SL1->L1_VALMERC + nVlrAcrs + nFreDesSeg - nVlrDesc - nDescTot - nDescItens + nVlrIPI })
	Endif
	aAdd( aSL1, { "L1_VALICM",		MaFisRet(,"NF_VALICM") } )
	aAdd( aSL1, { "L1_VALIPI",		MaFisRet(,"NF_VALIPI") } )
	aAdd( aSL1, { "L1_VALISS",		MaFisRet(,"NF_VALISS") } )
	aAdd( aSL1, { "L1_BRICMS",		MaFisRet(,"NF_BASESOL") } )
	aAdd( aSL1, { "L1_ICMSRET",		MaFisRet(,"NF_VALSOL") } )
	Lj7GeraSl( "SL1", aSL1, .F., .F. )
EndIf

Return (NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³L7CriaCxa ³ Autor ³ Vendas Clientes       ³ Data ³ 09/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VerIfica se caixa existe(tratamento multi-moeda).O portador³±±
±±³          ³do titulo(caixa) e definido pela moeda                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := L7CriaCxa(ExpN1,ExpC2,ExpC3,ExpC4)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Moeda do titulo                                    ³±±
±±³          ³ ExpC2 - Codigo do Caixa logado                             ³±±
±±³          ³ ExpC3 - Codigo da agencia do Caixa                         ³±±
±±³          ³ ExpC4 - Codigo da conta do Caixa                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function L7CriaCxa( nMoeda , cCodigo , cAgencia , cConta )
Local cNome
Local cNReduz
Local cAlias := Alias()
Local nOrd   := IndexOrd()
Local nRec   := Recno()

DEFAULT cAgencia := "."
DEFAULT cConta   := "."

cNome   := SA6->A6_NOME
cNReduz := SA6->A6_NREDUZ

DbSelectArea("SA6")
DbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se banco nao encontrado, cria um novo caixa para a moeda do titulo³
//³O codigo desta caixa sera igual ao corrente com a dIferenca de que³
//³sua agencia eh o MV_SIMB da moeda                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !DbSeek(xFilial("SA6")+cCodigo+SuperGetMV("MV_SIMB"+AllTrim(Str(nMoeda))))
	Reclock( "SA6", .T. )
	REPLACE A6_FILIAL  WITH xFilial("SA6")
	REPLACE A6_COD 	   WITH cCodigo
	REPLACE A6_AGENCIA WITH SuperGetMV("MV_SIMB"+AllTrim(Str(nMoeda)))
	REPLACE A6_NUMCON  WITH cConta
	REPLACE A6_NOME	   WITH cNome
	REPLACE A6_NREDUZ  WITH cNReduz
	REPLACE A6_MOEDA   WITH nMoeda
	REPLACE A6_DATAABR WITH dDatabase
	REPLACE A6_HORAABR WITH Substr(Time(),1,5)
	REPLACE A6_DATAFCH WITH CtoD("  /  /  ")
	REPLACE A6_HORAFCH WITH "  :  "
	MsUnlock()
EndIf

DbSelectArea(cAlias)
DbSetOrder(nOrd)
DbGoto(nRec)

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7PrepGrvºAutor  ³Vendas Clientes     º Data ³  09/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara os arrays utilizados na gravacao dos impostos      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PrepGrvImp()
Local aDadosImps  := {}
Local aImposto    := {}
Local nPosDtTes	  := Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_TES"}) 		// Posicao do Codigo do TES
Local nPosItem		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]		// Posicao do numero do item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao do Codigo do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]		// Posicao da Quantidade
Local nPosVrUnit	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local nValImp     := 0
Local nValBas     := 0
Local nTotImp     := 0
Local nX          := 0
Local nI 		  := 0
Local nE          := 0
Local nPosCpo     := 0

aImpsSL1 := {}
aImpsSL2 := {}

For nX := 1 To Len(aCols)
	If !aCols[nX][Len(aHeader)+1]
		aDadosImps := TesImpInf(aColsDet[nX][nPosDtTes])
		AAdd(aImpsSL2,{aCols[nX][nPosProd],aColsDet[nX][nPosDtTes],{}})
		For nI := 1 To Len(aDadosImps)                                                 
		  	If (nE := Ascan( aImpsSL1,{|x| x[1] == aDadosImps[nI,1]})) == 0
		       	AAdd(aImpsSL1,{aDadosImps[nI][1],"L1_"+Substr(aDadosImps[nI][6],4,7),0,"L1_"+Substr(aDadosImps[nI][8],4,7),0,aDadosImps[nI][3],aDadosImps[nI][9],0})		    		    
				nE := Len(aImpsSL1)
		  	EndIf
		    cIndImp := Substr(aDadosImps[nI][2],10,1)               
		  	nPosCpo := aScan(aHeaderDet,{|x| Trim(x[2]) == "LR_VALIMP"+cIndImp})
		    nValImp := aColsDet[nX][nPosCpo]
		  	nPosCpo := aScan(aHeaderDet,{|x| Trim(x[2]) == "LR_BASIMP"+cIndImp})
		  	nValBas := aColsDet[nX][nPosCpo]
		  	
		   	Lj7GeraImp( @aImposto            , aDadosImps[nI] , nValImp , aCols[nX][nPosQuant] , ;
		   	            aCols[nX][nPosVrUnit], 1              , cIndImp , nValBas               )			   
		   	
		   	AAdd(aImpsSL2[Len(aImpsSL2)][3],aClone(aImposto))
		   	nTotImp += (nValImp * aImposto[10,Val(SubStr(aImposto[5],2,1))])			   
		   	aImpsSL1[ nE,3 ] += A410Arred(aImpsSL2[len(aImpsSL2)][3][nI][4],"L1_VALIMP1",nMoedaCor)	//Valor do imposto no cabecalho		   			   
		   	aImpsSL1[ nE,5 ] += aImpsSL2[len(aImpsSL2)][3][nI][3]										//Base do imposto no cabecalho		   			   		   
		   	aImpsSL1[ nE,8 ] += nValImp 				   		   										//Total sem arredondamento
		Next nI
		AAdd(aImpsSL2[Len(aImpsSL2)],aCols[nX][nPosItem])				
		AAdd(aImpsSL2[Len(aImpsSL2)],.F.)				   	           					      
	Else
	   AAdd(aImpsSL2,{aCols[nX][nPosProd],aColsDet[nX][nPosDtTes],{}})	
	EndIf
Next nX

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GeraImpºAutor  ³Vendas Clientes     º Data ³  09/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o array com os dados dos impostos incidentes em um    º±±
±±º          ³ determinado produto                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GeraImp( aImposto , aInfo, nValImp , nQuant , ;
                     nVlrUnit , nX   , cIndImp ,nValBas )

Local cCpoVlrItem := ""
Local cCpoBaseIte := ""
Local cCpoVlrCab  := ""
Local cCpoBaseCab := ""

cCpoVlrItem := "L2_"+SubStr(aInfo[2],4,7)   //Campo de gravacao do valor do imposto no item
cCpoBaseIte := "L2_"+SubStr(aInfo[7],4,7)   //Campo de gravacao da base do imposto no item
cCpoVlrCab  := "L1_"+SubStr(aInfo[6],4,7)   //Campo de gravacao do valor do imposto no cabecalho
cCpoBaseCab := "L1_"+SubStr(aInfo[8],4,7)   //Campo de gravacao da base do imposto no cabecalho

aImposto := {}                   //Limpa o array para que armazene somente os 
 						         //dados do imposto que está sendo calculado

AAdd( aImposto, aInfo[1] )       							//Codigo do imposto
AAdd( aImposto, aInfo[9] )       							//Aliquota do imposto  
AAdd( aImposto, nValBas )        							//Base do Imposto
AAdd( aImposto, a410Arred(nValImp,"L2_VALIMP1",nMoedaCor)) 	//Valor do imposto - F1CHI
AAdd( aImposto, aInfo[4] + aInfo[3] + aInfo[5] )   		//FC_INCDUPL/FC_INCNOTA/FC_CREDITA
AAdd( aImposto, cCpoVlrItem )
AAdd( aImposto, cCpoBaseIte )
AAdd( aImposto, cCpoVlrCab )
AAdd( aImposto, cCpoBaseCab )
AAdd( aImposto, {1,-1,0} )                
AAdd( aImposto, nQuant )  
AAdd( aImposto, nVlrUnit )

Return( Nil )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj7DocsCF ³ Autor ³Vendas Clientes        ³ Data ³ 23/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela para digitacao de documentos para clientes tipo Consu-³±±
±±³          ³ midor Final cuja venda seja superior ao determinado no pa- ³±±
±±³          ³ rametro MV_LIMCFIS                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj7DocsCF()                 							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Venda Assistida (Loc. Argentina)                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj7DocsCF(aDadosCF)   
Local lRet      := .F.
Local cCbxTpDoc := ""
Local nPosDocCF
Local aTipoDoc  := {}
Local aTipoCI   := {}
Local aAreaSX3  := {}
Local aAreaSX5  := {}
Local aArea     := GetArea()
Local oDlgLojaDocs
Local oTipoDoc
Local oTipoCI

DbSelectArea("SX3") 
aAreaSX3 := GetArea()
DbSetOrder(2)
If DbSeek("LS_TPDOCCF")
   cCbxTpDoc  := X3CBox()  //O combo box pode variar de impressora para impressora
EndIf   
RestArea(aAreaSx3)

While .T.
   nPosDocCF  := At(";",cCbxTpDoc)
   If !Empty(cCbxTpDoc) 
      If nPosDocCF > 0  //Preenche no array aTipoDoc com as opcoes disponiveis
         Aadd(aTipoDoc,Substr(cCbxTpDoc,1,nPosDocCF-1))   
      Else //Ultimo elemento
         nPosDocCF  := Len(cCbxTpDoc)
         Aadd(aTipoDoc,Substr(cCbxTpDoc,1,nPosDocCF))         
         Exit
      EndIf   
      cCbxTpDoc  := Substr(cCbxTpDoc,nPosDocCF+1)
   Else
      Exit   
   EndIf
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca os tipos de CI na tabela "OC" do arq. SX5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX5")
aAreaSX5 := GetArea()
If DbSeek(xFilial("SX5")+"OC")
   While xFilial("SX5")+"OC" == SX5->X5_FILIAL+AllTrim(SX5->X5_TABELA)
      If Substr(X5Descri(),4,3) == "CI "
         Aadd(aTipoCI,Substr(X5Descri(),1,2)+"-"+Substr(X5Descri(),4))
      EndIf
      DbSkip()
   End
EndIf
RestArea(aAreaSX5)

DEFINE MSDIALOG oDlgLojaDocs FROM 12, 14 TO 23, 80 TITLE STR0036; //"Dados para Consumidor Final"
STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgVA
												
@ 00.3 , 01 TO 5,31.2 OF oDlgLojaDocs

@ 01.0 , 01.5 SAY STR0037 //"Tipo do Documento"
@ 12.0 , 69.5 MSCOMBOBOX oTipoDoc VAR aDadosCF[2] ITEMS aTipoDoc OF oDlgLojaDocs SIZE 92,40 ON CHANGE Lj7TipoDoc(aDadosCF[2],oTipoCI) PIXEL

//Tipo CI
@ 12.0 , 163  MSCOMBOBOX oTipoCI VAR aDadosCF[3] ITEMS aTipoCI OF oDlgLojaDocs SIZE 82,40 PIXEL
oTipoCI:Hide()
						
@ 02.0 , 01.5 SAY STR0038 //"Numero do Documento"
@ 25.0 , 69.5 MSGET aDadosCF[1] RIGHT SIZE 92,10 OF oDlgLojaDocs PIXEL PICTURE PesqPict("SLS","LS_DOCCF")

@ 03.0 , 01.5 SAY STR0039 //"Nome do Cliente"
@ 37.0 , 69.5 MSGET aDadosCF[4] RIGHT SIZE 175,10 OF oDlgLojaDocs PIXEL 

@ 04.0 , 01.5 SAY STR0040 //"Endereco"
@ 49.0 , 69.5 MSGET aDadosCF[6] RIGHT SIZE 175,10 OF oDlgLojaDocs PIXEL 
					

DEFINE SBUTTON FROM 70,103 TYPE 1 ACTION (If(Lj7VldCF(aDadosCF),lRet := .F.,;
(lRet:= .T.,If(aDadosCF[2]<>"6",aDadosCF[3] := "",aDadosCF[3] := Substr(aDadosCF[3],1,2));
,oDlgLojaDocs:End()))) ENABLE OF oDlgLojaDocs

DEFINE SBUTTON FROM 70,136 TYPE 2 ACTION (lRet:= .F.,oDlgLojaDocs:End()) ENABLE OF oDlgLojaDocs
						
ACTIVATE MSDIALOG oDlgLojaDocs

RestArea(aArea)

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj7VldCF  ³ Autor ³ Vendas Clientes       ³ Data ³ 23/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VerIfica se todos os dados do Cliente foram digitados na   ³±±
±±³          ³ tela quando Consumidor Final e venda > MV_LIMCFIS          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj7VldCF()                 							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Venda Assistida (Loc. Argentina)                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj7VldCF(aDadosCF)
Local lRet  

lRet  := Empty(aDadosCF[2]) .OR. Empty(aDadosCF[1]) .OR. Empty(aDadosCF[4]) .OR. Empty(aDadosCF[6])

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj7TipoDoc³ Autor ³ Vendas Clientes       ³ Data ³ 23/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tratamento para tipo de documento CI                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lj7TipoDoc(cTipoDocCF,oTipoCI)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Venda Assistida (Loc. Argentina)                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj7TipoDoc(cTipoDocCF,oTipoCI)

If cTipoDocCF == "6"  //CI
   oTipoCI:Show()              		   		   
Else
   oTipoCI:Hide()              		   		      
EndIf
oTipoCI:Refresh()		   		                   		      
   
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj7SerArg    ³ Autor ³ Vendas Clientes       ³Data  ³29/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Indica a serie da fatura/cupom fiscal dependendo do tipo de   ³±±
±±³          ³ cliente(Loc. Argentina)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := Lj7SerArg()                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1 := Serie                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Venda Assistida     									         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Lj7SerArg()
Local cTipoCli   := ""
Local cSerieDoc  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relacao Tipo de Cliente x Serie  ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³Tipo Cliente      ³ Serie        ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³E(Exportacao)   	 ³ E		    ³
//³F(Cons. Final)    ³ B            ³
//³M(Monotrib.)      ³ B            ³
//³N(Resp.Nao Insc.) ³ B            ³
//³S(Nap Sujeito)    ³ B            ³
//³X(Isento) 	     ³ B            ³
//³I(Inscrito)       ³ A            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipoCli  := Posicione( "SA1",1,xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA,"SA1->A1_TIPO" )
If cTipoCli == "E"	        
   cSerieDoc := "E"	   
ElseIf cTipoCli $ "F|M|N|S|X"
   cSerieDoc := "B"	   
Else
   cSerieDoc := "A"	   	      
EndIf   

Return (cSerieDoc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LJ7ImpCH ³ Autor ³  Vendas Clientes      ³ Data ³26/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza impressao do cheque                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LJ7ImpCH(aImpCheque)
Local nI		:= 0		//controle de loop
Local lTemCH	:= .F.
Local cObs		:= ""
Local cVerso	:= ""
Local cFavorec
Local cCidade
Local cBanco
Local nValor
Local dEmissao
Local cAgencia
Local cConta
Local cCheque

For nI := 1 To Len(aPgtos)
	If AllTrim(aPgtos[nI][3]) == AllTrim(MVCHEQUE)
		lTemCH := .T.
		Exit
	EndIf
Next nI
	
If lTemCH
	cFavorec := SM0->M0_NOME
	cCidade  := Left(SM0->M0_CIDCOB,15)
	cCidade  := If(Empty(cCidade), "Sao Paulo", cCidade)
	For nI := 1 To Len(aPgtos)
		If AllTrim(aPgtos[nI][3]) == AllTrim(MVCHEQUE)
			cBanco   := Substr(aPgtos[nI][4][4],1,3)
			nValor   := aPgtos[nI][2]
			If SuperGetMV("MV_DATCHE") == "E"
				dEmissao := dDataBase
			Else
				dEmissao := aPgtos[nI][1]
			EndIf
			cAgencia := aPgtos[nI][4][5]
			cConta   := aPgtos[nI][4][6]
			cCheque  := aPgtos[nI][4][7]
			LjImpCheque( cBanco      ,cAgencia  ,cConta   ,cCheque   ,;
			             @nValor     ,@cFavorec ,@cCidade ,@dEmissao ,;
			             @cObs       ,@cVerso   ,   .F.   ,     nI   ,;
			             @aImpCheque )
		EndIf
	Next nI
EndIf

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LJ7ConfAdm  ³ Autor ³ Vendas Clientes     ³ Data ³ 16.09.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a descricao da adiministrada de cartos em uma     ³±±
±±³          ³ transacao TEF, qdo selecionada uma ADM <> da utilizada     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA701C                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7ConfAdm( cAdmUti, cAdmRet, lSemRede , cFormaCart)
Local aArea 		:= GetArea() 
Local cReturn 		:= cAdmUti
Local cAdmVer		:= ""
Local nPos 			:= ( At(" - ", cAdmUti) + 3 )
Local lAdmIgual		:= .F.
Local xRet										// Retorno do Execblock LJ7019
Local lRet			:= .F.

DEFAULT lSemRede 	:= .F. 		// Retorno da rede
DEFAULT cFormaCart  := ""  		//Tipo de forma dos Cartos do oTef

If Type("lAutoExec") == "U"
	lAutoExec := .F.
EndIf

cAdmVer := AllTrim(Upper(SubStr(cAdmUti, nPos)))  //-- Administradora selecionada pelo usuário.
cAdmRet := Alltrim(Upper(cAdmRet))                //-- Administradora retornada pelo TEF (que realmente foi utilizada).

If ExistBlock("LJ7022") 
	xRet := ExecBlock("LJ7022", .F., .F.)			// PE para verificar qual sera o tipo de comparacao
	If ValType(xRet) == "L"
		lRet := xRet
	EndIf
	If lRet 
 		lAdmIgual := (cAdmRet $ cAdmVer)
	Else
 		lAdmIgual := (cAdmVer == cAdmRet)
 	EndIf	
Else
	lAdmIgual := (cAdmRet $ cAdmVer)
EndIf

If !lAdmIgual
	DbSelectArea("SAE")
	DbSetOrder(1)
	DbSeek(xFilial("SAE"))
	While !Eof() .AND. AE_FILIAL == xFilial("SAE")

		If Empty(cFormaCart) .OR. (AllTrim(SAE->AE_TIPO) == AllTrim(cFormaCart))
			//-- Caso encontre a administradora retornada pelo TEF no cad. de administradora ela que será utilizada,
			//-- caso contrário fica a que o usuário escolheu.	
			If cAdmRet $ AllTrim(Upper(SAE->AE_DESC))
				cReturn := SAE->AE_COD + " - " + AllTrim(Upper(SAE->AE_DESC))
				Exit
			EndIf
		EndIf
			
		DbSkip()

	End
EndIf

lSemRede := Empty( Alltrim(cReturn) )

RestArea(aArea)

Return(cReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7CliCRD ºAutor  ³Vendas Clientes     º Data ³  30/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Selecao do cliente para integracao com SIGACRD             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7CliCRD()   											  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Nenhum                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se cliente encontrado na base de dados                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7CliCRD()
Local aAreaSA1      := SA1->(GetArea())   // Area do Arquivo de Cliente
Local aRetCart      := {}                 // Contem o tipo e numero do documento do cliente da venda
Local aDadosCli     := {}                 // Contem numero do cartao, CNPJ/CPF, codigo e loja do cliente selecionado
Local lCliente 		:= .T.                // Indica se o cliente foi encontrado na base
Local lRet          := .T.               // Define se prossegue a operacao

aDadosCli     := {Space(TamSX3("MA6_NUM")[1]),;    //Numero do cartao
                  Space(TamSX3("A1_CGC")[1]),;     //CNPJ/CPF do cliente
                  Space(TamSX3("A1_COD")[1]),;     //Codigo do cliente
                  Space(TamSX3("A1_LOJA")[1])}     //Loja do cliente

                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da tela para selecao do CNPJ/CPF ou numero ³      
//³do cartao Private Label                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet  := CrdIdentCli(  @aRetCart  ,@aDadosCli  ,@lCliente  ,.T.  ,; 
                        NIL        ,NIL )			                      			
If lRet 
	If !lCliente			
		aCrdCliente[2] := aDadosCli[1]  //Numero do cartao			   
	 	aCrdCliente[1] := aDadosCli[2]  //CNPJ/CPF
	    M->LQ_CLIENTE  := aDadosCli[3]  //Codigo
	    M->LQ_LOJA     := aDadosCli[4]  //Loja    
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  	//³Executa os gatilhos dos campos e as validacoes necessarias³
	 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  	If ExistTrigger("LQ_CLIENTE")
	    	RunTrigger(1,Nil,Nil,,"LQ_CLIENTE")
	  	EndIf                 
	  	If ExistTrigger("LQ_LOJA")
	    	RunTrigger(1,Nil,Nil,,"LQ_LOJA")
	  	EndIf                        
	    	Lj7ValCli(.F.)
		If !(MaFisFound("NF"))
	    	MaFisIni( M->LQ_CLIENTE, M->LQ_LOJA, "C", "S", Nil, Nil, Nil, .F., "SB1", "LOJA701" )
	  	EndIf                                                                                     
	    		  
	Else
    	If aRetCart[1] == 3  //CPF/CNPJ
 			MsgStop(STR0059)   //"Cliente nao encontrado com o numero de documento digitado."
    	EndIf
 		RestArea(aAreaSA1)
   EndIf	
EndIf 

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7AprovCRºAutor  ³Vendas Clientes     º Data ³  02/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Solicitar a confirmacao e cancelamento da analise de creditoº±±
±±º          ³do cliente                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Lj7AprovCRD(ExpC1, ExpC2, ExpN3, ExpL4, ExpN5, ExpC6, ExpL7)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Tipo da transacao                                  º±±
±±º          ³ 		   "1" - solicitacao da analise de credito            º±±
±±º          ³ 		   "2" - confirmacao da transacao                     º±±
±±º          ³ 		   "3" - cancelamento da transacao                    º±±
±±º          ³ ExpC2 - Numero do contrato                                 º±±
±±º          ³ ExpN3 - Valor da venda                                     º±±
±±º          ³ ExpL4 - Confirma a transacao?                              º±±
±±º          ³ ExpN5 - Valor financiado                                   º±±
±±º          ³ ExpC6 - VerIfica se deve realizar analise de credito, consiº±±
±±º          ³dera o modulo e o processo(operacao)  					  º±±
±±º          ³ ExpL7 - Modo de consulta?                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ *** Transacao "1" ***                                      º±±
±±º          ³aRet[1] - Retorno da Funcao                                 º±±
±±º          ³              0 - Aprovado                                  º±±
±±º          ³              1 - Nao aprovado                              º±±
±±º          ³              2 - Aprovado Off-line                         º±±
±±º          ³              3 - Rejeitado                                 º±±
±±º          ³              4 - Fila crediario                            º±±
±±º          ³aRet[2] - Valor do limite de credito do cliente             º±±
±±º          ³aRet[3] - Valor dos titulos em aberto do cliente            º±±
±±º          ³aRet[4] - Numero do contrato de credito                     º±±
±±º          ³aRet[5] - Indica se a venda foi rejeitada                   º±±
±±º          ³                                                            º±±
±±º          ³ *** Transacao "2" ***                                      º±±
±±º          ³aRet[1] - 0                                                 º±±
±±º          ³aRet[2] - Array com dados do contrato de financiamento      º±±
±±º          ³                                                            º±±
±±º          ³ *** Transacao "3" ***                                      º±±
±±º          ³aRet[1] - 0                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7AprovCRD(	cTransacao,		cNumContra,		nVlrVenda,	lConfCRD,;
						nValorFin,		cModOper,		lModoCons)

Local aRetCrd     := {}                  // Retorno da funcao          
Local aDadosCrd   := {}                  // Dados para a analise de credito
Local aProdCrd    := {}                  // Produtos da venda 
Local aParcCrd    := {}                  // Parcelas do financiamento
Local aParcVda    := {}                  // Parcelas da venda
Local nI          := 0					 // Variavel do loop
Local nX 	      := 0                   // Variavel do loop
Local nPosItem    := GdFieldPos("LR_ITEM")		// Posicao do item no aHeader
Local nPosCod     := GdFieldPos("LR_PRODUTO")	// Posicao do codigo do produto no aHeader
Local nPosDescri  := GdFieldPos("LR_DESCRI")	// Posicao da descricao do produto no aHeader
Local nPosQuant   := GdFieldPos("LR_QUANT")		// Posicao da quantidade no aHeader
Local nPosUnit    := GdFieldPos("LR_VRUNIT")	// Posicao do valor unitario no aHeader
Local nPosTotal   := GdFieldPos("LR_VLRITEM")	// Posicao do valor do item no aHeader
Local nTamSAE     := TamSx3("AE_COD")[1] // Tamanho do campo AE_COD   
Local nMoedaParc  := 1                   // Moeda da parcela
Local nTpVenda    := 1                   // 1-Venda Normal 2-Venda forcada
Local lCheque     := .F.                 // Indica se a parcela e cheque 
Local cRespForcada:= ""                  // Responsavel pela venda forcada
Local cMV_CLIPAD  := SuperGetMV("MV_CLIPAD")
Local cMV_LOJAPAD := SuperGetMV("MV_LOJAPAD")

DEFAULT cNumContra := ""
DEFAULT lConfCRD   := .F.
DEFAULT nValorFin  := 0
DEFAULT cModOper   := "XX"
DEFAULT lModoCons  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for Cliente Padrao, inicializa o array aCrdCliente para forcar a tela de identIficacao do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMV_CLIPAD+cMV_LOJAPAD == M->LQ_CLIENTE+M->LQ_LOJA
	aCrdCliente  := {"", ""}
EndIf
   
For nI := 1 to Len(aPgtos)
	lCheque := AllTrim(aPgtos[nI][3]) == "CH"
	If cPaisLoc == "BRA"
		nMoedaParc  := 1
	Else                                                        
		nMoedaParc  := aPgtos[nI][6]
	EndIf
	If Len(aPgtos[nI][4]) > 0		
		Aadd(	aParcVda,{aPgtos[nI][1],;																				//Data de vencimento
				aPgtos[nI][2],;																							// Valor da parcela
				aPgtos[nI][3],;																							// Forma de pagamento
				If(AllTrim(aPgtos[nI][3])<> "FID",(Substr(aPgtos[nI][4][5],1,nTamSAE)),""),;							// Codigo da Administradora (Ignora se for cartao fidelidade)
				If(lCheque,aPgtos[nI][4][7],If(AllTrim(aPgtos[nI][3])== "FID",aPgtos[nI][4][1],aPgtos[nI][4][4])),;	// Numero do cartao/cheque 
				If(lCheque,aPgtos[nI][4][5],""),;																		// Agencia do cheque
				If(lCheque,aPgtos[nI][4][6],""),;																		// Conta do cheque
				If(lCheque,aPgtos[nI][4][9],""),;																		// RG do cheque
				If(lCheque,aPgtos[nI][4][10],""),;																		// Telefone do portador do cheque
				.F.,;																									// 
				nMoedaParc })																							// Moeda da parcela
	Else  // Dinheiro.
		Aadd(	aParcVda,{aPgtos[nI][1],;		// Data de vencimento
				aPgtos[nI][2],;					// Valor da parcela                    
				aPgtos[nI][3],;					// Forma de pagamento
				"",;							// Codigo da Administradora
				"",;							// Numero do cartao/cheque 
				"",;							// Agencia do cheque
				"",;							// Conta do cheque
				"",;							// RG do cheque
				"",;							// Telefone do portador do cheque			 
				.F.,;							//
				nMoedaParc })					//Moeda da parcela
	EndIf
    Conout("43. LOJA701C -  Lj7AprovCRD -  aParcVda: nI: " + ALLTRIM(STR(nI)) +;
    			 " " + If(Empty(aParcVda[nI][3]), "", aParcVda[nI][3]) +;
    			 " " + If(Empty(aParcVda[nI][4]), "", aParcVda[nI][4]) )	
Next nI

For nI := 1 to Len(aCols)
	AAdd( aProdCrd, {	aCols[nI][nPosItem],;           //Item do Produto
						aCols[nI][nPosCod],;            //Codigo do Produto
						aCols[nI][nPosDescri],;         //Descricao do Produto
						aCols[nI][nPosQuant],;          //Quantidade de pecas vendidas
						aCols[nI][nPosUnit],;           //Valor unitario do produto
						aCols[nI][nPosTotal]} )         //Valor total da venda do item
Next nI

If Len(aParcVda) > 0
	SM0->(DbSetOrder(1))
	SM0->(DbSeek(Substr(cEmpAnt,1,2)+cFilAnt))
    
    AADD( aDadosCrd, aCrdCliente[2]			)				// 1.Numero do cartao
    AADD( aDadosCrd, aCrdCliente[1]			)				// 2.CNPJ/CPF
    AADD( aDadosCrd, nVlrVenda				)				// 3.Valor da venda
    AADD( aDadosCrd, M->LQ_JUROS			)				// 4.Juros da venda(%)
    AADD( aDadosCrd, Len(aParcVda)			)				// 5.Numero de parcelas
    AADD( aDadosCrd, nTpVenda				)				// 6.Venda forcada(1-Venda Normal 2-Venda forcada)
    AADD( aDadosCrd, cRespForcada			)				// 7.Responsavel pela venda forcada
    AADD( aDadosCrd, AClone(aParcCrd)		)				// 8.Dados das parcelas
    AADD( aDadosCrd, SM0->M0_CODIGO+"-"+FWGETCODFILIAL+"-"+Alltrim(SM0->M0_NOME)  ) // 9.Filial da venda
    AADD( aDadosCrd, LjGetStation("LG_PDV")	)				// 10.PDV
    AADD( aDadosCrd, xNumCaixa()			)				// 11.Caixa
    AADD( aDadosCrd, M->LQ_NUM				)				// 12.Num. do orcamento
    AADD( aDadosCrd, aClone(aProdCrd)		)				// 13.Produtos selecionados numa venda
    AADD( aDadosCrd, aClone(aParcVda)		)				// 14.Parcelas de uma venda
    AADD( aDadosCrd, FWGETCODFILIAL			)				// 15.Filial do Caixa que esta sendo utilizado
    AADD( aDadosCrd, M->LQ_CLIENTE			)				// 16.Cliente
    AADD( aDadosCrd, M->LQ_LOJA				)				// 17.Loja
    AADD( aDadosCrd, cUserName				)				// 18.Nome do usuario
    AADD( aDadosCrd, M->LQ_CONDPG 			)				// 19.Condicao de pagamento
    AADD( aDadosCrd, "LOJ" 					)			    // 20.Modulo chamador
	AADD( aDadosCrd, M->LQ_VEND				)			    // 21.VENDEDOR

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Analise de credito  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTransacao == "1"  

	    Conout("44.L0JA701C - Lj7AprovCRD - Chama a funcao CrdxVenda - " +;
	    		" Orcamento: " 	+ M->LQ_NUM +;
	    		" Contrato: " 	+ If(Empty(cNumContra),"", cNumContra))
	    
		aRetCrd   := aClone(CrdxVenda( "1"   ,@aDadosCrd  ,cNumContra  ,.F.       ,;
                                      	NIL   ,cModOper    ,lModoCons   ,@aRecCrd  ))
                                      	
		Conout("45.L0JA701C - Lj7AprovCRD - Retorno da funcao CrdxVenda - " +;
	    		" Orcamento: " 	+ M->LQ_NUM +;
	    		" Contrato: " 	+ If(Empty(aRetCrd[4]),"", aRetCrd[4]) +;
	    		" aRetCrd[5]: " + If( aRetCrd[5],".T.", ".F.") )
	    	
		If !aRetCrd[5]      //Se venda nao rejeitada
			cNumContra := aRetCrd[4]
			For nX := 1 to Len(aDadosCrd[8])
				nValorFin  += aDadosCrd[8][nX][2]
			Next nX
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza aContraTmp com os contratos que jah foram gerados. Utilizado na funcao CrdAtuPend para nao    ³
		//³deixar contratos pendentes 																		      ³	  
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aRetCrd[4]) .AND. Ascan(aContraTmp,{|x| Trim(x[1]) == Trim(aRetCrd[4])}) == 0
			Aadd(aContraTmp,{aRetCrd[4],aDadosCrd[16],aDadosCrd[17]})
		EndIf   	  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena CNPJ/CPF e/ou numero do cartao caso a identIficacao ³
		//³tenha sido feita na CrdxVenda                                ³	   
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCrdCliente[1]+aCrdCliente[2]) .AND. !Empty(aDadosCrd[1]+aDadosCrd[2])
			aCrdCliente    := {	aDadosCrd[02],;		// CNPJ/CPF.
								aDadosCrd[01]}		// Numero do cartao.
			M->LQ_CLIENTE  :=	aDadosCrd[16]
			M->LQ_LOJA     :=	aDadosCrd[17]
			Lj7ValCli(.F.)
		EndIf   
	ElseIf cTransacao == "2"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Confirmacao da transacao de credito  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o array das parcelas de financiamento. O array aParcCrd, por ser local, esta vazio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aDadosCrd) > 0
			aDadosCrd[8]  := AClone(aRecCrd)
		EndIf   
        aRetCrd := aClone(CrdxVenda( "2"   ,aDadosCrd  ,cNumContra  ,.F.     ,;
                                     NIL    ,NIL       ,NIL          ,aRecCrd ))
		If aRetCrd[1] == 0  //Confirmacao ok 
			lConfCRD    := .T.
		EndIf
	ElseIf cTransacao == "3"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cancelamento da transacao de credito ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        aRetCrd  := aClone(CrdxVenda( "3"   ,aDadosCrd  ,cNumContra  ,.F.     ,;
                                       NIL  ,NIL         ,NIL         ,aRecCrd ))
	EndIf
Else
   Conout("46. LOJA701C - Lj7AprovCRD - aParcVda vazio, orcamento " + M->LQ_NUM +;
   			 " Contrato " + If(Empty(cContrato),"",cContrato))
EndIf

Return (aRetCrd)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7SetCRDCºAutor  ³Vendas Clientes     º Data ³  02/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializar array que contem o CNPJ/CPF ou numero do cartao º±±
±±º          ³e a variavel do numero do contrato(cContrato)			      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7SetCRDClie(EXpL1)									      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 - controla se atualiza aContraTmp					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nenhum                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7SetCRDClie(lAtuTmp)

DEFAULT lAtuTmp  := .F.

Conout("47. LOJA701C -  Lj7SetCRDClie - Inicializa variaveis - " +;
		" Contrato " + If(Empty(cContrato), "", cContrato) )
		
aCrdCliente := {"",""}
cContrato   := Space(TamSX3("MA7_CONTRA")[1])
lAvalBotao  := .F.
aInfMA7     := {}
aInfMAH     := {}
aInfMAL     := {}
aRecCrd     := {}
If lAtuTmp
   aContraTmp  := {}
EndIf   

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7CancCRDºAutor  ³Vendas Clientes     º Data ³  02/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desfaz a operacao de credito caso ocorra algum erro na tran-º±±
±±º          ³sacao                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7CancCRD(ExpC1, ExpC2) 								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1: Codigo do cliente                                   º±±
±±º          ³ ExpC2: Loja do cliente                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nenhum                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7CancCRD(cCodClie  ,cLoja)
Local cNumContra   := ""                     //Numero do contrato
Local aRetCrd      := {}                    //Retorno do cancelamento da transacao
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desfaz a transacao de credito  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
If CrdxInt() 		
   DbSelectArea("MA7")
   DbSetOrder(1)
   If DbSeek(xFilial("MA7")+cCodClie+cLoja) .AND. (!Empty(MA7->MA7_CONTRA) .OR. !Empty(cContrato))
      If !Empty(MA7->MA7_CONTRA)
         cNumContra  := MA7->MA7_CONTRA		   
      Else
         cNumContra  := cContrato
      EndIf   
      
 	  Conout("48.LOJA701C - Lj7CancCRD - Orcamento: " +  M->LQ_NUM +;
	               " Contrato: " + If (Empty(cContrato), "", cContrato) +;		
	      		   " Desfas a transacao de credito: Lj7AprovCRD Param1=3 " )

      
	  aRetCrd     := AClone(Lj7AprovCRD( "3"  ,cNumContra  ,Lj7T_Total(2)  ,NIL   ,;
	                                      NIL  ,NIL        ,NIL ))            		   
   EndIf   
Else
	Conout("49.LOJA701C - Lj7CancCRD - Orcamento: " +  M->LQ_NUM + "  Sem Integracao com o CRD")
EndIf   

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7CRDAvalºAutor  ³Vendas Clientes     º Data ³  20/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a analise de credito chamado pelo botao da toolbar  º±±
±±º			 ³Integracao com SIGACRD									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7CRDAval(ExpN1)           								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - opcao do aRotina						              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Venda liberada ou bloqueada							  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7CRDAval(nOpc)
Local lRet          := .T.                       			// Controla o prosseguimento da funcao
Local lTemFinanc    := .F.                       			// Determina se tem alguma parcela financiada para chamar a tela 
Local lTemParcFI    := .F.                         			// Controla se tem alguma parcela financiada para avaliacao de credito
Local nX            := 0                             			// Variavel de controle de loop
Local nValorFin     := 0                         			// Valor financiado
Local nSaldo        := 0                         			// Saldo restante para atingir limite de credito
Local cMV_FormCRD   := SuperGetMV("MV_FORMCRD",,"CH/FI") 	// Formas de pagamento para as quais deve avaliar credito - SIGACRD
Local cMsgStatus    := ""                       			// Mensagem de retorno ao Caixa 
Local cMV_CLIPAD    := SuperGetMV("MV_CLIPAD")  			// Cliente padrao
Local cMV_LOJAPAD   := SuperGetMV("MV_LOJAPAD") 			// Loja do cliente padrao
Local aRetCrd       := {}                       			// Array de retorno com informacoes de credito do cliente(SIGACRD) 
Local oMsgStatus                                			// Objeto da mensagem de retorno ao Caixa
Local oDlg                                      			// Objeto da caixa de dialogo
Local aParc    		:= {}									// Parcelas a serem analisadas pelo SIGACRD
Local nPosCpo		:= 0									// Posicao do campo FORMA de pagamento no array
Local nTipo         := 0

Conout("50. LOJA701C - Lj7CRDAval - Inicio da Rotina")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o campo L4_FORMAID nao estiver criado, as parcelas nao foram adicionadas no array aPgtosSint³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisuSint
	aParc      		:= aClone(aPgtosSint)
	nPosCpo			:= 1	
Else
	aParc    		:= aClone(aPgtos)			
	nPosCpo			:= 3		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VerIfica se as parcelas foram selecionadas 					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		     			 	   
For nX := 1 to Len(aParc)
   lRet  := !Empty(aParc[nX][nPosCpo])
   If !lRet
      Exit   
   EndIf       
Next nX  

If !lRet
   MsgAlert(STR0060)  //"Digite as parcelas antes de realizar a analise de credito."
EndIf   

If lRet   
   For nX := 1 to Len(aParc)
      If Empty(aParc[nX][nPosCpo])
         Loop
      EndIf      
      If AllTrim(aParc[nX][nPosCpo]) $ cMV_FormCRD
         lTemParcFI  := .T.
      EndIf      
      If !IsMoney(Alltrim(aParc[nX][nPosCpo])) .AND. AllTrim(aParc[nX][nPosCpo]) <> AllTrim(MVCHEQUE)    
         If AllTrim(aParc[nX][nPosCpo]) $ cMV_FormCRD
            lTemFinanc  := .T.
            Exit   
         EndIf   
      EndIf   
   Next nX

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Chama a tela para selecionar a Adm. Financeira quando grava orcamento,   ³
   //³tiver ao menos uma parcela em que avalia o credito e SIGACRD integrado   ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
   If lTemFinanc
      Lj7InfPgtos(nTipo)         
   EndIf       

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Se for chamada da finalizacao da venda, recupera o numero do contrato gra³
   //³vado no orcamento 													   ³
   //³Busca os dados do cliente se tiver parcela financiada 				   ³             
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ          
   If nOpc == 4 .AND. lTemParcFI
      If Empty(aCrdCliente[1]+aCrdCliente[2]) .AND. M->LQ_CLIENTE+M->LQ_LOJA <> cMV_CLIPAD+cMV_LOJAPAD             
         aCrdCliente   := AClone(CrdInfClie(M->LQ_CLIENTE, M->LQ_LOJA))
      EndIf   
   EndIf                                             
                                                     
   Conout("51. LOJA701C - Lj7CRDAval - Chama a funcao LJ7AprovCRD - "+;
   			" Contrato:" + If(Empty(cContrato),"", cContrato))
   			
   aRetCrd   := AClone(Lj7AprovCRD( "1"        ,@cContrato ,Lj7T_Total(2)  ,NIL   ,;
                                     @nValorFin ,"XX"      ,.T.))
   Conout("52. LOJA701C - Lj7CRDAval - Retorno da funcao LJ7AprovCRD - "+;
   			" Contrato:" + If(Empty(cContrato),"", cContrato))
   			
   If Len(aRetCrd) > 1 
		If aRetCrd[5]  // Venda rejeitada.
			lRet := .F.
		ElseIf !Empty(aRetCrd[4])  // Se retornou o numero do contrato, credito aprovado.
	     lAvalBotao  := .T.
	     cContrato   := aRetCrd[4]
	     If aRetCrd[1] == 0
	        nSaldo     := aRetCrd[2] - (aRetCrd[3] + nValorFin)
	        //Se foi desbloqueado pelo analista de credito(saldo < 0) nao mostra mensagem de status
	        If nSaldo >= 0
					cMsgStatus := STR0063 + Transform(aRetCrd[2], PesqPict("MAL", "MAL_VALOR")) + Space(10)	// "Valor do Limite de crédito do cliente: "
					cMsgStatus += STR0064 + Transform(nSaldo, PesqPict("MAL", "MAL_VALOR")) + CRLF				// " Saldo: "
					cMsgStatus += STR0065 + Transform(aRetCrd[3], PesqPict("MAL", "MAL_VALOR"))				// "Valor dos títulos em aberto: "
					cMsgStatus += STR0066 + Transform(nValorFin, PesqPict("MAL", "MAL_VALOR"))					// " + Compra Atual: "
		    EndIf                    
	     EndIf   
	  Else 
			If aRetCrd[1] == 2   // Off-line.
	        //"A consulta nao poderá ser realizada pois o serviço se encontra indisponível no momento."	    
	        MsgAlert(STR0062)	     
	     Else
	        //"Não sera realizada a análise de crédito, a condição de pagamento selecionada nao requer sua realização."
	        MsgAlert(STR0061)
	     EndIf   
	  EndIf   
	  If !Empty(cMsgStatus)		
		DEFINE FONT oFont NAME "Times New Roman" SIZE 9,14                                    
	      
		DEFINE MSDIALOG oDlg FROM 0,0 TO 130,600 TITLE STR0067 PIXEL  //"Analise de Credito"
		           
	 	   @ 03, 002 TO  45, 297 LABEL STR0068 OF oDlg PIXEL   //"Status"
		   @ 12, 005 SAY oMsgStatus VAR cMsgStatus PIXEL FONT oFont
	 	   				   				
		   DEFINE SBUTTON FROM 50,268 TYPE 01 ACTION oDlg:End() ENABLE				         
		
		ACTIVATE MSDIALOG oDlg CENTERED
	  EndIf   
   EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7SetContºAutor  ³Vendas Clientes     º Data ³  20/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza variaveis de contrato quando finalizacao de venda  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7SetContra()           								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum 												  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7SetContra()

Conout("53.LOJA701C - Lj7SetContra, contrato " + M->LQ_CONTRA )
cContrato    := M->LQ_CONTRA
If !Empty(cContrato)
   AAdd(aContraTmp,{cContrato,M->LQ_CLIENTE,M->LQ_LOJA})
   Lj7GetInfCRD(cContrato,M->LQ_CLIENTE,M->LQ_LOJA)
EndIf   

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GetContºAutor  ³Vendas Clientes     º Data ³  20/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Recupera o conteudo da variavel aContraTmp. Variavel utili- º±±
±±º			 ³zada para verIficar se deve cancelar contrato pendente      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7GetContra()           								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Conteudo aContraTmp 									      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GetContra()
Local aRet     := {}               //Conteudo da variavel aContraTmp

aRet  := AClone(aContraTmp)

Return (aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GetInfCºAutor  ³Vendas Clientes     º Data ³  20/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Armazena os dados dos arquivos MAH e MAL se o orcamento tem º±±
±±º			 ³um contrato de financiamento associado. Sera utilizado caso º±±
±±º			 ³o usuario nao confirme a operacao, pois deve voltar o backupº±±
±±º			 ³destes arquivos para atualizar a base de dados              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ Lj7GetInfCRD(ExpC1, ExpC2, ExpC3)					      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Numero do contrato 								  º±±
±±º          ³ExpC2 - Codigo do cliente 								  º±±
±±º          ³ExpC3 - Loja do cliente 								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum			 									      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GetInfCRD(cNumContra, cCodClie, cLoja)
Local aArea    := GetArea()      // Area atual

DbSelectArea("MA7")
DbSetOrder(1)
If DbSeek(xFilial("MA7")+cCodClie+cLoja)
   aInfMA7    := {}
   Aadd(aInfMA7, MA7->MA7_DATABL )   
   Aadd(aInfMA7, MA7->MA7_HORABL )
   Aadd(aInfMA7, MA7->MA7_USRBL  )   
   Aadd(aInfMA7, MA7->MA7_MOTBL  )
   Aadd(aInfMA7, MA7->MA7_VLRBL  )   
   Aadd(aInfMA7, MA7->MA7_BLOQUE )
   Aadd(aInfMA7, MA7->MA7_DTHRDS )   
   Aadd(aInfMA7, MA7->MA7_LC     )
   Aadd(aInfMA7, MA7->MA7_ARQPRO )   
   Aadd(aInfMA7, MA7->MA7_ARQPAR )   
EndIf

DbSelectArea("MAH")
DbSetOrder(1)
If DbSeek(xFilial("MAH")+cNumContra)
   aInfMAH    := {}
   Aadd(aInfMAH, MAH->MAH_CONTRA )
   Aadd(aInfMAH, MAH->MAH_EMISSA )
   Aadd(aInfMAH, MAH->MAH_DTTRN  )
   Aadd(aInfMAH, MAH->MAH_HRTRN  ) 
   Aadd(aInfMAH, MAH->MAH_PDVTRN )                    
   Aadd(aInfMAH, MAH->MAH_CXTRN  ) 
   Aadd(aInfMAH, MAH->MAH_LJTRN  )                    
   Aadd(aInfMAH, MAH->MAH_VLRFIN )                                      
EndIf

aInfMAL    := {}
DbSelectArea("MAL")
DbSetOrder(1)
DbSeek(xFilial("MAL")+cNumContra)
While !Eof() .AND. xFilial("MAL")+cNumContra == MAL->MAL_FILIAL+MAL->MAL_CONTRA
   Aadd(aInfMAL, { MAL->MAL_CONTRA ,;
                   MAL->MAL_PARCEL ,; 
                   MAL->MAL_VENCTO ,;                    
                   MAL->MAL_VALOR  ,; 
                   MAL->MAL_SALDO  })
   DbSkip()                   
End

RestArea(aArea)

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7RestInfºAutor  ³Vendas Clientes     º Data ³  20/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Se usuario nao confirmou a operacao de gravacao, o sistema  º±±
±±º          ³deve verIficar se os dados do orcamento x dados do contrato º±±
±±º          ³estao integros, porque a cada analise solicitada os dados doº±±
±±º          ³contrato sao atualizados enquanto os do orcamento apenas na º±±
±±º          ³confirmacao da operacao(gravacao orcamento/venda)			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Lj7RestInfCRD()           								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum			 									      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7RestInfCRD()

If !Empty(cContrato) .AND. Len(aInfMAH) > 0 .AND. Len(aInfMAL) > 0 .AND. Len(aInfMA7) > 0
   CrdRestInfCRD(cContrato		, aInfMAH		, aInfMAL	, aInfMA7	,;
   				 M->LQ_CLIENTE	, M->LQ_LOJA	)   
   aInfMA7    := {}
   aInfMAH    := {}
   aInfMAL    := {}
EndIf

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7AtuPremioºAutor  ³Vendas Clientes      º Data ³11/03/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa as variaveis de resgate de premio                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Lj7AtuPremio()              								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Retorno do valor total dos premios (brinde + self-liquidate º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7AtuPremio(lZeraPremio)
Local nRet := nTotPremio

DEFAULT lZeraPremio := .F.
	                    
If lZeraPremio
	nTotPremio := 0
	aPremio	   := {}
	aLibera	   := {}			
EndIf
	
Return (nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GrvPremioºAutor  ³Vendas Clientes      º Data ³11/03/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o premio resgatado pelo cliente no arquivo SL2 pois e º±±
±±º          ³um produto da loja                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Lj7GrvPremio()              								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GrvPremio()
Local aSL1      := {}
Local aSL2      := {}
Local nX		:=0							//Contador                       
Local nQtdItens :=0							//Quantidade de itens
Local nTamItem	:=TamSx3("L2_ITEM")[1]  	//Tamanho do L2_ITEM
Local cItem		:= Space(nTamItem)			//Item         
Local cTes		:= ""						//Tes
Local cCampo	:= ""                 		//campo
Local nPrcTab   := 0						//Preco de tabela
Local nValDesc  := 0						//Valor do desconto
Local nItens	:= 0						//Numero do item
Local cTabPad	:= AllTrim(SuperGetMv("MV_TABPAD"))	//Tabela de preco padrao
Local nDescPer  := 0

AEval(aCols, {|x| If(!x[Len(x)], nQtdItens++,)})

cItem := StrZero( nQtdItens,nTamItem ,0)

DbSelectArea("SB1")
DbSetOrder(1)
    
For nX := 1 to Len(aPremio)
	
	// Se nao for vale compra, grava o item no SL2
	If Empty(aPremio[nX][4]) 
	
		If  DbSeek(xFilial("SB1")+aPremio[nX][3])
			
			cItem := Soma1(cItem)
			
			cTes := SB1->B1_TS
			If Empty(cTes)
				cTes:= SuperGetMv("MV_TESSAI")
			EndIf
			SF4->( DbSetOrder(1) )
			SF4->( DbSeek(xFilial("SF4")+cTes) )
			
	    	SB0->( DbSetOrder(1) )
			If SB0->( DbSeek(xFilial("SB0")+aPremio[nX][3]) )
				cCampo := "B0_PRV"+cTabPad
				nPrcTab := SB0->(&cCampo)
			EndIf                                               
			nValDesc := Round( (nPrcTab * aPremio[nX][6])/100, 2)
			
			If aPremio[nX][5] = 0.01
				cPremio := "1"   // Brinde
			Else  
				cPremio := "2"   // Self-Liquidate
			EndIf
						
			If MaFisFound("NF")
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Quando for inclusao de um novo item chama a funcao MafisAdd              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MaFisAdd( aPremio[nX][3],;				// Produto
								cTes,;						// Tes
								1,;							// Quantidade
								aPremio[nX][5],;			// Preco unitario
								0,;							// Valor do desconto
								"",; 						// Numero da NF original
								"",; 						// Serie da NF original
								0,;							// Recno da NF original
								0,; 						// Valor do frete do item
								0,; 						// Valor da despesa do item
								0,; 						// Valor do seguro do item
								0,; 						// Valor do frete autonomo
								aPremio[nX][5],;			// Valor da mercadoria
								0 )							// Valor da embalagem			
			EndIf		    
			
			aAdd( aSL2, {} )				
			
			aAdd( aSL2[Len(aSL2)], { "L2_FILIAL"	, 	xFilial("SL2") } )
			aAdd( aSL2[Len(aSL2)], { "L2_NUM"		, 	M->LQ_NUM } )
			aAdd( aSL2[Len(aSL2)], { "L2_ITEM"		,	cItem } )
			aAdd( aSL2[Len(aSL2)], { "L2_PRODUTO"	,	aPremio[nX][3] } )
			aAdd( aSL2[Len(aSL2)], { "L2_DESCRI"	, 	SB1->B1_DESC } )
			aAdd( aSL2[Len(aSL2)], { "L2_QUANT"		, 	1 } )
			aAdd( aSL2[Len(aSL2)], { "L2_VRUNIT"	, 	aPremio[nX][5] } )
			aAdd( aSL2[Len(aSL2)], { "L2_VLRITEM"	, 	aPremio[nX][5] } )
			aAdd( aSL2[Len(aSL2)], { "L2_LOCAL"		, 	SB1->B1_LOCPAD } )
			aAdd( aSL2[Len(aSL2)], { "L2_UM"		, 	SB1->B1_UM } )
			aAdd( aSL2[Len(aSL2)], { "L2_DESC"		, 	aPremio[nX][6] } )
			aAdd( aSL2[Len(aSL2)], { "L2_VALDESC"	, 	nValDesc } )
			aAdd( aSL2[Len(aSL2)], { "L2_TES"		, 	cTes } )
			aAdd( aSL2[Len(aSL2)], { "L2_CF"		, 	SF4->F4_CF } )
			aAdd( aSL2[Len(aSL2)], { "L2_EMISSAO"	, 	dDatabase } )
			aAdd( aSL2[Len(aSL2)], { "L2_GRADE"		, 	"N" } )
			aAdd( aSL2[Len(aSL2)], { "L2_VEND"		,	M->LQ_VEND } )
			aAdd( aSL2[Len(aSL2)], { "L2_TABELA"	,	cTabPad } )
			aAdd( aSL2[Len(aSL2)], { "L2_PRCTAB"	, 	nPrcTab } ) 
			If SL2->(Fieldpos("L2_PREMIO")) > 0 
				aAdd( aSL2[Len(aSL2)], { "L2_PREMIO", 	cPremio } )
			EndIf
			If SL2->( FieldPos("L2_ITEMSD1")) > 0
				aAdd( aSL2[Len(aSL2)], { "L2_ITEMSD1"	, 	"000000" } ) 		
			EndIf
		
	        nItens := nX + nQtdItens
	
			If MaFisFound("IT",nItens) 
	
				aAdd( aSL2[Len(aSL2)], { "L2_VALIPI",	MaFisRet(nItens,"IT_VALIPI") } )
				aAdd( aSL2[Len(aSL2)], { "L2_VALICM",	MaFisRet(nItens,"IT_VALICM") } )
				aAdd( aSL2[Len(aSL2)], { "L2_VALISS",	MaFisRet(nItens,"IT_VALISS") } )
				aAdd( aSL2[Len(aSL2)], { "L2_BASEICM",	MaFisRet(nItens,"IT_BASEICM") } )
	
				If SL2->(FieldPos("L2_VALPIS")) >0 	.AND. SL2->(FieldPos("L2_VALCOFI"))>0 .AND.	;
				   SL2->(FieldPos("L2_VALCSLL"))>0 .AND. SL2->(FieldPos("L2_VALPS2")) >0 .AND.	;
				   SL2->(FieldPos("L2_BASEPS2"))>0	.AND. SL2->(FieldPos("L2_ALIQPS2"))>0 .AND.	;
				   SL2->(FieldPos("L2_VALCF2")) >0	.AND. SL2->(FieldPos("L2_BASECF2"))>0 .AND.	;
				   SL2->(FieldPos("L2_ALIQCF2"))>0	.AND. ;
				   ( SA1->A1_RECPIS == "S" .OR. SA1->A1_RECCOFI == "S" .OR. SA1->A1_RECCSLL == "S" )
	
					aAdd( aSL2[Len(aSL2)], { "L2_VALPIS ", MaFisRet(nItens,"IT_VALPIS") } )
					aAdd( aSL2[Len(aSL2)], { "L2_VALCOFI", MaFisRet(nItens,"IT_VALCOF") } )
					aAdd( aSL2[Len(aSL2)], { "L2_VALCSLL", MaFisRet(nItens,"IT_VALCSL") } )
				
				EndIf
	
				aAdd( aSL2[Len(aSL2)], { "L2_BASEPS2", MaFisRet(nItens,"IT_BASECF2") } )
				aAdd( aSL2[Len(aSL2)], { "L2_BASECF2", MaFisRet(nItens,"IT_BASECF2") } )
				
				aAdd( aSL2[Len(aSL2)], { "L2_VALPS2" , MaFisRet(nItens,"IT_VALPS2") } )
				aAdd( aSL2[Len(aSL2)], { "L2_VALCF2" , MaFisRet(nItens,"IT_VALCF2") } )
				
				aAdd( aSL2[Len(aSL2)], { "L2_ALIQPS2", MaFisRet(nItens,"IT_ALIQPS2") } )
				aAdd( aSL2[Len(aSL2)], { "L2_ALIQCF2", MaFisRet(nItens,"IT_ALIQCF2") } )
				
				aAdd( aSL2[Len(aSL2)], { "L2_BRICMS", 	MaFisRet(nItens,"IT_BASESOL") } )
				aAdd( aSL2[Len(aSL2)], { "L2_ICMSRET",	MaFisRet(nItens,"IT_VALSOL") } )
	
				aAdd( aSL2[Len(aSL2)], { "L2_VALFRE",	MaFisRet(nItens,"IT_FRETE") } )
				aAdd( aSL2[Len(aSL2)], { "L2_SEGURO",	MaFisRet(nItens,"IT_SEGURO") } )
				aAdd( aSL2[Len(aSL2)], { "L2_DESPESA",  MaFisRet(nItens,"IT_DESPESA") } )				
	          			
			EndIf
		EndIf	
	EndIf
Next nX
For nX := 1 to Len( aSL2 )
   Lj7GeraSL( "SL2", aSL2[nX], .T. )
Next nX     

If Lj7T_DescP(2) > 0 .AND. nTotPremio > 0
   nDescPer  := Round((Lj7T_DescV(2)/Lj7T_Total(2)) * 100,2)		   		   
EndIf    

aAdd( aSL1, {} )
aAdd( aSL1[Len(aSL1)], { "L1_VALMERC", MaFisRet(,"NF_VALMERC") } )
aAdd( aSL1[Len(aSL1)], { "L1_DESCNF" , nDescPer } )
For nX := 1 to Len( aSL1 )
   Lj7GeraSL( "SL1", aSL1[nX], .F. )
Next nX     

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjImpTEF   ºAutor  ³Vendas Clientes      º Data ³29/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime e Grava a Transacao tef da Venda                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³LjImpTEF()              								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function LjGrvImpTEF(lTefOk		, 	lCartao	, 	aRet	, 	nSize	, ;
						 	cRBuffer	, 	nHandle	, 	lAbtoAll, 	cAdminis, ; 
						 	oTef		,	cSerie	, 	lLog1	, 	lLog4	, ; 
						 	lErrCupTEF)

Local nCont 		:= 0									// Contador
Local nX  			:= 0									// Contador do FOR
Local aSL1			:= {}									// Array com os campos do SL1
Local aSL4			:= {}									// Array com os campos do SL4
Local lMVTELAFIN	:= SuperGetMv("MV_TELAFIN",,.T.)		// Define se mostra a tela de administradora
Local lSemRede		:= .F.									// Variavel que retorna se a rede selecioda no TEF existe na base
Local aUsado		:= {}
Local nY			:= 1  
Local lTEFFat       := .F.									// Uso do TEF dentro do modulo Faturamento
Local cContOnf      := "" 	    	                        // Contador Geral de Operação Não Fiscal		
Local cContRg       := ""   	                            // Contador Geral de Relatório Gerencial 		
Local cContCdc      := ""           	                    // Contador de Comprovante de Crédito ou Débito 
Local lRelGer       := .F.                                  // Indica se houve impressão de relatorio gerencial

If LjNfUsaTef(SM0->M0_CGC)
	lTefFAT	:= LJXVERTEF(.F.) 
	aRet[2] := {"",""}
EndIf

If lTefOk .AND. lUsaTef .AND. (lCartao .OR. (LjNfUsaTef(SM0->M0_CGC) .AND. lTEFFat));
	.AND. cTipTEF $	TEF_SEMCLIENT_DEDICADO + ";" + ;
					TEF_COMCLIENT_DEDICADO + ";" + ;
					TEF_DISCADO			   + ";" + ;
					TEF_CENTROPAG		   + ";" + ;
					TEF_CLISITEF
				
	If !Empty( LOG_TEF )
		LjWriteLog( LOG_TEF + M->LQ_NUM + ".TXT", "Impressão do cupom tef - N / S / S / S / " + cTipTEF )
	EndIf

	If aRet[1]
		If lLog1 .AND. lLog4 .AND. nHandle >= 0
			nSize 		:= FSeek( nHandle, 0, 2 )
			cRBuffer 	:= Space( nSize )
			
			FSeek( nHandle, 0, 0 )
			FRead( nHandle, @cRBuffer, nSize )
			
			cRBuffer := Encript( cRBuffer, 1 )
			If !("#TEF#" $ cRBuffer)
				cRBuffer := cRBuffer + "#TEF#"
			EndIf

			FSeek( nHandle, 0, 0 )
			FWrite( nHandle, Encript( cRBuffer, 0 ) )
		EndIf

		aSL1 := {}

		If lUsaTef .AND. lTefOk
			If cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + 	TEF_DISCADO 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Sem Client / Com Client / Discado ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AAdd( aSL1, { "L1_VENDTEF", "S" } )
				AAdd( aSL1, { "L1_DATATEF", aTefDados[1][2] } )
				AAdd( aSL1, { "L1_HORATEF", aTefDados[1][3] } )
				AAdd( aSL1, { "L1_DOCTEF" , aTefDados[1][4] } )
				AAdd( aSL1, { "L1_AUTORIZ", aTefDados[1][5] } )
				AAdd( aSL1, { "L1_INSTITU", aTefDados[1][8] } )
				AAdd( aSL1, { "L1_DOCCANC", aTefDados[1][6] } )
				AAdd( aSL1, { "L1_DATCANC", aTefDados[1][12] } )
				AAdd( aSL1, { "L1_HORCANC", aTefDados[1][7] } )
				AAdd( aSL1, { "L1_NSUTEF" , aTefDados[1][9] } )
				AAdd( aSL1, { "L1_TIPCART", aTefDados[1][10] } )

				If !Empty( aTefDados[1][15] )
					AAdd( aSL1, { "L1_FORMPG", aTefDados[1][15] } )
				EndIf   

				If SL1->(FieldPos("L1_TEFBAND"))>0
					AAdd(aSL1,{"L1_TEFBAND"	, aTefDados[1][18]})
				EndIf				

				If SL1->( FieldPos( "L1_PARCTEF" ) ) > 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tipo de Parcelamento ("0" - Estabelecimento / "1" - Administradora) + Quantidade de Parcelas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AAdd( aSL1, { "L1_PARCTEF", aTefDados[1][16] + aTefDados[1][17] } )
				EndIf
			Else
				If cTipTef $ TEF_CLISITEF+ ";" + TEF_CENTROPAG 
					aSL1 := LjTEFGeraSL( aSL1, "SL1" )
				EndIf
			EndIf
			Lj7GeraSL( "SL1", aSL1, .F., .F. )
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a gravacao do SL4 somente se nao for orcamento gerado de ³
		//³ um pedido                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( SL1->L1_FILRES ) .AND. Empty( SL1->L1_ORCRES )
			aSL4 := {}
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Teve abatimento total no valor da venda (PIS/COFINS/CSLL)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aPgtos ) == 1 .AND. Empty( aPgtos[1,1] ) .AND. aPgtos[1,2] == ( LJPCCRet() + If( LJ220AbISS(), MaFisRet( , "NF_VALISS" ), 0 ) )
				lAbtoAll := .T.
			EndIf
			For nX := 1 To Len( aPgtos )
				AAdd( aSL4, {} )
				AAdd( aSL4[nX], { "L4_VENDTEF", "N" } )

				If lUsaTef .AND. lTefOk 
					If cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + 	TEF_DISCADO
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Sem Client / Com Client / Discado ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		                If ( nPos := AScan( aTefMult, { |x| AScan( x[10], StrZero( nX, 2 ) ) > 0 } ) ) <> 0
			                If Len( aTefMult[nPos][7] ) > 0
			    	            aTefDados := aClone( aTefMult[nPos][7] )

								AAdd( aSL4[nX], { "L4_VENDTEF", "S" } )
								AAdd( aSL4[nX], { "L4_DATATEF", aTefDados[1][2] } )
								AAdd( aSL4[nX], { "L4_HORATEF", aTefDados[1][3] } )
								AAdd( aSL4[nX], { "L4_DOCTEF" , aTefDados[1][4] } )
								AAdd( aSL4[nX], { "L4_AUTORIZ", aTefDados[1][5] } )
								AAdd( aSL4[nX], { "L4_INSTITU", aTefDados[1][8] } )
								AAdd( aSL4[nX], { "L4_DOCCANC", aTefDados[1][6] } )
								AAdd( aSL4[nX], { "L4_DATCANC", aTefDados[1][12] } )
								AAdd( aSL4[nX], { "L4_HORCANC", aTefDados[1][7] } )
								AAdd( aSL4[nX], { "L4_NSUTEF" , aTefDados[1][9] } )
								AAdd( aSL4[nX], { "L4_TIPCART", aTefDados[1][10] } )

								If !Empty( aTefDados[1][15] )
									AAdd( aSL4[nX], { "L4_FORMPG", aTefDados[1][15] } )
								EndIf
	
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Antes de gravar o SL4 vou verIficar se a ADM selecionada ³
								//³pelo operador e a mesma da resposta da transacao         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cAdminis := LJ7ConfAdm( aPgtos[nX][4][5], aTefDados[1][8] )

								If !Empty( cAdminis )
									AAdd( aSL4[nX], { "L4_ADMINIS", cAdminis } )
								EndIf
							EndIf	
						EndIf
					Else
						If (cTipTef == TEF_CENTROPAG .OR. cTipTef == TEF_CLISITEF ).AND. AllTrim(aPgtos[nX][3]) $ _FORMATEF 
							If !lMVTELAFIN
								LJVERADM(@lSemRede, lTefOK)
							EndIf     

							For nY := 1 To Len(oTef:aRetCartao)
								If oTef:aRetCartao[nY]:DENTRADA == aPgtos[nX][1]	.AND. ;
												oTef:aRetCartao[nY]:NVLRENTRADA == aPgtos[nX][2] .AND. ;
												( AScan(aUsado , {|x| x[1] == nY } ) == 0 )
									cAdminis  := LJ7ConfAdm( aPgtos[nX][4][5], oTef:aRetCartao[nY]:cDescAdm , .F. , aPgtos[nX][_FORMAPGTO])
									AADD(aUsado	, {nY})
									Exit
								EndIf								
							Next nY							

							If !Empty( cAdminis )
								AAdd( aSL4[nX], { "L4_ADMINIS", cAdminis } )
							EndIf
							
							aSL4 := LjTEFGeraSL( 	aSL4			, "SL4"	, Nil, aPgtos[nX, 3]	, ;
													aPgtos[nX, 8]	, Nil	, Nil, Nil				, ;
													Nil				, nX )

				            If Len(oTef:aRetCartao) >= nX 
							   cAdminis  := LJ7ConfAdm( aPgtos[nX][4][5], oTef:aRetCartao[nX]:cDescAdm, .F. , aPgtos[nX][_FORMAPGTO] )
							Else
							   cAdminis := aPgtos[nX][4][5]  
							EndIf   

							If !Empty( cAdminis )
								AAdd( aSL4[nX], { "L4_ADMINIS", cAdminis } )
							EndIf

						EndIf
					EndIf
				EndIf	
			Next nX
			nCont := 1

			DbSelectArea( "SL4" )
			DbSetOrder( 1 )
			DbSeek( xFilial( "SL4" ) + SL1->L1_NUM )

			While !EOF() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial( "SL4" ) + SL1->L1_NUM
				If nCont <= Len(aSL4)
			    	Lj7GeraSL( "SL4", aSL4[nCont], .F. )
			 	EndIf
		    	SL4->(DbSkip())
				nCont ++
			End
		EndIf	
			
		LjDeLogR( SL1->L1_NUM )

		LjGrLogT(	SL1->L1_NUM			, aRet[2][1]		, xNumCaixa()		, aTefDados			,;
					SL1->L1_DINHEIRO	, SL1->L1_CHEQUES	, SL1->L1_CARTAO	, SL1->L1_VLRDEBI	,;
					SL1->L1_CONVENI		, SL1->L1_VALES		, SL1->L1_FINANC	, SL1->L1_OUTROS	,;
					SL1->L1_DESCONT		, SL1->L1_DESCNF	, aRet[2][2]		, cSerie )

		If cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + 	TEF_DISCADO
			If LOJA010T( "I", "V", NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, @lRelGer) 
				lTefOk := LJ701AtCartao()
				
				If lLog1 .AND. lLog4 .AND. nHandle >= 0
					nSize 		:= FSeek( nHandle, 0, 2 )
					cRBuffer 	:= Space( nSize )
					
					FSeek( nHandle, 0, 0 )
					FRead( nHandle, @cRBuffer, nSize )
					
					cRBuffer := Encript( cRBuffer, 1 )
					If !("#TEFOK#" $ cRBuffer)
						cRBuffer := cRBuffer + "#TEFOK#"
					EndIf

					FSeek( nHandle, 0, 0 )
					FWrite( nHandle, Encript( cRBuffer, 0 ) )
				EndIf
				lImpTefIpdv := .T.
			Else
				lErrCupTEF := .T.
			EndIf
		Else
			If (cTipTef == TEF_CENTROPAG .OR. cTipTEF == TEF_CLISITEF) .AND. !LjNfUsaTef(SM0->M0_CGC)
				oTEF:ImpCupTef( NIL , @lRelGer) 
				lTefOk := oTef:lTefOk
				lTemTEFPend := .F.
				aTefBKP     := {}
			EndIf
		EndIf
		If lUsaTef .AND. !lTefOk
			Lj7LimpTef()
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Contadores necessarios para o PAF-ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjNfPafEcf(SM0->M0_CGC)
			// Retorna o Contador Geral de Operação Não Fiscal
			nRet := IFStatus(nHdlECF, "36", @cContOnf)		
					
			// Retorna o Contador de Comprovante de Credito ou Debito		
			nRet := IFStatus(nHdlECF, "38", @cContCdc)		
		
			If lRelGer 
			    // Retorna o Contador Geral de Relatório Gerencial
				nRet := IFStatus(nHdlECF, "37", @cContRg)		
			EndIf   
		    
			RecLock("SL1",.F.)
				If SL1->(FieldPos("L1_CONTONF")) > 0
					REPLACE L1_CONTONF WITH cContOnf
				EndIf	
				If SL1->(FieldPos("L1_CONTCDC")) > 0
					REPLACE L1_CONTCDC WITH cContCdc                      
				EndIf						
				If SL1->(FieldPos("L1_CONTRG")) > 0
					REPLACE L1_CONTRG WITH cContRg
				EndIf						
			MsUnlock()		
		EndIf
	ElseIf !aRet[1]
		If cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + 	TEF_DISCADO
			lTefOk := LOJA010T( "F", "N" )
		EndIf
		If lTefOk
	  	   MsgInfo( STR0028 ) //"Transação TEF não efetuada, favor reter o cupom!"
		EndIf		  	   
	EndIf
	
	If !Empty( LOG_TEF )
		LjWriteLog(	LOG_TEF + M->LQ_NUM + ".TXT", "Impressão do cupom tef - " + If( aRet[1], "S", "N" ) + " / " + ;
		           	If( lTefOk, "S", "N" ) + " / " + If( lErrCupTEF, "S", "N" ) )
	EndIf
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjCancCup  ºAutor  ³Vendas Clientes      º Data ³30/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cancela o cupom Fiscal                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³LjCancCup()              								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³aRet - Retorno se foi tudo Ok  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjCancCup() 
Local aRet			:= {.T.,'',''}											//Retorno da funcao
Local nRet 			:= 0													//Retorno de verIficao em ECF

nRet := IfCancCup( nHdlECF )
If Lj7VerCmd( nRet )
   Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
Else    
   aRet[1] := .F.
   aRet[3] := STR0099 //"Falha no cancelamento do cupom"		
EndIf

Return ( aRet )
                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjCancTEF  ºAutor  ³Vendas Clientes      º Data ³30/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cancela a transacao Tef                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   LjCancTEF()              								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjCancTEF() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Usuário TEF e Venda com Transação Tef                    ³
//³ Verifica se o usuario e' fiscal e se o ambiente e' LINUX ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTef .AND. LJXVERTEF(.F.)
	If lFiscal .OR. (!lFiscal .AND. GetRemoteType() <> REMOTE_LINUX )
		If cTipTef == TEF_CLISITEF
			If !oTef:lImprimiu .AND. !lTelaTefPed   // Realiza o desfazimento da Transação TEF caso não tenha sido impresso o comprovante
				oTEF:FinalTrn( 0 )
				lTefCanc :=  .T.
			EndIf
		Else
			LOJA010t("F", "D")
			lTefCanc :=  .T.
		EndIf
	EndIf
EndIf
	
Return .T.    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjIncSF3   ºAutor  ³Vendas Clientes      º Data ³30/08/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cancela a transacao Tef                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³LjIncSF3()              								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Lj7IncSF3(	cNumNota	, cSerNota	, cCliente	, cLoja	,;
							cPdv		, lSF3		, lErroCF )

Local lProcIncSf3	:= .T.				// Se processa o SF3
Local aGetBook		:= {}
Local aLivro		:= {}
Local aImpVarSD2	:= {}
Local aAreaSL2		:= {}
Local aAreaSF4		:= {}

Default lSF3		:= .F.
Default lErroCF     := .F. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cancela NF somente se for pelo modo antigo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lFisLivro
	lProcIncSf3 := SuperGetMV("MV_MAPARES") == "N"

	If cPaisLoc == "BRA" .AND. lProcIncSf3
		
		SF3->(dbSetOrder(4))
		IF !SF3->(DbSeek(xFilial("SF3")+Padr(cCliente, TamSX3("F3_CLIEFOR")[1])+Padr(cLoja, TamSX3("F3_LOJA")[1])+Padr(cNumNota, TamSX3("F3_NFISCAL")[1])+Padr(cSerNota, TamSX3("F3_SERIE")[1])))

			RecLock("SF3",.T.)
			
			REPLACE SF3->F3_FILIAL	with xFilial("SF3")
			REPLACE SF3->F3_ENTRADA	with dDatabase
			REPLACE SF3->F3_NFISCAL	with cNumNota
			REPLACE SF3->F3_SERIE  	with cSerNota
			REPLACE SF3->F3_CLIEFOR	with cCliente
			REPLACE SF3->F3_LOJA	with cLoja
			REPLACE SF3->F3_PDV     with cPDV
			REPLACE SF3->F3_EMISSAO	with dDatabase
			REPLACE SF3->F3_DTCANC	with dDatabase
			REPLACE SF3->F3_OBSERV	with "NF CANCELADA"
		
			MsUnLock()

		EndIf

	EndIf
EndIf

If (cPaisLoc == "ARG" .AND. lSF3) .OR. (cPaisLoc == "ARG" .AND. lErroCF)
	aAreaSL2 := SL2->( GetArea() )
	aAreaSF4 := SF4->( GetArea() )
	If SL2->( DbSeek( xFilial("SL2") + SL1->L1_NUM ) )
		While !SL2->(EOF()) .AND. ( SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM )
			SF4->( DbSeek( xFilial("SF4") + SL2->L2_TES ) )
			aImpVarSD2 := Lj010SimSD2( SL2->L2_TES )
			aLivro := GetBook( @aGetBook, aImpVarSD2, "V", SL1->L1_TXMOEDA, aLivro, "S" )
			SL2->( DbSkip() )
		End
	EndIf
	RestArea(aAreaSF4)
	RestArea(aAreaSL2)

	If Len(aLivro) > 0

		GravaLivro( @aLivro , SL1->L1_SERIE , cNumNota )
		
		RecLock("SF3",.F.)
		REPLACE SF3->F3_OBSERV WITH "ORC ANULADO: " + SL1->L1_FILIAL + SL1->L1_NUM
		SF3->( MsUnLock() )
		
		If SL1->(FieldPos("L1_STORC")) > 0
			RecLock("SL1",.F.)
			REPLACE SL1->L1_STORC WITH "C"
			SL1->( MsUnLock() )
		EndIf
		
	EndIf
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7CancVendaºAutor  ³Vendas Clientes      º Data ³11/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cancela venda e executa os processo relacionados            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Lj7CancVenda(ExpC1)      								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Mensagem a se apresentada							  º±±
±±º          ³ExpC2 - Numero do Cupom  									  º±±
±±º          ³ExpC3 - Serie												  º±±
±±º          ³ExpC4 - Numero do Pdv										  º±±
±±º          ³ExpL5 - so cancela caso o cupom esteja aberto				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Lj7CancVenda(	cTexto		, cDoc		, cSerie	, cPdv		,;
								lSoAberto	, lTefOK	, lExistNF	, cDescErro	,;
								lSF3		, lErroCF	)

Local nRet			:= 0			// Retorno do status da impressora
Local lCancela		:= .T.			// Se deve cancelar o cupom fiscal   
Local lPermissao	:= .T.			// Permissao para cancelar a Venda pelo supervisor
Local lSpAutoriz	:= .F.			// Autorizado pelo Supervisor
Local cRetorno		:= ""			// Retorno da verIficacao do status da impressora
Local aRet			:= {.T.}		// Retorno da funcao de cancelamento

Default lExistNF	:= .F.
Default cDescErro	:= ""
Default lSF3		:= .F.
Default lErroCF     := .F.  

LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', "Cancelamento automatico antes liberacao")

IIF(cPaisLoc <> "ARG", LjCancTEF(lTefOK), NIL) 

LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT',  "tef Cancelado")
	
If lSoAberto
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se ha um cupom em aberto. Caso afirmativo, faz o    ³
	//³ cancelamento antes da abertura de outro                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := IfStatus( nHdlECF, '5', @cRetorno )
	If nRet <> 7
		lCancela = .F.
	EndIf			

EndIf

If lCancela .AND. lCupFiscal
	aRet := LjCancCup()
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT',  "cupom Cancelado")
EndIf

//VerIfica se o comando foi executado com sucesso
If aRet[1] .OR. cPaisLoc == "ARG" 
	//Inclui o registro para os livros fiscais
	Lj7IncSF3(	cDoc	, cSerie	, M->LQ_CLIENTE	, M->LQ_LOJA	,;
				cPdv	, lSF3		, lErroCF )
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT',  "SF3 Cancelamento Incluido doc->" + cDoc + " Serie->" + cSerie + " Cliente->" + M->LQ_CLIENTE + " Loja->" + M->LQ_LOJA + " Pdv->" + cPdv)
Else
	MsgStop(aRet[3])
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT',  "Erro no cancelamento do cupom")
EndIf

MsgStop(STR0081)//"Venda cancelada devido a erro na gravação!"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita SetKeys      									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7SetKeys(.F.)
While lPermissao
	lPermissao := !LJProFile(20, Nil, Nil, Nil, Nil, @lSpAutoriz,NIL)
End               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita SetKeys      							     		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Lj7SetKeys(.T.)

If lSpAutoriz
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT', "Cancelamento automatico autorizado pelo superior")
	MsgStop(STR0081)//"Venda cancelada devido a erro na gravação!"
Else                                                                                 
	LjWriteLog(LOG_TEF + M->LQ_NUM + '.TXT',  "Cancelamento Automatico liberado automatico")
EndIf

Lj701Erro(aRet[1], @lExistNF, @cDescErro)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJVERADM  ºAutor  ³Vendas Clientes     º Data ³  09/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna se achou a addministradora que retornou do SITEF.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpL1 = Retorna se achou a rede                            º±±
±±º          ³ ExpL2 = Informa se TEF foi OK                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJVERADM( lSemRede, lTefOk )
Local nI 		:= 1 					// Variavel do For
Local nX        := 1					// Variavel do For
Local lRet      := .F.					// Retorno da Funcao
Local cAdminis  := ""					// Guarda o nome da administradora
Local cTipcart	:= ""					// Guarda o tipo de cartao utilizado

If lTefOk  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Laco onde ira verIficar a Administradora somente³
	//³quando a forma de pagamento for Cartao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ( nX <= Len(oTef:aRetCartao) ) 
		If AllTrim( aPgtos[nI][3] )$ _FORMATEF 
			cAdminis := LJ7ConfAdm( aPgtos[nI][4][5], oTef:aRetCartao[nX]:cDescAdm, @lSemrede , aPgtos[nI][_FORMAPGTO])
			If Empty( cAdminis )
				HELP( " ", 1, "SEMINSTITU" )
				// ### "Administradora: " ### ". Efetue o cadastro da Administradora no arquivo SAE e salve esta venda como Orçamento."
				MsgInfo(STR0077 + TRIM(oTef:aRetCartao[nX]:cDescAdm) + STR0078)
				lRet 		:= .F.
			Else
				If nI <= Len(aPgtos)
					cIdCartao 	:= aPgtos[nI][8]
					cTipCart	:= aPgtos[nI][3]
				EndIf
				While ( nI <= Len(aPgtos)) .AND. ( aPgtos[nI][8] == cIdCartao ) .AND. ( cTipCart == aPgtos[nI][3] )
					aPgtos[nI][4][5] := cAdminis
					++nI
				End
				lRet := .T.
			EndIf
			nX++	
		Else
			nI++	
		EndIf	
	End
EndIf
Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LjMnReb     ³ Autor ³ Vendas Clientes       ³ Data ³ 28/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array de recebimentos                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjMnReb(aReb, aParcTef)
Local nPos			:= 0
Local nI 			:= 0
Local nVlrEntrada	:= 0
Local aCartoes		:= {}
Local cCartao 		:= ""

	If cTipTef == TEF_CLISITEF  .OR. cTipTef == TEF_CENTROPAG

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pegando os dados totalizados de cartões a serem enviados para a transacao TEF ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nI := 1 To Len(aPgtosSint)
			If AllTrim(aPgtosSint[nI][1]) $ _FORMATEF
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ VerIfica o valor da primeira parcela a ser enviada para a transação TEF ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPos := Ascan(aPgtos,{|x| AllTrim(x[3])+AllTrim(x[8]) == AllTrim(aPgtosSint[nI][1])+AllTrim(aPgtosSint[nI][4]) } )
				nVlrEntrada := If(nPos>0,aPgtos[nPos][2],0)
			
		        Aadd(aReb,{ aPgtosSint[nI][5],;											//Data
			        	    Val(StrTran(StrTran(aPgtosSint[nI][3],",",""),".",""))/100,;	//Valor
			        	    aPgtosSint[nI][1],;												//Forma
			        	    aPgtosSint[nI][4],;												//ID para identIficação da forma de pagamento na operação TEF
			        	    aPgtosSint[nI][2],;												//Qtde de Parcelas
							nVlrEntrada,;													//Valor Entrada
							{Space(03),Space(3),Space(04),Space(10),Space(07),Space(15),Space(15)} , ; // //Dados do Cheque 
							aPgtosSint[nI][6][5]}) 
			EndIf
		Next nI

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a estação utilizar consulta de cheques pegar os dados analíticos de todos os cheques a serem consultados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If At("S",LjGetStation("TEFCONS")) <> 0
			For nI := 1 To Len(aPgtos)
				If Alltrim(aPgtos[nI][3]) == AllTrim(MVCHEQUE)
					Aadd(aReb,{ aPgtos[nI][1],;											//Data
								aPgtos[nI][2],;												//Valor
								aPgtos[nI][3],;												//Forma
								aPgtos[nI][8],;												//ID para identIficação da forma de pagamento na operação TEF
								1,;															//Quantidade de Parcelas
								0,;															//Valor de Entrada, para cheques podemos considerar o mesmo
								{aPgtos[nI][4][8],aPgtos[nI][4][4],aPgtos[nI][4][5],aPgtos[nI][4][6],aPgtos[nI][4][7],aPgtos[nI][4][9],aPgtos[nI][4][10]}}) //Dados do Cheque
				EndIf
			Next nI
	    EndIf
	Else
		For nI := 1 To Len(aPgtos)
			If AllTrim(aPgtos[nI][3]) $ _FORMATEF .OR. AllTrim(aPgtos[nI][3]) == "MH" .OR. (AllTrim(aPgtos[nI][3]) == AllTrim(MVCHEQUE) .AND. (SuperGetMV("MV_INTEEMS") .OR. At("S",LjGetStation("TEFCONS"))<>0) )
				If Alltrim(aPgtos[nI][3]) == Alltrim(MVCHEQUE)
					Aadd(aReb    , {  aPgtos[nI][1]   ,;                         //Data de vencimento
					                  aPgtos[nI][2]   ,;                         //Valor da parcela
					                  aPgtos[nI][3]   ,;                         //Forma de pagamento
					                  aPgtos[nI][4][7],;                         //Numero do cheque
					                  aPgtos[nI][4][4],;                         //Banco do cheque
					                  aPgtos[nI][4][5],;                         //Agencia do cheque
					                  aPgtos[nI][4][6],;                         //Conta do cheque
					                  nI                 })
				Else
					Aadd(aReb    , {  aPgtos[nI][1]    ,;                        //Data de vencimento
					                  aPgtos[nI][2]    ,;                        //Valor da parcela
					                  aPgtos[nI][3]    ,;                        //Forma de pagamento
					                  aPgtos[nI][4][5] ,;                        //Administradora
					                  nI                ,;                       //Parcela
					                  aPgtos[nI][4][7]   })                     //4 ultimos digitos do cartao 
				EndIf
				Aadd(aParcTef, {  aPgtos[nI][1]    ,;                           //Data de vencimento   
				                  aPgtos[nI][2]    ,;                           //Valor da parcela
				                  aPgtos[nI][3]    ,;                           //Forma de pagamento
				                  1                 ,;
				                  aPgtos[nI][4][5]  })                          //Administradora
			EndIf
			aCartoes := Lj010LerCartao(aPgtos[nI,3])
			If Alltrim(aPgtos[nI][3]) $ _FORMATEF .OR. AllTrim(aPgtos[nI][3]) == "MH"
				If Empty(aPgtos[nI][4][5])
					cCartao := aCartoes[1]
				Else                                                                      
					cCartao := aPgtos[nI][4][5]
				EndIf
			Else
				cCartao	:= ""
			EndIf
		Next nI
	EndIf

Return .T.     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Lj7VerFretºAutor  ³ Vendas Clientes    º Data ³  27/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ IdentIfica a versao do fonte                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Nenhum													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Versao do fonte para controle do calculo do frete		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7VerFret()
Local nRet := 0    		//	Armazena o controle da Versão do fonte para calculo do Frete
	
nRet :=	20060927 		// 27 de Setembro de 2006 

Return (nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o	 |Lj701Erro   ºAutor  ³Vendas Clientes     º Data ³  02/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Tela da mensagem que controlará os erros dentro da Transação º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj701Erro(lCanCup, lExistNF, cDescErro)
Local oDlgLeg
Local oFntMsg
Local oFntTit

// variaveis para o texto de detalhe

Local oBmp
Local lTelaDetalhe 	:=.F.
Local cMsgCab	 	:= ""	
Local cMsgDet   	:= ""
Local cDirlog	 	:= LjLogTef() 
Local lErrorLock	:= .F.						//Controla se houve erro do tipo 'Error Lock Failed' ou 'Error Lock Required'

DEFAULT lCanCup 	:= .T. 	//Define se o cupom fiscal foi cancelado com sucesso
DEFAULT lExistNF	:= .F.
DEFAULT cDescErro	:= ""


If 'LOCK FAILED' $ Upper(cDescErro) .OR. 'LOCK REQUIRED' $ Upper(cDescErro) 
	lErrorLock := .T.
EndIf	

If lErrorLock
	cMsgDet := STR0112
	//"1- Verifique se o Cliente ou Produtos utilizados nesta venda estao sendo atualizados por outro usuario. A venda so podera ser concluida com acesso exclusivo ao Cliente e Produtos para atualizacao de seus dados."
ElseIf lExistNF
	cMsgDet := STR0113
	//"2- Verifique se ja nao existe um titulo a receber com o mesmo codigo na base de dados. Chave: Prefixo + Numero + Parcela + Tipo." 
Else
	cMsgDet := cDescErro
EndIf

If !lTelaTefPed // Não é apenas a saída do Begin Sequence através da Tela do TEF
	If Len(cTextoErro) > 0 // Se houve error.log
		cMsgDet := STR0086  + M->LQ_NUM + ".TXT" +  STR0087 + cDirlog //"O monitoramento deste tratamento pode ser analisado através do arquivo " + M->LQ_NUM +".TXT" +" no diretório: " + cDirlog
		cMsgDet +=  CTRL + cTextoErro
		cMsgCab	 += STR0088 //"Ocorreu uma incosistência durante a gravação da venda. Clique em Detalhes para maiores informações." 
	Else
		cMsgCab	 += STR0089 //"Ocorreu uma incosistência durante a gravação da venda." // Não existem detalhes a serem observados 
	EndIf
	
	cMsgCab += STR0090 // "Toda a gravação contida no controle de transação foi desfeita."
	
	If LjxVerTef(.F.) .AND. lUsaTef // Se existe transação TEF e o usuário é TEF
		If cTipTef == TEF_CLISITEF // Se for Clisitef
			If !oTef:lImprimiu // Não houve impressão do comprovante TEF
				If lTefCanc // Foi possível o desfazimento, pois não houve impressão do cupom TEF
					cMsgCab += STR0091 // "O comando para desfazimento da transação TEF foi enviado com sucesso."
				EndIf
			Else
				cMsgCab += STR0092 //"Uma vez que a impressão do comprovante TEF foi efetuada, não foi possível efetuar o desfazimento. Cancele a transação TEF manualmente."
			EndIf
		ElseIf cTipTef $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + 	TEF_DISCADO
			If !lImpTefIpdv
				If lTefCanc // Foi possível o desfazimento, pois não houve impressão do cupom TEF
					cMsgCab += STR0093 //"O comando para desfazimento da transação TEF foi enviado com sucesso."
				EndIf
			Else
				cMsgCab += STR0092 //"Uma vez que a impressão do comprovante TEF foi efetuada, não foi possível efetuar o desfazimento. Cancele a transação TEF manualmente."
			EndIf
		EndIf
	EndIf
	If lCupFiscal .AND. lCanCup // Se o cupom fiscal foi cancelado com sucesso
		cMsgCab += STR0094 //"O Cupom Fiscal foi cancelado com êxito." 
	EndIf
	
	
	DEFINE MSDIALOG oDlgLeg TITLE STR0095 FROM 0,0 TO 130,600 PIXEL //"Controle de Transação"
	
	DEFINE FONT oFntTit NAME "Arial"  SIZE 6,16	BOLD
	DEFINE FONT oFntMsg NAME "Arial"  SIZE 5,15
	
	@ 0,0  BITMAP oBmp RESNAME "LOGIN" oF oDlgLeg SIZE 100,600 NOBORDER WHEN .F. PIXEL
	@05,50 TO 45,300 PROMPT STR0096 PIXEL //"Help - Controle de Transação"
	@10,52 SAY cMsgCab PIXEL SIZE 240,200 FONT oFntMsg
	
	
	@50,200 BUTTON STR0005 PIXEL ACTION oDlgLeg:End() //"Ok"
	@50,230 BUTTON STR0097 PIXEL ACTION If(	!lTelaDetalhe,; //"Detalhes"
	(oDlgLeg:ReadClientCoors(.T.),oDlgLeg:Move(oDlgLeg:nTop,oDlgLeg:nLeft,oDlgLeg:nWidth,oDlgLeg:nHeight+165,,.T.),lTelaDetalhe:=.T.),;
	(oDlgLeg:ReadClientCoors(.T.),oDlgLeg:Move(oDlgLeg:nTop,oDlgLeg:nLeft,oDlgLeg:nWidth,oDlgLeg:nHeight-165,,.T.),lTelaDetalhe:=.F.))
	
	@ 67,50 TO 140,300 PROMPT STR0098 PIXEL //"Descrição do Erro" 
	@ 73,52 GET oMsgDet VAR cMsgDet FONT oFntMsg MEMO size 245,65  PIXEL
	
	ACTIVATE MSDIALOG oDlgLeg CENTERED
	
EndIf


//Restaura todas as variáveis Staticas que auxiliam na exibição da mensagem
lImpTefIpdv := .F.
cTextoErro 	:= ""
lTelaTefPed	:= .F.
lCupFiscal 	:= .F.

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LjVerIfErro ³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CONA010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LjVerIfErro(e)
Local lRet := .F.

If e:gencode > 0  
    
	LjGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))
	LjGravaLog( .T., SL1->L1_NUM, "DESCRIPTION:" + e:DESCRIPTION)				
	LjGravaLog( .T., SL1->L1_NUM, "ERRORSTACK:" + e:ERRORSTACK)				
	LjGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))
    
    cTextoErro := "DESCRIPTION: " + e:DESCRIPTION + CTRL
    cTextoErro += "ERRORSTACK:" + CTRL  
    cTextoErro += e:ERRORSTACK
    
	
	lRet:=.T.
	
	Break
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Lj701ImpTr  ³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CONA010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj701ImpTr (nHandle)
Local lLog1       	:= SubStr(LJGetProfile("LOGERRO"),1,1) == "S" 				// Tem Log de Erro
Local lLog4         := SubStr(LJGetProfile("LOGERRO"),4,1) == "S" 				// Log de Recuperacao, grava as parcelas
Local nSize         := 0															// Tamanho do arquivo de LOG de recuperacao
Local cRBuffer      := ""															// Buffer com conteudo da linha do log txt
Local lImpTefok		:= .F.														// Variavel para transacao TEF
Local lTefCanc		:= .F.															// Variavel para transacao TEF

If cTipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO+";"+TEF_CLISITEF
	If lLog1 .AND. lLog4 .AND. nHandle >= 0
		nSize 		:= FSeek( nHandle, 0, 2 )
		cRBuffer 	:= Space( nSize )
		
		FSeek( nHandle, 0, 0 )
		FRead( nHandle, @cRBuffer, nSize )
		
		cRBuffer := Encript( cRBuffer, 1 )
		If !("#TEF#" $ cRBuffer)
			cRBuffer := cRBuffer + "#TEF#"
		EndIf
		
		FSeek( nHandle, 0, 0 )
		FWrite( nHandle, Encript( cRBuffer, 0 ) )
	EndIf
	
	
	If cTipTEF == TEF_CLISITEF
		oTEF:ImpCupTef()
		If oTef:lImprimiu
			lImpTefok := .T.
		EndIf
	Else
		If LOJA010T( "I", "V" )
			LJ701AtCartao()
			lImpTefok := .T.
		EndIf
	EndIf
	
	If lImpTefok
		
		If lLog1 .AND. lLog4 .AND. nHandle >= 0
			nSize 		:= FSeek( nHandle, 0, 2 )
			cRBuffer 	:= Space( nSize )
			
			FSeek( nHandle, 0, 0 )
			FRead( nHandle, @cRBuffer, nSize )
			
			cRBuffer := Encript( cRBuffer, 1 )
			If !("#TEFOK#" $ cRBuffer)
				cRBuffer := cRBuffer + "#TEFOK#"
			EndIf
			
			FSeek( nHandle, 0, 0 )
			FWrite( nHandle, Encript( cRBuffer, 0 ) )
		EndIf
	EndIf
	
Else
	If cTipTEF == TEF_CLISITEF
		oTEF:FinalTrn(0) //Finaliza a TRN com parametro confirma = 1
		MsgInfo(STR0048) //"Transação TEF não efetuada, favor reter o cupom!"
	Else
		lTefCanc := LOJA010T( "F", "N" )
		If lTefCanc
			MsgInfo(STR0048) //"Transação TEF não efetuada, favor reter o cupom!"
		EndIf
	EndIf
EndIf
Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Lj701CvPgt  ³ Autor ³ Vendas Clientes       ³ Data ³ 28/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte os valores do aPgtos para a moeda a venda            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJA701C                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Lj701CvPgt()
Local nX 		:= 0	// Contador de For
Local nTotParcs := 0	// Total de Parcelas

If Len(aPgtos) > 0
	For nX := 1 To Len(aPgtos)
		nTotParcs += Round(	xMoeda(	aPgtos[nX][_MOEORIPGT]	,	aPgtos[nX][_MOEDA]	,	nMoedaCor	,	dDataBase,;
									nDecimais+1)			,	nDecimais	)
	Next nX	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma a nota de credito utilizada, pis o aPgtos neste momento³
//³esta sem as notas utilizadas                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotParcs := nTotParcs + nNCCUsada

Return (nTotParcs)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA701   ºAutor  ³Vendas Clientes     º Data ³  08/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Refaz o calculo fiscal dos produtos da venda                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjRecalFis(aItens, lJob, lEmiteNF, nQtdItens, nTotItens, lOrcFilVen )

Local nConta            := 0				// Contador do For
Local nFrete            := 0				// Valor do Frete
Local nDespesa          := 0				// Valor das despesas
Local nSeguro           := 0				// Valor do seguro
Local nDescProp         := 0				// Valor de Desconto Proporcional
Local cCodIss           := ""				// Codigo do ISS utilizado

DEFAULT lJob 		:= .F.
DEFAULT lEmiteNF 	:= .T.
DEFAULT nQtdItens 	:= Len(aItens) 
DEFAULT nTotItens 	:= 0
DEFAULT lOrcFilVen 	:= .F.

If MaFisFound("NF")
	//Finaliza as variaveis fiscais
	MaFisEnd()
EndIf

If lJob
	//Inicializa as variaveis fiscais
	MaFisIni(	SL1->L1_CLIENTE	, SL1->L1_LOJA	, "C"  , "S"  	,;
				NIL				, NIL	    	, NIL  , .F. 	,;
				"SB1"			, "LOJA701" 	, NIL	, NIL	,;
				NIL			  	, NIL			, NIL	, NIL	,;
				NIL			  	, NIL			, lEmiteNF	)
Else
	//Inicializa as variaveis fiscais
	MaFisIni(	M->LQ_CLIENTE	, M->LQ_LOJA	, "C"	, "S"  	,;
				NIL           	, NIL         	, NIL	, .F. 	,;
				"SB1"         	, "LOJA701" 	, NIL	, NIL	,;
				NIL			  	, NIL			, NIL	, NIL	,;
				NIL			  	, NIL			, lEmiteNF	)
EndIf


//Loop para incluir os itens da venda
For nConta := 1 To nQtdItens
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desconto Proporcional do Item em relacao do desconto total  ³
	//³realizado na venda.                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lJob .OR. lOrcFilVen
		nFrete            := SL1->L1_FRETE		// Valor do Frete
		nDespesa          := SL1->L1_DESPESA	// Valor das despesas
		nSeguro           := SL1->L1_SEGURO		// Valor do seguro
	Else 
		nFrete            := M->LQ_FRETE		// Valor do Frete
		nDespesa          := M->LQ_DESPESA	// Valor das despesas
		nSeguro           := M->LQ_SEGURO		// Valor do seguro
	EndIf
	
	nDescProp := aItens[nConta,__DESCPRO]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SL2 no item correto, para a funcao LjxPropItem()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL2->(DbGoTo(aItens[nConta,__RECNO]))

	If nQtdItens > 1
		nFrete		:= LjxPropItem( nTotItens, nFrete, 	!(lJob .OR. lOrcFilVen), 	nDescProp)
		nDespesa	:= LjxPropItem( nTotItens, nDespesa,!(lJob .OR. lOrcFilVen), 	nDescProp)
		nSeguro		:= LjxPropItem( nTotItens, nSeguro,	!(lJob .OR. lOrcFilVen),	nDescProp)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona as variaveis nas funcoes fiscais                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisAdd(	aItens[nConta,__PRODUTO],;					// Produto
				aItens[nConta,__TES],;               		// TES
				aItens[nConta,__QUANT],;                	// Quantidade
				aItens[nConta,__VRUNIT],;            		// Preco unitario
				aItens[nConta,__DESCITEM] + aItens[nConta,__DESCPRO] - A410Arred(aItens[nConta,__ACRSFIN],"F3_VALOBSE"),;// Valor do desconto
				"",;                                     	// Numero da NF original
				"",;                                     	// Serie da NF original
				0,;                                      	// Recno da NF original
				nFrete,;        							// Valor do frete do item
				nDespesa,;      							// Valor da despesa do item
				nSeguro,;       							// Valor do seguro do item
				0,;                                     	// Valor do frete autonomo
				a410Arred((aItens[nConta,__PRCTAB] * aItens[nConta,__QUANT] ),"D2_TOTAL",nMoedaCor),;  // Valor da mercadoria
				0 )                                                      // Valor da embalagem

    cCodIss := Alltrim(MaSBCampo("CODISS"))
	 
	If !Empty(cCodIss)	
 		MaFisAlt("IT_CODISS", cCodIss, nConta)
    EndIf
	
Next nConta
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7GeraEntºAutor  ³Vendas Clientes     º Data ³  14/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a gravacao do Pedido de Venda, para vendas em que a    º±±
±±º          ³ entrega e emissao de Documento Fiscal sera realizado pelo  º±±
±±º          ³ modulo de Faturamento.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GeraEnt(aSL1, aSL2		, cFilEnt, cOrcFilho,;
					lJob, lAlterOrc	)
Local aCabPed		:= {}											//Cabecalho das NFs
Local aItensPed		:= {}											//Itens das NFs
Local aLinhaPed		:= {}											//Itens das NFs
Local aRet			:= {}											//Retorno da Funcao
Local aRetRes		:= {}											//Retorno da Funcao de Cancelamento da Reserva
Local aReserva		:= {}											//Array com os Dados da Reserva para Cancelamento
Local aSL1Tmp		:= {}											//Array para gravacao do Pedido no Orcamento Filho
Local aSL2Tmp		:= {}											//Array para gravacao do Pedido no Orcamento Filho

Local cCondPag		:= SuperGetMV("MV_LJCONDP", NIL, "")			//Condicao de Pagamento para Emissao do Pedido de Venda
Local cTES			:= ""											//TES utilizado para a geracao do Pedido de Venda
Local cFilBkp		:= cFilAnt										//Guarda a Filial Atual
Local cPedido		:= ""											//Numero do Pedido de Venda

Local nI			:= 0											//Contador
Local nCpo			:= 0											//Contador
Local nItens		:= Len(aSL2)									//Quantidade de Itens
Local nPosItem		:= 0											//Posicao do Item no aSL2
Local nTamC6It		:= TamSx3("C6_ITEM")[1]							//Tamanho do Campo C6_ITEM
Local nPosCli		:= 0											//Posicao do Cliente no aSL1
Local nPosLoj		:= 0											//Posicao da Loja no aSL1
Local nPosTransp	:= 0											//Posicao da Transportadora no aSL1
Local nPosTipoCli	:= 0											//Posicao do Tipo do Cliente no aSL1
Local nPosEmissao	:= 0											//Posicao da Emissao no aSL1
Local nPosVend		:= 0											//Posicao do Vendedor no aSL1
Local nPosFrete		:= 0											//Posicao do Campo do Frete no aSL1
Local nPosSeguro	:= 0											//Posicao do Campo do Seguro no aSL1
Local nPosDespesa	:= 0											//Posicao do Campo da Despesa no aSL1
Local nPosTpFrete	:= 0											//Posicao do Campo do Tipo do Frete aSL1
Local nPosDescNF	:= 0											//Posicao do Percentual de Desconto no aSL1
Local nPosJuros		:= 0											//Posicao do Percentual de Juros no aSL1
Local nPosProd		:= 0											//Posicao do Produto no aSL2
Local nPosDescri	:= 0											//Posicao da Descricao do Produto no aSL2
Local nPosUM		:= 0											//Posicao da Unidade de Medida no aSL2
Local nPosQtde		:= 0											//Posicao da Quantidade no aSL2
Local nPosVrUnit	:= 0											//Posicao do Valor Unitario no aSL2
Local nPosVlrItem	:= 0											//Posicao do Valor do Item no aSL2
Local nPosLocal		:= 0											//Posicao do Armazem no aSL2
Local nPosPrcTab	:= 0											//Posicao do Preco de Tabela no aSL2
Local nPosReserv	:= 0											//Posicao da Reserva no aSL2
Local nPosTurno		:= 0											//Posicao de Turno de entrega
Local nPosSolCom	:= 0											//Posicao da Solicitacao de compras
Local nPosLoteCTL	:= 0											//Posicao do Lote
Local nPosLote		:= 0											//Posicao do SubLote
Local nPosLocaliz	:= 0											//Posicao da Localizacao no sSL2

Local nPDesc		:= 0											//Percentual de Desconto no Total
Local nPJuros		:= 0											//Percentual de Juros no Total
Local nVlrItem		:= 0											//Valor Liquido do Item
Local nVlrUnit		:= 0											//Preco Liquido do Item

Local nQtdeSC       := 0											//Quantidade da solicitacao de compras
Local lRet			:= .T.											//Retorno da Funcao
Local lLJ7046		:= ExistBlock("LJ7046")							//VerIfica se existe o Ponto de Entrada LJ7PED
Local nX			:= 0											//Contador dos itens
Local cNumSc5		:= CRIAVAR("C5_NUM",.F.)						// Numero do Pedido	- Inclusao
Local cMay      	:= ""											// Variavel auxiliar
Local nY			:= 0                                         	// Contador
Local lLiber 		:= .F.											// Compatibilizacao com o SIGAFAT
Local lTransf		:= .F.                                      	// Compatibilizacao com o SIGAFAT	
Local lLiberOk 		:= .T.											// Compatibilizacao com o SIGAFAT
Local lResidOk 		:= .T.											// Compatibilizacao com o SIGAFAT		
Local lFaturOk 		:= .F.											// Compatibilizacao com o SIGAFAT	
Local lTLVReg  		:= .F.											// Compatibilizacao com o SIGAFAT
Local cMV_LJTESPE	:= SuperGetMV("MV_LJTESPE", NIL, "501")			// TES utilizado para a geracao do Pedido de Venda
Local lExecParTES   := Substr(cMV_LJTESPE,1, 1) == "&"             	// Controla se pode macro-executar o parametro MV_LJTESPE
Local xRet  														// Retorno do parametro MV_LJTESPE, se for macro-executado
Local lTESInvalido  := .F.											// TES invalido no retorno do MV_LJTESPE (macro-execucao) ou TES inteligente
Local cTipOper		:= Padr("V",TamSx3("FM_TIPO")[1])				// Tipo de operacao entrega futura
Local nPosMostruario:= 0											//Posicao do campo MOSTRUARIO/SALDAO
Local nPosObsMostr  := 0											//Posicao da observacao do mostruario/saldao
Local nC5_Moeda     := 1                                            // Moeda do pedido de venda    
Local cC5_TipLib    :="1"                                           // Tipo de liberacao  1-Libera por item \ 2-Libera por pedido 
Local cC5_TpCarga   :="2"                                           // Carga  1-Utiliza \ 2-Nao utiliza
Local cC5_GeraWMS   :="1"                                           // GERAOSWMS  1-No Pedido \ 2-Na Montagem\ 3-Na utilizacao
Local cC6_TpOp      :="F"                                           // Tipo de Operacao 1 -Firme \ 2-Prevista 

DEFAULT cFilEnt		:= cFilAnt										//Filial para geracao do Pedido
DEFAULT lJob		:= .F.											//IdentIfica se a rotina e' chamada via JOB ou nao

Private lMSErroAuto	:= .F.											//VerIfica se ocorreu algum erro durante a Geracao do PV        

DEFAULT lAlterOrc   := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera a Filial para geracao na Filial Correta.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cFilEnt <> cFilAnt
	cFilAnt := cFilEnt
EndIf

If !lExecParTES 
	cTES  := cMV_LJTESPE
	
	DbSelectArea("SF4")
	DbSetOrder(1)	//Filial + Codigo
	If !Empty(cTES) .AND. !DbSeek(xFilial("SF4") + cTES)
		lRet := .F.
		If !lJob
			Aviso(STR0100, STR0101, {STR0005}, 2)	//"Parametro"###"VerIfique o TES cadastrado no parâmetro MV_LJTESPE, pois o mesmo não foi encontrado no Cadastro de TES."##"Ok"
		Else
			Conout(STR0101)	   	   					//"VerIfique o TES cadastrado no parâmetro MV_LJTESPE, pois o mesmo não foi encontrado no Cadastro de TES."
		EndIf
	EndIf
EndIf

If lRet
	DbSelectArea("SE4")
	DbSetOrder(1)	//Filial + Codigo
	If Empty(cCondPag) .OR. !DbSeek(xFilial("SE4") + cCondPag)
		lRet := .F.
		If !lJob
			Aviso(STR0100, STR0102, {STR0005}, 2)	//"Parametro"###"VerIfique a Condição de Pagamento cadastrada no parâmetro MV_LJCONDP, pois a mesma não foi encontrada no Cadastro de Condições de Pagamento."##"Ok"
		Else 
			Conout(STR0102)							//"VerIfique a Condição de Pagamento cadastrada no parâmetro MV_LJCONDP, pois a mesma não foi encontrada no Cadastro de Condições de Pagamento."
		EndIf	
	EndIf
EndIf


If lRet
	nPosCli		:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_CLIENTE"	})
	nPosLoj		:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_LOJA" 	})
	nPosTransp	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_TRANSP"	})
	nPosTipoCli	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_TIPOCLI"	})
	nPosEmissao	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_EMISSAO"	})
	nPosVend	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_VEND"		})
	nPosFrete	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_FRETE"	})
	nPosSeguro	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_SEGURO"	})
	nPosDespesa	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_DESPESA"	})
	nPosTpFrete	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_TPFRET"	})
	nPosDescNF	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_DESCNF"	})
	nPosJuros	:= Ascan(aSL1, {|x| AllTrim(x[1]) == "L1_JUROS"	})

	nPDesc	:= aSL1[nPosDescNF][2]
	nPJuros	:= aSL1[nPosJuros][2]

	Aadd(aCabPed,{ "C5_FILIAL",		xFilial("SC5")			,NIL })
	Aadd(aCabPed,{ "C5_TIPO",		"N"						,NIL })
	Aadd(aCabPed,{ "C5_CLIENTE",	aSL1[nPosCli][2]		,NIL })
	Aadd(aCabPed,{ "C5_LOJACLI",	aSL1[nPosLoj][2]		,NIL })
	Aadd(aCabPed,{ "C5_CLIENT",		aSL1[nPosCli][2]		,NIL })
	Aadd(aCabPed,{ "C5_LOJAENT",	aSL1[nPosLoj][2]		,NIL })
	Aadd(aCabPed,{ "C5_TRANSP",		aSL1[nPosTransp][2]		,NIL })
	Aadd(aCabPed,{ "C5_TIPOCLI",	aSL1[nPosTipoCli][2]	,NIL })
	Aadd(aCabPed,{ "C5_EMISSAO",	aSL1[nPosEmissao][2]	,NIL })
	Aadd(aCabPed,{ "C5_VEND1",		aSL1[nPosVend][2]		,NIL })
	Aadd(aCabPed,{ "C5_CONDPAG",	cCondPag				,NIL })
	Aadd(aCabPed,{ "C5_ORCRES",		cOrcFilho				,NIL })
	Aadd(aCabPed,{ "C5_FRETE",		aSL1[nPosFrete][2]		,NIL })
	Aadd(aCabPed,{ "C5_SEGURO",		aSL1[nPosSeguro][2]		,NIL })
	Aadd(aCabPed,{ "C5_DESPESA",	aSL1[nPosDespesa][2]	,NIL })
	Aadd(aCabPed,{ "C5_TPFRETE",	aSL1[nPosTpFrete][2]	,NIL })
	Aadd(aCabPed,{ "C5_DESC1"	,	nPDesc					,NIL })	
	Aadd(aCabPed,{ "C5_MOEDA",		nC5_Moeda				,NIL })
	Aadd(aCabPed,{ "C5_TIPLIB",	    cC5_TipLib				,NIL })
	Aadd(aCabPed,{ "C5_TPCARGA",	cC5_TpCarga				,NIL })
	Aadd(aCabPed,{ "C5_GERAWMS",	cC5_GeraWMS				,NIL })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 Chile/Colombia              ³
	//³Pedido de Venda / controle de formularios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCFolLocR5
		Aadd(aCabPed,{ "C5_TIPOREM"	,	"0"					,NIL })	
		Aadd(aCabPed,{ "C5_SERIE"	,SuperGetMV("MV_LOJAPED"),NIL })
	EndIf                                                     
	
	aItensPed	:= {}
	aLinhaPed	:= {}

	For nI := 1 to nItens		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Localizacoes - F2CHI  ³
		//³Nao incluir o item no pedido de 		³
		//³venda se nao houver reserva.    		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCFolLocR5
		    nPosReserv:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_RESERVA"})		
		    If Empty(aSL2[nI][nPosReserv][2])
				Loop					    	
		    EndIf		
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guarda a posicao dos Campos no aSL2.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosProd	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_PRODUTO"	})
		nPosDescri	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_DESCRI"	})
		nPosUM		:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_UM"		})
		nPosQtde	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_QUANT"	})
		nPosVrUnit	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_VRUNIT"	})
		nPosVlrItem	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_VLRITEM"	})
		nPosLocal	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_LOCAL"	})
		nPosPrcTab	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_PRCTAB"	})
		nPosReserv	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_RESERVA"	})
		nPosEntreg	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_FDTENTR"	})
		nPosTurno	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_TURNO"	})
		nPosSolCom	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_SOLCOM"	}) 
		nPosMostruario:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_VDMOST"	})
		nPosObsMostr  := Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_VDOBS"	})
		nPosLoteCTL	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_LOTECTL"	})
		nPosLote	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_NLOTE"	})
		nPosLocaliz := Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_LOCALIZ"	})  		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Eleger TES utilizada atraves do parametro MV_LJTESPE (macro-executa) 		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lExecParTES
		   xRet  := &(SubStr(cMV_LJTESPE,2,Len(cMV_LJTESPE))) 
		   If ValType(xRet) == "C"
		   	  cTES  := xRet
		   EndIf	
        EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Eleger TES utilizada atraves do TES INTELIGENTE ou do parametro "MV_LJTESPE" ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lExecParTES .OR. Empty(cTES)
			cTes := MaTesInt( 2	,cTipOper,aSL1[nPosCli][2],aSL1[nPosLoj][2],;
						 		"C",aSL2[nI][nPosProd][2],NIL)
			If Empty(cTes)
			   cTes	:= cMV_LJTESPE
			EndIf						 		
		EndIf				 		
	
		SF4->(DbSetOrder(1)	)
		If !SF4->(DbSeek(xFilial("SF4") + cTES))
		   lTESInvalido  := .T.
        EndIf	

		If Empty(cTes) .OR. lTESInvalido
			cTes := SuperGetMV("MV_LJTESPE", NIL, "")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona TES de acordo com o parametro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If !SF4->(DbSeek(xFilial("SF4") + cTES))
		   		lTESInvalido  := .T.
    	    Else
    	    	lTESInvalido  := .F.
    	    EndIf
    	    		
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava valor liquido no Pedido de Venda.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		Aadd(aLinhaPed,{ "C6_FILIAL",	xFilial("SC5")	   				,NIL })
		Aadd(aLinhaPed,{ "C6_ITEM",		StrZero(nI, nTamC6It)			,NIL })
		Aadd(aLinhaPed,{ "C6_PRODUTO",	aSL2[nI][nPosProd][2]  			,NIL })
		Aadd(aLinhaPed,{ "C6_DESCRI",	aSL2[nI][nPosDescri][2]			,NIL })
		Aadd(aLinhaPed,{ "C6_UM",		aSL2[nI][nPosUM][2]				,NIL })
		Aadd(aLinhaPed,{ "C6_QTDVEN",	aSL2[nI][nPosQtde][2]			,NIL })		
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se tiver reserva sem estoque subtrai o valor    ³
		//³da solicitacao de compras da quantidade liberada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3" .AND. nPosSolCom > 0
	    	nQtdeSC := LC701QtdSC(aSL2[nI][nPosSolCom][2], aSL2[nI][nPosProd][2]) 
	    EndIf	    
		Aadd(aLinhaPed,{ "C6_QTDLIB",	aSL2[nI][nPosQtde][2] - nQtdeSC 	,NIL })
		
		Aadd(aLinhaPed,{ "C6_PRCVEN",	aSL2[nI][nPosVrUnit][2]			,NIL })
		Aadd(aLinhaPed,{ "C6_VALOR",	aSL2[nI][nPosVlrItem][2]		,NIL })
		Aadd(aLinhaPed,{ "C6_TES",		cTes	 						,NIL })
		Aadd(aLinhaPed,{ "C6_CF",		SF4->F4_CF		 				,NIL })		// Codigo Fiscal
		Aadd(aLinhaPed,{ "C6_LOCAL",	aSL2[nI][nPosLocal][2]			,NIL })
		Aadd(aLinhaPed,{ "C6_CLI",		aSL1[nPosCli][2] 				,NIL })
		Aadd(aLinhaPed,{ "C6_LOJA",		aSL1[nPosLoj][2] 				,NIL })
		Aadd(aLinhaPed,{ "C6_CLASFIS",	SF4->F4_SITTRIB					,NIL })     // Situação Tributaria
		Aadd(aLinhaPed,{ "C6_PRUNIT",	aSL2[nI][nPosPrcTab][2]			,NIL })		// Preco de tabela
		Aadd(aLinhaPed,{ "C6_TPOP",		cC6_TpOp						,NIL })
		Aadd(aLinhaPed,{ "C6_LOTECTL",	aSL2[nI][nPosLoteCTL][2]       ,NIL }) 	// Lote
		Aadd(aLinhaPed,{ "C6_NLOTE",	aSL2[nI][nPosLote][2]          ,NIL }) 	// SubLote

		If SC6->(FieldPos("C6_VDMOST")) > 0 .AND. nPosMostruario > 0
			Aadd(aLinhaPed,{ "C6_VDMOST",	aSL2[nI][nPosMostruario][2]		,NIL })
		EndIf
		If SC6->(FieldPos("C6_VDOBS")) > 0 .AND. nPosObsMostr > 0		
			Aadd(aLinhaPed,{ "C6_VDOBS",	aSL2[nI][nPosObsMostr][2]		,NIL })
		EndIf		
		
		If nPosEntreg > 0
			Aadd(aLinhaPed,{ "C6_ENTREG",	aSL2[nI][nPosEntreg][2]		,NIL })
		EndIf
		If nPosTurno > 0 .AND. SC6->(FieldPos("C6_TURNO")) > 0 .AND. LJAnalisaLeg(47)[1]
			Aadd(aLinhaPed,{ "C6_TURNO",	aSL2[nI][nPosTurno][2]		,NIL })
		EndIf
		
		If lCFolLocR5 .AND. cPaisLoc == "CHI"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Chile - Guia de Despacho - F2CHI     ³
			//³Quando o produto pertence a um pedido de venda e    ³
			//³sera incluido futuramente em uma Guia de Despacho,  ³
			//³atualizar o campo C6_GERANF='N' para que nao esteja ³
			//³disponivel para geracao de Factura atraves          ³
			//³da rotina MATA468N (SIGAFAT).					   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			Aadd(aLinhaPed,{ "C6_GERANF", "N"		,NIL })
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz o cancelamento da reserva, pois os produtos     ³
		//³serao reservados pela liberacao do Pedido de Vendas.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aReserva := {{	aSL2[nI][nPosReserv][2],;		// Numero da Reserva
						aSL1[nPosLoj][2] ,;				// Codigo da Loja
						aSL2[nI][nPosProd][2],;		// Codigo do Produto
						aSL2[nI][nPosLocal][2],;		// Local (Armazem)
						cFilEnt ,;						// Filial da Reserva
						StrZero(nI, nTamC6It)}}

		aRetRes		:= Lj7CancRes(aReserva, lJob)
		lRet		:= aRetRes[1][2]					// O tamanho do Array de retorno e' fixo
		
		If !lRet
			If !lJob		
				Aviso(STR0031, STR0103, {STR0005}, 2)	// "Atenção"###"Não foi possível efetuar o estorno da Reserva. O Pedido de Venda não será gerado."###"Ok"
				Exit
			Else
				Conout(STR0103)							// "Não foi possível efetuar o estorno da Reserva. O Pedido de Venda não será gerado."
				Exit				
			EndIf	
		EndIf

		Aadd(aItensPed, aLinhaPed)
		aLinhaPed := {}
	Next nI
EndIf
		
If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada que podera ser utilizado, para incluir outros³
	//³campos na gravacao do Pedido de Venda.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLJ7046                                           
		aRet := ExecBlock("LJ7046", .F., .F., {cFilBkp , aSL1 , aSL2 })
		If ValType(aRet[1]) == "A" .And. Len(aRet[1]) > 0 
			aCab7046	:= aClone(aRet[1])
			For nI := 1 to Len(aCab7046)
				Aadd(aCabPed, aCab7046[nI])
			Next nI
		EndIf
		If ValType(aRet[2]) == "A" .And. Len(aRet[2]) > 0
			aItens7046	:= aClone(aRet[2])
			For nI := 1 to Len(aItens7046)
				For nCpo := 1 to Len(aItens7046[nI])
					Aadd(aItensPed[nI], aItens7046[nI][nCpo])
				Next nCpo
			Next nI
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Foi substituido a execução da EXECAUTO pela gravação manual do Pedido de Venda.               ³
	//³O Motivo foi performance, pois em pedidos com mais de 50 Ítem a demora na execução da Execauto³
	//³inviabiliza o processo, pois fica muito lento.                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	DbSelectArea("SC5")
	DbSetOrder(1)	//Filial + Pedido	
	cNumSC5 := GetSxeNum("SC5","C5_NUM")
						
	cMay := "SC5"+ALLTRIM(xFilial("SC5"))+cNumSC5
	While !Eof() .AND. (DbSeek(xFilial("SC5")+cNumSC5) .OR. !MayIUseCode(cMay))
		cNumSC5 := Soma1(cNumSC5,Len(cNumSC5))
		cMay 	:= "SC5"+ALLTRIM(xFilial("SC5"))+cNumSC5
	End
	If __lSX8
		ConfirmSX8()
	Endif	
		
	If Len(aCabPed) > 0              
		RecLock("SC5",.T.)
		
		SC5->C5_NUM		:=	cNumSC5
		For nI := 1 to len(aCabPed)
	 		SC5->&(aCabPed[nI][1])	:= aCabPed[nI][2]
	   	Next nI                                                   
	Endif   	
	FkCommit() // Commit para integridade referencial do SC5
		
	If Len(aItensPed) > 0              		
		For nI := 1 to len(aItensPed)                         
			RecLock("SC6",.T.)        
			SC6->C6_NUM		:=	cNumSC5
			For nY := 1 to len(aItensPed[nI])                         		
	 			SC6->&(aItensPed[nI][nY][1])	:= aItensPed[nI][nY][2]
	 		Next nY
	 		SC6->(MsUnlock())		
		   	FkCommit() // Commit para integridade referencial do SC6  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando a função e executa direto pelo Lj7Pedido ele não tem o foco no sc6, precisando passar  ³
			//³o reclock antes de executar a função MaAvalSC6                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   	If lAlterOrc			
				RecLock("SC6",.F.)
				MaAvalSC6("SC6",1,"SC5",lLiber,lTransf,@lLiberOk,@lResidOk,@lFaturOk,,,,,,lTLVReg)	                             			
	 			SC6->(MsUnlock())
   	        Else
				MaAvalSC6("SC6",1,"SC5",lLiber,lTransf,@lLiberOk,@lResidOk,@lFaturOk,,,,,,lTLVReg)	                             			   	        
			EndIf				
	   	Next i                      
	Endif   
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Parametros³ExpC1: Alias da tabela dos itens do Pedido de Venda         ³
	³          ³ExpN2: Codigo do Evento                                     ³
	³          ³       [1] Implantacao do Pedido de Venda                   ³
	³          ³       [2] Estorno  do Pedido de Venda                      ³
	³          ³       [3] Liberacao do Pedido de Venda                     ³
	³          ³       [4] Estorno da Liberacao do Pedido de Venda          ³
	³          ³       [5] Preparacao da Nota Fiscal de Saida               ³
	³          ³       [6] Estorno da Nota Fiscal de Saida                  ³
	³          ³ExpC3: Alias do SC5                                         ³
	³          ³ExpL4: Liberacao Parcial                                    ³
	³          ³ExpL5: Transfere Locais                                     ³
	³          ³ExpL6: Verifica se todos os itens foram liberados           ³
	³          ³ExpL7: Verifica os residuos do pedido de venda              ³
	³          ³ExpL8: Verifica se todos os itens foram faturados           ³
	³          ³ExpL9: Atualiza somente os acumulados                       ³
	³          ³ExpNA: Valor a ser adicionado ao limite de credito          ³
	³          ³ExpCB: Alias do SD2 ( Uso Interno para otimizacao )         ³
	³          ³ExpLC: Indica se esta o SC6 esta sendo baixado por un REMITO³
	ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	
	MaAvalSC5("SC5",1,lLiber,lTransf,@lLiberOk,@lResidOk,@lFaturOk)
	SC5->(MsUnlock())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³VerIfica se houveram erros durante a geracao do Pedido.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMsErroAuto
		lRet := !lMsErroAuto
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua a gravacao do Numero do ³
		//³Pedido no Orcamento Filho.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cPedido := SC5->C5_NUM  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta as datas da geracao do pedido com a funcao Date(), isso 	   ³
		//³ porque a variavel dDatabase guarda a data em que foi iniciado o JOB³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lJob
			DbSelectArea("SC6")
			DbSetOrder(1)
			If DbSeek(xFilial("SC6")+cPedido)    // Filial + Numero do Pedido
				While ( !Eof() .AND. xFilial("SC6")+cPedido == SC6->C6_FILIAL + SC6->C6_NUM )
					RecLock("SC6",.F.)
					REPLACE C6_SUGENTR WITH Date()     
					MsUnlock()			
				
					DbSelectArea("SC9")			// Ajusta tambem a tabela de liberacao
					DbSetOrder(1)				// Filial + Numero do Pedido + Item
					If DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)
						While ( !Eof() .AND. SC9->C9_FILIAL == xFilial("SC9") .AND.;
											 SC9->C9_PEDIDO == SC6->C6_NUM 	  .AND.;
								  			 SC9->C9_ITEM   == SC6->C6_ITEM )
							RecLock("SC9",.F.)
							REPLACE C9_DATALIB WITH Date()
							MsUnlock()				 
						
							SC9->(DbSkip())
						End
					EndIf	
					
					SC6->(DbSkip())
				End
			EndIf
		EndIf	
		
		DbSelectArea("SL1")
		DbSetOrder(1)	//Filial + Numero
		If DbSeek(xFilial("SL1") + cOrcFilho)
			Aadd(aSL1Tmp, { "L1_PEDRES", cPedido } )
			Lj7GeraSL( "SL1", aSL1Tmp )
			
			DbSelectArea("SL2")
			DbSetOrder(1)	//Filial + Numero + Item
			For nI := 1 to Len(aSL2)
				aSL2Tmp := {}
				nPosItem	:= Ascan(aSL2[nI], {|x| AllTrim(x[1]) == "L2_ITEM"	})
				If DbSeek(xFilial("SL2") + cOrcFilho + aSL2[nI][nPosItem][2])
					Aadd(aSL2Tmp, { "L2_PEDRES", cPedido })
					Aadd(aSL2Tmp, { "L2_FILRES", cFilAnt })
					Lj7GeraSL( "SL2", aSL2Tmp )
				EndIf
			Next nI
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Filial de Origem.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAnt := cFilBkp

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorno da Funcao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := { lRet, cOrcFilho }

Return aRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJ7aAuxPgtos ºAutor  ³Vendas Clientes     º Data ³  14/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Preenchimento do array aAuxaPgtos que sera' utilizado quando  º±±
±±º          ³ a funcao LJ7Pedido() for acionada atraves do JOB de integracaoº±±
±±º          ³ ERP                                                        	 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LJGRVBATCH              		                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ7aAuxPgtos(aAuxaPgtos)
Local nLinha 	:= 0		//	Numero de parcelas
Local aAuxiliar := {}		//	Array auxiliar que armazena informacoes de pagamento

aAuxaPgtos := {}

DbSelectArea("SL4")
DbSetOrder(1)
DbSeek( xFilial("SL4") + SL1->L1_NUM)
While SL4->(!Eof()) .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial("SL4") + SL1->L1_NUM 
	nLinha++
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dinheiro						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If IsMoney(SL4->L4_FORMA)
		aAdd( aAuxaPgtos, {	SL4->L4_DATA							,;	//01 Data do orcamento
							SL4->L4_VALOR							,;	//02 Valor
							SL4->L4_FORMA							,;	//03 Forma de pagamento
							{}										,;	//04 Array de parcelas
							NIL										,;	//05 Data base
							IIf(cPaisLoc<>"BRA",SL4->L4_MOEDA,NIL)	,;	//06 Moeda 
			               	IIf(cPaisLoc<>"BRA",SL4->L4_DATA,NIL)	,;	//07 Data 
			               	If(If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.),SL4->L4_FORMAID,Space(01))} )	//08 FormID 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cheque						  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf AllTrim(SL4->L4_FORMA) == AllTrim(MVCHEQUE)
		aAdd( aAuxaPgtos, {	SL4->L4_DATA							,;	//01 Data do orcamento
							SL4->L4_VALOR							,;	//02 Valor
							SL4->L4_FORMA							,;	//03 Forma de pagamento
							{}										,;	//04 Array de parcelas
							NIL										,;	//05 Data base
							IIf(cPaisLoc<>"BRA",SL4->L4_MOEDA,NIL)	,;	//06 Moeda 
			               	IIf(cPaisLoc<>"BRA",SL4->L4_DATA,NIL)	,;	//07 Data 
			               	If(If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.),SL4->L4_FORMAID,Space(01))} )	//08 FormID 

		aAuxiliar := Array(14)
		aAuxiliar[1]  := SL4->L4_VALOR
		aAuxiliar[2]  := SL4->L4_DATA
		aAuxiliar[3]  := "01"
		aAuxiliar[4]  := SL4->L4_ADMINIS
		aAuxiliar[5]  := SL4->L4_AGENCIA
		aAuxiliar[6]  := SL4->L4_CONTA
		aAuxiliar[7]  := SL4->L4_NUMCART
		aAuxiliar[8]  := SL4->L4_COMP
		aAuxiliar[9]  := SL4->L4_RG
		aAuxiliar[10] := SL4->L4_TELEFON
		aAuxiliar[11] := .T.
		aAuxiliar[12] := .F.
		aAuxiliar[13] := SuperGetMV("MV_SIMB1")
		aAuxiliar[14] := ""                                         

		aAuxaPgtos[nLinha][4] := aClone(aAuxiliar)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cartao de credito/debito/outros	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		aAdd( aAuxaPgtos, {	SL4->L4_DATA							,;	//01 Data do orcamento
							SL4->L4_VALOR							,;	//02 Valor
							SL4->L4_FORMA							,;	//03 Forma de pagamento
							{}										,;	//04 Array de parcelas
							NIL										,;	//05 Data base
							IIf(cPaisLoc<>"BRA",SL4->L4_MOEDA,NIL)	,;	//06 Moeda 
			               	IIf(cPaisLoc<>"BRA",SL4->L4_DATA,NIL)	,;	//07 Data 
			               	If(If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.),SL4->L4_FORMAID,Space(01))} )	//08 FormID 

		aAuxiliar := Array(7)
		aAuxiliar[1]  := SL4->L4_VALOR
		aAuxiliar[2]  := SL4->L4_DATA
		aAuxiliar[3]  := "01"
		aAuxiliar[4]  := ""
		aAuxiliar[5]  := SL4->L4_ADMINIS
		aAuxiliar[6]  := .T.
		aAuxiliar[7]  := ""

		aAuxaPgtos[nLinha][4] := aClone(aAuxiliar)
		
	EndIf
	SL4->(DbSkip())
End

If Len(aAuxaPgtos) == 0
	AAdd( aAuxaPgtos, { Ctod("  /  /  "), 0 , "" , "", "", "", "", "", "", .F., 1, Space(04), 0 })		
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA701   ºAutor  ³Vendas Clientes     º Data ³  29/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que retorna o Valor do Subtotal para controle do sub-º±±
±±º          ³total quando ocorre erro ou cancela a operacao TEF 		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7GetSubTot()
Local nRet  := nValSubTot

Return (nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LOJA701   ºAutor  ³Vendas Clientes     º Data ³  29/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que altera o Valor do Subtotal para controle do sub- º±±
±±º          ³total quando ocorre erro ou cancela a operacao TEF 		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7SetSubTot(nValor)

nValSubTot  := nValor

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Lj7SetLog   ³ Autor³ Vendas Clientes       ³ Data³04/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Diretorio do arquivo do Log_Tef                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function Lj7GetLog()
Local cLogTef 	:= ""        	// Retorna o patch do arquivo log
Local lAutoExC	:= IsBlind()	// Verifica se a rotina sera executada via execauto ou nao

If !lAutoExC     
	If cGetCliDir == NIL
		cGetCliDir := GetClientDir()
	EndIf 
	If cProfStr1 == NIL
	    cProfStr1 := GetPvProfString("Logs TEF","Habilita","01",cGetCliDir + "SIGALOJA.INI")
	EndIF  
	If File(cGetCliDir + "SIGALOJA.INI") .AND. cProfStr1 == "01"
		cLogTef := "\AUTOCOM\TEF"+cEmpAnt+cFilAnt+"\"
	Else                         
		cLogTef := ""
	EndIf	  
Endif

Return(cLogTef) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7LimpTefºAutor  ³Vendas Clientes     º Data ³  09/30/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que apaga os registros referente a TEF das tabelas   º±±
±±º          ³SL1 e SL4 caso tenha erro na transacao.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7LimpTef()

Local aSl1 := {}	//Array com campos "" para gravacao no arquivo SL1
Local aSl4 := {}	//Array com campos "" para gravacao no arquivo SL4

AADD(aSl1, {"L1_VENDTEF", ""})
AADD(aSl1, {"L1_DATATEF", ""})
AADD(aSl1, {"L1_HORATEF", ""})
AADD(aSl1, {"L1_DOCTEF", ""})
AADD(aSl1, {"L1_AUTORIZ", ""})
AADD(aSl1, {"L1_NSUTEF", ""})
Lj7GeraSL( "SL1", aSL1, .F., .F. )	//Grava Arquivo SL1

AADD(aSl4, {"L4_VENDTEF", ""})
AADD(aSl4, {"L4_DATATEF", ""})
AADD(aSl4, {"L4_HORATEF", ""})
AADD(aSl4, {"L4_DOCTEF", ""})
AADD(aSl4, {"L4_AUTORIZ", ""})
AADD(aSl4, {"L4_NSUTEF", ""})
AADD(aSl4, {"L4_PARCTEF", ""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava Arquivo SL4.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea( "SL4" )
DbSetOrder( 1 )
DbSeek( xFilial( "SL4" ) + SL1->L1_NUM )
While !EOF() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial( "SL4" ) + SL1->L1_NUM
	Lj7GeraSL( "SL4", aSL4, .F. )
	DbSkip()
End

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7PegCupArgºAutor  ³Vendas Clientes     º Data ³  13/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega o numero do cupom ou fatura da impressora			    º±±
±±º			 ³(Localizaçoes Argentina)    								    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cRetorno - space com tamanho que o numero do cupom tem que terº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³nRet - controle da funcao										º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigaloja                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7PegCupArg(nHdlECF, cRetorno)   

Local cSerie   := ""   //serie dependendo do cliente  
Local nRet     := 1    //retorno da funcao IFPegCupom

cSerie := Lj7SerArg()  

nRet := IFPegCupom( nHdlECF, @cRetorno, "D|"+AllTrim(cSerie))

Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7ImpNf    ºAutor  ³Vendas Clientes     º Data ³  23/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se pode emitir nota fiscal             			    º±±
±±º			 ³(Localizaçoes Argentina)    								    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigaloja                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7ImpNf(lImpNfArg)
Local lRet			:= .F.
Local lLibEmiteNF	:= .F.
Local lPvAutNf		:= .F.
Local lEmisNF		:= .F.

If SLG->(FieldPos("LG_PVAUTNF")) > 0
	lPvAutNf := LjGetStation("LG_PVAUTNF")
EndIf

If lPvAutNf
	lEmisNF	:= LjEmiteNF(SM0->M0_CGC,@lLibEmiteNF) 
EndIf

If cPaisLoc == "ARG" .AND. !lFiscal .AND. lEmisNF .AND. lPvAutNf
	lRet := .T.
EndIf

lImpNfArg  := lRet

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7CriaEntrMontºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Planeja a entrega e montagem dos produtos informado.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aItens: Array de tamanho n, sendo:                           º±±
±±º          ³          aItens[n]: O número do item na venda.               º±±
±±º          ³ cNumPai: Número do orçamento pai da venda.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a OS foi criada ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj7CriaEntrMont( aItens, cNumPai )
	Local cOcorMontagem	:= GetNewPar( "MV_TECOCOM", "" )
	Local cOcorEntrega	:= GetNewPar( "MV_TECOCOA", "" )
	Local cCondPag		:= SuperGetMV( "MV_CONDPAD",, "" ) 	
	Local lLJ7056		:= ExistBlock("LJ7056")							// Ponto de entrada executado logo após a criação da ordem de serviço. Inicialmente criado para que o cliente possa agendar ou controlar o agendamento da ordem de serviço logo após a criação da mesma
	Local lLJ7059		:= ExistBlock("LJ7059")							// Se existe o PE LJ7059. Esse ponto de entrada tem como objetivo permitir que o cliente crie número de série para cada produto informado, possibilitando assim a criação da OS.	
	Local lRetorno		:= .T.
	Local cNumOs		:= ""
	Local aOSInfo		:= {}
	Local cErro			:= ""
	Local nRegs       	:= 1
	Local lMultiplos  	:= .F.
	Local nI          	:= 0 
	Local nCount		:= 0
	Local aNrsSerie		:= {} 
	
	// Se não estiver configurado os parâmetros com as informações dos serviços, cancela a criação da OS
	If cOcorMontagem == "" .AND. cOcorEntrega == ""
		lRetorno := .F.		
	EndIf
	
	// Se não estiver configurado a condição de pagamento padrão, cancela a criação da OS
	If Empty(cCondPag) 
		lRetorno := .F.
	EndIf
	
	If lRetorno
		For nCount := 1 To Len( aItens )
			nRegs		:= 1
			lMultiplos	:= .F. 
			aNrsSerie	:= {}
			If SL2->( DbSeek( xFilial("SL2") + cNumPai + aItens[nCount] ) )				
				// Se o número de série não estiver preenchido e existir o PE LJ7059 pega os números de série vindos do PE. Verifique que nesse caso é possível haver vários números de série para cada produto, isso é possível, pois o PE possibilita informa um número de série para cada quantidade informada.
				If Empty( SL2->L2_NSERIE ) .AND. lLJ7059
					aNrsSerie := ExecBlock( "LJ7059", .F., .F. )     					
					If ValType(aNrsSerie) != "A" .AND. Len(aNrsSerie) <= 0
						Loop
					Else
						lMultiplos  := .T.
						nRegs       := Len(aNrsSerie)
					EndIf
				EndIf
				
				// Cria a base instalada para o produto, ou para cada número de série informado no PE
				Lj7BaseInstalada( aNrsSerie )
				
				// Para cada produto ou para cada número de série informado no PE, adiciona o item da OS que deverá ser criado.
				For nI := 1 to nRegs
					// Se tiver data de entrega, cria um item para entrega
					If SL2->L2_FDTENTR != CToD("//") .AND. !Empty(cOcorEntrega)
							aAdd( aOSInfo, { SL2->L2_PRODUTO, If(lMultiplos, aNrsSerie[nI], SL2->L2_NSERIE), cOcorEntrega, SL2->L2_CODCONT } )
					EndIf
					
					// Se tiver data de montagem, cria um item para montagem
						If SL2->L2_FDTMONT != CToD("//") .AND. !Empty(cOcorMontagem)
							aAdd( aOSInfo, { SL2->L2_PRODUTO, If(lMultiplos, aNrsSerie[nI], SL2->L2_NSERIE), cOcorMontagem, SL2->L2_CODCONT } )
					EndIf       		
				Next
			EndIf
		Next
		
		If Len( aItens ) > 0 .AND. Len( aOSInfo ) > 0
			If !LjCriaOS( cNumOS, SL1->L1_CLIENTE, SL1->L1_LOJA, cCondPag, SL1->L1_NUM, aOSInfo, cErro )
				lRetorno := .F.
			Else
				If lLJ7056
					ExecBlock( "LJ7056", .F., .F., { cNumOS } )
				EndIf
			EndIf		
		EndIf
	EndIf		
Return lRetorno                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7BaseInstºAutor  ³Vendas Clientes     º Data ³  01/10/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a base instalada para os produtos de entrega.         º±±
±±º          ³ Recebe um array com os nos. de serie para geracao de mul-  º±±
±±º          ³ tiplos registros de base instalada.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7BaseInstalada( aNrsSerie )
Local lMultiplo := .F.   // Gera base instalada para cada produto vendido, com base no array recebido
Local aCab040   := {}    // Cabecalho do AA3
Local aItens040 := {}    // Itens AA4
Local nRegs     := 1     // No. de registros de base instalada que serao gerados
Local lRet      := .T.   
Local nI

Private lMSErroAuto	:= .F.	//VerIfica se ocorreu algum erro durante a Geracao da base

// Se recebeu o array na chamada da funcao
If ValType(aNrsSerie) == "A" .AND. Len(aNrsSerie) > 0                          
   lMultiplo := .T.
   nRegs     := Len(aNrsSerie)                                                                            
Endif                                                                                        

For nI := 1 to nRegs        
   cSerie := If(lMultiplo, aNrsSerie[nI], SL2->L2_NSERIE)
   
	Aadd(aCab040, { "AA3_FILIAL"	, xFilial("AA3")	, NIL } )
	Aadd(aCab040, { "AA3_CODCLI"	, SL1->L1_CLIENTE	, NIL } )
	Aadd(aCab040, { "AA3_LOJA"	 	, SL1->L1_LOJA		, NIL } )
	Aadd(aCab040, { "AA3_CODPRO"	, SL2->L2_PRODUTO	, NIL } )
	Aadd(aCab040, { "AA3_NUMSER"	, cSerie				, NIL } )	
	Aadd(aCab040, { "AA3_DTVEN"	, DATE()				, NIL } )     
   
   DbSelectArea('AA3')
   AA3->(DbSetOrder(1))   
   If !AA3->(DbSeek(xFilial('AA3') + SL1->L1_CLIENTE + SL1->L1_LOJA + SL2->L2_PRODUTO + cSerie))
   
      If Type("N") == "N"
         nAnt := n
         n := 1
      EndIf
      
		MSExecAuto( {|w,x,y,z| TECA040(w,x,y,z)}, NIL, aCab040, aItens040, 3)          
      If Type("N") == "N"
         n := nAnt      
      EndIf
  	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³VerIfica se houveram erros durante a geracao da base   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMsErroAuto
			lRet := !lMsErroAuto
		Endif                
   Endif
                                                            
   aCab040 := {}
Next

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7AtuInteºAutor  ³Vendas Clientes     º Data ³  25/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Leva os dados da venda para integracao (Processo OffLine)  º±±
±±º          ³ L1,L2,L4,F2,D2,E1,E5,EF e C0								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7AtuInte(oDadosOff, cNumOrc, cFilProc, lProcOff)
	
Local oProcessOff 	:= Nil									//Objeto do tipo LJCProcessoOffLine
Local cChave 		:= ""									//Chave da tabela
Local aAreaAtual	:= ""   								//Array que ira guardar os dados do alias atual
Local aArea         := ""									//Array que ira guardar os dados do alias utilizado
Local cPrefixo		:= ""  									//Valor do prefixo
Local cMvLjPref		:= SuperGetMV("MV_LJPREF")  			//Regra para gravacao do SF2->F2_PREFIXO
Local cNumDoc		:= ""									//Numero do documento do orcamento
Local cSerie		:= ""									//Serie do orcamento
Local lTemPedido	:= .F.									//Indica se o orcamento tem pedido
Local aSB2			:= {}									//Array com as chaves do SB2
Local nCount		:= 0									//Variavel auxiliar contador
Local cAuxChave		:= ""									//Variavel auxiliar utilizada para verificar se é o mesmo produto do SL2
Local lAmbOffLn 	:= SuperGetMv("MV_LJOFFLN", Nil, .F.)	//Identifica se o ambiente esta operando em offline

Default oDadosOff 	:= Nil
Default cNumOrc		:= ""
Default lProcOff	:= .T.
Default cFilProc	:= ""

//Verifica se o ambiente esta operando em offline
If lAmbOffLn

	//Guarda a posicao do arquivo atual
	aAreaAtual := GetArea()
	
	//Instancia o objeto LJCProcessoOffLine se necessario
	If oDadosOff == Nil
		oProcessOff := LJCProcessoOffLine():New("006")
	Else
		oProcessOff := oDadosOff
	EndIf
	
	//Verifica se foi passado numero do orcamento
	If Empty(cNumOrc)
		cNumOrc := M->LQ_NUM
	EndIf
	
	//Verifica se foi passado a filial de processamento
	If Empty(cFilProc)
		cFilProc := xFilial("SL1")
	EndIf
	
	//Insere os dados do processo (registro da tabela) SL1
	DbSelectArea("SL1")
	
	DbSetOrder(1)
	
	If (SL1->(DbSeek(cFilProc + cNumOrc)))
		
		cChave := cFilProc + SL1->L1_NUM
		oProcessOff:Inserir("SL1", cChave, 1, "INSERT")
		
	EndIf

	
	//Insere os dados do processo (registro da tabela) SL2
	aArea := SL2->(GetArea())
	
	DbSelectArea("SL2")
	
	If (SL2->(DbSeek(cFilProc + SL1->L1_NUM)))
		
		While !SL2->(EOF()) .AND. SL2->L2_FILIAL + SL2->L2_NUM == cFilProc + SL1->L1_NUM
			
			cChave := cFilProc + SL2->L2_NUM + SL2->L2_ITEM +SL2->L2_PRODUTO
			oProcessOff:Inserir("SL2", cChave, 1, "INSERT")
			SL2->(DbSkip())
			
		End
		
	EndIf
	
	RestArea(aArea)

	
	//Insere os dados do processo (registro da tabela) SL4
	aArea := SL4->(GetArea())
	
	DbSelectArea("SL4")
	
	If (SL4->(DbSeek(cFilProc + SL1->L1_NUM)))
		
		While !SL4->(EOF()) .AND. SL4->L4_FILIAL + SL4->L4_NUM == cFilProc + SL1->L1_NUM
			
			cChave := cFilProc + SL4->L4_NUM + SL4->L4_ITEM
			oProcessOff:Inserir("SL4", cChave, 4, "INSERT")	 //"2"
			SL4->(DbSkip())
			
		End
		
	EndIf
	
	RestArea(aArea)
	
	//Verifica se eh pedido (Tem reserva)
	If AllTrim(SL1->L1_TIPO) == "P" .AND. Empty(AllTrim(SL1->L1_FILRES)) .AND. Empty(AllTrim(SL1->L1_ORCRES))
		cNumDoc 	:= SL1->L1_DOCPED
		cSerie  	:= SL1->L1_SERPED
		
		If Alltrim(Upper(cMvLjPref)) == "SF2->F2_SERIE"
			cPrefixo	:= If(Empty(SL1->L1_SERIE), SL1->L1_SERPED, SL1->L1_SERIE)
		Else
			cPrefixo	:= &(cMvLjPref)
		Endif
		
	Else
		cNumDoc 	:= SL1->L1_DOC
		cSerie  	:= SL1->L1_SERIE
		cPrefixo	:= &(cMvLjPref)
	EndIf
	
	//Insere os dados do processo (registro da tabela) SF2
	DbSelectArea("SF2")
	
	cChave := cFilProc + cNumDoc + cSerie + SL1->L1_CLIENTE + SL1->L1_LOJA
	oProcessOff:Inserir("SF2", cChave, 1, "INSERT")

	//Insere os dados do processo (registro da tabela) SD
	aArea := SL2->(GetArea())
	
	DbSelectArea("SL2")
	
	If (SL2->(DbSeek(cFilProc + SL1->L1_NUM)))
		
		While !SL2->(EOF()) .AND. SL2->L2_FILIAL + SL2->L2_NUM == cFilProc + SL1->L1_NUM
			
			cChave := cFilProc + cNumDoc + cSerie + SL1->L1_CLIENTE + SL1->L1_LOJA + SL2->L2_PRODUTO + SL2->L2_ITEM
			
			If (SD2->(DbSeek(cChave)))
				
				If cAuxChave != cFilProc + SL2->L2_PRODUTO + SL2->L2_LOCAL
					cAuxChave := cFilProc + SL2->L2_PRODUTO + SL2->L2_LOCAL
					AADD(aSB2, cAuxChave)
				EndIf
				
				oProcessOff:Inserir("SD2", cChave, 3, "INSERT")
				
			EndIf
			
			SL2->(DbSkip())
			
		End
		
	EndIf
	
	RestArea(aArea)
	
	//Insere os dados do processo (registro da tabela) SB2
	aArea := SB2->(GetArea())
	
	DbSelectArea("SB2")
	
	For nCount := 1 To Len(aSB2)
		If (SB2->(DbSeek(aSB2[nCount])))
			oProcessOff:Inserir("SB2", aSB2[nCount], 1, "UPDATE")
		EndIf
	Next
	
	RestArea(aArea)
	
	//Insere os dados do processo (registro da tabela) SE1, SE5 e SEF
	aArea := SE1->(GetArea())
	
	DbSelectArea("SE1")
	
	DbSetOrder(1)
	
	//E1_FILIAL + E1_PREFIXO + E1_NUM
	If DbSeek(cFilProc + cPrefixo + cNumDoc)
		
		While !SE1->(EOF()) .AND. SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM  == cFilProc + cPrefixo + cNumDoc//SL1->L1_DOC
			
			cChave := cFilProc + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
			oProcessOff:Inserir("SE1", cChave, 1, "INSERT")
			
			If AllTrim(SE1->E1_TIPO) = "R$"
				
				cChave := cFilProc + SE1->E1_NATUREZ + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + DTOS(dDatabase)
				oProcessOff:Inserir("SE5", cChave, 4, "INSERT")
				
			ElseIf AllTrim(SE1->E1_TIPO) = "CH"
				
				cChave := cFilProc + SE1->E1_BCOCHQ + SE1->E1_AGECHQ + SE1->E1_CTACHQ + SE1->E1_NUMCART
				oProcessOff:Inserir("SEF", cChave, 1, "INSERT")
				
			EndIf
			
			SE1->(DbSkip())
			
		End
		
	EndIf
	
	RestArea(aArea)
	
	If lTemPedido
		
		aArea := SL1->(GetArea())
		
		DbSelectArea("SL1")
		
		DbOrderNickName("FILORCRES") //L1_FILRES + L1_ORCRES
		
		If (SL1->(DbSeek(cFilProc + cNumOrc)))
			
			While !SL1->(EOF()) .AND. SL1->L1_FILRES + SL1->L1_ORCRES == cFilProc + cNumOrc
				//Chama o metodo por recursividade
				Lj7AtuInte(oProcessOff, SL1->L1_NUM, SL1->L1_FILIAL, .F.)
				//Vai para o proximo registro
				SL1->(DbSkip())
			End
		EndIf
		
		RestArea(aArea)
		
	EndIf 	
	
	//Verifica se eh para processar
	If lProcOff
		//Processa os dados
		oProcessOff:Processar()
	EndIf
	
	//Restaura a area atual
	RestArea(aAreaAtual)
EndIf


Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7StarJobºAutor  ³Vendas Clientes     º Data ³  25/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                          				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function Lj7StarJob()
    
	IpcGo('FRONTVENDA')

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7CaUlCup   ºAutor  ³Vendas Clientes     º Data ³  25/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                               º±±
±±º          ³                                          				     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7CaUlCup()

Local nRet    		:= 0
Local cRet			:= ""
Local nX			:= 0
Local nTamDoc       := TamSX3("L1_DOC")[1]
Local cNumCup		:= Space(nTamDoc)
Local cPDV  		:= Space(TamSX3("L1_PDV")[1])
Local aSL1
Local cLiMsg
Local cSupervisor	:= Space(15)
Local aReserva		:= {}
Local AVALEPRE		:= {}
Local lAutoExC		:= IsBlind()						// Verifica se a rotina sera executada via execauto ou nao

//Localizacoes
Local lCancCup 		:= .F.
Local lInfCup  		:= .T.
Local nOrdSL1  		:= SL1->(IndexOrd())
Local aRet     		:= {}
Local lRet     		:= .T.   							// .T. - Erro no cancelamento do cupom, .F. - Cancelamento com sucesso
Local lReturn  		:= .F.
Local aDadosCrd		:= {}					 			// Dados do cliente para o web service
                                   
Local lFRTCancelat  := ExistTemplate("FRTCancela")		// verifica se existe o PONTO DE ENTRADA FRTCancela 
Local xRet                                         		// Retorno do PE FRTCANCCF 
Local lFrtCancCF    := ExistBlock("FRTCANCCF")     		// Verifica se existe o ponto de entrada FRTCancCF 
Local lTouch		:= If( LJGetStation("TIPTELA") == "2", .T., .F. )
Local oObj  
Local cUsrSessionID := ""
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 		:= SuperGetMv("MV_LJCFID",,.F.) .AND.;	
						CrdxInt() .AND. lR5 	   		//Indica se a recarga de cartao fidelidade esta ativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cupom está fechado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRet := IFPegCupom( nHdlECF,@cNumCup ) 
cNumCup  := PADR(cNumCup,nTamDoc) // Restaura o tamanho da variavel cNumcup para a comparação com L1_DOC
If nRet <> 0
	HELP(' ',1,'FRT011')	      // "Erro com a Impressora Fiscal. Operação não efetuada.", "Atenção"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	Return(lRet)
Else
	If lFrtCancCF
		xRet := ExecBlock("FRTCANCCF",.F.,.F.,{cNumCup}) 
		If ValType(xRet) == "C"
		   cNumCup  := xRet
		Endif
	Endif			       	
Endif

nRet := IFPegPDV(nHdlECF, @cPDV) 
cPDV := PADR(cPDV, TamSX3("L1_PDV")[1])
If nRet <> 0
	HELP(' ',1,'FRT011')	      // "Erro com a Impressora Fiscal. Operação não efetuada.", "Atenção"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	Return(lRet)
EndIf

DbSelectArea("SL1")
DbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o SL1 na ultima venda          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SL1->(DbSetOrder(8))
SL1->(DbSeek(xFilial("SL1")+cPDV+cNumCup))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cupom da ultima venda não for o mesmo do ECF nao faz o cancelamento     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(cNumCup) <> Alltrim(SL1->L1_DOC)
	// "O último cupom do ECF não corresponde com a última venda. Não será feito o cancelamento do cupom.", "Atenção"
	HELP(' ',1,'FRT035')
	lRet := .F.
Else
	// "Realiza o CANCELAMENTO do Cupom Fiscal nº " ### " ?", "Atenção"
	If Len(aReserva) == 0 
		lRet := MsgYesNo(STR0146 +cNumCup+STR0119, STR0147 ) // "Realiza o CANCELAMENTO do Cupom Fiscal nº " ### " ?", "Atenção"
	Else 
		lRet := MsgYesNo(STR0148, STR0147 ) //"Realiza o CANCELAMENTO do Cupom não Fiscal? ""Atenção"
	EndIf
EndIf

If lRet .AND. LJProFile(8,,,,, .T. )
	aSL1 := {{"L1_SITUA",	"07"}}				// "07" - Solicitado o Cancelamento do Cupom
	FR271BGeraSL("SL1", aSL1)
	     
	If Len(aReserva) == 0
		nRet := IFCancCup(nHdlECF, cSupervisor)
	EndIf
	If nRet == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso exista Integracao com o SIGACRD, cancela o Credito em aberto     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If CrdXInt() 
			If Empty(cUsrSessionID)
				If !lAutoExC		
					LJMsgRun(STR0153,, {|| cUsrSessionID := WSCrdLogin( cUserName, cSenha ) } ) //"Aguarde... Efetuando login no servidor ..."
				Else
					cUsrSessionID := WSCrdLogin( cUserName, cSenha )
				EndIf
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa um webservice para saber qual o status da analise de credito ³
			//³do cliente. Se for diferente de 4 (fila de crediario) pode cancelar  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oObj:=WSCRDSTATUS():New()
			oObj:_URL			:= "http://"+AllTrim(LJGetStation("WSSRV"))+"/CRDSTATUS.apw"
			oObj:cCodCli		:= SL1->L1_CLIENTE
			oObj:cLoja			:= SL1->L1_LOJA
			oObj:cUsrSessionID	:= cUsrSessionID
			
			If oObj:GetStatus()
				If oObj:OWSGETSTATUSRESULT:CSITUACAO <> "4"	// Fila de crediario
		  			aDadosCrd := {}
					aAdd( aDadosCrd, aCrdCliente[2] ) 		// Numero do cartao
					aAdd( aDadosCrd, aCrdCliente[1] )		// CNPJ/CPF 
					
					// Faz o desfazimento da transacao de credito						
					CrdxVenda( "3"   ,aDadosCrd  ,If(Empty(SL1->L1_CONTRA),cContrato,SL1->L1_CONTRA),.T.   ,;
					           NIL   ,NIL )	
				EndIf	
			Else
				Conout(GetWSCError())
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa as variaveis staticas de controle da analise de credito³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Fr271ICrdSet( @cContrato	, @aCrdCliente	,  @aContratos	, @aRecCrd)
           
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega os dados do SL1 antes de deleta-lo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cLiMsg := SL1->L1_NUMORIG+"|"+SL1->L1_DOC+"|"+SL1->L1_PDV  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se foi utilizado VP na venda como forma de pagamento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL4")
		DbSetOrder(1)
		If DbSeek(xFilial("SL4")+SL1->L1_NUM) 
			While !SL4->(Eof()) .AND. (SL4->L4_FILIAL+SL4->L4_NUM == xFilial("SL4")+SL1->L1_NUM)
				If AllTrim(SL4->L4_FORMA) == "VP"	
		   			aAdd(aValePre,{AllTrim(SL4->L4_NUMCART),"2"})
				EndIf
				DbSkip()
			End
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se foi vendido algum VP na venda ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2")
		DbSetOrder(1)
		If DbSeek(xFilial("SL2")+SL1->L1_NUM) 
			While !SL2->(Eof()) .AND. (SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM)
				If SL2->(FieldPos("L2_VALEPRE")) > 0 .AND. !Empty(SL2->L2_VALEPRE)
		   			aAdd(aValePre,{AllTrim(SL2->L2_VALEPRE),"1"})
				EndIf
				DbSkip()
			End
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Cartão Fidelidade³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lLjcFid
			DbSelectArea("SL2")
			DbSetOrder(1)
			If DbSeek(xFilial("SL2")+SL1->L1_NUM) 
				While !SL2->(Eof()) .AND. (SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM)				
					If LaFunhProd(SL2->L2_PRODUTO) .AND.	!Empty(SL2->L2_NUMCFID) .AND. !Empty(SL2->L2_DTSDFID) .AND. (SL2->L2_VLRCFID > 0)				 	
			 	   		//Cancelamento de venda de recarga de cartao fidelidade
			 			If !Ca280Exec("CA280ESLD",SL2->L2_NUMCFID,,,SL1->L1_DOC,SL1->L1_SERIE,SL1->L1_LOJA,"4")
			 				aSL1 := {{"L1_SITUA",	"00"}}				// Retira a solicitação de cancelamento
							FR271BGeraSL("SL1", aSL1)
							MsgStop(STR0155 +cNumCup+ STR0156)//// "O Cupom fiscal nº "+cNumCup+", não pode ser cancelado devido a falha na atualização do saldo do cartão fidelidade."
							Return(lRet) 
			 			EndIf
			 			Exit
			 		EndIf
			 		SL2->(DbSkip())
			 	End
			 EndIf
			 
	 		//Cancelamento de venda com forma de pagamamento FID - Cartao fidelidade
			DbSelectArea("SL4")				 		
			DbSetOrder (1)
			If DbSeek (xFilial("SL4")+SL1->L1_NUM)
				While SL4->(!Eof()) .AND. SL4->L4_NUM == SL1->L1_NUM
					If Alltrim(SL4->L4_FORMA) == "FID"							
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se a venda foi paga com cartao fidelidade, entao o ³
						//³movimento de saida sera estornado da tabela MBN    ³
						//³e o valor devolvido ao respectivo saldo.           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !(Ca280Exec("CA280ESLD",SL4->L4_NUMCFID,,,SL1->L1_DOC,SL1->L1_SERIE,SL1->L1_LOJA,"3"))
							aSL1 := {{"L1_SITUA",	"00"}}				// Retira a solicitação de cancelamento
							FR271BGeraSL("SL1", aSL1)
							MsgStop(STR0155 +cNumCup+ STR0156)//// "O Cupom fiscal nº "+cNumCup+", não pode ser cancelado devido a falha na atualização do saldo do cartão fidelidade."
							Return(lRet)                                                     
						Endif						
	 					Exit
	 				EndIf 
	 				SL4->(DbSkip())							
				End						
			EndIf
									
		EndIf				
	
		FR271BCancela()
	
		lFechaCup := .T.		

		If Len(aValePre) > 0
			LjEstVP(aValePre)
		EndIf	
			
		If SL1->L1_CREDITO > 0
			If Empty(SL1->L1_DOC)
				cParmDoc := SL1->L1_DOCPED
			Else 
				cParmDoc := SL1->L1_DOC
			Endif
			
			If Empty(SL1->L1_SERIE)
				cParmSer := SL1->L1_SERPED
			Else 
				cParmSer := SL1->L1_SERIE
			Endif
                        
                        Frt060ExNCC(SL1->L1_FILIAL,cParmDoc	,cParmSer		,SL1->L1_CLIENTE,;
                        			SL1->L1_LOJA  , .F.		, SL1->L1_NUM	,SL1->L1_OPERADO,;
                        			SL1->L1_EMISNF,SL1->L1_CREDITO)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|Reinicializa as variaveis estaticas p/ rotina de recebimento de NCC	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Frt060End()
	
		//³ Reinicializa as variáveis de Templates                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		uCliTPL := Nil     
		uProdTPL:= Nil
            cCodConv:= "" 		
            cLojConv:= ""
		cNumCartConv := ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Define cliente com o padrao do parametro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTamSXG  := TamSXG("001")[1]	// Grupo de Cliente
		cCliente := Left(PadR(SuperGetMV("MV_CLIPAD"), nTamSXG),nTamSXG)
		nTamSXG  := TamSXG("002")[1]	// Grupo de Loja
		cLojaCli := Left(PadR(SuperGetMV("MV_LOJAPAD"),nTamSXG),nTamSXG)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe a imagem FRTWIN , caso nao possua apresenta a LOJAWIN³


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera o SLI Independente de Ter Sido Cancelado ou Nao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	   	FR271BGerSLI("    ", "CAN", cLiMsg, "NOVO")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ P.E. Apos o Cancelamento        ³
		//³ Tipo      : 1 - Item            ³
		//³             2 - Cupom           ³
		//³ Supervisor: Senha que autorizou ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFRTCancelat
			uProdTPL := ExecTemplate("FRTCancela",.F.,.F.,{2,cSupervisor,,uProdTPL})
		EndIf
		If ExistBlock("FRTCancela")
			ExecBlock("FRTCancela",.F.,.F.,{2,cSupervisor,NIL,uProdTPL})
		EndIf

	Else
		aSL1 := {{"L1_SITUA",	"00"}}				// Retira a solicitação de cancelamento
		FR271BGeraSL("SL1", aSL1)
		// "O Cupom fiscal nº "+cNumCup+", não pode ser cancelado."
		MsgStop(STR0149+cNumCup+STR0150)
		Return(lRet)
	Endif
EndIf
SL1->(DbSetOrder(nOrdSL1))

//PAF-ECF: Gera MDZ do cancelamento, responsavel por gerar o "R06" do Movimento por Ecf
If FindFunction("LjxGrvMdz") 
	LjxGrvMdz("NC")
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7BxNccWS   ºAutor  ³Vendas Clientes     º Data ³  04/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chama a baixa da NCC via WebService                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7BxNccWS(cL1Doc, cL1Serie, cParcela, aRecnoSE1, aVlrReceb)
Local nTamE1_PARCELA

Local cMvLjPref
Local cOperado := xNumCaixa()                         
Local lParc    := ""

DEFAULT cL1Doc   := If(Empty(SL1->L1_DOCPED),SL1->L1_DOC,SL1->L1_DOCPED)
DEFAULT cL1Serie := If(Empty(SL1->L1_SERPED),SL1->L1_SERIE,SL1->L1_SERPED)
DEFAULT cParcela := ""  
DEFAULT aRecnoSE1:= {} 
DEFAULT aVlrReceb:= {}


nTamE1_PARCELA	:= TamSX3("E1_PARCELA")[01]								// Tamanho do campo E1_PARCELA
cMvLjPref		:= SuperGetMV("MV_LJPREF")								// Regra para gravacao do SF2->F2_PREFIXO                 
lParc 			:=  cParcela											// Campo E1_PARCELA

cParcela := PadR(SuperGetMV("MV_1DUP"), nTamE1_PARCELA) 

While SE1->(DbSeek(xFilial("SE1") + cL1Serie + cL1Doc + cParcela + "NCC"))
	cParcela := CHR(ASC(cParcela)+1)
End        

While CHR(ASC(cParcela)) < CHR(ASC(lParc))
	cParcela := CHR(ASC(cParcela)+1)
End

Frt060Alt("NCC_USADA" ,nNccUsada )
Frt060Alt("NCC_GERADA",nNccGerada)                                           
Frt060BxNCC(cL1Doc, cL1Serie, cOperado, SE1->E1_EMISSAO, ; 
   			SA1->A1_COD,SA1->A1_LOJA,nNccUsada,nNccGerada,nNccGerada,,,cParcela,aRecnoSE1,aVlrReceb)
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjNitCli  ºAutor  ³Microsiga           º Data ³  14/01/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Interface para confirmacao do cliente a ser gravado nos ar- º±±
±±º          ³quivos fiscais (Especifico Bolivia)                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Nome do cliente utilizado na venda (opcional)       º±±
±±º          ³ExpC2 - NIT do cliente utilizado na venda (opcional)        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701C                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjNitCli(cGetNome,cGetNit,lNfManual)

Local aArea		:= GetArea()
Local cPictNit	:= PesqPict("SA1","A1_CGC")
Local lRet		:= .F.
Local lInfNFMan	:= SF2->(FieldPos("F2_MANUAL")) > 0
Local bValid	:= Nil
Local oCkhBx	:= Nil
Local oGetNit	:= Nil
Local oGetNome	:= Nil
Local oDlg		:= Nil

//Dimensiona corretamente os campos
If Len(cGetNome) == 0                        
	cGetNome:= Space(TamSX3("A1_NOME")[1])
EndIf
If Len(cGetNit) == 0
	cGetNit	:= Space(TamSX3("A1_CGC")[1])
EndIf

//Validacao da tela
bValid := {||If(!Empty(cGetNome).AND.!Empty(cGetNit),.T.,(MsgStop(STR0133),.F.))} //"Informe corretamente o nome e o NIT"
                   
//Interface
DEFINE MSDIALOG oDlg TITLE STR0134 FROM 178,181 TO 311,520 PIXEL //"Identificação do cliente"

	@ 002,003 TO 052,166 LABEL STR0135 PIXEL OF oDlg //"Dados do cliente para efeitos fiscais"

	@ 013,008 Say STR0136	Size 018,008 COLOR CLR_BLACK PIXEL OF oDlg	//"Nome:"
	@ 012,034 MsGet oGetNome Var cGetNome Size 126,009 PIXEL OF oDlg

	@ 027,008 Say STR0137 	Size 018,008 COLOR CLR_BLACK PIXEL OF oDlg	//"NIT:"
	@ 026,034 MsGet oGetNit Var cGetNit Size 126,009 COLOR CLR_BLACK Picture cPictNit PIXEL OF oDlg
	
	If lInfNFMan
		@ 040,008 CheckBox oCkhBx Var lNfManual Prompt STR0138 Size 065,008 PIXEL OF oDlg //"Nota Fiscal manual"
	EndIf

	DEFINE SBUTTON FROM 054,108 TYPE 1 ENABLE OF oDlg Action (If(Eval(bValid),(lRet := .T.,oDlg:End()),.F.))
	DEFINE SBUTTON FROM 054,138 TYPE 2 ENABLE OF oDlg Action (oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED 

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7AjustStºAutor  ³Microsiga           º Data ³  16/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta a string que vai gravar o tipo de tributacao do item º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Situacao tributaria do item                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA701C                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7AjustSt(cSitTrib)

Local cSitSFT	:= ""	
Local cAliqIcm	:= ""

DEFAULT cSitTrib := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso de Tributado , tem que ser da mesma aliquota ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		        
If "T" $ cSitTrib 
	cAliqIcm:=StrTran(cSitTrib," ","")
	cSitSFT := StrTran(cAliqIcm,".","") 
	cSitSFT := SubStr(cSitSFT,2,Len(cSitSFT))
	cAliqIcm:= SubStr(cAliqIcm,2,Len(cAliqIcm))
	If Len(cSitSFT) == 1 .OR. Len(SubStr(cAliqIcm,1,At(".",cAliqIcm)-1)) == 1
		cSitSFT := "0"+cSitSFT
	EndIf
	cSitTrib := "T"+PadR(cSitSFT,4,"0")
ElseIf "S" $ cSitTrib
	cAliqIcm	:= StrTran(cSitTrib," ","")
	cSitSFT 	:= StrTran(cAliqIcm,".","") 
	cSitSFT 	:= SubStr(cSitSFT,2,Len(cSitSFT))
	cAliqIcm	:= SubStr(cAliqIcm,2,Len(cAliqIcm))
	If Len(cSitSFT) == 1 .OR. Len(SubStr(cAliqIcm,1,At(".",cAliqIcm)-1)) == 1
		cSitSFT := "0"+cSitSFT
	EndIf
	cSitTrib := "S"+PadR( cSitSFT ,4,"0")	
ElseIf SubStr(cSitTrib,1,Len(cSitTrib)) $ "F#I#N"
	cSitTrib += "1"	  
EndIf

Return(Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LA701GrvVPºAutor  ³Leandro Nogueira    º Data ³  30/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o movimento de venda perdida                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Loja701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LA701GrvVp(oMoviVp,cNumOrc,cDoc,cSerie)

Local cNumVenPer:= 0					// Sequencial do codigo do movimento de venda perdida
Local nSaveSx8 	:= GetSx8Len()			// Numeracao do SX8
Local nY		:= oMoviVp:GetTotMov()	//Total de movimentos de venda perdida armazenados no objeto collection  
Local cOldAlias := Alias()
Local nX        := 0
Local lRet		:= .T.
Local nItem		:= 0
Local nTent		:= 0 

Default oMoviVp	:= NIL
Default	cNumOrc := ""
Default	cDoc	:= ""
Default	cSerie	:= ""

cNumVenPer:= GetSxENum("MBR","MBR_CODIGO")

DbSelectArea("MBR")	
If oMoviVp <> NIL	
	For nX := 1 to nY

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obter chave do item atraves do indice da colecao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		nItem:= oMoviVp:GetNumItem (nX)
					
		If oMoviVp:GetAtivoVp (nItem)
		
			cMay := xFilial( "MBR" ) + cNumVenPer			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se dois movimentos de venda perdida iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTent := 0 	
			While MBR->( DbSeek( xFilial( "MBR" ) + cNumVenPer ) ) .OR. !MayIUseCode( cMay )
				If ++nTent > 20
					MsgAlert(STR0153+ CHR(10)+CHR(13)+;//"Impossivel gerar número sequencial de movimento de venda perdida."
								STR0154) //"O movimento de venda perdida nao sera registrado !"
					lRet := .F.
					Return lRet
				EndIf
				While ( GetSX8Len() > nSaveSx8 )
					ConfirmSx8()
				End
				cNumVenPer:= GetSxENum("MBR","MBR_CODIGO")
				FreeUsedCode()
				cMay := Alltrim( xFilial( "MBR" ) ) + cNumVenPer
			End		
			
			DbSelectArea("MBR")					
		   
			Begin Transaction
			
			RecLock("MBR", .T.)    
		
			REPLACE MBR_FILIAL	WITH   xFilial ("MBR")
			REPLACE MBR_CODIGO 	WITH   cNumVenPer 			
			REPLACE MBR_DOC 	WITH   cDoc
			REPLACE MBR_SERIE 	WITH   cSerie		
			REPLACE MBR_MOTIVO	WITH   oMoviVp:GetCdMotVp(nItem) 		
			REPLACE MBR_NUMORC  WITH   cNumOrc
			REPLACE MBR_PROD	WITH   oMoviVp:GetProdVp (nItem) 	 
			REPLACE MBR_ITEM	WITH   oMoviVp:GetItemVp (nItem)
			REPLACE MBR_QUANT	WITH   oMoviVp:GetQtdeVp (nItem)
			REPLACE MBR_JUSTIF	WITH   oMoviVp:GetJustVp (nItem)  
			REPLACE MBR_AVDISP	WITH   oMoviVp:GetDispVp (nItem)			
			REPLACE MBR_LOJA	WITH   oMoviVp:GetLoja	 (nItem)			
			REPLACE MBR_VEND	WITH   oMoviVp:GetVend	 (nItem)
			REPLACE MBR_CODCLI	WITH   oMoviVp:GetcodCli (nItem)
			REPLACE MBR_EMISSA	WITH   oMoviVp:GetEmissao(nItem)			
				
			DbCommit()
			MsUnLock() 
			
			End Transaction			  		
			
			
			LA701IntVp ()
			
		Else
			lRet := .F.		
		EndIf
	Next nX
EndIf

DbSelectArea(cOldAlias)

ConfirmSx8() 

oMoviVp := LA701KilVp ()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³LA701IntVp³ Autor ³ Leandro Nogueira		³ Data ³20/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Envia movimento de venda perdida para a integracao  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Venda Assistida	                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LA701IntVp ()

Static cTipo 		:= ""												//Como os dados serao integrados no processo offline
Static oProcessOff 	:= Nil												//Objeto do tipo LJCProcessoOffLine
Static lAmbOffLn 	:= SuperGetMv("MV_LJOFFLN", Nil, .F.)				//Identifica se o ambiente esta operando em offline  
Static lMvLjPdvPa 	:= FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2]// Indica se é pdv

//Verifica se o ambiente esta em off-line
If lAmbOffLn .AND. lMvLjPdvPa 
	//Instancia o objeto LJCProcessoOffLine
	oProcessOff := LJCProcessoOffLine():New("032")
	
	//Determina o tipo de operacao
	If INCLUI
		cTipo := "INSERT"
	ElseIf ALTERA
		cTipo := "UPDATE"
	Else
		cTipo := "DELETE"
		
		//Considera os registros deletados
		SET DELETED OFF
	EndIf
	
	If !Empty(cTipo)
		//Insere os dados do processo (registro da tabela)
		oProcessOff:Inserir("MBR", xFilial("MBR") +;
									MBR->MBR_CODIGO+;									
									MBR->MBR_NUMORC+;
									MBR->MBR_DOC+;
									MBR->MBR_SERIE+;
									MBR->MBR_PROD+;
									MBR->MBR_ITEM, 1, cTipo)
		
		//Processa os dados
		oProcessOff:Processar()
	EndIf
	
	//Desconsidera os registros deletados
	SET DELETED ON
EndIf


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj7FatRes     ³ Autor ³ Vendas Clientes      ³ Data ³ 21/10/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fator para calculo do valor total da venda                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Valor total da reserva								   ³±±
±±³          ³ExpN2 - Valor total                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet = Array com fator da venda e fator da reserva              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7FatRes(nVlrTotRe, nVlrTotal)

Local nFatorRes	:=	0 		//Fator reserva
Local nFatorVen	:=	0		//Fator venda
Local aRet 		:= {}		//Retorno da funcao

Default nVlrTotRe := 1
Default nVlrTotal := 1

nFatorRes := (nVlrTotRe/nVlrTotal)
nFatorVen := (1-nFatorRes)

If nFatorVen == 0
	aRet := {1, nFatorRes}	
Else
	aRet := {nFatorVen, nFatorRes}
Endif

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LC701QtdSC	 ºAutor³ Vendas CRM        º Data ³  17/02/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna quantidade da solicitacao de compras do item         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - Quantidade da solicitacao de compras                 º±±
±±º			 ³ ExpC2 - Controla continuacao do processo                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpN1 - Retorna quantidade da solicitacao de compras do item º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LC701QtdSC(cNSolCom, cProduto)

Local nQtdeSC       := 0				// Quantidade da solicitacao de compras
Local lContinua		:= .T.            	// Controla continuacao do processo

Default	cNSolCom	:= ""  				// Numero da solicitacao de compras
Default	cProduto	:= ""             	// Codigo do produto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na solicitacao de compras gerada ³
//³para o item da venda		 				  ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SC1")                                                                                                                                        
DbSetOrder(1) //C1_FILIAL+C1_NUM+C1_ITEM
If DbSeek(xFilial("SC1") + cNSolCom)  
	While !Eof() .AND. (SC1->C1_NUM == cNSolCom) .AND. lContinua
    	If SC1->C1_PRODUTO == cProduto
       		nQtdeSC := 	SC1->C1_QUANT			
			lContinua := .F.
		Endif
		DbSkip()
	End	
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Validacao de seguranca, pois nao  pode³ 
//³retornar menor que zero               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nQtdeSC < 0
	nQtdeSC := 0
EndIf

Return (nQtdeSC)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7ChkGdp		 ºAutor³ Vendas CRM        º Data ³  10/06/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificar no orcamento PAI se sera gerada a Guia de Despacho, º±±
±±º		     ³de acordo com o tipo de entrega de cada item da venda. 		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ ExpC1 - Numero do Orcamento					                º±±
±±º			 ³ ExpL2 - Indica se a execucao eh via JOB		                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ ExpC1 - Tipo da Guia de Despacho que sera gerada				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA - Chile - Release 11.5                             	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7ChkGdp (cNumOrc,lJob)  

Local cTipo 	:= GDP_NO   //Tipo da Guia de Despacho
Local nItensGdp := 0        //Contador de itens da Guia de Despacho
Local nItens	:= 0       	//Contador de itens da venda

DEFAULT cNumOrc		:= M->LQ_NUM	
DEFAULT	lJob		:= .F.
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Chile - Guia de Despacho - F2CHI     			³
//³Verificar no orcamento PAI se sera gerada a Guia de Despacho ³
//³de acordo com o tipo de entrega de cada item da venda.      	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCFolLocR5 .AND. cPaisLoc == "CHI"
	aAreaSL2:=SL2->(GetArea())
	DbSelectArea("SL2")
	DbSeek(xFilial("SL1")+cNumOrc)
	While !SL2->(Eof()) .AND. xFilial("SL1") + cNumOrc == SL2->L2_FILIAL + SL2->L2_NUM					
		If SL2->L2_ENTREGA == "3" .AND. !Empty(SL2->L2_RESERVA)
			nItensGdp++			
		Endif
		nItens++
		SL2->(DbSkip())					
  	End
						
	SL2->(RestArea(aAreaSL2))
	If nItensGdp == 0 
		cTipo:=GDP_NO	
	ElseIf nItensGdp==nItens
		cTipo:=GDP_TOTAL
	Else
		cTipo:=GDP_PARCIAL
	EndIf	
EndIf 

Return cTipo


  
