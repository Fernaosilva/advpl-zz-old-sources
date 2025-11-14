#INCLUDE "PROTHEUS.CH"
#INCLUDE "FRTA271G.CH"
#INCLUDE "AUTODEF.CH"

#DEFINE	 FRT_SEPARATOR		"----------------------------------------"

// Indices do Array aItens
// Sempre Que Houver a Necessidade de Alterar o aItens, Sempre Verificar o AIT_CANCELADO
#DEFINE AIT_ITEM			 	1
#DEFINE AIT_COD			    	2
#DEFINE AIT_CODBAR				3
#DEFINE AIT_DESCRI				4
#DEFINE AIT_QUANT				5
#DEFINE AIT_VRUNIT				6
#DEFINE AIT_VLRITEM				7
#DEFINE AIT_VALDESC		   		8
#DEFINE AIT_ALIQUOTA			9          
#DEFINE AIT_VALIPI				10
#DEFINE AIT_CANCELADO			11
#DEFINE AIT_VALSOL   			12
#DEFINE AIT_DEDICMS   			13          // Deducao de ICMS
#DEFINE AIT_ITIMP   			14          		// Numero do item na Impressora
#DEFINE AIT_PBM		   			15          		// Define se o produto e PBM

#DEFINE _FORMATEF			   "CC;CD"     // Formas de pagamento que utilizam operação TEF para validação
#DEFINE CRLF                   Chr(13)+Chr(10)  //Pula linha
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³DIFINES criados pelo equipe de Templates³
//³Usado no Template de Drogaria.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE VDLNK_CABEC_CODCLI	 	1
#DEFINE VDLNK_CABEC_LOJA 		2
#DEFINE VDLNK_INDICEPRODU 		1
#DEFINE VDLNK_CODIGOEAN	 		2
#DEFINE VDLNK_QUANTIDADE 		3
#DEFINE VDLNK_PRECO 			4
#DEFINE VDLNK_AUTORIZACAO 		1
#DEFINE VDLNK_DETALHE 			2
#DEFINE VDLNK_TOTALVENDA 		3

Static cGetCliDir      					// Guarda o caminho do rootPath
Static cProfStr1       					// Guarda o Retorno da Funcao GetPvProfString



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FR271GEnce³ Autor ³ Vendas Clientes       ³ Data ³20/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Finalizacao da Venda (F9) (Total)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAFRT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Total por forma de pagamento  					  ³±±
±±³          ³ ExpC2 - Forma de pagamento             					  ³±±
±±³          ³ ExpN3 - Valor juros financeiro       					  ³±±
±±³          ³ ExpL4 - Controla se encerra o Cupom    					  ³±±
±±³          ³ ExpN5 - Valor do desconto financeiro   					  ³±±
±±³          ³ ExpO6 - Objeto da tela de parcelas   					  ³±±
±±³          ³ ExpL7 - Controle se operacao TEF esta pendente   		  ³±±
±±³          ³ ExpA8 - Controle de multiplas transacoes TEF       	      ³±±
±±³          ³ ExpC9 - Numeracao do cartao fidelidade 	    			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/  
Function FR271GEncerra(	aFormPag	, cItemForma	, nTmpJuros		, lEncerra		,;
                       	nTmpDesc	, oFimVenda		, lTEFPendRec	, aRecTEFMult	,;
                       	cNCartao	, oHora			, cHora			, oDoc			,;
						cDoc		, oCupom		, cCupom		, nVlrPercIT	,;
						nLastTotal	, nVlrTotal		, nLastItem		, nTotItens		,;	
						nVlrBruto	, oDesconto		, oTotItens		, oVlrTotal		,;	
						oFotoProd	, nMoedaCor		, cSimbCor		, oTemp3		,;		
						oTemp4		, oTemp5		, nTaxaMoeda	, oTaxaMoeda	,;
						nMoedaCor	, cMoeda		, oMoedaCor		, cCodProd		,; 	
						cProduto	, nTmpQuant		, nQuant		, cUnidade		,;	
						nVlrUnit	, nVlrItem		, oProduto		, oQuant		,;		
						oUnidade	, oVlrUnit		, oVlrItem		, lF7			,; 		
						oPgtos		, oPgtosSint	, cOrcam		, aPgtos		,;		
						cPDV		, aPgtosSint	, lTefPendCS	, aTefBKPCS		,;
						nEntrada	, cCliente		, cLojaCli		, cVendLoja		,;
						lOcioso		, lRecebe		, lLocked		, lCXAberto		,;
						aTefDados	, nVlrFSD		, lDescIT		, nVlrDescTot	,;
						nValIPI		, aItens		, nVlrMerc		, aParcOrc		,;
						lAltVend	, lFechaCup		, aTpAdmsTmp	, cUsrSessionID	,;
						cContrato	, aCrdCliente	, aContratos	, aRecCrd		,;
						aTEFPend	, aBckTEFMult	, cCodConv		, cLojConv		,;
						cNumCartConv, uCliTPL		, uProdTPL		, aVidaLinkD	,; 
						aVidaLinkc 	, nVidaLink 	, cCdPgtoOrc	, cCdDescOrc	,;
						nValTPis	, nValTCof		, nValTCsl		, lOrigOrcam	,;
						lVerTEFPend	, nTotDedIcms	, lImpOrc		, nVlrPercTot	,;
						nVlrPercAcr	, nVlrAcreTot	, nVlrDescCPg	, nVlrPercOri	,;
						nQtdeItOri	, nNumParcs		, aMoeda		, aSimbs		,;
					   	cRecCart	, cRecCPF		, cRecCont		, aImpsSL1		,;
						aImpsSL2	, aImpsProd		, aImpVarDup	, aTotVen		,;
						nTotalAcrs 	, aCols			, aHeader		, aDadosJur		,;
						aCProva		, aFormCtrl		, nTroco		, nTroco2		,;
						lDescCond	, nDesconto		, aDadosCH		, cItemCond		,;
						lCondNegF5	, aTefMult		, aTitulo		, lConfLJRec	,;
						aTitImp		, aParcelas		, oPgtosAna		, nTxJuros		,;
						lVendaRapida, nValorBase	, oMensagem		, oFntGet		,;
						cCodDEP		, cNomeDep		, cTipoCli		, cEntrega		,;
						aReserva	, lReserva		, lAbreCup		, nValor		,;
						oTimer      , lResume		, aValePre		, aRegTEF		,;
						lRecarEfet	, lCancItRec	, cNumDAV		, cCliCGC		,;
						cMensagem   , nVlrDescIT	, aTxJurAdm		, cDocFo)
Local aTotForm
Local uRet
Local nRet
Local cRet			 	:= ""
Local aSL1
Local aSL4
Local nTamSXG
Local lCartao 		 	:= .F. 
Local lRet    		 	:= .F.
Local lImpDesc 		 	:= .F.                           
Local nI 
Local nJ
Local nX
Local nY
Local nValRec        	:= 0
Local nPos           	:= 0
Local aAux           	:= {}
Local aKey			 	:= {}
Local aTroco         	:= {}
Local cMsgCupom			:= ""										// Mensagem do cupom fiscal
Local aTpAdms        	:= {}  
Local aAreaSAE       	:= {}
Local lTrocoPad      	:= .F.
Local aAreaSFB       	:= {}
Local nTotImp        	:= 0
Local lSubTot        	:= .F.
Local aCheques		 	:= {}
Local nPosAdm        	:= 0
Local lRetTef		 	:= .F.
Local aDadosCrd 	 	:= {}                                       // Dados do cliente para o web service da analise de credito
Local aParcCrd		 	:= {}                                       // Parcelas do SIGACRD
Local aProdCrd       	:= {}                                       // Produtos da venda para integracao com SIGACRD
Local aCrdAdm 		 	:= {}										// Relacao das administradoras (SAE)
Local aRetCrd		 	:= { 0, 0, 0, "" }                         	// Retorno da integracao com SIGACRD
Local lTransCrd		 	:= .F.										// Indicacao da transacao de credito com sucesso ou nao
Local aTmpCliCrd     	:= {}
Local nMv_LjChVst	 	:= SuperGetMV("MV_LJCHVST", ,-1)			// Quantos dias considera um cheque a vista. Se for -1 nao trata o parametro
Local cTotRecNFis    	:= FR271GProfStr()
Local lTefMult		 	:= SuperGetMV("MV_TEFMULT", ,.F.)			// Identifica se o cliente utiliza múltiplas transações TEF
Local cAdminis		 	:= ""										// Administradora a ser conferida 
Local lErrCupTEF     	:= .F.										// Erro na impressao do cupom
Local lForcada		 	:= .F.										// Indica se a venda foi off-line ou on-line. SIGACRD.
Local cVinculado	 	:= "0"										// Se eh venda com vinculado
Local cRespForcada   	:= ""                                		// Responsavel pela venda forcada
Local cMV_TEFPEND    	:= SuperGetMV("MV_TEFPEND",,"0")    		// Define o tratamento a ser realizado quando uma ou mais transacoes TEF ficam pendentes
                                                          			// "0" - cancela a transacao
                                                          			// "1" - permite modificar a parcela rejeitada
                                                          			// "2" - pergunta
//Local cSeqTrans		:= cOrcam									// Sequencia da transacao TEF
Local cSeqTrans		 	:= ""										// Sequencia da transacao TEF
Local cNumCupFis		:= Space(TamSX3("L1_DOC")[1])				// Tamanho do campo L1_NUMCFIS
Local lCancCup	   		:= .F.										// Indica se deverá cancelar o Cupom Fiscal em caso de erro no Fechamento da Venda                                                          	

Local aRetPR         	:= {}
Local aParcVda       	:= {}                                 		// Parcelas da venda - integracao com SIGACRD
Local nPosCli		 	:= 0										// posicao do campo A1_COD no array a clientes
Local nPosLoja		 	:= 0										// posicao do campo A1_LOJA no array a clientes
Local lNovoCliente	 	:= .T.										// Variavel que indica se cria ou nao um novo registro no SA1
Local lCheque        	:= .F.                      	          	// Indica se a parcela eh cheque
Local nPosTEF		 	:= 0										// Posicao da primeira parcela referente ao TEF
Local nVlrEntrada	 	:= 0										// Valor de entrada no parcelamento do TEF
Local nCont			 	:= 0										// Contador de For
Local nTpVenda       	:= 1                               		    // 1-Venda Normal 2-Venda forcada
Local nMoedaParc     	:= 1                               		    // Moeda da parcela 
Local nPosTEFDados   	:= 0 										// Posicao correspondente do registro do array aTEFMult no array aParcTEF
Local nPosParcelas   	:= 0                                		// Posicao correspondente da parcela TEF no array aParcelas
Local nNumParc       	:= 0                    	             	// Posicao da parcela correspondente no array aParcelas 
Local lTrocoAux		 	:= .T.										// Se existe troco
Local lCancelaTEF    	:= .T.										// Controla se deve cancelar todas as transacoes TEF se alguma transacao foi reprovada
Local lTemTEFPend   	:= .F.                     		           	// Controla se tem transacao TEF jah realizada e pendente 
Local lAbandonaTEF   	:= .F.  									// Controla se foi selecionada a opcao para nao prosseguir com a operacao TEF
Local aBckParcTEF    	:= {}                   	            	// Backup do array aParcTEF
Local aRegsSA1		 	:= {}										// Utilizada no WSCrdConscli para trazer o cliente para o PDV
Local cIdCartao			:= ""										// Identificacao do cartao
Local lTefManual    	:= .F.                         				// Controla se TEF sera feito no P.O.S.

Local lDroVLVent	 	:= ExistTemplate("DroVLVen")  				// verifica se existe o PONTO DE ENTRADA DroVLVen
Local lDroVLImpt	 	:= ExistTemplate("DroVLImp")				// verifica se existe o PONTO DE ENTRADA DroVLImp
Local lFRTEntregt	 	:= ExistTemplate('FRTEntreg')				// verifica se existe o PONTO DE ENTRADA FRTEntreg
Local nPosFormPg     	:= 0										// Guarda o valor do comando ascan
Local nZ             	:= 0										// Variavel utilizada para posicionar aMultTef
Local nTotDescont    	:= 0                	            		// Total do desconto(cond. pagto + desc. total + ded. ICMS)
Local lCpoAcres		 	:= .F.										// Verifica campo do SE4
Local lVerEmpres     	:= Lj950Acres(SM0->M0_CGC)					// Verifica as filiais da trabalharam com acrescimento separado
Local lExecVenda	 	:= .T.										// Se executa o final da venda com orcamento
Local lSemRede		 	:= .F.										// Variavel que retorna se a rede selecioda no TEF existe na base
Local nLjpagto       	:= SuperGetMV("MV_LJPAGTO")					// Parametro que retorna como deve aparecer a forma de pagamento.
Local nTotAcres		 	:= 0										// Total de Acrescimo
Local aRetAdm			:= {}
Local lTouch			:= If( LJGetStation("TIPTELA") == "2", .T., .F. ) // Retorna se Interface eh Touch ou Padrao
Local oOrigBtns     	:= Nil
Local cSimbCheq   		:= AllTrim(MVCHEQUE)                                    
Local lMV_LJSLFin  		:= SuperGetMV("MV_LJSLFIN", ,.T.)
Local nDecimais  		:= MsDecimais(nMoedaCor)
Local nDinheiro	 		:= 0
Local lDinheiro	 		:= .F.
Local nCheques	 		:= 0
Local nCartao		 	:= 0
Local nFinanciado	 	:= 0
Local nConvenio	 		:= 0
Local nVales		 	:= 0
Local nValorDebi	 	:= 0
Local nOutros		 	:= 0
Local lCheck		 	:= .T.										// Usada na LjxDGetCh
Local nDinMoedaCor 		:= 0
Local cForma			:= ""
Local cCartao     		:= Space(3)
Local cOrcamen    		:= cOrcam
Local lMVTELAFIN	 	:= SuperGetMV("MV_TELAFIN",,.T.)      		// Define de onde pega a ADM financeira
Local lRetPbm		    := .F.								   		// Retorno da PBM
Local cFormaSub 	 := SuperGetMV("MV_LJFSUB", Nil, "CO")   		// Verifica a forma utilizada para subsidio, se nao encontrar o default e CO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a estacao possui Display ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lUsaDisplay 	 := !Empty(LjGetStation("DISPLAY"))
Local nValCredito    := 0                        					// Valor de Credito para o cliente (Display)
Local nVlrTMsg       := 0                        					// Valor total da venda (Display)
Local aRetCNF		 := {.F., {"", ""}} 							// Array com o retorno da funcao Lj7ImpCNF()
Local cImpFisc		 := LjGetStation( "LG_IMPFISC" )				// Retorna a impressora fiscal
Local nIT			 := 0
Local nVlrPagto		 := 0
Local n271AFatRes	 := 0     
Local lFrontNCC		 := FindFunction("FRT060NCC")					// Verifica se as funcoes de NCC para o Front estao compiladas
Local cParmDoc 	  	 := ""	  					 					// Numero documento
Local cParmSer 	  	 := ""						 					// Numero serie
Local cItemAjuste	 := 0											//Variavel Utilizada no Ajuste do Contador de Itens da SL2
Local nItemAjuste	 := 0											//Contador do numero de itens
Local lImpNFiscal	 := .F.											//Define se ira ou nao imprimir comprovante nao fiscal
Local lFrtTroco      := ExistBlock("FRTTROCO")       				// P.E. executado na tela de troco padrao (cPais == "BRA").
Local lGerTroco      := .T.
Local lCupAberto 	 := .T.
Local lVendaOK       := .F.                         				// Controla se a venda ou pedido foi gravado com sucesso ("00")
Local lPergNov		 := .T.
Local nContPerg		 := 0
Local cPegCOO		 := ""
Local cUltimoCOO	 := ""
Local nW			 := 0						   					// Variavel p/ controle de Loop
Local nIndChq		 := 1											// Indica item do aDadosCh
Local cFotoProd		 := "LOJAWIN"									// Foto padrão do produto
Local nValMin		 := (1 / (10 ^ nDecimais))     				// Valor minimo para registrar uma forma de pagamento
Local lImpCpfNpj	 := .F.
Local lCenVenda		 := SuperGetMv("MV_LJCNVDA",,.F.) 				// Indica se a integracao com o cenario de vendas esta ativa
Local lPreVenda		 := SuperGetMv("MV_LJPRVEN",,.F.)				// Indica se a integracao com o cenario de vendas esta ativa
Local cTabPad  		 := AllTrim(SuperGetMv("MV_TABPAD"))			// Tabela de preco padrao                
Local cContOnf       := ""                               			// Contador Geral de Operação Não Fiscal 
Local cContRg        := ""                               			// Contador Geral de Relatório Gerencial
Local cContCdc       := ""                               			// Contador de Comprovante de Crédito ou Débito
Local lRelGer        := .F.                              			// Indica se houve relatorio Gerencial 
Local aGrupTrib		 := {}
Local nPercTot		 := 0
Local nMaior 		 := 1
Local nPosIt		 := 0
Local nValMaior		 := 0
Local nDifGrupo		 := 0
Local lValIgual 	 := 0
Local lHabNovoArred  := GetPvProfString("Arredondamento","Habilita","0",GetClientDir() + "SIGALOJA.INI") == "1"
Local nDiffIT 		 := 0											// Diferenca entre os itens
Local nPosAux		 := 0 											// Posicao do iten no aitens
Local nTotAliqs		 := 0 											// Total de aliquotas tributadas
Local nBasMAliq		 := 0											// Total de Base 
Local nCtd           := 0                                			// Variavel contador
Local lMvLjTroco     := SuperGetMV("MV_LJTROCO", ,.F. )		 	// Verifica se utiliza troco nas diferentes formas de pagamento
Local nTotReceb      := 0                                			// Valor total dos recebimentos 
Local aNumPed		 := {}											// Recebe o numero do cupom e a serie 
Local lImp			 := .F.											// Indica se foi feita a correta impressora do comprovante da venda para PTG e ANG 
Local nTPCompNCC     := SuperGetMV("MV_LJCPNCC",,1)					// Tratamento para compensacao de NCC 1 - INCLUSAO DE NOVO TITULO | 2 - ALTERACAO DO SALDO | 3 - BAIXA TOTAL DA NCC | 4 - SALDO DA NCC COM TROCO
Local lSelAdm        := SuperGetMv("MV_LJADMFI",,.F.)   			// Parametro que desabilita a escolha das administradoras de cartoes
Local aDescNCC		 := {}											// Array com informacoes dos Produtos do Desconto na Proxima Compra. 
Local lR5			 := GetRpoRelease('R5')							// Valida release 11.5
Local lAtivaMn		 := (SuperGetMV("MV_LJCNVDA", , .F.)  .AND.  SuperGetMV("MV_LJMULTN", , .F.)) // Ativa cenario de Vendas 
Local cImpRGer  	 := SuperGetMV("MV_RELGART",,"U_LOJR600A") 		// Nome do MD5
Local cMvLjTGar		 := SuperGetMV("MV_LJTPGAR",,"GE")             	// Chama a user function
Local cCodProdRG	 := ""                                         	// Codigo produto relatorio gerencial 
Local cDescPrdRG	 := ""                                         	// Descrição produto relatorio gerencial 
Local nVlrItemRG	 := 0                                          	// Vlr do produto
Local cVlrItemRG	 := ""                                         	// Vlr do produto
Local cNSerieRG      := ""                                         	// NSerie
Local nRG			 := 0                                          	// Numero Relatorio gerencial 
Local aRelGer		 := {}                                         	// Rel. gerencial 
Local aRelGar		 := {}                                         	// Rel. garantia estendida 
Local cItem			 := ""                                         	// Numeração de item de produto
Local cPicture       := PesqPict("SL2","L2_VLRITEM")   				// Picture 
Local nForRel		 := 0											// Variavel para saber a quantidade de contratos necessarios imprimir
Local nXCount		 := 0											// Varival de lacos 
Local lLjDespa		 := SuperGetMv("MV_LJDESPA",NIL,.F.) .AND. lR5	// Habilita desconto por Adm e banco
Local lMvLJurCc		 := SuperGetMv("MV_LJJURCC",NIL,.F.) .AND. lR5	// Parametro para habilitar ou nao o uso de juros sobre cartao de credito
Local nAcres		 := 0
Local nPercProduto	 := 0
Local nVlUnit		 := 0
Local nValIPIUnit	 := 0
Local nVlrNCCUnit	 := 0
Local nSomaAux		 := 0
Local nVlrSomAcr	 := 0
Local nDecVrUnit	 := TamSx3("L2_VRUNIT")[2]
Local aFatRes		:= {}								// Recebe o array com os dados da venda com reserva
Local nTotSemRes	:= 0								// Total da venda sem reserva


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 		:= SuperGetMv("MV_LJCFID",,.F.) ;
						.AND. CrdxInt()	.AND. lR5 					//Indica se a recarga de cartao fidelidade esta ativa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³ 
//³Paises:Chile/Colombia - F1CHI	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCFolLocR5	:=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL" .AND.;					
					!lFiscal

Local nQtdeNotas := 1                                      	//Quantidade de Notas 
Local nMaxItens	:= 0										//Numero maximo de itens por nota   
Local cSerieFo	:= ""										//Serie do controle de formulario
Local aBreakNota:= {}										//Notas geradas a partir da venda quando o numero de itens de venda exceder o limite - Release 11.5 - Controle de Formularios
Local aItensBrk := {}										//Itens das notas geradas a partir da venda quando o numero de itens de venda exceder o limite - Release 11.5 - Controle de Formularios
Local nVlrLiqAux:= 0										//Valor Liquido - Auxiliar
Local nVlrBrutAux:=0										//Valor Bruto - Auxiliar
Local nVlrAcrFin:= 0										//Valor Acrescimo Financeiro
Local aRetPgto	:= {}										//Parcelas da condicao de pagamento 
Local cLojaNF	:= AllTrim(SuperGetMV("MV_LOJANF"))			//Serie Padrao da Nota Fiscal   
Local nTamSerie := TamSX3("L1_SERIE")[1]					//Tamanho do campo L1_SERIE 
Local aAreaSL2	:= {}										//Area da tabela SL2
Local lImpCNFLoc:= .F.										//Indica se sera impresso um comprovante nao fiscal - Release 11.5 - Localizacoes - F2CHI
Local aItProdGar:= {}										// Array com item Garantia Estendida        

//Variaveis utilizadas na consulta do TEF
DEFAULT lTEFPendRec := .F.               							// Controla se tem transacao TEF jah realizada e pendente 
DEFAULT aRecTEFMult := {}
DEFAULT lF7			:= .F.
DEFAULT cCodDEP     := ""											// Codigo do dependente
DEFAULT cNomeDep    := ""               							// Nome do dependente
DEFAULT cTipoCli	:= ""
DEFAULT cEntrega	:= ""
DEFAULT aReserva	:= {}
DEFAULT lReserva	:= .F.
DEFAULT lAbreCup	:= .F.
DEFAULT lResume		:= .F.
DEFAULT nValor		:= 0
DEFAULT aValePre	:= {}
DEFAULT aRegTEF		:= {}
DEFAULT lRecarEfet	:= .F.
DEFAULT lCancItRec	:= .F.
DEFAULT cNumDAV		:= ""   
DEFAULT cCliCGC		:= ""
DEFAULT cMensagem	:= ""
DEFAULT nVlrDescIT  := 0                                			// Valor do desconto no item 
DEFAULT aTxJurAdm	:= {0,0,0}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³ 
//³Paises:Chile/Colombia - F1CHI	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT cDocFo		:= ""


aTefMult  	:= {}								   					// Nova array utilizada nas multiplas transações

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se Garantia Estendida está Ativa             ³
//³Realiza o carregamento dos itens de Garantia Estendida³
//³que foram lançados no Orçamento Importado para que    ³
//³seja verificado no momento de impressão logo abaixo.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. FindFunction("GetProdGar") .AND.  SuperGetMv("MV_LJIMPGF",,.F.)
	aItProdGar := GetProdGar()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera Array que vem da Função GetProdGar para ³
	//³não influenciar na Proxima Venda             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetProdGar() 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se pode finalizar a Venda do Orcamento Importado.                                  ³
//³Para garantir que outro PDV nao tenha finalizado a Venda do mesmo orcamento simultaneamente.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImpOrc .And. !FR271HRPCImpOrc(cOrcam, .T.)
	Return .F.
EndIf
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soma o juros da adm financeira a variavel nTmpJuros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aTxJurAdm) > 0
	If (lMvLJurCc) .AND. (aTxJurAdm[2] > 0)
		nTmpJuros += aTxJurAdm[2]
	EndIf                
Endif

//Bloqueia a finalizacao da venda quando a transacao da recarga foi desfeita e o operador nao cancelou o item. 
lCancItRec := FrtRetStc()
If lCancItRec 
	MsgAlert(STR0057) //"Não é possível finalizar a venda, existe um item de recarga de celular que precisa ser cancelado porque sua transação foi desfeita."
	Return .F.
EndIf

If lFrontNCC
	If Frt060Ret("NCC_USADA") <= 0
		If (nVlrTotal+nTroco) <= 0
			Return (.T.)
		EndIf	
	EndIf
Else
	If (nVlrTotal+nTroco) <= 0
		Return (.T.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SetKey's do Fechamento da Venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aKey := FRTSetKey()
lCancelaTEF   := IIf(lTEFMult,(cMV_TEFPEND == "0"),.T.)    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a origem do orcamento for financiada³
//³(dentro dos CNPJS cadastrados no LOJA950),      ³
//³eh necessario preparar a condicao novamente.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOrigOrcam
     For nI := 1 To Len(aPgtos)
		If AllTrim(aPgtos[nI][3]) == "FI" .AND. (aPgtos[nI][13] == 0 .OR. Empty(aPgtos[nI][13]))     	
			lExecVenda := .F.		        
		EndIf
	Next nI
	lOrigOrcam := .F.
	If !lExecVenda	                                      
		//"Este orçamento possui condição de pagamento com acréscimo financeiro, porém, não calculado. Por favor, confirme novamente a condição, pressionando <ESC>, <F9> e <F5>"
		//"Condicao de Pgamento : "
		MsgAlert(STR0023 + Chr(10) + STR0024 + AllTrim(cCdPgtoOrc) + " (" + Alltrim(cCdDescOrc) + ")",STR0002)
		Return .F.	
	EndIf
EndIf
If !lRecebe
	//Verifica se existe alguma forma de pgto que possui administradora porem a mesma nao foi informada nas parcelas geradas para pagamento
	For nI := 1 To Len(aPgtos)                             
		//Caso seja cheque , dinheiro ou cartao fidelidade,a verificação não precisa ser efetuada
		If IsMoney(aPgtos[nI][03]) .OR. (aPgtos[nI][03] $ IIF(Type('MVCHEQUES')=='C',MVCHEQUES,MVCHEQUE) ) ;
			.OR. (aPgtos[nI][03] == "CR") .OR. ( aPgtos[nI][01] == Ctod("  /  /  ") .AND. Empty(aPgtos[nI][03])) .OR. AllTrim(aPgtos[nI][03]) == "FID"
			Loop
		Else                                                              
			//Monta array com os tipos de administradoras existentes no cadastro de administradoras financeiras
			If Empty(aTpAdms)
				aAreaSAE := SAE->(GetArea())
				SAE->(DbSetOrder(1))
				SAE->(DbSeek(xFilial("SAE")))
				aTpAdmsTmp := {}
				While SAE->(!Eof()) .AND. (SAE->AE_FILIAL == xFilial("SAE"))
					If !lTouch
						If lSelAdm 
							If aScan(aTpAdms,{|x| Trim(x[2])==SAE->AE_COD + " - " + SAE->AE_DESC}) == 0
								dbSelectArea("MDE")
								MDE->(dbSetOrder(1))
								If MDE->(dbSeek(xFilial("MDE")+SAE->AE_ADMCART ))
									AAdd(aTpAdms, {AllTrim(SAE->AE_TIPO), SAE->AE_COD + " - " + SAE->AE_DESC,SAE->AE_PARCDE,SAE->AE_PARCATE,SAE->AE_ADMCART,MDE->MDE_DESC,MDE->MDE_CODSIT } )
								Else
									AAdd(aTpAdms, {AllTrim(SAE->AE_TIPO), SAE->AE_COD + " - " + SAE->AE_DESC,SAE->AE_PARCDE,SAE->AE_PARCATE,SAE->AE_ADMCART,"","" } )
								EndIf
							EndIf
						Else
							If aScan(aTpAdms,{|x| Trim(x[1])==Trim(SAE->AE_TIPO)}) == 0
								AAdd(aTpAdms, {AllTrim(SAE->AE_TIPO), SAE->AE_COD + " - " + SAE->AE_DESC} )
							EndIf
						EndIf
					Else
						If Alltrim(aPgtos[nI][03]) == AllTrim(SAE->AE_TIPO)
							AAdd( aTpAdmsTmp, {AllTrim(SAE->AE_TIPO), SAE->AE_COD + " - " + SAE->AE_DESC} )
							AAdd( aTpAdms, { AllTrim(SAE->AE_TIPO), SAE->AE_COD, SAE->AE_DESC } )
						EndIf
					EndIf
					SAE->(dbSkip())
				End
				RestArea(aAreaSAE)
			EndIf
			If !lTouch						
				//Verifica se a administradora nao foi informada
				nPosAdm := Ascan(aTpAdms,{|x| Trim(x[1])==Trim(aPgtos[nI][03])})

				If Len(aTpAdms) == 0 .OR. nPosAdm == 0
					lRet := .F.                       			    
					//"E necessário que haja ao menos uma administradora financeira cadastrada para a forma de pagamento selecionada.", "Atenção"
					HELP(' ',1,'FRT038')
	            ElseIf (Empty(aPgtos[nI][04]) .AND. Alltrim(aPgtos[nI,03])$_FORMATEF .AND. lUsaTef) .OR. ;
       				   (Empty(aPgtos[nI][04]) .AND. Alltrim(aPgtos[nI,03]) $ cFormaSub)
					//Adiciono a primeira forma cadastrada nos casos de TEF pois o sistema altera automaticamente na leitura do cartão
					//Adiciona a administradora automaticamente para a forma subsidio da PBM.					
					aPgtos[nI][04] := aTpAdms[nPosAdm][2]
					lRet := .T.				
				ElseIf (Empty(aPgtos[nI][04]) .AND. !Alltrim(aPgtos[nI,03]) $ _FORMATEF) .OR. ;
            		(Empty(aPgtos[nI][04]) .AND. Alltrim(aPgtos[nI,03]) $ _FORMATEF .AND. !lUsaTef)
					lRet := .F.
					//"Por favor, selecione uma administradora financeira valida antes de encerrar a venda.", "Atenção"
					HELP(' ',1,'FRT037')
				Else
					lRet := .T.
				EndIf
			Else
				// Colocada aqui chamada de funcao para usuario escolher a Admin. de Cartao
				// utilizando a Grid do Mauro, caso o usuario escolha

				If lUsaTef .AND. cTipTef == TEF_CLISITEF .AND. aPgtos[nI][3] $ _FORMATEF
					lRet := .T.				
				Else				
					aRetAdm := Fr271IQualAdm(	aTpAdms	,aPgtos	, nI	, @aTpAdmsTmp) // Passa o Vetor ja com as Administradoras e Recebe a Administradora selecionada
	    		    			
					If Len(aTpAdms) == 0 .OR. Empty(aRetAdm)
						//"E necessário que haja ao menos uma administradora financeira cadastrada para a forma de pagamento selecionada.", "Atenção"
						HELP(' ',1,'FRT038')
		            ElseIf Empty(aPgtos[nI][04])
						//Adiciono a primeira forma cadastrada nos casos de TEF pois o sistema altera automaticamente na leitura do cartão
						aPgtos[nI][04] := aRetAdm[2]
						lRet := .T.				
					Else
						lRet := .T.
					EndIf
				EndIf
				
				aTpAdms := {} // Zerando quando for Touch, pois filtramos o Grid conforme o Tipo da Administradora
				
			EndIf
		EndIf
		If !lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura os SetKey's do Fechamento da Venda ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FRTSetKey(aKey)
			Return(.F.)
		EndIf
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade                 ³
//³Verificar se o numero do cartao nao foi informado³
//³antes de ser gravado na SL4.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLjcFid
	For nI := 1 To Len(aPgtos)                             
		If AllTrim(aPgtos[nI][03]) == "FID" .AND. Empty(Fa271FgFid())
			MsgStop (STR0066) //"Numero do cartão fidelidade não informado, verifique !"
		    Return (.F.)
		EndIf
	Next NI
EndIf


If !FR271HVlPar(	@nVlrTotal	, @aPgtos	, @nMoedaCor	,; 
					@nDecimais	,nTaxaMoeda )
	//Verifica se o valor total das parcelas nao ficou inferior ao total da venda
	//devido a uma diferenca de "cambio", no momento de converter o valor da parcela
	//para todas as moedas...
	If cPaisLoc <> "BRA" .AND. Len(aPgtos) > 0
		lRet := ((nPos := aScan(aCProva,{|x| x[5]})) == 0)
		If !lRet
			MsgAlert(STR0012+aCProva[nPos][4]+STR0013)	//"O valor em "+aCProva[nPos][4]+" esta incorreto. Depois de acertar o valor tente finalizar a venda."			
		    FRTSetKey(aKey)
		    Return(.F.)			
        EndIf
    Else
    	lRet := .F.
    EndIf
        
	If !lRet
		// "A soma do valor das parcelas está menor que o valor total da venda.", "Atenção"
		HELP(' ',1,'FRT039')
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura os SetKey's do Fechamento da Venda ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FRTSetKey(aKey)
		Return(.F.)
	EndIf
EndIf



// Ponto de Entrada para a finalização da venda
If ExistBlock("FRTFINVEN")

	aRetPE := ExecBlock("FRTFINVEN", .F., .F., {nTotDedIcms, aItens, cCliente, cLojaCli,;
												 aPgtos, cItemCond })

	If !aRetPE[01]
		FRTSetKey(aKey)
		Return .F.
	EndIf
	
	If Len(aRetPE) > 1 .AND. ValType(aRetPE[02]) == "N" .AND. aRetPE[02] > 0

		// Soma o valor do segundo retorno para o valor total da venda e dá um refresh no objeto.
		nVlrTotal += aRetPE[02]
		If !lTouch
			oVlrTotal:Refresh()
		Endif		
		// dá um refresh nas formas de pagamento.
		oPgtos:Refresh()

	EndIf

EndIf

nRet := IFStatus(nHdlECF, "9", @cRet)		// Verifico o Status do ECF
If nRet <> 0
	// "Erro com a Impressora Fiscal. Operação não efetuada.", "Atenção"
	HELP(' ',1,'FRT011')
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----ÄÄ¿
	//³ Release 11.5 - Reinicializa variaveis de cartao fidelidade	  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----ÄÙ
	If lLjcFid .AND. Fa271aGrcf ()
		LaFunhDelS ()
		Fa271aSrcf (.F.)
		Fa271aSpfw (.F.)
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Controle de Formularios ³
	//³Zerar RECNO da especie de documento    ³
	//³fiscal escolhida no inicio da venda.   ³
	//³Paises:Chile/Colombia - F1CHI		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
	If lCFolLocR5
		FaZerRecFo()
		cDoc := ""
	EndIf
	
	Return(.F.)
EndIf

aTotForm := Array(Len(aFormPag))
AFill(aTotForm, 0)
For nI := 1 To Len(aPgtos)
	
	If !( aPgtos[nI][01] == Ctod("  /  /  ") .AND. Empty(aPgtos[nI][03]) )
	
		cForma := aPgtos[nI][3]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O parametro MV_LJPAGTO retorna um valor inteiro. Pode ser      ³
		//³1 que irá indicar que a descrição da forma de pagto será a da  ³
		//³tabela 24 do SX5 ou 2, que será do cadastro de administradoras ³
		//³(SAE).                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (IsMoney(cForma) .OR. cForma == cSimbCheq) .OR. nLjpagto==1
			aTotForm[AScan(aFormPag, {|x| AllTrim(x[2])==AllTrim(cForma)})] += Round(xMoeda(aPgtos[nI][2],aPgtos[nI][11],;
			                                                         nMoedaCor,dDataBase,;
			                                                         nDecimais+1,,nTaxaMoeda),nDecimais)
		Else
		
			If ( cForma $ _FORMATEF .AND. ! lMV_LJSLFIN )
			
				// Se o parâmetro for falso, joga tudo na primeira forma de pagamento que ele achou (CC/CD)
				aTotForm[aScan(aFormPag, { |x| AllTrim(x[2]) == AllTrim(aPgtos[nI,03]) })] += Round(xMoeda(aPgtos[nI][2],aPgtos[nI][11],;
	                                                                             nMoedaCor,dDataBase,;
	                                                                             nDecimais+1,,nTaxaMoeda),nDecimais)
			Else
				aTotForm[AScan(aFormPag, {|x| PadR(x[1],30)==PadR(Substr(aPgtos[nI][4],7),30)})] += Round(xMoeda(aPgtos[nI][2],aPgtos[nI][11],;
				                                                                                             nMoedaCor,dDataBase,;
				                                                                                             nDecimais+1,,nTaxaMoeda),nDecimais)
			EndIf
	
		EndIf
	
	EndIf
	
Next nI
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aParcelas (ARRAY com as formas e parcelas de pagto)³
//³ 01 - Data de Pagamento 							   ³
//³ 02 - Valor 										   ³
//³ 03 - Forma de Pgto (R$,CC)						   ³
//³ 04 - Administradora 	ou Banco				   ³
//³ 05 - Numero do Cartao 	ou Cheque				   ³
//³ 06 - Agencia do Cheque	 						   ³
//³ 07 - Conta do Cheque 							   ³
//³ 08 - Rg do Cheque 						   		   ³
//³ 09 - Telefone do Cheque 						   ³
//³ 10 - Valor lógico   					  	       ³
//³ 11 - Moeda da parcela (Localizações)   	           ³
//| 12 - Digitos do cartao para TEFMULT                |
//| 13 - Acrescimo financeiro 						   |	
//| 14 - CPF/CNPJ do cheque				               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega o Array PRIVATE aParcelas com as parcelas a pagar aForma ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParcelas  := AClone(aPgtos)
nParcelas  := Len(aPgtos)
aCheques   := {}
aTEFCH     := {}
aTEFCC     := {}
aTEFCD     := {}
lGetCheque := .F.
nEntrada   := 0
lVoltar    := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
//³Se trabalha com conceito de acrescimo separado,³
//³Exibir o valor do acrescimo separado da parcela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")  
	For nX := 1 to Len(aParcelas)
		If aParcelas[nX][13] > 0 .AND. aParcelas[nX][3] <> "FI"
			If aParcelas[nX][1] <> dDataBase
				MsgAlert(STR0025) 	//"Nao sera possivel retirar os juros de uma parcela diferente de financiamento."
				FRTSetKey(aKey)
				Return(.F.)
			EndIf
		Endif
	Next nX
Endif			
For nJ := 1 to Len(aParcelas)
	If aParcelas[nJ][3] == cSimbCheq
		If !lGetCheque																				// Processa somente uma vez,
			lGetCheque := .T.																		// Pegando todos os Cheques
			For nI := 1 to Len(aParcelas)
				If AllTrim(aParcelas[nI][3]) == cSimbCheq
					AAdd(aCheques,{aParcelas[nI][1], aParcelas[nI][2], aParcelas[nI][3],;
								   aParcelas[nI][4], aParcelas[nI][5], aParcelas[nI][6],;
								   aParcelas[nI][7], aParcelas[nI][8], aParcelas[nI][9]})
				EndIf
			Next nI
			If SuperGetMV("MV_INFCHEQ")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alteracao especifica para atender a legislacao do SEFAZ ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !LjAnalisaLeg(4)[1]
					aDadosCh   := LjxDGetCh(	GetWndDefault()	, @cDoc			, @aCheques		, @cCliente	,; 
												@cLojaCli		, @aParcelas	, @lUsaDisplay	)
				EndIf
				If !aDadosCh[1][1]  // Caso esta posicao estiver falsa da um loop
				    If LjAnalisaLeg(4)[1]
						aDadosCh   := LjxDGetCh(	GetWndDefault()	, @cDoc			, @aCheques		, @cCliente	,; 
													@cLojaCli		, @aParcelas	, @lUsaDisplay	)				    
					EndIf
					lVoltar := .T.	// Controla a volta para atela anterior
					Exit
				EndIf

				For nW	:= 1 to Len(aPgtos)
					If aPgtos[nW][3] $ MVCHEQUE
						If ValType(aPgtos[nW][4]) == "A"
							nIndChq ++
						ElseIf Len(aDadosCh) >= nIndChq
							aPgtos[nW][4] := {}
							AAdd(aPgtos[nW][4],aPgtos[nW][2]) 			//1 - Valor
							AAdd(aPgtos[nW][4],aPgtos[nW][1]) 			//2 - Data
							AAdd(aPgtos[nW][4],"")						//3 - 
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][2])	//4 - Banco
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][4])	//5 - Agencia
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][5])	//6 - Conta
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][3])	//7 - Numero
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][9])	//8 - Compensacao
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][6])	//9 - RG
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][7])	//10 - Telefone
							AAdd(aPgtos[nW][4],"")						//11 - 
							AAdd(aPgtos[nW][4],aDadosCh[nIndChq][8])	//12 - Chq Terceiro   
							AAdd(aPgtos[nW][4],0)						//13 - Acrescimo financeiro
							If Len(aDadosCh[nIndChq]) >= 10 
								AAdd(aPgtos[nW][4],aDadosCh[nIndChq][10])	//14 - Cpf/Cnpj do Cliente
							Endif
							nIndChq ++
						EndIf
					EndIf
				Next nW

				If (aPgtos[nJ][3] <> "CH") .AND. (Len(aDadosCh) == 0)
					aPgtos[nJ][4] := {}
					AAdd(aPgtos[nJ][4],aParcelas[nJ][2]) //1 - Valor
					AAdd(aPgtos[nJ][4],aParcelas[nJ][1]) //2 - Data
					AAdd(aPgtos[nJ][4],"")				//3 - 
					AAdd(aPgtos[nJ][4],"")				//4 - Banco
					AAdd(aPgtos[nJ][4],"")				//5 - Agencia
					AAdd(aPgtos[nJ][4],"")				//6 - Conta
					AAdd(aPgtos[nJ][4],"")				//7 - Numero
					AAdd(aPgtos[nJ][4],"")				//8 - Compensacao
					AAdd(aPgtos[nJ][4],"")				//9 - RG
					AAdd(aPgtos[nJ][4],"")				//10 - Telefone
					AAdd(aPgtos[nJ][4],"")				//11 - 
					AAdd(aPgtos[nJ][4],"")				//12 - Chq Terceiro   		
					AAdd(aPgtos[nJ][4],0)				//13 - Acrescimo financeiro 
					AAdd(aPgtos[nJ][4],"")		   		//14 - Cpf/Cnpj do Cliente   
				EndIf
				nCh := 1
				For nI := 1 to Len(aParcelas)
					If aParcelas[nI][3] == cSimbCheq
						aParcelas[nI][4] := aDadosCh[nCh][2]	// Repassa o aParcelas
						aParcelas[nI][5] := aDadosCh[nCh][3]	// com os dados do cheque.
						aParcelas[nI][6] := aDadosCh[nCh][4]
						aParcelas[nI][7] := aDadosCh[nCh][5]
						aParcelas[nI][8] := aDadosCh[nCh][6]
						aParcelas[nI][9] := aDadosCh[nCh][7]
						If Len(aDadosCh[nCh]) >= 10
							aParcelas[nI][14] := aDadosCh[nCh][10]
						EndIf
						nCh ++
					EndIf
				Next nI
			Else
				aPgtos[nJ][4] := {}
				AAdd(aPgtos[nJ][4],aParcelas[nJ][2]) //1 - Valor
				AAdd(aPgtos[nJ][4],aParcelas[nJ][1]) //2 - Data
				AAdd(aPgtos[nJ][4],"")				//3 - 
				AAdd(aPgtos[nJ][4],"")				//4 - Banco
				AAdd(aPgtos[nJ][4],"")				//5 - Agencia
				AAdd(aPgtos[nJ][4],"")				//6 - Conta
				AAdd(aPgtos[nJ][4],"")				//7 - Numero
				AAdd(aPgtos[nJ][4],"")				//8 - Compensacao
				AAdd(aPgtos[nJ][4],"")				//9 - RG
				AAdd(aPgtos[nJ][4],"")				//10 - Telefone
				AAdd(aPgtos[nJ][4],"")				//11 - 
				AAdd(aPgtos[nJ][4],.F.)			//12 - Chq Terceiro   			
				AAdd(aPgtos[nJ][4],0)				//13 - Acrescimo financeiro 				
				AAdd(aPgtos[nJ][4],"")				//14 - Cpf/Cnpj
			EndIf
		EndIf
		nCheques += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
		AAdd(aTefCH,aParcelas[nJ])													// TEF Cheque
	ElseIf aParcelas[nJ][3] == "CC"
		nCartao += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
		AAdd(aTefCC,aParcelas[nJ])													// TEF Cartao de Credito
	ElseIf aParcelas[nJ][3] == "CO"
		nConvenio += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
	ElseIf aParcelas[nJ][3] == "VA"
		nVales += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
	ElseIf aParcelas[nJ][3] == "VP"
		aAux := aClone( aParcelas[nJ] )
		aParcelas[nJ][2] := aValePre[1][2]
		aParcelas[nJ][5] := aValePre[1][1]
		nVales += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
	
		For nI := 2 to Len( aValePre )
			aAdd( aParcelas, aClone(aAux) )
			aParcelas[Len(aParcelas)][2] := aValePre[nI][2]
			aParcelas[Len(aParcelas)][5] := aValePre[nI][1]
			nVales += xMoeda(aParcelas[Len(aParcelas)][2],aParcelas[Len(aParcelas)][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
		Next nI
	ElseIf IsMoney(aParcelas[nJ][3])
		nDinheiro += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
		lDinheiro := .T.
		If (cPaisLoc <> "BRA") .AND. (aParcelas[nJ][11] == nMoedaCor)
			lTrocoPad   := .T.
			nDinMoedaCor += aParcelas[nJ][2]
		EndIf
	ElseIf aParcelas[nJ][3] == "FI"
		nFinanciado += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
		If aScan( aCrdAdm, Substr(aParcelas[nJ][4],1,TamSx3("AE_COD")[1]) ) == 0
			SAE->(DbSetOrder(1))
			If SAE->(DbSeek( xFilial("SAE")+Substr(aParcelas[nJ][4],1,TamSx3("AE_COD")[1]) ))
				If SAE->(FieldPos("AE_PLABEL")) > 0
				If SAE->AE_PLABEL == "1"
					aAdd( aCrdAdm, { Substr(aParcelas[nJ][4],1,TamSx3("AE_COD")[1]),;
									 Substr(aParcelas[nJ][4], AT("-",aParcelas[nJ][4])+2,Len(aParcelas[nJ][4])) } )
					Endif
				Endif
			Endif
		Endif
	ElseIf aParcelas[nJ][3] == "CD"
		nValorDebi += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
		aAdd(aTefCD,aParcelas[nJ])													// TEF Cartao de Debito
	Else
		nOutros += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
	EndIf
	If aParcelas[nJ][1] == dDatabase .AND. !(aParcelas[nJ][3] $ SuperGetMV("MV_ENTEXCE"))
		nEntrada += xMoeda(aParcelas[nJ][2],aParcelas[nJ][11],nMoedaCor,dDatabase,,,nTaxaMoeda)
	EndIf
Next nJ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se escolheu voltar na getcheques ³
//³ retornar a tela anterior                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVoltar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	Return(.F.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se estah integrado com o sistema de credito SIGACRD       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CrdxInt()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Limpa a indicacao do cliente caso a venda tenha sido rejeitada para o   ³
	//³caso de utilizar outro cartao na finalizacao da venda                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")) .AND. Fieldpos("E4_AGRACRS") > 0  
		DbSelectArea("SE4") 
		DbSetOrder(1)
		If DbSeek(xFilial("SE4") + cItemCond)
			If SE4->E4_AGRACRS == "2"
				lCpoAcres := .T.
			EndIf
		EndIf
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta os dados com as a venda para o sistema de credito fazer a³
	//³checagem do credito e a liberacao da venda                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aParcCrd := {}
	For nI := 1 To Len(aParcelas)
	   lCheque     := AllTrim(aParcelas[nI][3])=="CH"
	   nMoedaParc  := IIf(cPaisLoc == "BRA", 1, aParcelas[nI][11])	
	   Aadd(aParcVda,{aParcelas[nI][1],;                									  	// Data de vencimento
		              IIf(!lCpoAcres,aParcelas[nI][2],aParcelas[nI][2]+aParcelas[nI][13]),;	// Valor da parcela
		     		  aParcelas[nI][3],;                										// Forma de pagamento
		     		  aParcelas[nI][4],;                										// Codigo da administradora ou numero do banco
		     		  aParcelas[nI][5],;                										// Numero do cartao ou cheque
		              IIf(lCheque,aPgtos[nI][6],""),;  										// Agencia do cheque
			 		  IIf(lCheque,aPgtos[nI][7],""),;  										// Conta do cheque
			 		  IIf(lCheque,aPgtos[nI][8],""),;  										// RG do cheque
			 		  IIf(lCheque,aPgtos[nI][9],""),;  										// Telefone do portador do cheque
		     		  .F.,;                             										// 
			 		  nMoedaParc })	                    										// Moeda da parcela		     		  		     		  
		If lCpoAcres
			nTotAcres += aParcelas[nI][13]			
		Endif
	Next nI
	
	aProdCrd := {}

	SL2->( DbSetOrder( 1 ))
	SL2->( DbSeek( xFilial("SL2") + cOrcam) )
	While SL2->( !Eof() ) .AND. SL2->(xFilial("SL2") + cOrcam == L2_FILIAL+L2_NUM )
		AAdd( aProdCrd, { SL2->L2_ITEM,;      //Item do Produto
		                  SL2->L2_PRODUTO,;   //Codigo do Produto
		                  SL2->L2_DESCRI,;    //Descricao do Produto
		                  SL2->L2_QUANT,;     //Quantidade de pecas vendidas
		                  SL2->L2_VRUNIT,;    //Valor unitario do produto
		                  SL2->L2_VLRITEM} )  //Valor total da venda do item
	
		SL2->( dbSkip() )
		Loop
	End

	If Len(aParcVda) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Estrutura da array aDadosCrd                                   ³
		//³[1] - Numero do cartao                                         ³
		//³[2] - Numero do CPF                                            ³
		//³[3] - Valor da venda (valor liquido)                           ³
		//³[4] - Juros da venda (%)                                       ³
		//³[5] - Numeros de parcelas                                      ³
		//³[6] - Venda forcada (1-Venda Normal 2-Venda forcada)           ³
		//³[7] - Responsavel pela venda forcada                           ³
		//³[8] - Array com as parcelas para o financiamento               ³
		//³      [1] - Data de vencto                                     ³
		//³      [2] - Valor da parcela                                   ³
		//³      [3] - Forma de pagto                                     ³
		//³      [4] - Administradora financeira                          ³
		//³[9] - Loja que solicitou a transacao                           ³
		//³[10] - Numero do PDV que solicitou a transacao                 ³
		//³[11] - Caixa que solicitou a transacao                         ³
		//³[12] - Numero do Orcamento selecionado                         ³
		//³[13] - Produtos contido na venda atual.                        ³		
		//³      [1] - Item do produto                                    ³
		//³      [2] - Codigo do produto                                  ³
		//³      [3] - Descricao do produto                               ³
		//³      [4] - Quantidade de pecas                                ³
		//³      [5] - Valor unitario do produto                          ³		
		//³      [6] - Valor total do item do produto                     ³	    
		//³[14] - Parcelas de uma venda.                                  ³				
		//³      [1] - Data de vencto                                     ³
		//³      [2] - Valor da parcela                                   ³
		//³      [3] - Forma de pagto                                     ³
		//³      [4] - Administradora                                     ³
		//³      [5] - Numero do cartao / cheque                          ³
		//³      [6] - Agencia - Cheque                                   ³
		//³      [7] - Conta - Cheque                                     ³
		//³      [8] - Rg - Cheque                                        ³
		//³      [9] - Telefone - Cheque                                  ³
		//³      [10] - Valor logico                                      ³
		//³      [11] - Moeda da parcela (localizacoes)                   ³
		//³      [12] - ID para identif.da forma de pagto na operação TEF |
		//³      [13] - Acrescimo financeiro 							  |	
		//³      [14] - Cpf/Cnpj do Cliente				                  ³
		//³[15] - Filial do Caixa que esta sendo utilizado.               ³
		//³[16] - Codigo do cliente                                       ³				
		//³[17] - Loja do cliente                                         ³				
		//³[18] - Nome do usuario                                         ³				
		//³[19] - Condicao de Pagamento                                   ³				
		//³[20] - Modulo que chamou a avaliacao de credito                ³				
		//³[21] - Codigo do vendedor                                      |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosCrd := {}
		aAdd( aDadosCrd, aCrdCliente[2] )													// 01 Numero do cartao
		aAdd( aDadosCrd, aCrdCliente[1] )													// 02 CNPJ/CPF
		aAdd( aDadosCrd, nVlrTotal+ nTotAcres )												// 03 Valor da venda
		aAdd( aDadosCrd, (nVlrAcreTot * 100 / (nVlrTotal-nVlrAcreTot)) )					// 04 Juros da venda
		aAdd( aDadosCrd, Len(aParcVda) )													// 05 Numero de parcelas
		aAdd( aDadosCrd, nTpVenda )															// 06 Venda forcada
		aAdd( aDadosCrd, cRespForcada )														// 07 Responsavel pela venda forcada
		aAdd( aDadosCrd, aClone(aParcCrd) )													// 08 Dados das parcelas [n,1]=Data vencto [n,2]=Valor da parcela [n,3]=Forma de pagto
		aAdd( aDadosCrd, SM0->M0_CODIGO+"-"+FWGETCODFILIAL+"-"+Alltrim(SM0->M0_NOME)  )	// 09 Loja da venda
		aAdd( aDadosCrd, LjGetStation("LG_PDV"))											// 10 PDV
		aAdd( aDadosCrd, xNumCaixa() )														// 11 Caixa
		aAdd( aDadosCrd, cOrcam )															// 12 Num. do orcamento
		aAdd( aDadosCrd, aClone(aProdCrd) )													// 13 Produtos selecionados numa venda
		aAdd( aDadosCrd, aClone(aParcVda) )													// 14 Parcelas de uma venda
		aAdd( aDadosCrd, FWGETCODFILIAL )													// 15 Filial do Caixa que esta sendo utilizado 	
		aAdd( aDadosCrd, cCliente )															// 16 Codigo do cliente
		aAdd( aDadosCrd, cLojaCli )															// 17 Loja do cliente  
		aAdd( aDadosCrd, cUserName )														// 18 Nome do usuario		
		aAdd( aDadosCrd, cItemCond )												  		// 19 Condicao de Pagamento
		aAdd( aDadosCrd, "FRT"     )												  		// 20 Modulo chamador		
		aAdd( aDadosCrd, cVendLoja )												  		// 21 Codigo do vendedor
	    
		aRetCrd := aClone(CrdxVenda( "1"   	,@aDadosCrd  	, Nil   , .T.  ,;
		                              Nil   ,"43" 			, Nil	, @aRecCrd))
		
		//Verifica se eh venda financiada
		If Len(aDadosCrd[8]) > 0
           //O array recebe as parcelas que foram financiadas
		   aParcCrd:= aClone(aDadosCrd[8])
		   If !aRetCrd[5]
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³A liberacao do credito foi confirmada                                   ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  lVoltar 	  := .F.
			  lTransCrd   := .T.
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³Alimenta as variaveis referente aos dados do cliente                    ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  // Verifica se a venda foi off-line 
			  If aRetCrd[1] == 2 
				 lForcada   := .T.
				 If HasTemplate("DRO") 
				  	If Empty(cCliente + cLojaCli)
				 		cCliente	:= SuperGetMV("MV_CLIPAD")		
				 		cLojaCli	:= SuperGetMV("MV_LOJAPAD")
				 	EndIf
				 Else
				 	cCliente	:= SuperGetMV("MV_CLIPAD")		
				 	cLojaCli	:= SuperGetMV("MV_LOJAPAD")
				 EndIf
			  Else
				 cCliente	:= aDadosCrd[16]
				 cLojaCli	:= aDadosCrd[17]
			  EndIf
		   Else
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³A liberacao do credito nao foi confirmada                               ³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		      cCliente	   := aDadosCrd[16]
			  cLojaCli	   := aDadosCrd[17]
			  lVoltar 	   := .T.
			  lTransCrd    := .F.
		   EndIf

		   //[1]-CPF [2]-Numero do Cartao Private Label
		   aCrdCliente[1]  := aDadosCrd[2]  		
		   aCrdCliente[2]  := aDadosCrd[1]  				
		   cContrato 	   := aRetCrd[4]		
		   If !Empty(cContrato) .AND. Ascan(aContratos,{|x| Trim(x) == Trim(cContrato)}) == 0
		      Aadd(aContratos,cContrato)
		   EndIf
		Else
           cContrato    := Space(TamSx3("MAH_CONTRA")[1])		   
		EndIf   
	EndIf	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a transacao TEF                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (lUsaTef .AND. ctipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO+";"+TEF_CLISITEF+";"+TEF_CENTROPAG) .AND. ;
    (!CrdxInt() .OR. (CrdxInt() .AND. (aRetCrd[1] == 0 .OR. aRetCrd[1] == 2)))
	lTefOk 		:= .F.
	lRet   		:= (nRet = 0)
	aParcTef 	:= {}
	
	//ATENCAO VERIFICAR O SIGACRD
	If cTipTef == TEF_CLISITEF .OR. cTipTef == TEF_CENTROPAG	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponte de Entrada de Templates para a rotina do PBM Vidalink.  ³
	//³Informa ao VidaLink os produto e quantidades vendidas.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lDroVLVent
			aRet := ExecTemplate("DroVLVen",.F.,.F.,{nVidaLink,aVidaLinkC,aVidaLinkD})
			nVidaLink  := aRet[1]    
			aVidaLinkC := aClone(aRet[2])                          
			aVidaLinkD := aClone(aRet[3])    
		EndIf
		//Pegando os dados totalizados de cartões a serem enviados para a transacao TEF
		For nJ := 1 To Len(aPgtosSint)
			If AllTrim(aPgtosSint[nJ][1]) $ _FORMATEF

				//Verica o valor da primeira parcela a ser enviada para a transação TEF
				nPosTEF 	:= Ascan(aParcelas,{|x| AllTrim(x[3])+AllTrim(x[12]) == AllTrim(aPgtosSint[nJ][1])+AllTrim(aPgtosSint[nJ][4]) } )
				nVlrEntrada := If(nPosTEF>0,aParcelas[nPosTEF][2],0)

		        Aadd(aParcTEF,{ aPgtosSint[nJ][5],;											//Data
			        		    Val(StrTran(StrTran(aPgtosSint[nJ][3],",",""),".",""))/100,;	//Valor
			        		    aPgtosSint[nJ][1],;											//Forma
			        		    aPgtosSint[nJ][4],;											//ID para identificação da forma de pagamento na operação TEF
			        		    aPgtosSint[nJ][2],;											//Qtde de Parcelas
								nVlrEntrada,;												//Valor Entrada
								{Space(03),Space(3),Space(04),Space(10),Space(07),Space(15),Space(15)} , ; // //Dados do Cheque  
								aPgtosSint[nJ][6][5]}) 
											        		    
				lCartao := .T.
			EndIf
		Next nJ
		//Se a estação utilizar consulta de cheques pegar os dados analíticos de todos os cheques a serem consultados
		If At("S",LjGetStation("TEFCONS")) <> 0	
			For nJ := 1 To Len(aParcelas)
				If AllTrim(aParcelas[nJ][3]) == cSimbCheq
			        Aadd(aParcTEF,{ aParcelas[nJ][1],;										//Data
				        		    aParcelas[nJ][2],;										//Valor
				        		    aParcelas[nJ][3],;										//Forma
				        		    aParcelas[nJ][12],;										//ID para identificação da forma de pagamento na operação TEF
									1,;														//Qtde de parcelas
									0,;
		    	    		    	{Space(03),aParcelas[nJ][4],aParcelas[nJ][6],aParcelas[nJ][7],aParcelas[nJ][5],Space(15),Space(15)}})	//Dados do Cheque
					lCartao := .T.
				EndIf		    	    		    	
			Next nJ
	    EndIf
	Else
		For nJ := 1 To Len(aParcelas)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se houver integracao com o SigaCrd verifica se a parcela jah foi enviada ³
			//³ para o financiamento (se estah no array aParcCrd)                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CrdXInt()
				If aScan( aParcCrd, {|x| x[1]==aParcelas[nJ][1] .AND. x[2]==aParcelas[nJ][2] .AND. x[3]==aParcelas[nJ][3] .AND. x[4]==aParcelas[nJ][4] } ) == 0
					If AllTrim(aParcelas[nJ][3]) $ _FORMATEF .OR. (AllTrim(aParcelas[nJ][3]) == cSimbCheq .AND. At("S",LjGetStation("TEFCONS")) <> 0)
						If lUsaTef .AND. Iif(AllTrim(aParcelas[nJ][3]) $ _FORMATEF, lTefMult, .T.)
							If Alltrim(aParcelas[nJ][3]) == cSimbCheq
								Aadd(aParcTEF, {aParcelas[nJ][1], aParcelas[nJ][2], aParcelas[nJ][3], aParcelas[nJ][5], aParcelas[nJ][4], aParcelas[nJ][6], aParcelas[nJ][7], nJ})
												//Data Pgto     , Valor          , Forma          , Nº do Cheque   , Banco    	   , Agencia        , Conta          ,Posição no array aParcelas
							Else
								Aadd(aParcTEF, {aParcelas[nJ][1], aParcelas[nJ][2], aParcelas[nJ][3], aParcelas[nJ][4], nJ, aParcelas[nJ][12] })
												//Data Pgto     , Valor          , Forma          , Adm ou Banco   , Posicao , ID para TEFMULT
												//																	  array
							EndIf
						Else
							aadd(aParcTef,aParcelas[nJ])
						EndIf
						lCartao := .T.
					EndIf
				Endif
			Else
				If AllTrim(aParcelas[nJ][3]) $ _FORMATEF .OR. (AllTrim(aParcelas[nJ][3]) == cSimbCheq .AND. At("S",LjGetStation("TEFCONS"))<>0)
					If lUsaTef .AND. Iif(AllTrim(aParcelas[nJ][3]) $ _FORMATEF, lTefMult, .T.)
						If Alltrim(aParcelas[nJ][3]) == cSimbCheq
							Aadd(aParcTEF, {aParcelas[nJ][1], aParcelas[nJ][2], aParcelas[nJ][3], aParcelas[nJ][5], aParcelas[nJ][4], aParcelas[nJ][6], aParcelas[nJ][7], nJ})
							               //Data Pgto     , Valor           , Forma           , Nº do Cheque    , Banco    	   , Agencia        , Conta          ,Posição no array aParcelas
						Else
							Aadd(aParcTEF, {aParcelas[nJ][1], aParcelas[nJ][2], aParcelas[nJ][3], aParcelas[nJ][4], nJ, aParcelas[nJ][12] })
										  //Data Pgto       , Valor          , Forma           , Adm ou Banco   , Posicao , ID para TEFMULT
										  //																	   array
						EndIf
					Else
						Aadd(aParcTef,aParcelas[nJ])
					EndIf
					lCartao := .T.
				EndIf
			Endif
		Next nJ
	EndIf
	
	If lUsaTef .AND. lCartao
		
		If cTipTef == TEF_CLISITEF
			//Pega o numero do cupom para inicializar a transacao de tef
			cSeqTrans := StrZero(Val(FR271PegNuCup()), TamSx3("LG_COO") [1], 0)
			//Verifica se a impressora retornou o numero do cupom
			If Empty(cSeqTrans)
				FRTSetKey(aKey)
				//"A impressora não retornou o número do cupom para inicializar a transação de tef."
				//"Por favor, tente finalizar a venda novamente."
				Alert(STR0058 + Chr(10) + Chr(13) + STR0059) 
				Return .F.
			EndIf
			oTEF:Operacoes( "V"      , aParcTef , @lTEFPendCS, @aTefBKPCS ,;
						    cSeqTrans, @aFormCtrl, @aPgtos   , @aPgtosSint,; 
						    @oPgtos  , @oPgtosSint)
			LJTEFConfRW( cGetCliDir + "CLISITEF."+StrZero(oTEF:nIDTermina,3), .T., oTEF:cCupom, oTEF:cData,;
						 oTEF:cHora )

            // Atualiza as variaveis de controle conforme operacao TEF.
			lTefOk	:= oTef:lTefOk
			lRet	:= oTef:lTefOk

			//Funcao de tratamento do retorno do SITEF para identificacao das administradoras utilizadas (bandeiras)
			If lTefOk .And. lRet .And. lSelAdm
				FR271AdmFin(@aPgtos,@aParcelas,@aTpAdms,@oTEF,@nMoedaCor)
			EndIf
			If !lTefMult
				lTefPendCS 	:= lTefOK
			EndIf
			If lTefOk
				If !lMVTELAFIN
					// Ordenado por ID
					Asort(aPgtos,,,{ |x,y| X[12] < Y[12]})
					nI := 1
					For nX := 1 To Len(oTef:aRetCartao)
						If !Empty(oTef:aRetCartao[nX]:cHoraTrans)
							cAdminis := LJ7ConfAdm( aPgtos[nX][4], oTef:aRetCartao[nX]:cDescAdm, @lSemrede,aPgtos[nX][3] )
							If Empty( cAdminis )
								HELP( " ", 1, "SEMINSTITU" )
								// ### "Administradora: " ### ". Efetue o cadastro da Administradora no arquivo SAE e salve esta venda como Orçamento."
									MsgInfo(STR0026 + TRIM(oTef:aRetCartao[nX]:cDescAdm) + STR0027)
									lVldTef := .T.
							Else
								cIdCartao := aPgtos[nX][12]
								While nI <= Len(aPgtos) .AND. aPgtos[nI][12] == cIdCartao .AND. aPgtos[nI][3] $ _FORMATEF
									aPgtos[nI][4]:= cAdminis
									++nI
								End
							Endif
						Endif
					Next       				
					// Volto a ordem que estava anteriormente
					Asort(aPgtos,,,{ |x,y| X[3] > Y[3]})
					If lSemRede
						oTEF:FinalTrn(0)
					EndIf
				EndIf
				If !lTefMult
					If lSemRede .AND. lTefPendCS
						lTefPendCS := .F.
						aTefBKP := {}
						lVoltar := .T.
					EndIf
				Else
					lVoltar := lSemRede
				EndIf
			EndIf
		ElseIf cTipTEF == TEF_CENTROPAG .AND. cPaisLoc == "MEX" 
			oTef:Operacoes(aParcTef)
			lTefOk := oTef:lTefOk										
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui do array aParcTEF as transacoes que jah foram realizadas e estao   ³
			//³ pendentes no servidor TEF, procedimento adotado quando rejeita a segunda  ³
			//³ transacao TEF  															  ³			
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			lTemTEFPend  := .F.	
			If lTefMult .AND. cMV_TEFPEND $ "1|2"
			   aBckParcTEF  := AClone(aParcTEF)
		       For nX := 1 to LEN(aTEFPend)
		          nPosTEFDados  := FR271ISeekParc( nX  ,aTEFPend )
			      If nPosTEFDados > 0
			         ADEL(aParcTef, nPosTEFDados)         
			         ASIZE(aParcTef, LEN(aParcTef) - 1)
			         lTemTEFPend  := .T.
		          EndIf
		       Next nX
		    EndIf 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		      
			//³ Chama a funcao LOJA010T apenas se houver transacao que ainda nao foi rea- ³						
			//³ lizada. Se MV_TEFPEND = "0", entra nesta condicao porque lTemTEFPend = .F.³									
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				    
		    If !lTemTEFPend .OR. LEN(aParcTEF) > 0
			lTefOk := 	LOJA010T(	"V"				, NIL		, aParcTef    	, NIL         	,;
			   						NIL				, NIL		, @lTemTEFPend	, @lAbandonaTEF	,;
			                       	Nil 			, Nil		, Nil			, @lSemRede		,;
			                       	@cOrcamen	 ) 
			                       				   
			   // Se tiver Tef pendente segue normalmente, 
			   // isso significa que conseguiu fazer a primeira transação.
               lRet := lTemTEFPend
				
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³Acrescentar a transacao anteriomente aprovada no array aTEFMult³
			   //³para que seja confirmada posteriormente. Deve ser colocado na  ³
			   //³ordem em que foi realizada a transacao						 ³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   If lTefOk .AND. lTemTEFPend .AND. lTefMult
			      For nX := 1 to LEN(aBckTEFMult)
	                 aAdd(aTEFMult,{})
					 aIns(aTEFMult,nX)
					 aTEFMult[nX] := Array(11)					 
					 For nY := 1 to LEN(aBckTEFMult[nX])
					    If ValType(aBckTEFMult[nX][nY]) <> "A"
					       aTEFMult[nX][nY] := aBckTEFMult[nX][nY]
					    Else 
					       aTEFMult[nX][nY] := AClone(aBckTEFMult[nX][nY])
					    EndIf   
					 Next nY
			      Next nX                     
			   EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		      
			//³ Se ha transacao TEF pendente(lTemTEFPend = .T.) e a transacao reprovada   ³						
			//³ foi substituida por uma parcela que nao use TEF(dinheiro, cheque etc.)    ³									
			//³ volta o backup em aTefMult e aParcTEF para que a transacao aprovada seja  ³												
			//³ confirmada																  ³															
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				    			   
			ElseIf lTefMult .AND. cMV_TEFPEND $ "1|2"
			   lTefOk  := .T.   
			   aTEFMult  := AClone(aBckTEFMult)
			   aParcTEF  := AClone(aBckParcTEF)
			EndIf   
		EndIf
		
		If !Valtype(lTefOk ) == "L"
			lTefOk := .F.
		ElseIf !lTefOk
			If cTipTef <> TEF_CLISITEF
			
				If cMV_TEFPEND $ "1|2"
					//Foi colocado um parâmetro para determinar se o cliente utiliza ou não esta pergunta
					If !SuperGetMV("MV_TEFMANU", ,.T.)
						lRet 	:= .F.
					Else
						If lSemrede
							lRet := .F.
						Else
							//"Continua Manualmente?"
							If ( lRet := LojaOk(STR0006) )
								lCancelaTEF  := .F.
								lVerTEFPend  := .T.
							EndIf
						EndIf
					EndIf
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Permite a selecao de nova forma de pagamento ou cancela todas caso alguma³
				//³transacao TEF tenha sido reprovada                                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    If lTefMult .AND. cMV_TEFPEND $ "1|2" .AND. !lAbandonaTEF .AND. lTemTEFPend 	//1 = Digita nova forma de pagamento; 2 = Pergunta ao Caixa 
			        If IIf(cMV_TEFPEND == "2",Aviso(STR0002,STR0014 + CRLF + ; 				//"Atenção", "Selecione a opção desejada:"		 
			                                        STR0028 + CRLF + ;							//"Modificar - altera a parcela atual"
			                                        STR0029,;									//"Cancelar - cancela todas as transações TEF desta venda"                                 
			                                        {STR0030,STR0031}) == 1,.T.)				//"Modificar", "Cancelar" 

			           lCancelaTEF  := .F.
			           lVerTEFPend  := .T.
			           For nX := 1 to Len(aTEFMult)
			              nPosTEFDados  := 0			              
						  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						  //³[8] - Resultado da transacao -> Verifica se foi reprovada³
						  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			              If !aTEFMult[nX][8]
			                 nPosTEFDados  := FR271ISeekParc( nX  ,aTEFMult )
			                 If nPosTEFDados > 0
			                    nPosParcelas  := 0
			                    If LEN(aParcTEF[nPosTEFDados]) == 6       //Cartao
			                       nPosParcelas  := aParcTEF[nPosTEFDados][5]  //Posicao no array aParcelas 
			                    ElseIf LEN(aParcTEF[nPosTEFDados]) == 8   //Cheque
			                       nPosParcelas  := aParcTEF[nPosTEFDados][8]  //Posicao no array aParcelas
			                    EndIf
			                    If nPosParcelas > 0
			                    	If !lRet
				                    	FR271INovoPgto( nPosParcelas	, @oFimVenda	, @oPgtos		, @oPgtosSint	,;
				                    				 	@aPgtos	 		, @aPgtosSint	, @aBckTEFMult	, @nMoedaCor	,;
				                    				 	@aFormCtrl		, @aTefMult		, @aParcelas	, @oPgtosAna	,;
				                    				 	@nTxJuros		, @aMoeda		, @lVendaRapida	, @nValorBase	,;
				                    				 	@nTaxaMoeda	 )
				                    EndIf
			                       Exit
			                    EndIf
			                 EndIf
			              Else
						     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						     //³Alimenta com as transacoes realizadas mas pendentes, que devem ser confirmadas posteriormente³
						     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						     If Ascan(aTEFPend,{|x| x[1] == aTEFMult[nX][1] .AND. x[2] == aTEFMult[nX][2]}) == 0
			                    AADD(aTEFPend,{aTEFMult[nX][1], aTEFMult[nX][2]})
			                    			                    			                                                    
			                    AADD(aBckTEFMult,{aTEFMult[nX][1], aTEFMult[nX][2], aTEFMult[nX][3], ;
 			                                      aTEFMult[nX][4], aTEFMult[nX][5], aTEFMult[nX][6], ;
			                                      aTEFMult[nX][7], aTEFMult[nX][8], aTEFMult[nX][9], ;
			                                      aTEFMult[nX][10], aTEFMult[nX][11] })
			                 EndIf                        
			              EndIf
			           Next nX
			        Else
			           lCancelaTEF   := .T.
			        EndIf
			    EndIf    
			    If lCancelaTEF
					//HOMOLOGACAO: Enviar o desfazimento da operação TEF para impedir transações pendentes no Sitef
					If TEF_lEnvDF()
						If LOJA010T("F"   			, "D"   	, NIL   		, NIL	,;
						            NIL   			, NIL   	, NIL   		, NIL	,;     
						            Nil				, NIL		, NIL			, NIL	,;	
						            @cOrcamen	)
					           						            
							MsgAlert(STR0015) 	//"Transação TEF cancelada!"
						EndIf
						//Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar enviei o desfazimento, respeito as versoes anteriores do Sitef
					ElseIf !(SuperGetMV("MV_TEFVERS") == "03.00") .OR. lTefMult
						If LOJA010T("F"    			, "N"   	, NIL   		, NIL	,;	//Antigamente esta função nao retornava verdadeiro ou falso
						             NIL   			, NIL   	, NIL   		, NIL	,;
						             Nil			, NIL		, NIL			, NIL	,;	
						             @cOrcamen	) 
						
							MsgAlert(STR0015) 	//"Transação TEF cancelada!"
						EndIf
					EndIf
			    EndIf
			Endif
		EndIf
		
		If !lTefOk
			If cMV_TEFPEND == "0" .OR. cTipTEF == TEF_CLISITEF
				//Foi colocado um parâmetro para determinar se o cliente utiliza ou não esta pergunta
				If !SuperGetMV("MV_TEFMANU", ,.T.)
					lRet 	:= .F.
				Else
					If lSemRede
						lRet := .F.
					Else
						//"Continua Manualmente?"
						lRet := LojaOk(STR0006)
						lTefManual := lRet
					EndIf
				EndIf
			Else
				If cTipTef <> TEF_CLISITEF
					lTefOk := .T.
				EndIf
			EndIf
			
			If lUsaDisplay
				If lRet
					DisplayEnv(StatDisplay(), "1C" + STR0016 )         //"Encerrando Venda"
					DisplayEnv(StatDisplay(), "2C" + " ")
				Else
					DisplayEnv(StatDisplay(), "1E"  + STR0017 + Str(nVlrTotal,8,2) + " " + STR0019 + " 0,00"  )         //"Total: "    ""Saldo: ""
					DisplayEnv(StatDisplay(), "2C"  + STR0018 )         //"PRESSIONE <F9> P/ FECHAR A VENDA"
				EndIf
			EndIf

			lVoltar := !lRet
		EndIf
	EndIf
EndIf

If lVoltar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	Return(.F.)
EndIf

//O tratamento de troco, para paises outros paise, é realizado através da
//função LjCalcTrc, pois devem ser consideradas múltiplas moedas
If (cPaisLoc <> "BRA") .AND. SuperGetMV("MV_LJTRLOC",,.F.)
	//PE que retorna para quais formas de pagamento pode ser gerado troco. 
 	If ExistBlock("FORMSTRC")
		aAux := ExecBlock("FORMSTRC",.F.,.F.)
	Else
		//Caso nao exista o PE FORMSTRC podera ser gerado troco para todas 
		//as moedas mais cheque
	    aAux := {SuperGetMV("MV_SIMB1")}
	    For nI := 2 To MoedFin()
	    	Aadd(aAux,&("MV_SIMB"+STR(nI,1)))
	    Next nI
	   	Aadd(aAux,cSimbCheq)
	EndIf
	
	For nI := 1 To Len(aParcelas)
		If Ascan(aAux,{|x| Trim(x) == Trim(aParcelas[nI][3])}) > 0
			nValRec += Round(xMoeda(aParcelas[nI][2],aParcelas[nI][11],nMoedaCor,dDataBase,nDecimais+1,,nTaxaMoeda),nDecimais)
		EndIf
	Next nI              
	//So executa a rotina de troco localizada caso tenha ocorrido recebimento em
	//alguma forma valida para calculo do troco...
	If nValRec > 0               
	   //Se apenas uma moeda esta ativa e o parametro MV_LJTRAUT esta setado para .T.
	   //preenche o troco automaticamente sem mostrar a tela de troco ao usuario
	   If Len(aMoeda) == 1 .AND. SuperGetMV("MV_LJTRAUT",,.T.)  
	      nTroco 	:= Round(Abs(nValRec-nVlrBruto),nDecimais) 
	      lTrocoPad := If(nTroco > 0,.F.,lTrocoPad)
	      aTroco 	:= {{nTroco,nTroco,0,nMoedaCor}}
	   Else
		  aTroco := LjCalcTrc("FRONT"	,nValRec,nVlrBruto	,NIL 	,;
		  						NIL		, NIL	, NIL 		,aDadosJur)
	      If ValType(aTroco) == "L"
		     If !aTroco
			    If lDinheiro
				   nDinheiro := 0
			    Else
				   nVales:= 0
			    EndIf
	
			    cRetorno := ' '
			    If IFStatus(nHdlECF, '5', @cRetorno ) == 7	// Verifica se tem cupom aberto.
				   lVoltar := .T.
			    EndIf
		     EndIf
	      Else
		     AEval(aTroco,{|x,y| nTroco += xMoeda(	aTroco[y][02],	aTroco[y][04],	nMoedaCor,	dDataBase,;
		     										MsDecimais(	aTroco[y][04])+1	,	,nTaxaMoeda)})
		     nTroco		:= Round(nTroco,nDecimais)
		     nEntrada	-= nTroco
             If nTroco > 0
             	lTrocoPad := .F.
             EndIf
	      EndIf		  
	   EndIf	  
	Else
	   For nI := 1 To MoedFin() 
		  AAdd(aTroco,{0,0,0,nI})	
	   Next nI
	   nTroco  := 0
	EndIf    
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houver integracao com o CRD e a venda tiver sido bloqueada,³ 
//³ volta para a tela da venda, sem finalizar.		    		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CrdxInt()
	If !lTransCrd .AND. lVoltar
		FRTSetKey(aKey)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----ÄÄ¿
		//³ Release 11.5 - Reinicializa variaveis de cartao fidelidade	  |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----ÄÙ
		If lLjcFid .AND. Fa271aGrcf ()
			LaFunhDelS ()
			Fa271aSrcf (.F.)
			Fa271aSpfw (.F.)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Controle de Formularios ³
		//³Zerar RECNO da especie de documento    ³
		//³fiscal escolhida no inicio da venda.   ³
		//³Paises:Chile/Colombia - F1CHI		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
		If lCFolLocR5
			FaZerRecFo()
			cDoc := ""
		EndIf
				
		Return(.F.)
	Endif
Endif   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso tenha escolhido Dinheiro Solicita a digitacao do Troco ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (lDinheiro .OR. nVales > 0) .AND. nTroco == 0 .AND. Iif(cPaisLoc <> "BRA",lTrocoPad .AND. ValType(aTroco) <> "L",.T.)

    // PE que retorna para quais formas de pagamento pode ser gerado troco.
	If lFrtTroco
		lGerTroco := ExecBlock("FRTTROCO", .F.,.F., {lDinheiro, nVales, aPgtos})
		If ValType(lGerTroco) <> "L" // Garante que o P.E. retornou um valor logico.
			lGerTroco := .T.					
		EndIf  
	Endif	                                                

    If lGerTroco
		uRet :=  LjxDGetTroco(	GetWndDefault()	, lDinheiro	, nDinMoedaCor	, nDinheiro	,;
								nVales			, nTroco	, lUsaDisplay)
		If ValType(uRet) == "L"
			If !uRet
				If lDinheiro
					nDinheiro := 0
				Else
					nVales:= 0
				EndIf
			
				cRetorno := ' '
				If IFStatus(nHdlECF, '5', @cRetorno ) == 7 .OR. lRecebe	// Verifica se tem cupom aberto.
					lVoltar := .T.
				EndIf
			EndIf	
		Else
			nTroco   := uRet
		EndIf
	Endif	
EndIf

If lVoltar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	Return(.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso possua Troco, eh adicionado ao valor da respectiva moeda. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA"
	lTrocoAux := lTrocoPad
Else
	lTrocoAux := .T.
Endif	

If (cPaisLoc == "BRA") .OR. !(SuperGetMV("MV_LJTRLOC",,.F.)) .OR. lTrocoAux
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Le as formas de pagamento da venda efetuada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 To Len(aFormPag)
		If aTotForm[nCont] > 0
			If aFormPag[nCont][2] == cSimbCor	// Dinheiro
				aTotForm[nCont] += nTroco                 
			ElseIf aFormPag[nCont][2] == "VA" // Vales
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³A agregacao do troco ao valor total da condicao de pagamento³
				//³so podera ser feita caso seja diferente de Dinheiro, o campo³
				//³L1_TROCO1 nao esteja cadastro na base de dados e o          ³
				//³parametro MV_LJTROCO esteja com F (false)                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lDinheiro .AND. !( SL1->( FieldPos( "L1_TROCO1" ) ) > 0 .AND. SuperGetMV( "MV_LJTROCO", ,.F. ) )
					aTotForm[nCont] += nTroco
				Endif
			Endif
		Endif
	Next nCont
Endif

If !lTouch
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe a imagem FRTWIN , caso nao possua apresenta a LOJAWIN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oFotoProd:ExistBmp("FRTWIN")
		cFotoProd := "FRTWIN"				
	EndIf	
	If oFotoProd:cBMPFile <> cFotoProd
		ShowBitMap(oFotoProd,cFotoProd)
	EndIf
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta utilizando NCC na venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lFrontNCC
 	If Frt060Ret("NCC_USADA") > 0
		oCupom:AppendText((STR0032 + Trans(abs(Frt060Ret("NCC_USADA")),PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13)) // "   A B A T. C R E D I T O"
 		nValCredito	:= Abs(Frt060Ret("NCC_USADA") - Frt060Ret("NCC_GERADA"))
 		nVlrTMsg := (nVlrTotal + nValCredito )
	Else
   		nVlrTMsg := nVlrTotal
	EndIf
Else
	nVlrTMsg := nVlrTotal
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma o Juros da Administradora ao array aDadosJur[1]  ³
//³Esse array e utilizado para impressao do acrescimo qdo³
//³nao for Brasil                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aTxJurAdm) > 0
	If (lMvLJurCc) .AND. (aTxJurAdm[1] > 0) .AND. (cPaisLoc <> "BRA")
		aDadosJur[1] += aTxJurAdm[3]
	EndIf                
EndIf

If nVlrTMsg > (nVlrBruto + nValCredito)
	oCupom :AppendText((STR0007+Trans(If(cPaisLoc=="BRA",nVlrTMsg-nVlrBruto,aDadosJur[1]),PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     A C R E S C I M O   "
	lSubTot := .T.
ElseIf nVlrTMsg < nVlrBruto .AND. !Frt060Ret("NCC_MENOR")
	oCupom:AppendText((STR0008+Trans(If(cPaisLoc=="BRA",nVlrBruto-nVlrTMsg,aDadosJur[9]),PesqPict("SL1","L1_VLRTOT",14,nMoedaCor)))	+ chr(10) + chr(13)) // "     D E S C O N T O     "
	lSubTot := .T.
EndIf

If lSubTot .AND. (cPaisLoc <> "BRA")
	AEval(aImpsSL1,{|x,y| nTotImp += aImpsSl1[y][3]})
	oCupom:AppendText((FRT_SEPARATOR) + chr(10) + chr(13))
	oCupom:AppendText((STR0005+Trans(nVlrTotal-nTotImp,PesqPict("SL2", "L2_VLRITEM", 13,nMoedaCor))) + chr(10) + chr(13))  //"     S U B T O T A L      "	
	aAreaSFB := SFB->(GetArea())
	SFB->(DbSetOrder(1))
	For nI := 1 To Len(aImpsSL1)
		SFB->(DbSeek(xFilial("SFB")+aImpsSL1[nI][1]))
		oCupom:AppendText((Space(05)+SubStr(SFB->FB_DESCR,1,10)+Space(11)+Trans(aImpsSL1[nI][3],PesqPict("SL1",aImpsSL1[nI][2],13,nMoedaCor))) + chr(10) + chr(13))
	Next nI
	RestArea(aAreaSFB)
	nTotImp := 0
EndIf
oCupom:AppendText((FRT_SEPARATOR) + chr(10) + chr(13))
If Frt060Ret("NCC_MENOR")
 	oCupom:AppendText((STR0009+Trans(nVlrTMsg,PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     T O T A L           "
Else
	oCupom:AppendText((STR0009+Trans(nVlrTotal,PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     T O T A L           "
Endif  

nX := 0

For nI := 1 To Len(aFormPag)
	If aTotForm[nI] > 0
		If lUsaTef .AND. cTipTef == TEF_CLISITEF
			If !(Upper(aFormPag[nI, 2]) $ _FORMATEF) .OR. !lTefOk .OR. !lUsaTef
				oCupom:AppendText(("     "+PadR(aFormPag[nI, 3], 20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))
			Else
				++nX
				If nLjpagto==1
					oCupom:AppendText(("     "+PadR(AllTrim(Upper(RetDescri(oTef:aRetCartao[nX]:cForma))) ,20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))	
			    Else
					oCupom:AppendText(("     "+PadR(oTef:aRetCartao[nX]:cDescadm, 20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))
				EndIf
			EndIf
		Else
			If !(Upper(aFormPag[nI, 2]) $ _FORMATEF) .OR. !lTefOk .OR. !lUsaTef
				oCupom :AppendText(("     "+PadR(aFormPag[nI, 3], 20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))
			Else
				++nX
				If nLjpagto==1
					oCupom:AppendText(("     "+PadR(Upper(aFormPag[nI][3]),20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))
				Else
					If lTefMult
						oCupom:AppendText(("     "+PadR(aTefMult[nI][7][1][8], 20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))
					Else
						oCupom:AppendText(("     "+PadR(aTefDados[nI, 8], 20)+Trans(aTotForm[nI],PesqPict("SE1","E1_VALOR",14,nMoedaCor))) + chr(10) + chr(13))
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Next nI

// Realiza o calculo do troco para as diferentes condicoes de pagamento F5
If lMvLjTroco .AND. cItemCond <> "CN" 
	For nCtd := 1 to Len(aPgtos)
		nTotReceb +=  aPgtos[nCtd][2]
	Next nCtd
	If nTotReceb > nVlrTotal    
		nTroco  := nTotReceb - nVlrTotal
		nTroco2 := nTroco
	EndIf
EndIf 
		
oCupom :AppendText((chr(10) + chr(13)))
If lFrontNCC .AND. Frt060Ret("NCC_MENOR")
	If (cPaisLoc == "BRA") .OR. If(cPaisLoc <> "BRA",lTrocoPad,.T.)
		oCupom:AppendText((STR0010+Trans(nVlrTMsg+nTroco,PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13)) 	// "     VALOR RECEBIDO      "
	ElseIf (cPaisLoc <> "BRA") .AND. SuperGetMV("MV_LJTRLOC",,.F.) 
		nPos := AScan(aTroco, {|x| x[4]==nMoedaCor})
		oCupom:AppendText((STR0010+Trans(nVlrTMsg+aTroco[nPos][01],PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     VALOR RECEBIDO      "
	EndIf
Else
	If (cPaisLoc == "BRA") .OR. If(cPaisLoc <> "BRA",lTrocoPad,.T.)
		oCupom:AppendText((STR0010+Trans(nVlrTotal+nTroco,PesqPict("SL1","L1_VLRTOT",14,nMoedaCor)))	 + chr(10) + chr(13)) // "     VALOR RECEBIDO      "
	ElseIf (cPaisLoc <> "BRA") .AND. SuperGetMV("MV_LJTRLOC",,.F.) 
		nPos := AScan(aTroco, {|x| x[4]==nMoedaCor})
		oCupom:AppendText((STR0010+Trans(nVlrTotal+aTroco[nPos][01],PesqPict("SL1","L1_VLRTOT",14,nMoedaCor)))+ chr(10) + chr(13))	// "     VALOR RECEBIDO      "
	EndIf
Endif

If nTPCompNCC  == 4 .AND. Abs(Frt060Ret("NCC_USADA")) > nVlrTotal
	nTroco  := nTroco2 := Abs(Frt060Ret("NCC_USADA")) - (nVlrTotal + ( Abs(Frt060Ret("NCC_USADA") - Frt060Ret("NCC_GERADA") ) ) )
EndIf
If nTroco > 0 
	oCupom:AppendText((STR0011+Transform(nTroco,PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "          TROCO          "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibir Mensagem de Troco no Display ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgDisplay(7, {nTroco})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacoes		                                                     ³
//³                                                                                      ³
//³Validar o numero/serie do formulario escolhido pelo usuario no inicio da venda.  	 ³
//³Caso o usuario nao tenha feito, utilizar a serie informada no parametro MV_LOJANF.    ³
//³Se o parametro estiver vazio, exibir a tela para que usuario escolha a serie desejada ³
//³direto da tabela 01(Series de notas fiscais) do SX5.                                  ³
//³                                                                                      ³
//³Paises: Chile/Colombia - F1CHI/F2CHI                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	GetRpoRelease ("R5") .AND.	cPaisLoc$"CHI|COL"
	
	LjxDadosFo (FaGetRecFo(),NIL,NIL,NIL,@cSerieFo) 
	
	If Empty(cSerieFo)
		cSerieFo := PadR(If(SubStr(cLojaNF,1,1)=="&",&(SubStr(cLojaNF,2,Len(cLojaNF))),cLojaNF), nTamSerie)		
	EndIf		
	
	nMaxItens := SuperGetMv("MV_SER"+cSerieFo,.F.,SuperGetMv("MV_NUMITEN"))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula a quantidade de notas a serem geradas   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTotItens > nMaxItens
		nQtdeNotas := Int(nTotItens / nMaxItens) + If(Mod(nTotItens,nMaxItens) > 0,1,0)
	Else                                                           
		nQtdeNotas := 1
	EndIf							
        
	If LjxDNota(cSerieFo	,2		,.F.	,nQtdeNotas,;
				@aNumPed	,cDoc 	, NIL	, NIL, ;
              		NIL     ,NIL    , NIL   , .F., ;
              		NIL		,NIL	, cDocFo)  	
		
		cDoc := aNumPed[1][2]		
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizando o SL2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		nItens := 0
		DbSelectArea("SL2")
		If DbSeek(xFilial("SL2")+SL1->L1_NUM)
			While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM .AND. !SL2->(EOF())				
				aSL2 := {	{	"L2_DOC"	, SL1->L1_DOC     },;
							{	"L2_SERIE"	, SL1->L1_SERIE   }}							
				FR271BGeraSL("SL2", aSL2, .F.)
				SL2->(DbSkip())
			End
	    EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incluir nota e serie no array aBreakNota para controle de quebra de nota ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SL2")
		If DbSeek(xFilial("SL2")+SL1->L1_NUM)			
			nX:= 1
			While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM .AND. !SL2->(EOF())				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se ja atingiu o numero maximo de itens, pula para a proxima factura³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				If nX <= Len(aNumPed)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adicionar no array aBreakNota as facturas que serao impressas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					LjAddBrkNF (@aBreakNota	,@aItensBrk	,SL2->L2_ENTREGA	,aNumPed[nX][2],;
									aNumPed[nX][1])											
				   														
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adicionar no array aItensBrk os respectivos itens de cada factura³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					LjAddBrkIt (@aBreakNota	,@aItensBrk	,SL2->L2_ENTREGA	,aNumPed[nX][2],;
			        				aNumPed[nX][1]	,SL2->(Recno())) 
			   		nItens++
			   		If nItens >= nMaxItens
						nX++
						nItens := 0
					EndIf
			   	EndIf				   		
			    
			   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verificar os itens que serao incluidos   	³
				//³no comprovante de acordo com  tipo de entrega³
				//³especifico parra cada localizacao 			³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    	
		   		Do Case				
					Case cPaisLoc == "CHI"								
						If SL2->L2_ENTREGA == "1"
							//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Comprovante³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
							lImpCNFLoc := .T.
						Else
					   		//ÚÄÄÄÄÄÄÄÄÄ¿
							//³ Factura ³
							//ÀÄÄÄÄÄÄÄÄÄÙ
							aSL1 := {{"L1_DOC",aNumPed[1][2]},;
					 					{"L1_SERIE",aNumPed[1][1]}}
					 				
							FR271BGeraSL("SL1", aSL1, .F.)					
						EndIf
					Case cPaisLoc == "COL"		
						If SL2->L2_ENTREGA $ "1|3" 
							lImpCNFLoc := .T.
						Else							
							//ÚÄÄÄÄÄÄÄÄÄ¿
							//³ Factura ³
							//ÀÄÄÄÄÄÄÄÄÄÙ
							aSL1 := {{"L1_DOC",aNumPed[1][2]},;
					 					{"L1_SERIE",aNumPed[1][1]}}
					 				
							FR271BGeraSL("SL1", aSL1, .F.)		
	                                
						EndIf				
				EndCase		   
			   
			   SL2->(DbSkip())
			End
		EndIf    	   		
		
	Else 
		// "Ocorreu um erro ao recuperar a série da Nota Fiscal, verificar os parâmetros da série (MV_LOJANF), (MV_SERIE). A NF não será gravada.", "Atenção"
		HELP(' ',1,'ERROSERIE')
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura os SetKey's do Fechamento da Venda ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FRTSetKey(aKey)
		Return (.F.)	
	EndIf  
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario montar um parametro o qual seja executada  ³
//³uma condicional.                                                  ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMsgCupom += AllTrim(SuperGetMV("MV_LJFISMS"))
If Empty(cMsgCupom)
	cMsgCupom := Rtrim(SLG->LG_MSGCUP)
EndIf 
cMsgCupom := If( Substr(cMsgCupom,1,1)=="&", &(Substr(cMsgCupom,2,Len(cMsgCupom))), cMsgCupom )
aMensagem:=Fr271IMsgTela(cMsgCupom)      

If LjNfPafEcf(SM0->M0_CGC) .AND. !Empty(cNumDAV)
	If lPreVenda
		cMsgCupom := "PV"+AllTrim(cNumDAV)+CRLF + cMsgCupom
	Else
		cMsgCupom := "DAV"+AllTrim(cNumDAV)+CRLF + cMsgCupom
	EndIf
EndIf

oCupom:AppendText((chr(10) + chr(13)))
oCupom:AppendText((chr(10) + chr(13)))
For nI := 1 to Len(aMensagem)
    oCupom :AppendText((aMensagem[nI]) + chr(10) + chr(13))
Next nI    
oCupom:AppendText((chr(10) + chr(13)))
oCupom:AppendText((DToC(dDatabase)+" "+Time()+STR0003+PadR(cPDV,4)+STR0004+cDoc) + chr(10) + chr(13))	// "  PDV:" "   COD:"
oCupom:AppendText((chr(10) + chr(13)))
oCupom:AppendText(("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^") + chr(10) + chr(13))
oCupom:GoEnd()
oCupom:Refresh()

nX := 0            
cFormaPagto := ""  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta FORMAS DE PAGAMENTO que serão enviadas para a impressora.³
//³No caso do CR tem que ser enviado primeiro para imrpessora	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If lFrontNCC
	If Frt060Ret("NCC_USADA") > 0
		If nVlrTotal > 0
			cFormaPagto += AllTrim(Tabela("24","CR",.F.)) + '|' + AllTrim(Str(NoRound( nValCredito*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1],nDecimais),14,2)) + '|'		
		Else
			cFormaPagto += AllTrim(Tabela("24","CR",.F.)) + '|' + AllTrim(Str(nValCredito,14,2)) + '|'
		EndIf
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Utilizado na homologação do Tef Discado, para obrigar que a forma³
//³de pagamento CARTAO saia impressa por ultimo no cupom fiscal.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaTef .AND. cTipTef == TEF_DISCADO   
	nI := Len(aFormPag)   
	While nI >= 1   
		If aTotForm[nI] > 0
			If !(Upper(aFormPag[nI, 2]) $ _FORMATEF) .OR. !lTefOk .OR. !lUsaTef
				If Len(aReserva) > 0
	   				cFormaPagto += aFormPag[nI, 3] + "|" + AllTrim(Str(Round((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),14,2)) + '|'
				Else                                                                          
					cFormaPagto += aFormPag[nI, 3] + "|" + AllTrim(Str(aTotForm[nI],14,2)) + '|'
				EndIf                                                                         
			Else
				++nX
				If nLjpagto == 1
					If Len(aReserva) > 0
						cFormaPagto += aFormPag[nI][3] + '|' + AllTrim(Str(NoRound((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),14,2)) + '|'
					Else 
						cFormaPagto += aFormPag[nI][3] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
					EndIf
				Else
					If lTefMult
						If Len(aReserva) > 0					
							cFormaPagto += aTefMult[nX][7][1][8] + '|' + AllTrim(Str(NoRound((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1], nDecimais),14,2)) + '|'
						Else 
							cFormaPagto += aTefMult[nX][7][1][8] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
						EndIf
					Else                                        
						If Len(aReserva) > 0					
							cFormaPagto += aTefDados[nI, 8] + '|' + AllTrim(Str(NoRound((aTotForm[nI])*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1], nDecimais),14,2)) + '|'
						Else
							cFormaPagto += aTefDados[nI, 8] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
						EndiF
					EndIf
				EndIf
			EndIf
		EndIf
		nI := nI - 1 
	End
Else
	For nI := 1 To Len(aFormPag)
		If aTotForm[nI] > 0
			If cTipTef == TEF_CLISITEF
				If !(Upper(aFormPag[nI, 2]) $ _FORMATEF)  .OR. !lTefOk .OR. !lUsaTef
					If Len(aReserva) > 0
	   				cFormaPagto += aFormPag[nI, 3] + "|" + AllTrim(Str(Max(Round((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),nValMin),14,2)) + '|'
	   				Else
						cFormaPagto += aFormPag[nI, 3] + "|" + AllTrim(Str(aTotForm[nI],14,2)) + '|'
	   				EndIf
	            Else
					++nX
					If nLjpagto==1
						If Len(aReserva) > 0
		 					cFormaPagto += aFormPag[nI][3] + '|' + AllTrim(Str(Max(Round((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),nValMin),14,2)) + '|'
						Else
							cFormaPagto += aFormPag[nI][3] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
						EndIf
					Else
						If Len(aReserva) > 0
							cFormaPagto += oTef:aRetCartao[nX]:cDescadm + '|' + AllTrim(Str(Max(Round((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),nValMin),14,2)) + '|'
						Else
							cFormaPagto += oTef:aRetCartao[nX]:cDescadm + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
						Endif
					EndIf
				EndIf
			Else
				If !(Upper(aFormPag[nI, 2]) $ _FORMATEF) .OR. !lTefOk .OR. !lUsaTef
					If Len(aReserva) > 0
						cFormaPagto += aFormPag[nI, 3] + "|" + AllTrim(Str(Max(NoRound((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),nValMin),14,2)) + '|'
					Else                                                                          
						cFormaPagto += aFormPag[nI, 3] + "|" + AllTrim(Str(aTotForm[nI],14,2)) + '|'
					EndIf                                                                         
			    Else
					++nX
					If nLjpagto == 1
						If Len(aReserva) > 0
						cFormaPagto += aFormPag[nI][3] + '|' + AllTrim(Str(Max(NoRound((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1] , nDecimais),nValMin),14,2)) + '|'
						Else 
							cFormaPagto += aFormPag[nI][3] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
						EndIf
					Else
						If lTefMult
							If Len(aReserva) > 0					
								cFormaPagto += aTefMult[nX][7][1][8] + '|' + AllTrim(Str(Max(NoRound((aTotForm[nI] )*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1], nDecimais),nValMin),14,2)) + '|'
							Else 
								cFormaPagto += aTefMult[nX][7][1][8] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
							EndIf
						Else                                        
							If Len(aReserva) > 0					
								cFormaPagto += aTefDados[nI, 8] + '|' + AllTrim(Str(Max(NoRound((aTotForm[nI])*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1], nDecimais),nValMin),14,2)) + '|'
							Else
								cFormaPagto += aTefDados[nI, 8] + '|' + AllTrim(Str(aTotForm[nI],14,2)) + '|'
							EndiF
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Next nI	
EndIf

nRet := IFStatus(nHdlECF, "9", @cRet)		// Verifico o Status do ECF
If nRet <> 0
	// "Erro com a Impressora Fiscal. Operação não efetuada.", "Atenção"
	HELP(' ',1,'FRT011')
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	Return(.F.)
EndIf

If !lRecebe
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ No caso da NCC deve atualizar esses campos para a gravacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nValCredito > 0
		nVlrTotal   += nValCredito
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Cliente escolhido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+cCliente+cLojaCli)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no Vendedor escolhido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3")+cVendLoja)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Controle de Formularios ³ 
	//³Paises:Chile/Colombia - F1CHI	      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  	
	If lCFolLocR5                                
		If LjProfile(28)
			cImprimeL1 := "4S"
		Else		
			cImprimeL1 := "2S"
		EndIf		
	Else
		cImprimeL1 :="1S"
	EndIf    	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Localizacoes                                               ³
	//³Valor liquido inicialmente igual ao valor bruto, porem sera corrigido     ³
	//³adiante quando serao abatidos os impostos para obter o valor liquido final³
	//³Paises : Chile/Colombia - F1CHI                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc $ "CHI|COL" .AND. GetRpoRelease("R5")
		nVlrLiqAux := nVlrBruto 		
		aRetPgto := LJ7CalcPgt(	nVlrBruto	,cItemCond	,NIL,	Nil			,; 
								NIL			,NIL		,NIL,	Nil			,;
								Nil			,NIL		,NIL,	@nVlrAcrFin)
	
		nVlrBrutAux:= nVlrBruto + nVlrAcrFin		
	Else
		nVlrLiqAux  := nVlrTotal	
		nVlrBrutAux := nVlrBruto
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Encerramento do Cupom - Finaliza o SL1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSL1 := {{"L1_VEND"		,	SA3->A3_COD		}, ;
			 {"L1_COMIS"	,	SA3->A3_COMIS	}, ;
			 {"L1_VEND2"	,	SA3->A3_GEREN	}, ;
			 {"L1_VEND3"	,	SA3->A3_SUPER	}, ;
			 {"L1_CLIENTE"	,	cCliente		}, ;
			 {"L1_TIPOCLI"	, 	cTipoCli		}, ;
			 {"L1_LOJA"		,	cLojaCli		}, ;
			 {"L1_TIPO"		,	"V"				}, ;
			 {"L1_HORA"		,	cHora			}, ;
			 {"L1_VLRTOT"	,	nVlrTotaL		}, ;
			 {"L1_DESCONT"	,	nVlrDescTot		}, ;
			 {"L1_VLRLIQ"	,	nVlrTotal		}, ;
			 {"L1_VALBRUT"	,	IIf( nValCredito > 0, nVlrTotal, nVlrBruto )		}, ;
			 {"L1_VALMERC"	,	If(nVlrMerc==0,nVlrBruto,nVlrMerc)}, ;
			 {"L1_DESCNF"	,	nVlrPercTot		}, ;
			 {"L1_DINHEIR"	,	nDinheiro		}, ;
			 {"L1_CHEQUES"	,	nCheques		}, ;
			 {"L1_CARTAO"	,	nCartao			}, ;
			 {"L1_CONVENI"	,	nConvenio		}, ;
			 {"L1_VALES"	,	nVales			}, ;
			 {"L1_FINANC"	,	nFinanciado		}, ;
			 {"L1_VLRDEBI"	,	nValorDebi		}, ;
			 {"L1_OUTROS"	,	nOutros			}, ;
			 {"L1_ENTRADA"	,	nEntrada		}, ;
			 {"L1_JUROS"	,	nTmpJuros		}, ;			 
			 {"L1_PARCELA"	,	nParcelas		}, ;    			 
			 {"L1_TXDESC"	,	0				}, ;
			 {"L1_CONDPG"	,	cItemCond		}, ; 
			 {"L1_FORMPG"	,   Fr271tuFORMPG( cItemCond, lCondNegF5, aParcOrc, aFormCtrl, aPgtos) },;	
			 {"L1_INTERV"	,	If((cItemCond=="CN" .AND. !lCondNegF5 .AND. Len(aParcOrc)==0),If(Len(aFormCtrl)>1,aFormCtrl[2][6],0),0)},;
	         {"L1_CREDITO"	, 0					}, ;
	         {"L1_CONFVEN"	,	"SSSSSSSSNSSS"	}, ;
			 {"L1_IMPRIME"	,	cImprimeL1		}, ;
			 {"L1_SITUA"	,	"09"}}						// "09" - Encerrado SL1 (Nao gerado SL4)    
    		
			If nVlrBruto >= nVlrDescTot
				 Aadd(aSL1,{"L1_DESCONT", nVlrDescTot})
				 Aadd(aSL1,{"L1_DESCNF"	, nVlrPercTot})
			EndIf
           
       		If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJRGMID",,0))) $ "1|2"      
       		     Aadd(aSL1,{"L1_MIDIA"	, M->L1_MIDIA})
       		Endif

			If cPaisLoc == "AUS" .AND. SL1->(FieldPos("L1_ARRED")) > 0
				aAdd( aSL1,{"L1_ARRED", LjxRetArr(.T.) } )	
			EndIf   

			If lCenVenda .AND. SL1->(FieldPos("L1_TABELA")) > 0
				aAdd( aSL1, { "L1_TABELA", 	cTabPad  } )
			EndIf                  
				
			If LjNfPafEcf(SM0->M0_CGC) 	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Dados do orcamento (pre-venda ou DAV)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(cNumDAV) .AND. (SL1->(FieldPos("L1_NUMORC")) > 0 .AND. SL1->(FieldPos("L1_TPORC")) > 0)
					aAdd( aSL1, { "L1_NUMORC", 	cNumDAV  } )
					If lPreVenda
						aAdd( aSL1, { "L1_TPORC" , 	"P"  } )
					Else
						aAdd( aSL1, { "L1_TPORC" , 	"D"  } )
					EndIf
				EndIf
			EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuando gravação dos dados do TEF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaTef .AND. lTefOk

		Aadd(aSL1,{"L1_VENDTEF","S"})

		If cTipTef $ TEF_CLISITEF+";"+TEF_CENTROPAG 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua a alteracao das datas e conf. de ADM informadas durante o processamento do TEF		           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LjTEFAceParc(@aParcelas)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gerando os dados do TEF para a tabela SL1													   		   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aSL1 := LjTEFGeraSL(aSL1,"SL1")

		Else
			Aadd(aSL1,{"L1_FORMPG"	, Fr271tuFORMPG( cItemCond, lCondNegF5, aParcOrc, aFormCtrl,;
												     aPgtos) })			
			Aadd(aSL1,{"L1_DATATEF"	, aTefDados[1][2]})
			Aadd(aSL1,{"L1_HORATEF"	, aTefDados[1][3]})
			Aadd(aSL1,{"L1_DOCTEF"	, aTefDados[1][4]})
			Aadd(aSL1,{"L1_AUTORIZ"	, aTefDados[1][5]})
			Aadd(aSL1,{"L1_INSTITU"	, aTefDados[1][8]})
			Aadd(aSL1,{"L1_DOCCANC"	, aTefDados[1][6]})
			Aadd(aSL1,{"L1_HORCANC"	, aTefDados[1][7]})
			Aadd(aSL1,{"L1_NSUTEF"	, aTefDados[1][9]})
			Aadd(aSL1,{"L1_TIPCART"	, aTefDados[1][10]})
			If SL1->(FieldPos("L1_PARCTEF"))>0
				//Tipo de Parcelamento ("0" - Estabelecimento / "1" - Administradora) + Quantidade de Parcelas
				Aadd(aSL1,{"L1_PARCTEF"	, aTefDados[1][16]+aTefDados[1][17]})
			EndIf  
			If SL1->(FieldPos("L1_TEFBAND"))>0
				Aadd(aSL1,{"L1_TEFBAND"	, aTefDados[1][18]})
			EndIf			
		EndIf
	EndIf
			 
	If CrdXInt() 
	   If SL1->(FieldPos("L1_FORCADA")) > 0
		  // Controlar se a venda foi off-line (1) ou uma venda on-line (2) - WebService
		  If lForcada
			 aAdd( aSL1, {"L1_FORCADA", "1" } )
			 If SL1->(FieldPos("L1_CGCCART")) > 0 
				// Grava no campo L1_CGCCART o Numero do CGC/CPF ou Numero do Cartao do Cliente, o que tiver sido 
				// informado.  
				AADD( aSL1, {"L1_CGCCART", If(!Empty(aDadosCrd[1]), aDadosCrd[1], aDadosCrd[2]) } )
			 Else
				MsgStop("Falta criar o campo L1_CGCCART (Caracter, Tamanho de 16). Informe ao administrador do sistema.")				
			 Endif
		  Else
			 aAdd( aSL1, {"L1_FORCADA", "2" } )
		  Endif
	   Else
          MsgStop("Falta criar o campo L1_FORCADA (Caracter, Tamanho de 1). Informe ao administrador do sistema.")					   	  
	   Endif	  
	   If SL1->(FieldPos("L1_CONTRA")) > 0 
		  aAdd( aSL1, {"L1_CONTRA", cContrato } )
	   Else		
	      MsgStop("Falta criar o campo L1_CONTRA (Caracter, Tamanho de 10). Informe ao administrador do sistema.")
	   Endif		  
	Endif
				 
	If cPaisLoc <> "BRA"           
		//Realiza a gravacao do troco em sua respectiva moeda...
		For nI := 1 TO Len(aTroco)
			If (aScan(aTroco,{|x| x[4]==nI}) > 0)
				nPos := AScan(aTroco,{|x| x[4]==nI})
		     	Aadd(aSL1,{"L1_TROCO"+Alltrim(STR(nI)),aTroco[nPos][2]}) //Valor do Troco
			EndIf
		Next nI
		
		For nI := 1 to Len(aImpsSL1)
	    	Aadd(aSL1,{aImpsSL1[nI][2],aImpsSL1[nI][3]})   //Valor do imposto
	    	Aadd(aSL1,{aImpsSL1[nI][4],aImpsSL1[nI][5]})   //Base do imposto               
				
			//Acerta o valor liquido abatendo o valor dos impostos...
	      	If aImpsSL1[nI][06] == "1"
				aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VLRLIQ"})][2] -= aImpsSL1[nI][3]
		  	EndIf                                                

	  	Next nI   
	
		//Acerta o valor da mercadoria com base no valor liquido da venda...
		aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VALMERC"})][2] := aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VLRLIQ"})][2]
	    
		//Caso tenha juros ou desconto financeiro eh necessario somar ao 
		//valor total e ao valor bruto da venda os impostos...
	  	If (nTmpJuros > 0) .OR. (nTmpDesc > 0)
	    	aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VLRTOT"})][2] := nVlrTotal
	   	  	aSL1[Ascan(aSL1,{|x| Trim(x[1]) == "L1_VALBRUT"})][2]:= nVlrTotal
	  	EndIf           
	Else 
        //Para o caso do Brasil, existe apenas a gravacao do Troco em 1 moeda
		If SL1->(FieldPos("L1_TROCO1")) > 0 .AND. nTroco2 > 0
			AAdd( aSL1, {"L1_TROCO1", nTroco2 } )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir o campo do PIS, tem tratamento para os impostos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SL1->( FieldPos( "L1_VALPIS" ) ) > 0 
			AAdd( aSL1, {"L1_VALPIS" , nValTPis } )
			AAdd( aSL1, {"L1_VALCOFI", nValTCof } )
			AAdd( aSL1, {"L1_VALCSLL", nValTCsl } )
		Endif
	EndIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quando importacao de orcamento, o nValor esta alimentado     ³
	//³ com o "Valor Liquido",  mas os tratamentos abaixo consideram ³
	//³ ele como "Valor Bruto".                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lImpOrc
		nValor := nVlrBruto
	EndIf	
	
	//No caso de localizacoes os tratamentos referentes a acrescimo ou 
	//desconto ja foram realizados anteriormente, no recalculo dos 
	//impostos variaveis...
	If cPaisLoc == "BRA"
		// Caso houve acrescimo pela condicao de pagamento
		If ( nVlrTotal + nVlrDescTot ) > nValor
			nAcres := ( ( nVlrTotal + nVlrDescTot ) - nValor ) / ( nValor - nVlrDescTot - nValCredito )
		EndIf			
		If nAcres > 0
			nDiffIT := 0
			SL2->(DbSetOrder(1))
			For nI := 1 To Len(aItens)
				If !aItens[nI][AIT_CANCELADO]
					nPercProduto := (aItens[nI][AIT_VLRITEM] / nValor) * 100
					nVlUnit := aItens[nI][AIT_VRUNIT] - ((nVlrDescTot * nPercProduto) / 100)
					nValIPIUnit := (aItens[nI][AIT_VALIPI] / aItens[nI][AIT_QUANT])
					nVlrNCCUnit := Round((nValCredito * nPercProduto) / 100, nDecVrUnit)
					nAcresIT := NoRound(((((nVlUnit + nValIPIUnit) - (nVlrNCCUnit/aItens[nI][AIT_QUANT])) * aItens[nI][AIT_QUANT]) * nAcres), nDecVrUnit)
					nVlUnit += NoRound( (( ((nVlUnit + nValIPIUnit) - (nVlrNCCUnit/aItens[nI][AIT_QUANT])) * nAcres )), nDecVrUnit )
					aItens[nI][AIT_VLRITEM] += nAcresIT
					SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM+FR271BPegaIT(aItens[nI][AIT_ITEM])))
					aSL2 := {{"L2_VRUNIT",nVlUnit},;
							 {"L2_VLRITEM",	aItens[nI][AIT_VLRITEM]}}
					FR271BGeraSL("SL2", aSL2, .F.)
					nSomaAux += nAcresIT
					nVlUnit := 0
				EndIf
			Next nI
			nVlrSomAcr := ( nVlrTotal + nVlrDescTot - nValor)  - nSomaAux
			If Abs(nVlrSomAcr) <= (1/(10 ** nDecimais))
				aItens[Len(aItens)][AIT_VLRITEM] := NoRound( ( aItens[Len(aItens)][AIT_VLRITEM] + nVlrSomAcr ), nDecimais )
			EndIf
		EndIf		
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se Houver Desconto no Total, o Mesmo Devera Ser Aplicado nos Itens, ³
		//³ Mantendo a Compatibilidade com a Venda Balcao.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  		If nVlrDescTot+nVlrDescCPg > 0
			nDiffIT := 0
			SL2->(DbSetOrder(1))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Sessao [Arredondamento] no SIGALOJA.INI  					³
			//³ Habilita =0 -> forma atual  , Habilita = 1  ->  forma nova	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lHabNovoArred
				For nI := 1 To Len(aItens)
					If !aItens[nI][AIT_CANCELADO]
						nPercProduto := ( (aItens[nI][AIT_VRUNIT] * aItens[nI][AIT_QUANT] ) / nValor ) * 100					
						If aItens[nI][AIT_VALIPI] > 0
							nPercIPI := aItens[nI][AIT_VALIPI] / aItens[nI][AIT_VLRITEM]
						Else
							nPercIPI := 0
						EndIf
						
						If nAcres > 0
							//nDescIT: soma de ambas as variaveis que concedem desconto financeiro (condicao de pagamento e ato da venda)
							nDescIT  := NoRound( ( ( (nVlrDescTot+nVlrDescCPg) * nPercProduto ) / 100 ), nDecVrUnit )
						Else
							If nVlrBruto >= nVlrDescTot
								nDescIT  := NoRound((nVlrDescTot+nVlrDescCPg) * (aItens[nI][AIT_VLRITEM] / (nVlrBruto  + nValCredito)), nDecimais)
							Else
								nDescIT  := NoRound((nVlrDescTot+nVlrDescCPg) * (aItens[nI][AIT_VLRITEM] / (nValCredito  + nVlrDescTot)), nDecimais)
							EndIf
						EndIf
						
						nVlrIT   := aItens[nI][AIT_VLRITEM] - nDescIT
						SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM+FR271BPegaIT(aItens[nI][AIT_ITEM])))
						aSL2 := {{"L2_VRUNIT",	nVlrIT/aItens[nI][AIT_QUANT]},;
								 {"L2_VLRITEM",	nVlrIT},;
								 {"L2_DESCPRO", nDescIT},;
								 {"L2_VALIPI",	NoRound(nVlrIT * nPercIPI, 2)}}
	
						If !Empty(SL2->L2_VALPS2)
							AAdd( aSL2 , {"L2_BASEPS2", nVlrIT })
							AAdd( aSL2 , {"L2_VALPS2" ,(nVlrIT * SL2->L2_ALIQPS2) / 100 })
						EndIf 
	
						If !Empty(SL2->L2_VALCF2)
							AAdd( aSL2 , {"L2_BASECF2", nVlrIT })
							AAdd( aSL2 , {"L2_VALCF2" ,(nVlrIT * SL2->L2_ALIQCF2) / 100 })
						EndIf		 
	
						FR271BGeraSL("SL2", aSL2, .F.)
						nDiffIT  += SL2->L2_DESCPRO
					EndIf
				Next nI
			
				nDiffIT := nVlrDescTot+nVlrDescCPg - nDiffIT
				SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
				While ! nDiffIT == 0 .AND. SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM .AND. ! EOF()
					Reclock( "SL2" ,.F.)
					If NoRound((SL2->L2_VLRITEM - nDiffIT) / SL2->L2_QUANT, 2) < 1/10**nDecimais
						// Se o valor do item e' pequeno faz o ajuste deixando 1 centavo no VrUnit
						SL2->L2_VRUNIT := 1/10**nDecimais
						// Subtrai da variavel somente a diferenca que sera ajustada aqui.
						nDiffIT -= (SL2->L2_VLRITEM - (L2_VRUNIT * L2_QUANT))
						// Adiciona ao desconto proporcional a diferenca que foi utilizada aqui.
						If nVlrDescTot <> 0
							SL2->L2_DESCPRO += (SL2->L2_VLRITEM - (SL2->L2_VRUNIT * SL2->L2_QUANT))
						EndIf
						// Recalcula o valor total do item de acordo com o VrUnit*Qtd
						SL2->L2_VLRITEM := (SL2->L2_VRUNIT * SL2->L2_QUANT)
					Else
						// Se o valor do item permite entao faz o ajuste total
						// Soma a diferenca no desconto desse item porque o ajuste sera feito aqui
						If nVlrDescTot <> 0
							SL2->L2_DESCPRO += nDiffIT
						EndIf
						// Se aumentou o desconto entao diminui o valor do item na mesma proporcao
						SL2->L2_VLRITEM -= nDiffIT
						// Recalcula o valor unitario do item de acordo com o VrTotItem/Qtd
						SL2->L2_VRUNIT  := NoRound(SL2->L2_VLRITEM / SL2->L2_QUANT, 4)
						// Como toda a diferenca foi utilizada entao zera a variavel para sair do laco (while).
						nDiffIT := 0
					EndIf
					MsUnlock()
					dbSkip()
				End
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Novo arredondamento - Bematech /Daruma / Sweda  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			Else			
				If nVlrBruto >= nVlrDescTot            
					nPercTot :=  NoRound( (nVlrDescTot+nVlrDescCPg) / (nVlrBruto  + nValCredito) * 100 , nDecimais )
				Else
					nPercTot :=  NoRound( (nVlrDescTot+nVlrDescCPg) / (nValCredito + nVlrDescTot) * 100 , nDecimais )			
				EndIf
				
				nDiffIT := 0
							
				For nI := 1 To Len(aItens)
					If !aItens[nI][AIT_CANCELADO]
						nDescIT 	:= NoRound( aItens[nI][AIT_VLRITEM] * ( nPercTot / 100 ) , nDecimais ) 
						nVlrIT   	:= aItens[nI][AIT_VLRITEM] - nDescIT
						
		    			SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM+FR271BPegaIT(aItens[nI][AIT_ITEM])))
				
						aSL2 := {{"L2_VRUNIT",	nVlrIT/aItens[nI][AIT_QUANT]},;
		   						 {"L2_VLRITEM",	nVlrIT},;
		   						 {"L2_DESCPRO", nDescIT}}
			 			FR271BGeraSL("SL2", aSL2, .F.)
		                
						nPosAux := aScan(aGrupTrib,{|x| AllTrim(x[1]) == AllTrim(aItens[nI][AIT_ALIQUOTA])})
						
						If nPosAux == 0 
							aAdd(aGrupTrib, {})        
							nPosAux :=	Len (aGrupTrib)
							aAdd (aGrupTrib[nPosAux], aItens[nI][AIT_ALIQUOTA]	)	 	   	// Tipo Tributacao 
							aAdd (aGrupTrib[nPosAux], aItens[nI][AIT_VLRITEM]	)	 	   	// Valor do item
							aAdd (aGrupTrib[nPosAux], nI						)	 	   	// Posicao do item
							aAdd (aGrupTrib[nPosAux], nVlrIT					)	 	   	// Valor Maior
							aAdd (aGrupTrib[nPosAux], nDescIT					)	 	   	// Desconto do Grupo
							aAdd (aGrupTrib[nPosAux], nDescIT					)	 	   	// Desconto somando por item
							aAdd (aGrupTrib[nPosAux], FR271BPegaIT(aItens[nI][AIT_ITEM])) 	// Item do Grupo
							aAdd (aGrupTrib[nPosAux], aItens[nI][AIT_QUANT]		)	 	   	// Desconto somando por item
						Else
							If nVlrIT > aGrupTrib[nPosAux][4] 
								aGrupTrib[nPosAux][3] := nI
								aGrupTrib[nPosAux][4] := nVlrIT
								aGrupTrib[nPosAux][7] := FR271BPegaIT(aItens[nI][AIT_ITEM])
							EndIf	
							aGrupTrib[nPosAux][2] += aItens[nI][AIT_VLRITEM]
							aGrupTrib[nPosAux][5] := NoRound(aGrupTrib[nPosAux][2]*(nPercTot/100),nDecimais)  // Desconto no grupo
							aGrupTrib[nPosAux][6] += nDescIT													// Desconto por item
						EndIf
					
					    nDiffIT  += nDescIT 
				    EndIf
				Next nI    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³O ECF faz o calculo por grupo de aliquotas , esse loop vai comparar ³
				//³se o desconto aplicado nos itens corresponde ao grupo de aliquotas  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lValIgual := .T.
				For nI := 1 to Len(aGrupTrib)
					nDifGrupo :=  aGrupTrib[nI][5] - aGrupTrib[nI][6]
					If nDifGrupo > 0
						
						DbSelectArea("SL2")
						DbSetOrder(1)    	
						If DbSeek(xFilial("SL2") + SL1->L1_NUM + aGrupTrib[nI][7] )
						
							nVlrIT  := SL2->L2_VLRITEM - nDifGrupo
							nDescIT := SL2->L2_DESCPRO + nDifGrupo
						
							aSL2 := {{"L2_VRUNIT",	nVlrIT / aGrupTrib[nI][8] },;
									 {"L2_VLRITEM",	nVlrIT},;
									 {"L2_DESCPRO", nDescIT}}
							FR271BGeraSL("SL2", aSL2, .F.)
						EndIf	

						nDiffIT  += nDifGrupo
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se todos os grupos de aliquptas sao iguais³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len(aGrupTrib) == 1
						lValIgual := .F.
					ElseIf Len(aGrupTrib) > nI .AND. lValIgual
						If aGrupTrib[nI][2] <> aGrupTrib[nI + 1][2]
							lValIgual := .F.
						EndIf
					EndIf
				Next nI
							
				nDiffIT := nVlrDescTot+nVlrDescCPg - nDiffIT
								 
				If nDiffIT > 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Inicializa as variaves com o primeiro grupo de aliquotas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nMaior 		:= 1
					nValMaior   := aGrupTrib[1][2]
					nBasMAliq 	:= 0
					nTotAliqs	:= 0
					                              
					If lValIgual .AND. Len(aGrupTrib) > 1
						If aScan(aGrupTrib,{|x| "T" $ x[1] }) > 0
							For nX := 1 to Len(aGrupTrib)
								If "T" $ aGrupTrib[nX][1] 
									If Val(Substr( aGrupTrib[nX][1] ,2,2)) > nBasMAliq
										nBasMAliq 	:= Val(Substr( aGrupTrib[nX][1] ,2,2))
										nMaior 		:= nX
									EndIf
									nTotAliqs++
								EndIf
							Next
							If nTotAliqs == 1
								nMaior := aScan(aGrupTrib,{|x| "T" $ x[1] })
							EndIf		
						ElseIf aScan(aGrupTrib,{|x| "F" $ x[1] }) > 0
							nMaior := aScan(aGrupTrib,{|x| "F" $ x[1] })
						ElseIf aScan(aGrupTrib,{|x| "I" $ x[1] }) > 0
							nMaior := aScan(aGrupTrib,{|x| "I" $ x[1] })
						ElseIf aScan(aGrupTrib,{|x| "N" $ x[1] }) > 0
							nMaior := aScan(aGrupTrib,{|x| "N" $ x[1] })
						EndIf
					Else
						For nI := 1 to ( Len(aGrupTrib) - 1 )
							If nValMaior < aGrupTrib[nI + 1][2]
								nMaior 		:= nI + 1
								nValMaior   := aGrupTrib[nI+ 1][2]
							EndIf	
					    Next nI
					EndIf    
					    
				    nPosIt := aGrupTrib[nMaior][3]  
	                
	  				DbSelectArea("SL2")
	  				DbSetOrder(1)
			   		If DbSeek(xFilial("SL2")+SL1->L1_NUM+FR271BPegaIT(aItens[nPosIt][AIT_ITEM]))
				   		
						nDescIT 	:= SL2->L2_DESCPRO + nDiffIT
						nVlrIT   	:= SL2->L2_VLRITEM - nDiffIT
		
						aSL2 := {{"L2_VRUNIT",	nVlrIT/aItens[nPosIt][AIT_QUANT]},;
		   						 {"L2_VLRITEM",	nVlrIT},;
		   						 {"L2_DESCPRO", nDescIT }}
			 			FR271BGeraSL("SL2", aSL2, .F.)
			 		EndIf	
				EndIf
			EndIf	
		EndIf
	EndIf
			 
	FR271BGeraSL("SL1", aSL1, .F.)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Baixa o status dos Vales Presentes vendidos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL2->( FieldPos("L2_VALEPRE") ) > 0
		SL2->(DbSetOrder(1))
		For nI := 1 To Len(aItens)
			If !aItens[nI][AIT_CANCELADO]
				SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM+FRTPegaIT(aItens[nI][AIT_ITEM])))
				If !Empty( SL2->L2_VALEPRE )
					LjGrVVlPre( SL2->L2_VALEPRE	, SL1->L1_VEND	, SL2->L2_DOC	, SL1->L1_ESTACAO,;
					 			SL2->L2_PDV		, SL1->L1_EMISNF, SL1->L1_HORA	, SL1->L1_CLIENTE,;
					 			SL1->L1_LOJA 	, SL1->L1_SERIE )
				EndIf
			EndIf
		Next nI
	EndIf
	For nI := 1 To Len(aParcelas)
		aSL4 := {	{ "L4_FILIAL"	,	xFilial("SL4")		}, ;
				 	{ "L4_NUM"     	,	SL1->L1_NUM			}, ;
				 	{ "L4_DATA"		,	aParcelas[nI][ 1]	}, ;
				 	{ "L4_VALOR"	,	aParcelas[nI][ 2]	}, ;
				 	{ "L4_FORMA"	,	aParcelas[nI][ 3]	}, ;
				 	{ "L4_ADMINIS"	,	aParcelas[nI][ 4]	}, ;
				 	{ "L4_NUMCART"	,	aParcelas[nI][ 5]	}, ;
					{ "L4_AGENCIA"	,	aParcelas[nI][ 6]	}, ;
				 	{ "L4_CONTA"	,	aParcelas[nI][ 7]	}, ;
				 	{ "L4_RG"		,	aParcelas[nI][ 8]	}, ;
				 	{ "L4_TELEFON"	,	aParcelas[nI][ 9]	}, ;
				 	{ "L4_TERCEIR"	,	aParcelas[nI][10]	}, ;				 	
					{ "L4_OBS"		,	""					} }
					
  		If aParcelas[nI][3] $ "CC|CD"
	  		If lLjDespa 
				If aParcelas[nI][16] .AND. aParcelas[nI][15] > 0
					aAdd( aSL4, { "L4_DESPRC",aParcelas[nI][15]})
				EndIF
				aAdd( aSL4, { "L4_BANPRC",aParcelas[nI][17]})
			EndIf
		EndIf
		
		If Len(aParcelas[nI]) > 13
			aAdd(aSL4,{ "L4_CGC"		,	aParcelas[nI][14]} )
		EndIf  
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se estivermos utilizando múltiplas transações Tef, deveremos gravar³
		//³todos os retornos.                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lUsaTef .AND. ( lTefOk .OR. Len( aTefBKPCS ) > 0 ) .AND. aParcelas[nI][3] $ _FORMATEF

			If cTipTEF == TEF_CLISITEF 
				nX := 1
				cIdCartao := aParcelas[nI][12]
				
				While nX <= Len(aPgtos) 
					If aPgtos[nX][12] == cIdCartao
						cAdminis := aPgtos[nX][4]
					EndIf
					
					++nX
				End

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gerando os dados do TEF para a tabela SL4													   		   |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aSL4 := LjTEFGeraSL( 	aSL4				,"SL4"				, aParcelas[nI][1], aParcelas[nI][3], ;
										aParcelas[nI][12]	,aParcelas[nI][4]	, aParcelas[nI][6], aParcelas[nI][5], ;
										aParcelas[nI][4]	,nI 				, @cAdminis )

			Else
				If lTefMult
					If (nPos := AScan(aTefMult,{|x| AScan(x[10],StrZero(nI,2))>0 })) <> 0 .AND. aParcelas[nI][ 3] $ _FORMATEF
						If Len(aTefMult[nPos][7]) > 0
							aTefDados := aClone(aTefMult[nPos][7])
							aAdd( aSL4, { "L4_VENDTEF","S"})
							aAdd( aSL4, { "L4_DATATEF",aTefDados[1][2]})
							aAdd( aSL4, { "L4_HORATEF",aTefDados[1][3]})
							aAdd( aSL4, { "L4_DOCTEF" ,aTefDados[1][4]})
							aAdd( aSL4, { "L4_AUTORIZ",aTefDados[1][5]})
							aAdd( aSL4, { "L4_INSTITU",aTefDados[1][8]})
							aAdd( aSL4, { "L4_DOCCANC",aTefDados[1][6]})
							aAdd( aSL4, { "L4_DATCANC",aTefDados[1][12]})
							aAdd( aSL4, { "L4_HORCANC",aTefDados[1][7]})
							aAdd( aSL4, { "L4_NSUTEF" ,aTefDados[1][9]})
							aAdd( aSL4, { "L4_TIPCART",aTefDados[1][10]})
							If Empty(aTefDados[1][15])
								aAdd( aSL4, { "L4_FORMPG",If((cItemCond=="CN" .AND. !lCondNegF5 .AND. Len(aParcOrc)==0),If(Len(aFormCtrl)>1,aFormCtrl[2][1],aFormCtrl[1][1]),aPgtos[1][3]) })
							Else
								aAdd( aSL4, { "L4_FORMPG",aTefDados[1][15]})
							EndIf
						EndIf
					EndIf
					If cTipTef <> TEF_CLISITEF .AND. aParcelas[nI][ 3] $ _FORMATEF
						cAdminis := LJ7ConfAdm( aParcelas[nI][ 4], aTefDados[1][8], @lSemRede)
						If !Empty(cAdminis)
							aSL4[6][2] := cAdminis
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
		//³Se trabalha com conceito de acrescimo separado,³
		//³Exibir o valor do acrescimo separado da parcela³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVerEmpres .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")   
	    	If SL4->(FieldPos("L4_ACRSFIN")) > 0
				aAdd( aSL4, { "L4_ACRSFIN",aParcelas[nI][13]})
			Endif
		Endif
		If cPaisLoc <> "BRA"
		   Aadd(aSL4,{"L4_MOEDA",aParcelas[nI][11]})
		EndIf
		If ExistBlock("FRTGRSL4")
			aSL4 := ExecBlock("FRTGRSL4",.F.,.F.,{aSL4,nI})
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Cartao Fidelidade³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lLjcFid
			If (aPgtos[nI][ 2] > 0) .AND. (AllTrim(aPgtos[nI][3]) = "FID") 
				If !Empty(Fa271FgFid())															
					aAdd( aSL4, { "L4_NUMCFID",	Fa271FgFid() } )		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Recarga do cartao fidelidade processada: ³				
					//³B - Via processo batch (LJGRVBATCH)      ³
					//³W - Via WebService(LJCCARFID) 		    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ									
					If Ca280CkWs ()                         
						//W - Via WebService(LJCCARFID)
						aAdd( aSL4, { "L4_PROCFID", 	"W"} )
						Fa271aSpfw(.T.)											
					Else
						//B - Via processo batch (LJGRVBATCH)
						aAdd( aSL4, { "L4_PROCFID", 	"B"} )			
						Fa271aSpfw(.F.)
					Endif			
				Endif
			EndIf								
		EndIf							
	    
		If Frt060Ret("NCC_MENOR")  // Se a NCC for maior ou igual ao valor total da venda, nao gera SL4.
			FR271BGeraSL("SL4", aSL4, .T.)
	    Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o status de recebido no vale presente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Alltrim(aParcelas[nI][3]) == "VP"
			LjGrRVlPre( aParcelas[nI][5], SL1->L1_OPERADO	, SL1->L1_DOC	, SL1->L1_ESTACAO,;
						SL1->L1_PDV		, SL1->L1_EMISNF	, SL1->L1_HORA	, SL1->L1_CLIENTE,;
						SL1->L1_LOJA 	, SL1->L1_SERIE		)
		EndIf
	Next nI
	aSL1 := {{"L1_SITUA",	"10"}}						// "10" - Encerrado a Venda
	FR271BGeraSL("SL1", aSL1, .F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Compensacao da NCC³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFrontNCC
		If Frt060Ret("NCC_USADA") > 0
			nValCredito	:= Abs(Frt060Ret("NCC_USADA") - Frt060Ret("NCC_GERADA"))
			
			aSL1 := {{"L1_CREDITO"	, nValCredito }	}
			FRTGeraSL("SL1", aSL1, .F.)
		EndIf	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracao especifica para atender a legislacao do SEFAZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !LjAnalisaLeg(4)[1]
		If lGaveta
			If (!Empty(LJGetStation("PORTGAV"))) .AND. (LJGetStation("PORTIF") <> LJGetStation("PORTGAV"))
				GavetaAci(nHdlGaveta, LJGetStation("PORTGAV"))
			Else
				IFGaveta(nHdlECF)
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha desconto ou desconto financeiro no total do cupom             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotDescont := nVlrDescCPg + nVlrDescTot + nTotDedIcms
	If nTotDescont > 0
		lImpDesc := .T.
		If cPaisLoc == "BRA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existe acrescimo financeiro. Caso exista subtrai do desconto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            nRet := 0
			//So da o desconto se o cupom fiscal estiver aberto e so verifica se estiver importando orcamento
			nRet := IFStatus(0, "5", "")				// Verifica Cupom Aberto
			If	nRet <> 7
				lCupAberto := .F.
				nRet := 0
			EndIf
            If nVlrAcreTot > 0
            	If nVlrAcreTot > nTotDescont
            		nVlrAcreTot -= nTotDescont
            		lImpDesc := .F.
            		nRet	 := 0
            	Else
            		nTotDescont -= nVlrAcreTot	
            	EndIf
            EndIf
            
            If lImpDesc
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alteracao especifica para atender a legislacao do SEFAZ ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If LjAnalisaLeg(14)[1]
					If nVlrDescCPg > 0 .AND. cItemCond<>"CN" .OR. (cItemCond=="CN" .AND. lCondNegF5)
						If Len(aReserva) > 0
							If lAbreCup .AND. lCupAberto
								nRet := IFDescTot(nHdlECF, AllTrim(Str(nVlrDescCPg*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1],14,2)))
							Else
								nRet := 0
							EndIf
						Else
							If lCupAberto
								nRet := IFDescTot(nHdlECF, AllTrim(Str(nVlrDescCPg,14,2)))
							Else
								nRet := 0
							EndIf
						EndIf
					Else
              			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               			//³BOPS 107985: O tratamento abaixo tem efeito quando se     ³
                        //³carrega um orcamento do Sigaloja (Venda Assistida), que,  ³
                        //³quando gravado (em aberto), teve desconto. Antes desta    ³
                        //³correcao, o desconto era impresso no cupom fiscal como    ³
                        //³troco ou a primeira forma de pagamento encontrada no ECF. ³
                        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If Len(aReserva) > 0 
							If lAbreCup .AND. lCupAberto
							    nRet := IFDescTot(nHdlECF, AllTrim(Str(nTotDescont*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1],14,2)))
							Else
								nRet := 0
						    EndIf
						Else 
					    	If lCupAberto
					    		nRet := IFDescTot(nHdlECF, AllTrim(Str(nTotDescont,14,2)))
							Else
								nRet := 0
							EndIf
						EndIf
					    If nRet <> 0
					        nRet := 0 //Zera nRet, significando que o desconto ja' foi concedido anteriormente
					    EndIf
					EndIf
				Else
					If Len(aReserva) > 0
						If lAbreCup .and. lCupAberto
							nRet := IFDescTot(nHdlECF, AllTrim(Str(nTotDescont*A271FatRes(aReserva, (nVlrTotal + nValCredito + nVlrDescTot))[1],14,2)))
						Else
							nRet := 0
						EndIf
					Else
						If lCupAberto
							nRet := IFDescTot(nHdlECF, AllTrim(Str(nTotDescont,14,2)))
						Else
							nRet := 0
						EndIf
					EndIf
				EndIf
			EndIf
		Else
			nRet := IFDescTot(nHdlECF, AllTrim(Str(aDadosJur[9],TAMSX3("L1_VLRTOT")[1],TAMSX3("L1_VLRTOT")[2])),;
					AllTrim(Str(nVlrTotal,TAMSX3("L1_VLRTOT")[1],TAMSX3("L1_VLRTOT")[2])))		
		EndIf
		If nRet <> 0
			// "Não foi possível registrar o Desconto no Total do Cupom. Operação não efetuada.", "Atenção"
			HELP(' ',1,'FRT033')
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha acrescimo no total do cupom                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Somente condicoes de pagamento do SE4 ou Orcamentos Importados da Retaguarda tem acrescimo
	If nVlrAcreTot > 0 .AND. (cItemCond<>"CN" .OR. (cItemCond=="CN" .AND. lCondNegF5) .OR. lImpOrc)
		If cPaisLoc == "BRA"
			If !lImpDesc
				If Len(aReserva) > 0
					If lAbreCup                          
						nRet := IFAcresTot( nHdlECF, Str(NoRound(nVlrAcreTot*A271FatRes(aReserva, SL1->L1_VLRTOT)[1], nDecimais),14,2) )
					EndIf
				Else
					nRet := IFAcresTot( nHdlECF, Str(nVlrAcreTot,14,2) )
				EndIf
			Else
				nRet := 0
			EndIf
		Else
			nRet := IFAcresTot( nHdlECF, Str(aDadosJur[1],TAMSX3("L1_VLRTOT")[1],TAMSX3("L1_VLRTOT")[2]) )
		EndIf
		If nRet <> 0
			// "Não foi possível registrar o Acréscimo no Total do Cupom. Operação não efetuada."
			HELP(' ',1,'FRT040')
		EndIf
	ElseIf lR5 .AND. lMvLJurCc .AND. Len(aTxJurAdm) > 0 .AND. aTxJurAdm[3] > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso exista juros da administradora sendo o parametro MV_LJJURCC = .T. ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		nRet := IFAcresTot( nHdlECF, Str(aTxJurAdm[3],14,2) )			
	EndIf
	
	lEncerra := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alteracao especifica para atender a legislacao do SEFAZ. Exclusivo para o ³
	//³ estado do Amazonas                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(4)[1] .AND. cItemCond=="CN" .AND. !lCondNegF5 
		nRet := 0
	Else
		// Indica que sera emitido um cupom vinculado ao cupom fiscal emitido.
		// Especifico para impressora Urano versao 3.00
		If lUsaTef .AND. lTefOk .AND. (nCartao + nValorDebi + nCheques) > 0 .AND. ctipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_CLISITEF // Sem Client / Com Client / Discado
			cVinculado := "1"
		EndIf
		If Len(aReserva) > 0
			If nTotDescont > 0
				nVlrPagto	:=	NoRound(nVlrTotal*A271FatRes(aReserva, (nVlrTotal+nTotDescont+nValCredito))[1] , nDecimais)
			ElseIf nVlrAcreTot > 0
				nVlrPagto	:=	NoRound(nVlrTotal*A271FatRes(aReserva, ((nVlrTotal+nValCredito+nVlrDescTot)-nVlrAcreTot))[1] , nDecimais)
			Else
				nVlrPagto	:=	NoRound(nVlrTotal*A271FatRes(aReserva, (nVlrTotal+nValCredito+nVlrDescTot))[1], nDecimais)
			EndIf

			If lAbreCup
				nRet := IFPagto(nHdlECF, cFormaPagto, cVinculado, nVlrPagto,;
						nDecimais, NIL, aImpsSL1)
			EndIf
    	Else
			nRet := IFPagto(nHdlECF, cFormaPagto, cVinculado, nVlrTotal,;
							nDecimais, NIL, aImpsSL1)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a troca automatica da serie do checkout de acordo com a tabela SL6.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LjAltSerie( cEstacao, cDoc )
	
	If nRet == 0
		// Verifica se tem cupom reduzido
		If lUsaTef .AND. cTipTef == TEF_CLISITEF .AND. lCartao
			If oTef:CupomReduz()
				If !Empty(oTef:cCupomRedu)
					cMsgCupom := oTef:cCupomRedu + CHR(10) +  cMsgCupom
					cMsgCupom := StrTran(cMsgCupom, ",", ".")
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
		//³possibilita ao usuario montar um parametro o qual seja executada  ³
		//³uma condicional.                                                  ³
		//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
		//³erro na base de clientes ja implantada.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aReserva) > 0 
			If lAbreCup
	   			nRet := IFFechaCup(nHdlECF, cMsgCupom , Nil , nVlrTotal )
			EndIf
		Else
			nRet := IFFechaCup(nHdlECF, cMsgCupom , Nil , nVlrTotal )	
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³PTG,ANG,CHI,COL - Nao Utilizara ECF       	  		³
		//³Recebe o numero do cupom para grava no L1_DOC. 		³
		//³Faz a impressao do comprovante de venda		  		³
		//³												  		³		
		//³Release 11.5 - Controle de Formularios - F2CHI 		³
		//³A funcao Lj7ImpCNF sera executada apenas p/obter o	³
		//³nro do comprovante de venda.A impressao acontecera 	³
		//³no final do processo de venda pela funcao Lj7ImpLoc	³
		//³apos validar o tipo de entrega dos itens da venda.   ³
		//³Paises: Chile/Colombia                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If LjNfPtgNEcf(SM0->M0_CGC) .AND. !lCFolLocR5
			aNumPed := Lj7ImpCNF( .F. )
			If Len(aNumPed[2]) == 0
				nRet := -1
			Else
				RecLock("SL1",.F.)
				cDoc 			:= aNumPed[2][1]                             		
				SL1->L1_DOC 	:= cDoc
				MsUnLock()
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Faz a Impressao do comprovante.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				LjMsgRun( STR0060,, { || lImp := LojR110( SL1->L1_DOC, SL1->L1_SERIE, /*aDadosTefNf*/ ) } )	 //"Aguarde... Imprimindo." 		
				
				If ValType(lImp) == "L"
					If !lImp
						nRet := -1
					EndIf
				EndIf
			EndIf
		EndIf	
		
		                                                   	
		If nRet == 0
			lEncerra := .T.
			lFechaCup := .T.		
			If lUsaDisplay                   
				DisplayEnv(StatDisplay(), "1C"  + STR0020 )         //"Venda Finalizada."
				DisplayEnv(StatDisplay(), "2C"  + " " )        	
			EndIf
			If LjGetOPBM() <> Nil   
				lRetPbm := LjFinVend()
				If !lRetPbm
					lCancCup := .T.
					oPbm:ConfVend( .F. )
				EndIf
			EndIf
		Else
			// "Não foi possível realizar o fechamento do cupom fiscal. Operação não efetuada." ### "Atenção"
			HELP(' ',1,'FRT041')
			lFechaCup := .F.
			lCancCup  := .T.
		EndIf
	Else
		// "Não foi possível registrar as formas de pagamento. Operação não efetuada."
		HELP(' ',1,'FRT042')
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorno do ECF                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := (nRet == 0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a confirmacao ou desfazimento da transacao TEF                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaTef .AND. ctipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO+";"+TEF_CLISITEF+";"+TEF_CENTROPAG	
		If lTefOk .OR. lRetPbm .OR. Len(aRegTEF) > 0 .OR. Len( aTefBKPCS ) > 0 			// Transação preparada para ser finalizada
			If cTipTef == TEF_CLISITEF														// Se é CLISITEF
				If lRet 																	// Fechamento do cupom Fiscal efetuado com sucesso
					oTEF:ImpCupTef( nVlrTotal, @lRelGer )         			    			// Imprime Cupom TEF
					lErrCupTEF 	:= !oTef:lImprimiu											// Se houve erro ao imprimir o Cupom TEF
					lTefOk 		:= oTEF:lTefOk												// Se a transação TEF está OK
					If lTefOk
                    	If !(lErrCupTEF)
                    		nRet := IFPegCupom( nHdlECF, @cPegCOO)
                    		
                    		If nRet == 0    	
	                    		cUltimoCOO := cPegCOO  
	                    		 
	                    		If LjNfPafEcf(SM0->M0_CGC)
	                   				// Retorna o Contador Geral de Operação Não Fiscal
	  								nRet := IFStatus(nHdlECF, "36", @cContOnf)		
	
									// Retorna o Contador de Comprovante de Credito ou Debito		
									nRet := IFStatus(nHdlECF, "38", @cContCdc)		
			
									If lRelGer 
									    // Retorna o Contador Geral de Relatório Gerencial
										nRet := IFStatus(nHdlECF, "37", @cContRg)		
									EndIf  
								EndIf
								
                    		EndIf
                    	EndIf
					EndIf

					//Apos a impressao do comprovante limpa o array de transacoes 
					//de recarga de celular
					If oTef:nCodFuncao == 300 .OR. oTef:nCodFuncao == 301
						aRegTEF     := {}                                                        // Zera a Variavel usada na Vidalink         
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento para Recarga de Celular finalizada em CARTAO TEF ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lErrCupTEF
						If Len(aRegTEF) > 0 .AND. oTef:nCodFuncao == 0 
						    oTef:nCodFuncao := 301 
							oTef:ImpCupTef(nVlrTotal) 										// Imprime Cupom TEF
							lErrCupTEF 	:= !oTef:lImprimiu									// Se houve erro ao imprimir o Cupom TEF
							lTefOk 		:= oTef:lTefOk										// Se a transação TEF está OK
							aRegTEF     := {}
						End If
					End If
					If lErrCupTEF															// Se houve erro na impressão do Comprovante TEF, tenta cancelar o Cupom Fiscal
						nRet := IFPegCupom( nHdlECF, @cNumCupFis)							// Pega o número do COO da impressora
						If nRet==0 .AND. ( Alltrim(SL1->L1_DOC) == Alltrim(cNumCupFis) )	// Se conseguiu pegar o número do COO e ele não foi incrementado
							lRetTef := FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
														@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
														@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
														@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
														@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
														@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
														@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
														@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
														@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
														@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
														@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
														@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
														@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
														@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
														@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
														@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
														@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
														@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
														@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
														@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
														@aCProva		, @lCXAberto	, @oMensagem	, @oFntGet		,;
														NIL				, NIL			, NIL			, NIL			,;
														NIL				, @aRegTEF		, @lRecarEfet	, Nil			,;
														Nil				, @cMensagem)
							If !lRetTef														// Consegui cancelar o Cupom Fiscal
								Help(' ',1,'FRT046') 										// "Transação TEF cancelada devido à falha ao imprimir o comprovante TEF. O cupom fiscal será cancelado, pois o número seqüencial do Emissor do Cupom Fiscal não foi incrementado."
							EndIf
						Else
							lRetTef := .T. 													// Será necessário reter o Cupom, pois o COO não é o mesmo da Venda.
						EndIf
					Else
						lTemTEFPend := .F.
						aTefBKP     := {}
					EndIf
				Else 																		// Ocorreu um erro no registro do pagamento do ECF, ou na finalização da Venda
					oTEF:FinalTrn(0)														// Finaliza a TRN com parametro confirma = 1
					IF lCancCup																// Deverá ser cancelado o Cupom Fiscal pois ocorreu um erro no comando do Fechamento do Cupom Fiscal
						nRet := IFPegCupom( nHdlECF, @cNumCupFis)							// Pego o número do cupom atual
						IF nRet==0 .AND. ( Alltrim(SL1->L1_DOC) == Alltrim(cNumCupFis) )	// Se conseguiu pegar o número do COO e ele não foi incrementado
							Help(' ',1,'FRT043')											// "A operacao de TEF não foi concluída com sucesso. 
							lRetTef := FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
														@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
														@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
														@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
														@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
														@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
														@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
														@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
														@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
														@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
														@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
														@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
														@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
														@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
														@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
														@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
														@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
														@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
														@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
														@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
														@aCProva		, @lCXAberto	, @oMensagem 	, @oFntGet 		,;
														NIL				, NIL			, NIL			, NIL			,;
														NIL				, @aRegTEF		, @lRecarEfet	, NIL			,;
														Nil				, @cMensagem)
						EndIf
					Else 																	// Ocorreu um erro ao registrar o pagamento no ECF. Não é preciso cancelar o Cupom, apenas deve-se retornar a Venda
						Help(' ',1,'FRT047')												// "Transação TEF cancelada devido a impossibilidade de registrar a forma de pagamento no ECF."
																							// "Por favor, realize novamente a operação TEF, ou escolha uma nova forma de pagamento."
					Endif	
				EndIf
			ElseIf cTipTef == TEF_CENTROPAG .AND. cPaisLoc == "MEX" .AND. lRet
				oTEF:ImpCupTef( NIL , @lRelGer) 
				lTefOk := oTef:lTefOk							
			Else 																			// TEF diferente de CLISITEF
				If lRet 																	// Fechamento do cupom Fiscal efetuado com sucesso
					lTefOk := LOJA010T( "I"  			, "V"		, NIL         	, NIL	,;
					                    NIL  			, NIL		, lTemTEFPend	, NIL	,;
					                    Nil				, NIL		, NIL			, NIL	,;	
					                    @cOrcamen       , @lRelGer	) 
					If !lTefOk
						nRet := IFPegCupom( nHdlECF, @cNumCupFis)
						IF nRet==0 .AND. ( Alltrim(SL1->L1_DOC) == Alltrim(cNumCupFis) )	// Se conseguiu pegar o número do COO e ele não foi incrementado
							Help(' ',1,'FRT043')											// "A operacao de TEF não foi concluída com sucesso. O cupom será cancelado."
							lErrCupTEF	:= .T.												// Indica que houve erro na Transacao TEF
							lRetTef := FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
														@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
														@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
														@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
														@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
														@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
														@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
														@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
														@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
														@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
														@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
														@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
														@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
														@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
														@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
														@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
														@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
														@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
														@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
														@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
														@aCProva		, @lCXAberto	, @oMensagem 	, @oFntGet 		,;
														NIL				, NIL			, NIL			, NIL			,;
														NIL				, @aRegTEF		, @lRecarEfet	, NIL			,;
														NIL				, @cMensagem)
							If lRetTef														// Não consegui cancelar o Cupom Fiscal
								Help(' ',1,'FRT034')										// "Erro com a Impressora Fiscal. Operação não efetuada.", "É necessário efetuar Nota de Devolução."
								lErrCupTEF := .T.											// Seta que há erro na impressão do Cupom TEF
							EndIf
						Else
							lRetTef := .T.													// Será necessário reter o Cupom, pois o COO não é o mesmo da Venda.
							lErrCupTEF := .T.												// Seta que há erro na impressão do Cupom TEF
						EndIf
					
					Else   

						If LjNfPafEcf(SM0->M0_CGC)
	          				// Retorna o Contador Geral de Operação Não Fiscal
							nRet := IFStatus(nHdlECF, "36", @cContOnf)		
	
							// Retorna o Contador de Comprovante de Credito ou Debito		
							nRet := IFStatus(nHdlECF, "38", @cContCdc)		
		
							If lRelGer 
							    // Retorna o Contador Geral de Relatório Gerencial
								nRet := IFStatus(nHdlECF, "37", @cContRg)		
							EndIf  
						EndIf
						
					EndIf
				Else 																		// Ocorreu um erro ou registro do pagamento do ECF, ou na finalização da Venda
					lTefOk := LOJA010T( "F"    			, "N"		, NIL			, NIL	,;
									     NIL   			, NIL		, NIL			, NIL	,;
									     Nil			, NIL		, NIL  			, NIL	,;	
									     @cOrcamen	)
					IF lCancCup 															// Deverá ser cancelado o Cupom Fiscal pois ocorreu um erro no comando do Fechamento do Cupom Fiscal
						nRet := IFPegCupom( nHdlECF, @cNumCupFis)							// Pego o número do cupom atual
						IF nRet==0 .AND. ( Alltrim(SL1->L1_DOC) == Alltrim(cNumCupFis) )	// Se conseguiu pegar o número do COO e ele não foi incrementado
							Help(' ',1,'FRT043')											// "A operacao de TEF não foi concluída com sucesso. O cupom será cancelado."									     
							lRetTef := FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
														@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
														@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
														@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
														@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
														@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
														@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
														@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
														@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
														@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
														@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
														@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
														@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
														@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
														@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
														@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
														@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
														@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
														@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
														@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
														@aCProva		, @lCXAberto	, @oMensagem 	, @oFntGet 		,;
														NIL				, NIL			, NIL			, NIL			,;
														NIL				, @aRegTEF		, @lRecarEfet	, NIL			,;
														NIL				, @cMensagem)
						Endif
					Else 																	// Ocorreu um erro ao registrar o pagamento no ECF. Não é preciso cancelar o Cupom, apenas deve-se retornar a Venda
						Help(' ',1,'FRT048')												// "Transação TEF cancelada devido à falha ao registrar a forma de pagamento no ECF."
																							// "Por favor, realize novamente a operação TEF, ou escolha uma nova forma de pagamento."
					Endif
				EndIf
			EndIf
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³Se houver alguma transacao TEF pendente, deve cancelar no SiTef³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    ElseIf lVerTEFPend .AND. lTefMult .AND. cMV_TEFPEND $ "1|2" 	    
	    	aTefMult  := AClone(aBckTEFMult)
	    	If LEN(aTefMult) > 0
		    	//HOMOLOGACAO: Enviar o desfazimento da operação TEF para impedir transações pendentes no Sitef
				If TEF_lEnvDF()
			    	If LOJA010T(	"F"   			, "D"		, NIL			, NIL	,;
			        	          	NIL   			, NIL		, NIL			, NIL	,;
			        	          	Nil				, NIL		, NIL			, NIL	,;	
			        	          	@cOrcamen	)
				    	MsgAlert(STR0015) 	//"Transação TEF cancelada!"
				 	EndIf
				 	//Na versào 3.00 do TEF qdo quando ocorre erro nao e necessario cancelar enviei o desfazimento, respeito as versoes anteriores do Sitef
		      	ElseIf !(SuperGetMV("MV_TEFVERS") == "03.00") .OR. lTefMult
					If LOJA010T( "F"   			, "N"		, NIL			, NIL   ,;	//Antigamente esta função nao retornava verdadeiro ou falso
				    		      NIL   		, NIL		, NIL			, NIL	,;
				    		      Nil			, NIL		, NIL			, NIL	,;	
				    		      @cOrcamen	)
				    	MsgAlert(STR0015) 	//"Transação TEF cancelada!"
		         	EndIf
		      	EndIf	
	      	EndIf
	      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz cancelamento do cupom pois ocorreu um erro na finalização da Venda                    ³
			//³Como não houve uma impressão do Comprovante TEF, pode ser cancelado normalmente           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCancCup
				Help(' ',1,'FRT049')	// "O cupom fiscal será cancelado devido ao erro na finalização da venda."
				lRetTef := FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
											@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
											@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
											@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
											@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
											@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
											@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
											@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
											@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
											@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
											@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
											@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
											@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
											@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
											@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
											@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
											@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
											@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
											@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
											@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
											@aCProva		, @lCXAberto	, @oMensagem	, @oFntGet 		,;
											NIL				, NIL			, NIL			, NIL			,;
											NIL				, @aRegTEF		, @lRecarEfet	, NIL			,;
											NIL				, @cMensagem)
			Endif 	      	
	    Else // Usuário esta habilitado para usar o TEF, mas a Venda envolve outra modalidade de pagamento
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³Ponte de Entrada de Templates para a rotina do PBM Vidalink.                           ³
		    //³Imprime comprov. venda Vidalink. Comando oTEF:ImpCupTef().Se nao existir pagto c/TEF   ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		If lDroVLImpt
				aRet := ExecTemplate("DroVLImp",.F.,.F.,{nVidaLink})
				nVidaLink := aRet[1]
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz cancelamento do cupom pois ocorreu um erro na finalização da Venda                    ³
			//³Como não houve uma impressão do Comprovante TEF, pode ser cancelado normalmente           ³									 ³  
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCancCup
				Help(' ',1,'FRT049')	// "O cupom fiscal será cancelado devido ao erro na finalização da venda."
				lRetTef := FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
											@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
											@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
											@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
											@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
											@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
											@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
											@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
											@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
											@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
											@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
											@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
											@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
											@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
											@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
											@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
											@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
											@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
											@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
											@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
											@aCProva		, @lCXAberto	, @oMensagem	, @oFntGet 		,;
											NIL				, NIL			, NIL			, NIL			,;
											NIL				, @aRegTEF		, @lRecarEfet	, NIL			,;
											NIL				, @cMensagem)
			Endif 
	    EndIf
	Else // Usuário não é TEF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz cancelamento do cupom pois ocorreu um erro na finalização da Venda                    ³
		//³ para caixas que não utilizam TEF                     									 ³  
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCancCup
			Help(' ',1,'FRT049')	// "O cupom fiscal será cancelado devido ao erro na finalização da venda."
			FR271FCancCup(	.T.				, @oHora		, @cHora		, @oDoc			,;
							@cDoc			, @oCupom		, @cCupom		, @nVlrPercIT	,;
							@nLastTotal		, @nVlrTotal	, @nLastItem	, @nTotItens	,;
							@nVlrBruto		, @oDesconto	, @oTotItens	, @oVlrTotal	,;
							@oFotoProd		, @nMoedaCor	, @cSimbCor		, @oTemp3		,;
							@oTemp4			, @oTemp5		, @nTaxaMoeda	, @oTaxaMoeda	,;
							@nMoedaCor		, @cMoeda		, @oMoedaCor	, @cCodProd		,;
							@cProduto		, @nTmpQuant	, @nQuant		, @cUnidade		,;
							@nVlrUnit		, @nVlrItem		, @oProduto		, @oQuant		,;
							@oUnidade		, @oVlrUnit		, @oVlrItem		, @lF7			,;
							@cCliente		, @cLojaCli		, @lOcioso		, @nVlrFSD		,;
							@nVlrDescTot	, @aItens		, @nVlrMerc		, @lFechaCup	,;
							@cUsrSessionID	, @cContrato	, @aCrdCliente	, @aContratos	,;
							@aRecCrd		, @aTEFPend		, @aBckTEFMult	, @cCodConv		,;
							@cLojConv		, @cNumCartConv	, @uCliTPL		, @uProdTPL		,;
							@aVidaLinkD		, @aVidaLinkc 	, @nVidaLink	, @lVerTEFPend	,;
							@nTotDedIcms	, @lImpOrc		, @nVlrPercTot	, @nVlrPercAcr	,;
							@nVlrPercOri	, @nQtdeItOri	, @nNumParcs	, @aImpsSL1		,;
							@aImpsSL2		, @aImpsProd	, @aImpVarDup	, @aTotVen		,;
							@nTotalAcrs		, @aCols		, @aHeader 		, @aDadosJur	,;
							@aCProva		, @lCXAberto	, @oMensagem	, @oFntGet 		,;
							NIL				, NIL			, NIL			, NIL			,;
							NIL				, @aRegTEF		, @lRecarEfet	, NIL			,;
							NIL 			, @cMensagem)
		Endif 
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o produto de vendas estiver amarrado a um ³
	//³produto de garantia                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lR5 .AND. FindFunction(cImpRGer) .AND. Len(LjGetGarant()) > 0
		aRelGer := LjGetGarant()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a busca no aRelGer para saber a quantidade de       ³
		//³vias necessarias imprimir do Contrato de Garantia Estendida.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nXCount := 1 To Len(aRelGer)
			If Empty(aRelGer[nXCount][4])
				nForRel++
			EndIf
		Next nXCount
		For nCont:=1 To nForRel
			cRet := chr(16) + &cImpRGer.(aRelGer[nCont][1],aRelGer[nCont][2],aRelGer[nCont][3],aRelGer[nCont][4],;
	        		                      aRelGer[nCont+1][1],aRelGer[nCont+1][2],aRelGer[nCont+1][3],SA1->A1_NOME,;
	        		                      nMoedaCor)
		Next nCont 
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a confirmacao ou desfazimento da transacao de credito (SIGACRD)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If CrdXInt() 
	   If !Empty(cContrato)
          If lTransCrd
			 aTmpCliCrd := {}
			 aAdd( aTmpCliCrd, aCrdCliente[2] )     // Numero do cartao
			 aAdd( aTmpCliCrd, aCrdCliente[1] )		// CPF
			 aAdd( aTmpCliCrd, nVlrTotal )			// Valor da venda			
			 aAdd( aTmpCliCrd, (nVlrAcreTot * 100 / (nVlrTotal-nVlrAcreTot)) )	// Juros da venda
			 aAdd( aTmpCliCrd, Len(aParcCrd) )		// Numero de parcelas
			 aAdd( aTmpCliCrd, 1 )					// Venda forcada
			 aAdd( aTmpCliCrd, "" )					// Responsavel pela venda forcada
			 aAdd( aTmpCliCrd, aClone(aParcCrd) )		// Dados das parcelas [n,1]=Data vencto [n,2]=Valor da parcela [n,3]=Forma de pagto
			 aAdd( aTmpCliCrd, SM0->M0_CODIGO+"-"+FWGETCODFILIAL+"-"+Alltrim(SM0->M0_NOME)  )		// Loja da venda
			 aAdd( aTmpCliCrd, SL1->L1_PDV )			// PDV
			 aAdd( aTmpCliCrd, xNumCaixa() )			// Caixa
			 aAdd( aTmpCliCrd, cOrcam )              // Num. do orcamento
			 aAdd( aTmpCliCrd, aClone(aProdCrd))     // Produtos selecionados numa venda
			 aAdd( aTmpCliCrd, aClone(aPgtos)  )     // Parcelas de uma venda
	         aAdd( aTmpCliCrd, FWGETCODFILIAL  )     // Filial do Caixa que esta sendo utilizado
	         aAdd( aTmpCliCrd, SL1->L1_CLIENTE )     // Cliente
	         aAdd( aTmpCliCrd, SL1->L1_LOJA    )     // Loja			
			
			 If !( lRet ) .OR. ((lUsaTef .AND. lCartao .AND. !lTefOk) .AND. aScan(aPgtos,{|x| Alltrim(x[3])$"CD,CC" })>0 )
			    // Faz o desfazimento da transacao de credito
			    aRetCrd := CrdxVenda( "3"   ,aTmpCliCrd   ,cContrato   ,.T.   ,;
			                           NIL  ,NIL )		
			 Else
			    // Confirma a transacao de credito
			    aRetCrd := CrdxVenda( "2" 	 ,aTmpCliCrd   	,cContrato  ,.T.   ,;
			                          Nil  	 ,Nil			,Nil		,aRecCrd)
			 EndIf
	      Else
             aDadosCrd := {}
		     aAdd( aDadosCrd, aCrdCliente[2] ) 		// Numero do cartao
		     aAdd( aDadosCrd, aCrdCliente[1] )		// CPF	
			 // Faz o desfazimento da transacao de credito		     
		     aRetCrd := CrdxVenda( "3"   ,aDadosCrd   ,cContrato   ,.T.   ,;
		                            NIL  ,NIL )		
	      EndIf			
	   ElseIf lForcada
	      CrdCpvFin()   
	   EndIf   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³Se tiver algum contrato pendente gerado na venda atual, cancela   ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	      
	   If Len(aContratos) > 0
	      aDadosCrd := {}
		  aAdd( aDadosCrd, aCrdCliente[2] ) 		// Numero do cartao
		  aAdd( aDadosCrd, aCrdCliente[1] )		    // CPF	
	      For nI := 1 to Len(aContratos)	   
	         If aContratos[nI] == cContrato        //Ignora se for o contrato da propria venda
	            Loop   
	         EndIf
		     aRetCrd := CrdxVenda( "3"   ,aDadosCrd   ,aContratos[nI]   ,.T.   ,;
		                            NIL   ,NIL )		
	      Next nI
	   EndIf   
	EndIf

	// (Encerrou o cupom)
	If lEncerra
		// (Erro no Cupom TEF)
		If lErrCupTEF
			// (Nao conseguiu cancelar o cupom fiscal)
			If lRetTef
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso ocorra erro na transacao TEF, continua a gravacao do cupom, ³
				//³ pois o mesmo nao pode ser cancelado no ECF.                      ³
				//³ Neste caso sera necessario realizar uma NOTA DE DEVOLUCAO.       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aSL1 := {{"L1_SITUA"	, "00"	}, ;						// "00" - Venda Efetuada Com Sucesso
						 {"L1_STATUS"	, "T"	}, ; 						// Indica que houve erro na Transacao TEF
			    	     {"L1_VENDTEF"	, "N"	}, ;
						 {"L1_FORMPG"	, Fr271tuFORMPG( cItemCond, lCondNegF5, aParcOrc, aFormCtrl,;
												         aPgtos) }, ;			        	 
			    	     {"L1_DATATEF"	, ""	}, ;
			    	     {"L1_HORATEF"	, ""	}, ;
				         {"L1_DOCTEF"	, ""	}, ;
				         {"L1_AUTORIZ"	, ""	}, ;
		    		     {"L1_INSTITU"	, ""	}, ;
			        	 {"L1_DOCCANC"	, ""	}, ;
				         {"L1_DATCANC"	, ""	}, ;
				         {"L1_HORCANC"	, ""	}, ;
		    		     {"L1_NSUTEF"	, ""	}, ;
	    	    		 {"L1_TIPCART"	, ""	} }
						 aReserva := {}
						 
				FR271BGeraSL("SL1", aSL1, .F.)
					If lImpOrc .AND. FindFunction("FR271HRPCImpOrc")
					   FR271HRPCImpOrc(SL1->L1_NUM)
					EndIf   
			EndIf
		Else
			If Len(aReserva) == 0
			    lVendaOK  := .F.
				If 	!Empty(SL1->L1_DOCPED) .Or. !Empty(SL1->L1_DOC)
					aSL1 := {{"L1_SITUA", "00"}}						// "00" - Venda Efetuada Com Sucesso
					lVendaOK  := .T.
				Else
					aSL1 := {{"L1_SITUA", "ER"}}						// "ER" - Erro no Orçamento
				EndIf	
			EndIf
			If !lAbrecup .AND. !lCFolLocR5
				If lResume
					Aadd(aSL1,{"L1_DOC"		,cDoc					})
					Aadd(aSL1,{"L1_SERIE"	,LJGetStation("SERIE")	})
					Aadd(aSL1,{"L1_NUMCFIS"	,cDoc					})
				Else
					Aadd(aSL1,{"L1_DOC"		,""	})
					Aadd(aSL1,{"L1_SERIE"	,""	})
					Aadd(aSL1,{"L1_NUMCFIS"	,""	})
				EndIf
			EndIf
			
			 
	  		// Contador Geral de Operação Não Fiscal
			If SL1->(FieldPos("L1_CONTONF")) > 0   
				aAdd( aSL1, { "L1_CONTONF" , AllTrim(cContOnf) } )
			EndIf
	
			// Contador de Comprovante de Credito ou Debito            
	        If  SL1->(FieldPos("L1_CONTCDC")) > 0
				aAdd( aSL1, { "L1_CONTCDC" , AllTrim(cContCdc) } )
	 		EndIf
	
		   	// Contador Geral de Relatório Gerencial			
			If SL1->(FieldPos("L1_CONTRG")) > 0     
				aAdd( aSL1, { "L1_CONTRG" , AllTrim(cContRg) } )
	        EndIf
			
			FR271BGeraSL("SL1", aSL1, .F.)
			If Len(aReserva) == 0 .AND. lImpOrc .AND. lVendaOK .AND. FindFunction("FR271HRPCImpOrc")  
				FR271HRPCImpOrc(SL1->L1_NUM)
			EndIf   				
		EndIf

		// (Nao teve Erro no Cupom TEF) .OR. ((Erro no Cupom TEF) .AND. (nao conseguiu cancelar o cupom fiscal))
		If !lErrCupTEF .OR. (lErrCupTEF .AND. lRetTEF)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a Impressao do Cheque. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(LjGetStation("IMPCHQ")) .AND. !Empty(LjGetStation("PORTCHQ"))
				FR271HImpCH(@aParcelas)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Release 11.5 - Localizazoes - F2CHI   						³
			//³Impressao da Factura/Boleta/Comprovante de Venda (Nao Fiscal)³
			//³Paises:Chile/Colombia 										³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			
			If lCFolLocR5 .AND. !LjProfile(28) 
				If lImpCNFLoc
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se houver itens de venda que obrigue a impressao de um³
					//³comprovante de venda, executar a funcao Lj7ImpCnf     ³
					//³para retornar o numero do pedido.                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aRetCNF := Lj7ImpCNF( lTefOk, n271AFatRes, lAbrecup,cOrcam)
				EndIf								
				Lj7ImpLoc (aBreakNota,aRetCNF,NIL,lImpCNFLoc) 				
			    
				If aRetCNF[1] .AND. Len(aRetCNF[2]) > 0
					aSL1 := {{"L1_DOCPED", aRetCNF[2][1]		}, ;										// Numero do cupom nao fiscal (pedido) 
							 {"L1_SERPED", If(Len(aRetCNF[2])==3,aRetCNF[2][3],LjGetStation("LG_SERIE"))},;	// Numero do serie do cupom nao fiscal (pedido)
							 {"L1_SITUA" , IIF(!Empty(aRetCNF[2][1]),"00","ER")}}							// "00" - Venda Efetuada Com Sucesso
					FR271BGeraSL("SL1", aSL1, .F.)
				EndIf				

				If lImpOrc .AND. FindFunction("FR271HRPCImpOrc")
				   FR271HRPCImpOrc(SL1->L1_NUM)
				EndIf   				
								
			Else
				For nI := 1 To Len(aItens)
					If !aItens[nI][AIT_CANCELADO]
						SL2->(DbSetOrder(1))
						If SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM+FR271BPegaIT(aItens[nI][AIT_ITEM])))
							If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2" // RETIRA POSTERIOR ou ENTREGA														
									lImpNFiscal := .T.													
									Exit
							ElseIf lR5 .AND. SuperGetMv("MV_LJIMPGF",,.F.) .AND. Len(aReserva) > 0 .AND. Len(aItProdGar) > 0 .AND.;
									aScan(aItProdGar,{|x| AllTrim(x[1])==AllTrim(SL2->L2_PRODUTO)}) > 0 									
								lImpNFiscal := .T.
							Endif
						ElseIf SL2->(DbSeek(xFilial("SL2") + cOrcam + FR271BPegaIT(aItens[nI][AIT_ITEM])))
							If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2" // RETIRA POSTERIOR ou ENTREGA
								lImpNFiscal := .T.
								Exit
							ElseIf lR5 .AND. SuperGetMv("MV_LJIMPGF",,.F.) .AND. Len(aReserva) > 0 .AND. Len(aItProdGar) > 0 .AND.;
									aScan(aItProdGar,{|x| AllTrim(x[1])==AllTrim(SL2->L2_PRODUTO)}) > 0 									
								lImpNFiscal := .T.
							Endif
						Endif
					Endif		
				Next nI
			
				If Len(aReserva) > 0 .AND. !(lErrCupTEF) .AND. !(lRetTef)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Faz a impressao do cupom nao fiscal (comprovante da venda) e se houver impressora configurada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lImpNFiscal
						If !aRetCNF[1] .AND. !Empty( cImpFisc )
							aFatRes		:= A271FatRes(aReserva, (SL1->L1_VLRTOT + nValCredito + nVlrDescTot))
							n271AFatRes := aFatRes[2]
							nTotSemRes	:= aFatRes[3]
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Tenta ate 5 vezes fazer a impressao do cupom nao fiscal ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							While !aRetCNF[1] .AND. lPergNov .AND. nContPerg <= 5
							
								aRetCNF := Lj7ImpCNF( lTefOk	, n271AFatRes	, lAbrecup,cOrcam ,;
												 nTotSemRes	, nMoedaCor		) //"Aguarde ... imprimindo o comprovante de venda ...."
								nContPerg := nContPerg + 1
	
								If aRetCNF[1] .AND. !(Empty(aRetCNF[2][1]))
									lPergNov := .F.
								Else
									MsgAlert(STR0035)//"Erro na Impressão do Documento Não Fiscal do Pedido. Verifique a conexão com a impressora e/ou falta de papel. Em seguida, confirme."
								EndIf
							End
						Endif
						If lPergNov
							If !Empty(cUltimoCOO) .OR. !Empty(SL1->L1_DOC)
								If MsgYesNo(STR0056)//"Devido a erro na impressora, não será possível imprimir o comprovante do Pedido. Confirma a finalização mesmo assim?"
									lPergNov := .F.
									If !Empty(cUltimoCOO)
										aRetCNF[2][1] := Alltrim(cUltimoCOO)
									ElseIf !Empty(SL1->L1_DOC)
										aRetCNF[2][1] := Alltrim(SL1->L1_DOC)							
									EndIf
								EndIf
							EndIf
						EndIf
		
						If !(lPergNov)
							aSL1 := {{"L1_DOCPED", aRetCNF[2][1]		}, ;										// Numero do cupom nao fiscal (pedido) 
									 {"L1_SERPED", If(Len(aRetCNF[2])==3,aRetCNF[2][3],LjGetStation("LG_SERIE"))},;	// Numero do serie do cupom nao fiscal (pedido)
									 {"L1_SITUA" , IIF(!Empty(aRetCNF[2][1]),"00","ER")}}							// "00" - Venda Efetuada Com Sucesso
							FR271BGeraSL("SL1", aSL1, .F.)				
			
							If lImpOrc .AND. FindFunction("FR271HRPCImpOrc")
							   FR271HRPCImpOrc(SL1->L1_NUM)
							EndIf   				
							If ExistBlock("FRTCLICHE")
								aFRTCliche := ExecBlock("FRTCLICHE", .F., .F.)
				                    For nX := 1 To Len(aFRTCliche)
				            	    	oCupom:AppendText(aFRTCliche[nX])
				                    Next nX
							Else
									oCupom:AppendText((chr(10) + chr(13)))
									oCupom:AppendText((STR0053) + chr(10) + chr(13))	// "        TOTVS  S / A          "
									oCupom:AppendText((STR0054) + chr(10) + chr(13))	// "    Av. Braz Leme, 1399 - São Paulo     "
									oCupom:AppendText((STR0055) + chr(10) + chr(13))	// "          www.microsiga.com.br          "
							EndIf
								oCupom:AppendText((DToC(dDatabase)+" "+Time()+" PDV:"+PadR(aRetCNF[2][2],4)+" COD:"+StrZero(Val(aRetCNF[2][1])+1,TamSX3("L1_DOC")[1])) + chr(10) + chr(13))	// "  PDV:" "   COD:"
								oCupom:AppendText((FRT_SEPARATOR) + chr(10) + chr(13))
								oCupom:AppendText((PADC(STR0051,40) + chr(10) + chr(13)))			// "     C U P O M   N Ã O   F I S C A L    "
								oCupom:AppendText((chr(10) + chr(13))	)
								oCupom:AppendText((STR0050) + chr(10) + chr(13))					// "ITEM   CÓDIGO           DESCRIÇãO       "
								oCupom:AppendText((STR0049 + "("+cSimbCor+")" + chr(10) + chr(13))) // "      QTDxUNITARIO    ST     VALOR( SIMBOLO ) "
								oCupom:AppendText((FRT_SEPARATOR) + chr(10) + chr(13))
								oCupom:GoEnd()
									
							For nIT := 1 To Len(aReserva)
								oCupom:AppendText(( StrZero(aReserva[nIT][1],3)+" "+Left(aReserva[nIT][2],13)+" "+Left(aReserva[nIT][4],21) )+ chr(10) + chr(13))
								If cPaisLoc == "BRA"
										oCupom:AppendText(( aReserva[nIT][5]+"x"+aReserva[nIT][6]+PadR(aReserva[nIT][7],6)+"%"+Transform(aReserva[nIT][8],PesqPict("SL2", "L2_VLRITEM", 13,nMoedaCor)) ) + chr(10) + chr(13))
									If !Empty(aReserva[nIT][9]) .And. Alltrim(aReserva[nIT][9]) != "0.00%"
										oCupom:AppendText((STR0052+aReserva[nIT][9]) + chr(10) + chr(13))  // "Desconto de :  "
									Endif
								Else       
									oCupom:AppendText(( aReserva[nIT][5]+"x"+aReserva[nIT][6]+Space(06)+Transform(aReserva[nIT][8],PesqPict("SL2", "L2_VLRITEM", 13,nMoedaCor)) ) + chr(10) + chr(13))
								EndIf
									
								oCupom:GoEnd()
							    oCupom:Refresh()
							Next nIT
			
							If nVlrTotal > nVlrBruto                                            
								oCupom:AppendText((STR0007 + Trans(If(cPaisLoc=="BRA",NoRound(nVlrTotal-nVlrBruto*A271FatRes(aReserva, SL1->L1_VLRTOT)[2], nDecimais),aDadosJur[1]),PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     A C R E S C I M O   "
								lSubTot := .T.
							ElseIf nVlrTotal < nVlrBruto
								oCupom:AppendText((STR0008 + Trans(If(cPaisLoc=="BRA",NoRound(nVlrBruto-nVlrTotal*A271FatRes(aReserva, nVlrBruto)[2], nDecimais),aDadosJur[9]),PesqPict("SL1","L1_DESCONT",14,nMoedaCor))) + chr(10) + chr(13))	// "     D E S C O N T O     "
								lSubTot := .T.
							EndIf
			
							oCupom:AppendText((FRT_SEPARATOR))
							If nVlrTotal > nVlrBruto
								oCupom:AppendText((STR0009 + Trans(nVlrTotal*A271FatRes(aReserva, SL1->L1_VLRTOT)[2],PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     T O T A L           "
								lSubTot := .T.
							ElseIf nVlrTotal < nVlrBruto
								oCupom:AppendText((STR0009 + Trans(nVlrTotal*Min(A271FatRes(aReserva, SL1->L1_VLRTOT)[2],1),PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13)) 	// "     T O T A L           "
								lSubTot := .T.
							Else
								oCupom:AppendText((STR0009 + Trans(nVlrTotal*A271FatRes(aReserva, SL1->L1_VLRTOT)[2],PesqPict("SL1","L1_VLRTOT",14,nMoedaCor))) + chr(10) + chr(13))	// "     T O T A L           "				
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
							//³possibilita ao usuario montar um parametro o qual seja executada  ³
							//³uma condicional.                                                  ³
							//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
							//³erro na base de clientes ja implantada.                           ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cMsgCupom := AllTrim(SuperGetMV("MV_LJFISMS"))
							If Empty(cMsgCupom)
								cMsgCupom := Rtrim(SLG->LG_MSGCUP)
							EndIf 
							cMsgCupom := If( Substr(cMsgCupom,1,1)=="&", &(Substr(cMsgCupom,2,Len(cMsgCupom))), cMsgCupom )
							aMensagem:=Fr271IMsgTela(cMsgCupom)
								oCupom:AppendText((chr(10) + chr(13)))
								oCupom:AppendText((chr(10) + chr(13)))
							For nI := 1 to Len(aMensagem)
								    oCupom:AppendText((aMensagem[nI]) + chr(10) + chr(13))
							Next nI    
								oCupom:AppendText((chr(10) + chr(13)))
								oCupom:AppendText((DToC(dDatabase)+" "+Time()+STR0003+PadR(aRetCNF[2][2],4)+STR0004+aRetCNF[2][1])	+ chr(10) + chr(13)) // "  PDV:" "   COD:"
								oCupom:AppendText((chr(10) + chr(13)))
								oCupom:AppendText(("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^") + chr(10) + chr(13))
			            
						Else
							MsgAlert(STR0036) //"Existe erro com a impressora fiscal. Necessário reter o cupom e avisar o superior imediato!"	
							aSL1 := {{ "L1_SITUA",	"EP" }}
							FR271BGeraSL("SL1", aSL1, .F.)
	
							oCupom:AppendText((DToC(dDatabase)+" "+Time()+STR0003+PadR(aRetCNF[2][2],4)+STR0004+StrZero(Val(aRetCNF[2][1])+1,TamSX3("L1_DOC")[1])) + chr(10) + chr(13))	// "  PDV:" "   COD:"
							oCupom:AppendText((FRT_SEPARATOR) + chr(10) + chr(13))
							oCupom:AppendText((chr(10) + chr(13)))
							oCupom:AppendText((PADC( STR0037 ,40))+ chr(10) + chr(13))	// "     C U P O M   N Ã O   F I S C A L    " 
							oCupom:AppendText((chr(10) + chr(13)))
							oCupom:AppendText((STR0039) + chr(10) + chr(13))			// " Erro na emissão do Cupom Não fiscal"
							oCupom:AppendText((STR0040) + chr(10) + chr(13))         	// "									"
							oCupom:AppendText((FRT_SEPARATOR) + chr(10) + chr(13))
						EndIf
						aReserva	:= {}		//Limpa a reserva para o proximo orçamento     
	                Endif
	     		EndIf
			    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizar dados do pedido na SL2³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aRetCNF[1]
					SL2->(DbSetOrder(1))
					For nI := 1 To Len(aItens)
						If !aItens[nI][AIT_CANCELADO]
							If SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM+FR271BPegaIT(aItens[nI][AIT_ITEM])))
								If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2" // RETIRA POSTERIOR ou ENTREGA
									aSL2 := {{"L2_PDV", aRetCNF[2][2]},;	// Numero do PDV
											 {"L2_DOCPED",	aRetCNF[2][1]},;	// Numero do cupom nao fiscal (pedido) L2_DOCPED
											 {"L2_SERPED",	If(Len(aRetCNF[2])==3,aRetCNF[2][3],LjGetStation("LG_SERIE")) }} // Numero do serie do cupom nao fiscal (pedido) L2_SERPED
									FR271BGeraSL("SL2", aSL2, .F.)					
								EndIf
	                        EndIf
						EndIf
					Next nI
	            EndIf
			Endif               
			
		
           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta a sequancia dos itens na SL2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		    DbSelectArea("SL2")
		    DbSetOrder(1)
		    If DbSeek(xFilial("SL2") + SL1->L1_NUM) 
				nItemAjuste := 0   
		    	While !Eof() .AND. SL2->L2_FILIAL + SL2->L2_NUM == SL1->L1_FILIAL + SL1->L1_NUM
   					nItemAjuste++          				
					cItemAjuste := FR271BPegaIT(nItemAjuste)	// Retorna a sequencia correta do item	
		    		aSL2 := {{"L2_ITEM", cItemAjuste}}			
					FRTGeraSL("SL2", aSL2, .F.)	
					SL2->(DbSkip())	           
		   		End
		    Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Template Function após o fechamento do cupom fiscal³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	If lFRTEntregt
				ExecTemplate('FRTEntreg', .F., .F., { 	cNCartao , cCodDEP , cNomeDEP  , aPgtos			,;
														nDinheiro, nCheques, nCartao   , nFinanciado	,;
														nConvenio, nVales  , nValorDebi, nOutros	    ,;
														aTefDados }) 
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizando os valores da variaveis³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			cCodDEP  := ""
			cNomeDEP := ""  
			cMensagem := STR0001 //"   Protheus Front Loja"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ponto de entrada após o fechamento do cupom fiscal³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	If ExistBlock("FRTEntreg") 
				ExecBlock("FRTEntreg", .F., .F., { aCrdCliente, cCodDEP , cNomeDEP  , aPgtos		,;
													nDinheiro, nCheques, nCartao   , nFinanciado	,;
													nConvenio, nVales  , nValorDebi, nOutros	    ,;
													aTefDados })
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alteracao especifica para atender a legislacao do SEFAZ ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If LjAnalisaLeg(4)[1]
				If lGaveta
					If (!Empty(LJGetStation("PORTGAV"))) .AND. (LJGetStation("PORTIF") <> LJGetStation("PORTGAV"))
						GavetaAci(nHdlGaveta, LJGetStation("PORTGAV"))
					Else
						IFGaveta(nHdlECF)
					EndIf
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Informar a Retaguarda o Status Atual do Check-Out. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FR271BGerSLI(cEstacao, "CON", " |" + Alltrim(cPDV) + ;
						"|"    + AllTrim(cDoc) + "|" + 	AllTrim(Str(nVlrTotal,14,2))+;
						"|"    + AllTrim(Str(nTotItens)), "SOBREPOE" )
	
			aKey := FR271GLock( aKey, @lLocked, @oTimer )
			
			FR271GRefr( @cCliente		, @cLojaCli		, @aItens		, @aTEFPend		,;
						@aBckTEFMult	, @lOcioso		, @lVerTEFPend	, @lAltVend		,;
						@nVlrPercIT		, @nLastTotal	, @nLastItem	, @nTotItens	,;
						@nVlrTotal		, @nValIPI		, @nVlrBruto	, @nVlrMerc		,;
						@nTotDedIcms	, @lImpOrc		, @oDesconto	, @oTotItens	,;
						@oVlrTotal		, @uCliTPL		, @uProdTPL		, @cCodConv		,;
						@cLojConv		, @cNumCartConv	, @nMoedaCor	, @cSimbCor		,;
						@oTemp3			, @oTemp4		, @oTemp5		, @nTaxaMoeda 	,;
						@oTaxaMoeda		, @cMoeda		, @oMoedaCor	, @aTotVen		,;
						@oMensagem		, @aImpsSL1		, @aImpsSL2		, @aImpVarDup	,;
						@aImpsProd		, @aCols		, @aHeader		, @aCProva		,;
						@aDadosJur		, @nVlrFSD		, @nTotalAcrs	, @nVlrDescTot	,;
						@nVlrPercTot	, @nVlrPercAcr	, @nNumParcs	, @nVlrPercOri	,;
						@nQtdeItOri		, oFntGet		, @cCliCGC		, @nVlrDescIT	,;
						@cNumDav        , @cOrcam )	

			FR271AInitIT(	.T.,		@lF7, 		@cCodProd, 	@cProduto,;
							@nTmpQuant,	@nQuant,	@cUnidade,	@nVlrUnit,;	
							@nVlrItem,	@oProduto,	@oQuant,	@oUnidade,;	
							@oVlrUnit,	@oVlrItem,	@oDesconto,	@cCliente,;	
							@cLojaCli)
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exibir Mensagem de Finalizacao do Cupom no Display ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MsgDisplay(8)
		
		EndIf
		
		If Frt060Ret("NCC_USADA") > 0

			nValCredito	:= Abs(Frt060Ret("NCC_USADA") - Frt060Ret("NCC_GERADA"))
			
			aSL1 := {{"L1_CREDITO"	, nValCredito }	}
			FRTGeraSL("SL1", aSL1, .F.)
            
			nValCredito	:= Frt060Ret("NCC_USADA")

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
			
			Frt060BxNCC(cParmDoc, cParmSer, SL1->L1_OPERADO	, SL1->L1_EMISNF	,;
						SL1->L1_CLIENTE, SL1->L1_LOJA, nValCredito, oVlrTotal			,;
						nVlrTotal)
	
        EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Criação de  NCC com os valores dos Descontos concedidos³
		//³     pelo Cenario de vendas ativo/regras de Desconto.  ³
		//³				Somente com Release 11.5 ativo			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	    If lR5 .AND. lCenVenda .AND. FindFunction("LjGetCVar")
			aDescNCC := LjGetCVar()
			If Len(aDescNCC) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Execulta Funcao LJSELINCNCC que Gera NCC e verifica se³
				//³execulta via WebService.                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        		LJSelIncTit( aDescNCC,"SL1")
            EndIf
        EndIf         
		
	ElseIf lCancCup // Cupom Fiscal Cancelado, venda deletada

		aKey := FR271GLock( aKey, @lLocked, @oTimer ) // Libera variável lLocked			
			
		FR271GRefr( @cCliente		, @cLojaCli		, @aItens		, @aTEFPend		,;
					@aBckTEFMult	, @lOcioso		, @lVerTEFPend	, @lAltVend		,;
					@nVlrPercIT		, @nLastTotal	, @nLastItem	, @nTotItens	,;
					@nVlrTotal		, @nValIPI		, @nVlrBruto	, @nVlrMerc		,;
					@nTotDedIcms	, @lImpOrc		, @oDesconto	, @oTotItens	,;
					@oVlrTotal		, @uCliTPL		, @uProdTPL		, @cCodConv		,;
					@cLojConv		, @cNumCartConv	, @nMoedaCor	, @cSimbCor		,;
					@oTemp3			, @oTemp4		, @oTemp5		, @nTaxaMoeda 	,;
					@oTaxaMoeda		, @cMoeda		, @oMoedaCor	, @aTotVen		,;
					@oMensagem		, @aImpsSL1		, @aImpsSL2		, @aImpVarDup	,;
					@aImpsProd		, @aCols		, @aHeader		, @aCProva		,;
					@aDadosJur		, @nVlrFSD		, @nTotalAcrs	, @nVlrDescTot	,;
					@nVlrPercTot	, @nVlrPercAcr	, @nNumParcs	, @nVlrPercOri	,;
					@nQtdeItOri		, oFntGet		, @cCliCGC		, @nVlrDescIT	,;
					@cNumDav        , @cOrcam )	
			
		FR271AInitIT(	.T.,		@lF7, 		@cCodProd, 	@cProduto,;
						@nTmpQuant,	@nQuant,	@cUnidade,	@nVlrUnit,;	
						@nVlrItem,	@oProduto,	@oQuant,	@oUnidade,;	
						@oVlrUnit,	@oVlrItem,	@oDesconto,	@cCliente,;	
						@cLojaCli)
	
	Else
		FR271HRollB04()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura os SetKey's do Fechamento da Venda ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FRTSetKey(aKey)
		Return(.F.)
	EndIf
Else
	If !Empty(cRecCart) .OR. !Empty(cRecCPF) .OR. !Empty(cRecCont)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Puxa o cadastro do cliente do servidor                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRegsSA1 := aClone( WSCrdConsCli( @cRecCart, @cRecCPF, @cRecCont ) )
		
		For nX := 1 to Len( aRegsSA1 )
		
			aCliente := aClone( aRegsSA1[nX] )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Se Registro do SA1 no front nao existir ou conteudo de algum campo for diferente da retaguarda atualiza registro |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CrdSa1Alte( aCliente )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Checa se a chave primaria jah existe no check-out          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosCli 	:= aScan( aCliente, { |x| Alltrim(Upper(x[1])) == "A1_COD" } )
				nPosLoja := aScan( aCliente, { |x| Alltrim(Upper(x[1])) == "A1_LOJA" } )
				If nPosCli <> 0 .AND. nPosLoja <> 0						
					cCliente 	:= aCliente[nPosCli][2]
					cLojaCli	:= aCliente[nPosLoja][2]
					lCliente 	:= .F.						// Não chama a tela padrão para selecionar o cliente
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Faz a gravacao do cadastro do cliente no check-out         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
					lNovoCliente := .T.
					DbSelectArea("SA1")
					DbSetOrder(1)	// Filial + Cod + Loja
					If DbSeek(xFilial("SA1")+cCliente+cLojaCli)
						lNovoCliente := .F.
					Endif
					FR271BGeraSL( "SA1", aCliente, lNovoCliente )	// Grava o cadastro do cliente na estacao
					cCliente := SA1->A1_COD
					cLojaCli := SA1->A1_LOJA
				Endif
			Endif
		Next nX
	Endif
	
	// Atribuicao do valor ao array para a impressao do recebimento nao fiscal na rotina LJGRVREC
	// Esta variavel é declarada como private na rotina FR271IReceb
	aTitImp := aClone(aTitulo)

    lTEFPendRec  := lTemTEFPend
    If LEN(aTEFMult) > 0
       aRecTEFMult  := AClone(aTEFMult)
    EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define cliente com o padrao do parametro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTamSXG  := TamSXG("001")[1]	// Grupo de Cliente
	cCliente := Left(PadR(SuperGetMV("MV_CLIPAD"), nTamSXG),nTamSXG)
	nTamSXG  := TamSXG("002")[1]	// Grupo de Loja
	cLojaCli := Left(PadR(SuperGetMV("MV_LOJAPAD"),nTamSXG),nTamSXG)

	aItens	 := {}
	aTEFPend := {}	
	lOcioso	 := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera o valor e o percentual de desconto do item       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lAltVend   := .F.
	nVlrPercIT := 0
	nVlrDescIT := 0 
	nLastTotal := nVlrTotal
	nLastItem  := nTotItens
	nTotItens  := 0
	nVlrTotal  := 0
	nValIPI    := 0
	nVlrBruto  := 0
	nVlrMerc   := 0
	oDesconto:Refresh()
	oTotItens:Refresh()
	If !lTouch
		oVlrTotal:Refresh()
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Reinicializa as variáveis de Templates                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	uCliTPL := Nil     
	uProdTPL:= Nil
	cCodConv:= "" 		
	cLojConv:= ""
    cNumCartConv := ""
	FR271AInitIT(	.T.			, @lF7		, @cCodProd		, @cProduto	,;
					@nTmpQuant	, @nQuant	, @cUnidade		, @nVlrUnit	,;	
					@nVlrItem	, @oProduto	, @oQuant		, @oUnidade	,;	
					@oVlrUnit	, @oVlrItem	, @oDesconto	, @cCliente	,;	
					@cLojaCli)

    //Quando tem operacao TEF, verifica se foi realizada com sucesso
	If lUsaTef .AND. lCartao 
	   lConfLJRec := (lTefOk .OR. lTefManual)
	Else
	   lConfLJRec := .T.
	EndIf
	lRecebe    := .F.
	lEncerra   := .T.

EndIf

If lUsaDisplay
	DisplayEnv(StatDisplay(), "2E"+ STR0022)
	DisplayEnv(StatDisplay(), "1E"+ " ")
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura os SetKey's do Fechamento da Venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FRTSetKey(aKey) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa a variavel nValor              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValor 		:= 0
nVlrTotal	:= 0
nVlrDescCPg	:= 0
lAbreCup	:= .F.		//Atualiza a variavel para o proximo orçamento     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa variáveis de TEF pendente para novo oraçamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lTefPendCS	:= .F.
aTefBKPCS	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa as variaveis staticas que controlam a analise de credito feita pelo sigacrd³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CrdxInt()
	Fr271ICrdSet(@cContrato	, @aCrdCliente	,  @aContratos	,@aRecCrd)
Endif
If lTouch
	FR271BBGrp( @oOrigBtns )
	FRT273CBtn( oOrigBtns	, "A"			, .T.			, Nil		,;
				Nil			, Nil			, @cCliente		, @cLojaCli	,;
				@cVendLoja	, @lOcioso		, @lRecebe		, @lLocked	,;
				@lCXAberto	, @lDescIT		, @nVlrDescTot	, @aMoeda	,; 
				@aSimbs  ) // Retorno ao Menu Principal
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zera Objeto no fonte Frta0271A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. lAtivaMn
	FRT27AMuNe(0) 
EndIf 

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FR271GLock   ³ Autor ³ Vendas Clientes      ³ Data ³ 17/09/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a base de dados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array com os detalhes das teclas de atalho              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet = Array com os detalhes das teclas de atalho               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR271GLock( aKey, lLocked, oTimer )

If lLocked
	oTimer:Deactivate()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aKey := FRTSetKey()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Aguardando a Thread Processar Atualizacao da Base de Dados. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Conout(STR0034) // "Aguarde. Atualizando a base de dados..."
	lLocked := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os SetKey's do Fechamento da Venda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FRTSetKey(aKey)
	oTimer:Activate()
EndIf

Return (aKey)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FR271GRefr   ³ Autor ³ Vendas Clientes      ³ Data ³ 17/09/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Reinicializa as variáveis Staticas e Privates, preparando assim ³±± 
±±³          ³ para a próxima Venda.                             			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codido da condicao de pagamento                          ³±±
±±³          ³ExpL2 - .T. / .F.                                                ³±±
±±³          ³ExpA3 - Array com as parcelas                                    ³±±
±±³          ³ExpA4 - Controle das Formas de Pagamento Solicitadas             ³±±
±±³          ³ExpA5 - Informacoes do pagamento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet = Valor que servira para o campo L1_FORMPG                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                         ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data   ³Bops  ³Manutencao Efetuada                      	       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³        ³      ³                                                 º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
          
Static Function FR271GRefr( cCliente	, cLojaCli		, aItens		, aTEFPend		,;
							aBckTEFMult	, lOcioso		, lVerTEFPend	, lAltVend		,;
							nVlrPercIT	, nLastTotal	, nLastItem		, nTotItens		,;
							nVlrTotal	, nValIPI		, nVlrBruto		, nVlrMerc		,;
							nTotDedIcms	, lImpOrc		, oDesconto		, oTotItens		,;
							oVlrTotal	, uCliTPL		, uProdTPL		, cCodConv		,;
							cLojConv	, cNumCartConv	, nMoedaCor		, cSimbCor		,;
							oTemp3		, oTemp4		, oTemp5		, nTaxaMoeda 	,;
							oTaxaMoeda	, cMoeda		, oMoedaCor		, aTotVen		,;
							oMensagem	, aImpsSL1		, aImpsSL2		, aImpVarDup	,;
							aImpsProd	, aCols			, aHeader		, aCProva		,;
							aDadosJur	, nVlrFSD		, nTotalAcrs	, nVlrDescTot	,;
							nVlrPercTot	, nVlrPercAcr 	, nNumParcs		, nVlrPercOri	,;
							nQtdeItOri	, oFntGet		, cCliCGC		, nVlrDescIT	,;
							cNumDav     , cOrcam )

Local nTamSXG	:= 0
Local nCount	:= 0 
Local lTouch	:= If( LJGetStation("TIPTELA") == "2", .T., .F. ) // Retorna se Interface eh Touch ou Padrao
Local lR5       := GetRpoRelease("R5")    					        // Indica se o release e 11.5

DEFAULT cCliCGC		:= ""
DEFAULT nVlrDescIT 	:= 0
DEFAULT cNumDav		:= ""
DEFAULT cOrcam  	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa a variavel do registro de midia    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If lR5 .AND. AllTrim(Str(SuperGetMv("MV_LJRGMID",,0))) $ "1|2"
	M->L1_MIDIA  := Space(TamSX3("UH_MIDIA")[1])	// Codigo da Midia
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define cliente com o padrao do parametro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTamSXG  := TamSXG("001")[1]	// Grupo de Cliente
cCliente := Left(PadR(SuperGetMV("MV_CLIPAD"), nTamSXG),nTamSXG)
nTamSXG  := TamSXG("002")[1]	// Grupo de Loja
cLojaCli := Left(PadR(SuperGetMV("MV_LOJAPAD"),nTamSXG),nTamSXG)
cCliCGC	 := ""	

aItens	 := {} 
aTEFPend := {}						
aBckTEFMult := {}
lOcioso	:= .T.
lVerTEFPend  := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera o valor e o percentual de desconto do item       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAltVend   := .F.
nVlrPercIT := 0
nVlrDescIT := 0 
nLastTotal := nVlrTotal
nLastItem  := nTotItens
nTotItens  := 0
nVlrTotal  := 0
nValIPI    := 0
nVlrBruto  := 0
nVlrMerc   := 0
nTotDedIcms  := 0				
lImpOrc    := .F.
If !lTouch
	oDesconto:Refresh()
	oTotItens:Refresh()
EndIf
oVlrTotal:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reinicializa as variáveis de Templates                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
uCliTPL := Nil     
uProdTPL:= Nil		

cCodConv:= "" 		
cLojConv:= ""
cNumCartConv := ""   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reinicializa a variavel LOGTEF na inicializacao da nova venda ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SLG->(FieldPos("LG_LOGTEF")) > 0 .AND. FindFunction("LJVerifSLG")
	If LJVerifSLG() .AND. !Empty(SLG->LG_LOGTEF)
		RecLock("SLG",.F.)
		REPLACE SLG->LG_LOGTEF WITH "" 
		SLG->(MsUnLock())
	Endif
Else
   If lUsaTEF .AND. cTipTEF == TEF_CLISITEF 
	If File(GetClientDir() + "CLISITEF." + StrZero(oTEF:nIDTermina, 3) )
		FErase( GetClientDir() + "CLISITEF." + StrZero(oTEF:nIDTermina, 3) )
	EndIf
   EndIf
Endif

//Restaura as variaveis referentes a moeda para a moeda 1
If cPaisLoc <> "BRA" 
	If nMoedaCor <> 1
		cSimbCor  := AllTrim(SuperGetMV("MV_SIMB1"))
		oTemp3:Refresh()
		oTemp4:Refresh()
		oTemp5:Refresh()

		nTaxaMoeda := 1
		oTaxaMoeda:Refresh()

		nMoedaCor := 1
		cMoeda    := AllTrim(SuperGetMV("MV_MOEDA1"))
		oMoedaCor:Refresh() 
	EndIf               

	//Realiza a gravacao da saida do troco, no arquivo SE5, na base local.
	//Isso foi realizado devido o fato de o usuario querer utilizar a consulta
	//de saldo de caixa no Front. So sera feita a gravacao do SE5 local
	//caso esteja sendo utilizado o troco localizado.                                       
	If SuperGetMV("MV_LJTRLOC",,.F.)
		For nCount := 1 To MoedFin()
			AtuaTroco(&("SL1->L1_TROCO"+Alltrim(Str(nCount))),nCount)
		Next nCount
	EndIf

	//Restaura a exibicao da mensagem padrao...
	AEval(aTotVen, {|x,y| (aTotVen[y][3]:=0,aTotVen[y][4]:=.F.)})
	oMensagem:cCaption := STR0001   //"   Protheus Front Loja"
	oMensagem:cTitle   := STR0001   //"   Protheus Front Loja"
	oMensagem:oFont    := oFntGet
	oMensagem:Refresh()

	aImpsSL1    := {}
	aImpsSL2    := {}
	aImpVarDup  := {}
	aImpsProd   := {}
	aCols       := {}
	aHeader     := {}
	aCProva     := {}
	aDadosJur   := {0,0,0,0,0,0,0,0,0}
	nVlrFSD     := 0
	nTotalAcrs  := 0
	nVlrDescTot	:= 0											
	nVlrPercTot	:= 0											
	nVlrPercAcr	:= 0											
	nNumParcs   := 0                                            
	nVlrPercOri := 0              
	nQtdeItOri  := 0                              
Else    
	//Realiza a gravacao da saida do troco, no arquivo SE5, na base local.
	//Isso foi realizado devido o fato de o usuario querer utilizar a consulta
	//de saldo de caixa no Front. So sera feita a gravacao do SE5 local
	//caso esteja sendo utilizado o troco
	If SL1->(FieldPos("L1_TROCO1")) > 0 .AND. SL1->L1_TROCO1 > 0
		AtuaTroco( SL1->L1_TROCO1 , 1 )
	EndIf
EndIf
                       
// Variaveis de Orcamento
cNumDav	:= ""
cOrcam  := ""

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Fr271tuFORMPG ³ Autor ³ Vendas Clientes      ³ Data ³ 15/10/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o valor do campo L1_FORMPG                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codido da condicao de pagamento                          ³±±
±±³          ³ExpL2 - .T. / .F.                                                ³±±
±±³          ³ExpA3 - Array com as parcelas                                    ³±±
±±³          ³ExpA4 - Controle das Formas de Pagamento Solicitadas             ³±±
±±³          ³ExpA5 - Informacoes do pagamento                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cRet = Valor que servira para o campo L1_FORMPG                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data   ³Bops  ³Manutencao Efetuada                      	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fr271tuFORMPG( cItemCond, lCondNegF5, aParcOrc, aFormCtrl,;
					    aPgtos )
Local cRet := ""	//Retorno da funcao

If cItemCond == "CN" .AND. !lCondNegF5 .AND. Len(aParcOrc) == 0
	If Len(aFormCtrl) > 1 
		cRet := aFormCtrl[2][1]
	Else
		If Len(aFormCtrl) > 0
			cRet := aFormCtrl[1][1]	 	
		Endif
	Endif
Else
	If Len(aPgtos) > 0
		cRet := aPgtos[1][3]
	Endif	
Endif

Return ( cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A271FatRes    ³ Autor ³ Vendas Clientes      ³ Data ³ 30/06/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fator para calculo do valor total da venda                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Array com informacoes de reserva						   ³±±
±±³          ³ExpN2 - Valor total                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRet = Array com fator da venda e fator da reserva              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFRT                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A271FatRes(aReserva, nVlrTotal)
Local nLoop		:=	0 		//Controle de loop
Local nVlrTotRe	:=	0		//Valor total da reserva
Local nFatorRes	:=	0 		//Fator reserva
Local nFatorVen	:=	0		//Fator venda
Local aRet 		:= {}		//Retorno da funcao
Local nTotCF	:= 0		//Total de Itens com emissão de Cupom Fiscal

For nLoop := 1 To Len(aReserva)
	nVlrTotRe += aReserva[nLoop][8]
Next nLoop      

nFatorRes := (nVlrTotRe/nVlrTotal)
nFatorVen := (1-nFatorRes)  
nTotCF		:= nVlrTotal - nVlrTotRe

If nFatorVen == 0
	aRet := {1, nFatorRes,nTotCF}	
Else
	aRet := {nFatorVen, nFatorRes,nTotCF}
Endif


Return (aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FR271GProfStr³ Autor³ Vendas Clientes       ³ Data³04/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gravao o Diretorio do RootPath na variavel cGetCliDir, e o   ³±±
±±³          ³Retorno da Fucao GetPvProfString p/ nao executa-la novamente.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAFRT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FR271GProfStr()
If cGetCliDir == NIL
	cGetCliDir:= GetClientDir()
EndIf 
If cProfStr1 == NIL
   cProfStr1 := GetPvProfString("Recebimento Titulos", "Totalizadores", "01", cGetCliDir +"SIGALOJA.INI")
EndIf   
Return(cProfStr1) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR271GVlVPºAutor  ³ Vendas Cliente     º Data ³  30/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Captura os codigos de vales presentes utilizados como forma º±±
±±º          ³de pagamento no FrontLoja                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FR271GVlVP( nValor, aRet, nValVales )

Local lRet		:= .F.						// Variavel de retorno
Local oDlgVlPre								// Objeto Dialog
Local oGrp									// Objeto group
Local oLbValePre							// Objeto label "Vale Presente"
Local oOk									// Botao Ok
Local oCancelar								// Botao Cancelar
Local nSoma		:= 0						// Somatoria dos vales informados

Static oValePre								// Objeto get para o codigo do 'nte

aHeader	:= {}
aCols	:= {}

oDlgVlPre 			:= MSDIALOG():Create()
oDlgVlPre:cName 	:= "oDlgVlPre"
oDlgVlPre:cCaption 	:= "Vale Presente"
oDlgVlPre:nLeft 	:= 0
oDlgVlPre:nTop 		:= 0
oDlgVlPre:nWidth 	:= 320
oDlgVlPre:nHeight	:= 218
oDlgVlPre:lShowHint := .F.
oDlgVlPre:lCentered := .T.

oGrp 				:= TGROUP():Create(oDlgVlPre)
oGrp:cName 			:= "oGrp"
oGrp:nLeft 			:= 10
oGrp:nTop 			:= 10
oGrp:nWidth 		:= 300
oGrp:nHeight 		:= 146
oGrp:lShowHint 		:= .F.
oGrp:lReadOnly 		:= .F.
oGrp:Align 			:= 0
oGrp:lVisibleControl:= .T.

oLbValePre 					:= TSAY():Create(oDlgVlPre)
oLbValePre:cName 			:= "oLbValePre"
oLbValePre:cCaption 		:= STR0038
oLbValePre:nLeft			:= 18
oLbValePre:nTop 			:= 18
oLbValePre:nWidth 			:= 79
oLbValePre:nHeight 			:= 17
oLbValePre:lShowHint		:= .F.
oLbValePre:lReadOnly		:= .F.
oLbValePre:Align 			:= 0
oLbValePre:lVisibleControl 	:= .T.
oLbValePre:lWordWrap 		:= .F.
oLbValePre:lTransparent 	:= .F.

SX3->( dbSetOrder(2) )
SX3->( dbSeek( "MDD_CODIGO" ) )
SX3->( aAdd( aHeader,{		X3TITULO()		,;	//01 Titulo
							X3_CAMPO		,;	//02 Campo	
							X3_PICTURE		,;	//03 Picture
							X3_TAMANHO		,;	//04 Tamanho
							X3_DECIMAL		,;	//05 Decimal
							"FR271GRVP()"	,;	//06 Valid
							Nil				,;	//07 Usado
							X3_TIPO			,;	//08 Tipo
							""				,;	//09 F3
							X3_CONTEXT		,;	//10 Contexto
							X3_CBOX			,;	//11 CBOX
							""				,;	//12 Relaxao
							".T."			,;	//
							" "				,;	//14 Visual
							" "				,;	//15 VldUser
							X3_PICTVAR		}))	//16 PictVar

SX3->( dbSeek( "MDD_VALOR" ) )
SX3->( aAdd( aHeader,{		X3TITULO()		,;	//01 Titulo
							X3_CAMPO		,;	//02 Campo	
							X3_PICTURE		,;	//03 Picture
							X3_TAMANHO		,;	//04 Tamanho
							X3_DECIMAL		,;	//05 Decimal
							" "				,;	//06 Valid
							Nil				,;	//07 Usado
							X3_TIPO			,;	//08 Tipo
							""				,;	//09 F3
							X3_CONTEXT		,;	//10 Contexto
							X3_CBOX			,;	//11 CBOX
							"0"				,;	//12 Relaxao
							".T."			,;	//
							"V"				,;	//14 Visual
							" "				,;	//15 VldUser
							X3_PICTVAR		}))//16 PictVar

aCols := {}
aAdd( aCols, { Space(TamSX3("MDD_CODIGO")[1]), 0, .F. } )

oValePre := MsNewGetDados():New(	38/2, 18/2, 150/2, 300/2, ;
									GD_INSERT + GD_DELETE + GD_UPDATE,;
									"AllwaysTrue"	,;
									"AllwaysTrue"	,;
									Nil				,;
									Nil				,;
									NIL				,;
									99				,;
									NIL				,;
									NIL				,;
									NIL				,;
									oDlgVlPre		,;
									aHeader			,;
									aCols 			)

oOk 		  		:= SBUTTON():Create(oDlgVlPre)
oOk:cName 	  		:= "oOk"
oOk:cCaption 		:= "Ok"
oOk:nLeft 	   		:= 195
oOk:nTop 	   		:= 162
oOk:nWidth 	   		:= 52
oOk:nHeight    		:= 22
oOk:lShowHint  		:= .F.
oOk:lReadOnly  		:= .F.
oOk:Align 			:= 0
oOk:lVisibleControl := .T.
oOk:nType 			:= 1
oOk:bAction 		:= {|| If( FR271GVldOkVP( oValePre:aCols, nValor, @nValVales ), ( lRet := .T., aCols := aClone( oValePre:aCols ), oDlgVlPre:End() ), nil ) }

oCancelar 		   			:= SBUTTON():Create(oDlgVlPre)
oCancelar:cName    			:= "oCancelar"
oCancelar:cCaption 			:= "Cancelar"
oCancelar:nLeft    			:= 256
oCancelar:nTop 	   			:= 162
oCancelar:nWidth   			:= 52
oCancelar:nHeight  			:= 22
oCancelar:lShowHint 		:= .F.
oCancelar:lReadOnly 		:= .F.
oCancelar:Align 			:= 0
oCancelar:lVisibleControl 	:= .T.
oCancelar:nType 			:= 2
oCancelar:bAction 			:= {|| oDlgVlPre:End() }

oDlgVlPre:Activate()

If lRet
	aRet := {}
	aEval( aCols, {|x| If( !x[Len(x)], aAdd( aRet, { x[1], x[2] } ), nil ) } )
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR271GVldOºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o valor dos vales informados                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FRTA271G                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR271GVldOkVP( aCols, nValor, nValVales )
Local lRet	:= .T.
Local nSoma := 0

aEval( aCols, {|x| nSoma += If( !x[Len(x)], x[2], 0 ) } )

If nSoma > nValor
	lRet := .F.
	Aviso(STR0002, 	STR0041+Alltrim(Transform(nSoma, "@E 999,999.99"))+STR0042+;      //"O valor dos vales presentes informados (" //") é diferente "
					STR0043+Alltrim(Transform(nValor, "@E 999,999.99"))+")."+Chr(13)+;//"do valor informado na forma de pagamento ("
					STR0044, {"Ok"} )                                                 //"Corrija as informações antes de prosseguir."
Else
  nValVales := nSoma 					 
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR271GRVP ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o codigo do vale presente digitado                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FR271GRVP()
Local oSvc					// WebService
Local lRet		 := .T.		// Variavel de retorno
Local cMsg		 := ""		// Mensagem de erro
Local nFor		 := 0		// Variavel de laco
Local nPosValor  := aScan(aHeader, {|x| AllTrim(x[02]) == "MDD_VALOR"})
Local nValorVale := 0

// Verifica duplicidade de codigos
For nFor := 1 to Len( aCols )
	If nFor <> n .AND. aCols[nFor][1] == &(ReadVar())
		cMsg := STR0045 //"Vale presente já informado."
		lRet := .F.
	EndIf
Next nFor

If lRet
	oSvc      					:= WSFRTValePre():New()
	oSvc:_URL 					:= "http://"+LJGetStation("WSSRV")+"/FRTValePre.apw"
	oSvc:oWSVALEPRE				:= FRTVALEPRE_WSVALEPRE():New()
	oSvc:oWSVALEPRE:cCODIGO		:= &(ReadVar())
	oSvc:oWSVALEPRE:cPRODUTO	:= ""
	oSvc:oWSVALEPRE:nVALOR		:= 0
	oSvc:oWSVALEPRE:nOPERACAO	:= 2
		
	lRet := oSvc:VldVale()
	
	If !lRet 
		cMsg := STR0046+;    						//"A consulta do vale-presente não pode ser realizada. "
				STR0047+Chr(13)+Chr(13)+GetWSCError()//"Não será possível prosseguir com a venda deste item."
	Else
		cMsg := oSvc:cVLDVALERESULT
	EndIf	                       

	If Empty( cMsg ) 
		oSvc      					:= WSFRTValePre():New()
		oSvc:_URL 					:= "http://"+LJGetStation("WSSRV")+"/FRTValePre.apw"
		oSvc:oWSVALEPRE				:= FRTVALEPRE_WSVALEPRE():New()
		oSvc:oWSVALEPRE:cCODIGO		:= &(ReadVar())
		oSvc:oWSVALEPRE:cPRODUTO	:= ""
		oSvc:oWSVALEPRE:nVALOR		:= 0
		oSvc:oWSVALEPRE:nOPERACAO	:= 2
		lRet := oSvc:ValorVale()
                
		If !lRet 
			cMsg := STR0048+; 							  //"A consulta do vale-presente não pode ser realizada. "
					STR0049+Chr(13)+Chr(13)+GetWSCError() //"Não será possível prosseguir com a venda deste item."
		Else        
			nValorVale := oSvc:nVALORVALERESULT

			aCols[n][nPosValor] := nValorVale		
			If nModulo == 23
				oValePre:Refresh()
			EndIf
		Endif	
	EndIf
	
EndIf

If !Empty( cMsg )
	Aviso( STR0002, cMsg, {"Ok"} )
EndIf

Return Empty( cMsg )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR271AdmFinºAutor  ³ Vendas Clientes    º Data ³  07/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de tratamento do retorno do TEF quando parametro     º±±
±±º          ³ de inibir a tela de escolha das Adms. financeiras estiver   º±±
±±º          ³ configurado como TRUE                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR271AdmFin(aPgtos,aParcelas,aTpAdms,oTEF,nMoedaCor)
Local nRefAdms      := 0  //Controle da posicao da administradora no LOOP
Local nPosAdmSitef  := 0  //Controle da posicao da administradora no LOOP porem com o codigo da adm. do SITEF
Local nPosVetPagto  := 0  //Controle de backup do vetor original aPagtos
Local nRefSiTef     := 0  //Controle do De/Para do Sitef
Local aPgtosBkp     := {}  //Array de backup do aPagtos antes de recria-lo
Local aParcBkp      := {}  //Backup das parcelas de cada forma de pagamento
Local nMaxIDPagto   := 0   //Limitador dos IDs
Local nParcCCCD     := 0   //Controle do Looping
Local oDlgAdms      := Nil  //Objeto com a tela de escolha das Administradoras
Local oListAdms     := Nil  //Listbox com as administradoras cadastradas
Local aListAdms     := {}  //Vetor do listbos das administradoras cadastradas
Local aCoordAdms    := MsAdvSize(.T.)  //Vetor com as coordenadas da tela
Local nLoopAdm      := 0  //Variavel de controle no AEval()
Local lSelAdm       := SuperGetMv("MV_LJADMFI",,.F.) //Parametro que indica se o recurso de inibir a tela de adm. esta concluido

//Retira do vetor de pagamentos, as informacoes do cartao, para prevalecer o que veio de retorno do CliSitef
aPgtosBkp := {}
For nRefAdms := 1 To Len(aPgtos)
	If !(aPgtos[nRefAdms,3] $ _FORMATEF)
		AAdd(aPgtosBkp,aPgtos[nRefAdms])
	EndIf
Next nRefAdms

aPgtos      := AClone(aPgtosBkp)
aParcBkp    := {}
nMaxIDPagto := 0
For nRefAdms := 1 To Len(aParcelas)
	If !(aParcelas[nRefAdms,3] $ _FORMATEF)
		AAdd(aParcBkp,aParcelas[nRefAdms])
		
		If Val(aParcelas[nRefAdms,12]) > nMaxIDPagto
			nMaxIDPagto := Val(aParcelas[nRefAdms,12])
		EndIf
	EndIf
Next nRefAdms 
aParcelas := AClone(aParcBkp)

For nRefAdms := 1 To Len(oTEF:aRetCartao) 
	//aParcelas
	nPosAdmSitef := AScan(aTpAdms,{|x| AllTrim(Upper(x[7])) == AllTrim(Upper(oTEF:aRetCartao[nRefAdms]:cTipCart)) .And. ;
										oTEF:aRetCartao[nRefAdms]:nParcelas >= x[3] .And. oTEF:aRetCartao[nRefAdms]:nParcelas <= x[4] .And. ;
										Upper(AllTrim(oTEF:aRetCartao[nRefAdms]:cForma)) == Upper(AllTrim(x[1])) })
										
	//Monta Vetor com as Administradoras
  	nLoopAdm := 0  
  	aListAdms := {}
	AEval(aTpAdms,{|x|nLoopAdm++, AAdd(aListAdms,{.F.,aTpAdms[nLoopAdm,1],aTpAdms[nLoopAdm,2]}) })

	//Se nao foi identificada a Administradora, obriga que usuario selecione uma das administradoras validas
	While nPosAdmSitef <= 0
		oDlgAdms := TDialog():New(000,000,aCoordAdms[6]/2,aCoordAdms[5]/2,OemToAnsi(STR0061),,,,,,,,oMainWnd,.T.) //"Seleção da Administrador de Cartão de Crédito/Débito"
			TSay():New(005,003,{|| STR0062 + AllTrim(Upper(oTEF:aRetCartao[nRefAdms]:cDescAdm))},oDlgAdms,,,.F.,.F.,.F.,.T.,CLR_HBLUE,CLR_WHITE,oDlgAdms:nClientWidth/2-7,008) //"Identifique qual administradora do sistema é a administradora identificada a seguir: "
			TGroup():New(015,003,oDlgAdms:nClientHeight/2-30,oDlgAdms:nClientWidth/2-7,STR0063,oDlgAdms,,,.T.,.F. ) //"Lista das Administradoras Cadastradas"
				oListAdms := TWBrowse():New(025,005,oDlgAdms:nClientWidth/2-15,oDlgAdms:nClientHeight/2-58,,{" ",STR0064,STR0065,},,oDlgAdms,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Tipo"#"Administradora"
					oListAdms:SetArray(aListAdms)
					oListAdms:bLDblClick := {||	FR271LblClick(@oListAdms,@aListAdms,@nPosAdmSitef) }
			
					oListAdms:bLine := {||{ IIf(aListAdms[oListAdms:nAt][1],LoadBitmap( GetResources(), "CHECKED" ),LoadBitmap( GetResources(), "UNCHECKED" )),;
											aListAdms[oListAdms:nAt][2],;
											aListAdms[oListAdms:nAt][3] }}
			TButton():New(oDlgAdms:nClientHeight/2-27,003,OemToAnsi("&Ok"),oDlgAdms,{|| oDlgAdms:End() },040,010,,,,.T.,,,,{|| })   
		oDlgAdms:Activate(,,,.T.)
	EndDo
	
	If nPosAdmSitef > 0 
		nMaxIDPagto++
		For nParcCCCD := 1 To Len(oTEF:aRetCartao[nRefAdms]:aDatas)
			//Recria o vetor aPagtos com os dados dos cartoes
			Aadd(aPgtos,{	oTEF:aRetCartao[nRefAdms]:aDatas[nParcCCCD],; 		//Data Vencimento
							oTEF:aRetCartao[nRefAdms]:aValores[nParcCCCD],;	//Valor da Parcela
							aTpAdms[nPosAdmSitef,1],;								//Tipo: Cartao de Credito ou Debito
							aTpAdms[nPosAdmSitef,2],;								//Codigo e Descricao da Admistradora
							"","","","","",.F.,1,AllTrim(Str(nMaxIDPagto)),0 })
			
			//Recria o vetor aParcelas com os dados dos cartoes
			Aadd(aParcelas,{	oTEF:aRetCartao[nRefAdms]:aDatas[nParcCCCD],; 		//Data de Pagamento/Credito
								oTEF:aRetCartao[nRefAdms]:aValores[nParcCCCD],;	//Valor do Pagamento
								aTpAdms[nPosAdmSitef,1],;								//Tipo: Cartao de Credito ou Debito
								aTpAdms[nPosAdmSitef,2],;								//Codigo da Administradora
								"",;													//Numero do Cartao
								"",;													//Agencia do Cheque (NAO UTILIZADO EM TEF)
								"",;													//Conta do Cheque (NAO UTILIZADO EM TEF)
								"",;													//RG do Cheque (NAO UTILIZADO EM TEF)
								"",;													//Telefone do Cheque (NAO UTILIZADO EM TEF)
								.F.,;													//Campo LOGICO
								nMoedaCor,;												//Moeda Corrente			
								AllTrim(Str(nMaxIDPagto)),; 							//Digitos do Cartao
								"" })													//NAO UTILIZADO
		Next nParcCCCD
	EndIf
Next nRefAdms

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR271LblClickºAutor  ³ Vendas Clientes    º Data ³  07/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao com a expressao do CODEBLOCK do Duplo-Clique do listboxº±±
±±º          ³ da tela de selecao das administradoras financeiras            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FR271LblClick(oListAdms,aListAdms,nPosAdmSitef)
Local nI := 0

aListAdms[oListAdms:nAt,1] := !aListAdms[oListAdms:nAt,1]

For nI := 1 To Len(aListAdms)
	If nI <> oListAdms:nAt
		aListAdms[nI,1] := .F.
	EndIf
Next nI

nPosAdmSitef := oListAdms:nAt                  
oListAdms:Refresh()

Return(Nil)


   
