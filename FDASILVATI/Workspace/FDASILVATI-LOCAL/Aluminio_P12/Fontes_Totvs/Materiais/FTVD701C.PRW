#INCLUDE "PROTHEUS.CH"                                        
#INCLUDE "TBICONN.CH"
#INCLUDE "LOJXFUNC.CH"                                                                               
#INCLUDE "CRDDEF.CH"                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Defines utilizados para trata a matriz de parcelas    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE __DATA		1        //Data de vencimento da parcela
#DEFINE __VALOR		2        //Valor da parcela
#DEFINE __FORMA		3        //Forma de recebimento
#DEFINE __ADMINIS	4        //Codigo ou nome da Administradora
#DEFINE __NUMCART	5        //Numero do cartao ou cheque
#DEFINE __AGENCIA	6        //Agencia do cheque
#DEFINE __CONTA		7        //Numero da conta do cheque 
#DEFINE __RG		8        //RG do portador do cheque 
#DEFINE __TELEFON	9        //Telefone do portador do cheque
#DEFINE __TERCEIR	10       //Indica se o cheque eh de terceiros
#DEFINE __MOEDA  	11       //Moeda da parcela 
#DEFINE __PARCTEF  12       //Tipo de parcelamento quando venda TEF(Client SiTEF DLL)
#DEFINE __ACRSFIN 	13		 //Valor separado do acrescimo para cada parcela de financiamento
#DEFINE __EMITENT 	14		 //Emitente quando o cheque for de terceiros
#DEFINE __FORMAID 	15		 //ID do Cartao de Credito ou Debito
#DEFINE __NSUTEF	16		 //NSU da trasacao TEF
#DEFINE __DOCTEF  	17		 //Num. Documento TEF
#DEFINE __FORMATEF	"CC;CD" //Formas de pagamento que utilizam operação TEF para validação
#DEFINE TEF_CLISITEF  "6"  //Utiliza a DLL CLISITEF
#DEFINE CTRL Chr(10)+Chr(13)              	//Pula linha

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este Log e um recurso a ser habilitado pelo departamento de desenvolvimento para averigua-³
//³cao de possiveis problemas de transacoes TEF.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE LOG_TEF FTVDLogTef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Defines utilizados para tratar o Array de Totais      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE __VALMERC 1
#DEFINE __DESCONT 2
#DEFINE __VALACRS 3

STATIC cClientDir           					// Pasta de instalacao do Remote
STATIC lRemoteType := GetRemoteType() <> -1		// Verifica a origem (Front ou Venda Assistida)
STATIC lArqLog				                    // Verifica se o arquivo de log ja' foi criado
STATIC lLogHabilitado							// Verifica se o log esta' habilitado
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada no SELF-LIQUIDATE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC aPremio		:= {}  				   	// Array com os premios resgatados pelo cliente				
STATIC oIntVenda  := Nil                        // Responsavel por integrar venda

/*/ 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ LjGrava  ³ Autor ³ Vendas Clientes       ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava as informa‡•es no SD2, SF2, SE1, SE5, SEF, SB2, SA1  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³ Chamar a funcao com o SL1 posicionado no orcamento correto ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA010, LOJA220, FRT                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDGrvTudo( _lScreen   ,lFinanceiro  ,nNccUsada   ,aNccItens   ,;
                    nNccGerada ,aImpCheque   ,nMoedaCor   ,aRecSE1     ,;
                    aVlrAcres  ,aSL1	     ,aSL2		  ,cDoc		   ,;
                    lVendaCup  ,nNumItens	 ,nFrete	  ,nSeguro	   ,;
                    nDespesa   ,cLQFrete	 ,aAcrFin	  ,lPedFin		,;
					lExistNF   ,cDescErro    ,cEspecie, nOpc	)

Local nCheck    	:= Val(Left(SL1->L1_IMPRIME,1))			// 1-Cupom Fiscal, 2-Nota Fiscal, 3-Recibo, 4-Nao Imprime
Local cNumNota  	:= "" 									// Numero da Nota a ser gerada (ja vem preenchido se for de ECF)
Local nMaxItens 	:= 999									// Cupom Fiscal = 999, caso contrario pego o numero maximo abaixo com GetMV
Local aReceb		:= {}									// Parcelas (SL4)
Local i														// Utilizado para contadores diversos
Local nI													// Utilizado para contadores diversos
Local aImpsSF2 		:= {}            						// Array com o valor da base e dos impostos do SF2 - Localizações
Local cLojaNF		:= AllTrim(SuperGetMV("MV_LOJANF"))		// Serie da Nota Fiscal
Local lError		:= .F.									// Variavel para identificar se houve erro durante o orcamento
Local nTotLiq		:= 0									// Total Liquido - Localizacoes  
Local nTotImp		:= 0									// Total dos Impostos Discriminados - Localizacoes 
Local nItVenda  	:= 0									// Quantidade de Itens da Nota
Local nQtdeNotas	:= 0									// Quantidade de Notas que serao geradas
Local aNotas    	:= {}									// Array que irá armazenar a numeração das notas
Local lSaida    	:= .T.									// Verifica se o usuario aceita a alteracao da numeracao
Local cAliasNF  	:= ""									// Alias da NF (SF2)
Local cNumAnt   	:= ""									// Numero anterior da Nota
Local nTotDesc  	:= 0									// Totalizador dos Descontos
Local lExiste   	:= .T.									// Retorno da funcao aNumNaoExiste()
Local nAltera   	:= SuperGetMV("MV_ALTNUM",,1)			// Se permite ou nao a alteracao da NF
Local nY			:= 0									// Variavel utilizada no While
Local nBaseDup   	:= 0									// Valor da base das Duplicadas para o financeiro
Local nScanPis   	:= 0									// Retorna posicao do campo
Local lTemSL4Parc	:= .T.									// Verifica se o campo L4_PARCTEF existe na base
Local cMV_FORMCRD	:= SuperGetMV("MV_FORMCRD",,"CH/FI")	// Formas de pagamento que devem ter analise de credito
Local cParcTEF   	:= ""									// Conteudo do campo L4_PARCTEF - tipo de parcelamento(Client SiTEF DLL)
Local nTamSerie     := TamSX3("L1_SERIE")[1]				// Tamanho do campo L1_SERIE
Local nTamDoc       := TamSX3("L1_DOC")[1]					// Tamanho do campo L1_DOC
Local nTamAE_COD  	:= TamSx3("AE_COD")[1] 					// Tamanho do campo AE_COD
Local nTamF2_DOC  	:= TamSx3("F2_DOC")[1] 					// Tamanho do campo F2_DOC
Local cMV_TPNRNFS	:= FTVDTpNrNFS()							// Retorno do parametro MV_TPNRNFS, utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
Local nX			:= 1									// Variavel auxiliar em For...Next
Local cMvAliqIss	:= SuperGetMV( "MV_ALIQISS" )			// Variavel com a aliquota DEFAULT do ISS
Local nBasePS2      := 0									// Valor da Base PIS 2 (Apuracao)
Local nValPS2		:= 0									// Valor do PIS 2 (Apuracao)
Local nBaseCF2		:= 0									// Valor da Base Cofins 2 (Apuracao)
Local nValCF2		:= 0									// Valor do Cofins 2 (Apuracao)
Local cNumOrc       := SL1->L1_NUM							// Numero do orcamento para gravacao do LOG
Local lRetFin		:= .T.									// Retorno da funcao GrvFin
Local bOldError												// Variavel para tratamento de erro
Local nDecDesc		:= TamSX3("D2_DESC")[2]					// Numero de Decimais do Campo D2_DESC
Local lScreen		:= If(_lScreen == NIL, .T.,_lScreen)	// Verifica se exibe as mensagens na tela ou com conout
Local lRetTran		:= .F.									// Retorno da funcao de gravacao
Local nPosImprim	:= 0									// Verificao do SL1
Local bMTrans		:= ""									// Macro de execucao da transacao de venda
Local nQtdNotas		:= 0									// Variavel que recebe quantidades de NF
Local lRetIncSx5    := .F.									// Variavel que verifica se o X5_Descri foi gravado para não ser incrementado novamente.
Local nRet 			:= 0									//Retorno de verificao em ECF 
Local lImpTicFat    := .F.                                  //indica se a msm impressora imprime ticket e fatura. 
Local lFisLivro 	:= (SuperGetMV("MV_LJLVFIS",,1) == 2)	// Utiliza novo conceito para geracao do SF3

Local nSaveSx8 		:= GetSx8Len()							// Numeracao do SX8
Local lGerInt       := SuperGetMv("MV_LJGRINT",.F.,.F.)		//Verifica se a integracao esta habilitada
Local cPadrao		:= "701"                                // Codigo Padrao
Local lPadrao  		:= VerPadrao(cPadrao)					// verifica padrao
Local nHdlPrv  		:= 0									// Contabilizacao
Local nTotal   		:= 0									// Contabilizacao
Local cArquivo 		:= ""									// Contabilizacao
Local lAglutina 	:= .T.									// Contabilizacao 
Local cDocTEF       := ""
Local cNSUTEF       := ""
Local lMVLJPRDSV   	:= SuperGetMv("MV_LJPRDSV",.F.,.F.) 	// Verifica se esta ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas
Local cMVLOJARPS	:= PadR(SuperGetMv("MV_LOJARPS",,"RPS"), nTamSerie ) // Serie da Nota Fiscal de Servico (RPS) usado apenas qdo. parametro MV_LJPRDSV estiver ativo
Local lOnlyServ 	:= .F. 									// Indica se a venda tem somente itens de "servico"
Local nItensProd	:= 0									// Conta somente itens de "Produto"
Local nItensServ	:= 0									// Conta somente itens de "Servico"
Local lVAssConc	    := FTVDVassConc()						// Indica se o cliente utiliza a Vda Assistida Concomitante
Local cFilSx5Aux	:= xFilial("SX5")
Private nDecimais 	:= 2									// Verifica a qtde de casas decimais da moeda do orcamento
Private cEspecie  	:= ""									// Cupom fiscal ou NF
Private cSerie    	:= Space(nTamSerie)						// Serie

DEFAULT aImpCheque  := {}									// Controla se os cheques da venda foram impressos
DEFAULT nMoedaCor	:= 1              						// Moeda da venda - Localizações
DEFAULT aRecSE1     := {}  									// Array com os recnos dos registros do SE1
DEFAULT aVlrAcres	:= {}									// Valor de acrescimo financeiro
DEFAULT aSL1		:= {}									// Informacoes do SL1
DEFAULT aSL2		:= {}									// Informacoes do SL2
DEFAULT cDoc		:= ""									// Documento
DEFAULT lVendaCup	:= .T.									// Se a venda eh proveniente de Cupom ou Nota Fiscal
DEFAULT nNumItens	:= nMaxItens							// Define o valor DEFAULT para o numero de itens
DEFAULT nFrete	 	:= 0									// Define o valor DEFAULT do Frete
DEFAULT nSeguro 	:= 0									// Define o valor DEFAULT do seguro
DEFAULT nDespesa	:= 0									// Define o valor DEFAULT do despesa
DEFAULT cLQFrete	:= ""									// Recebe conteudo do campo LQ_TPFRET 1- CIF 2- FOB
DEFAULT lPedFin		:= .F.                                  // Define se trata de um Pedido
DEFAULT aAcrFin		:= {}									
DEFAULT lExistNF	:= .F.									//Indica a existencia de nota fiscal duplicada
DEFAULT cDescErro 	:= ""									//Texto do erro, caso haja
DEFAULT nOpc 		:= 0									

//Somente considera ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas, se a venda nao for com "Reserva" e nao for concomitante
lMVLJPRDSV := lMVLJPRDSV .And. Empty(SL1->L1_ORCRES) .And. Empty(SL1->L1_DOCPED) .And. !lVAssConc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instacia Integracao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGerInt
	oIntVenda := LJCAdapXMLEnvVenda():New()
EndIf

If SLG->(FieldPos("LG_IMPCUFA")) > 0  
	lImpTicFat := FTVDGetStation("LG_IMPCUFA")
EndIf

If Empty(cDoc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz o tratamento dos campos L1_DOC / L1_DOCPED e L1_SERIE / L1_SERPED   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cNumNota := If(Empty(SL1->L1_DOC),SL1->L1_DOCPED,SL1->L1_DOC)
Else
	cNumNota := cDoc
EndIf


cNumNota     := PadR( cNumNota , nTamF2_DOC )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Redefine a variavel nCheck, pois o L1_IMPRIME ³
//³somente eh gravado corretamente se todo o     ³
//³processo estiver correto                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSL1) > 0
	nPosImprim := aScan(aSL1, {|x| AllTrim(Upper(x[1])) == "L1_IMPRIME" })
	If nPosImprim > 0
		If !Empty(aSL1[nPosImprim][2])
			nCheck := Val(Left(aSL1[nPosImprim][2],1))
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario montar um parametro o qual seja executada  ³
//³uma condicional.                                                  ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//³Solicitado por: Projeto Kodak                                     ³
//³Incluido a funcao PadR, para que, a variavel fique com o mesmo    ³
//³tamanho do campo L1_SERIE evitando problemas com DbSeek.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLojaNF	:= PadR(If(SubStr(cLojaNF,1,1)=="&",&(SubStr(cLojaNF,2,Len(cLojaNF))),cLojaNF), nTamSerie)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se eh cupom fiscal e se a serie serah lida do cadastro de estacao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCheck == 1
	lImpCupFis := .T.
	If lScreen
		cSerie  := FTVDGetStation("LG_SERIE")
	Else 
		If lMVLJPRDSV .And. !Empty(SL1->L1_SERRPS) .And. SL1->L1_SERRPS == SL1->L1_SERIE
			cSerie 	:= SL1->L1_SERRPS
		Else
			cSerie  := If(Empty(SL1->L1_SERIE),SL1->L1_SERPED,SL1->L1_SERIE)
		EndIf
	EndIf   
Else                 
	lImpCupFis := .F.
	
	If LjNfPafEcf(SM0->M0_CGC) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ o SL1->L1_ESPECIE so retorna "NFM" caso vir do front de notas digitadas manualmente                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim(SL1->L1_ESPECIE) <> "NFM" 
			cSerie	:= cLojaNF
		Else 
			cSerie	:= SL1->L1_SERIE	
		EndIf
	ElseIf lMVLJPRDSV .And. !Empty(SL1->L1_SERRPS) .And. SL1->L1_SERRPS == SL1->L1_SERIE
		cSerie 	:= SL1->L1_SERRPS
	Else
		cSerie	:= cLojaNF
	EndIf		
EndIf

If Empty(cSerie) .AND. !lScreen
	FTVDMsgGrvTudo( lScreen, cNumOrc, STR0001)// "Processo Batch nao pode ser utilizado qdo parametro MV_LOJANF e L1_SERIE estao em branco..."
	Return (.F.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³So da para saber se e para gerar ou nao com passagem de parametros...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFinanceiro == NIL
	lFinanceiro := .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para utilizacao de NCC's³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNccUsada == NIL
	nNccUsada := 0
EndIf
If aNccItens == NIL
	aNccItens := {}
EndIf
If nNccGerada == NIL
	nNccGerada := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o cliente foi gravado corretamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->( DbSetOrder( 1 ) )
If ! SA1->( DbSeek( xFilial( "SA1" ) + SL1->L1_ClIENTE + SL1->L1_LOJA ) )
	FTVDMsgGrvTudo(lScreen, cNumOrc, STR0071 + SL1->L1_NUM + Chr(10) + STR0002 + SL1->L1_CLIENTE + "/" + SL1->L1_LOJA )  //"Orcamento:" "Cliente não encontrado: "
	FTVDGravaErr()
	Return (.F.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica Se o Cupom Ja Foi Processado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cNumNota)
	SF2->( DbSetOrder( 1 ) )
	If SF2->( DbSeek( xFilial( "SF2" ) + cNumNota + cSerie ) )
		FTVDMsgGrvTudo(lScreen, cNumOrc, STR0071 + SL1->L1_NUM + Chr(10) + STR0073 + SL1->L1_DOC + SL1->L1_SERIE )  //"Orcamento:" ### "DOC e SERIE ja existente no SF2: "
		FTVDGravaErr()      
		lExistNF  := .T.
		Return(.F.)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os itens foram gravados corretamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SL2->( DbSetOrder( 1 ) )
If ! SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
	FTVDMsgGrvTudo(lScreen, cNumOrc, STR0003 + SL1->L1_NUM )  //"Itens não encontrados no orçamento: "
	FTVDGravaErr()
	Return (.F.)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza Todas as Consistencias do SL2.            ³
	//³ Caso Haja Algo de Errado, Grava L1_SITUA := "ER". ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lError := .F.
	While !SL2->( Eof() ) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Procura TES do item (para calculo de impostos)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! SF4->(DbSeek(xFilial("SF4") + SL2->L2_TES))
			FTVDMsgGrvTudo(lScreen, cNumOrc, STR0071+SL1->L1_NUM+STR0074+SL2->L2_ITEM+Chr(10)+STR0007+SL2->L2_TES)  //"Orcamento:" ### " Item:" ### "Tipo de Entrada/Saída não encontrado: "
			lError := .T.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no B1 Correspondente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! SB1->(DbSeek( xFilial("SB1") + SL2->L2_PRODUTO ))
			FTVDMsgGrvTudo(lScreen, cNumOrc, STR0071+SL1->L1_NUM+STR0074+SL2->L2_ITEM+Chr(10)+STR0008+SL2->L2_PRODUTO)  //"Orcamento:" ### " Item:" ### "Código de produto não encontrado: "
			lError := .T.
		EndIf
		
		If lMVLJPRDSV .And. SL2->L2_VALISS > 0 //Item de "servico"
			nItensServ++
		Else //Item de "produto"
			nItensProd++
			nItVenda++ 
		EndIf
		
		SL2->(DbSkip())
	End
	If lError        
		FTVDGravaErr()
		Return(.F.)
	EndIf
	
	If lMVLJPRDSV
		lOnlyServ := nItensProd == 0 .And. nItensServ > 0
		
		//Se tiver apenas itens de servico na venda, considera a serie do RPS (parametro MV_LOJARPS)
		If lScreen .And. lOnlyServ
			cSerie := cMVLOJARPS
		EndIf
		If nItVenda == 0
			nItVenda := nItensServ
		EndIf
	EndIf     
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a variavel nNccGerada > 0 significa que as parcelas do SL4 foram excluidas ³
//³pelo fato de estarem com valor igual a zero. Se a soma das NCCs utilizadas for³
//³igual ao valor da venda, tambem nao gera parcelas no SL4 porque se equivalem  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNccGerada == 0 .AND. nNccUsada < SL1->L1_VLRTOT
	SL4->(DbSetOrder(1))
	If !SL4->(DbSeek(xFilial("SL4") + SL1->L1_NUM))
		FTVDMsgGrvTudo(lScreen, cNumOrc, STR0004+SL1->L1_NUM) //"Parcelas não encontradas no orçamento: "
		FTVDGravaErr()
		Return (.F.)
	EndIf
EndIf
If nModulo == 12 .Or. nModulo == 05
	FTVDGrvLiq()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o SAE no indice correto - Sera utilizado em condicoes FI, CC, CO, VA, CD³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SAE->( DbSetOrder( 1 ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo de Parcelamento ("0" - Estabelecimento / "1" - Administradora) + Quantidade de Parcelas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SL1->(FieldPos("L1_PARCTEF")) > 0
   cParcTEF  := SL1->L1_PARCTEF	
Else
   cParcTEF  := ""       
EndIf
lTemSL4Parc  := SL4->( FieldPos( "L4_PARCTEF" ) ) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria vetor que sera utilizado para gravacao das parcelas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! SL4->(Eof()) .AND. xFilial("SL4") == SL4->L4_FILIAL .AND. SL1->L1_NUM == SL4->L4_NUM .AND. Empty(SL4->L4_ORIGEM)

    If lTemSL4Parc .AND. !Empty(SL4->L4_PARCTEF)
       cParcTEF  := SL4->L4_PARCTEF	
    EndIf

	If lScreen
	    If lUsaTEF .AND. cTiptef == TEF_CLISITEF                            
	        If AllTrim(SL4->L4_FORMA) $ __FORMATEF
	             nPosForma := Ascan(oTEF:aRetCartao, {|x| AllTrim(x:cForma)+AllTrim(x:cIDCart) == AllTrim(SL4->L4_FORMA)+AllTrim(SL4->L4_FORMAID) } )

                 If nPosForma > 0
	             	cDocTEF  := oTef:aRetCartao[nPosForma]:cNsuAutor   
                    cNSUTEF  := oTef:aRetCartao[nPosForma]:cNsuSitef    
                 EndIf                     
            EndIf                     
		EndIf
	Else
		cDocTEF  := SL4->L4_DOCTEF   
        cNSUTEF  := SL4->L4_NSUTEF    
	EndIf
	
    Aadd(aReceb,{SL4->L4_DATA		,;	//Data de vencimento
		         SL4->L4_VALOR		,;	//Valor da parcela
		         SL4->L4_FORMA		,;	//Forma de recebimento
		         SL4->L4_ADMINIS	,;	//Codigo e nome da Administradora
		         SL4->L4_NUMCART	,;	//Numero do cartao/cheque
		         SL4->L4_AGENCIA	,;	//Agencia do cheque
		         SL4->L4_CONTA		,; 	//Numero da conta do cheque
		         SL4->L4_RG			,;	//RG do portador do cheque
		         SL4->L4_TELEFON	,; 	//Telefone do portador do cheque
		         SL4->L4_TERCEIR	,; 	//Indica se o cheque e de terceiros
		         If(cPaisLoc == "BRA",1,SL4->L4_MOEDA),; //Moeda da parcela
		         cParcTEF,;          	//Tipo de parcelamento(Client SiTEF DLL)
			   	 If(SL4->(FieldPos("L4_ACRSFIN")) > 0,SL4->L4_ACRSFIN,0),;//Acrescimo Financeiro
			   	 SL4->L4_NOMECLI,;		//Nome Emitente quando cheque de terceiro
			   	 If(SL4->(FieldPos("L4_FORMAID")) > 0,SL4->L4_FORMAID," ")	,;	//ID do Cartao de Credito ou Debito
			   	cNSUTEF,; // NSU da trasacao TEF
			   	cDocTEF }) // Num. Documento TEF
		         
	If !SAE->(DbSeek(xFilial("SAE")+Left(SL4->L4_ADMINIS,nTamAE_COD))) .AND. AllTrim(SL4->L4_FORMA) $ "FI/CC/CD"
		FTVDMsgGrvTudo(lScreen, cNumOrc, STR0071+SL1->L1_NUM+Chr(10)+STR0005+AllTrim(SL4->L4_ADMINIS)) //"Orcamento:" ### "Financiadora nao encontrada: "
		FTVDGravaErr()
		Return (.F.)
	EndIf
	SL4->(DbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ o SL1->L1_ESPECIE so retorna "NFM" caso vir do front de notas digitadas manualmente                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lImpCupFis .AND. AllTrim(SL1->L1_ESPECIE) <> "NFM" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica numeracao maxima de itens no caso de NF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cPaisLoc == "BRA"

		nMaxItens := SuperGetMV("MV_SER"+cSerie,.F.,SuperGetMV("MV_NUMITEN"))	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem proximo numero de nota de acordo com a serie informada, ou de acordo com a serie escolhida no ListBox³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula a quantidade de notas a serem geradas   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nItVenda > nMaxItens
			nQtdeNotas := Int(nItVenda / nMaxItens) + If(Mod(nItVenda,nMaxItens) > 0,1,0)
		Else
			nQtdeNotas := 1
		EndIf
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega o numero da nota                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(cSerie)
			cSerie    := Space(nTamSerie)
		EndIf
		If !FTVDENota( cSerie  , nCheck   , @lImpCupFis , nQtdeNotas , ;
		              @aNotas , cNumNota , NIL         , NIL        , ;
		              NIL     , NIL      , NIL         , @lVendaCup,,,,, @cFilSx5Aux   )
			Return (.F.)	          
		Else                            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se esta usando numeracao de NF pelo SD9  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMV_TPNRNFS <> "3"
				cSerie		:= aNotas[1,1]	
				cNumNota	:= aNotas[1,2]
				cNumNota    := PadR( cNumNota  , nTamF2_DOC )				
				lRetIncSx5  := .T.
			EndIf
		EndIf
	
	Else
		nMaxItens := SuperGetMV("MV_SER"+cSerie,.F.,SuperGetMV("MV_NUMITEN"))	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem proximo numero de nota de acordo com a serie informada, ou de acordo com a serie escolhida no ListBox³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
		While !SL2->( Eof() ) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM
			nItVenda++
			SL2->( DbSkip() )
		End
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula a quantidade de notas a serem geradas   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nItVenda > nMaxItens
			nQtdeNotas := Int(nItVenda / nMaxItens) + If(Mod(nItVenda,nMaxItens) > 0,1,0)
		Else
			nQtdeNotas := 1
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega o numero da nota                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( cSerie )
			cSerie    := Space( nTamSerie )
		EndIf
 	    
		If !FTVDENota( cSerie  , nCheck   , @lImpCupFis , nQtdeNotas , ;
		              @aNotas , cNumNota , NIL         , NIL        , ;
		              NIL     , NIL      , NIL         , @lVendaCup,,,,, @cFilSx5Aux   )
			Return (.F.)	
		EndIf
		
        DbSelectArea("SF2")
        DbSetOrder(1)
        cNumNota := aNotas[1,2]
		cNumNota := PadR( cNumNota, nTamF2_DOC )        
        cNumAnt  := cNumNota
       	cAliasNF := "SF2"
           
		While lExiste
        	lExiste := !aNumNaoExiste( cAliasNF    , cSerie , cNumNota , SL1->L1_CLIENTE , ;
        	                           SL1->L1_LOJA, If(lImpCupFis,"CF",MVNOTAFIS)       , ;
        	                           "LOJ"       )              
            If lExiste 
				cNumNota := PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
			Else
            	If cNumAnt <> cNumNota
                	nI := 1
                    aNotas  := {}
                    While nI <= nQtdNotas
	                	AAdd(aNotas,{cSerie,cNumNota})
		               	If nI < nQtdNotas
							cNumNota := PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
		               	EndIf	                   
	                   	nI++
                    End              
                    cNumNota  := aNotas[1,2] 
                    cNumNota  := PadR( cNumNota , nTamF2_DOC )
	                If nAltera == 1                                             
		               	MsgInfo( STR0095 + cNumAnt + STR0096 + cNumNota, STR0030)		          //" O Numero do Documento foi alterado de: "###" para: "###"Numero"
	                ElseIf nAltera == 2                                                                  
		               	lSaida := MsgYesNo(STR0097+ cNumAnt + STR0098 + cNumNota ) //" O documento no.: "###" ja existe, confirma alteracao da numeracao para: "
	                	If !lSaida
	                		Return(.F.)
	                	EndIf
	                Else                                                                             
		               MsgInfo(STR0097 + cNumAnt + STR0099,STR0100) //" O documento no.: "###" ja existe "###"Numero do Documento "
   		               lSaida := .F.
   		               Return(.F.)
	            	EndIf
              	EndIf
			EndIf   
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna numero da nota fiscal para o arquivo de Tabelas  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSaida
			cNumNota := aNotas[1,2]
			cNumNota := PadR( cNumNota , nTamF2_DOC )			
			DbSelectArea("SX5")
			DbSeek( cFilial+"01"+cSerie )
			RecLock("SX5",.F.)
			If Val(X5Descri()) <= Val(cNumNota)
                REPLACE X5_DESCRI  WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
				REPLACE X5_DESCSPA WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
				REPLACE X5_DESCENG WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
			EndIf
			MsUnlock()
		EndIf	
	EndIf
Elseif cPaisLoc == "ARG" .AND. lImpCupFis .AND. lImpTicFat 
     
	cSerie  := FTVDSerArg()                 

	nMaxItens := SuperGetMV("MV_NUMITEN")	

	SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
	While !SL2->( Eof() ) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM
		nItVenda++
		SL2->( DbSkip() )
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula a quantidade de notas a serem geradas   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItVenda > nMaxItens
		nQtdeNotas := Int(nItVenda / nMaxItens) + If(Mod(nItVenda,nMaxItens) > 0,1,0)
		lImpCupFis := .F. 
	Else
		nQtdeNotas := 1
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pega o numero da nota da impressora.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If FTVDVerCmd( nRet )
		nX := 1
		While nX <= nQtdeNotas
			aAdd(aNotas,{cSerie,cNumNota})
			If nX < nQtdeNotas
				cNumNota := StrZero(Val(cNumNota)+1, nTamDoc) 
			Endif
			nX ++
		End
	Else
		Alert( STR0137 ) //"Erro ao pegar o numero do documento da Impressora."  
		Return (.F.)
	Endif 
	
	cNumNota := StrZero(Val(cNumNota) - (nQtdeNotas - 1), nTamDoc) 
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao utilizada para caso algum registro esteja locado retorne erro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("SetAbendLock") 
	ConOut("Habilita SetAbendLock - .T.")  
	SetAbendLock(.T.)
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para caso ocorra algum erro durante     ³
//³a transação de gravação seja identificado e tratado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                              
bMTrans := {|| FTVDGrvTran(	lScreen		, 	cNumOrc		, 	aSL1		, 	aSL2		,;
							lImpCupFis	, 	aNotas		, 	cNumNota	, 	cSerie		,;
							nMaxItens	, 	aImpsSF2	, 	nTotLiq		, 	nTotImp		,;
							nTotDesc	, 	nBaseDup	, 	nDecimais	, 	nBasePS2	,;
							nValPS2		, 	nBaseCF2	, 	nValCF2		, 	aRecSE1		,;
							aVlrAcres	, 	cMV_TPNRNFS	, 	lFinanceiro	, 	nNccUsada	,;
							aNccItens	,	nNccGerada	,	aReceb		,	aImpCheque	,;
							nMoedaCor	,	nNumItens	,   nFrete	  	,	nSeguro	    ,;
							nDespesa	,	nCheck      ,   cLQFrete    ,   lRetIncSx5  ,;
							aAcrFin		,	lPedFin 	,	@cEspecie , cFilSx5Aux, nOpc)}

If InTransaction()
	lRetTran := Eval(bMTrans)	
Else 
	bOldError := ErrorBlock( {|x| FTVDVerIfErro(x,@cDescErro) } ) // muda code-block de erro
	
	Begin Transaction
	
	Begin Sequence
		lRetTran := Eval(bMTrans)
Recover   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso tenha ocorrido erro a transaçao sera desfeita³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DisarmTransaction()      
	FTVDGravaLog( lScreen, cNumOrc, 'Ocorreu erro na transacao de gravacao - 1')	
	lRetTran := .F.
	
	If !lImpCupFis .AND. cMV_TPNRNFS == "1"
		DbSelectArea("SX5")
		If DbSeek( xFilial()+"01"+cSerie )
			RecLock("SX5",.F.)
			REPLACE X5_DESCRI  WITH PadR( StrZero(Val(cNumNota),Len(AllTrim(cNumNota))) , nTamDoc )
			REPLACE X5_DESCSPA WITH PadR( StrZero(Val(cNumNota),Len(AllTrim(cNumNota))) , nTamDoc )
			REPLACE X5_DESCENG WITH PadR( StrZero(Val(cNumNota),Len(AllTrim(cNumNota))) , nTamDoc )
			MsUnlock()
		EndIf

	ElseIf __lSX8 .AND. cMV_TPNRNFS == "2"
		While (GetSX8Len() > nSaveSx8)   	
			RollbackSX8()
		End
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera SF3 OnLine como cancelada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MaFisAtuSF3(1,"S",SF2->(Recno()),"SF2",NIL,NIL,"FATA701")
	SFT->(MsUnlock())
	MaFisAtuSF3(2,"S",SF2->(Recno()),"SF2",NIL,NIL,"FATA701")
	
	If lPadrao .AND. cPaisLoc == "MEX"
	
		nHdlPrv:=HeadProva("","LOJXFUNC",Substr(cUsername,1,6),@cArquivo)
			
		If  nHdlPrv > 0
			nTotal+=DetProva(nHdlPrv,cPadrao,"LOJXFUNC","")
		EndIf
				
		If  nTotal > 0
			RodaProva(nHdlPrv,nTotal)
			cA100Incl(cArquivo,nHdlPrv,3,"",.F.,lAglutina)
		EndIf
		
    EndIf
End Sequence
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura rotina de erro anterior³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ErrorBlock( bOldError ) 

End Transaction
EndIf	              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao utilizada para caso algum registro esteja locado retorne erro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("SetAbendLock") 
	ConOut("Desabilita a funcao SetAbendLock - .F.")  
	SetAbendLock(.F.)
EndIf
		
If !lRetTran
	FTVDGravaLog( lScreen, cNumOrc, 'Ocorreu erro na transacao de gravacao - 2')	
	Return .F.
EndIf

FTVDGravaLog( lScreen, cNumOrc, '30) END TRANSACTION')

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Ponto de Entrada de Templates Chamado apos a Gravacao do SE1 ³
³Atualiza o SE1 gravando o Cod. Dependente                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If ExistTemplate("LJTPLSE1")
	ExecTemplate("LJTPLSE1")
EndIf

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDNota  ³ Autor ³  Vendas Clientes      ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Selecao do numero e serie da nota fiscal                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJXFUNC                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDNota(cSerie, cNumNota,lRetIncSx5)
Local lTudo													// Se eh tudo
Local aSerNf												// Serie da Nota Fiscal
Local aRecnos												// Recno
Local nI													// Contador
Local oDlgLojaNota											// Objeto
Local nContErr		:= 0									// Contador de Erro
Local oQual													// Objeto
Local cVarQ 		:= "  "									// Variavel
Local lRetorno		:= .F.									// Retorno da funcao
Local lRet          := .F.                                 	// Retorno da funcao - numero valido
Local cFilSx5		:= If(FindFunction("FTVDFilSX5"),FTVDFilSX5(),xFilial("SX5"))  // Retorna Filial SX5
Local nTamDoc       := TamSX3("L1_DOC")[1]                 // Tamanho do campo L1_DOC

DEFAULT lRetIncSx5  := .F.									// Verifica se o SX5 ja foi gravado com o numero da NF atual

If Empty(cSerie)
	While .T.
		If ! SX5->(DbSeek( cFilSx5+"01" ))
			Help("",1,"ERROSERIE")
			Return (.F.)
		EndIf
		
		lTudo   := .T.
		aSerNf	:= {}
		aRecnos := {}
		
		While cFilSx5+"01" == SX5->X5_FILIAL+SX5->X5_TABELA
			If ! SX5->(MSRLock()) .OR. SubStr(SX5->(X5Descri()),1,1) == "*"
				lTudo := .F.
				Exit
			EndIf
			
			Aadd(aRecnos,SX5->(Recno()))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se a S‚rie for CPF, n„o mostra no aChoice, pois ‚ utilizada ³
			//³ internamente para emissao de Cupom Fiscal.					³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If AllTrim(SX5->X5_CHAVE) $ "CPF;CP"
				SX5->(DbSkip())
				Loop
			EndIf
			
			Aadd(aSerNF,{Trim(SX5->X5_CHAVE),Trim(SX5->(X5Descri()))})
			SX5->(DbSkip())
		End
		
		If ! lTudo
			nContErr ++
			
			If nContErr > 10
				SX5->(DbSeek( cFilSx5+"01" ))
				
				While cFilSx5+"01" == SX5->X5_FILIAL+SX5->X5_TABELA
					SX5->(MsUnlock())
					SX5->(DbSkip())
				End
				
				Help(" ",1,"NOTAPRESA")
				nCOntErr := 0
			EndIf
			
			Inkey(1)
			Loop
		EndIf
		
		Exit
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata s‚rie e numero da nota fiscal  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DEFINE MSDIALOG oDlgLojaNota TITLE STR0012 From 10,30 To 19.7,68;		// "Série/NF"
	OF GetWndDEFAULT()
	
	@ .5,.80 LISTBOX oQual VAR cVarQ Fields HEADER STR0013,STR0030 SIZE 130,42; // "Serie"  /  "Número"
	ON DBLCLICK (FTVDGetNota(oQual:nAt,@aSerNF),oQual:Refresh()) NOSCROLL
	
	oQual:SetArray(aSerNF)
	oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
	
	DEFINE SBUTTON FROM 51,078 TYPE 1 ACTION (lRetorno := .T.,If(FTVDAtuNota(@cSerie,@cNumnota,oQual,@aSerNf),;
	oDlgLojaNota:End(),)) ENABLE OF oDlgLojaNota
	
	DEFINE SBUTTON FROM 51,107 TYPE 2 ACTION (lRetorno := .F.,oDlgLojaNota:End()) ENABLE OF oDlgLojaNota
	
	ACTIVATE MSDIALOG oDlgLojaNota CENTERED
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acertando o numero da nota no Sx5³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		SX5->(DbSeek( cFilSx5+"01"+cSerie ))
        REPLACE SX5->X5_DESCRI 	WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
		REPLACE SX5->X5_DESCSPA	WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
		REPLACE SX5->X5_DESCENG	WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Liberando registros locados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len(aRecnos)
		SX5->(DbGoTo(aRecnos[nI]))
		SX5->(MsUnlock())
	Next nI
	Return (lRetorno)		
Else	
	If !SX5->(DbSeek(cFilSx5+"01"+cSerie))
		If lScreen
			HELP(" ",1,"ERROSERIE")
		Else
			ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0014+" - "+cSerie)     // "Filial " ### ". " "Tabela de Series (01) nao encontrada no SX5"
		EndIf
		Return .F.
	EndIf
	While !SX5->(MsRLock())
		InKey(1)
		nContErr++
		If nContErr > 10
			If lScreen
				Help(" ",1,"NOTAPRESA")
			Else
				ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0015+cSerie)    // "Filial " ### ". " "Registro travado no SX5, Tabela 01, Serie "
			EndIf
			nCOntErr := 0
		End
	End

	cNumNota := SubStr(Sx5->(X5Descri()),1,nTamDoc)	
    REPLACE SX5->X5_DESCRI 	WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
	REPLACE SX5->X5_DESCSPA	WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
	REPLACE SX5->X5_DESCENG	WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
	SX5->(MsUnlock())
EndIf

	lRet  := FTVDValNota(cSerie,cNumNota)

Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FTVDGetNota³ Autor ³ Vendas Clientes     ³ Data ³ 19/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Da get no numero da nota fiscal e na serie                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetNota(nIt, aSerNF)
Local oDlgLojaNf
Local oBtn
Local cNumero	:= aSerNf[nIt,2]

DEFINE MSDIALOG oDlgLojaNf TITLE STR0012 From 13,50 To 18,65 OF GetWndDEFAULT()	// "Série/NF"

@ .8,.8 MSGET cNumero Picture "@!" Font oDlgLojaNf:oFont Valid oDlgLojaNf:End()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Botao invisivel para poder exibir help na validacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

@ 2000, 2000 BUTTON oBtn Prompt STR0016 SIZE 44, 11 ACTION oDlgLojaNf:End() OF oDlgLojaNf PIXEL   //"Sair"

ACTIVATE MSDIALOG oDlgLojaNf

aSerNf[nIt,2] := cNumero

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³FTVDAtuNota ³ Autor ³ Vendas Clientes 	³ Data ³ 18/08/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Atualiza numero de nota e serie                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj010ANf                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAtuNota( cSerie , cNumNota , oQual , aSerNf )
Local cNumSX5
Local cNota
Local nRecSF2   := SF2->(Recno())
Local nOrderSF2 := SF2->(IndexOrd())
Local nTamDoc   := TamSX3("L1_DOC")[1]                 // Tamanho do campo L1_DOC
Local cFilSx5	:= If(FindFunction("FTVDFilSX5"),FTVDFilSX5(),xFilial("SX5"))  // Retorna Filial SX5		

If !FTVDValNota(aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2])
	SX5->(DbSeek( cFilSx5+"01" ))
	
	While ! SX5->(Eof()) .AND. SX5->X5_Tabela == "01"
		If AllTrim(SX5->(X5_Chave)) == AllTrim(aSerNf[oQual:nAT,1])
			cNumSx5 := SX5->(X5Descri())
			Exit
		EndIf
		SX5->(DbSkip())
	End
	
	If Val(aSerNf[oQual:nAT,2]) >= Val(cNumSx5)
		aSerNf[oQual:nAT,2] := StrZero(Val(cNumSx5),nTamDoc)
		oQual:Refresh()
		
		Return .F.
		
	EndIf
	
	SF2->(DbSetOrder(4))
	SF2->(DbSeek(xFilial("SF2")+aSerNf[oQual:nAT,1]))
	
	IF SF2->(Eof())
		cNota := STRZERO(0,nTamDoc)
	Else
		
		While SF2->F2_Filial+SF2->F2_Serie == xFilial("SF2")+aSernF[oQual:nAT,1] .AND. ! SF2->(Eof())
			cNota := SF2->F2_Doc
			SF2->(DbSkip())
		End
		
	EndIf
	
	aSerNf[oQual:nAT,2] := PadR( StrZero(Val(cNota)+1,Len(cNota)) , nTamDoc )

	oQual:Refresh()
	SF2->(DbGoTo(nRecSF2))
	SF2->(DbSetOrder(nOrderSF2))
	
	Return .F.
	
Else
	cSerie	:= aSerNf[oQual:nAT,1]
	cNumNota := aSerNf[oQual:nAT,2]
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FTVDValNota³ Autor ³ Vendas Clientes     ³ Data ³ 19/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida nota informada                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDValNota(cSerie, cNumNota)
Local lRet 		  := .T.
Local lNotaManual := .F.
Local nRecSL1     := SL1->(Recno())
Local nOrderSL1   := SL1->(IndexOrd())
Local nRecSF2     := SF2->(Recno())
Local nOrderSF2   := SF2->(IndexOrd())
Local nRecSF1     := SF1->(Recno())
Local nOrderSF1   := SF1->(IndexOrd())
Local cContNF     := SuperGetMV("MV_CONTNF",,"I")

cSerie 		:= Padr(cSerie,TamSx3("L1_SERIE")[1])
cNumNota	:= Padr(cNumNota,TamSx3("L1_DOC")[1])

If Empty(cNumNota)
	Help(" ",1,"LJ010NOTA")
	Return .F.
EndIf

SL1->(DbSetOrder(2))
SF2->(DbSetOrder(1))
SF1->(DbSetOrder(1)) 
SF3->(DbSetOrder(5))

If SL1->(DbSeek(xFilial("SL1")+cSerie+cNumNota)) .OR. SF2->(DbSeek(xFilial("SF2")+cNumNota+cSerie))
	lScreen := If(Type("lScreen") == "L",lScreen,.T.)
	If lScreen
		Help(" ",1,"LJ010NOTA")
	Else
		ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0017+cNumNota+"/"+cSerie)  // "Filial " ### ". " "Numero de nota ja utilizado. Nota/Serie: "
	EndIf
	lRet := .F.
EndIf 

If lRet .And. SF3->(DbSeek(xFilial("SF3")+cSerie+cNumNota))
	If ChkF3Deneg( cSerie,cNumNota )
		lScreen := If(Type("lScreen") == "L",lScreen,.T.)
		If lScreen
			Help(" ",1,"LJ030NOTA")
		Else
			ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+"Número de nota já utilizado. Esta numeração está denegada e nãopoderá ser reutilizada. Nota/Serie: "+cNumNota+"/"+cSerie)  // "Filial " ### ". " "Número de nota já utilizado. Esta numeração está denegada e nãopoderá ser reutilizada. Nota/Serie: "
		EndIf
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre o SF1 para ver se a nota foi utilizada como devolucao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	DbSelectArea("SF1")
	DbSetOrder(1)		
	DbSeek(xFilial("SF1")+cNumNota+cSerie)
	While !Eof() .AND. SF1->F1_DOC+SF1->F1_SERIE = cNumNota+cSerie .AND. lRet

	    If cPaisLoc <> "BRA" .AND. cContNF == "I"
	       DbSkip()
	       Loop
	    EndIf
	
		If SF1->F1_FORMUL == "S"
			lScreen := If(Type("lScreen") == "L",lScreen,.T.)
			If lScreen
				Help(" ",1,"LJ010NOTA")
			Else
				ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0017+cNumNota+"/"+cSerie)  // "Filial " ### ". " "Numero de nota ja utilizado. Nota/Serie: "
			EndIf
			lRet := .F.
		EndIf	
		DbSkip()
	End	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se numeracao da NF esta autorizada por resolucao    ³
//³(SAT)-Loc. Guatemala                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "GUA" .AND. lRet            
   If Type("lNFManual")<>"U"
	   	lNotaManual  := lNFManual
   Else                                                         
		lNotaManual  := .F.   	
   EndIf                   
   
   lRet  := ValNumSAT(cSerie,cNumNota,"1",lNotaManual)
   If !lRet
	  lScreen := If(Type("lScreen") == "L",lScreen,.T.)
	  If lScreen
	     //"Atenção"###"Numeracao: "###" nao autorizada por resolucao. Entre em contato com a SAT."###"Ok"
	     Aviso(STR0082,STR0101+cNumNota+"/"+cSerie+STR0102,{STR0103})  
	  Else
		 ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0101+cNumNota+"/"+cSerie+STR0102)  // "Filial " ### ". " "Numeracao: "###" nao autorizada por resolucao. Entre em contato com a SAT."
	  EndIf   
   EndIf
EndIf

SL1->(DbGoTo(nRecSL1))
SL1->(DbSetOrder(nOrderSL1))
SF2->(DbGoTo(nRecSF2))
SF2->(DbSetOrder(nOrderSF2))
SF1->(DbGoTo(nRecSF1))
SF1->(DbSetOrder(nOrderSF1))

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FTVDGrvSF2 ³ Autor ³ Vendas Clientes       ³ Data ³ 19/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Fecha uma determinada Nota Fiscal                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ FTVDGrvSF2(ExpL1, ExpL2, ExpC3, ExpC4, ExpA5, ExpN6, ExpN7,³±±
±±³			 ³ 			ExpC8, ExpN9, ExpN10)                             ³±±
±±³			 ³ ExpL1 - controla se e a primeira ou ultima chamada da gra- ³±±
±±³			 ³ vacao													  ³±±
±±³			 ³ ExpL2 - controla se imprime cupom fiscal    				  ³±±
±±³			 ³ ExpC3 - numero do documento 								  ³±±
±±³			 ³ ExpC4 - numero do primeiro documento 					  ³±±
±±³			 ³ ExpA5 - array com impostos variaveis(Loc.)				  ³±±
±±³			 ³ ExpN6 - valor total liquido(Loc.)						  ³±±
±±³			 ³ ExpN7 - valor total dos impostos discriminados(Loc.)       ³±±
±±³			 ³ ExpC8 - serie do documento 								  ³±±
±±³			 ³ ExpN9 - valor do desconto da venda						  ³±±
±±³			 ³ ExpN10 - valor base das duplicatas 						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvSF2(  lFim		, lImpCupFis, cNumNota	, cFirst	,;
                      aImpsSF2	, nTotLiq	, nTotImp	, cSerie   	,;
                      nTotDesc	, nBaseDup	, nBasePS2	, nValPS2  	,;
                      nBaseCF2	, nValCF2	, lScreen	, aTotais  	,;
					  lRetIncSx5, lIsNextNF	, lNxtNFServ, cSerieNF 	,;	
					  lNFServ, cFilSx5Aux )

Local nCount     	:= 0										// Usada em lacos For..Next
Local nPosSign 		:= 0										// Posicao do sinal dentro da string
Local cTiposDoc 	:= AllTrim( SuperGetMv( 'MV_ESPECIE' ) )	// Tipos de documento (busca no param. MV_ESPECIE)
Local cEspecie  	:= SPACE(5)									// Especie do Documento
Local cMV_TPNRNFS	:= FTVDTpNrNFS()								// Retorno do parametro MV_TPNRNFS, utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
Local aRelImp      	:= MaFisRelImp("MT100",{ "SF2" })      		// Array com os impostos calculados
Local nScanCpo		:= 0										//Busca o campo referente a gravacao do PIS
Local nVlrDescFin   := 0										//Valor do Desconto financeiro
Local lCondNeg		:= .F.										// Verifica se eh condicao negociada
Local nPerDescFin   := 0                                  		//Valor do desconto financeiro
Local cCondPgto		:= ""										// condição de pagamento
Local lSelNota		:= .F.										// Verifica seleção de NF

Local nPerAcrsFin   := 0                                        //Percentual de Acrescimo financeiro                    
Local nVlrAcrsFin   := 0                                        //Valor de Acreximo financeiro                          
Local cF2Ecf		:= ""
Local cPadrao		:= "700"                                    // Codigo Padrao
Local lPadrao  		:= VerPadrao(cPadrao)						// verifica padrao
Local nHdlPrv  		:= 0										// Contabilizacao
Local nTotal   		:= 0										// Contabilizacao
Local cArquivo 		:= ""										// Contabilizacao
Local lAglutina 	:= .T.										// Contabilizacao
Local lFisLivro 	:= (SuperGetMV("MV_LJLVFIS",,1) == 2)		// Utiliza novo conceito para geracao do SF3
Local cNumNextNF	:= ""										// Numero da proxima NF
Local aNotaRPS 	 	:= {}										// Array com informacoes do Numero e Serie da NF de "Servico" (RPS)
Local lVendDireta   := .T.                                      // Indica que foi acionada pelo Venda Direta. 
Local nW		    := 0    
Local lCalcImpV   	:= SuperGetMV("MV_GERIMPV",,"N")=="S"		// Indica se utiliza impostos variáveis
Local lLeiTran		:= SD2->(FieldPos("D2_TOTIMP"))>0 .And. SF2->(FieldPos("F2_TOTIMP"))>0 .And. SF2->(FieldPos("F2_TIPIMP"))>0 //Verifica se existem os campos para utilização da Lei da transparência
Local lLeiTrIBPT 		:= SD2->(FieldPos("D2_TOTFED"))> 0 .And. SD2->(FieldPos("D2_TOTEST"))>0 .And. SD2->(FieldPos("D2_TOTMUN"))>0 .And. SF2->(FieldPos("F2_TOTFED"))> 0 .And. SF2->(FieldPos("F2_TOTEST"))>0 .And. SF2->(FieldPos("F2_TOTMUN"))>0 //Verifica se existem os campos DO IBPT para utilização da Lei da transparência
Local cMvFisCTrb 	:= SuperGetMv("MV_FISCTRB",.F.,"1")             // método de consulta do percentual de carga tributária.Informe 1 para tratamento legado ou 2 alíquotas da Nota Fiscal e CGA/CGB - #conteudo gravado no campo D2_TIPIMP
Local aArea2		:= {}
Local aAreaSM0	:= {}
Local aTimeUf		:= {}
Local lHVerao		:= SuperGetMv("MV_HVERAO",.F.,.F.) // Verifica se o local fisico do servidor está em Horário de Verão  .F. Não / .T. Sim
Local cHoraRMT		:= ""
Local nPesLiq       := 0										// Guarda o peso liquido total da venda
Local nPesBrut		:= 0										// Guarda o peso bruto total da venda
Local cRecIss 		:= ""	

DEFAULT nBasePS2 	:= 0   										//Base de calculo do PIS
DEFAULT nValPS2 	:= 0       									//Valor do PIS
DEFAULT nBaseCF2	:= 0      									//Base de calculo do COFINS
DEFAULT nValCF2		:= 0    									//Valor do COFINS
DEFAULT lScreen		:= .T.										//Venda Assistida ou Job de Integracao Front
DEFAULT aTotais		:= {0, 0, 0}								//F2_VALMERC, F2_DESCONT, F2_VALACRS
DEFAULT lRetIncSx5  :=.F.  										// Verifica se já atualizou o SX5
DEFAULT lIsNextNF 	:= .T.										//Indica se eh Prox. NF, deve atualizar o campo F2_NEXTDOC
DEFAULT lNxtNFServ  := .F.										//Indica se a proxima NF eh de Servico (RPS)
DEFAULT cSerieNF 	:= SL1->L1_SERIE
DEFAULT lNFServ  	:= .F.										// Indica se eh NF de "servico"
DEFAULT cFilSx5Aux  := xFilial("SX5")

cHoraRMT := SuperGetMv("MV_HORARMT",.F.)
If ValType(cHoraRMT) == "L"
	If cHoraRMT
		cHoraRMT := "1"
	Else
		cHoraRMT := "2"
	EndIf
Else
	If cHoraRMT == NIL
		cHoraRMT := "2"
	EndIf
EndIf

If Empty(cSerieNF)
	cSerieNF := SL1->L1_SERIE
EndIf

If lNFServ
	cSerie := cSerieNF
EndIf

// Verifica se esta usando a nova configuracao para confirmar se o cliente recolhera o iss.
If FindFunction('Lj7RecIss') 
	cRecIss := Iif(Lj7RecIss(),"1","2")
Else
	cRecIss := SA1->A1_RECISS
EndIf

If Lj950CheckRPS(SL1->L1_NUM,SA1->A1_RECISS)                   // Verifica se tem excecao fiscal
	cF2Ecf	:= "S"
EndIf	
RecLock( "SF2",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Diversos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
REPLACE SF2->F2_FILIAL	WITH xFilial("SF2")
REPLACE SF2->F2_DOC		WITH cNumNota
REPLACE SF2->F2_TIPO	WITH "N"

If lNFServ
	REPLACE SF2->F2_ECF WITH ""
	cEspecie := "RPS" //Para NF de "servico" grava a especie como RPS (Recibo Provisorio de Servico)
ElseIf lImpCupFis .AND. Empty(cF2Ecf)
	REPLACE SF2->F2_ECF WITH "S"
	cEspecie := "CF"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for o estado de Piaui, grava ECF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(18)[1]
		cEspecie := "ECF"
	EndIf
Else
	REPLACE SF2->F2_ECF WITH cF2Ecf
	If cPaisLoc == "BRA"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ o SL1->L1_ESPECIE so retorna "NFM" caso vir do front de notas digitadas manualmente                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim(SL1->L1_ESPECIE) == "NFM" 
			cEspecie := "NF"
		ElseIf cTiposDoc <> NIL
			cTiposDoc := StrTran( cTiposDoc, ";", CHR(13)+CHR(10))
			For nCount := 1 TO MLCount( cTiposDoc )
				cEspecie := AllTrim( StrTran( MemoLine( cTiposDoc,, nCount ), CHR(13), CHR(10) ) )
				nPosSign := Rat( "=", cEspecie)
				If nPosSign > 0 .AND. AllTrim( cSerie ) == AllTrim( SubStr( cEspecie, 1, nPosSign - 1 ) )
					If SX5->( DbSeek( xFilial("SX5") + "42" + SubStr( cEspecie, nPosSign + 1 ) ) )
						cEspecie := SubStr( cEspecie, nPosSign + 1 )
					Else
						cEspecie := SPACE(5)
					EndIf
					Exit
				Else
					cEspecie := SPACE(5)
				EndIf
			Next nCount
		EndIf				
	Else
		cEspecie := MVNOTAFIS
	EndIf
EndIf
REPLACE	SF2->F2_ESPECIE	WITH cEspecie

//Parametro MV_HORARMT habilitado pega a hora do smartclient, do servidor ou do Estado da Filial
If cHoraRMT == "1"
	SF2->F2_HORA       := SubStr(GetRmtTime(),1,5)

ElseIf cHoraRMT == "3"
	If cPaisLoc == "BRA"
		aArea2	:= GetArea()
		dbSelectArea("SM0")
		aAreaSM0	:= GetArea()
		dbSetOrder(1)
		If dbSeek(cEmpAnt+cFilAnt)
			aTimeUf := FwTimeUF(SM0->M0_ESTENT,,lHVerao)
		EndIf
		RestArea(aAreaSM0)
		RestArea(aArea2)
		
		SF2->F2_HORA := SubStr(aTimeUf[2],1,5)
	Else
		SF2->F2_HORA := SubStr(GetRmtTime(),1,5)
	EndIf

Else // 2- Default (data do servidor)
	SF2->F2_HORA       := SubStr(Time(),1,5)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Originarios do SL1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
REPLACE SF2->F2_SERIE	WITH cSerieNF
REPLACE SF2->F2_PDV		WITH SL1->L1_PDV
REPLACE SF2->F2_CLIENTE	WITH SL1->L1_CLIENTE
REPLACE SF2->F2_LOJA	WITH SL1->L1_LOJA
REPLACE SF2->F2_COND	WITH SL1->L1_CONDPG
REPLACE SF2->F2_DUPL	WITH cFirst
REPLACE SF2->F2_EMISSAO	WITH SL1->L1_EMISNF
REPLACE SF2->F2_VEND1	WITH SL1->L1_VEND

// Se nao for Venda Direta ou os pesos tiverem sido informados no frete, mantem a informacao digitada
If nModulo <> 5 .OR. SL1->L1_PLIQUI <> 0 .OR. SL1->L1_PBRUTO <> 0
	SF2->F2_PLIQUI	:= SL1->L1_PLIQUI
	SF2->F2_PBRUTO	:= SL1->L1_PBRUTO
Else                           
	// Chama funcao para calcular os pesos  partir do cadastro de produtos(SB1)
	FTVDRetPes(@nPesLiq, @nPesBrut)
	SF2->F2_PLIQUI	:= nPesLiq
	SF2->F2_PBRUTO	:= nPesBrut
Endif				

REPLACE SF2->F2_TRANSP	WITH SL1->L1_TRANSP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Originarios do SA1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
REPLACE SF2->F2_EST		WITH SA1->A1_EST
REPLACE SF2->F2_TIPOCLI	WITH SA1->A1_TIPO

If SF2->(FieldPos("F2_RECISS")) > 0
	REPLACE SF2->F2_RECISS	WITH cRecIss
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Originarios da MaFisRet ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"

	REPLACE SF2->F2_VALICM	WITH MaFisRet(Nil, "NF_VALICM")
	REPLACE SF2->F2_BASEICM	WITH MaFisRet(Nil, "NF_BASEICM")
	REPLACE SF2->F2_VALIPI	WITH MaFisRet(Nil, "NF_VALIPI")
	REPLACE SF2->F2_BASEIPI	WITH MaFisRet(Nil, "NF_BASEIPI")
	REPLACE SF2->F2_BASEISS	WITH MaFisRet(Nil, "NF_BASEISS")
	REPLACE SF2->F2_VALISS	WITH MaFisRet(Nil, "NF_VALISS")
	REPLACE SF2->F2_ICMSRET	WITH MaFisRet(Nil, "NF_VALSOL")
	REPLACE SF2->F2_BRICMS	WITH MaFisRet(Nil, "NF_BASESOL")
	REPLACE SF2->F2_VALPIS 	WITH MaFisRet(Nil, "NF_VALPIS")		//Valor do PIS
	REPLACE SF2->F2_VALCSLL	WITH MaFisRet(Nil, "NF_VALCSL")		//Valor do CSLL		
	REPLACE SF2->F2_VALCOFI	WITH MaFisRet(Nil, "NF_VALCOF")		//Valor do COFINS
	REPLACE SF2->F2_VALIRRF	WITH MaFisRet(Nil, "NF_VALIRR") 	//Valor do IRRF
	REPLACE SF2->F2_VALINSS	WITH MaFisRet(Nil, "NF_VALINS")		//Valor do INSS
	REPLACE SF2->F2_BASPIS 	WITH MaFisRet(Nil, "NF_BASEPIS")	//Base de calculo do PIS
	REPLACE SF2->F2_BASCSLL	WITH MaFisRet(Nil, "NF_BASECSL")	//Base de calculo do CSLL
	REPLACE SF2->F2_BASCOFI	WITH MaFisRet(Nil, "NF_BASECOF")	//Base de calculo do COFINS
	REPLACE SF2->F2_BASEIRR	WITH MaFisRet(Nil, "NF_BASEIRR") 	//Base de calculo do IRRF
	REPLACE SF2->F2_BASEINS	WITH MaFisRet(Nil, "NF_BASEINS")	//Base de calculo do INSS
	REPLACE SF2->F2_FRETE 	With MaFisRet(Nil, "NF_FRETE")
	REPLACE SF2->F2_SEGURO 	With MaFisRet(Nil, "NF_SEGURO")
	REPLACE SF2->F2_DESPESA With MaFisRet(Nil, "NF_DESPESA")
    // Tratamento para gravação do cabeçalho imp. variáveis a nível Brasil
	If lCalcImpV
		For nW:= 1 to 9
			cBasImp:= "F2_BASIMP"+Str(nW,1)
			cValImp:= "F2_VALIMP"+Str(nW,1)
			If nW <= 6
				REPLACE &cBasImp	WITH MaFisRet(Nil,"NF_BASEIV"+Str(nW,1))
				REPLACE &cValImp	WITH MaFisRet(Nil,"NF_VALIV"+Str(nW,1))
			Else
			    If FieldPos(cBasImp)>0 .AND. FieldPos(cAlqImp)>0 .AND. FieldPos(cValImp)>0
			    	REPLACE &cBasImp	WITH MaFisRet(Nil,"NF_BASEIV"+Str(nW,1))
					REPLACE &cValImp	WITH MaFisRet(Nil,"NF_VALIV"+Str(nW,1))
				EndIf	
			EndIf	
		Next nW
	EndIf	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ICMS Diferido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF2->(FieldPos("F2_ICMSDIF")) > 0 
		REPLACE SF2->F2_ICMSDIF	WITH MaFisRet(Nil, "NF_ICMSDIF")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula impostos de PIS e Cofins somente se for Brasil³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		REPLACE SF2->F2_BASIMP5 WITH MaFisRet(Nil, "NF_BASECF2")
		REPLACE SF2->F2_BASIMP6 WITH MaFisRet(Nil, "NF_BASEPS2")
		REPLACE SF2->F2_VALIMP5 WITH MaFisRet(Nil, "NF_VALCF2")
		REPLACE SF2->F2_VALIMP6 WITH MaFisRet(Nil, "NF_VALPS2")
	EndIf
EndIf
 
If lScreen
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica qual a Codição de Pagamento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(M->LQ_CONDPG)
		cCondPgto := "CN"
	Else 
		cCondPgto := M->LQ_CONDPG
	EndIf                                               
Else
	If Empty(SL1->L1_CONDPG)
		cCondPgto := "CN"
	Else
		cCondPgto := SL1->L1_CONDPG
	EndIf
EndIf

lCondNeg := (Trim( cCondPgto ) == "CN")				// Verifica se eh condicao negociada

If !lCondNeg
	SE4->(DbSetOrder( 1 ))
	If SE4->(DbSeek( xFilial( "SE4" ) + cCondPgto ))	
		nPerDescFin	  := SE4->E4_DESCFIN						//Valor do desconto financeiro
		nPerAcrsFin   := SE4->E4_ACRSFIN                        //Valor do acrescimo financeiro  
	EndIf    
EndIf  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trata o desconto financeiro para subtrair dos valores bruto³
//³e faturado (F2_VALBRUT e F2_VALFAT)                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cPaisLoc == "BRA"
	If aTotais[__DESCONT] > 0 .AND. aTotais[__VALACRS] > 0
		REPLACE SF2->F2_DESCONT	WITH aTotais[__DESCONT]
	Else
		REPLACE SF2->F2_DESCONT	WITH Max(MafisRet(Nil, "NF_DESCONTO"), 0)
	EndIf
	If !MaFisRet(,"NF_SUFRAMA")
		REPLACE SF2->F2_VALMERC	WITH A410Arred(aTotais[__VALMERC]	, "F2_VALMERC")
		REPLACE SF2->F2_VALBRUT	WITH MafisRet(Nil, "NF_TOTAL")
		REPLACE SF2->F2_VALFAT	WITH MafisRet(Nil, "NF_TOTAL")
	Else 
		REPLACE SF2->F2_VALMERC	WITH A410Arred((aTotais[__VALMERC] - MafisRet(Nil, "NF_DESCZF"))	, "F2_VALMERC")
		REPLACE SF2->F2_VALBRUT	WITH MafisRet(Nil, "NF_TOTAL") - MafisRet(Nil, "NF_DESCZF")
   		REPLACE SF2->F2_VALFAT	WITH MafisRet(Nil, "NF_TOTAL") - MafisRet(Nil, "NF_DESCZF")
	EndIf 
	nBaseDup += MaFisRet(Nil, "NF_BASEDUP")
Else
	REPLACE SF2->F2_DESCONT	WITH nTotDesc
	REPLACE SF2->F2_VALMERC	WITH nTotLiq
	REPLACE SF2->F2_VALBRUT	WITH nTotLiq + nTotImp + nVlrAcrsFin 
	REPLACE SF2->F2_VALFAT	WITH nTotLiq + nTotImp + nVlrAcrsFin 
	nBaseDup += nTotLiq + nTotImp

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos Impostos - Localizacoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	REPLACE SF2->F2_TIPODOC	WITH "01"
	REPLACE SF2->F2_MOEDA	WITH SL1->L1_MOEDA
	REPLACE SF2->F2_TXMOEDA	WITH SL1->L1_TXMOEDA
	If !Empty(aImpsSF2)
		AEval(aImpsSF2, {|x,y| SF2->(FieldPut(FieldPos(aImpsSF2[y][01]),aImpsSF2[y][02]))})
	EndIf	  
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Legislação de Carga Tributária - Lei nº 12.741/2012 (Lei da Transparência)        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA" .And. nModulo == 5 .And. lLeiTran .And. FindFunction("AlqLei2741") .And. nTotCargT <> Nil 
	SF2->F2_TOTIMP := nTotCargT 
	SF2->F2_TIPIMP := cMvFisCTrb
	If lLeiTrIBPT
		SF2->F2_TOTFED := nTotFed
		SF2->F2_TOTEST := nTotEst
		SF2->F2_TOTMUN := nTotMun
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O parametro MV_LJPREF contem uma regra baseadano SF2, entao precisa ser o ultimo a ser preenchido. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
REPLACE	SF2->F2_PREFIXO	WITH &(SuperGetMV("MV_LJPREF"))

If cPaisLoc == "BRA"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao for a ultima nota (no caso do orcamento gerar varias notas) pega o numero da proxima e grava no F2_NEXTDOC ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao grava o F2_NEXTDOC quando o MV_TPNRNSF for igual a "3" porque o  ³
	//³ numero da nota so' existe no meio da transacao, isto e', so' qdo o   ³
	//³ proximo SF2 for gravado.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	While !lFim .AND. (cMV_TPNRNFS <> "3" .Or. lNxtNFServ)

		If lRetIncSX5 .And. !lNxtNFServ
		   lSelNota  := .T.
		Else   
			If lNxtNFServ //Proxima NF sera de "servico"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busca a Serie e Numero da prox. Nota de Servico (RPS) a ser gerada. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aNotaRPS := LjSerNfRPS(lVendDireta)
				lSelNota := aNotaRPS[1]
				If lSelNota
					cNumNextNF 	:= aNotaRPS[2][1]
					cSerieNF 	:= aNotaRPS[2][2]
					cNumNota 	:= cNumNextNF
				EndIf
			Else
			   lSelNota  := FTVDNota(SL1->L1_SERIE,@cNumNextNF,lRetIncSx5)
			   cNumNota  := cNumNextNF
			EndIF
		EndIf  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Campo que recebe numero da nota vinculada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lIsNextNF
			If Empty(cNumNextNF)
				cNumNextNF := StrZero(Val(cNumNota)+1,Len(cNumNota))
			EndIf
			REPLACE SF2->F2_NEXTDOC WITH cNumNextNF  
			
		EndIf
		
		If lSelNota
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera SF3 OnLine³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFisLivro
				MaFisAtuSF3(1,"S",SF2->(Recno()),"SF2",NIL,NIL,"FATA701")
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Limpa os acumuladores de impostos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If MaFisFound("NF")
				MaFisEnd()
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria novos acumuladores de impostos para a proxima nota ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisIni(	SL1->L1_CLIENTE	,SL1->L1_LOJA	,"C"	,"S"	,;
						SA1->A1_TIPO	,NIL			,Nil	,.F.	,;
						"SB1")
			Exit
		EndIf
	End
EndIf   
SF2->(MsUnlock())

If lPadrao .AND. cPaisLoc == "MEX"
	
	nHdlPrv:=HeadProva("","LOJXFUNC",Substr(cUsername,1,6),@cArquivo)
		
	If  nHdlPrv > 0
		nTotal+=DetProva(nHdlPrv,cPadrao,"LOJXFUNC","")
	EndIf
				
	If  nTotal > 0
		RodaProva(nHdlPrv,nTotal)
		cA100Incl(cArquivo,nHdlPrv,3,"",.F.,lAglutina)
	EndIf
		
EndIf
Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDGrvBatch³ Autor ³ Vendas Clientes     ³ Data ³ 22/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava em processo batch o com base no SL1, SL2, SL4.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Front Loja / Siga Loja                                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvBatch( cEmp, cFilTrab , cIntervalo )
Local nHandle							// Indica se o arquivo foi criado
Local aFiles		:= {}				// Arquivos
Local nIntervalo 	:= 0				// Intervalo para o Loop
Local nTimes	 	:= 0				// Numero de loop antes de entrar no while		
Local lRetValue  	:= .T.            	// Retorno da função 
Local aFiliais   	:= {}              	// Filiais
Local aBadRecno  	:= {}				// Recnos 
Local cFileName		:= ""				// Nome do arquivo 
Local nCount 		:= 1				// Contador
Local cTemp			:= ""				// Temporario
Local lTemReserva	:= .F.				// Verifica se existe algum item com reserva
Local lProcessou	:= .F.				// Verifica se processou as vendas na Retaguarda.
Local bOldError  						// Bloco de tratamento de erro
Local lLJ7051		:= FindFunction("U_FTVD7051")	//Verifica se a funcao LJ7051 esta compilada 
Local lExProc 		:= .T.				// Controla o while do Killapp 
Local lMultFil 		:= .F.				// Verifica se e' passado mais de uma filial no parametro
Local lCriouAmb		:= .F.				// Verifica se o PREPARE ENVIRONMENT foi executado
Local nSleep		:= 0				// Utilizado para atribuicao na variavel nIntervalo 	
Local aAreaSL1		:= {}				// Guarda a Area do SL1
Local nRecSL1		:= 0				// Guarda o Recno do SL1
Local lGerInt 		:= .F.            	// Verifica se a integracao esta habilitada
Local aRecFail		:= {}				// Registros que nao conseguiram ser travados

DEFAULT cIntervalo    	:= 30000		// Conteudo do terceiro parametro (Parm3 do mp8srv.ini)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento caso o terceiro parametro seja passado ou nao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(cIntervalo) <> "N"
	nSleep := Val(cIntervalo)
Else               
	nSleep := cIntervalo	
Endif

While nCount <= Len( cFilTrab )
	
	cTemp := ""
	While SubStr( cFilTrab, nCount, 1 ) <> "," .AND. nCount <= Len( cFilTrab )
		cTemp += SubStr( cFilTrab, nCount, 1 )
		nCount++
	End
	
	AADD( aFiliais, { cTemp } )
	nCount++
	
End

nCount := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o numero de filiais que esta sendo passado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aFiliais) > 1
	lMultFil := .T. 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel lExProc inicializada como True³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !KillApp() .AND. lExProc
	cFileName := cEmp + aFiliais[ nCount ][1]
	If (!lMultFil .AND. lCriouAmb) .OR. ( nHandle := MSFCreate("LJGR"+cFileName+".WRK") ) >= 0
		If lMultFil .OR. !lCriouAmb
			ConOut("FTVDGrvBatch: "+STR0075 + cEmp + STR0076 + aFiliais[ nCount ][1])  // "Empresa:" ### " Filial:"
			ConOut("            "+STR0021)  //"Iniciando processo de gravacao batch..."
		
			RPCSetType(3)  // Nao comer licensa
			PREPARE ENVIRONMENT EMPRESA cEmp FILIAL aFiliais[ nCount ][1] TABLES 	"MAL", "SLI", "SL1", "SL2",;
			 																		"SL4", "SA1", "SA2", "SA3",;
			 																		"SA6", "SAE", "SB1", "SB2",;
			 																		"SB3", "SC7", "SE1", "SE3",;
			 																		"SE4", "SE5", "SE8", "SED",;
			 																		"SEF", "SES", "SD1", "SD2",;
			 																		"SF1", "SF2", "SF3", "SF4",;
			 																		"SF7", "SFC", "SM2", "MAH"
			lCriouAmb := .T.
			lGerInt := SuperGetMv("MV_LJGRINT",.F.,.F.)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todos os arquivos devem ser abertos antes de entrar no Begin Transaction.    ³
		//³Caso exista customizacao, os arquivos devem ser abertos neste PE.            ³
		//³OBS: O ADSSERVER nao permite uso da ChkFile() dentro de um Begin Transaction.³
		//³Em outros ambientes, este problema nao ocorre.                               ³
		//³Retornar um array, por exemplo {"SZ1", "SZ2"}                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("FTVDGRVOPEN")
			aFiles := ExecBlock("FTVDGRVOPEN", .F., .F.)
			RPCOpenTables(aFiles)
		EndIf
		
		SL1->(DbSetOrder(9))
		
		While SL1->(DbSeek(xFilial("SL1")+"RX"))
			If ( nPos := ASCAN( aBadRecno, SL1->( Recno() ) ) ) > 0
				While SL1->L1_FILIAL == xFilial("SL1") .AND. SL1->L1_SITUA == "RX" .AND. ;
					( ASCAN( aBadRecno, SL1->( Recno() ) ) > 0 )
					SL1->( DbSkip() )
				End
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o cliente esta alocado para outro usuario , caso esteja coloca  ³
			//³ esse registro na fila novamente,apos cinco tentativas grava o mesmo como ER ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->(DbSetOrder(1))
			If SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))
				If SA1->(Rlock())
					SA1->(MsUnlock())
				Else
					nPos := aScan( aRecFail,{|x| x[1] ==  SL1->(Recno()) })
					If nPos == 0
						aAdd(aRecFail,{ SL1->(Recno()) , 1 } )
					Else
						If aRecFail[nPos][2] > 5
							FTVDGravaErr()
							ConOut( Chr(13) + Chr(10)+"FTVDGrvBatch: "+ STR0079 + aFiliais[ nCount ][1] + "."+STR0146+;		// "Filial " #"Registro alocado,Cliente:"
									SL1->L1_CLIENTE+ STR0147 +SL1->L1_LOJA + STR0148) // #" Loja:"# " a venda sera gravada como 'ER'."
						Else
							aRecFail[nPos][2]++
							Conout(Chr(13) + Chr(10)+"FTVDGrvBatch: "+ STR0079 + aFiliais[ nCount ][1] + "."+STR0146+; // "Filial " #"Registro alocado,Cliente:"
									SL1->L1_CLIENTE + STR0147 + SL1->L1_LOJA + STR0149) // " Loja:"#" tentara depois processar novamente."
						EndIf	
					EndIf	
					SL1->(DbSkip())
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Protejo situação de todos os orcamentos "RX" estarem em aBadRecno, neste    ³
			//³ caso não devo processar o proximo (que eh eof), mas sim abandonar o Loop    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SL1->(Eof()) .OR. SL1->L1_SITUA <> 'RX'
				Exit
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se os itens foram gravados corretamente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lTemReserva := .F.
			SL2->( DbSetOrder( 1 ) )
			If SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe item com Reserva na venda ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM
					If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2"	//RETIRA
						lTemReserva := .T.
						exit
					Endif
					SL2->(DbSkip())					
                End
			Endif
			cEstacao  := SL1->L1_ESTACAO			
			aAreaSL1  := SL1->(GetArea())
			nRecSL1	  := SL1->(Recno())
		
			If lTemReserva
				Begin Transaction 
					bOldError := ErrorBlock( {|x| FTVDVerPedErro(x,lProcessou,aFiliais[nCount][1],nRecSL1) } ) // muda code-block de erro					
					Begin Sequence
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Transforma o orcamento para pedido   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						lProcessou := FTVDPedido(	{} , 2, NIL, .F.,;
										  	   		{} , .T. )
						
						If !lProcessou
							UserException("FTVDGrvBatch: "+ STR0079+ aFiliais[nCount][1] + ". "+STR0137 )// "Filial " ### ". " "Problemas na geração do Pedido"
						EndIf	
						
					End Sequence
					ErrorBlock( bOldError )			

				End Transaction						
			Else
				lProcessou := FTVDGrvTudo(.F.)
			Endif
			
			RestArea(aAreaSL1)
			
			If lProcessou
				If !lTemReserva 
					FTVDProIntVe()
				EndIf
				FTVDFRTProcSZ()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de entrada.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        	If lLJ7051
		            bOldError := ErrorBlock( {|x| FTVDVerIfErro(x) } ) // muda code-block de erro
		            Begin Sequence
			            U_FTVD7051()
		            Recover   
			            Conout(STR0132)//"Nao conformidades na execucao do ponto de entrada LJ7051"
		            End Sequence
		            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		            //³ Restaura rotina de erro anterior³
		            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		            ErrorBlock( bOldError )
	            Endif
				If ( nTimes > 30 ) .OR. ( nIntervalo == nSleep )
					
					If File("LJGR"+cFileName+".FIM")
						
						ConOut("            "+STR0023) 	//"Solicitacao para finalizar gravacao batch atendida..."					

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Somente apaga o arquivo quando existir³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
						FErase("LJGR"+cFileName+".FIM")	
						lExProc := .F.
						Exit
					EndIf
					nTimes := 0
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente apaga o arquivo de orcamentos quando existir³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FTVDxCDelArq( SL1->L1_NUM )
				
				nIntervalo := 0
				nTimes++
				
			Else
			
				FTVDGravaErr()
				ConOut("FTVDGrvBatch: "+ STR0079 + aFiliais[ nCount ][1] + ". "+STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
				AADD(aBadRecno, SL1->(Recno()) )
			EndIf
			
			SL1->(DbSetOrder(9))
		End
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄa¿
		//³Checa se o arquivo existe fora so while do SL1 para apagar quando não existir RX no SL1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÙ
			
		If ( nTimes > 30 ) .OR. ( nIntervalo == nSleep )
			If File("LJGR"+cFileName+".FIM")
				ConOut("            "+STR0023) //"Solicitacao para finalizar gravacao batch atendida..."
				FErase("LJGR"+cFileName+".FIM")
				Exit
			EndIf
			nTimes := 0
		EndIf
		
		nIntervalo := 0
		nTimes++
		aBadRecno  := {}
		
		If lMultFil
			RESET ENVIRONMENT
		Endif	
		
		nIntervalo := nSleep

		If ( nIntervalo > 0 )
			Sleep(nIntervalo)           
		EndIf
		
		If lMultFil
			FClose(nHandle)
			FErase("LJGR"+cFileName+".WRK")
			
			ConOut("            "+STR0075 + cEmp + STR0076 + aFiliais[ nCount ][1]+" - "+STR0024) //""Empresa:" ### " Filial: - Processo de gravacao batch finalizado..."
		Endif	
	Else
		ConOut(Repl("*",40)+Chr(10)+Chr(10))
		ConOut("FTVDGrvBatch: "+STR0075 + cEmp + STR0076 + aFiliais[ nCount ][1])  // "Empresa:" ### " Filial:"
		ConOut("            "+STR0018)  //"Processo de gravacao batch ja estava rodando"
		
		lRetValue := .F.
		Exit
	EndIf
	If nCount < LEN( aFiliais )
		nCount := nCount + 1
	Else
		nCount := 1
	EndIf
End 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processar a transferencia de caixa automatica, se necessario  ³      
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV("MV_LJTRANS",,.F.)           
	If FindFunction("LjVerTrans")
		LjVerTrans() 
	Endif
Endif

If !lMultFil .OR. !lExProc
	RESET ENVIRONMENT
Endif	

FClose(nHandle)
FErase("LJGR"+cFileName+".WRK")

Return ( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDGrvStart³ Autor ³ Vendas Clientes     ³ Data ³ 22/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inicia o processo batch de gravacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Front Loja / Siga Loja                                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvStart()

StartJob("FTVDGrvBatch",GetEnvServer(),.F.,cEmpAnt,cFilAnt)

MsgInfo(STR0025)   //"Gravação batch iniciada com sucesso!"

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDGrvEnd| Autor ³ Vendas Clientes       ³ Data ³ 22/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Finaliza o processo batch de gravacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Front Loja / Siga Loja                                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvEnd()
Local nHandle := fCreate("LJGR"+cEmpAnt+cFilAnt+".FIM")

If nHandle == -1
	MsgAlert(STR0026) //"Não consegui criar o arquivo LJGRV.FIM para finalizar a gravação batch."
	Return (.F.)
EndIf

fWrite(nHandle,STR0027)  //"Finaliza Gravacao Batch"
fClose(nHandle)
ConOut("FTVDGrvBatch: "+STR0075+cEmpAnt+STR0076+cFilAnt)  // "Empresa:" ### " Filial:"
ConOut("            "+STR0028) //"Recebida solicitacao para finalizar gravacao batch..."
MsgInfo(STR0029) //"Solicitação para finalizar gravacao batch enviada com sucesso ao server!"

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDGrvSB3  ³ Autor ³ Vendas Clientes     ³ Data ³03/07/01    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza demanda ao finalizar a venda.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010, LOJA220, FRTA010                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvSB3()

Local cMes                    // Nome do campo a ser atualizado, de acordo com o mes da venda
Local lInclui	 := .F.      // Verifica se é inclusao ou alteracao.
Local nVezes     := 0        // Controla a quantidade de tentativas para lock do registro, 10 vezes
Local lExitLoop  := .F.     // Controla se sai do loop de tentativas de lock

If !(SD2->D2_TIPO $ "DB")
	cMes := "B3_Q"+StrZero(Month(SD2->D2_EMISSAO),2)
	DbSelectArea("SB3")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o produto no SB3³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !DbSeek( xFilial("SB3")+SD2->D2_COD)
		lInclui := .T.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente grava o registro se o RecLock retornar True.³
	//³Caso contrario gera um log.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lInclui
		While nVezes <= 10 .AND. !lExitLoop
			If SB3->(Rlock())
				SB3->(MsUnlock())
				nVezes     := 0
				lExitLoop  := .T.
			Else
			   nVezes++
			   Sleep(1000)
			EndIf
		End
	EndIf
	
	If nVezes == 0 .AND. RecLock("SB3",lInclui)
		REPLACE SB3->B3_FILIAL WITH xFilial("SB3")
		REPLACE SB3->B3_COD    WITH SD2->D2_COD
		If SD2->D2_TES <= "500"
			&(cMes) := &(cMes) - SD2->D2_QUANT
		Else
			&(cMes) := &(cMes) + SD2->D2_QUANT
		EndIf
		REPLACE  SB3->B3_MES WITH SD2->D2_EMISSAO
		dbCommit()
		MsUnlock()                    
	Else                                           
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando nao conseguir locar o registro gera esta mensagem no server.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ConOut("Impossible lock on file"  ;
			 + " Data/Hora:"+ DTOC(Date()) + "/" + Time() ; 	
			 + " Funcao: FTVDGrvSB3" ;
			 + " Produto:" + SD2->D2_COD ;
			 + " Record:" + AllTrim(Str(Recno())) ; 
			 + ".")
			//			 + " Alias:" + cAlias ;
	EndIf                           
	
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVD010ReservaºAutor³ Vendas Clientes  º Data ³  29/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta de estoques por loja.                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVD010Reserva()
Local oOk 			:= LoadBitmap(GetResources(), "LBOK")
Local oNo 			:= LoadBitmap(GetResources(), "LBNO")
Local oWhite		:= LoadBitmap(GetResources(), "BR_BRANCO")
Local oTodasLojas
Local oTodosProds
Local oEstoque
Local oFntListBox

Local aLojas 		:= {}
Local aProdutos 	:= {}
Local aProds 		:= {}
Local aEstoque 		:= {}
Local aEstAux 		:= {}
Local aReserva		:= {}
Local aAlmox		:= {}
Local aRetorno		:= {}

Local lContinua 	:= .F.
Local lTodasLojas   := .F.
Local lTodosProds  	:= .F.
Local lReserva 		

Local cLojaLocal 	:= ""
Local cClientePad	:= Padr(SuperGetMV("MV_CLIPAD"),TamSx3("A1_COD")[1])+SuperGetMV("MV_LOJAPAD")

Local nPosCodProd 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="L2_PRODUTO"})
Local nPosDescPro 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="L2_DESCRI"})
Local nPosQuant 	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="L2_QUANT"})
Local nPosReserva  	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="L2_RESERVA"})
Local nPosLojaRes  	:= aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="L2_LOJARES"})
Local nTamL2_ITEM	:= TamSX3("L2_ITEM")[1]
Local i,x,z	 		:= 0
Local nQuant 		:= 0
Local nLinha 		:= 0
Local lFTVDPRDRES		:= ExistBlock("FTVDPRDRES") 
Local lFTVDPRDREST	:= ExistTemplate("FTVDPRDRES")//Variavel utilizada por Templates
Local aFTVDPRDRES		:= {}  	// Retorno do P.E. FTVDPRDRES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para tratamento do codigo e descricao do produto             ³
//³ Retorno a posicao da aCols que contem o codigo e a descricao do produto       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVDPRDREST
	aFTVDPRDRES := ExecTemplate("FTVDPRDRES",.F.,.F.,{nPosCodProd,nPosDescPro} )
	If ValType(aFTVDPRDRES) == "A" .AND. Len(aFTVDPRDRES) >= 2
		nPosCodProd	:= aFTVDPRDRES[1]
		nPosDescPro	:= aFTVDPRDRES[2]
	EndIf
EndIf

If lFTVDPRDRES
	aFTVDPRDRES := ExecBlock("FTVDPRDRES",.F.,.F.,{nPosCodProd,nPosDescPro} )
	If ValType(aFTVDPRDRES) == "A" .AND. Len(aFTVDPRDRES) >= 2
		nPosCodProd	:= aFTVDPRDRES[1]
		nPosDescPro	:= aFTVDPRDRES[2]
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega o codigo da loja local               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SLJ")
DbSetOrder(3)
If DbSeek(xFilial("SLJ")+SM0->M0_CODIGO+FWGETCODFILIAL)
	cLojaLocal := SLJ->LJ_CODIGO
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pede para o usuario escolher as lojas para ver o estoque  ³
//³Varre o cadastro de Identificacao de lojas                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSetOrder(2)
DbSeek(xFilial("SLJ"))
While !Eof() .AND. xFilial("SLJ") == SLJ->LJ_FILIAL
	aAdd(aLojas,{.F., SLJ->LJ_NOME, SLJ->LJ_CODIGO})
	DbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o array para o usuario escolher os produtos                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:=1 to Len(aCols)
	If !aCols[i][Len(aCols[i])] .AND. Empty(aCols[i][nPosReserva]) .AND. !Empty(aCols[i][nPosCodProd])
		aAdd(aProdutos,{.F.,aCols[i][nPosCodProd],aCols[i][nPosDescPro],aCols[i][nPosquant],StrZero(i,nTamL2_ITEM,0)})
	EndIf
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta tela para o usuário escolher a(s) loja(s) e os produtos             ³
//³que deseja consultar o estoque                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aProdutos)
	If SA1->A1_COD+SA1->A1_LOJA == cClientePad
		MsgStop(STR0031)	// "Não é permitido fazer reserva para o cliente padrão."
	Else
	
		DEFINE FONT oFntListBox	NAME "Courier New"
		DEFINE MSDIALOG oDlgConsulta TITLE STR0032 FROM 0,0 TO 300,490 PIXEL OF GetWndDEFAULT()  // "Consulta de Estoques / Identificação da Loja"
		
		@ 08,08 LISTBOX oLojas FIELDS HEADER "",STR0033 FIELDSIZES 14,130 SIZE 230,55 PIXEL FONT oFntListBox OF oDlgConsulta	// "Loja"
		oLojas:SetArray(aLojas)
		oLojas:bLDblClick := {|| (aLojas[oLojas:nAt,1] := !aLojas[oLojas:nAt,1]) }
		oLojas:bLine := {|| {If(aLojas[oLojas:nAt,1],oOk,oNo),aLojas[oLojas:nAt,2] }}
		
		@ 65,12 CHECKBOX oTodasLojas VAR lTodasLojas PROMPT STR0034 SIZE 53,8 PIXEL OF oDlgConsulta;	//"Selecionar Todas"
		ON CHANGE {|| aEval(aLojas,{|x| x[1]:= lTodasLojas }),oLojas:Refresh() }
		
		@ 75,08 LISTBOX oProdutos FIELDS HEADER "",STR0035,STR0036,STR0037 FIELDSIZES 14,40,123,40 SIZE 230,55 PIXEL FONT oFntListBox OF oDlgConsulta // "Codigo","Descrição","Quantidade"
		oProdutos:SetArray(aProdutos)
		oProdutos:bLDblClick := {|| (aProdutos[oProdutos:nAt,1] := !aProdutos[oProdutos:nAt,1])}
		oProdutos:bLine := {|| {If(aProdutos[oProdutos:nAt,1],oOk,oNo),;
		aProdutos[oProdutos:nAt,2],aProdutos[oProdutos:nAt,3],;
		Transform(aProdutos[oProdutos:nAt,4],PesqPict("SL2","L2_QUANT")) }}
		
		@ 133,12 CHECKBOX oTodosProds VAR lTodosProds PROMPT STR0038 SIZE 53,8 PIXEL OF oDlgConsulta; //"Selecionar Todos"
		ON CHANGE {|| aEval(aProdutos,{|x| x[1]:= lTodosProds }),oProdutos:Refresh() }
		
		DEFINE SBUTTON FROM 133, 180 TYPE 1 ACTION (lContinua:=.T.,oDlgConsulta:End()) ENABLE PIXEL OF oDlgConsulta
		DEFINE SBUTTON FROM 133, 210 TYPE 2 ACTION oDlgConsulta:End() ENABLE PIXEL OF oDlgConsulta
		
		ACTIVATE MSDIALOG oDlgConsulta CENTERED
	EndIf	
Else
	MsgInfo(STR0039) // "Não foi digitado nenhum produto."
EndIf

If lContinua .AND. aScan(aLojas,{|x| x[1]})==0 
	MsgStop(STR0040) // "Não foi selecionada nenhuma loja para consulta"
	lContinua := .F.
EndIf
If lContinua .AND. aScan(aProdutos,{|x| x[1]})==0
	MsgStop(STR0041) // "Não foi selecionado nenhum produto para consulta"
	lContinua := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do array aEstoque                                          ³
//³(Utilizada para mostrar os saldos dos estoques das outras lojas)     ³
//³                                                                     ³
//³aEstoque[1]-True ou False (para o ListBox)                           ³
//³aEstoque[2]-Codigo da Loja                                           ³
//³aEstoque[3]-Nome da Loja                                             ³
//³aEstoque[4]-Codigo do Produto                                        ³
//³aEstoque[5]-Array com a qtd em Estoque                               ³
//³            [1]-Local                                                ³
//³            [2]-Qtde Estoque                                         ³
//³aEstoque[6]-Quantidade a Reservar                                    ³
//³aEstoque[7]-Texto para ser mostrado no ListBox                       ³
//³aEstoque[8]-Item do produto.                                         ³
//³aEstoque[9]-Armazem                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstoque := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estabelece uma comunicação via RPC com os outros servidores para³
//³consultar o estoque das lojas                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aProds := {}
If lContinua
	aEval(aProdutos,{|x| If(x[1],aAdd(aProds,{x[2],x[5]}),NIL) })
	DbSelectArea("SLJ")
	DbSetOrder(1)
	For i:=1 to Len(aLojas)
		aEstAux := {}
		If aLojas[i][1] .AND. DbSeek(xFilial("SLJ")+aLojas[i][3])
			aAlmox := Lj080Local(AllTrim(SLJ->LJ_LOCAL),2)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Chama a função para conexão com as lojas               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LjMsgRun( STR0042+AllTrim(aLojas[i][2])+".",,; // "Aguarde ... Consutando loja "
			{|| aEstAux := FTVDRpcConsulta( AllTrim(SLJ->LJ_RPCSRV), Val(AllTrim(SLJ->LJ_RPCPORT)), AllTrim(SLJ->LJ_RPCENV),;
			SLJ->LJ_RPCEMP, SLJ->LJ_RPCFIL, aProds, AllTrim(aLojas[i][2]),aAlmox ) } )
		
			If !Empty(aEstAux)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Alimenta o array aEstoque para montar o ListBox                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    aAdd(aEstoque,{.F.,aLojas[i][3],aLojas[i][2],"",0,0,aLojas[i][2]})
				For x:=1 to Len(aEstAux)
					For z:= 1 To Len(aEstAux[x][2])
						cArmazem 	:= aEstAux[x][2][z][1]
						nQuant 		:= aEstAux[x][2][z][2]
						aAdd(aEstoque, {.F.,;
	  									aLojas[i][3],;
										aLojas[i][2],;
										aEstAux[x][1],;
										aEstAux[x][2],;
										aProdutos[aScan(aProdutos,{|z| z[2]==aEstAux[x][1]})][4],;
										Space(5)+aEstAux[x][1]+' '+SubStr(Posicione("SB1",1,xFilial("SB1")+aEstAux[x][1],"B1_DESC"),1,25)+" "+cArmazem+"  "+Transform(nQuant,PesqPict("SB2","B2_QATU")),;
										aEstAux[x][3],;
										cArmazem})
					Next z
				Next x
			Else
				//"Não foi possível efetuar comunicação com XXXXXX
				//"Verifique a Identificação de Lojas")
				MsgStop( STR0093 + aLojas[i][2] + Chr(13) + Chr(10) + STR0094 )
			EndIf
		EndIf
	Next i                        
EndIf

lReserva := .F.
If !Empty(aEstoque)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a tela com o Resultado da consulta do estoque para          ³
	//³o usuario escolher a reserva                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgEstoque TITLE STR0043 FROM 0,0 TO 300,530 PIXEL OF GetWndDEFAULT() // "Consulta de Estoques"

	@ 08,08 LISTBOX oEstoque FIELDS HEADER "",STR0044 FIELDSIZES 14,100 SIZE 250,118 PIXEL FONT oFntListBox OF oDlgEstoque  // "Loja Codigo          Descrição                Local      Saldo"
	oEstoque:SetArray(aEstoque)
	oEstoque:bLine      := {|| { If( Empty(aEstoque[oEstoque:nAt][4]),oWhite,If(aEstoque[oEstoque:nAt,1],oOk,oNo)),;
								aEstoque[oEstoque:nAt,7] }}
	oEstoque:bLDblClick := {|| If(!Empty(aEstoque[oEstoque:nAt][4]),aEstoque[oEstoque:nAt,1]:=!aEstoque[oEstoque:nAt,1],),;
								oEstoque:Refresh() }

	@ 133,180 BUTTON STR0045 PIXEL SIZE 32,14 ACTION (lReserva:=.T.,oDlgEstoque:End()) OF oDlgEstoque // "Reserva"
	@ 133,215 BUTTON STR0061 PIXEL SIZE 32,14 ACTION (lContinua:=.F.,oDlgEstoque:End()) OF oDlgEstoque //"Cancelar"
	
	ACTIVATE MSDIALOG oDlgEstoque CENTERED

EndIf                                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e para efetuar a reserva                                 ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³Estrutura do array aReserva                                          ³
//³aReserva[1]-Codigo da Loja                                           ³
//³aReserva[2]-Codigo do Produto                                        ³
//³aReserva[3]-Quantidade a Reservar                                    ³
//³aReserva[4]-Array. Contendo:                                         ³
//³            [1]-Local                                                ³
//³            [2]-Quantidade em estoque                                ³
//³aReserva[6]-Armazem                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aReserva := {}
If lReserva
    For i:=1 to len(aEstoque)
    	If aEstoque[i][1] .AND. !Empty(aEstoque[i][4])
    		nQuant := 0
    		aEval( aEstoque[i][5],{|z| nQuant+=z[2] })
    		If nQuant >= aEstoque[i][6]
		    	aAdd(aReserva,{aEstoque[i][2],aEstoque[i][4],aEstoque[i][6],aEstoque[i][5],aEstoque[i][8],aEstoque[i][9]})
		    Else
				// "A reserva não pode ser efetuada."
				// "Ultrapassou o limite em estoque"
				// "Produto XXXXX"
	    		MsgStop(STR0048 +Chr(13)+Chr(10)+ STR0090 +Chr(13)+ Chr(10)+  STR0058 + ": " + aEstoque[i][4]) 
		    EndIf
    	EndIf
    Next i
    If !Empty(aReserva)

		LjMsgRun(STR0046,,; // "Aguarde ... Efetuando a reserva."
		{|| aRetorno := FTVDRpcReserva(aReserva) })
		
		lRetorno := !Empty(aRetorno)
		
		If lRetorno
			MsgInfo(STR0047) // "A reserva foi efetuada com sucesso."
		Else
			MsgStop(STR0048) // "A reserva não pode ser efetuada."
			lReserva := .F.
		EndIf		
	Else
		lReserva := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o numero da reserva no aCols. Explode os produtos                ³
//³no aCols se necessario dividir em mais de um armazem                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lReserva
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols com o numero da reserva          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For x:=1 to Len(aRetorno)
    	nLinha := Val(aRetorno[x][6])
        aCols[nLinha][nPosQuant]	:= aRetorno[x][3]
        aCols[nLinha][nPosReserva]	:= aRetorno[x][1]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a reserva foi feita na loja local não grava o numero no aCols     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If cLojaLocal <> aRetorno[x][5]
	        aCols[nLinha][nPosLojaRes]	:= aRetorno[x][5]
	 	EndIf
    Next x
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Trava as alteracoes no aCols para nao dar diferenca no pedido gerado na    ³
	//³ outra loja                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGet:Refresh()

EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRpcConsultaºAutor³ Vendas Clientes º Data ³  06/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a conecao RPC com o servidor para consultar o saldo     º±±
±±º          ³em estoque.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRpcConsulta( cRPCServer , nRPCPort , cRPCEnv  , cRPCEmp , ;
                        cRPCFilial , aProdutos, cNomeLoja, aLocal  )

Local aRetorno := {}
Local oServer

ConOut(STR0049+cRPCServer) // "Tentando estabelecer comunicacao com o Server "

oServer := TRPC():New( cRPCEnv )
If oServer:Connect( cRpcServer, nRPCPort )
	oServer:CallProc("RPCSetType", 3 )
	oServer:CallProc("RPCSetEnv", cRPCEmp, cRPCFilial,,,,, {'SB2','SBF','SBE','SDC','SDB','SDA','SB8'})

	ConOut(STR0050+cRPCServer+ STR0051 + AllTrim(cNomeLoja)) // "Conexao estabelecida com o servidor " / " Loja "
	aRetorno := oServer:CallProc("FTVDRpcEstoque", aProdutos, aLocal )

	oServer:CallProc( 'DbCloseAll' )
	oServer:Disconnect()
Else
	ConOut(STR0052+cRPCServer+ STR0051 + AllTrim(cNomeLoja)) // "Nao foi possivel estabelecer conexao com o servidor" / " Loja "
EndIf

Return (aRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRpcEstoqueºAutor³ Vendas Clientes  º Data ³  31/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica o saldo em Estoque produto solicitado nos locais   º±±
±±º          ³indicados pelo array aLocal                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³aValores := FTVDRpcEstoque( aProdutos, aLocal )             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aProduto - array contendo os codigos dos produtos a         º±±
±±º          ³           pesquisar l                                      º±±
±±º          ³aLocal - array contendo os locais a pesquisar o estoque     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Array contendo os valores.                                  º±±
±±º          ³[1] - Codigo do produto                                     º±±
±±º          ³[2] - Saldo Disponivel                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRpcEstoque( aProdutos,aLocal )
Local nY
Local nX
Local aRet   := {}
Local aQuant := {}

DbSelectArea("SB2")
DbSetOrder(1)
For nX := 1 to Len(aProdutos)
	aQuant := {}
	For nY := 1 to Len(aLocal)
		If DbSeek(xFilial("SB2")+aProdutos[nX][1]+aLocal[nY])
			nQuant := SB2->B2_QATU - SB2->B2_RESERVA
			aAdd(aQuant,{SB2->B2_LOCAL, nQuant} )
		EndIf
	Next nY
	aAdd( aRet, {aProdutos[nX][1],aQuant,aProdutos[nX][2]} )
Next nX

Return (aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRpcReservaºAutor³ Vendas Clientes  º Data ³  20/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a(s) reserva(s) na(s) loja(s) selecionada(s)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³FTVDRpcReserva( aReserva )                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aReserva[1]-Codigo da Loja                                  º±±
±±º          ³aReserva[2]-Codigo do Produto                               º±±
±±º          ³aReserva[3]-Quantidade a Reservar                           º±±
±±º          ³aReserva[4]-Array. Contendo:                                º±±
±±º          ³            [1]-Local                                       º±±
±±º          ³            [2]-Qtde em estoque                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³aRetorno[1]-Numero da Reserva                               º±±
±±º          ³aRetorno[2]-Codigo do Produto                               º±±
±±º          ³aRetorno[3]-Quantidade Reservada                            º±±
±±º          ³aRetorno[4]-Armazem em que foi reservado                    º±±
±±º          ³aRetorno[5]-Numero da loja onde foi feita a reserva         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRpcReserva( aReserva )
Local oServer
Local cRpcServer
Local cRPCEnv
Local cRPCEmp
Local cRPCFilial
Local cNumero 		:= ""
Local cProduto
Local cLocal
Local cLojaAnt
Local cItem

Local aArea 		:= GetArea()				
Local aOperacao 	:= {}
Local aLote 		:= {}
Local aRetorno 		:= {}
Local aHeaderAux	:= {}
Local aColsAux		:= {}
Local aRetReserva	:= {}
Local aCliente 		:= {}

Local nRPCPort
Local nUso	 		:= 0
Local nQuant
Local nX
Local nReserva	 	:= 0
Local nDiasReserva  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array com aHeader e aCols somente com os dados necessarios para a ³
//³ rotina de reserva                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeaderAux := {}
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("C0_VALIDA ")
		nUso++
		AADD(aHeaderAux,{ 	TRIM(X3Titulo())	, SX3->X3_CAMPO	,	SX3->X3_PICTURE	, SX3->X3_TAMANHO	,;
							SX3->X3_DECIMAL		, SX3->X3_VALID	,	SX3->X3_USADO	, SX3->X3_TIPO		,;
							SX3->X3_ARQUIVO		, SX3->X3_CONTEXT }	)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o array aCliente com os dados do SA1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
For nX := 1 to FCount()
	aAdd(aCliente,{Field(nX),FieldGet(nX)})
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa as variaveis da acols                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAux := Array(nUso+1)
aColsAux[1] := dDataBase
aColsAux[nUso+1] := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Configura as variaveis para fazer a reserva                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOperacao := {1,"LJ",SA1->A1_COD,cUserName,xFilial("SC0")}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca o array aReserva em ordem de codigo de lojas              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSort(aReserva,,,{|a,b| a[1]<b[1] })

nX := 1
DbSelectArea("SLJ")
DbSetOrder(1)
While nX <= Len(aReserva)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona a loja para pegar a configuracao do servidor        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSeek(xFilial("SLJ")+aReserva[nX][1])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a loja não permitir reserva (LJ_RESERVA=="2")    ³
	//³avisa e pula para a proxima                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If SLJ->LJ_RESERVA == "2"
		// "Não será possível efetuar reserva na loja " # "Verifique a Identificação de Lojas" # "Atenção"
		MsgStop( STR0104 + aReserva[nX][1] + CHR(13) + CHR(10) + STR0094, STR0089)
		nX++
		Loop    
    EndIf
    cRpcServer		:= AllTrim(SLJ->LJ_RPCSRV)
    nRPCPort		:= Val(AllTrim(SLJ->LJ_RPCPORT))
    cRPCEnv 		:= AllTrim(SLJ->LJ_RPCENV)
    cRPCEmp 		:= SLJ->LJ_RPCEMP
    cRPCFilial 		:= SLJ->LJ_RPCFIL
    cNomeLoja 		:= AllTrim(SLJ->LJ_NOME)
    cLojaAnt 		:= aReserva[nX][1]
    nDiasReserva 	:= SLJ->LJ_DIASRES
    aColsAux[1]		+= nDiasReserva

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Estabelece comunicação RPC com o Server                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oServer := TRPC():New( cRPCEnv )
	If oServer:Connect( cRpcServer, nRPCPort )
		oServer:CallProc("RPCSetType", 3 )
		If oServer:CallProc("RPCSetEnv", cRPCEmp, cRPCFilial,,,,, {'SB2','SC0','SBF','SBE','SDC','SDB','SDA','SB8'})
			cLojaAnt := aReserva[nX][1]
			While (nX <= Len(aReserva)) .AND. (cLojaAnt == aReserva[nX][1])
				nReserva := aReserva[nX][3]
				cProduto   := aReserva[nX][2]
				cLocal     := aReserva[nX][6]
				cItem      := aReserva[nX][5]
				aLote := {GDFieldGet("L2_NLOTE"		, Val(cItem)),;
						  GDFieldGet("L2_LOTECTL"	, Val(cItem)),;
						  GDFieldGet("L2_LOCALIZ"	, Val(cItem)),;
						  GDFieldGet("L2_NSERIE"	, Val(cItem))}

				aRetorno := oServer:CallProc("VDRpcIncRes",aOperacao,cNumero,cProduto,cLocal,nReserva,aLote,aHeaderAux,aColsAux,aCliente)
				If ValType(aRetorno) == "A"
					If aRetorno[1]
						ConOut(STR0053+cRPCServer+STR0051+cNomeLoja) // "A reserva foi concluida no Server " / " Loja "
						aAdd(aRetReserva,{aRetorno[2],cProduto,nReserva,cLocal,aReserva[nX][1],cItem})
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza o L2_LOCAL com o que foi reservado³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						GDFieldPut("L2_LOCAL", cLocal, Val(cItem))
					Else
						ConOut(STR0054+cRPCServer+STR0051+cNomeLoja)  // "A reserva nao pode ser efetuada no Server "  / " Loja "
					EndIf
				EndIf
				nX++ 
			End
		Else
			MsgStop( STR0095+cRPCEmp+STR0096+cRPCFilial+CHR(13)+CHR(10)+STR0094 , STR0089 )//"Problemas ao selecionar a empresa "//" e a Filial "
		EndIf   
		oServer:CallProc( 'DbCloseAll' )
		oServer:Disconnect()
	Else
		MsgStop( STR0093 + SLJ->LJ_NOME + CHR(13) + CHR(10) + STR0094,STR0089)
	EndIf
End

RestArea(aArea)

Return (aRetReserva)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³  VDRpcIncRes ºAutor³ Vendas Clientes  º Data ³  17/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a reserva                                               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VDRpcIncRes( aOperacao , cNumero , cProduto  , cLocal  , ; 
                      nQuant    , aLote   , aHeaderAux, aColsAux, ;
                      aCliente  )

Local lRet
Local nPosCGC	:= aScan(aCliente,{|z| AllTrim(Upper(z[1]))=="A1_CGC" })
Local nPosCod	:= aScan(aCliente,{|z| AllTrim(Upper(z[1]))=="A1_COD" })
Local nPosLoja	:= aScan(aCliente,{|z| AllTrim(Upper(z[1]))=="A1_LOJA" })
Local cCGC
Local nX 
Local nSaveSx8  := GetSx8Len()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o cliente já existe na base de dados. Caso contrario cria un novo registro.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCGC := aCliente[nPosCGC][2]
DbSelectArea("SA1")
DbSetOrder(3)
If !(DbSeek(xFilial("SA1")+cCGC))
	DbSetOrder(1)
	aCliente[nPosCod][2] := GetSx8Num("SA1","A1_COD")
	aCliente[nPosLoja][2] := "01"
	While (GetSX8Len() > nSaveSx8)
		ConfirmSx8()
	End
	RecLock("SA1",.T.)
	For nX := 1 To Len(aCliente)
		FieldPut(FieldPos(aCliente[nX][1]),aCliente[nX][2])
	Next nX
	MsUnlock()
EndIf

aOperacao[3] := aCliente[nPosCod][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega um numero de reserva                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumero := GetSx8Num("SC0","C0_NUM")
While (GetSX8Len() > nSaveSx8)
	ConfirmSx8()
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a Reserva  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := a430Reserv(aOperacao	, cNumero	, cProduto	, cLocal, ;
					nQuant		, aLote		, aHeaderAux, aColsAux )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vincula a reserva ao orçamento para que nao seja manipulada   ³
//³ pelo programa Controle de Reservas (MATA340).                 ³
//³ Procedimento tambem utilizado para amarracoes entre pedidos   ³
//³ (SC6) e reservas (SC0) no modulo de faturamento               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SC0->C0_QUANT  -= nQuant
SC0->C0_QTDPED += nQuant
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ


Return {lRet,cNumero}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTipoRes ºAutor³ Vendas Clientes    º Data ³  17/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o tipo da Reserva.                                   º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTipoRes()
Local oTipoReserva
Local oCheck1
Local nCheck := 1

DEFINE MSDIALOG oTipoReserva TITLE STR0045 FROM 0,0 TO 130,300 PIXEL OF GetWndDEFAULT() // "Reserva"

@ 10,10 RADIO oCheck1 VAR nCheck 3D SIZE 130,10 PROMPT;
		STR0109,;                       //"Buscar produto na Outra Loja"
		STR0110,;                       //"Outra Loja Entrega"
		STR0111 OF oTipoReserva PIXEL   //"Transferência da outra Loja para esta Loja"

DEFINE SBUTTON FROM 45, 90 TYPE 1 ACTION oTipoReserva:End() ENABLE PIXEL OF oTipoReserva
DEFINE SBUTTON FROM 45, 120 TYPE 2 ACTION (nCheck:=0, oTipoReserva:End()) ENABLE PIXEL OF oTipoReserva

ACTIVATE DIALOG oTipoReserva CENTERED

Return (nCheck)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDECancRes ºAutor  ³ Vendas Clientes º Data ³  17/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o cancelamento das reservas.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aReserva[1]-Numero da Reserva                               º±±
±±º          ³aReserva[2]-Codigo da Loja                                  º±±
±±º          ³aReserva[3]-Codigo do Produto                               º±±
±±º          ³aReserva[4]-Local (Armazem)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³lRet - Conseguiu ou nao fazer a reserva                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDECancRes( aReserva )
Local oServer 
Local cRpcServer
Local nRPCPort 
Local cRPCEnv 
Local cRPCEmp 
Local cRPCFilial 
Local cNomeLoja 
Local aArea 		:= GetArea()
Local x 			:= 0
Local aOperacao 	:= {3,"LJ","",cUserName,xFilial("SC0")}
Local aLote 	    := {"","","",""}
Local cNumero
Local cProduto
Local cLocal
Local cLojaAnt
Local lCancela 		:= .F.
Local lTudoOk       := .F.
Local lCancelRes    := .F.
Local aRetorno		:= {}
Local lConectRPC	:= .F. 
Local lRet          := .T. 
Local lFilCor		:= .F.
           
If Len(aReserva) == 0 
	lRet := .F. 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coloca o array em ordem de lojas                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSort(aReserva,,,{|a,b| a[2]<b[2]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre o array de reservas e faz o cancelamento                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SLJ")
DbSetOrder(1)
x := 1
While x <= Len(aReserva)
If DbSeek(xFilial("SLJ")+aReserva[x][2])
		cRpcServer 	:= AllTrim(SLJ->LJ_RPCSRV)
		nRPCPort	:= Val(AllTrim(SLJ->LJ_RPCPORT))
		cRPCEnv 	:= AllTrim(SLJ->LJ_RPCENV)
		cRPCEmp 	:= SLJ->LJ_RPCEMP
		cRPCFilial 	:= SLJ->LJ_RPCFIL
		cNomeLoja 	:= AllTrim(SLJ->LJ_NOME)
		cLojaAnt 	:= aReserva[x][2]	
		
		// Verifica se eh a mesma filial corrente
        lFilCor		:= AllTrim(cRPCEmp + cRPCFilial) == AllTrim(cEmpAnt + cFilAnt)                     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando Utilizar Conexão RPC(Emp/Filial diferente da atual), verifica cadastro Identif. de Loja ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If !lFilCor .AND. (Empty(cRpcServer) .OR. Empty(nRPCPort) .OR. Empty(cRPCEnv))	    
            lCancela := .T. 
      	Else
      	    lCancela := .F.
        EndIf
		
		If !lCancela
		If Len( aReserva[x] ) > 4
			aLote       := {aReserva[x][5],;
							aReserva[x][6],;
							aReserva[x][7],;
							aReserva[x][8]}
		EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando (Emp/Filial diferente da atual), estabelece comunicação RPC ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	        If !lFilCor 
		        lConectRPC	:= .F.
		oServer := TRPC():New( cRPCEnv )
		If oServer:Connect( cRpcServer, nRPCPort )
					lTudoOk := .T.
			oServer:CallProc("RPCSetType", 3 )
			oServer:CallProc("RPCSetEnv", cRPCEmp, cRPCFilial,,,,, {'SB2','SC0','SBF','SBE','SDC','SDB','SDA','SB8'})
					lConectRPC  := .T.		// Conexao estabelecida
				Else
					lCancela 	:= .T.    
					lRet        := .F.
					lTudoOk 	:= .F.
	            EndIf
	        EndIf   

			cLojaAnt := aReserva[x][2]
			While (x <= Len(aReserva)) .AND. (aReserva[x][2] == cLojaAnt)
				cNumero		:= aReserva[x][1]
				cProduto	:= aReserva[x][3]
				cLocal		:= aReserva[x][4]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Volta o valor da quantidade de reserva em pedido (orcamento)  ³
				//³ para que a reserva possa ser cancelada                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SC0->(DbSetOrder(1))	// C0_FILIAL+C0_NUM+C0_PRODUTO+C0_LOCAL
				If LjNfPafEcf(SM0->M0_CGC) 
					cRPCFilial := xFilial("SC0")				
				EndIf
				If SC0->(DbSeek(cRPCFilial+cNumero+cProduto+cLocal ))
					SC0->(RecLock("SC0",.F.))
					REPLACE SC0->C0_QUANT  WITH SC0->C0_QUANT  + SC0->C0_QTDPED
					REPLACE SC0->C0_QTDPED WITH SC0->C0_QTDPED - SC0->C0_QUANT
					SC0->(MsUnlock())
				EndIf 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz o cancelamento da reserva   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	            If !lFilCor 
	            	If lConectRPC
						lCancelRes := oServer:CallProc("a430Reserv",aOperacao,cNumero,cProduto,cLocal,0,aLote,{},{})
					Else 
						ConOut(STR0055+cRPCServer+STR0051+ AllTrim(cNomeLoja))  // "Nao foi possivel efetuar o cancelamento da reserva no servidor "  / " Loja "	
					EndIf	
				Else
					lCancelRes := a430Reserv(aOperacao,cNumero,cProduto,cLocal,0,aLote,{},{})
				EndIf           
				
				If (lCancelRes == Nil) .OR. !lCancelRes
					lRet := .F.
				EndIf				
				
				x++			    
			End  
			             
	  		If !lFilCor .AND. lConectRPC
				oServer:CallProc( 'DbCloseAll' )
				oServer:Disconnect()
			EndIf
	 	Else                                                                                   
			lRet := .F.
	 		Alert(STR0145)  //"Campos referentes a configuração de RPC não preenchidos corretamentes "
	 	    Exit
	 	EndIf
	Else
		lRet := .F.
	EndIf
End

If ExistBlock( "FTVDECancRes" ) .AND. lRet
	ExecBlock( "FTVDECancRes" , .F., .F., aReserva )
EndIf

RestArea(aArea)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDEConsRes ºAutor³ Vendas Clientes   º Data ³  27/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a consulta e ou o cancelamento das reservas em       º±±
±±º          ³outras lojas                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDEConsRes()
Local oOk 			:= LoadBitmap(GetResources(), "LBOK")
Local oNo 			:= LoadBitmap(GetResources(), "LBNO")
Local oServer 
Local oConsulta
Local oFntListBox

Local cClientePad	:= Padr(SuperGetMV("MV_CLIPAD"),TamSx3("A1_COD")[1])+SuperGetMV("MV_LOJAPAD")
Local cRpcServer 	:= AllTrim(SLJ->LJ_RPCSRV)
Local cRPCEnv 		
Local cRPCEmp 		
Local cRPCFilial	
Local cNomeLoja		
Local cCodigoLoja
Local cCliente

Local nRPCPort 		
Local nX

Local lCancelar		:= .F.

Local aLocal 		:= {}
Local aReservas 	:= {}                   
Local aConsulta		:= {}


DEFINE FONT oFntListBox	NAME "Courier New"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Não faz a consulta se for cliente padrão ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SA1->A1_COD+SA1->A1_LOJA == cClientePad
	MsgStop(STR0056) // "Não é permitido efetuar / consultar reservas para o cliente padrão."
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varre o cadastro de lojas para verificar as reservas pendentes e ³
	//³tenta estabelecer comunicacao com as lojas para verificar as     ³
	//³reservas.                                                        ³
	//³(So ira checar as lojas que permitem reservas - LJ_RESERVA="1")  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SLJ")
	DbSetOrder(2)
	DbSeek(xFilial("SLJ"))
	While !Eof() .AND. xFilial("SLJ") == SLJ->LJ_FILIAL
		If SLJ->LJ_RESERVA == "1"
			aLocal := lj080Local(SLJ->LJ_LOCAL,2)
			cRpcServer 	:= AllTrim(SLJ->LJ_RPCSRV)
			nRPCPort 	:= Val(AllTrim(SLJ->LJ_RPCPORT))
			cRPCEnv 	:= AllTrim(SLJ->LJ_RPCENV)
			cRPCEmp 	:= SLJ->LJ_RPCEMP
			cRPCFilial	:= SLJ->LJ_RPCFIL			
			cNomeLoja 	:= AllTrim(SLJ->LJ_NOME) 
			cCodigoLoja := SLJ->LJ_CODIGO
			
			oServer := TRPC():New( cRPCEnv )
			If oServer:Connect( cRpcServer, nRPCPort )
				oServer:CallProc("RPCSetType", 3 )
				oServer:CallProc("RPCSetEnv", cRPCEmp, cRPCFilial,,,,, {'SA1','SC0','SB2','SBF','SBE','SDC','SDB','SDA','SB8'})
				
				// "Aguarde ... Consutando loja " / 
				LjMsgRun(STR0042+cNomeLoja+".",,; 
				{|| aReservas := oServer:CallProc("VDRpcConsRes",SA1->A1_CGC)} )
				If ValType(aReservas) == "A"
					For nX:=1 to Len(aReservas)
						aAdd( aConsulta, {.F.,cCodigoLoja,cNomeLoja,;
						aReservas[nX][1],Posicione("SB1",1,xFilial("SB1")+aReservas[nX][1],"B1_DESC"),;
						aReservas[nX][2],aReservas[nX][3],aReservas[nX][4],aReservas[nX][5],;
						aReservas[nX][6],aReservas[nX][7],aReservas[nX][8],aReservas[nX][9],;
						aReservas[nX][10]} )
					Next nX
				EndIf
				aReservas := {}
				oServer:CallProc( 'DbCloseAll' )			
				oServer:Disconnect()
			EndIf
		EndIf		
		DbSkip()
	End

	If !Empty(aConsulta)
		cCliente := SA1->A1_COD + " - " + SA1->A1_NOME
		DEFINE MSDIALOG oDlgConsulta TITLE STR0057 FROM 0,0 TO 300,490 PIXEL OF GetWndDEFAULT() // "Consulta de Reservas"
		@ 10,8 SAY STR0116 PIXEL OF oDlgConsulta //Cliente:
		@ 10,30 MSGET oCliente VAR cCliente WHEN .F. SIZE 130,08 PIXEL OF oDlgConsulta

		@ 25,8 LISTBOX oConsulta FIELDS HEADER "",STR0033,STR0058,STR0037,STR0045,STR0059,STR0060; //"Loja","Produto","Quantidade","Reserva","Validade","Emissão"
		FIELDSIZES 14,35,90,50,50,35,40,40 SIZE 230,100 PIXEL FONT oFntListBox OF oDlgConsulta
		
		oConsulta:SetArray(aConsulta)      
		oConsulta:bLDblClick := {|| (aConsulta[oConsulta:nAt,1] := !aConsulta[oConsulta:nAt,1]) }
		oConsulta:bLine := {|| { If(aConsulta[oConsulta:nAt,1],oOk,oNo),aConsulta[oConsulta:nAt,3],;
		AllTrim(aConsulta[oConsulta:nAt,4])+"-"+AllTrim(aConsulta[oConsulta:nAt,5]),;
		aConsulta[oConsulta:nAt,6],aConsulta[oConsulta:nAt,7],;
		aConsulta[oConsulta:nAt,8],aConsulta[oConsulta:nAt,9] }}

		@ 133,175 BUTTON STR0061 PIXEL SIZE 32,14 ACTION (lCancelar:=.T.,oDlgConsulta:End()) OF oDlgConsulta // "Cancelar"
		@ 133,210 BUTTON STR0062 PIXEL SIZE 32,14 ACTION oDlgConsulta:End() OF oDlgConsulta // "Sair"

		ACTIVATE MSDIALOG oDlgConsulta CENTERED
	ElseIf Empty(SA1->A1_CGC)
		//	"Não é possível consultar. Cliente sem CPF/CNPJ."		
		//	"Verifique o cadastro de cliente."
		MsgInfo(STR0091+Chr(13)+Chr(10)+STR0092) 
	Else
		MsgInfo(STR0063) //"Não há reservas para este cliente."
	EndIf	
EndIf

If lCancelar
	aReservas := {}
	For nX := 1 To Len(aConsulta)
		If aConsulta[nX][1]
			aAdd(aReservas,{ aConsulta[nX][7] , aConsulta[nX][2] , aConsulta[nX][4] , aConsulta[nX][10] ,;
  	             			 aConsulta[nX][11], aConsulta[nX][12], aConsulta[nX][13], aConsulta[nX][14] })
		EndIf
	Next nX
	
	If !Empty(aReservas)
		If FTVDECancRes(aReservas)
			MsgInfo(STR0064) //"A reserva foi cancelada."
		Else
			MsgStop(STR0065) //"A reserva não pode ser cancelada."
		EndIf
	EndIf
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VDRpcConsResºAutor³ Vendas Clientes  º Data ³  28/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a consulta das reservas                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cCliente - CGC / CPF                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³aRetorno                                                    º±±
±±º          ³[1] - Codigo do produto                                     º±±
±±º          ³[2] - Quantidade Reservada                                  º±±
±±º          ³[3] - Numero da Reserva                                     º±±
±±º          ³[4] - Data da Reserva                                       º±±
±±º          ³[5] - Data da Validade                                      º±±
±±º          ³[6] - Armazem                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VDRpcConsRes( cCliente )
Local aRet	 	:= {}		// Array de retorno contendo as reservas
Local cCodigo	:= ""		// Codigo do cliente

DbSelectArea("SA1")
DbSetOrder(3)
If DbSeek(xFilial("SA1")+cCliente)
	cCodigo := SA1->A1_COD
	DbSelectArea("SC0")
	DbSeek(xFilial("SC0"))
	While !Eof() .AND. xFilial("SC0") == SC0->C0_FILIAL
		If SC0->C0_TIPO == "LJ" .AND. ( AllTrim(SC0->C0_DOCRES) == AllTrim(cCodigo) )
			aAdd(aRet, {SC0->C0_PRODUTO , SC0->C0_QTDORIG, SC0->C0_NUM   , SC0->C0_EMISSAO, ;
			            SC0->C0_VALIDA  , SC0->C0_LOCAL  , SC0->C0_NUMLOTE, SC0->C0_LOTECTL, ;
			            SC0->C0_LOCALIZ , SC0->C0_NUMSERI } )
		EndIf
		DbSkip()
	End
EndIf 

Return (aRet)
                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDChkReservaºAutor³ Vendas Clientes  º Data ³  30/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Varre o aCols para verificar quais as reservas foram feitas º±±
±±º          ³em outras lojas e retira-las da venda.                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDChkReserva()
Local oServer
Local nX 			:= 0
Local nPos 			:= 0
Local nPosProduto	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_PRODUTO" })
Local nPosDescri	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_DESCRI" })
Local nPosQuant 	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_QUANT" })
Local nPosVrUnit 	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_VRUNIT" })
Local nPosLocal  	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_LOCAL" })
Local nPosDesc   	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_DESC" })
Local nPosValDesc  	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_VALDESC" })
Local nPosTes		:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_TES" })
Local nPosLojaRes 	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_LOJARES" })
Local nPosReserva 	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_RESERVA" })
Local nPosPedFat  	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_PEDFAT" })
Local nTotMovFin	:= 0

Local aColsLojas 	:= {}
Local aColsAux 		:= {}
Local aTipoPagto 	:= {}
Local aPedido 		:= {}
Local aItens 		:= {}
Local aPedFat 		:= {}
Local aRetorno		:= {}

Local lGeraFin 		:= .F.

Local cLojaAnt		:= ""
Local cCaixa 		:= ""
Local cNatureza 	:= ""
Local cNomeLoja 	:= ""
Local cTpPagto		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre o aCols para verificar as reservas em outras lojas e como serao tratados³
//³esses produtos                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1	 to Len(aCols)
	If !Empty(aCols[nX][nPosLojaRes])
		If aScan(aColsLojas,aCols[nX][nPosLojaRes]) == 0
			aAdd( aColsLojas, aCols[nX][nPosLojaRes] )
		EndIf
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual o tipo de pagamento que a loja trabalha (LJ_TPPAGTO)     ³
//³1-Pagamento somente na loja de compra                                  ³
//³2-Pagamento somente na loja de entrega                                 ³
//³3-Ambos                                                                ³
//³Se a loja trabalhar com os 2 será feita a pergunta de como sera tratada³
//³esta venda.                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SLJ")
DbSetOrder(1)
For nX:=1 to Len(aColsLojas)
	If DbSeek(xFilial("SLJ")+aColsLojas[nX])
    	aAdd( aTipoPagto, {SLJ->LJ_CODIGO, SLJ->LJ_NOME, SLJ->LJ_TPPAGTO, SLJ->LJ_CAIXA})
	EndIf
Next nX

For nX:=1 to Len(aTipoPagto)
	If aTipoPagto[nX][3] == "3"
		If MsgYesNo(STR0066 + AllTrim(aTipoPagto[nX][2]) + STR0067) // "Os produtos reservados na loja " / " serão pagos aqui ?"
			aTipoPagto[nX][3] := "1"
		Else
			aTipoPagto[nX][3] := "2"
		EndIf
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retira do aCols somente os produtos que serão pagos na outra loja³
//³(TipoPagto = "2"). Os produtos que tem reservas em outras lojas  ³
//³ e será pago na loja da compra continuarao no aCols              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:=1 to Len(aCols)
	nPos := aScan( aTipoPagto,{|z| z[1]==aCols[nX][nPosLojaRes]} )
	If !Empty(aCols[nX][nPosLojaRes]) .AND. nPos > 0
		If aTipoPagto[nPos][3] == "2"
			aCols[nX][Len(aCols[nX])] := .T.
		ElseIF aTipoPagto[nPos][3] == "1"
			aAdd( aColsAux, aCols[nX] )
		EndIf
	EndIf
Next nX

If nPos > 0
	cTpPagto := aTipoPagto[nPos][3]
EndIf
nX := 1
While nX <= Len(aCols)
	//retira do aCols somente se o produto for pago em outra loja (TipoPagto==2)
	If aCols[nX][Len(aCols[nX])] .AND. ( cTpPagto == "2" )
		aDel(aCols,nX)
		aSize(aCols,Len(aCols)-1)
	Else
		nX++
	EndIf
End

If Len(aCols) = 0
	aCols := Array(1,Len(aHeader)+1)
	For nX := 1 to Len(aHeader)
		If aHeader[nX][8] == "C"
			aCols[1][nX] := Space(aHeader[nX][4])
		ElseIf aHeader[nX][8] == "N"
			aCols[1][nX] := 0
		ElseIf aHeader[nX][8] == "D"
			aCols[1][nX] := dDataBase
		EndIf
		aCols[1][Len(aCols[1])] := .F.
	Next nX
EndIf

oGet:oBrowse:DrawSelect()
oGet:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver reservas em outras lojas cria o pedido para o faturamento ³
//³e a transferencia no SE5.                                           ³
//³Somente nas lojas em que o ambiente for 'Faturamento'               ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³Cria 2 arrays para esse controle. aPedido (cabecalho do pedido)     ³
//³e aItens (com os itens da venda)                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := 1
While nX <= Len(aColsAux)
	cLojaAnt := aColsAux[nX][nPosLojaRes]
	If SLJ->(DbSeek(xFilial("SLJ")+cLojaAnt))
		cNatureza := SLJ->LJ_NATUREZ
		cNomeLoja := SLJ->LJ_NOME
	Else
		cNatureza := ""
		cNomeLoja := ""
	EndIf		
	cCaixa 	:= aTipoPagto[aScan(aTipoPagto,{|z|z[1]==cLojaAnt})][4]
	aPedido := {cLojaAnt, SA1->A1_CGC, SE4->E4_CODIGO, SA3->A3_COD, cCaixa, cNatureza, cNomeLoja}
	While (nX <= Len(aColsAux)) .AND. (cLojaAnt == aColsAux[nX][nPosLojaRes])
		aAdd(aItens, {	aColsAux[nX][nPosProduto]	, aColsAux[nX][nPosDescri]	, aColsAux[nX][nPosQuant]	, aColsAux[nX][nPosVrUnit]	,;
						aColsAux[nX][nPosLocal]		, aColsAux[nX][nPosDesc]	, aColsAux[nX][nPosValDesc]	, aColsAux[nX][nPosTes]		,;
						aColsAux[nX][nPosReserva] })
		nX++
	End	
	aAdd( aPedFat, {aPedido	,aItens})
	aPedido := {}
	aItens := {}
End

For nX := 1 to Len(aPedFat)
	aPedido := aPedFat[nX][1]
	aItens := aPedFat[nX][2]
	DbSelectArea("SLJ")
	DbSetOrder(1)
	If DbSeek(xFilial("SLJ")+aPedido[1])		
		oServer := TRPC():New( AllTrim(SLJ->LJ_RPCENV) )
		If oServer:Connect( AllTrim(SLJ->LJ_RPCSRV), Val(AllTrim(SLJ->LJ_RPCPORT)) )
			oServer:CallProc("RPCSetType", 3 )
			oServer:CallProc("RPCSetEnv", AllTrim(SLJ->LJ_RPCEMP), AllTrim(SLJ->LJ_RPCFIL),,,,, {'AB6','AB7','AB8','SA1','SA3','SB1','SB2','SC0','SC5','SC6','SC9','SCN','SF4','SFG'})
		
			aRetorno := oServer:CallProc("FTVDRpcIncFat", aPedido, aItens)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conteudo da array de retorno                            ³
			//³[1] Código da Loja                                      ³
			//³[2] Codigo do Produto                                   ³
			//³[3] Numero do pedido gerado no faturamento da outra loja³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ValType(aRetorno) == "A"
				For nX := 1 to Len(aRetorno)
					nPos := aScan(aCols,{|z| z[nPosLojaRes]+z[nPosProduto] == aRetorno[nX][1]+aRetorno[nX][2] })
					If nPos > 0
						aCols[nPos][nPosPedFat] := aRetorno[nX][3]
						lGeraFin := .T.
					EndIf
				Next nX
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ PE para permitir gerar ou nao o financeiro na Reserva ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGeraFin .AND. ExistBlock("FTVDResFin")
					lGeraFin := ExecBlock("FTVDResFin",.F.,.F.)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera a movimentação financeira  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGeraFin 
					aEval( aItens, {|z| nTotMovFin += z[3]*z[4]-z[7] })
					FTVDIncMovFin("P",nTotMovFin,xNumCaixa(),aPedido[6],aPedido[7])
					oServer:CallProc("FTVDIncMovFin","R",nTotMovFin,aPedido[5],cNatureza,cNomeLoja)
				EndIf
			EndIf
			
			oServer:CallProc( 'DbCloseAll' )			
			oServer:Disconnect()
        EndIf
    EndIf
Next nX
oGet:Refresh()

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRpcIncFatºAutor³ Vendas Clientes   º Data ³  30/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Inclui o pedido no faturamento da outra loja                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aPedido - array com os dados do cabecalho do pedido         º±±
±±º          ³aItens  - array com os itens do pedido                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³array contendo                                              º±±
±±º          ³[1] Codigo da Loja                                          º±±
±±º          ³[2] Codigo do Produto                                       º±±
±±º          ³[3] Numero do pedido                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRpcIncFat(aPedido, aItens)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do array aPedido                                                ³
//³[1] Codigo da Loja                                                        ³
//³[2] CGC do Cliente                                                        ³
//³[3] Codigo da Condicao de Pagametno                                       ³
//³[4] Codigo Vendedor                                                       ³
//³[5] Codigo do caixa para fazer a movimentacao bancaria                    ³
//³[6] Codigo da Natureza para gerar a movimentacao financeira               ³
//³[7] Nome da Loja                                                          ³
//³                                                                          ³
//³Estrutura do array aItens                                                 ³
//³[1] Codigo do produto                                                     ³
//³[2] Descricao                                                             ³
//³[3] Quantidade                                                            ³
//³[4] Valor Unitario                                                        ³
//³[5] Local (Armazem)                                                       ³
//³[6] % Desconto                                                            ³
//³[7] Valor Desconto                                                        ³
//³[8] TES                                                                   ³
//³[9] Codigo da Reserva                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cNumSC5 	:= ""
Local cItem 	:= Replicate('0',TamSx3("C6_ITEM")[1])
Local nX 		:= 0
Local aRetorno	:= {}
Local lLiberOk	:= .T.
Local lResidOk	:= .T.
Local lFaturOk	:= .F.
Local lLiber	:= .F.
Local lTransf 	:= .F.
Local nSaveSx8  := GetSx8Len()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega o numero para o pedido de venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumSC5 := GetSxeNum("SC5","C5_NUM")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona o arquivo de clientes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA1")
DbSetOrder(3)
DbSeek(xFilial("SA1")+aPedido[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a gravação dos pedidos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SC5",.T.)
REPLACE C5_FILIAL  WITH xFilial("SC5")
REPLACE C5_NUM     WITH cNumSC5
REPLACE C5_TIPO    WITH "N"
REPLACE C5_CLIENTE WITH SA1->A1_COD
REPLACE C5_LOJACLI WITH SA1->A1_LOJA
REPLACE C5_LOJAENT WITH SA1->A1_LOJA
REPLACE C5_TIPOCLI WITH SA1->A1_TIPO
REPLACE C5_CONDPAG WITH aPedido[3]
REPLACE C5_TABELA  WITH "1"
REPLACE C5_VEND1   WITH aPedido[4]
REPLACE C5_EMISSAO WITH dDataBase
REPLACE C5_MOEDA   WITH 1
REPLACE C5_LIBEROK WITH "S"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravar o percentual de comissao para o vendedor.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(C5_VEND1)
	SA3->(DbSetOrder(1))
	If SA3->( DbSeek( xFilial("SA3")+aPedido[4] ) )
		REPLACE C5_COMIS1 WITH SA3->A3_COMIS
	EndIf
EndIf
MsUnlock()
While (GetSX8Len() > nSaveSx8)
	ConfirmSx8()
End

For nX := 1 to Len(aItens)
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+aItens[nX][1])

	cItem := SomaIt(cITem)
	RecLock("SC6",.T.)
	REPLACE C6_FILIAL  	WITH xFilial("SC6")
	REPLACE C6_NUM      WITH cNumSC5
	REPLACE C6_ITEM    	WITH cItem
	REPLACE C6_PRODUTO 	WITH aItens[nX][1]
	REPLACE C6_UM		WITH SB1->B1_UM
	REPLACE C6_QTDVEN  	WITH aItens[nX][3]
	REPLACE C6_PRCVEN 	WITH aItens[nX][4]
	REPLACE C6_VALOR   	WITH aItens[nX][3] * aItens[nX][4]
	REPLACE C6_TES     	WITH aItens[nX][8]
	REPLACE C6_CF      	WITH Posicione("SF4",1,xFilial("SF4")+aItens[nX][8],"F4_CF")
	REPLACE C6_LOCAL   	WITH aItens[nX][5]
	REPLACE C6_CLI     	WITH SC5->C5_CLIENTE
	REPLACE C6_LOJA    	WITH SC5->C5_LOJACLI
	REPLACE C6_DESCRI  	WITH aItens[nX][2]
	REPLACE C6_ITEMORI 	WITH ""
	REPLACE C6_QTDLIB  	WITH aItens[nX][3]
	REPLACE C6_RESERVA 	WITH aItens[nX][9]
	MaAvalSC6("SC6",1,"SC5",.F.,.F.,@lLiberOk,@lResidOk,@lFaturOk)
	MsUnlock()
	
	aAdd( aRetorno,{aPedido[1],SC6->C6_PRODUTO,cNumSC5} )
Next nX
MaAvalSC5("SC5",1,lLiber,lTransf,@lLiberOk,@lResidOk,@lFaturOk)

Return (aRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDIncMovFinºAutor ³ Vendas Clientes  º Data ³  05/09/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera a movimentacao financeira para pagar a loja da reserva º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cExp1 - "R"-Recebimento ou "P"-Pagamento                    º±±
±±º          ³nExp2 - Valor da movimentacao                               º±±
±±º          ³cExp2 - Numero do caixa (Banco)                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Logico. Se foi efetuada a transacao                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDIncMovFin(	cRecPag,	nTotMovFin,	cCaixa,	cNatureza,;
						cNomeLoja)

Local aArea 	:= GetArea()

DbSelectArea("SA6")
DbSetOrder(1)
If DbSeek(xFilial("SA6")+cCaixa)
	DbSelectArea("SE5")
	RecLock("SE5",.T.)
	REPLACE SE5->E5_FILIAL 	WITH xFilial("SE5")
	REPLACE SE5->E5_FILORIG	WITH cFilAnt
	REPLACE SE5->E5_DATA	WITH dDataBase
	REPLACE SE5->E5_MOEDA	WITH "M1"
	REPLACE SE5->E5_VALOR	WITH nTotMovFin
	REPLACE SE5->E5_NATUREZ	WITH cNatureza
	REPLACE SE5->E5_BANCO 	WITH cCaixa
	REPLACE SE5->E5_AGENCIA	WITH SA6->A6_AGENCIA
	REPLACE SE5->E5_CONTA	WITH SA6->A6_NUMCON
	REPLACE SE5->E5_VENCTO	WITH dDataBase
	REPLACE SE5->E5_RECPAG	WITH cRecPag
	REPLACE SE5->E5_BENEF	WITH cNomeLoja
	REPLACE SE5->E5_HISTOR 	WITH STR0068 + If(cRecPag=="R",STR0069,STR0070) + cNomeLoja //"TRANSFERENCIA "/" DA LOJA "/" PARA A LOJA "
	REPLACE SE5->E5_DTDIGIT	WITH dDataBase
	REPLACE SE5->E5_RATEIO	WITH "N"
	REPLACE SE5->E5_DTDISPO	WITH dDataBase
	MsUnlock()
EndIf

RestArea(aArea)

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldRes  ºAutor³ Vendas Clientes    º Data ³  04/09/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao do campo L2_RESERVA                         º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldRes()
Local aArea			:= GetArea()
Local aAreaF4		:= SF4->(GetArea())
Local aAreaC0		:= SC0->(GetArea())
Local lRet			:= .T.
Local nPosProduto	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_PRODUTO" })
Local nPosQuant 	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_QUANT" })
Local nPosLocal  	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_LOCAL" })
Local nPosTes		:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_TES" })
Local nPosReserva 	:= aScan(aHeader, {|z| AllTrim(Upper(z[2]))=="L2_RESERVA" })
Local cProduto		:= aCols[n][nPosProduto]
Local cLocal   		:= aCols[n][nPosLocal]
Local cReserva		:= aCols[n][nPosReserva]
Local nPosLay		:= aScan(aHeader, {|z| AllTrim(Upper(Z[2]))=="L2_NUMLAY"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o campo é o L2_RESERVA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( ReadVar() $ "M->L2_RESERVA"  )
	cReserva := &(ReadVar())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para utilizar a reserva o TES deverá movimentar estoque ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SF4")
DbSetOrder(1)
If DbSeek(xFilial("SF4")+aCols[n][nPosTes])
	lRet := (SF4->F4_ESTOQUE=="S")
	If !lRet
		Help(" ",1,"A410TEEST")
	EndIf                                    
Else
	lRet := .F.
	Help(" ",1,"A410TEEST")
EndIf

// Validacoes para compatibilização com Lay-Away
If cPaisLoc$"EUA|POR" 
	If nPosLay > 0 .AND. !(Empty(aCols[n][nPosLay]))
		lRet := .F.
	ElseIf !(SC0->(DbSeek(xFilial("SC0")+cReserva+cProduto+cLocal)))
		lRet := .F.
	ElseIf AllTrim(SC0->C0_TIPO)=="LW"
		lRet := .F.
	EndIf                    	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a quantidade que foi solicitada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	DbSelectArea("SC0")
	DbSetOrder(1)
	If !DbSeek(xFilial("SC0")+cReserva+cProduto+cLocal)
		lRet := .F.
	Else
		nQtdRes := SC0->C0_QUANT - SC0->C0_QTDPED
		If nQtdRes < aCols[n][nPosQuant]
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aAreaC0)
RestArea(aAreaF4)
RestArea(aArea)

Return (lRet)
                                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDRpcQtdRes ºAutor³ Vendas Clientes  º Data ³ 24/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a quantidade reservada.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRpcQtdRes( cReserva )
Local nRet       := 0

DEFAULT cReserva := Space(TamSX3("L2_RESERVA")[1])

DbSelectArea( "SC0" )
DbSetOrder( 1 )
If DbSeek( xFilial( "SC0" ) + cReserva )
	nRet := C0_QUANT
EndIf

Return (nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTVDPesqFormPg³ Autor ³ Vendas Clientes   ³ Data ³ 18/09/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a forma de pagamento esta inclusa entre as     ³±±
±±³          ³ formas de pagamento validas.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpC1 - Forma que esta sendo verificada.                   ³±±
±±³          ³ ExpA1 - Array com as formas de pgto validas.               ³±±
±±³          ³ ExpA2 - Array com as formas de pgto a serem agregadas as	  ³±±
±±³          ³         formas validas. 	                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 - .T. forma valida, ou .F. para forma invalida       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FRTA010A                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPesqFormPg(cForma, aSimbs, aSimbsInc)
Local lRet       := .F. 
Local cFormaPgto := cForma
Local aSimbsPgto := Aclone(aSimbs)

If  aSimbsInc <> Nil
	AEval(aSimbsInc, {|x,y| AAdd(aSimbsPgto, aSimbsInc[y])})
EndIf

If  Ascan( aSimbsPgto,{|x|  Trim(x) == Trim(cFormaPgto)}) > 0
	lRet := .T.
EndIf 

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FTVDFRTProcSZ³ Autor ³  Vendas Clientes      ³ Data ³18/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa os Campos do Server Local.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FrontLoja                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFRTProcSZ()
Local aFiles 	:={}
Local i			:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.E. Para Informar Quais Arquivos Subiram. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FTFRTGrvSZ")
	aFiles := ExecBlock("FTFRTGrvSZ",.F.,.F.)
EndIf

For i := 1 To Len(aFiles)
	cAlias := aFiles[i][1]
	nOrder := aFiles[i][2]
	DbSelectArea(cAlias)
	DbSetOrder(nOrder)
	If DbSeek(xFilial(cAlias)+"RX")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ P.E. Para Informar Quais Arquivos Subiram. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("FTFRTProSZ")
			If ExecBlock("FTFRTProSZ",.F.,.F.,{cAlias})
				If Left(cAlias, 1) == "S"
					aSZ := {{SubStr(cAlias,2,2)+"_SITUA","OK"}}					// "OK" - Foi Processado Pelo Server
				Else
					aSZ := {{cAlias+"_SITUA","OK"}}					// "OK" - Foi Processado Pelo Server
				EndIf
				FRTGeraSL(cAlias, aSZ, .F.)
			EndIf
		EndIf
	EndIf
Next i

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVD7CalcPgtºAutor ³ Vendas Clientes   º Data ³  12/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua o calculo das parcelas da condicao de pagamento      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1:=FTVD7CalcPgt(ExpN1,ExpC1,ExpA2,ExpN2,ExpN3,ExpN4,ExpN5)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³ExpN1 - Valor a ser parcelado                               º±±
±±º          ³ExpC1 - Condicao - "CN" ou o Codigo da condicao de pagamentoº±±
±±º          ³        (SE4->E4_CODIGO)                                    º±±
±±º          ³ExpA2 - Array contendo os dados da condicao negociada:      º±±
±±º          ³        (Utilizada quando ExpC1 = "CN")                     º±±
±±º          ³        [1] - Tipo juros    1 - Juros simples               º±±
±±º          ³                            2 - Juros compostos             º±±
±±º          ³                            3 - Tabela price                º±±
±±º          ³        [2] - Data entrada                                  º±±
±±º          ³        [3] - Valor entrada                                 º±±
±±º          ³        [4] - Taxa de juros                                 º±±
±±º          ³        [5] - Quantidade de parcelas                        º±±
±±º          ³        [6] - Intervalo entre as parcelas (em dias)         º±±
±±º          ³        [7] - Calcula juros na 1a parcela (.T. or .F.)      º±±
±±º          ³ExpN2 - Valor que devera ser somado ao total da venda mas   º±±
±±º          ³        nao entra no calculo de juros (exemplo Vlr.Frete)   º±±
±±º          ³        Esse parametro eh opcional                          º±±
±±º          ³ExpN3 - Percentual de acrescimo na venda (Localizacoes)     º±±
±±º          ³ExpN4 - Percentual de desconto financeiro (Localizacoes)    º±±
±±º          ³ExpN5 - Moeda da venda (Localizacoes)                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpA1 - Array com as parcelas da venda                      º±±
±±º          ³        [1] - Data de vencimento                            º±±
±±º          ³        [2] - Valor                                         º±±
±±º          ³        [3] - Forma de pagamento                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVD7CalcPgt( nValor		, cCondicao	, aCondNeg	, nVlrSoma	,;
					 nTmpJuros	, nTmpDesc	, nMoeda	, nICMSSol	,;
					 lDiaFixo	, nMoedaCor	, nDecimais , nVlrAcrsFi) 

Local aArea 		:= GetArea()				// Armazena area atual (alias, order e recno)
Local aRet	 		:= {}						// Array com os dados de retorno da funcao
Local aParcelas		:= {}						// Array com as parcelas de acordo com a condicao de pagto escolhida
Local aParcAcrs		:= {}						// Parcelas com acrescimo
Local aE4 			:= {}						// Array com as condicoes de pagamento no caso do tipo 9
Local aParcDiaFixo  := {}						// Array contendo as parcelas com o dia fixo
Local nValTaxa 		:= 0						// Valor da taxa na tabela Price
Local nDivisor 		:= 0						// Calculo do divisor
Local nParcelas 	:= 0						// Parcelas da condicao de pagamento
Local nPrestacao 	:= 0						// Calculo da prestacao
Local nTipoJuros 	:= 0						// Tipo de juros (simples / compostos / tabela price)
Local nVlrAux		:= 0						// Valor auxiliar para calculo da prestacao
Local nVlrSomaRet	:= 0						// Valor para calculo de arredondamento
Local nTotAux       := 0						// Total auxiliar que sera utilizado na comparacao do nValor
Local nValRatAcrs	:= 0						// Rateio para parcelas
Local cMvSimb1		:= SuperGetMV("MV_SIMB1")	// Simbolo da moeda 1
Local cSimbMoeda    := ""						// Simbolo das moedas utilizadas na venda
Local cE4Cond		:= ""						// Condicao que sera utilizada quando for tipo 3
Local nValorAcrs    := 0						// Valor de acrescimo
Local nX            := 0						// Variavel auxiliar em For...Next
Local nValRat       := 0						// Valor rateado
Local nValTot       := 0						// Valor total
Local lVerEmpres    := Lj950Acres(SM0->M0_CGC)	// Verifica as filiais da trabalharam com acrescimento separado								
Local lCanAgreg		:= .T.						// Se cancela o acrescimo  
Local cMvFiliais	:= SuperGetMV("MV_FILACRS",,"01")   	//Filiais que trabalham com o conceito de acrescimo.
Local nUltDiaFv		:= 0						// Ultimo dia de fevereiro
Local nE4Dias		:= 0						// Dias de intervalo informado no SE4
Local dDataAntE4	:= ""						// Data corrente
Local nJurosPar		:= 0						// valor do juros da parcela
Local lEntrada		:= .F.						// variavel para controlar se encontrou parcela de entrada
Local lCalcFin		:= (SuperGetMv("MV_CALCFIN",,"M")== "F")  //variavel para controle do parametro MV_CALCFIN = [F]inanciado
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )
Local lArrefat      := (SuperGetMv("MV_ARREFAT") == "S")
Local nNfDedIcm		:= 0
Local nDifPagto		:= 0
Local lIPI			:= .F.
Local nValIPI		:= 0
Local nValSol		:= 0
Local nTotDesp		:= 0

DEFAULT nVlrSoma 	:= 0						// Valor da soma
DEFAULT nTmpJuros	:= 0						// Armazena o acrescimo financeiro
DEFAULT nTmpDesc 	:= 0						// Armazena o desconto financeiro
DEFAULT nMoeda 	    := 1						// Moeda utilizada
DEFAULT nICMSSol    := 0						// ICMS Solidario
DEFAULT lDiaFixo	:= .F.						// Se existe dia fixo para a condicao de pagamento
DEFAULT nMoedaCor	:= 1 
DEFAULT nDecimais	:= MsDecimais(nMoedaCor)
DEFAULT nVlrAcrsFi	:= 0						// variavel para calculo de juros sobre valor financiado

If nValor < 0
	nValor := 0
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Array de retorno aRet   ³                 
//³[1] - Data              ³
//³[2] - Forma de pagamento³
//³[3] - Conteudo MVCHEQUE ³
//³[4] - Array             ³
//³[5] - Vazio             ³
//³[6] - Moeda             ³
//³[7] - DataBase          ³
//³[8] - Valor acrescimo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as parcelas                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cCondicao == "CN"
	If Len(aCondNeg) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a validacao do primeiro elemento do array aCondNeg       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If ValType( aCondNeg[1] ) == "C"
			nTipoJuros := Val( Subst( aCondNeg[1] ,1 ,1 ) )
		Else
			nTipoJuros := aCondNeg[1]
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tipo de juros que eh para calcular                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If cPaisLoc == "BRA"
			nTmpJuros := aCondNeg[4]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Juros simples³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
			If nTipoJuros == 1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o juros sobre o montante (MV_CALCFIN = M)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aCondNeg[7] 
					nVlrAux := nValor * ( 1 + (aCondNeg[4] / 100 ) )
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o juros somente sobre o valor financiado, subtraindo a entrada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrAux	:= ( nValor - aCondNeg[3] ) * ( 1 + (aCondNeg[4] / 100 ) ) + aCondNeg[3]
				EndIf
				nParcelas 	:= aCondNeg[5] - If( !Empty( aCondNeg[3] ) ,1 ,0 ) 
				nPrestacao 	:= ( nVlrAux - aCondNeg[3] ) / nParcelas
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Armazena o valor do acrescimo financeiro total³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCalcFin .AND. (nVlrAux > nValor)
					nVlrAcrsFi := nVlrAux - nValor
				EndIf				           	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Juros compostos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf nTipoJuros == 2
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o juros sobre o montante (MV_CALCFIN = M)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aCondNeg[7]
				    nVlrAux 	:= nValor * ( ( 1 + ( aCondNeg[4] / 100 ) ) ^ aCondNeg[5] )
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o juros somente sobre o valor financiado, subtraindo a entrada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nParcelas 	:= aCondNeg[5] - If( Empty( aCondNeg[3] ) ,0 ,1 )
					nVlrAux 	:= ( nValor - aCondNeg[3] ) * ( ( 1 + ( aCondNeg[4] / 100 ) ) ^ nParcelas ) + aCondNeg[3]
				EndIf
				nParcelas 	:= aCondNeg[5] - If( !Empty( aCondNeg[3] ) ,1 ,0 )
				nPrestacao 	:= ( nVlrAux - aCondNeg[3] ) / nParcelas
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tabela price³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf nTipoJuros == 3
	
				nValTaxa 	:= aCondNeg[4] / 100
				nParcelas 	:= aCondNeg[5] - If( aCondNeg[5] == 1 ,0 ,If( Empty( aCondNeg[3] ) ,0 ,1 ) )
				nDivisor 	:= (1 + nValTaxa) ^ nParcelas
				
				nPrestacao 	:= ( nValor - aCondNeg[3] ) * ( ( nDivisor * nValTaxa ) / ( nDivisor - 1 ) )
	
			EndIf
		Else                             
			nVlrAux := nValor
			//"Fazendo o calculo do acrescimo/desconto e o recalculo dos impostos..."
        	LJMsgRun(STR0081,,{|| nVlrAux += FTVDRecVB(@nVlrAux,aCondNeg[4],0,0,@nVlrAux,0,nTipoJuros,aCondNeg[5],aCondNeg[3],aCondNeg[7])})
        	nTmpJuros := aCondNeg[4]
        	nVlrAux   += ( aDadosJur[1] - aDadosJur[9] )
			nParcelas := ( aCondNeg[5] - If( !Empty( aCondNeg[3] ) ,1 ,0 ) )
			nPrestacao:= ( nVlrAux - aCondNeg[3] ) / nParcelas
		EndIf                
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta o array de retorno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( aCondNeg[3] )
        	nTotAux += Round( aCondNeg[3], nDecimais )
			aAdd( aRet, { dDataBase, Round(aCondNeg[3], nDecimais), MVCHEQUE, {}, NIL, nMoedaCor, dDatabase, 0 } )
		EndIf

		For nX := 1 to nParcelas
        	nTotAux += Round( nPrestacao, nDecimais )
			aAdd( aRet, { dDataBase, Round( nPrestacao, nDecimais ), MVCHEQUE, {}, NIL, nMoedaCor, dDatabase, 0 } )
		next nX
		                            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o rateio do valor a somar na venda                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nVlrSoma > 0 
			For nX := 1 to Len( aRet )
				aRet[nX][2] += NoRound( nVlrSoma / Len( aRet ), nDecimais )
			Next nX
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o arredondamento se necessario                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			nVlrSomaRet := 0
			aEval( aRet, { |x| nVlrSomaRet += x[2] } )
			If aCondNeg[4] == 0
				aRet[1][2] += ( nValor + nVlrSoma - nVlrSomaRet )
			Else
				If nTipoJuros == 1 .OR. nTipoJuros == 2
					aRet[1][2] += ( nVlrAux + nVlrSoma - nVlrSomaRet )
				EndIf
			EndIf
		EndIf
		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta as datas das parcelas e a forma de pagto se for a vista³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len( aRet )
		aRet[nX][1] := aCondNeg[2] + ( ( nX-1 ) * aCondNeg[6] )
		If nX == 1 .AND. aRet[nX][1] == dDatabase
		   If nMoeda == 1
			  aRet[nX][3] := cMvSimb1
		   Else
		      cSimbMoeda  := SuperGetMV( "MV_SIMB" + Str( nMoeda,1 ) )    
		      aRet[nX][3]  := cSimbMoeda
		   EndIf	  
		EndIf
	Next nX	
	
	If lDiaFixo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³No caso de uso da opção Dia Fixo para vencimento das parcelas,   ³
		//³a variável nIntervalo é utilizada para armazenar o dia escolhido.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dDataBase := aCondNeg[2]
		cE4Cond:= Str( Len( aRet ) ) + ',0,' + Str( aCondNeg[6] )
		aE4 := {,cE4Cond, "3"," "," "," "}
		aParcDiaFixo := AvalCond( nVlrAux , , , , nICMSSol,,aE4,nValorAcrs,aE4, ,{0,aCondNeg[6]} ) 
		For nX:=1 to Len( aRet )
			If nX <= Len(aParcDiaFixo)
				aRet[nX][1] := aParcDiaFixo[nX][1]			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Há uma exceção para o mês de Fevereiro em anos não bissextos: Se a venda for               ³
				//³efetuada no dia 31, a data do vencimento deverá cair no dia 1º de março e não no dia 28/02.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Month( aRet[nX][1] ) == 2 .AND. aCondNeg[6] == 31 .AND. !FTVDnoBissexto( Year(aRet[nX][1]) )
					aRet[nX][1] := Ctod( '01/03/' + Str( Year( aRet[nX][1] ) ) )
				EndIf
			EndIf
		Next nX			
	EndIf
Else
	DbSelectArea( "SE4" )
	DbSetOrder( 1 )
	If DbSeek( xFilial( "SE4" ) + cCondicao )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para o caso do tipo da condicao de pagamento ser 9, a funcao Condicao acessa as datas e as ³
		//³parcelas do SC5, que nao sao utilizadas pelo loja.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		Do Case		
			Case SE4->E4_TIPO == "9"
				MsgAlert(STR0150)// "A condição de pagamento do tipo 9 é de uso exclusivo do faturamento." 
				FTVDZeraPgtos()
				aRet := {}
				Return aRet
			Case SE4->E4_TIPO == "A"
				MsgAlert(STR0151) // "A condição de pagamento do tipo A é de uso exclusivo dos ambientes de veículos e oficinas."
				FTVDZeraPgtos()
				aRet := {}
				Return aRet
		EndCase
		
		
		
		nVlrAux := nValor
		If cPaisLoc == "BRA"
			If SE4->E4_DESCFIN > 0 
			    If nMvLjTpDes <> 2
					nVlrAux := NoRound( nValor * ( 1 - ( SE4->E4_DESCFIN / 100 ) ), nDecimais )
				Else 
					nVlrAux :=  NoRound( nValor - if(lArrefat, Round(nValor *( SE4->E4_DESCFIN / 100 ), nDecimais ) ,NoRound(nValor *( SE4->E4_DESCFIN / 100 ), nDecimais ) ),nDecimais)
				EndIf				
			EndIf
			If SE4->E4_ACRSFIN > 0 
				nTmpJuros := SE4->E4_ACRSFIN
				nValorAcrs 	:= nValor			
				If nMvLjTpDes <> 2			
					If MaFisFound("NF") 
						nValIPI := MaFisRet(,'NF_VALIPI')
						nValSol := MaFisRet(,"NF_VALSOL")
					EndIf
					nTotDesp := FTVDCalcFrete()									
					If nValIPI > 0 .Or. nValSol > 0
						nValor := (nValor - nValIPI - IIf(nTotDesp>0,0,nValSol))				
						If lArrefat
							nVlrAux := Round( ( nValor * ( 1 + ( SE4->E4_ACRSFIN / 100 ) ) ), nDecimais )
						Else
							nVlrAux := NoRound( ( nValor * ( 1 + ( SE4->E4_ACRSFIN / 100 ) ) ), nDecimais )
						EndIf
						MaFisAlt("NF_BASEIPI", nVlrAux )
						MaFisAlt("NF_VALMERC", nVlrAux )
						
						nValorAcrs := nVlrAux - nValor
						nVlrAux := nVlrAux + MaFisRet(,'NF_VALIPI') + MaFisRet(,"NF_VALSOL") + nTotDesp
						
						MaFisAlt("NF_BASEIPI", nValor )
						MaFisAlt("NF_VALMERC", nValor )
						lIPI := .T.
					Else
						nVlrAux 	:= NoRound( ( nValor * ( 1 + ( SE4->E4_ACRSFIN / 100 ) ) ), nDecimais )
					EndIf
				Else
  					nNfDedIcm := FTVDItDedIcm()
					If nNfDedIcm > 0
						nValor    += nNfDedIcm				
						nNfDedIcm := NoRound( ( nNfDedIcm + (nNfDedIcm *( SE4->E4_ACRSFIN / 100 )) ), nDecimais)
						nVlrAux   := NoRound( ( nValor + ( nValor *( SE4->E4_ACRSFIN / 100 )) ), nDecimais)
						nVlrAux	  := nVlrAux - nNfDedIcm
  					Else
  						nVlrAux := NoRound( nValor + A410Arred( nValor *( SE4->E4_ACRSFIN / 100 ), "D2_VALACRS"), nDecimais)
					EndIf
				EndIf

				If !lIPI
					nValorAcrs 	:= nVlrAux - nValorAcrs
				EndIf

				nVlrAcrsFi	:= nValorAcrs
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o campo de agregar o acrescimo na parcela esta ativo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lVerEmpres .AND. (cFilAnt $ cMvFiliais)
					If (SE4->(FieldPos("E4_AGRACRS")) > 0)
						If SE4->E4_AGRACRS == "2"
							lCanAgreg	:= .F.       
							nVlrAux		:= nValor
						EndIf
					EndIf		
	            EndIf
			EndIf
        Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acrescimos e Descontos financeiros em Localizacoes,     ³
			//³devem ser calculados sobre o Total da Venda com Imposto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SE4->E4_DESCFIN > 0
				nVlrAux := Round( nValor * ( 1 - ( SE4->E4_DESCFIN / 100 ) ), nDecimais )
			ElseIf SE4->E4_ACRSFIN > 0 
				nValorAcrs := nValor			
				nVlrAux := Round( nValor * ( 1 + ( SE4->E4_ACRSFIN / 100 ) ), nDecimais )
				nValorAcrs := nVlrAux - nValorAcrs
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o campo de agregar o acrescimo na parcela esta ativo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lVerEmpres .AND. (cFilAnt $ cMvFiliais)
					If (SE4->(FieldPos("E4_AGRACRS")) > 0)
						If SE4->E4_AGRACRS == "2"
							lCanAgreg	:= .F.       
							nVlrAux		:= nValor
						EndIf
					EndIf		
				EndIf
	  		Else
	  			If FunName() == "FATA701" .AND. ( aDadosJur[01] <> 0 .OR. aDadosJur[09] <> 0 )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Acerta o valor base para o calculo das parcelas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   			nVlrAux      := aDadosJur[02]  
                    nValor       := aDadosJur[02]  

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Os pagamentos são zerados para que seja realizado o recalculo dos impostos variáveis...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  				FTVDZeraPgtos()
	  				M->LQ_CONDPG := cCondicao
					cDescCondPg	 := Posicione( "SE4", 1, xFilial( "SE4" ) + M->LQ_CONDPG, "SE4->E4_DESCRI" )
					cCondSE4     := M->LQ_CONDPG
					oCondPg:Refresh()
					oDescCondPg:Refresh()
	  			EndIf
	  		EndIf        
        EndIf
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizar o conceito de "JUNTA, SEPARA e NORMAL" dos tipos de acrescimo³
		//³caso o campo E4_ACRES seja criado como campo de usuario na base.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE4->( FieldPos("E4_ACRES") ) > 0
			If nValorAcrs > 0
				If SE4->E4_ACRES $ "N "
					aParcelas := Condicao( IIf(nTotDesp > 0, nVlrAux + nVlrSoma, nVlrAux ), cCondicao, MaFisRet(,'NF_VALIPI') , , nICMSSol, , ,nValorAcrs )
				Else
					aParcelas := Condicao( nVlrAux - nValorAcrs, cCondicao, MaFisRet(,'NF_VALIPI') , , nICMSSol, , , )
				EndIf
			Else
				aParcelas := Condicao( nVlrAux + nVlrSoma, cCondicao,MaFisRet(,'NF_VALIPI') , , nICMSSol, , ,nValorAcrs )
			EndIf
			
			If nValorAcrs > 0   
				If SE4->E4_ACRES $ "JN "
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
					//³tratamento para calculo de juros sobre valor financiado³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCalcFin .AND. Len( aParcelas ) > 0
						nJurosPar 	:= nValorAcrs /  Len( aParcelas )
						For nX := 1 to Len( aParcelas )
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Se for encontrada parcela com vencimento igual data base, e considerada como entrada³
							//³e subtrai o juros proporcional                                                      ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If aParcelas[nX][1] = dDatabase
								If SE4->E4_ACRES <> "J"          
									aParcelas[nX][2] -= nJurosPar
								EndIf
								nValorAcrs 	-= nJurosPar
								nVlrAux		-= nJurosPar
							EndIf
						Next nX         
						nVlrAcrsFi := nValorAcrs
					EndIf
					If SE4->E4_ACRES == "J"
						aParcelas[1][2] += nValorAcrs
					EndIf
	
				ElseIf SE4->E4_ACRES == "S"
					aEval( aParcelas,{ |ExpA1,nCntFor| nValRat += If( nCntFor == 1, 0, ExpA1[2] ) } )
					aEval( aParcelas,{ |ExpA1,nCntFor| nValTot += ExpA1[2] } )
					
					For nX := 1 to Len( aParcelas )
						If nX == 1
							aParcelas[nX][2] := nValorAcrs
						Else
							aParcelas[nX][2] := NoRound( nValTot * ( aParcelas[nX][2] / nValRat ), nDecimais )
						EndIf
					Next nX
				EndIf
			EndIf
		EndIf

		If lVerEmpres .AND. (cFilAnt $ cMvFiliais) .AND. SL4->(FieldPos("L4_ACRSFIN")) > 0	
			aParcelas := Condicao( nVlrAux , cCondicao, , , nICMSSol, , ,nValorAcrs)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valores dos acrescimos rateados por parcela³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aParcAcrs := Condicao( nValorAcrs, cCondicao)
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza o ajuste dos valores³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValRat := 0
		aEval( aParcelas,{ |ExpA1,nCntFor| nValRat += ExpA1[2]} )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso haja diferenca em centavos, rateio entre as parcelas, seja diferenca maior ou menor  ³
		//³Se a diferenca for maior ou menor, subtraio a diferenca na ultima parcela                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValRat := Round( nValRat, nDecimais )
		If nValRat < nVlrAux 
			nX      := Len( aParcelas )
			While nValRat < nVlrAux 
				aParcelas[nX][2]	+= ( 1 / ( 10 ^ nDecimais ) )
				nValRat				+= ( 1 / ( 10 ^ nDecimais ) )
				nX					-= 1
				If nX == 0
					nX := Len( aParcelas )
				EndIf
			End
		ElseIf nValRat > nVlrAux + nVlrSoma
			nX      := Len( aParcelas )
			While nValRat > nVlrAux + nVlrSoma
				aParcelas[nX][2]	-= ( 1 / ( 10 ^ nDecimais ) )
				nValRat				-= ( 1 / ( 10 ^ nDecimais ) )
				nX					-= 1
				If nX == 0
					nX := Len( aParcelas )
				EndIf
			End
		EndIf

		If lVerEmpres .AND. (cFilAnt $ cMvFiliais) .AND. SL4->(FieldPos("L4_ACRSFIN")) > 0	        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica o valor total do acrescimo para realizar o rateio³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValRatAcrs := 0
			aEval( aParcAcrs,{ |ExpA1,nCntFor| nValRatAcrs += ExpA1[2]} )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso haja diferenca em centavos, rateio entre as parcelas, seja diferenca maior ou menor  ³
			//³Se a diferenca for maior ou menor, subtraio a diferenca na ultima parcela                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValRatAcrs := Round(nValRatAcrs,nDecimais)
			If nValRatAcrs < nValorAcrs
				nX      := Len(aParcAcrs)
				While nValRatAcrs < nValorAcrs
					aParcAcrs[nX][2]	+= (1/(10^nDecimais))
					nValRatAcrs			+= (1/(10^nDecimais))
					nX               	-= 1
					If nX == 0
						nX := Len(aParcAcrs)
					EndIf
				End
			ElseIf nValRatAcrs > nValorAcrs
				nX      := Len(aParcAcrs)
				While nValRatAcrs > nValorAcrs
					aParcAcrs[nX][2]	-= (1/(10^nDecimais))
					nValRatAcrs			-= (1/(10^nDecimais))
					nX					-= 1
					If nX == 0
						nX := Len(aParcAcrs)
					EndIf
				End
			EndIf
	    EndIf       

        For nX := 1 to Len( aParcelas )
        	nTotAux += Round( aParcelas[nx][2], nDecimais )

			aAdd( aRet, { aParcelas[nX][1],;
			               Round( aParcelas[nx][2], nDecimais ),;
			               If( Trim( SE4->E4_FORMA ) $ cMvSimb1 + ",VA" .AND. aParcelas[nX][1] <> dDataBase, MVCHEQUE,;
			               If( !Empty( SE4->E4_FORMA ), SE4->E4_FORMA,;
			               If(aParcelas[nX][1]<>dDataBase,MVCHEQUE,cMvSimb1))),;
			               {},;
			               NIL,;
			               nMoedaCor,;
			               If(cPaisLoc <> "BRA",aParcelas[nX][1],dDatabase),;
			               If(lCanAgreg, 0,If(!Empty(aParcAcrs),Round(aParcAcrs[nX][2],nDecimais),0))})
		    
		    If cPaisLoc <> "BRA"  //Busca o simbolo da moeda correspondente da venda
		       If IsMoney( aRet[nX][3] ) .AND. nMoeda > 1
		          cSimbMoeda	:= SuperGetMV( "MV_SIMB" + Str( nMoeda,1 ) )
		          aRet[nX][3]	:= cSimbMoeda
		       EndIf

		       If cPaisLoc $ "EUA|POR" .AND. If( Type( "lLayAway" ) # "U", lLayAway, .F. )
		          aRet[nX][3]  := "NF"   
		       EndIf
		    EndIf
        Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento especial para Tipo 3³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE4->E4_TIPO == "3" .AND. SuperGetMv("MV_CNDTP3",.F.,.F.)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza o recalcula do vencimento das datas devido ³
			//³ao mes de fevereiro                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( Month(ddatabase) == 1  .AND. ( Day(dDataBase) >= 30 .AND.  Day(dDataBase) <= 31 ) )  .OR. ;			
				( Month(ddatabase) == 2 .AND. ( Day(dDataBase) >= 1 .AND.  Day(dDataBase) <= 29 ) ) 		 
			
				cE4Cond := AllTrim(SubStr(E4_COND,at(",",E4_COND)+1))
				nE4Dias := Val( AllTrim(SubStr(cE4Cond,1,(at(",",cE4Cond)-1))) )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se eh ano Bissexto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FTVDnoBissexto( Year(dDataBase))
					nUltDiaFv := 29
				Else
					nUltDiaFv := 28
				EndIf
			
				If ( nE4Dias == nUltDiaFv .OR. nE4Dias == 30 .OR. nE4Dias == 31 ) .AND. SubStr(cE4Cond,Len(cE4Cond)-1) == ",0"			    	         

					dDataAntE4 := dDataBase
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza das datas do vencimento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nX := 1 to Len(aRet)
						dDataAntE4 := dDataAntE4 + nE4Dias
						aRet[nX][1] := dDataAntE4
					Next nX
			    EndIf
			EndIf
		EndIf                        
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Entrada do financiamento e FI       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (SuperGetMv("MV_ENTFIN",,.F.) == .F.)
	For nX := 1 to Len(aRet)
		If Alltrim(aRet[nX][3]) == "FI" .AND. aRet[nX][1] = dDatabase      
			aRet[nX][3] := AllTrim(SuperGetMv("MV_SIMB1"))
		EndIf
	Next nX	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acerta o total das parcelas conforme o total da venda...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA" .AND. !Empty( aRet )
	 If ( cCondicao <> "CN" .AND. SE4->E4_DESCFIN == 0 .AND. SE4->E4_ACRSFIN == 0 ) .OR.;
	    ( cCondicao == "CN" .AND. aCondNeg[5] == 0 )
		If (nValor + nVlrSoma) <> nTotAux
	    	aRet[Len( aRet )][2] += ( (nValor + nVlrSoma) - nTotAux )
	    EndIf
	 Else
		If (nVlrAux + nVlrSoma) <> nTotAux
	    	aRet[Len( aRet )][2] += ( (nVlrAux + nVlrSoma) - nTotAux )
	    EndIf	 
	 EndIf
EndIf

RestArea( aArea )

Return (aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FTVDGrvFin  ³Autor  ³ Vendas Clientes    ³ Data ³  25/09/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Faz a gravacao dos arquivos do financeiro. Essa funcao foi  ³±±
±±³          ³extraida da funcao FTVDGrvTudo para se tornar uma funcao      ³±±
±±³          ³generica.                                                   ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvFin(_lScreen  ,	lFinanceiro, nNccUsada , aNccItens ,;
					nNccGerada,	aVendedor  , aReceb    , aRecSE1   ,;
					nValPIS   ,	nValCSLL   , nValCOFI  , nBaseDup  ,;
					aImpCheque,	nMoedaCor  , lOriFun   , cL1Serie  ,;
					nBasePIS  , nBaseCOFI  , nBaseCSLL , nValINSS  ,;
                  	nValIRRF  , nBaseINSS  , nBaseIRRF, nOpc )
Local i
Local nI																	// Contador
Local nVend			:= 0													// Contador de Vendedores (para processar aVendedor)
Local lCxEstrang                											// Identifica se é utilizado um caixa padrao ou não - Localizações
Local nPCH			:= 0													// Controle da numeracao das parcelas de Cheque (CH) SE1 e SEF
Local c1DUP 		:= SuperGetMV("MV_1DUP") 								// Sequência das parcelas "1" = 1..9;A..Z;a..z    e   "A" = A..Z
Local nPFI			:= 0													// Controle da numeracao das parcelas de Financiamento (FI) SE1
Local cCodCliFin															// Codigo do Cliente/Financiadora - Para titulos do tipo FI (Financiamento)
Local cCliFin																// Nome do Cliente/Financiadora - Para titulos do tipo FI (Financiamento)
Local cLojaFin																// Loja do Cliente
Local nPerJur 		:= SuperGetMV("MV_TXPER")								// Parametros MV_TXPER
Local nPVA			:= 0													// Controle de numeracao das parcelas de Vale (VA) SE1
Local nPVP			:= 0													// Controle de numeracao das parcelas de Vale Presente (VP)
Local nPCC			:= 0													// Controle de numeracao das parcelas de Cartao de Credito (CC) SE1
Local nPCD			:= 0													// Controle de numeracao das parcelas de Cartao de Debito (CD) SE1
Local nPCO			:= 0													// Controle de numeracao das parcelas de Convenio (CO) SE1
Local nPDI      	:= 0													// Controle de numeracao das parcelas de Dinheiro SE1 - Localizacoes
Local nMoedaBco		:= 1													// Moeda do Banco vigente para gravaçao no SE5 - Localizações                      
Local nRndBco		:= 1													// Casas decimais do Banco vigente para gravaçao no SE5 - Localizações                      
Local nPOU			:= 0													// Controle de numeracao das parcelas de Outros SE1
Local aRegSE1 		:= {} 													// Matriz para acumulo do registros do SE1 para gerar comissao online.
Local nRecnoSA1 	:= 0													// Variavel para guardar o Registro do cliente
Local cOrigem 		:= If(FunName()=="RPC", "FATA701", FunName()) 			// Origem

Local aAreaSA6      := {}													// Area do SA6
Local cL1Doc		:= ""													// Documento do SL1
Local cMvLjPref		:= SuperGetMV("MV_LJPREF")								// Regra para gravacao do SF2->F2_PREFIXO
Local nRndMoed1 	:= MsDecimais(1)										// Arredondamento para localizacoes
Local cDocCred      := ""													// Documento Credito
Local nRecnoSE1     := 0													// Recno do SE1
Local cContaCx      := "."													// Caixa
Local cAgenciaCx    := "."													// Agencia
Local nImpostos     := 0													// Impostos
Local nRestPIS      := 0													// PIS
Local nRestCSLL     := 0													// CSLL
Local nRestCOFI     := 0													// Cofins
Local nRestINSS     := 0													// INSS
Local lFirstDupRec  := .T.													// Controle para recebimento de duplicatas
Local nTotAbat      := 0													// Total abatimento
Local cCliAbat      := ""													// Cliente abatimento
Local cLojAbat      := ""													// Loja abatimento
Local cPrefAbat     := ""													// Prefixo abatimento
Local cNumAbat      := ""													// Numero abatimento
Local cParcelaAbat  := ""													// Parcela abatimento
Local cLoteAbat     := ""													// Lote abatimento
Local cBaixaAbat    := ""													// Baixa abatimento
Local cMV_FORMCRD   := SuperGetMV("MV_FORMCRD",,"CH/FI")  					// Formas de pagamento que devem ter analise de credito - SIGACRD
Local aAliasSE1     := {}													// Alias SE1
Local aDadosFin     := {}                              						// Array com as parcelas da venda, integracao SIGACRD
Local lpTPAbISS     := ( SuperGetMV("MV_TPABISS", NIL, "1") == "2" )		// GetMv do MV_TPABISS
Local nTotNFISS     := 0													// Total NF ISS
Local nRestISS      := 0													// RestISS
Local nLoopParc     := 0													// Total de parcelas
Local nRestDiv      := 0													// Resto da divisao
Local cSeek         := ""													// Variavel de busca
Local cParcTEF      := ""                       							// Conteudo do campo L4_PARCTEF - tipo de parcelamento(Client SiTEF DLL)
Local lAltParcela   := .T.													// Altera parcela
Local lJurAdm       := .F.                     								// Define se os juros sao da Administradora
Local lTemSL4Parc   := .T.                     								// Verifica se o campo L4_PARCTEF existe na base
Local nTotNfIRRF	:= 0 													// Total Nf IRRF
Local nRestIRRF		:= 0													// Resto do IRRF
Local nDecimal		:= TamSX3("E1_BASCOM1")[2] 								// N@ de decimais considerados no calculo
Local nRatFrete		:= 0													// Posicao no array
Local nPosImpCheque := 0                       								// Posicao da parcela no array aImpCheque para gravar o campo EF_IMPRESS
Local nTamCodSAE    := TamSx3("AE_COD")[1]    								// Tamanho do campo AE_COD
Local nTamE1_PREFIXO:= TamSX3("E1_PREFIXO")[01]								// Tamanho do campo E1_PREFIXO
Local nTamE1_PARCELA:= TamSX3("E1_PARCELA")[01]								// Tamanho do campo E1_PARCELA
Local nTamA6_AGENCIA:= TamSX3("A6_AGENCIA")[1]								// Tamanho do campo A6_AGENCIA
Local l040duprec 	:= .T.					   								// Controle para so gerar contador da compra na primeira vez na A040DupRec 
Local nContaParc	:= 1					   								// Contador para numero de parcelas
Local lUsaSPB		:= SpbInUse() .AND. (SE1->(FieldPos("E1_MODSPB")) > 0)	// Controle para uso do SPB
Local lVerEmpres    := Lj950Acres(SM0->M0_CGC)								// Verifica as filiais da trabalharam com acrescimento separado								
Local aRegNomE1		:= {}													// Array com as informacoes do titulo
Local nX			:= 0													// Contador
Local lNotFinPro	:= .F.													// Verifica se pode incluir informacoes no aRegNomE1
Local nTamSx3A1		:= TamSx3("A1_COD")[1]									// Tamanho do A1_COD
Local cMvFiliais	:= SuperGetMV("MV_FILACRS",,"01")   					// Filiais que trabalham com o conceito de acrescimo.
Local cNumOrc		:= SL1->L1_NUM									    	// Numero do Orcamento
Local lScreen		:= If(_lScreen == NIL, .T.,_lScreen)  					// Verifica se exibe as mensagens na tela ou com conout
Local lAdmin		:= .F.													// Utilizada para quebrar ou nao o Titulo por Administradora.
Local aBkpRcb       := aClone(aReceb)										// Backup do Array aReceb, para restauracao apos criacao dos Titulos de Contas a Pagar.
Local cParcela		:= PadR(SuperGetMV("MV_1DUP"), nTamE1_PARCELA)			// Variavel utilizada para definicao da Parcela do Contas a Receber
Local nPosDin		:= 0													// Posicao do Dinheiro, dentro do Array 'aReceb'
Local cMvSimb1		:= SuperGetMV("MV_SIMB1")								// Simbolo da Moeda 1 do Sistema
Local lAglutina     := .F.													// Controla se aglutina os titulos ou nao, DEFAULT nao aglutina
Local aRetTp		:= {}													// Retorno da Funcao FTVDGrvTpFin, aglutina e financeira propria
Local lAdmProp		:= .F.													// Retorna se a administradora e' propria
Local cWhileSE1		:= ""													// Variavel de busca no SE1
Local aBaixas		:= {}													// Array utilizado para o calculo das comissoes
Local nComis		:= 0										 			// Valor da comissao para o item
Local nPos			:= 0													// Auxiliar para posicionamento do vetor aVendedor
Local aLista		:= {} 
Local lRetFTVDTES     :=.T.													// Lista de verificação de valores
Local aFinProp      := {}                                                  	// Array para armazenar se a administradora financeira tem financiamento proprio
Local lAtuSalDup    := .T. 													// Controla se atualiza o saldo de duplicatas 
Local lAbatOrc		:= .F.
Local lPedido		:= .F.													// Controla se a venda tem pedido
Local lRet			:= .T.													// Retorno Logico
Local aAreaSE1      := {}                                                  	// Area do SE1 para recuperar na atualizacao do Contas a Receber
Local lUsaVP		:= SuperGetMV("MV_LJVALEP",,.F.)  						// Utiliza Vale Presente
Local cNatureza		:= ""													// Natureza da operacao
Local nBaseCom		:= 0													// Base da comissao
Local lGerInt      	:= SuperGetMV("MV_LJGRINT",.F.,.F.)						// Verifica se a integracao esta habilitada
Local lFtvdTaxa		:= Iif( ExistBlock("FtvdTaxa"), .T., .F.)				//P.E. Alteração da taxa admin.
Local nTaxa			:= 0
Local cHist         := ""													// Historico do cheque recebido 
Local nIhist																// Contador Historico
Local cFormaAnt		:= ""													// Utilizada para quebra das Formas de Pagamento
Local cDocTEF       := ""
Local cNSUTEF       := ""
Local aAdmValTax	:= {}
Local lAliasMEN	:= AliasInDic("MEN")
Local nPosaPgSin	:= 0
Local lMVTELAFIN	:= SuperGetMv("MV_TELAFIN",,.T.)		// Define se mostra a tela de administradora
Local aBAKReceb	:= {}
Local nQtdCC		:= 0
Local nQtdCD		:= 0
Local lRetemPCC 	:= .F.
Local lAtuSldNat 	:= FindFunction("AtuSldNat") .AND. AliasInDic("FIV") .AND. AliasInDic("FIW")

DEFAULT lFinanceiro	:= .T.													// Se gera financeiro
DEFAULT aReceb 		:= {}													// Titulos a receber
DEFAULT aVendedor	:= {}													// Vendedores utilizados no SL2, para gravacao no financeiro
DEFAULT aNccItens 	:= {}													// Nccs
DEFAULT aRecSE1     := {}                     								// Array com os recnos dos registros do SE1 
DEFAULT nNccUsada	:= 0													// Nccs usadas
DEFAULT nNccGerada	:= 0                                                 	// NCC geradas
DEFAULT nValPIS     := 0													// Valor do PIS
DEFAULT nValCSLL    := 0													// Valor do CSLL
DEFAULT nValCOFI    := 0                                                	// Valor COFIN
DEFAULT nBaseDup    := 0													// Base para duplicata
DEFAULT aImpCheque  := {}     												// Controla que cheque foi impresso para gravar no EF_IMPRESS   
DEFAULT nMoedaCor   := 1													// Moeda Corrente
DEFAULT nPerJur := 0
DEFAULT	lOriFun := .F.
DEFAULT	cL1Serie		:= ""												// Serie do SL1
DEFAULT nBasePIS    := 0													// Base de calculo do PIS
DEFAULT nBaseCSLL   := 0													// Base de calculo do CSLL
DEFAULT nBaseCOFI   := 0													// Base de calculo do COFINS
Default nValINSS 	:= 0													// Valor INSS 	
Default nValIRRF 	:= 0													// Valor IRRF
DEFAULT nBaseINSS	:= 0													// Base de calculo do INSS
DEFAULT nBaseIRRF	:= 0													// Base de calculo do IRRF
DEFAULT nOpc		:= 0
lRetemPCC := LjRetemPCC(SL1->L1_VLRTOT, nValPIS, nValCOFI, nValCSLL)
If !lRetemPCC
	nValPIS  := 0
	nValCOFI := 0
	nValCSLL := 0
	nBasePIS := 0
	nBaseCOFI:= 0
	nBaseCSLL:= 0
EndIf
                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Cria vetor que sera utilizado para gravacao das parcelas se o mesmo nao foi informado    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aReceb)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// Posiciona o SA1     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Posiciona o SL2  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL2->(DbSetOrder(1))
	SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
	                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Posiciona o SL4  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL4->(DbSetOrder(1))
	SL4->(DbSeek(xFilial("SL4")+SL1->L1_NUM))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tipo de Parcelamento ("0" - Estabelecimento / "1" - Administradora) + Quantidade de Parcelas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->(FieldPos("L1_PARCTEF")) > 0
	   cParcTEF  := SL1->L1_PARCTEF	
	Else
	   cParcTEF  := ""       
	EndIf
	lTemSL4Parc  := SL4->(FieldPos("L4_PARCTEF")) > 0
	
	While !SL4->(Eof()) .AND. xFilial("SL4") == SL4->L4_FILIAL .AND. SL1->L1_NUM == SL4->L4_NUM .AND. Empty(SL4->L4_ORIGEM)
	
	    If lTemSL4Parc .AND. !Empty(SL4->L4_PARCTEF)
	       cParcTEF  := SL4->L4_PARCTEF	
	    EndIf

		If lScreen
		    If lUsaTEF .AND. cTiptef == TEF_CLISITEF                            
		        If AllTrim(SL4->L4_FORMA) $ __FORMATEF
		             nPosForma := Ascan(oTEF:aRetCartao, {|x| AllTrim(x:cForma)+AllTrim(x:cIDCart) == AllTrim(SL4->L4_FORMA)+AllTrim(SL4->L4_FORMAID) } )
	
	                 If nPosForma > 0
		             	cDocTEF  := oTef:aRetCartao[nPosForma]:cNsuAutor   
	                    cNSUTEF  := oTef:aRetCartao[nPosForma]:cNsuSitef    
	                 EndIf                     
	            EndIf                     
	        EndIf
		Else
			cDocTEF  := SL4->L4_DOCTEF   
	        cNSUTEF  := SL4->L4_NSUTEF    
		EndIf		
	
	    Aadd(aReceb,{SL4->L4_DATA,;      //Data de vencimento
			         SL4->L4_VALOR,;     //Valor da parcela
			         SL4->L4_FORMA,;     //Forma de recebimento
			         SL4->L4_ADMINIS,;   //Codigo e nome da Administradora
			         SL4->L4_NUMCART,;   //Numero do cartao/cheque/vale-presente
			         SL4->L4_AGENCIA,;   //Agencia do cheque
			         SL4->L4_CONTA,;     //Numero da conta do cheque
			         SL4->L4_RG,;        //RG do portador do cheque
			         SL4->L4_TELEFON,;   //Telefone do portador do cheque
			         SL4->L4_TERCEIR,;   //Indica se o cheque e de terceiros
			         If(cPaisLoc == "BRA",1,SL4->L4_MOEDA),; //Moeda da parcela
			         cParcTEF,;          //Tipo de parcelamento(Client SiTEF DLL)
		   	 		 If(SL4->(FieldPos("L4_ACRSFIN")) > 0,SL4->L4_ACRSFIN,0),;//Acrescimo Financeiro
		   	 		 SL4->L4_NOMECLI,;		//Nome Emitente quando cheque de terceiro		 
		   	 		 If(SL4->(FieldPos("L4_FORMAID")) > 0,SL4->L4_FORMAID," ")	,;	//ID do Cartao de Credito ou Debito
      			   	cNSUTEF,; // NSU da trasacao TEF
	    		   	cDocTEF }) // Num. Documento TEF
	
		If ! SAE->(DbSeek(xFilial("SAE")+Left(SL4->L4_ADMINIS,nTamCodSAE))) .AND.;
			AllTrim(SL4->L4_FORMA) $ "FI/CC/CD"
			FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 1)" + STR0071+SL1->L1_NUM+Chr(10)+STR0005+AllTrim(SL4->L4_ADMINIS)) //"Orcamento:" ### "Financiadora nao encontrada: "
			FTVDGravaErr()
			Return (.F.)
		EndIf
		SL4->(DbSkip())
	End
EndIf

If SuperGetMV("MV_RTIPFIN", NIL, .F.)
	nImpostos := Len( aReceb )
Else
	nImpostos := 1
EndIf

nLoopParc  := Len( aReceb )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a posicao da Condicao de Pagamento Dinheiro,³
//³dentro do Array aReceb, para gravacao com a posicao  ³
//³correta.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosDin := 	Ascan(aReceb, {|x| AllTrim(x[__FORMA]) == AllTrim(cMvSimb1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Reajuste dos valores de Pis/COFInS nas parcelas   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Verifica se o cliente recolhe ou nao o ISS ( A1_RECISS: 1=Sim )
If ( If( lpTPAbISS .And. FTVDAbISS(SL1->L1_CONDPG,SL1->L1_FORMPG), SL1->L1_VALISS, 0 ) ) > 0 .AND. ;
	( nLoopParc <> 1 .OR. (nLoopParc == 1 .AND. aReceb[1][2] > 0) )
	
	For i := 1 to nLoopParc
		aReceb[i][2]+= NoRound(( ( If( ! lpTPAbISS, 0, SL1->L1_VALISS ) ) / nLoopParc ),nRndMoed1)
		nRestDiv 	+= NoRound(( ( If( ! lpTPAbISS, 0, SL1->L1_VALISS ) ) / nLoopParc ),nRndMoed1)
	Next i
	           
	If nRestDiv < (  If( ! lpTPAbISS, 0, SL1->L1_VALISS ) )
		aReceb[nLoopParc][2] += ( If( ! lpTPAbISS, 0, SL1->L1_VALISS ) ) - nRestDiv
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Cria array de vendedores utilizados no SL2, para gravacao no financeiro caso o array nao tenha sido informado |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(aVendedor)    
	DbSelectArea("SL2")
	DbSetOrder(1)
	DbSeek(xFilial("SL2")+SL1->L1_NUM)
	While !Eof() .AND. SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM
		If ! Empty(SL2->L2_VEND)						
				
				DbSelectArea("SA3")
				DbSetOrder(1)
				SA3->(DbSeek(xFilial("SA3") + SL2->L2_VEND))							
				
				DbSelectArea("SB1")
				DbSetOrder(1)
				SB1->(DbSeek(xFilial("SB1") + SL2->L2_PRODUTO))		
				
				Do Case
					Case ! Empty(SB1->B1_COMIS)
						nComis := SB1->B1_COMIS
					Case ! Empty(SA3->A3_COMIS)
						nComis := SA3->A3_COMIS
					OtherWise
						nComis := SA1->A1_COMIS
				EndCase				
				
				nPos 	:= Ascan( aVendedor, { |x| x[1] = SL2->L2_VEND } )
				If nPos == 0
					Aadd(aVendedor, {SL2->L2_VEND, nComis, SL2->L2_VLRITEM,((SL2->L2_VLRITEM*nComis)/100),1} )					
				Else
					aVendedor[nPos][3] += SL2->L2_VLRITEM					
					aVendedor[nPos][4] += (SL2->L2_VLRITEM*nComis)/100
					aVendedor[nPos][5] += 1
				EndIf		
		EndIf
		SL2->(DbSkip()) 
	End 	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Proporcionaliza a comissao da venda, de acordo com a³
	//³comissao para cada item                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	For nPos := 1 to Len(aVendedor)	
		If aVendedor[nPos][5] > 1
			aVendedor[nPos][2] := (aVendedor[nPos][4] / aVendedor[nPos][3]) * 100						
		EndIf
	Next nPos
	
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o tratamento dos campos L1_DOC / L1_DOCPED e L1_SERIE / L1_SERPED   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cL1Doc	  := If(Empty(SL1->L1_DOC),SL1->L1_DOCPED,SL1->L1_DOC)
nTotNFISS := SL1->L1_VALISS

If SL1->(FieldPos("L1_VALIRRF")) > 0
	nTotNFIRRF:= SL1->L1_VALIRRF
Else                                                                         
	nTotNFIRRF:= 0
EndIf

If (cOrigem =="FATA701" .AND. SL1->L1_TIPO=="P") .OR. (cOrigem =="LOJA010" .AND. (SL1->L1_TIPO =="P" .OR. !Empty(SL1->L1_DOCPED)))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o parametro foi alterado, pois qdo eh gerado um pedido nao  ³
	//³eh feita a gravacao do SF2, sendo impossivel gravar o SF2->F2_SERIE     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lPedido := .T.
	If AllTrim(Upper(cMvLjPref)) == "SF2->F2_SERIE"
		cL1Serie	:= If(Empty(SL1->L1_SERIE),SL1->L1_SERPED,SL1->L1_SERIE)
	Else
		cL1Serie	:= &(cMvLjPref)
	EndIf
Else
    cL1Serie	:= &(cMvLjPref)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ No caso de pedido verifica se existe algum registro no SE1 do mesmo tipo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                 
If lPedido .AND. !lScreen
	aAliasSE1    := SE1->( GetArea() )
	DbSelectArea("SE1")
	DbSetOrder(1)	// 	E1_FILIAL+E1_PREFIXO+E1_NUM
	If DbSeek(xFilial("SE1")+cL1Serie+SL1->L1_DOCPED)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ja existe um titulo do mesmo tipo  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                 		
		While !Eof() .AND. (xFilial("SE1")+cL1Serie+SL1->L1_DOCPED) == (SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM )
			For nX := 1 To Len(aReceb)
				If AllTrim(aReceb[nX][__FORMA]) == AllTrim(SE1->E1_TIPO)
					FTVDGravaLog( lScreen,cNumOrc,STR0071+SL1->L1_NUM+Chr(10)+"TITULO e PREFIXO ja existe no SE1:"+SE1->E1_NUM+SE1->E1_PREFIXO) //"Orcamento:" ### "TITULO e PREFIXO ja existe no SE1 "
					lRet := .F.
				EndIf	
		   	Next nX 
			SE1->(DbSkip())
		End   	
	EndIf
	RestArea( aAliasSE1 )
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao de Contas a Receber ja' baixado                                                                          ³
//³ Foi tirada a condicao lfinanceiro para que em dinheiro E1 e E5 sejam atualizados                                     ³
//³                                                                                                                      ³
//³ ??? - Se o usuario pode alterar o pagamento na entrega (lFinanceiro:=.F.) entao nem o dinheiro deveria ser gravado...³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 72 .AND. lRet
   lRetFTVDTES := KEXF580()
EndIf

If lRet .AND. ExistBlock("FTVDTES",,.T.) 
	lRetFTVDTES := ExecBlock("FTVDTES",.F.,.F.)
	If ValType(lRetFTVDTES) <> "L"
		lRetFTVDTES := .T.
	Endif
EndIf

If lScreen .AND.lRet
	lAbatOrc := FTVDAbatOrc()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| SE (Dinheiro maior que zero                                                              |
//|     OU (o abatimento foi total E este orcamento nao seja proveniente de uma reserva))    |
//| E o FTVDTES retornou verdadeiro E Brasil)                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (SL1->L1_DINHEIR > 0 .OR. lAbatOrc ) .AND. lRetFTVDTES .AND. (cPaisLoc == "BRA") .AND.lRet

	RecLock( "SE1",.T.)
	SE1->E1_FILIAL	:= xFilial("SE1")
	If lPedido
		REPLACE SE1->E1_NUM		WITH SL1->L1_DOCPED
		REPLACE SE1->E1_PREFIXO	WITH cL1Serie
		REPLACE SE1->E1_PORTADO	WITH xNumCaixa()
	Else	
		REPLACE SE1->E1_NUM		WITH SL1->L1_DOC
		REPLACE SE1->E1_PREFIXO	WITH SF2->F2_PREFIXO
		REPLACE SE1->E1_PORTADO	WITH SL1->L1_OPERADO
	EndIf
	SE1->E1_AGEDEP	:= ".    "
	SE1->E1_CONTA	:= "."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o dinheiro for zero, joga o valor do abatimento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->(FieldPos("L1_ABTOPCC")) > 0 .AND. SL1->L1_DINHEIR == 0
		REPLACE SE1->E1_VALOR	WITH SL1->L1_ABTOPCC
	Else                                                                                                                             
		If nPosDin > 0
			REPLACE SE1->E1_VALOR	WITH aReceb[nPosDin][__VALOR]
		Else
			REPLACE SE1->E1_VALOR	WITH SL1->L1_DINHEIR
		EndIf
	EndIf                           
	
	If Empty(SL1->L1_EMISNF)	                            
		REPLACE SE1->E1_EMISSAO	WITH dDatabase
		REPLACE SE1->E1_EMIS1	WITH dDatabase
		REPLACE SE1->E1_VENCTO	WITH dDatabase
	Else
		REPLACE SE1->E1_EMISSAO	WITH SL1->L1_EMISNF
		REPLACE SE1->E1_EMIS1	WITH SL1->L1_EMISNF
		REPLACE SE1->E1_VENCTO	WITH SL1->L1_EMISNF
	EndIf	
	
	REPLACE SE1->E1_PARCELA	WITH " "
	REPLACE SE1->E1_VENCREA	WITH DataValida(SE1->E1_VENCTO,.T.)
	REPLACE SE1->E1_VENCORI	WITH SE1->E1_VENCTO
	REPLACE SE1->E1_CLIENTE	WITH SA1->A1_COD
	REPLACE SE1->E1_LOJA	WITH SA1->A1_LOJA
	REPLACE SE1->E1_NOMCLI	WITH SA1->A1_NOME
	REPLACE SE1->E1_TIPO	WITH cMvSimb1
	REPLACE SE1->E1_SITUACA	WITH IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,cMvSimb1,SE1->E1_PORTADO),"0") 
	REPLACE SE1->E1_SALDO	WITH 0
	REPLACE SE1->E1_MOEDA	WITH 1
	REPLACE SE1->E1_NATUREZ	WITH &(SuperGetMV("MV_NATDINH"))
	REPLACE SE1->E1_VLCRUZ	WITH xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
	REPLACE SE1->E1_NUMNOTA	WITH SE1->E1_NUM
	
	If lPedido 
		REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERPED
	Else                                              
		REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERIE
	EndIf	
	
	REPLACE SE1->E1_FILORIG	WITH cFilAnt
	REPLACE SE1->E1_HIST	WITH "VENDA EM DINHEIRO"
	REPLACE SE1->E1_STATUS	WITH "B"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se Existir o Campo E1_NumMov,Grava o Numero do Ultimo Movimento do SLW ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SE1->(FieldPos("E1_NUMMOV"))>0
		REPLACE SE1->E1_NUMMOV	WITH FTVDNumMov()
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SED")
	DbSetOrder(1)
	DbSeek(xFilial("SED")+SE1->E1_NATUREZ)

	If SED->ED_CALCISS=="S"
		SE1->E1_ISS     := NoRound(( nTotNFISS / nImpostos ), 2)
		nRestISS        += SE1->E1_ISS
		If 1 == nImpostos
			SE1->E1_ISS += ( nTotNFISS - nRestISS )
			nTotNFISS   := nRestISS := 0
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuar o calculo do IRRF conforme natureza         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SE1->E1_IRRF := NoRound(nTotNFIRRF/nImpostos,2)
	nRestIRRF += SE1->E1_IRRF
	If 1 == nImpostos
		SE1->E1_IRRF += nTotNFIRRF - nRestIRRF
		nTotNFIRRF  := nRestIRRF := 0
	EndIf
					
	For nVend := 1 To Min(Len(aVendedor),5) // So existem 5 campos no SD2 e SE1
		nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRTOT) * SL1->L1_DINHEIR,nDecimal )
		&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
		&("SE1->E1_COMIS"+Str(nVend,1))  := aVendedor[nVend][2]
		&("SE1->E1_BASCOM"+Str(nVend,1)) := nBaseCom
	Next nVend

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desconta Frete da base de calculo, caso esteja setado no cadastro de vendedores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA3->(DbSetOrder(1))
	For nVend := 1 To Min(Len(aVendedor),5)
		If SA3->(DbSeek(xFilial("SA3")+aVendedor[nVend][1]))
		If ( SA3->A3_FRETE == "N" )
				nRatFrete		:= (aVendedor[nVend][3] * 100) / SL1->L1_VLRLIQ	//Em % o valor da parcela
			nRatFrete		:= (nRatFrete * SL1->L1_FRETE) / 100			//Calcula o proporcional do frete
				&("SE1->E1_BASCOM"+Str(nVend,1)):= Round(&("SE1->E1_BASCOM"+Str(nVend,1)) - nRatFrete,nDecimal)	//Calcula a base de comissao descontando o frete
		EndIf
	EndIf                            
	Next nVend                          
	REPLACE SE1->E1_BAIXA	WITH SL1->L1_EMISNF
	REPLACE SE1->E1_VALLIQ	WITH SE1->E1_VALOR
	REPLACE SE1->E1_ORIGEM	WITH cOrigem
	REPLACE SE1->E1_MULTNAT	WITH "2"
	REPLACE SE1->E1_FLUXO	WITH "S"
	
	If cPaisLoc == "BRA" .AND. lFirstDupRec
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo para o valor do PIS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->E1_PIS := NoRound(nValPIS/nImpostos,2)
		nRestPIS  += SE1->E1_PIS
		If nImpostos == 1
			SE1->E1_PIS += nValPIS - nRestPIS
			nValPIS  := 0
			nRestPIS := 0
		EndIf

		If SE1->(FieldPos("E1_SABTPIS")) > 0
			REPLACE SE1->E1_SABTPIS WITH SE1->E1_PIS
		EndIf
		
		REPLACE SE1->E1_BASEPIS WITH nBasePIS
						  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo para o valor do Cofins³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->E1_COFINS := NoRound(nValCOFI/nImpostos,2)
		nRestCOFI += SE1->E1_COFINS
		If nImpostos == 1
			SE1->E1_COFINS += nValCOFI-nRestCOFI
			nValCOFI  := 0
			nRestCOFI := 0
		EndIf                             

		If SE1->(FieldPos("E1_SABTCOF")) > 0
			REPLACE SE1->E1_SABTCOF WITH SE1->E1_COFINS
		EndIf
		
		REPLACE SE1->E1_BASECOF WITH nBaseCOFI

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo para o valor do CSLL  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		SE1->E1_CSLL := NoRound(nValCSLL/nImpostos,2)
		nRestCSLL += SE1->E1_CSLL
		If nImpostos == 1
			SE1->E1_CSLL += nValCSLL-nRestCSLL
			nValCSLL  := 0
			nRestCSLL := 0
		EndIf
		
		If SE1->(FieldPos("E1_SABTCSL")) > 0
			REPLACE SE1->E1_SABTCSL WITH SE1->E1_CSLL
		EndIf		
		
		REPLACE SE1->E1_BASECSL WITH nBaseCSLL
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo para o valor do INSS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		SE1->E1_INSS := NoRound(nValINSS/nImpostos,2)
		nRestINSS += SE1->E1_INSS
		If nImpostos == 1
			SE1->E1_INSS += nValINSS-nRestINSS
			nValINSS  := 0
			nRestINSS := 0
		EndIf
		
		REPLACE SE1->E1_BASEINS WITH nBaseINSS
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo para o valor do IRRF  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		SE1->E1_IRRF := NoRound(nValIRRF/nImpostos,2)
		nRestIRRF += SE1->E1_IRRF
		If nImpostos == 1
			SE1->E1_IRRF += nValIRRF-nRestIRRF
			nValIRRF  := 0
			nRestIRRF := 0
		EndIf
		
		If SE1->(FieldPos("E1_SABTIRF")) > 0
			REPLACE SE1->E1_SABTIRF WITH SE1->E1_IRRF
		EndIf		
		
		REPLACE SE1->E1_BASEIRF WITH nBaseIRRF

	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta a modalidade de pagamento quando o parametro³
	//³MV_USASPB estiver ativo                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaSPB
		SE1->E1_MODSPB	:= "1"
	EndIf
	
	SE1->( MsUnlock())

	If lOriFun .AND. lGerInt
		oIntVenda:Inserir("SE1", xFilial("SE1") +  SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO, "1", "3")
    EndIf

	aAdd( aRegSE1, SE1->(Recno()) )
    aAdd( aFinProp, .F. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacao de titulos a receber, gerando todos os dados³
	//³complementares a uma implantacao de titulo.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFirstDupRec              
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 2) Antes da Rotina A040DupRec")
		A040DupRec(cOrigem,.T.,nBaseDup, lRetemPCC, lpTPAbISS, .F. )
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 3) Depois da Rotina A040DupRec")
		
		If !SuperGetMV("MV_RTIPFIN", NIL, .F.)
			lFirstDupRec := .F.
		EndIf
	EndIf	
	
	SE1->( DbGoTo( aRegSE1[Len(aRegSE1)] ) )
	
	If (SE1->E1_PIS + SE1->E1_CSLL + SE1->E1_COFINS + SE1->E1_ISS ) > 0  // Acrescentado a retenção Iss
		cCliAbat     := SE1->E1_CLIENTE
		cLojAbat     := SE1->E1_LOJA
		cPrefAbat    := SE1->E1_PREFIXO
		cNumAbat     := SE1->E1_NUM
		cParcelaAbat := SE1->E1_PARCELA
		cLoteAbat    := SE1->E1_LOTE
		
		aAliasSE1    := SE1->( GetArea() )
		
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 4) antes da Rotina SumAbatRec")
		nTotAbat := SumAbatRec(cPrefAbat,cNumAbat,cParcelaAbat,1,"S",dDataBase)
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 5) Depois da Rotina SumAbatRec")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apos rodar a funcao acima "SumAbatRec", o alias __SE1 eh criado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Select( "__SE1" ) <> 0
			DbSelectArea( "__SE1" )
			DbCloseArea()
		EndIf
		
		DbSelectArea( "SE1" )
		DbSetOrder(2)
		SE1->(DbSeek(xFilial("SE1")+cCliAbat+cLojAbat+cPrefAbat+cNumAbat+cParcelaAbat))
		
		While !EOF() .AND. E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA == ;
			xFilial( "SE1" )+cCliAbat+cLojAbat+cPrefAbat+cNumAbat+cParcelaAbat
			
			IF E1_TIPO $ MVABATIM+"/"+MVIRABT+"/"+MVINABT+"/"+MVPIABT+"/"+;
				MVCFABT+"/"+MVCSABT
				cBaixaAbat   := E1_BAIXA
				RecLock( "SE1" )
				REPLACE E1_SALDO	  WITH 0
				If Empty(SL1->L1_EMISNF)				
					REPLACE E1_BAIXA	  WITH dDatabase
					REPLACE E1_MOVIMEN    WITH dDatabase
				Else
					REPLACE E1_BAIXA	  WITH SL1->L1_EMISNF
					REPLACE E1_MOVIMEN    WITH SL1->L1_EMISNF
				EndIf				
				REPLACE E1_LOTE	      WITH cLoteAbat
				REPLACE E1_STATUS     WITH "B"
				REPLACE E1_SDACRES    WITH 0
				REPLACE E1_SDDECRE    WITH 0
				MsUnlock()
			EndIf
			DbSkip()
			
		End
	
		RestArea( aAliasSE1 )
		
	EndIf


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A funcao A040DUPREC Abre o titulo porque não foi gerado o SE5 para ele, sendo assim³
	//³forço a baixa e gero o SE5 com os valores sem o abatimento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbSelectArea( "SE1" )
	DbGoTo( aRegSE1[Len(aRegSE1)] )
	RecLock( "SE1", .F. )
	REPLACE E1_SALDO	  WITH 0
   	If SE1->E1_ISS > 0 .And. FTVDAbISS(SL1->L1_CONDPG,SL1->L1_FORMPG) .And. !lpTPAbISS
		REPLACE SE1->E1_VALOR	  WITH SE1->E1_VLCRUZ
	Endif
	If Empty(SL1->L1_EMISNF)
		REPLACE E1_BAIXA	WITH	dDatabase
		REPLACE E1_MOVIMEN	WITH	dDatabase
		REPLACE E1_EMIS1	WITH	dDatabase
	Else
		REPLACE E1_BAIXA	WITH	SL1->L1_EMISNF
		REPLACE E1_MOVIMEN	WITH	SL1->L1_EMISNF
		REPLACE E1_EMIS1 	WITH	SL1->L1_EMISNF
	EndIf	
	REPLACE E1_STATUS     WITH "B"
	REPLACE E1_VALLIQ     WITH E1_VALOR - nTotAbat
	MsUnlock()
	
	If ExistBlock("FTVDDEPSE1")
		ExecBlock("FTVDDEPSE1",.F.,.F.)
	EndIf
	
	RecLock("SE5" , .T. )
	REPLACE SE5->E5_FILIAL		WITH xFilial("SE5")
	REPLACE SE5->E5_FILORIG		WITH cFilAnt
	REPLACE SE5->E5_TIPODOC		WITH "LJ"
	REPLACE SE5->E5_VALOR		WITH SE1->E1_VALOR - nTotAbat
	REPLACE SE5->E5_BANCO		WITH SL1->L1_OPERADO
	REPLACE SE5->E5_AGENCIA 	WITH "."
	REPLACE SE5->E5_CONTA		WITH "."
	REPLACE SE5->E5_DATA		WITH If(Empty(SL1->L1_EMISNF),dDatabase,SL1->L1_EMISNF)
	REPLACE SE5->E5_DTDIGIT		WITH dDatabase
	REPLACE SE5->E5_DTDISPO		WITH SE1->E1_EMISSAO
	REPLACE SE5->E5_PREFIXO		WITH SE1->E1_PREFIXO
	REPLACE SE5->E5_NUMERO		WITH SE1->E1_NUM
	REPLACE SE5->E5_PARCELA		WITH SE1->E1_PARCELA
	REPLACE SE5->E5_TIPO		WITH SE1->E1_TIPO
	REPLACE SE5->E5_SEQ			WITH "01"
	REPLACE SE5->E5_NATUREZ		WITH SE1->E1_NATUREZ
	REPLACE SE5->E5_CLIFOR		WITH SE1->E1_CLIENTE
	REPLACE SE5->E5_CLIENTE 	WITH SE1->E1_CLIENTE
	REPLACE SE5->E5_LOJA		WITH SE1->E1_LOJA
	REPLACE SE5->E5_RECPAG		WITH "R"
	REPLACE SE5->E5_HISTOR		WITH STR0009  // "BAIXA REF VENDA EM DINHEIRO"
	REPLACE SE5->E5_MOTBX		WITH "NOR" 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se Existir o Campo E5_NumMov,Grava o Numero do Ultimo Movimento do SLW ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SE5->(FieldPos("E5_NUMMOV"))>0
		REPLACE SE5->E5_NUMMOV WITH  FTVDNumMov()
	EndIf

	SE5->(MsUnlock())

	If lOriFun .AND. lGerInt
		oIntVenda:Inserir("SE5", xFilial("SE5") + SE5->E5_NATUREZ + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA + SE5->E5_TIPO + DTOS(dDatabase), "4", "3")
    EndIF
	
	//Array para calculo das comissoes
	Aadd(aBaixas,	{SE5->E5_MOTBX,	SE5->E5_SEQ, SE5->(Recno()) })

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza saldo do BANCO Caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 6) antes da Rotina AtuSalBco")
	AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
	FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 7) Depois da Rotina AtuSalBco")
EndIf

If lFinanceiro .AND.lRet
	FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 8) antes da Bloco FTVDTES")
	lFinanceiro := If(ExistBlock("FTVDTES",,.T.),ExecBlock("FTVDTES",.F.,.F.),lFinanceiro)
	FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin - 9) depois da Bloco FTVDTES")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do aRegNomE1                  ³
//³[1] - Codigo da administradora no SAE   ³
//³[2] - Loja da administradora no SAE     ³
//³[3] - Prefixo do SE1                    ³
//³[4] - Numero do SE1                     ³
//³[5] - Parcela no SE1                    ³
//³[6] - Forma no SE1                      ³
//³[7] - Descricao da Administradora no SAE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFinanceiro .AND.lRet
	
	SE4->(DbSetOrder(1))


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao tem problema se nao encontrar pois Condicao Negociada nao e' cadastrada no SE4³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	SE4->(DbSeek(xFilial("SE4")+SL1->L1_CONDPG))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Classifica o Array aReceb, em ordem de:                                           ³
	//³Forma de Pagamento + Administradora + ID do Cartao + Data de Vencimento, para efe-³
	//³tuar a quebra do titulo, caso a Administradora seja diferente entre as parcelas.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
	aSort(aReceb,,,{|x,y| 	x[__FORMA] + x[__ADMINIS] + x[__FORMAID] + DtoS(x[__DATA]) <;
							y[__FORMA] + y[__ADMINIS] + y[__FORMAID] + DtoS(y[__DATA])})

	For i := 1 To Len(aReceb)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para paises diferentes de Brasil a gravacao dos titulos em $ tem que ser ³
		//³realizada pelo array aReceb devido o fato de poder existir recebimento em³
		//³diversas moedas...                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If 	aReceb[i][__VALOR] <= 0 .OR.;
			(AllTrim(aReceb[i][__FORMA]) == SuperGetMV("MV_SIMB1") .AND.;
			cPaisLoc == "BRA")
			Loop
		EndIf
		
		lAltParcela := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona o SA1 -- DbSeek, para não causar lentidão³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))
		
		SAE->(DbSeek(xFilial("SAE")+Left(aReceb[i][__ADMINIS],nTamCodSAE)))
		
		aRetTp := FTVDGrvTpFin( SAE->AE_FINPRO, If( SAE->(FieldPos("AE_AGLPARC")) > 0, SAE->AE_AGLPARC, 2 ) )
		lAglutina	:= aRetTp[1]
		lAdmProp	:= aRetTp[2]		
		
		cSeek := xFilial("SE1") + PadR(cL1Serie, nTamE1_PREFIXO) + cL1Doc + ;
		         cParcela + AllTrim(aReceb[i][__FORMA])

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a Administradora ou o ID do Cartao forem diferentes ³
		//³da parcela anterior, gera um novo titulo.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		lAdmin := .F.
		If i > 1
			If 	aReceb[i][__ADMINIS] <> aReceb[i - 1][__ADMINIS] .OR.;
				aReceb[i][__FORMAID] <> aReceb[i - 1][__FORMAID]
	            lAdmin 		:= .T.
	  		EndIf
	  	EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inserida opção se caso seja GeraTaxa ativado e forma de pagamento = Cartão de Crédito³
		//³Seleciona o plano cadastrado na Administradora financeira, caso retorne              ³
		//³utiliza no lugar de SAE_TAXADM.                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValTaxAdm := 0
		If AllTrim(aReceb[i][__FORMA]) $ "CC|CD" 
			If FindFunction("LJ7_TXADM") .AND. lAliasMEN .AND. MEN->(FieldPos("MEN_TAXADM")) > 0
			    
			    //Valida se existe mais de uma forma de pagamento 
			    //senão pode calcular a taxa de administradora errado
			    nQtdCC := 0
			    nQtdCD := 0
   			    aBAKReceb := aReceb
			    For nI:= 1 to Len(aBakReceb)
			    	If	AllTrim(SAE->AE_TIPO) == AllTrim(aReceb[i][__FORMA]) .AND. ;
			    		(AllTrim(SAE->AE_TIPO) == AllTrim(aBakReceb[nI][__FORMA]))
				    	
				    	If AllTrim(aBAKReceb[nI][__FORMA]) == "CC"
		                	nQtdCC += 1
	    	            ElseIf AllTrim(aBAKReceb[nI][__FORMA]) == "CD"
							nQtdCD += 1
						EndIf
					EndIf
				Next nI
				
				nI := Iif( nQtdCC > 0, nQtdCC, nQtdCD )
				
				If nI > 0			    
				    
				    // Procura no array aPgtosSint por FORMA+ID informado do cartao
					nPosaPgSin := aScan( aPgtosSint,{|x| Alltrim(x[1])+Alltrim(x[4]) == Alltrim(aReceb[i][__FORMA])+Alltrim(aReceb[i][__FORMAID]) })				
									
					If lMVTELAFIN .AND. nPosaPgSin > 0
						// aPgtosSint[nPosaPgSin][2] - Quantidade de parcelas					
						// aPgtosSint[nPosaPgSin][3] - Valor total das parcelas 
						aAdmValTax := LJ7_TxAdm( SAE->AE_COD, aPgtosSint[nPosaPgSin][2], aPgtosSint[nPosaPgSin][3] )
					
			    	    If Len(aAdmValTax) > 0
			        		nValTaxAdm := aAdmValTax[3]
			    	    EndIf
			    	Endif
			    	    
		    	EndIf
		    EndIf                             
		    // Se foi selecionda Adm Financeira, e verificado valor taxa
		    // Se nao foi, nValTaxAdm continua com valor zero 
		    If lMVTELAFIN .AND. nValTaxAdm == 0
		    	nValTaxAdm := SAE->AE_TAXA
		    EndIf    
	    ElseIf AllTrim(aReceb[i][__FORMA]) $ "VA|CO|FI"
	    	nValTaxAdm := SAE->AE_TAXA
	    EndIf  

		If 	AllTrim(aReceb[i][__FORMA]) $ "CC|VA|CO|CD|FI" .AND. SE1->(DbSeek(cSeek)) .AND. !lAdmin .AND. lAglutina
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao deve alterar o número da parcela para que o DbSeek continue funcionando...³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAltParcela := .F.
						                                                     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gerar so um titulo, juros pago pela administradora³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			RecLock( "SE1",.F.)
			REPLACE SE1->E1_VALOR	WITH SE1->E1_VALOR + aReceb[i][__VALOR] - (aReceb[i][__VALOR] * (nValTaxAdm / 100))
			REPLACE SE1->E1_VLRREAL	WITH SE1->E1_VLRREAL + aReceb[i][__VALOR]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SED")
			DbSetOrder(1)
			DbSeek(xFilial("SED")+SE1->E1_NATUREZ)            
			
			If SED->ED_CALCISS=="S"
				SE1->E1_ISS     += NoRound(( nTotNFISS / nImpostos ), 2)
				nRestISS        += NoRound(( nTotNFISS / nImpostos ), 2)
				If i == nImpostos
					SE1->E1_ISS += ( nTotNFISS - nRestISS )
					nTotNFISS   := nRestISS := 0
				EndIf                  
			EndIf

		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria caixa p/ tratamento multi-moeda  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lCxEstrang := .F.
			If cPaisLoc <> "BRA" .AND. aReceb[i][__MOEDA] > 1
				lCxEstrang := .T.
				aAreaSA6 := SA6->(GetArea())
				SA6->(DbSetOrder(1))
				SA6->(DbSeek(xFilial("SA6")+SL1->L1_OPERADO))
				FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -10) antes da funcao VerifCaixa")
				FTVDVerCx(aReceb[i][__MOEDA],SA6->A6_COD)      
				FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -11) depois da funcao VerifCaixa")
				RestArea(aAreaSA6)
			EndIf
			
			RecLock( "SE1",.T.)
			REPLACE SE1->E1_FILIAL WITH xFilial("SE1")
			If lPedido 
				REPLACE SE1->E1_NUM		WITH SL1->L1_DOCPED
				REPLACE SE1->E1_PREFIXO	WITH cL1Serie
				REPLACE SE1->E1_PORTADO	WITH xNumCaixa()
			Else	
				REPLACE SE1->E1_NUM		WITH SL1->L1_DOC
				REPLACE SE1->E1_PREFIXO	WITH SF2->F2_PREFIXO
				REPLACE SE1->E1_PORTADO	WITH SL1->L1_OPERADO
			EndIf			

			If !lCxEstrang .OR. !IsMoney(aReceb[i][__FORMA]) 
				REPLACE SE1->E1_AGEDEP WITH ".    "
			Else
				REPLACE SE1->E1_AGEDEP WITH aReceb[i][__FORMA]
			EndIf
			REPLACE SE1->E1_CONTA	WITH "."
			REPLACE SE1->E1_TIPO	WITH AllTrim(aReceb[i][__FORMA])
			REPLACE SE1->E1_SITUACA	WITH IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,AllTrim(aReceb[i][__FORMA]),SE1->E1_PORTADO),"0")
			REPLACE SE1->E1_ORIGEM	WITH cOrigem
			REPLACE SE1->E1_MULTNAT	WITH "2"
			REPLACE SE1->E1_FLUXO	WITH "S"
			If lUsaTef .AND. AllTrim(aReceb[i][__FORMA]) $ __FORMATEF .AND. Type( 'oTef' ) <> "U" .AND. oTef:lTefOk
				If SE1->(FieldPos("E1_NSUTEF")) > 0  
					REPLACE SE1->E1_NSUTEF	WITH aReceb[i,__NSUTEF] 
				Endif
				If SE1->(FieldPos("E1_DOCTEF")) > 0             
					REPLACE SE1->E1_DOCTEF	WITH aReceb[i,__DOCTEF]				   
				Endif
			EndIF
    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Somente considerar a taxa do SAE quando nao for DINHEIRO ou CHEQUE.                      |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (AllTrim(aReceb[i][__FORMA]) == "CH") .OR. (AllTrim(aReceb[i][__FORMA]) == SuperGetMV("MV_SIMB1"))
				REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR]
			ElseIf  AllTrim(aReceb[i][__FORMA]) $ "CC/CD" .AND. FindFunction("LJ7_TXADM") .AND. (MEN->(FieldPos("MEN_TAXADM")) > 0) 
		        If nValTaxAdm > 0
		        	REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR] - (aReceb[i][__VALOR] * (nValTaxAdm / 100))
		        Else
		        	REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR]
		        EndIf   
			Else
				Iif(lFtvdTaxa, nTaxa := ExecBlock("FtvdTaxa",.F.,.F.,{ aReceb } ), nTaxa := SAE->AE_TAXA)
				REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR] - (aReceb[i][__VALOR] * (nTaxa / 100))
			EndIf
			REPLACE SE1->E1_VLRREAL	WITH aReceb[i][__VALOR]

			If Empty(SL1->L1_EMISNF)
				REPLACE SE1->E1_EMISSAO	WITH dDatabase
				REPLACE SE1->E1_EMIS1	WITH dDatabase
			Else
				REPLACE SE1->E1_EMISSAO	WITH SL1->L1_EMISNF
				REPLACE SE1->E1_EMIS1	WITH SL1->L1_EMISNF
			EndIf
			If cPaisLoc == "BRA"
				REPLACE SE1->E1_MOEDA WITH 1
			Else
				REPLACE SE1->E1_MOEDA WITH aReceb[i][__MOEDA]
			EndIf
			REPLACE SE1->E1_STATUS	WITH "A"

            If lVerEmpres .AND. (cFilAnt $ cMvFiliais)	
			   	If SL4->(FieldPos("L4_ACRSFIN")) > 0
					REPLACE SE1->E1_ACRESC WITH aReceb[i][__ACRSFIN]         
					REPLACE SE1->E1_SDACRES WITH aReceb[i][__ACRSFIN]					
				EndIf
			EndIf	
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta a modalidade de pagamento quando o parametro³
			//³MV_USASPB estiver ativo                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsaSPB
				REPLACE SE1->E1_MODSPB WITH "1"
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			DbSelectArea("SED")
			DbSetOrder(1)
			DbSeek(xFilial("SED")+SE1->E1_NATUREZ)            
			
			If SED->ED_CALCISS=="S"
				REPLACE SE1->E1_ISS WITH NoRound(( nTotNFISS / nImpostos ), 2)
				nRestISS        += SE1->E1_ISS
				If nImpostos == i
					REPLACE SE1->E1_ISS WITH SE1->E1_ISS + ( nTotNFISS - nRestISS )
					nTotNFISS   := nRestISS := 0
				EndIf                  
			EndIf

			If lPedido 
	  			REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERPED
			Else                                              
				REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERIE
			EndIf	
			
			REPLACE SE1->E1_FILORIG	WITH cFilAnt
			REPLACE SE1->E1_NUMNOTA	WITH cL1Doc
			REPLACE SE1->E1_NUMCART	WITH aReceb[i][__NUMCART]
			
			For nVend := 1 To Min(Len(aVendedor),5) //  So existem 5 campos no SD2 e SE1
				nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRTOT) * SE1->E1_VALOR,nDecimal )
				REPLACE &("SE1->E1_VEND"  + Str(nVend,1)) WITH aVendedor[nVend][1]
				REPLACE &("SE1->E1_COMIS" + Str(nVend,1)) WITH aVendedor[nVend][2]
				REPLACE &("SE1->E1_BASCOM"+ Str(nVend,1)) WITH nBaseCom
			Next nVend
		EndIf
		
		Do Case
			Case AllTrim(aReceb[i][__FORMA]) == "CH"	// Cheques
				
				nPCH ++
				
				
				REPLACE SE1->E1_PARCELA	WITH FTVDParcela(nPCH, c1DUP)
				REPLACE SE1->E1_VENCTO	WITH aReceb[i][__DATA]
				REPLACE SE1->E1_CLIENTE	WITH SA1->A1_COD
				REPLACE SE1->E1_LOJA	WITH SA1->A1_LOJA
				REPLACE SE1->E1_NOMCLI	WITH SA1->A1_NREDUZ
				REPLACE SE1->E1_NATUREZ	WITH &(SuperGetMV("MV_NATCHEQ"))
			    REPLACE SE1->E1_BCOCHQ	WITH aReceb[i][__ADMINIS]
			    REPLACE SE1->E1_AGECHQ	WITH aReceb[i][__AGENCIA]
			    REPLACE SE1->E1_CTACHQ	WITH aReceb[i][__CONTA]
				If cPaisLoc == "PAR" .AND. SE1->(FieldPos("E1_NUMCHQ")) > 0
				   REPLACE SE1->E1_NUMCHQ WITH aReceb[i][__NUMCART]
				EndIf								    

			Case AllTrim(aReceb[i][__FORMA]) $ "CC|VA|CO|CD|FI" .OR.;
				(AllTrim(aReceb[i][__FORMA]) $ "VP" .AND. lUsaVP) // Cartao Credito, Vales, Vale-Presente, Convenio, Cartao de Debito, Financiamento
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Somente altera as informacoes:                        ³
				//³ - Cod. Cliente --> cCodCliFin                         ³
				//³ - Nome Cliente --> cCliFin                            ³
				//³ - Loja Cliente --> cLojaFin                           ³
				//³ - Vencimento   --> dSaeVencto                         ³
				//³ - Natureza     --> cNatureza                          ³
				//³ - Porc. Juros  --> cPorJur                            ³
				//³ quando for criar um novo titulo, pois quando for      ³
				//³ gerado um unico titulo, para juros pela adminis-      ³
				//³ tradora, estas informacoes nao precisam ser alteradas.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If lAltParcela
					If lAdmProp
						SA1->(DbSetOrder(1))
						SA1->( DbSeek( xFilial("SA1") + SL1->L1_CLIENTE+SL1->L1_LOJA) )
						cCodCliFin	:= SA1->A1_COD
						cCliFin		:= SA1->A1_NREDUZ
						cLojaFin	:= SA1->A1_LOJA
						REPLACE SE1->E1_VENCTO	WITH aReceb[i][__DATA]
					Else
						FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -14) antes da funcao L070IncSA1 - 2")
						L070IncSA1()					// Inclui o cliente caso nao tenha sido cadastrado
						FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -15) depois da funcao L070IncSA1 - 2")
						cCodCliFin	:= SAE->AE_COD
						cCliFin		:= SAE->AE_DESC
						cLojaFin	:= "01"				// O cliente eh criado com A1_LOJA = "01" no LOJA070.
						lNotFinPro	:= .T.
				
						REPLACE SE1->E1_VENCTO	WITH FTVDCalcVenc(.F., aReceb[i][__DATA], lScreen)
					EndIf

					Do Case
						Case AllTrim(aReceb[i][__FORMA]) == "VA"
							nPVA ++
							cParcela	:= FTVDParcela(nPVA, c1DUP)
							cNatureza	:= SuperGetMV("MV_NATVALE")
						Case AllTrim(aReceb[i][__FORMA]) == "VP"
							nPVP ++
							cParcela	:= FTVDParcela(nPVP, c1DUP)
							cNatureza	:= SuperGetMV("MV_NATVALE")
						Case AllTrim(aReceb[i][__FORMA]) == "CC"
							nPCC ++
							cParcela	:= FTVDParcela(nPCC, c1DUP)               
							cNatureza	:= SuperGetMV("MV_NATCART")
						Case AllTrim(aReceb[i][__FORMA]) == "CD"
							nPCD ++                         
							cParcela	:= FTVDParcela(nPCD, c1DUP)             
							cNatureza	:= SuperGetMV("MV_NATTEF")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se MV_NATTEF Iniciar com & passo o conteudo apartir do segundo byte para ser expandido via macro,  ³
							//³ senao passo o label para na expansao pegar o conteudo                                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						    If SubStr(cNatureza,1,1) == "&"
						    	cNatureza := SubStr(cNatureza,2,Len(cNatureza))
						    Else
					    		cNatureza := 'SuperGetMV("MV_NATTEF")'
						    EndIf
						Case AllTrim(aReceb[i][__FORMA]) == "CO"
							nPCO ++                     
							cParcela	:= FTVDParcela(nPCO, c1DUP)             
							cNatureza	:= SuperGetMV("MV_NATCONV")
						Case AllTrim(aReceb[i][__FORMA]) == "FI"
							nPFI ++
							cParcela := FTVDParcela(nPFI, c1DUP)
                            cNatureza := SuperGetMV("MV_NATFIN")
					EndCase

					If lNotFinPro
						Aadd(aRegNomE1,{	PadR(cCodCliFin,nTamSx3A1),;
											cLojaFin,;
											SE1->E1_PREFIXO,;
											SE1->E1_NUM,;
											cParcela,;
											AllTrim(aReceb[i][__FORMA]),;
											SAE->AE_DESC})
						lNotFinPro := .F.
					EndIf

					REPLACE SE1->E1_PARCELA	WITH cParcela
					REPLACE SE1->E1_CLIENTE	WITH cCodCliFin
					REPLACE SE1->E1_LOJA	WITH cLojaFin
					REPLACE SE1->E1_NOMCLI	WITH cCliFin
					REPLACE SE1->E1_NATUREZ	WITH &cNatureza
					REPLACE SE1->E1_PORCJUR	WITH nPerJur
				EndIf

				REPLACE SE1->E1_VALJUR	WITH SE1->E1_VALJUR + Round(aReceb[i][__VALOR] * (nPerJur / 100),2)

			Case (cPaisLoc <> "BRA") .AND. IsMoney(aReceb[i,__FORMA])
				nPDI ++                              

				REPLACE SE1->E1_PARCELA	WITH FTVDParcela(nPDI, c1DUP)
				REPLACE SE1->E1_VENCTO	WITH aReceb[i][__DATA]
				REPLACE SE1->E1_CLIENTE	WITH SA1->A1_COD
				REPLACE SE1->E1_LOJA	WITH SA1->A1_LOJA
				REPLACE SE1->E1_NOMCLI	WITH SA1->A1_NOME
				REPLACE SE1->E1_SALDO	WITH 0
				REPLACE SE1->E1_NATUREZ	WITH &(SuperGetMV("MV_NATDINH"))
				REPLACE SE1->E1_HIST	WITH STR0080 //"VENDA EM DINHEIRO"
				REPLACE SE1->E1_STATUS	WITH "B"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Desconta Frete da base de calculo, caso esteja setado no cadastro de vendedores³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA3->(DbSetOrder(1))
				For nVend := 1 to Min(Len(aVendedor),5)
					nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRTOT) * SL1->L1_DINHEIR,nDecimal )
					If SA3->(DbSeek(xFilial("SA3")+aVendedor[nVend][1]))
					If ( SA3->A3_FRETE == "N" )
							nRatFrete		:= (aVendedor[nVend][3] * 100) / SL1->L1_VLRLIQ	//Em % o valor da parcela
						nRatFrete		:= (nRatFrete * SL1->L1_FRETE) / 100			//Calcula o proporcional do frete
							REPLACE	&("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round( nBaseCom - nRatFrete,nDecimal)	//Calcula a base de comissao descontando o frete
					EndIf
				EndIf
				Next nVend

				If Empty(SL1->L1_EMISNF)
					REPLACE SE1->E1_BAIXA WITH dDataBase
				Else                     
					REPLACE SE1->E1_BAIXA WITH SL1->L1_EMISNF
				EndIf
				REPLACE SE1->E1_VALLIQ WITH SE1->E1_VALOR
											
			OtherWise
				//Se mudar a forma de pagamento, inicializa a contagem das parcelas.
				If cFormaAnt <> AllTrim(aReceb[i][__FORMA])
					nPOU := 1
				Else
					nPOU ++
				EndIf
				                                    
				REPLACE SE1->E1_PARCELA	WITH FTVDParcela(nPOU, c1DUP)
				REPLACE SE1->E1_VENCTO	WITH aReceb[i][__DATA]
				REPLACE SE1->E1_CLIENTE	WITH SA1->A1_COD
				REPLACE SE1->E1_LOJA	WITH SA1->A1_LOJA
				REPLACE SE1->E1_NOMCLI	WITH SA1->A1_NREDUZ
				REPLACE SE1->E1_NATUREZ	WITH &(SuperGetMV("MV_NATOUTR"))
				REPLACE SE1->E1_PORCJUR	WITH nPerJur
				REPLACE SE1->E1_VALJUR	WITH Round( aReceb[i][__VALOR] * (nPerJur /100),2)

				cFormaAnt := AllTrim(aReceb[i][__FORMA])
		EndCase

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SED")
		DbSetOrder(1)
		DbSeek(xFilial("SED")+SE1->E1_NATUREZ)            

		If SED->ED_CALCISS=="S"
			If lAltParcela
				REPLACE SE1->E1_ISS WITH NoRound(( nTotNFISS / nImpostos ), 2)
				nRestISS        += SE1->E1_ISS
				If nImpostos == i
					REPLACE SE1->E1_ISS WITH SE1->E1_ISS + ( nTotNFISS - nRestISS )
					nTotNFISS   := nRestISS := 0
				EndIf                  
			Else
				SE1->E1_ISS     += NoRound(( nTotNFISS / nImpostos ), 2)
				nRestISS        += NoRound(( nTotNFISS / nImpostos ), 2)
				If i == nImpostos
					SE1->E1_ISS += ( nTotNFISS - nRestISS )
					nTotNFISS   := nRestISS := 0
				EndIf                  
			EndIF
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|   So atualiza o saldo caso nao seja dinheiro...   |
		//|   nem vale-presente                               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !IsMoney(aReceb[i,__FORMA]) .AND. aReceb[i,__FORMA] <> "VP"
			REPLACE SE1->E1_SALDO WITH SE1->E1_VALOR
		EndIf
		REPLACE SE1->E1_VLCRUZ	WITH xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO)
		REPLACE SE1->E1_VENCREA	WITH DataValida(SE1->E1_VENCTO,.T.)
		REPLACE SE1->E1_VENCORI	WITH SE1->E1_VENCTO

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetuar o calculo do IRRF conforme natureza         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		REPLACE SE1->E1_IRRF WITH NoRound(nTotNFIRRF/nImpostos,2)
		nRestIRRF += SE1->E1_IRRF
		If i == nImpostos
			REPLACE SE1->E1_IRRF WITH SE1->E1_IRRF + nTotNFIRRF - nRestIRRF
			nTotNFIRRF  := nRestIRRF := 0
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Desconta Frete da base de calculo, caso esteja setado no cadastro de vendedores³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA3->(DbSetOrder(1))
		For nVend := 1 to Min(Len(aVendedor),5) 
			nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRTOT) * SE1->E1_VLCRUZ,nDecimal )
			If SA3->(DbSeek(xFilial("SA3")+aVendedor[nVend][1]))
			If ( SA3->A3_FRETE == "N" )
					nRatFrete		:= (aVendedor[nVend][3] * 100) / SL1->L1_VLRLIQ	//Em % o valor da parcela
				nRatFrete		:= (nRatFrete * SL1->L1_FRETE) / 100			//Calcula o proporcional do frete
					REPLACE	&("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round(nBaseCom - nRatFrete,nDecimal)	//Calcula a base de comissao descontando o frete
			Else
			    	REPLACE &("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round(nBaseCom, nDecimal)	//Calcula a base de comissao
			EndIf
		EndIf
		Next nVend
		
		If cPaisLoc == "BRA" .AND. lFirstDupRec
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo para o valor do PIS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			REPLACE SE1->E1_PIS WITH NoRound(nValPIS/nImpostos,2)
			nRestPIS  += SE1->E1_PIS
			If nImpostos == i
				REPLACE SE1->E1_PIS WITH SE1->E1_PIS + nValPIS - nRestPIS
				nValPIS  := 0
				nRestPIS := 0
			EndIf						
			
			REPLACE SE1->E1_BASEPIS WITH nBasePIS
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo para o valor do Cofins³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			REPLACE SE1->E1_COFINS WITH NoRound(nValCOFI/nImpostos,2)
			nRestCOFI += SE1->E1_COFINS
			If nImpostos == i
				REPLACE SE1->E1_COFINS WITH SE1->E1_COFINS + nValCOFI - nRestCOFI
				nValCOFI  := 0
				nRestCOFI := 0
			EndIf                             
			
			REPLACE SE1->E1_BASECOF WITH nBaseCOFI
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo para o valor do CSLL  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			REPLACE SE1->E1_CSLL WITH NoRound(nValCSLL / nImpostos,2)
			nRestCSLL += SE1->E1_CSLL
			If nImpostos == i
				REPLACE SE1->E1_CSLL WITH SE1->E1_CSLL + nValCSLL - nRestCSLL
				nValCSLL  := 0
				nRestCSLL := 0
			EndIf
			
			REPLACE SE1->E1_BASECSL WITH nBaseCSLL
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo para o valor do INSS  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			REPLACE SE1->E1_INSS WITH NoRound(nValINSS / nImpostos,2)
			nRestINSS += SE1->E1_INSS
			If nImpostos == i
				REPLACE SE1->E1_INSS WITH SE1->E1_INSS + nValINSS - nRestINSS
				nValINSS  := 0
				nRestINSS := 0
			EndIf
			
			REPLACE SE1->E1_BASEINS WITH nBaseINSS
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo para o valor do IRRF  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			REPLACE SE1->E1_IRRF WITH NoRound(nValIRRF / nImpostos,2)
			nRestIRRF += SE1->E1_IRRF
			If nImpostos == i
				REPLACE SE1->E1_IRRF WITH SE1->E1_IRRF + nValIRRF - nRestIRRF
				nValIRRF  := 0
				nRestIRRF := 0
			EndIf
			
			REPLACE SE1->E1_BASEIRF WITH nBaseIRRF
			
		EndIf
		
		SE1->(MsUnlock())
		SE1->(FkCommit())

        If lOriFun .AND. lGerInt
        	oIntVenda:Inserir("SE1", xFilial("SE1") +  SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO, "1", "3")
    	EndIF
        
		If ( aScan(aRegSE1, { |x| x == SE1->(RecNo()) }) == 0 )
			aadd( aRegSE1, SE1->(Recno()) )
  			aAdd( aFinProp, lAdmProp )
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for Vale-Presente, grava o recebimento na MDD³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lUsaVP .AND. Alltrim(aReceb[i][__FORMA]) == "VP"
			FTVDGrRVlPre(	aReceb[i][__NUMCART]	, SL1->L1_OPERADO	, SL1->L1_DOC	, SL1->L1_ESTACAO,;
						SL1->L1_PDV			 	, SL1->L1_EMISNF	, SL1->L1_HORA	, SL1->L1_CLIENTE,;
						SL1->L1_LOJA )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se os impostos financeiros serão atribuidos  ³
		//³na 1a. parcela ou rateados em todas as parcelas.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFirstDupRec
			If !SuperGetMV("MV_RTIPFIN", NIL, .F.)
				lFirstDupRec := .F.
		    EndIf		
		EndIf

		If AllTrim(aReceb[i][__FORMA]) == "CH"	// Cheques
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Historico do Cheque para gravar na tabela SEF   		  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nIHist := 1 To Len(aPgtos)
				If AllTrim(aPgtos[nIHist][3]) == AllTrim(MVCHEQUE) .AND. Len(aPgtos[nIHist][4]) >= 15 .AND.;
					AllTrim(aPgtos[nIHist][4][7]) == AllTrim(aReceb[i][__NUMCART]) .AND.;
					AllTrim(aPgtos[nIHist][4][5]) == AllTrim(aReceb[i][__AGENCIA]) .AND.;
					AllTrim(aPgtos[nIHist][4][6]) == AllTrim(aReceb[i][__CONTA])		         					
			   		cHist := aPgtos[nIHist][4][15]
			   	EndIf	
			Next nIHist		   	
			
			RecLock( "SEF" , .T. )
			REPLACE SEF->EF_FILIAL	WITH xFilial("SEF")
			REPLACE SEF->EF_BANCO	WITH aReceb[i][__ADMINIS]
			REPLACE SEF->EF_AGENCIA	WITH aReceb[i][__AGENCIA]
			REPLACE SEF->EF_CONTA	WITH aReceb[i][__CONTA]
			REPLACE SEF->EF_NUM		WITH aReceb[i][__NUMCART]
			REPLACE SEF->EF_VALOR	WITH aReceb[i][__VALOR]
			REPLACE SEF->EF_DATA	WITH SL1->L1_EMISNF
			REPLACE SEF->EF_VENCTO	WITH aReceb[i][__DATA]
			REPLACE SEF->EF_BENEF	WITH SM0->M0_NOMECOM
			REPLACE SEF->EF_CART	WITH "R"
			REPLACE SEF->EF_TEL		WITH aReceb[i][__TELEFON]
			REPLACE SEF->EF_RG		WITH aReceb[i][__RG]
			If lPedido
				REPLACE SEF->EF_TITULO	WITH SL1->L1_DOCPED
	        Else       
				REPLACE SEF->EF_TITULO	WITH cL1Doc
			EndIf	
			REPLACE SEF->EF_NUMNOTA	WITH cL1Doc
			REPLACE SEF->EF_SERIE	WITH cL1Serie
			REPLACE SEF->EF_TIPO	WITH AllTrim(aReceb[i][__FORMA])
			REPLACE SEF->EF_TERCEIR	WITH aReceb[i][__TERCEIR]
			REPLACE SEF->EF_HIST	WITH cHist
			REPLACE SEF->EF_PARCELA	WITH FTVDParcela(nPCH, c1DUP)
			REPLACE SEF->EF_PREFIXO	WITH cL1Serie
			If Type("cGaranCh") == "C"
				SEF->EF_GARANT	:= cGaranCh
			EndIf
			nPosImpCheque := Ascan(aImpCheque,{|x| x[1] == i })
			If nPosImpCheque > 0 .AND. aImpCheque[nPosImpCheque][2]
		       SEF->EF_IMPRESS := "S"
			EndIf			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Posiciona o SA1  |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->(DbSetOrder(1))
			SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|  Gravação dos dados do cliente no cheque    |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SEF->EF_CLIENTE := SA1->A1_COD
			SEF->EF_LOJACLI := SA1->A1_LOJA
			SEF->EF_CPFCNPJ := SA1->A1_CGC
			If aReceb[i,__TERCEIR]
				SEF->EF_EMITENT := aReceb[i][__EMITENT]
			Else                                                                
				SEF->EF_EMITENT := SA1->A1_NOME
			EndIf

			SEF->(MsUnlock())

            If lOriFun .AND. lGerInt
	        	oIntVenda:Inserir("SEF", xFilial("SEF") +  SEF->EF_BANCO + SEF->EF_AGENCIA + SEF->EF_CONTA + SEF->EF_NUM, "1", "3")
	   		EndIF

		ElseIf (cPaisLoc <> "BRA") .AND. IsMoney(aReceb[i,__FORMA])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| A funcao A040DUPREC Abre o titulo porque não foi gerado o SE5 para ele, sendo assim      |
			//| forco a baixa e gero o SE5 com os valores sem o abatimento                               |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea( "SE1" )
			RecLock( "SE1", .F. )
			REPLACE E1_SALDO	  WITH 0
			REPLACE E1_BAIXA	  WITH If(E1_BAIXA <= dDataBase, dDataBase, E1_BAIXA)
			REPLACE E1_MOVIMEN    WITH dDataBase
			REPLACE E1_STATUS     WITH "B"
			REPLACE E1_VALLIQ     WITH E1_VALOR
			MsUnlock()
		
			SA6->(DbSetOrder(1))
			If SA6->(DbSeek(xFilial("SA6")+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA))
				nMoedaBco := Max(SA6->A6_MOEDA,1)
				nRndBco   := MsDecimais(nMoedaBco)
			EndIf
	
			RecLock("SE5",.T.)
			REPLACE SE5->E5_FILIAL	WITH xFilial("SE5")
			REPLACE SE5->E5_FILORIG	WITH cFilAnt
			REPLACE SE5->E5_TIPODOC	WITH "LJ"
			REPLACE SE5->E5_VALOR	WITH Round(xMoeda(SE1->E1_VALOR,aReceb[Len(aReceb)][11],nMoedaBco,dDataBase,nRndBco+1),nRndBco)
			REPLACE SE5->E5_MOEDA	WITH StrZero(nMoedaBco,2)
			REPLACE SE5->E5_VLMOED2	WITH SE1->E1_VALOR
			REPLACE SE5->E5_BANCO	WITH SL1->L1_OPERADO
			REPLACE SE5->E5_AGENCIA WITH SE1->E1_AGEDEP
			REPLACE SE5->E5_CONTA	WITH "."
			REPLACE SE5->E5_DATA	WITH SL1->L1_EMISNF
			REPLACE SE5->E5_DTDIGIT	WITH dDatabase
			REPLACE SE5->E5_DTDISPO	WITH SE1->E1_EMISSAO
			REPLACE SE5->E5_PREFIXO	WITH SE1->E1_PREFIXO
			REPLACE SE5->E5_NUMERO	WITH SE1->E1_NUM
			REPLACE SE5->E5_PARCELA	WITH SE1->E1_PARCELA
			REPLACE SE5->E5_TIPO	WITH SE1->E1_TIPO
			REPLACE SE5->E5_SEQ		WITH "01"
			REPLACE SE5->E5_NATUREZ	WITH SE1->E1_NATUREZ
			REPLACE SE5->E5_CLIFOR	WITH SE1->E1_CLIENTE
			REPLACE SE5->E5_CLIENTE	WITH SE1->E1_CLIENTE
			REPLACE SE5->E5_LOJA	WITH SE1->E1_LOJA
			REPLACE SE5->E5_RECPAG	WITH "R"
			REPLACE SE5->E5_HISTOR	WITH STR0009  // "BAIXA REF VENDA EM DINHEIRO"
			REPLACE SE5->E5_MOTBX	WITH "NOR"
			SE5->(MsUnlock())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|  Atualiza saldo do BANCO Caixa   |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")				
		EndIf
		
		If ExistBlock("FTVDDEPSE1")
			ExecBlock("FTVDDEPSE1",.F.,.F.)
		EndIf
		
		If AllTrim(SE1->E1_TIPO) $ cMV_FORMCRD
		   AADD(aDadosFin,{SE1->E1_PREFIXO						, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO,;
		                   SAE->AE_COD + " - " + SAE->AE_DESC	, SE1->E1_VENCTO })
		EndIf                   
	Next i

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Restaura o Array aReceb |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aReceb := aClone(aBkpRcb)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Deleta os registros do MAL depois de criado o SE1 e   ³
	//³grava o numero do contrato no SE1                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If CrdxInt()
	   If SL1->(FieldPos("L1_CONTRA")) > 0 
	      If !Empty(SL1->L1_CONTRA) .AND. Len(aDadosFin) > 0
	      	 FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -18) antes da funcao CrdAtuFinan")
	         CrdAtuFinan(SL1->L1_CONTRA  ,aDadosFin)           
	         FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -19) depois da funcao CrdAtuFinan")
	      EndIf
	   EndIf
	EndIf         

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a lista de verificação de valores.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEval( StrToKArr(MVRECANT	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MV_CRNEG	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVABATIM	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVIRABT	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVFUABT	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVINABT	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVABATIM	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVPIABT	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVCFABT	, "|"), {| x | aAdd( aLista, x ) } )
	aEval( StrToKArr(MVPROVIS	, "|"), {| x | aAdd( aLista, x ) } )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacao de titulos a receber, gerando todos os dados³
	//³complementares a uma implantacao de titulo.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nContaParc := 1 to Len(aRegSE1)
		SE1->(DbGoTo( aRegSE1[nContaParc] ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³l040duprec eh para so gerar contador do titulo 1 vez na A040DupRec  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(aScan( aLista, { |x| AllTrim(SE1->E1_TIPO) == x } ) > 0) .AND. !IsMoney(SE1->E1_TIPO)
		    If nContaParc <= LEN(aFinProp) .AND. AllTrim(SE1->E1_TIPO) <> AllTrim(MVCHEQUE)  .AND. AllTrim(SE1->E1_TIPO) <> 'CC' .AND. AllTrim(SE1->E1_TIPO) <> 'CD'
		       lAtuSalDup  := aFinProp[nContaParc]  
		    Else
		       lAtuSalDup  := .T. 		       
		    EndIf   

			FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -20) antes da funcao A040DupRec")
			A040DupRec(cOrigem,  l040duprec , nBaseDup, lRetemPCC, lpTPAbISS, lAtuSalDup )
			FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -21) depois da funcao A040DupRec")
			l040duprec := .F.		//Se ja contou o titulo, nao deve contar mais.
			
			If Empty(SL1->L1_EMISNF)	                            
				SE1->E1_EMIS1	:= dDatabase
			Else
				SE1->E1_EMIS1	:= SL1->L1_EMISNF
			EndIf		
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Recupera o nome da Administradora para gravar no³
			//³campo E1_NOMCLI. Pois a funcao A40DupRec        ³
			//³Grava com o nome do Cliente da Venda            ³
			//³SE1 ja esta posicionado.                        ³			
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len(aRegNomE1) > 0
				aAreaSE1 := SE1->(GetArea())
				DbSelectArea("SE1")
				DbSetOrder(2) // E1_FILIAL + E1_CLIENTE + E1_LOJA + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
				For nX := 1 To Len(aRegNomE1)
					If DbSeek(	xFilial("SE1") + aRegNomE1[nX][1] + aRegNomE1[nX][2] + aRegNomE1[nX][3] + ;
								aRegNomE1[nX][4] + aRegNomE1[nX][5] + aRegNomE1[nX][6])
						RecLock( "SE1",.F.)
						SE1->E1_NOMCLI  := aRegNomE1[nX][7]
						MsUnlock( )
					EndIf	
				Next nX
				RestArea(aAreaSE1)
			EndIf					
		EndIf
	Next nContaParc

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Baixas os Creditos do Cliente   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNccGerada > 0 .AND.lRet
	cParcela := PadR(SuperGetMV("MV_1DUP"), nTamE1_PARCELA) // Ajusta de acordo com o tamanho do E1_PARCELA        

	While SE1->(DbSeek(xFilial("SE1") + cL1Serie + cL1Doc + cParcela + "NCC"))
		cParcela := CHR(ASC(cParcela)+1)
	End
                                        
    FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -22) antes da funcao FTVDIncluiNCC") 
	FTVDIncluiNCC(aNCCItens	, 	nNccUsada	, 	nNccGerada, 	cL1Doc, ;
				cParcela	, 	cOrigem		, 	lUsaSPB   ,     cL1Serie,;
				aVendedor	)
	FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -23) depois da funcao FTVDIncluiNCC") 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza saldo dos titulos do cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! SuperGetMV( "MV_CLIPAD" )+ SuperGetMV( "MV_LOJAPAD" ) == SA1->A1_COD+SA1->A1_LOJA
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -24) antes da funcao AtuSalDup") 
       	AtuSalDup(	"-",	SE1->E1_SALDO,	SE1->E1_MOEDA,	SE1->E1_TIPO, , ;
       				SE1->E1_EMISSAO)
       	FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -25) depois da funcao AtuSalDup") 
	EndIf	
	
EndIf

If lPedido 
	cWhileSE1 := "xFilial('SE1') + cL1Serie + SL1->L1_DOCPED + cParcela + 'CR '"
Else
	cWhileSE1 := "xFilial('SE1') + SF2->F2_PREFIXO + SL1->L1_DOC + cParcela + 'CR '"
EndIf

If SL1->L1_CREDITO > 0 .AND. lFinanceiro .AND. lScreen .AND. lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|  1 - Valor pago em Credito  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cParcela := PadR(SuperGetMV("MV_1DUP"), nTamE1_PARCELA) // Ajusta de acordo com o tamanho do E1_PARCELA        

	SE1->(DbSetOrder(1))
	While SE1->(DbSeek(cWhileSE1))
		cParcela := CHR(ASC(cParcela)+1)
	End
	
	SX5->(DbSeek(xFilial("SX5")+"24"+PADR("CR",6)))
	cNatureza := If(Empty(SX5->X5_DESCRI),"CREDITO",SX5->X5_DESCRI)
	
	If nMoedaCor > 1
	   cAgenciaCx  := PadR(SuperGetMV("MV_SIMB"+Str(nMoedaCor,1)),nTamA6_AGENCIA)
	   SA6->(DbSetOrder(1))
	   If SA6->(DbSeek(xFilial("SA6")+xNumCaixa()+cAgenciaCx))
	      cContaCx  := SA6->A6_NUMCON
	   EndIf   
	EndIf
	
	RecLock( "SE1",.T.)
	REPLACE SE1->E1_FILIAL 		WITH cFilial

	If lPedido 
		REPLACE SE1->E1_PREFIXO 	WITH cL1Serie
		REPLACE SE1->E1_NUM 		WITH SL1->L1_DOCPED
	Else                                            
		REPLACE SE1->E1_PREFIXO 	WITH SF2->F2_PREFIXO
		REPLACE SE1->E1_NUM 		WITH SL1->L1_DOC
	EndIf

	REPLACE SE1->E1_PARCELA 	WITH cParcela
	REPLACE SE1->E1_TIPO 		WITH "CR"
	REPLACE SE1->E1_NUMNOTA 	WITH SL1->L1_DOC

	If lPedido 
		REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERPED
	Else                                              
		REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERIE
	EndIf	

	REPLACE SE1->E1_FILORIG 	WITH cFilAnt
	REPLACE SE1->E1_NATUREZ 	WITH cNatureza
	REPLACE SE1->E1_PORTADO 	WITH xNumCaixa()
	REPLACE SE1->E1_AGEDEP 		WITH cAgenciaCx
	REPLACE SE1->E1_CONTA 		WITH cContaCx
	REPLACE SE1->E1_MOEDA 		WITH nMoedaCor
	REPLACE SE1->E1_CLIENTE 	WITH SL1->L1_CLIENTE
	REPLACE SE1->E1_LOJA 		WITH SL1->L1_LOJA
	REPLACE SE1->E1_NOMCLI 		WITH SA1->A1_NREDUZ
	REPLACE SE1->E1_EMISSAO 	WITH dDataBase
	REPLACE SE1->E1_EMIS1 		WITH dDataBase
	REPLACE SE1->E1_VENCTO 		WITH dDataBase
	REPLACE SE1->E1_VENCREA 	WITH DataValida(SE1->E1_VENCTO,.T.)
	REPLACE SE1->E1_VENCORI		WITH dDataBase
	REPLACE SE1->E1_MOVIMEN	 	WITH SE1->E1_BAIXA
	REPLACE SE1->E1_VALOR 		WITH SL1->L1_CREDITO
	REPLACE SE1->E1_SALDO 		WITH SE1->E1_VALOR
	REPLACE SE1->E1_STATUS 		WITH "A"
	REPLACE SE1->E1_VLCRUZ 		WITH Round(xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA,1, SE1->E1_EMISSAO),nRndMoed1)
	REPLACE SE1->E1_VALLIQ 		WITH SE1->E1_VALOR
	REPLACE SE1->E1_SITUACA   	WITH IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,"CR",SE1->E1_PORTADO),"0")
	REPLACE SE1->E1_ORIGEM 		WITH cOrigem
	REPLACE SE1->E1_MULTNAT		WITH "2"
	REPLACE SE1->E1_FLUXO		WITH "S"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta a modalidade de pagamento quando o parametro³
	//³MV_USASPB estiver ativo                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaSPB
		SE1->E1_MODSPB	:= "1"
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desconta Frete da base de calculo, caso esteja setado no cadastro de vendedores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA3->(DbSetOrder(1))
	For nVend := 1 to Min(Len(aVendedor),5)
		nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRTOT) * SE1->E1_VLCRUZ,nDecimal )
		If SA3->(DbSeek(xFilial("SA3")+aVendedor[nVend][1]))
		If ( SA3->A3_FRETE == "N" )
				nRatFrete		:= (aVendedor[nVend][3] * 100) / SL1->L1_VLRLIQ	//Em % o valor da parcela
			nRatFrete		:= (nRatFrete * SL1->L1_FRETE) / 100			//Calcula o proporcional do frete
				REPLACE	&("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round(nBaseCom - nRatFrete,nDecimal)	//Calcula a base de comissao descontando o frete
			Else
				REPLACE	&("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round(nBaseCom,nDecimal)	//Calcula a base de comissao
		EndIf
	EndIf
	Next nVend

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Tratamento da natureza ref. ao recolhimento de ISS na gravacao dos titulos               |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SED")
	DbSetOrder(1)
	DbSeek(xFilial("SED")+SE1->E1_NATUREZ)            
	
	If SED->ED_CALCISS=="S"
		SE1->E1_ISS         := NoRound(( nTotNFISS / nImpostos ), 2)
		nRestISS            += SE1->E1_ISS
		If 1 == nImpostos
			SE1->E1_ISS += ( nTotNFISS - nRestISS )
			nTotNFISS   := nRestISS := 0
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetuar o calculo do IRRF conforme natureza         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SE1->E1_IRRF := NoRound(nTotNFIRRF/nImpostos,2)
	nRestIRRF += SE1->E1_IRRF
	If 1 == nImpostos
		SE1->E1_IRRF += nTotNFIRRF - nRestIRRF
		nTotNFIRRF  := nRestIRRF := 0
	EndIf
					
	For nVend := 1 To Len(aVendedor)
		If SE1->(FieldPos("E1_VEND"+Str(nVend,1))) > 0 .AND. SE1->(FieldPos("E1_COMIS"+Str(nVend,1))) > 0
			&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
			&("SE1->E1_COMIS"+Str(nVend,1)) := aVendedor[nVend][2]
		EndIf
	Next nVend
	SE1->(MsUnlock())

	cDocCred := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_LOJA
	nRecnoSE1 := SE1->(Recno())
	
EndIf

If lRet
	If SL1->L1_CREDITO > 0  .AND. lScreen
	
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -26) antes da funcao FTVDInMovNCC") 
		
		FTVDInMovNCC(	aNccItens,	nRndMoed1,	cDocCred,	;
					nRecnoSE1,	nNccUsada, nNccGerada )
	
		FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -27) depois da funcao FTVDInMovNCC") 
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Zera os abatimentos de PIS/COFINS/CSLL caso tenha gerado os títulos de abatimentos no SE1|
	//| Inicio                                                                                   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetemPCC .AND. ;
	   SE1->(FieldPos("E1_SABTPIS")) > 0 .AND. SE1->(FieldPos("E1_SABTCOF")) > 0 .AND. SE1->(FieldPos("E1_SABTCSL")) > 0
	
		aRecNoSE1 := aClone(aPISCofCSL[02,05])
		
		For i := 1 To Len(aRecNoSE1)
	
			DbSelectArea("SE1")			
			DbGoTo(aRecNoSE1[i])
	
			RecLock("SE1", .F.)
			REPLACE SE1->E1_SABTPIS WITH 0, ;
			        SE1->E1_SABTCOF WITH 0, ;
			        SE1->E1_SABTCSL WITH 0
			MsUnlock()
	
		Next i
	
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Zera os abatimentos de PIS/COFINS/CSLL caso tenha gerado os títulos de abatimentos no SE1|
	//| Fim                                                                                      |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If SuperGetMV("MV_TPCOMLJ") == "O" 
		For nI := 1 To Len(aRegSE1)
			DbSelectArea("SE1")
			SE1->(DbGoTo(aRegSE1[nI]))
	
				If !IsMoney(SE1->E1_TIPO)
					FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -28) antes da funcao Fa440CalcE")
					SE1->(Fa440CalcE("MATA460","","zzzzzz",,.T.))    
					FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -29) depois da funcao Fa440CalcE") 
					LjGravaLog( lScreen, cNumOrc, "FTVDGrvFin -30) antes da funcao Fa440CalcB")
					If Type('lComiDev')!='U' .AND. lComiDev .AND. AllTrim(SE1->E1_TIPO) == "CR"
						Fa440CalcB(	aBaixas,	.T.,			.T.,			"LOJA010",;
									"+",		""	,   	"zzzzzz",  				.T.,;
									SE1->(Recno())	)
					EndIf
					LjGravaLog( lScreen, cNumOrc, "FTVDGrvFin -31) depois da funcao Fa440CalcB")
				EndIf
				If IsMoney(SE1->E1_TIPO)
					LjGravaLog( lScreen, cNumOrc, "FTVDGrvFin -28) antes da funcao Fa440CalcE")
				   	SE1->(Fa440CalcE("MATA460","","zzzzzz",,.T.))                               
					LjGravaLog( lScreen, cNumOrc, "FTVDGrvFin -29) depois da funcao Fa440CalcE")
					FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -30) antes da funcao Fa440CalcB")
					Fa440CalcB(	aBaixas,	.T.,			.T.,			"LOJA010",;
								"+",		""	,   	"zzzzzz",  				.T.,;
								SE1->(Recno())	)
					FTVDGravaLog( lScreen, cNumOrc, "FTVDGrvFin -31) depois da funcao Fa440CalcB")
				EndIf

		Next nI
	EndIf
	
	If lRet .And. lFinanceiro .And. lAtuSldNat
		
		For nI := 1 To Len(aRegSE1)
			DbSelectArea("SE1")
			SE1->(DbGoTo(aRegSE1[nI]))
	
			//Atualiza saldo por natureza financeira 
			AtuSldNat(SE1->E1_NATUREZ,; 						// 1 -> Codigo da natureza em que o saldo sera atualizado
			SE1->E1_BAIXA,; 									// 2 -> Data em que o saldo deve ser atualizado
			SE1->E1_MOEDA,; 									// 3 -> Codigo da moeda do saldo
			If(SE1->E1_TIPO $ MVRECANT+"/"+MV_CRNEG,"3","2"),; 	// 4 -> Tipo de saldo (1=Orcado, 2=Previsto, 3=Realizado)
			"R",;												// 5 -> Codigo da carteira (P=Pagar, R=Receber)
			SE1->E1_VALOR,; 									// 6 -> Valor que atualizara o saldo na moeda do saldo
			SE1->E1_VLCRUZ,; 									// 7 -> Valor que atualizara o saldo na moeda corrente
			If(SE1->E1_TIPO $ MVABATIM,"-","+"),; 				// 8 -> Sinal para atualizacao (+) ou (-)
			,; 													// 9 -> Saldo a ser atualizado (D = Diario, M = Mensal, NIL = Ambos (importante apenas no recalculo)
			SE1->E1_ORIGEM,; 									// 10 -> Rotina de Origem do movimento de fluxo de caixa. Ex. FUNNAME()
			"SE1",; 											// 11-> Alias onde ocorreu a movimentação de fluxo de caixa. Ex. SE2
			SE1->(Recno()),;								 	// 12 -> Número do registro no alias onde ocorreu a movimentação de fluxo de caixa.
			nOpc) 												// 13 -> Opção de manipulação da rotina de origem da chamada da função AtuSldNat() 
    
    	Next nI
	
	EndIf
	
	aRecSE1 := AClone(aRegSE1)
EndIf	

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDECFxDataºAutor³ Vendas Clientes    º Data ³ 12/12/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que compara a data do ECF com a data do sistema e fazº±±
±±º          ³a atualizacao.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDECFxData()
Local lRet     := .T.						//Retorno da funcao
Local lRetImp  := .T.						//Retorno da consulta no ECF
Local cRetorno := ""						//Retorno da verificacao do ECF
Local dDataAnt := dDataBase               	//DataBase antiga

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este controle e valido apenas para usuario fiscal                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFiscal
	If LjEcfIfData(  NIL  ,  .F.  ,  .T.  ,  @lRetImp  , ;
					 @cRetorno   )
	
		If !FTVDVerifHora() 
			If lRetImp
				lRet := MsgYesNo( STR0086 + cRetorno + STR0087 + DtoC(dDataBase) + STR0088, STR0089 )//"A data do ECF ("###") é diferente da data do sistema ("###"), deseja efetuar a atualizacao da data do sistema?"###"Atenção"
		
				If ( lRet )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de entrada para atualizacao de valores e consistencias especificas  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock( "FTVDTUDATA" )
						lRet := ExecBlock( "FTVDTUDATA" , .F. , .F. )
					EndIf	
					dDataBase := CtoD(cRetorno)
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifico se o caixa esta aberto para o dia que foi selecionado.           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !FTVDCxAberto()
						lRet := .F.
						dDataBase := dDataAnt
					EndIf
				EndIf
			Else                                                    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Emite mensagem informando diferenca de 15 minutos³
				//³do sistema operacional e a impressora            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If LjAnalisaLeg(3)[1]
					lRet := .F.
					MsgAlert(STR0117) //"A diferença entre a hora do computador e do ECF não pode ultrapassar 15 minutos"
				EndIf			
			EndIf
        EndIf
	Else
		lRet := .T.	
	EndIf
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDCriaMot ºAutor  ³ Vendas Clientes  º Data ³ 23/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria um motivo especifico para o SIGALOJA                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCriaMot()  
Local nHdlMot 		:= 0           	//Handle do Arquivo
Local cLinha  		:= ""		    //Linha
Local cExpressao  	:= ""			//Expressao

If !File("SIGAADV.MOT")
	nHdlMot := MSFCreate("SIGAADV.MOT",0)
	IF nHdlMot == -1
		Help(" ",1,"MOT_ERROR")
		Final("Erro F_"+str(ferror(),2)+" em SIGAADV.MOT")
	EndIf
	If __Language == "ENGLISH"
	   FWrite(nHdlMot,"NORNORMAL    ASSS"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DACEXCHANGE  ANNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DEVDEVOLUTIONANNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DEBDEBIT CC  PSNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"VENVENDOR    PNNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"LOJANOTHER SHANSS"+chr(13)+chr(10))
	ElseIf __Language == "SPANISH"	
	   FWrite(nHdlMot,"NORNORMAL    ASSS"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DACPERMUTA   ANNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DEVDEVOLUCIONANNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DEBDEBITO CC PSNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"VENTIT.BANCO PNNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"LOJOTRA TIENDANSS"+chr(13)+chr(10))	
	Else	
	   FWrite(nHdlMot,"NORNORMAL    ASSS"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DACDACAO     ANNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DEVDEVOLUCAO ANNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"DEBDEBITO CC PSNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"VENVENDOR    PNNN"+chr(13)+chr(10))
	   FWrite(nHdlMot,"LOJOUTRA LOJAANSS"+chr(13)+chr(10))
	EndIf   
    FClose( nHdlMot )
Else
	nHdlMot := FOpen( "SIGAADV.MOT" )
	IF nHdlMot == -1
		Help(" ",1,"MOT_ERROR")
		Final("Erro ao criar SIGAADV.MOT")
	EndIf
	
	cLinha := Space( FSeek( nHdlMot, 0, 2 ) )
	FSeek( nHdlMot, 0 )
	
	FRead( nHdlMot, @cLinha, Len( cLinha ) )
	FClose( nHdlMot )
	
	If __Language == "ENGLISH"
       cExpressao  := "LOJANOTHER SHANSS"
	ElseIf __Language == "SPANISH"
       cExpressao  := "LOJOTRA TIENDANSS"		
	Else
       cExpressao  := "LOJOUTRA LOJAANSS"	
	EndIf
	If AT(cExpressao+chr(13)+chr(10),cLinha) == 0

		FErase( "SIGAMAT.MOT" )
		
		nHdlMot := FCreate( "SIGAADV.MOT" )
		IF nHdlMot == -1
			Help(" ",1,"MOT_ERROR")
			Final("Erro ao criar SIGAADV.MOT")
		EndIf
		
		FWrite(nHdlMot,cLinha+cExpressao+chr(13)+chr(10))
		FClose( nHdlMot )
	EndIf
EndIf

Return (NIL)                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDAltSerie ºAutor³ Vendas Clientes   º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Troca a serie automatica da estacao                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAltSerie( cEstacao, cDoc )
Local aArea 	:= ""								// Area
Local lAuto		:= SuperGetMV("MV_LJSRAUT", ,.F.)  // Indica se utiliza incremento automatico da serie
Local cCOO		:= '999999'							// Numero maximo do COO
Local cDocAtu	:= ""								// Numero do documento com 6 digitos

                                                                 
If lAuto
	aArea	:= GetArea()
	
	DbSelectArea("SLG")
	DbSetOrder(1)
	
	If DbSeek( xFilial("SLG") + cEstacao )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Compara se o numero do cupom e o ultimo numero antes de zerar o COO.               ³
		//³(l6_status == 1 -> serie disponivel pra uso. l6_status==2 -> serie utilizada.      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cDocAtu := FTVDValcDoc( cDoc )
		
	 	If cDocAtu == SubStr(cCOO,1, Len(SLG->LG_TAMSER) )
	 	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inativa a serie atual do PDV na tabela SL6, para reservar a proxima            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SL6")
			DbSetOrder(1)
			
        	If DbSeek( xFilial("SL6")+SLG->LG_SERIE+cEstacao )
	 	    	RecLock( "SL6", .F. )
		    		L6_STATUS	:=	'2'
		    	MsUnlock() 
	 	    EndIf
                          
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reserva a proxima serie disponivel para a Estacao. Caso nenhuma serie estiver disponivel³
			//³para a estacao, o sistema devera informar ao usuario.                                   ³
			//³Status: 1-Disponivel para uso 2- utilizado.                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSetOrder(2)
	 	    If DbSeek( xFilial("SL6")+cEstacao+'1')
	 	    
	 	    	SLG->( RecLock( "SLG", .F. ) )
		 			SLG->LG_SERIE	:=	SL6->L6_SERIE
		 		SLG->( MsUnlock() )
		 	Else
		 		Aviso(STR0107, STR0108, {"OK"} )	//"Cadastro de Estacao", "Numero do COO foi reinicializado. "
		    EndIf
		    
		    MsUnlock() 
		EndIf
                                             
	EndIf
		
	RestArea(aArea)

EndIf	

Return (NIL)                                                     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LjFTVDNSrDispºAutor ³ Vendas Clientes  º Data ³  14/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica o numero de serie disponivel para a estacao       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDNSrDisp()    
Local 	nI			:= 0                            // Indica quando executar a rotina de serie x PDV
Local	nMvNsrDisp	:= SuperGetMV("MV_NSRDISP",,0)	// Indica se utiliza controle de serie automatica

If nMvNsrDisp > 0

	DbSelectArea("SL6")
	DbSetOrder(2)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Procura todas as series disponiveis para esta estacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DbSeek( xFilial("SL6")+cEstacao+"1" )
		While SL6->( !Eof() ) .AND. SL6->L6_ESTACAO == cEstacao;
		 						  .AND. SL6->L6_STATUS  == "1"
		
			nI++
			SL6->( DbSkip() )
		End
    EndIf
    
    If nI <= nMvNsrDisp
    	Aviso (STR0105, STR0106, {"OK"} )	//"Reserva de série para esta etação está chegando ao final. Favor rodar a rotina Série X PDV."
    EndIf    
EndIf

Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FTVDInclSF2 ºAutor ³ Vendas Clientes    º Data ³  26/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui o cabecalho da NF de Saida (SF2)                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ cNumNota = Nr. da NF                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDInclSF2( cNumNota, lImpCupFis, cSerie, cFirst ,;
					  cEspecie, cSerieNF  , lNfServ )

Local nCount     	:= 0										// Usada em lacos For..Next
Local nPosSign 		:= 0										// Posicao do sinal dentro da string
Local cTiposDoc 	:= AllTrim( SuperGetMv( 'MV_ESPECIE' ) )	// Tipos de documento (busca no param. MV_ESPECIE)
Local aArea2	:= {}
Local aAreaSM0	:= {}
Local aTimeUf	:= {}
Local lHVerao	:= SuperGetMv("MV_HVERAO",.F.,.F.) // Verifica se o local fisico do servidor está em Horário de Verão  .F. Não / .T. Sim
Local cHoraRMT	:= ""

DEFAULT cEspecie  	:= SPACE(5)									// Especie do Documento
DEFAULT cSerieNF 	:= SL1->L1_SERIE
DEFAULT lNFServ  	:= .F.										// Indica se eh NF de "servico"

cHoraRMT := SuperGetMv("MV_HORARMT",.F.)
If ValType(cHoraRMT) == "L"
	If cHoraRMT
		cHoraRMT := "1"
	Else
		cHoraRMT := "2"
	EndIf
Else
	If cHoraRMT == NIL
		cHoraRMT := "2"
	EndIf
EndIf

If lNFServ
	cSerie := cSerieNF
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o tamanho da nota fiscal, caso haja diferenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumNota := PadR(cNumNota,TamSx3("F2_DOC")[1])

SF2->(DbSetOrder( 1 ))
If !SF2->( DbSeek( xFilial( "SF2" )+ cNumNota + cSerieNF + SL1->L1_CLIENTE + SL1->L1_LOJA ) )
	RecLock( "SF2", .T. )
	SF2->F2_FILIAL  := xFilial( "SF2" )
	SF2->F2_DOC     := cNumNota
	SF2->F2_SERIE   := cSerieNF
	SF2->F2_CLIENTE := SL1->L1_CLIENTE
	SF2->F2_LOJA    := SL1->L1_LOJA
	SF2->F2_EMISSAO := SL1->L1_EMISNF
	SF2->F2_ESPECI1 := SL1->L1_ESPECIE
	SF2->F2_VOLUME1 := SL1->L1_VOLUME
	SF2->F2_PDV		:= SL1->L1_PDV
	SF2->F2_COND	:= SL1->L1_CONDPG
	SF2->F2_DUPL	:= cFirst
	SF2->F2_VEND1	:= SL1->L1_VEND
	SF2->F2_PLIQUI	:= SL1->L1_PLIQUI
	SF2->F2_PBRUTO	:= SL1->L1_PBRUTO
	SF2->F2_TRANSP	:= SL1->L1_TRANSP
	SF2->F2_TPFRETE := SL1->L1_TPFRET 

	
	If lNFServ
		SF2->F2_ECF	:= ""
		cEspecie := "RPS" //Para NF de "servico" grava a especie como RPS (Recibo Provisorio de Servico)
	ElseIf lImpCupFis
		SF2->F2_ECF	:= "S"
		cEspecie	:= "CF"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for o estado de Piaui, grava ECF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If LjAnalisaLeg(18)[1]
			cEspecie := "ECF"
		EndIf
	Else
		SF2->F2_ECF	:= ""
		If cPaisLoc == "BRA"
			If cTiposDoc <> NIL
				cTiposDoc := StrTran( cTiposDoc, ";", CHR(13)+CHR(10))
				For nCount := 1 TO MLCount( cTiposDoc )
					cEspecie := AllTrim( StrTran( MemoLine( cTiposDoc,, nCount ), CHR(13), CHR(10) ) )
					nPosSign := Rat( "=", cEspecie)
					If nPosSign > 0 .AND. AllTrim( cSerie ) == AllTrim( SubStr( cEspecie, 1, nPosSign - 1 ) )
						If SX5->( DbSeek( xFilial("SX5") + "42" + SubStr( cEspecie, nPosSign + 1 ) ) )
							cEspecie := SubStr( cEspecie, nPosSign + 1 )
						Else
							cEspecie := SPACE(5)
						EndIf
						Exit
					Else
						cEspecie := SPACE(5)
					EndIf
				Next nCount
			EndIf				
		Else
			cEspecie := MVNOTAFIS
		EndIf
	EndIf
	SF2->F2_ESPECIE	:= cEspecie
	//Parametro MV_HORARMT habilitado pega a hora do smartclient, do servidor ou do Estado da Filial
	If cHoraRMT == "1"
		SF2->F2_HORA       := SubStr(GetRmtTime(),1,5)

	ElseIf cHoraRMT == "3"
		If cPaisLoc == "BRA"
			aArea2	:= GetArea()
			dbSelectArea("SM0")
			aAreaSM0	:= GetArea()
			dbSetOrder(1)
			If dbSeek(cEmpAnt+cFilAnt)
				aTimeUf := FwTimeUF(SM0->M0_ESTENT,,lHVerao)
			EndIf
			RestArea(aAreaSM0)
			RestArea(aArea2)
		
			SF2->F2_HORA := SubStr(aTimeUf[2],1,5)
		Else
			SF2->F2_HORA := SubStr(GetRmtTime(),1,5)
		EndIf

	Else // 2- Default (data do servidor)
		SF2->F2_HORA       := SubStr(Time(),1,5)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos Originarios do SA1 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF2->F2_EST		:= SA1->A1_EST
	SF2->F2_TIPOCLI	:= SA1->A1_TIPO

	SF2->(MsUnlock())
	SF2->(dbCommit())
EndIf
		
Return (NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTpNrNFS ºAutor³ Vendas Clientes    º Data ³  13/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o tratamento do parametro MV_FTVDTpNrNFS para o SIGALOJAº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA (V. Balcao e V. Assistida)                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDTpNrNFS()
Local cMV_TPNRNFS	:= SuperGetMV("MV_TPNRNFS",,"1")		// Utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
Local lMV_LJNFSXE	:= SuperGetMV("MV_LJNFSXE",,.F.)		// Utilizado para verificar como sera a numeracao das notas

If cMV_TPNRNFS == "3"
	DbSelectArea("SD9")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para manter a compatibilidade com o legado olha primeiro para o       ³
//³ parametro MV_LJNFSXE e se estiver desabilitado forca sempre pegar do  ³
//³ SX5                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                      
If !lMV_LJNFSXE
	cMV_TPNRNFS := "1"
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o parametro estiver configurado para pegar do SX5, muda para "2"   ³
	//³ para forcar pegar do SXE pois este trecho do fonte nao pega do SX5.   ³
	//³ Se for Localizacoes, nao permite que o conteudo se 3 pois serah imple-³
	//³ mentado apenas no Brasil nesta versao.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( cMV_TPNRNFS == "1" ) .OR. ( cPaisLoc <> "BRA" .AND. cMV_TPNRNFS == "3" )
		cMV_TPNRNFS := "2"
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o parametro MV_TPNRNFS estiver configura igual a "3" verifica tbem ³
	//³ se existe a tabela SD9. Caso o SD9 ainda nao exista, forca o conteudo ³
	//³ do parametro para "2".                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cMV_TPNRNFS == "3" .AND. Select("SD9") == 0
		cMV_TPNRNFS := "2"
	EndIf
EndIf

Return (cMV_TPNRNFS)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FTVDLogTefºAutor ³ Vendas Clientes    º Data ³  19/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Determina a pasta para geracao do LOG TEF				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Nenhum 													  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Pasta onde sera gerado o LOG								  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLogTef()
Local cDirLog  := ""				// Diretorio para o LOG

If cClientDir == NIL
   cClientDir  := GetClientDir()
EndIf
If lArqLog == NIL
   lArqLog  := File(cClientDir+"SIGALOJA.INI")
EndIf
If lLogHabilitado == NIL
   lLogHabilitado  := GetPvProfString("Logs TEF","Habilita","01",cClientDir+"SIGALOJA.INI") == "01"
EndIf

If lArqLog .AND. lLogHabilitado     
   cDirLog  := "\AUTOCOM\TEF"+cEmpAnt+cFilAnt+"\"
EndIf

Return (cDirLog)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FTVDIncluiNCC ºAutor ³Vendas Clientes   º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui/atualiza na SE1 as NCC utilizadas na venda quando o   º±±
±±º          ³ parametro parcialmente MV_LJCPNCC estiver igual a 1          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ FTVDIncluiNCC( ExpA1,  ExpN2,  ExpN3,  ExpC4,				³±±
±±³			 ³				ExpC5,  ExpC6,  ExpL7)							³±±
±±³			 ³ 		                                 						³±±
±±³          ³ ExpA1  - Array que contem todas as NCC selecionadas na venda ³±±
±±³          ³ ExpN2  - Valor Total das Nccs que foram utilizadas           ³±±
±±³          ³ ExpN3  - Valor Total das Nccs que serao geradas              ³±±
±±³          ³ ExpC4  - Valor da Numero que sera gravada na SE1				³±±
±±³          ³ ExpC5  - Valor do Parcela que sera gravada na SE1			³±±
±±³          ³ ExpC6  - Valor da Origem que sera gravada na SE1	    		³±±
±±³          ³ ExpL7  - Identifica o paramentro MV_USASPB					³±±
±±³          ³ ExpC8  - Conteudo do parametro MV_LJPREF. 					³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDIncluiNCC(aNCCItens, 	nNccUsada, 	nNccGerada,   cL1Doc, ;
							cParcela	, cOrigem	, lUsaSPB	, cL1Serie	,;
							aVendedor	)
Local nContaNCC		:= 0												// Variavel para contar as NCC's selecionadas durante a venda
Local nValorNCC		:= 0												// Variavel que identifica o valor que esta faltando a ser baixado da NCC
Local nRatFrete		:= 0												// Rateio do Frete
Local nTPCompNCC    := SuperGetMV("MV_LJCPNCC",,1)						//Tratamento para compensacao de NCC 1-Compensacao atual 2 - Nova Compensacao
Local nDecimal		:= TamSX3("E1_BASCOM1")[2] 							// N@ de decimais considerados no calculo         
Local lGeraSE1 		:= .T.												// Gera NCC
Local nVend			:= 0												// Contador de loop para vendedores

If nTPCompNCC == 2
	Return NIL
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valor que deve ser baixado das NCC's³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValorNCC = nNccUsada - nNccGerada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para reinserir que foram selecionadas na    ³
//³venda porem ainda possuem saldo                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nContaNCC := 1 to len(aNCCItens)            
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a NCC foi selecionada para ser utilizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aNCCItens[nContaNCC][1]
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso ja tenha atingido o valor a ser utilizado   ³
		//³as demais NCC's nao serao baixadas               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nValorNCC == 0
			aNCCItens[nContaNCC][1] := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³se o Valor da NCC atual foi menor ou igual a que sera utilzado a ³
		//³NCC sera completamente utilizada e nao gera nova NCC             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf ( nValorNCC >= aNCCItens[nContaNCC][2] ) .OR. ( ( nTPCompNCC == 3 ) .OR. ( nTPCompNCC == 4 ) )         
			nValorNCC -= aNCCItens[nContaNCC][2]
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso a reserva seja da mesma filial, não ha necessidade de ³
			//³gerar NCC novamente na baixa, já que foi gerada no pedido  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(SL1->L1_ORCRES) .AND. !Empty(SL1->L1_FILRES)
				lGeraSE1 := .F.
			EndIf

			If lGeraSE1
				RecLock("SE1",.T.)
				REPLACE SE1->E1_FILIAL	WITH xFilial("SE1")
	
				If (cOrigem == "FATA701" .AND. SL1->L1_TIPO=="P") .OR. (cOrigem == "LOJA010" .AND. SL1->L1_TIPO=="P")
					REPLACE SE1->E1_PREFIXO	WITH cL1Serie
				Else
					REPLACE SE1->E1_PREFIXO	WITH SF2->F2_PREFIXO 
				EndIf			
	
				REPLACE SE1->E1_NUM		WITH cL1Doc
				REPLACE SE1->E1_PARCELA	WITH cParcela
				REPLACE SE1->E1_NATUREZ	WITH &(SuperGetMV("MV_NATNCC"))
				REPLACE SE1->E1_PORTADO	WITH SL1->L1_OPERADO
				REPLACE SE1->E1_AGEDEP	WITH "."
				REPLACE SE1->E1_CONTA	WITH "."
				REPLACE SE1->E1_TIPO	WITH "NCC"
				REPLACE SE1->E1_EMISSAO	WITH aNCCItens[nContaNCC][4]//Data original do titulo gerado
				REPLACE SE1->E1_VALOR	WITH aNCCItens[nContaNCC][2] - nValorNCC //Saldo restante do titulo
				REPLACE SE1->E1_VENCTO	WITH SL1->L1_EMISNF
				REPLACE SE1->E1_VENCREA	WITH DataValida(SE1->E1_VENCTO,.T.)
				REPLACE SE1->E1_VENCORI	WITH SE1->E1_VENCTO
				REPLACE SE1->E1_SALDO	WITH SE1->E1_VALOR
				REPLACE SE1->E1_VLCRUZ	WITH xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
				REPLACE SE1->E1_EMIS1	WITH SL1->L1_EMISNF
				REPLACE SE1->E1_CLIENTE	WITH SA1->A1_COD
				REPLACE SE1->E1_LOJA	WITH SA1->A1_LOJA
				REPLACE SE1->E1_NOMCLI	WITH SA1->A1_NREDUZ
				If cPaisLoc <> "BRA"
					SA6->(DbSetOrder(1))
					If SA6->(DbSeek(xFilial("SA6")+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA))
						REPLACE SE1->E1_MOEDA WITH Max(SA6->A6_MOEDA,1)
					Else
						REPLACE SE1->E1_MOEDA	WITH 1
					EndIf
	 			Else
					REPLACE SE1->E1_MOEDA	WITH 1
				EndIf
				REPLACE SE1->E1_STATUS	WITH If(SE1->E1_SALDO>0.01,"A","B")
				REPLACE SE1->E1_SITUACA	WITH IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,"NCC",SL1->L1_OPERADO),"0")
				REPLACE SE1->E1_ORIGEM	WITH cOrigem
				REPLACE SE1->E1_MULTNAT	WITH "2"
				REPLACE SE1->E1_FLUXO	WITH "N"
				//Grava a chave do primeiro indice da NCC original //Chave-> E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
				REPLACE SE1->E1_HIST	WITH xFilial("SE1") + aNCCItens[nContaNCC][9] + aNCCItens[nContaNCC][3] + aNCCItens[nContaNCC][10] + aNCCItens[nContaNCC][11]
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ajusta a modalidade de pagamento quando o parametro³
				//³MV_USASPB estiver ativo                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lUsaSPB
					REPLACE SE1->E1_MODSPB	WITH "1"
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Desconta Frete da base de calculo, caso esteja setado no cadastro de vendedores³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA3->(DbSetOrder(1))
				For nVend := 1 to Min(Len(aVendedor),5)
					nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRTOT) * SE1->E1_VLCRUZ,nDecimal )
					If SA3->(DbSeek(xFilial("SA3")+aVendedor[nVend][1]))
					If ( SA3->A3_FRETE == "N" )
							nRatFrete		:= (aVendedor[nVend][3] * 100) / SL1->L1_VLRLIQ	//Em % o valor da parcela
						nRatFrete		:= (nRatFrete * SL1->L1_FRETE) / 100			//Calcula o proporcional do frete
							REPLACE	&("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round(nBaseCom - nRatFrete,nDecimal)	//Calcula a base de comissao descontando o frete
						Else
							REPLACE	&("SE1->E1_BASCOM"+Str(nVend,1)) WITH Round(nBaseCom,nDecimal)	//Calcula a base de comissao
					EndIf
				EndIf
				Next nVend
				
				SE1->(MsUnlock()) 
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera a Variavel de saldo restante da NCC para que as demais³
			//³NCC nao sejam utilizadas                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorNCC := 0
			
		EndIf
	EndIf

Next nContaNCC 

Return NIL             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FTVDInMovNCC  ºAutor ³  Vendas Clientes º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui na SE5 os dados da NCC e baixa os titulos da SE1 con- º±±
±±º          ³ forme a necessidade                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ FTVDInMovNCC( ExpA1,  ExpN2,  ExpC3,  ExpN4, N5, N6)			³±±
±±³			 ³ 		                                 						³±±
±±³          ³ ExpA1  - Array que contem todas as NCC selecionadas na venda ³±±
±±³          ³ ExpN2  - Numero de Casas que deve ser arredondada a moeda    ³±±
±±³          ³ ExpC3  - Dado a ser gravado no campo documento do se5        ³±±
±±³          ³ ExpN4  - Numero do registo que foi incluido a SE1			³±±
±±³          ³ ExpN5  - NCC Usada                               			³±±
±±³          ³ ExpN6  - NCC Gerada                                          ³±±
±±³			 ³ 		                                 						³±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                              						        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDInMovNCC(	aNccItens,	nRndMoed1,	cDocCred,	nRecnoSE1, ;
							nNccUsada, 	nNccGerada) 

Local nX           
Local cDocNCC											// chave para identificacao da NCC no SE1
Local cTipoDoc											// Variavel de gravacao na SE5 no campo E5_TIPODOC   
Local cBenef			:= Space(1)					 	// Variavel de gravacao na SE5 no campo E5_BENEF   
Local nValor											// Variavel de gravacao na SE5 no campo E5_VALOR
Local cMoeda											// Variavel de gravacao na SE5 no campo E5_MOEDA
Local nSaldo											// Variavel de gravacao na SE5 no campo E5_VLMOED2
Local nTPCompNCC    	:= SuperGetMV("MV_LJCPNCC",,1)	//Tratamento para compensacao de NCC 1-Compensacao atual 2 - Nova Compensacao
Local nDecs         	:= 2
Local lGravaSE5			:= .T.							// Se deve gravar o SE5
Local lBaixarNCC		:= .T.							// baixa o NCC total ou parcial
Local nValorNCCAtual	:= 0							// Valor da NCC Atual
Local nValorNCC			:= 0							// Valor a ser Baixado nas ncc
Local cSeqBxCp 			:= ""							// Numero sequencial da baixa
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valor que deve ser baixado das NCC's³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValorNCC = nNccUsada - nNccGerada

For nX := 1 to Len(aNccItens)

	If aNccItens[nX][1]     
	
		SE1->(DbGoTo(aNccItens[nX][5]))
					
		cDocNCC := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_LOJA

		cBenef := Space(1)  
		If SE1->E1_TIPO == "NCC"
			cTipoDoc := "BA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Coloca o nome do cliente no E5_BENEF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->( DbSetOrder( 1 ) )
			If SA1->( DbSeek( xFilial( "SA1" ) + SE1->E1_CLIENTE + SE1->E1_LOJA ) )
				cBenef := SA1->A1_NOME
			EndIf
		Else
			cTipoDoc := "CP"
		EndIf
                
  		lGravaSE5 := .T.
		If ( nTPCompNCC == 1 ) .OR. ( nTPCompNCC == 3 ) .OR. ( nTPCompNCC == 4 )         
			nValor	:= Round(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,1,dDataBase,nRndMoed1+1),nRndMoed1)
		Else    
			If nValorNCC == 0
				lGravaSE5 := .F.
			ElseIf nValorNCC >= aNCCItens[nX][2]
				lBaixarNCC := .T.
				nValorNCC -= aNCCItens[nX][2]   
				If cPaisLoc == "BRA"
					nValor := Round(xMoeda(aNccItens[nX][6],SE1->E1_MOEDA,1,dDataBase,nRndMoed1+1),nRndMoed1)
				Else 
					nDecs  := MsDecimais(SE1->E1_MOEDA)			
					nValor := Round(xMoeda(aNccItens[nX][6],aNccItens[nX][8],1,dDataBase,nRndMoed1+1),nRndMoed1)					
				EndIf
			Else
				lBaixarNCC := .F.
				If cPaisLoc == "BRA"
					nValor := Round(xMoeda(nValorNCC,SE1->E1_MOEDA,1,dDataBase,nRndMoed1+1),nRndMoed1)
				Else 
					nDecs  := MsDecimais(SE1->E1_MOEDA)			
					nValor := Round(xMoeda(nValorNCC,aNccItens[nX][8],1,dDataBase,nRndMoed1+1),nRndMoed1)					
				EndIf
				nValorNCCAtual := nValorNCC
				nValorNCC := 0
			EndIf
				
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a proxima sequencia de baixa                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		cSeqBxCp := FaNxtSeqBx()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordem dos campos que serao gravados no SE5              ³			
		//³FTVDInSE5( dData, 		Tipo, 		TipoDoc,	Benef, ;   ³
		//³			Valor, 		Moeda,		Saldo, 		DtDigit, ; ³
		//³			Naturez, 	DtDispo,	Banco,		Agencia, ; ³
		//³			Conta,		RecPag, 	MotBX,		Prefixo, ; ³
		//³			Numero,		Parcela, 	CliFor,		Cliente, ; ³
		//³			Loja,		Histor, 	Document)              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGravaSE5
			FTVDInSE5(SL1->L1_EMISNF, 		SE1->E1_TIPO, 		cTipoDoc,				cBenef, ;  
					nValor, 				"01",				SE1->E1_SALDO, 			dDataBase, ;
					SE1->E1_NATUREZ, 		SE5->E5_DATA,		SL1->L1_OPERADO,		".", ;
					".",					"R", 				"CMP",					SE1->E1_PREFIXO, ;		
					SE1->E1_NUM,			SE1->E1_PARCELA, 	SE1->E1_CLIENTE,		SE1->E1_CLIENTE, ;		
					SE1->E1_LOJA,			STR0010, 			cDocCred,				cSeqBxCp,;
					SE1->E1_FILORIG )
		EndIf		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza saldo dos titulos do cliente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! SuperGetMV( "MV_CLIPAD" )+ SuperGetMV( "MV_LOJAPAD" ) == SA1->A1_COD+SA1->A1_LOJA
          	AtuSalDup("+",SE1->E1_SALDO,SE1->E1_MOEDA,SE1->E1_TIPO,,SE1->E1_EMISSAO)
		EndIf	
		                   
		If lGravaSE5
			RecLock("SE1",.F.)

			If lBaixarNCC 
				REPLACE SE1->E1_SALDO	WITH 0
				REPLACE SE1->E1_STATUS	WITH "B"
				REPLACE SE1->E1_VALLIQ	WITH SE1->E1_VALOR
			Else 
				REPLACE SE1->E1_SALDO	WITH aNCCItens[nX][2] - nValorNCCAtual
				REPLACE SE1->E1_VALLIQ	WITH SE1->E1_VALLIQ + nValorNCCAtual
			EndIf  
			
			REPLACE SE1->E1_BAIXA	WITH SL1->L1_EMISNF
			REPLACE SE1->E1_MOVIMEN	WITH SL1->L1_EMISNF
			SE1->(MsUnlock())
		EndIf
		
		If nRecnoSE1 > 0
			SE1->(DbGoTo(nRecnoSE1))
		EndIf

		cBenef := Space(1)		
		If SE1->E1_TIPO == "NCC"
			cTipoDoc := "BA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Coloca o nome do cliente no E5_BENEF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->( DbSetOrder( 1 ) )
			If SA1->( DbSeek( xFilial( "SA1" ) + SE1->E1_CLIENTE + SE1->E1_LOJA ) )
				cBenef := SA1->A1_NOME
			EndIf
		Else
			cTipoDoc := "CP"
		EndIf

		If cPaisLoc == "BRA"
			If nTPCompNCC == 1
				lGravaSE5 := .T.
				nValor	 := xMoeda(aNccItens[nX][2],SE1->E1_MOEDA,1)
			EndIf
			cMoeda	 := Nil
			nSaldo	 :=	aNccItens[nX][2]
		Else
		    nDecs  := MsDecimais(SE1->E1_MOEDA)			
		    If nTPCompNCC == 1 
		    	lGravaSE5 := .T.
				nValor := Round(xMoeda(aNccItens[nX][6],aNccItens[nX][8],1,dDataBase,nRndMoed1+1),nRndMoed1)		                  
		    EndIf
			cMoeda :=	"01"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|  E5_VLMOED2 deve ser gravado na moeda do titulo original(CR)                             |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    nSaldo	 :=	Round(xMoeda(aNccItens[nX][6],aNccItens[nX][8],SE1->E1_MOEDA,dDataBase,nDecs+1),nDecs)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordem dos campos que serao gravados no SE5              ³			
		//³FTVDInSE5( dData, 		Tipo, 		TipoDoc,	Benef, ;   ³
		//³			Valor, 		Moeda,		Saldo, 		DtDigit, ; ³
		//³			Naturez, 	DtDispo,	Banco,		Agencia, ; ³
		//³			Conta,		RecPag, 	MotBX,		Prefixo, ; ³
		//³			Numero,		Parcela, 	CliFor,		Cliente, ; ³
		//³			Loja,		Histor, 	Document)              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGravaSE5
			FTVDInSE5(dDataBase, 			SE1->E1_TIPO, 		cTipoDoc,			cBenef, ;  
					nValor, 			cMoeda,				nSaldo, 			dDataBase, ;
					SE1->E1_NATUREZ,	SE5->E5_DATA,		SE1->E1_PORTADO,	".", ;
					".",				"R", 				"CMP",				SE1->E1_PREFIXO, ;		
					SE1->E1_NUM,		SE1->E1_PARCELA, 	SE1->E1_CLIENTE,	SE1->E1_CLIENTE, ;		
					SE1->E1_LOJA,		STR0010, 			cDocNCC,			cSeqBxCp,;
					SE1->E1_FILORIG )
		EndIf				
		
		RecLock("SE1",.F.)
		SE1->E1_SALDO := 0
		If SE1->E1_SALDO = 0
			REPLACE SE1->E1_STATUS 	WITH "B"
			REPLACE SE1->E1_BAIXA 	WITH dDataBase
			REPLACE SE1->E1_MOVIMEN	WITH dDataBase
			REPLACE SE1->E1_VALLIQ	WITH SE1->E1_VALOR
		EndIf
		MsUnlock()
		
	EndIf
Next nX

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ FTVDInSE5     ºAutor ³  Vendas Clientes   º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui na SE5 conforme os parametros informados				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ FTVDInSE5( ExpD1,  ExpC2,  ExpC3,  ExpC4, 						³±±
±±³			 ³		    ExpN5,  ExpC6,  ExpN7,  ExpD8, 						³±±
±±³			 ³ 		    ExpC9, ExpD10, ExpC11, ExpC12, 						³±±
±±³			 ³         ExpC13, ExpC14, ExpC15, ExpC16,						³±±
±±³			 ³ 		   ExpC17, ExpC18, ExpC19, ExpC20,						³±±
±±³			 ³ 		   ExpC21, ExpC22, ExpC23)								³±±
±±³			 ³ 		                                 						³±±
±±³          ³ ExpD1  - campo E5_DATA										³±±
±±³          ³ ExpC2  - Campo E5_TIPO										³±± 
±±³          ³ ExpC3  - Campo E5_TIPODOC									³±± 
±±³          ³ ExpC4  - Campo E5_BENEF 										³±±
±±³          ³ ExpN5  -	Campo E5_VALOR										³±±
±±³			 ³ ExpV6  - Campo E5_MOEDA										³±±
±±³          ³ ExpN7  - Campo E5_SALDO										³±±
±±³          ³ ExpD8  - Campo E5_DTDIGIT									³±±
±±³          ³ ExpC9  -	Campo E5_NATUREZ 									³±±
±±³			 ³ ExpD10 - Campo E5_DTDISPO									³±±
±±³          ³ ExpC11 - Campo E5_BANCO										³±±
±±³          ³ ExpC12 - Campo E5_AGENCIA									³±±
±±³          ³ ExpC13 -	Campo E5_CONTA 										³±±
±±³			 ³ ExpC14 - Campo E5_RECPAG										³±±
±±³          ³ ExpC15 - Campo E5_MOTBX										³±±
±±³          ³ ExpC16 - Campo E5_PREFIXO									³±±
±±³          ³ ExpC17 -	Campo E5_NUMERO										³±±
±±³			 ³ ExpC18 - Campo E5_PARCELA									³±±
±±³          ³ ExpC19 - Campo E5_CLIFOR										³±±
±±³          ³ ExpC20 - Campo E5_CLIENTE									³±±
±±³          ³ ExpC21 -	Campo E5_LOJA 										³±±
±±³			 ³ ExpC22 - Campo E5_HISTOR										³±±
±±³          ³ ExpC23 - Campo E5_DOCUMENT									³±±
±±³			 ³ 		                                 						³±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                              						        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDInSE5(dData, 		cTipo, 		cTipoDoc,	cBenef, ;  
						nValor, 	cMoeda,		nSaldo, 	dDtDigit, ;
						cNaturez, 	dDtDispo,	cBanco,		cAgencia, ;
						cConta,		cRecPag, 	cMotBX,		cPrefixo, ;		
						cNumero,	cParcela, 	cCliFor,	cCliente, ;		
						cLoja,		cHistor, 	cDocument,	cSeq	, ;
						cFilOriTit )

RecLock("SE5",.T.)
SE5->E5_FILIAL	:= xFilial("SE5")
SE5->E5_FILORIG	:= If(!Empty(cFilOriTit),cFilOriTit,cFilAnt)

REPLACE SE5->E5_DATA 	WITH dData  
REPLACE SE5->E5_TIPO	WITH cTipo    
REPLACE SE5->E5_BENEF 	WITH cBenef
REPLACE SE5->E5_TIPODOC	WITH cTipoDoc
REPLACE SE5->E5_VALOR	WITH nValor
REPLACE SE5->E5_MOEDA	WITH cMoeda
REPLACE SE5->E5_VLMOED2	WITH nSaldo  
REPLACE SE5->E5_DTDIGIT	WITH dDtDigit
REPLACE SE5->E5_NATUREZ	WITH cNaturez
REPLACE SE5->E5_DTDISPO	WITH dDtDispo
REPLACE SE5->E5_BANCO	WITH cBanco 
REPLACE SE5->E5_AGENCIA	WITH cAgencia
REPLACE SE5->E5_CONTA	WITH cConta 
REPLACE SE5->E5_RECPAG	WITH cRecPag
REPLACE SE5->E5_MOTBX	WITH cMotBX 
REPLACE SE5->E5_PREFIXO	WITH cPrefixo
REPLACE SE5->E5_NUMERO	WITH cNumero
REPLACE SE5->E5_PARCELA	WITH cParcela
REPLACE SE5->E5_CLIFOR	WITH cCliFor
REPLACE SE5->E5_CLIENTE	WITH cCliente
REPLACE SE5->E5_LOJA 	WITH cLoja  
REPLACE SE5->E5_HISTOR	WITH cHistor
REPLACE SE5->E5_DOCUMEN WITH cDocument
REPLACE SE5->E5_FORNADT WITH cCliente
REPLACE SE5->E5_LOJAADT WITH cLoja

If cTipo $ "NCC/CR /RA "
	REPLACE SE5->E5_SEQ 	WITH cSeq 
EndIf

SE5->(MsUnlock())

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDMsgGrvTudo ºAutor  ³ Vendas Clientes   º Data ³05/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mensagem de erro e grava o erro                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³FTVDMsgGrvTudo(ExpL1, ExpC2, ExpC3)					       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ FTVDMsgGrvTudo( ExpL1, ExpC2, ExpC3)					       ³±±
±±³			 ³ 			                                                   ³±±
±±³			 ³ ExpL1 - Se esta utlizando venda assistida                   ³±±
±±³			 ³ ExpC2 - Numero do Orcamento                                 ³±±
±±³			 ³ ExpC3 - Texto a ser gravado                 				   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum			    		  							   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDMsgGrvTudo( lScreen, cNumOrc, cTexto)
Local cError  := STR0075 + cEmpAnt + STR0076 + cFilAnt + "  " + DToC(dDataBase) + "  " + Time() + ;
                 Chr(10) + cTexto + Chr(10)  // "Empresa:" ### " Filial:"

If !lScreen
	ConOut(Repl("*",40)+Chr(10)+Chr(10)+cError)
	ConOut(STR0077)  //'Este registro possui inconsistencias.'
	conOut(STR0078+Chr(10)+Repl("*",40))  //'Corrija-o e altere o L1_SITUA de "ER" Para "RX".'
EndIf

FTVDGravaLog( lScreen, cNumOrc, cTexto)
MsgStop(cTexto)

Return .T.  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDGravaLog ºAutor  ³ Vendas Clientes     º Data ³05/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o log                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ FTVDGravaLog(ExpL1, ExpC2, ExpC3)					          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ FTVDGravaLog(ExpL1, ExpC2, ExpC3)						      ³±±
±±³			 ³ 			                                                  ³±±
±±³			 ³ ExpL1 - Se esta utlizando venda assistida                  ³±±
±±³			 ³ ExpC2 - Numero do Orcamento                                ³±±
±±³			 ³ ExpC3 - Texto a ser gravado                 		          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGravaLog( lScreen, cNumOrc, cTexto )  

If lRemoteType .AND. !Empty(LOG_TEF)
	LjWriteLog( LOG_TEF + cNumOrc + '.TXT', cTexto + ' - InTransaction = '+ If(InTransaction(),'.T.','.F.') )
Else
	ConOut("Log - Orcamento: " + cNumOrc + " - mensagem: " + cTexto )
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDGravaErr ºAutor  ³ Vendas Clientes     º Data ³06/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava erro no SL1                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ FTVDGravaErr()            								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDGravaErr()

RecLock("SL1", .F.)
REPLACE	SL1->L1_SITUA WITH "ER"
SL1->(MsUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDVerifGrv ºAutor  ³ Vendas Clientes     º Data ³14/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a venda foi grava corretamente                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ FTVDVerifGrv()            								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDVerifGrv( cDoc   , cSerie, cCliente, cLoja,;
						    cNumOrc )   
						    
Local cNumDoc := PadR(cDoc,TamSX3("F2_DOC")[1])	//Codigo do documento


//SF2 - indice 1 - F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
SF2->( DbSetOrder( 1 ) )
If ! SF2->( DbSeek( xFilial( "SF2" ) + cNumDoc + cSerie  + cCliente + cLoja) )
	FTVDGravaLog(.T., cNumOrc, "ERRO - SF2 nao encontrado Doc->" + cDoc + " Serie->" + cSerie + " Cliente->" + cCliente + " Loja->" + cLoja)
	Return .F.
EndIf
                                      
//SD2 - indice 3 - D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
SD2->( DbSetOrder( 3 ) )
If ! SD2->( DbSeek( xFilial( "SD2" ) + cNumDoc + cSerie + cCliente + cLoja) )
	FTVDGravaLog(.T., cNumOrc, "ERRO - SD2 nao encontrado Doc->" + cDoc + " Serie->" + cSerie + " Cliente->" + cCliente + " Loja->" + cLoja)
 	Return .F.
EndIf     

//Verificar se o L1_DOC e L1_SERIE foram gravados 
SL1->( DbSetOrder( 1 ) )
If SL1->( DbSeek( xFilial( "SL1" ) + cNumOrc) )
	If Empty( SL1->L1_DOC ) .OR. Empty( SL1->L1_SERIE )
		If Empty( SL1->L1_DOCPED ) .OR. Empty( SL1->L1_SERPED )
			FTVDGravaLog(.T., cNumOrc, "ERRO - SL1 ou L1_DOC ou L1_SERIE esta vazio")
    	 	Return .F.
	 	EndIf
 	EndIf
Else
	FTVDGravaLog(.T., cNumOrc, "ERRO - Nao encontrou ou registro no SL1 Orcamento->" + cNumOrc)
	Return .F.	
EndIf     

Return .T.                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDGrvTranºAutor  ³ Vendas Clientes     º Data ³21/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a venda foi grava corretamente                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ FTVDGrvTran()            								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                
Static Function FTVDGrvTran(	lScreen, 		cNumOrc, 		aSL1, 			aSL2		,;
							lImpCupFis, 	aNotas, 		cNumNota, 		cSerie		,;
							nMaxItens, 		aImpsSF2, 		nTotLiq, 		nTotImp		,;
							nTotDesc , 		nBaseDup, 		nDecimais, 		nBasePS2	,;
							nValPS2	 , 		nBaseCF2, 		nValCF2, 		aRecSE1		,;
							aVlrAcres, 		cMV_TPNRNFS, 	lFinanceiro, 	nNccUsada	,;
							aNccItens,		nNccGerada,		aReceb,			aImpCheque	,;
							nMoedaCor,		nNumItens,		nFrete	  ,		nSeguro	   	,;
							nDespesa ,		nCheck,         cLQFrete,		lRetIncSx5	,;
							aAcrFin	 ,		lPedFin,		cEspecie, 		cFilSx5Aux, nOpc  )
							
Local nTotItens		:= FTVDxTotItens()								// Valor total dos itens
Local nRecnoSL2     := 1											// Recno do SL2
Local nNotaAtu  	:= 1											// Indice no array de notas
Local cFirst														// Numero da Primeira nota (F2_DUPLI)
Local nRecnoSa1     := 0											// Recno do cliente
Local lCliente	 	:= .F.											// Procura cliente pelo CGC
Local nTotFin    	:= 0											// Variavel que realiza a somatoria do SL4, valor dos titulos financiados para a venda em modo Off Line
Local cNumContra 	:= ""											// Variavel que armazenara temporariamente o codigo do contrato para venda em modo Off Line
Local cRecno		:= 0											// Recno do SM0
Local lFaturar  	:= .T.											// Gerar nota Fiscal .T. ou .F. (Eh falso somente quando eh pedido nao finalizado)
Local nItens    	:= 0											// Controle do numero de itens por nota
Local cItemNF   	:= "00"											// Controle para numeracao de itens acima de 100 (A0,A1,...)
Local nValIss		:= 0											// Valor total di ISS
Local nF2ValISS		:= 0											// Soma o valor do ISS, caso o parametro lMvTpAbISS == .T. e lMvDescISS == .F.
Local nF2BaseISS	:= 0											// Soma a base do ISS, caso o parametro lMvTpAbISS == .T. e lMvDescISS == .F.
Local aLivro 		:= {}											// Array utilizado na gravacao do livro fiscal - Localizacoes 
Local nValIcm		:= 0											// Valor total do ICMS
Local nValIpi		:= 0											// Valor total do IPI
Local nBrIcms		:= 0											// Valor total de base do ICMS Retido
Local nIcmsRet  	:= 0											// Valor total de ICMS Retido
Local nValPIS    	:= 0											// Valor total do PIS
Local nValCSLL   	:= 0											// Valor total do CSLL
Local nValCOFI   	:= 0											// Valor total do COFINS
Local nValINSS   	:= 0											// Valor total do INSS
Local nValIRRF   	:= 0											// Valor total do IRRF
Local nBasePIS    	:= 0											// Base de calculo do PIS
Local nBaseCSLL   	:= 0											// Base de calculo do CSLL
Local nBaseCOFI   	:= 0											// Base de calculo do COFINS
Local nBaseINSS   	:= 0											// Base de calculo do INSS
Local nBaseIRRF   	:= 0											// Base de calculo do IRRF
Local cProxNum  	:= ""											// Proximo numero
Local nAliqISS		:= 0											// Aliquota do ISS caso nao exista
Local aImps			:={}											// Array para armazenamento dos dados do Imposto - Localizações
Local nPos			:=0                								// Utilizado para armazenar o posicionamento dos campos de impostos  -  Localizações
Local aImpVarSD2	:= {}											// Array utilizado na gravacao do livro fiscal - Localizacoes
Local aGetBook 														// Array utilizado na gravacao do livro fiscal - Localizacoes 
Local aVendedor		:= {}											// Vendedores utilizados no SL2, para gravacao no financeiro
Local nRecnoSF2		:= 0 											// Controle do recno do SF2
Local aCaixaFin 	:= {} 											// Array com dados do SA6
Local nY			:= 0											// Utilizado para contadores diversos
Local nI			:= 0											// Utilizado para contadores diversos
Local nX			:= 0											// Utilizado para contadores diversos
Local i				:= 0						    				// Utilizado para contadores diversos
Local nVlrAcreFin	:= 0											//Total do Acrescimo Financeiro.
Local lFTVDGRVAD2 	:= ExistBlock( "FTVDGRVAD2" )						// Ponto de entrada antes da gravacao do SD2
Local nDecDesc		:= TamSX3("D2_DESC")[2]							// Numero de Decimais do Campo D2_DESC
Local aRelImp    	:= MaFisRelImp("MT100",{ "SD2" })				// Retorno da funcao MaFisRelImp()
Local lTrnOk		:= .F.											// Identifica se toda a transacao foi realizada com sucesso
Local lMvTpAbISS	:= ( SuperGetMV("MV_TPABISS", NIL, "1")=="1" ) // Existe abatimento de ISS
Local lMvDescISS	:= SuperGetMV("MV_DESCISS", NIL, .T.)			// Verifica se o ISS deve ser descontado ou nao
Local nTamAE_COD  	:= TamSx3("AE_COD")[1] 							// Tamanho do campo AE_COD
Local cMV_FORMCRD	:= SuperGetMV("MV_FORMCRD",,"CH/FI")			// Formas de pagamento que devem ter analise de credito
Local cMvAliqIss	:= SuperGetMV( "MV_ALIQISS" )					// Variavel com a aliquota DEFAULT do ISS
Local lFirst    	:= .T.							   				// Controle para primeira nota (caso haja desmembramento)
Local aTotais		:= {0, 0, 0}									// 	Acumuladores [01] F2_VALMERC,[02] F2_DESCONT, [03] F2_VALACRS
Local nComis		:= 0											// Valor da comissao para o item
Local nVAlFSD		:= 0											// Soma Frete Seguro e Despesas
Local lFisLivro 	:= (SuperGetMV("MV_LJLVFIS",,1) == 2)			// Utiliza novo conceito para geracao do SF3
Local aAreaSC0		:= {}											//Reservas
Local cCodProd      := ""                                           // Recebe o Codigo do produto quando for Template de Otica
Local lEmisNF		:= .F.											// Se esta emitindo NF ou Cupom
Local cNumNFFech	:= ""											// Numero da NF a ser finalizada
Local aAreaSF2		:= {}											// Armazena o posicionamento do SF2
Local lCalcFin		:= (SuperGetMv("MV_CALCFIN",,"M")== "F")  		//variavel para controle do parametro MV_CALCFIN = [F]inanciado
Local cAux          := ""                                           //ajuda a controlar o calculo dos impostos variaveis (localizacao)    
Local aProdCri		:= {}	
Local cGrupoProd    := {}
Local nTotPontos  	:= 0
Local cPgVc 		:= ""
Local lUsaCrd		:= SuperGetMV("MV_FRTCRD",,.F.)				
Local lGerInt       := SuperGetMv("MV_LJGRINT",.F.,.F.) 				// Verifica se tem integracao ou nao
Local lCAT83		:= .F.
Local nDedICM		:= 0
Local cLjPref		:= ""											// Prefixo do titulo a ser gravado nos campos x_PREFIXO
Local lVAssConc	    := FTVDVassConc()								// Indica se o cliente utiliza a Vda Assistida Concomitante
Local lMVLJPRDSV    := SuperGetMv("MV_LJPRDSV",.F.,.F.) 			// Verifica se esta ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas
Local aItensProd	:= {}											// Armazena somente itens de "Produto"
Local aItensServ	:= {}											// Armazena somente itens de "Servico"
Local aItensSL2		:= {}											// Armazena todos os itens da SL2 {Itens de "produto"} e {Itens de "servico"}
Local lFechaSF2 	:= .F.
Local nIndnX		:= 0
Local nIndnY		:= 0
Local lIsNextNF 	:= .T.
Local lQuebraNF		:= .F.											// Controla se quebra a Nota (SF2), gerando uma nota com itens de "produto" e outra com itens de "servico"
Local cSerieRPS		:= ""											// Serie da NF de Servico RPS
Local cNumNfRPS 	:= ""											// Numero da NF de Servico RPS
Local lIsNFServ 	:= .F.											// Controla se a NF em questao eh NF de "servico"
Local lTemItServ  	:= .F.											// Controla se tem ou nao itens de "servico" na venda
Local aNotaRPS 	 	:= {}											// Array com informacoes do Numero e Serie da NF de "Servico" (RPS)
Local cSerieNF 		:= cSerie										// Serie da Nota Fiscal
Local lBreakNFPS 	:= .F.  										// Indica que ira quebrar a NF em mais de uma nota (no caso de existir itens de "Produto" e de "Servico")
Local nW			:=  0 									
Local lLeiTran		:= SD2->(FieldPos("D2_TOTIMP"))> 0 .And. SF2->(FieldPos("F2_TOTIMP"))> 0 .And. SF2->(FieldPos("F2_TIPIMP"))>0  //Verifica se existem os campos para utilização da Lei da transparência
Local lLeiTrIBPT 		:= SD2->(FieldPos("D2_TOTFED"))> 0 .And. SD2->(FieldPos("D2_TOTEST"))>0 .And. SD2->(FieldPos("D2_TOTMUN"))>0 .And. SF2->(FieldPos("F2_TOTFED"))> 0 .And. SF2->(FieldPos("F2_TOTEST"))>0 .And. SF2->(FieldPos("F2_TOTMUN"))>0 //Verifica se existem os campos DO IBPT para utilização da Lei da transparência
Local aAlqLeiTr		:= {} 		       							   // array com valores da  aliquota retornado pela função fiscal (Lei transparência) 1-Aliq Total|2-Aliq Federal|3-Aliq Estadual|4-Aliq Municipal
Local xAlqLeiTr		:= Nil		       							   // variavel que controla o retorno da função AlqLei2741
Local nTotAlq		:= 0                                            // valor total da  aliquota a ser gravada no campo D2_TOTIMP
Local cMvFisCTrb 	:= SuperGetMv("MV_FISCTRB",.F.,"1")             // método de consulta do percentual de carga tributária.Informe 1 para tratamento legado ou 2 alíquotas da Nota Fiscal e CGA/CGB - #conteudo gravado no campo D2_TIPIMP
Local cMvFisAlCT   	:= SuperGetMv("MV_FISALCT",.F.,"3")             // Informar qual o método de composição da carga tributária quando MV_FISCTRB = 2.
Local lMvFisFRas    := SuperGetMv("MV_FISFRAS",.F.,.F.)             // Indica se utilizara a rastreabilidade no faturamento para preenchimento dos campos que necessitam desta funcionalidade 
Local aSxFci		:= {}	                                    	 // Verifica parametrização e campos para uso das informações de FCI
Local nItem			:= 0										     // Numero do item a ser processado (Lei Transparência)	
Local nAlqFed		:= 0                                            // valor total do item da  aliquota Fedral 
Local nAlqEst		:= 0                                            // valor total do item da  aliquota Estadual
Local nAlqMun		:= 0 												  // valor total do item da  aliquota Municipal	
Local nDescCond		:= 0											// Valor do desconto (Desconto Condicional - Lei transparência)
Local aArea2	:= {}
Local aAreaSM0	:= {}
Local aTimeUf	:= {}
Local lHVerao	:= SuperGetMv("MV_HVERAO",.F.,.F.) // Verifica se o local fisico do servidor está em Horário de Verão  .F. Não / .T. Sim
Local cHoraRMT	:= ""
Local nContErr	:= 0

Private cEspecie  	:= ""									   		// Cupom fiscal ou NF
Private nTotCargT	:= 0											// Variavel do valor total de carga tributáia - somatótia dos itens
Private nTotFed  	:= 0												  // valor total da  aliquota Fedral 
Private nTotEst  	:= 0												  // valor total da  aliquota Estadual
Private nTotMun	:= 0												  // valor total da  aliquota Municipal

DEFAULT cLQFrete	:= "" 											// Recebe conteudo do campo LQ_TPFRET 1- CIF 2- FOB							 
DEFAULT lRetIncSx5  := .F.											// Verifica se já atualizou o SX5 
DEFAULT lPedFin		:= .F.									        // Indica se e um pedido
DEFAULT aAcrFin     := {}
DEFAULT cFilSx5Aux  := xFilial("SX5")
DEFAULT nOpc		  := 0

cHoraRMT := SuperGetMv("MV_HORARMT",.F.)
If ValType(cHoraRMT) == "L"
	If cHoraRMT
		cHoraRMT := "1"
	Else
		cHoraRMT := "2"
	EndIf
Else
	If cHoraRMT == NIL
		cHoraRMT := "2"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Begin Transaction³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDGravaLog(lScreen, cNumOrc, '1) LOJXFUNC -- FTVDGrvTudo ' + Replicate('-',40) + Chr(13) + Chr(10) + ;
                             '	2) cEstacao = '            + cEstacao + Chr(13) + Chr(10) + ;
                                '	3) lFiscal = '             + If(lFiscal,'.T.','.F.') + Chr(13) + Chr(10) + ;
                                '	4) cUsuario = '            + cUserName + Chr(13) + Chr(10) + ;
                                '	5) xNumCaixa() = '         + xNumCaixa() + Chr(13) + Chr(10) + ;
                                '	6) lImpCupFis = '          + If(lImpCupFis,'.T.','.F.') + Chr(13) + Chr(10) + ;				                                
                                '	7) L1_DOC = '              + SL1->L1_DOC + Chr(13) + Chr(10) + ;
                                '	8) L1_SERIE = '            + SL1->L1_SERIE + Chr(13) + Chr(10) + ;				                                
                                '	9) Tem Log = '            + Subs(FTVDGetProfile("LOGERRO"),1,1) + Chr(13) + Chr(10) + ;				                                
                                '	10) Tem Monitoramento = '            + Subs(FTVDGetProfile("LOGERRO"),4,1) + Chr(13) + Chr(10) + ;				                                
                                '	11) BEGIN TRANSACTION')

//Somente considera ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas, se a venda nao for com "Reserva" e nao for concomitante
lMVLJPRDSV := lMVLJPRDSV .And. Empty(SL1->L1_ORCRES) .And. Empty(SL1->L1_DOCPED) .And. !lVAssConc

If cPaisLoc == "BRA"
	aSxFci := Iif(FindFunction("FTVDCFciParam") .And. cPaisLoc == "BRA", FTVDCFciParam(), {.F. , "", .F., .F., .F., .F., .F., .F.})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³So devem ser atualizadas as SL1, SL2 e SF2 quando a venda for venda assistida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lScreen            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da SL1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDGeraSL( "SL1", aSL1, .F., .F. )       
	FTVDGravaLog( lScreen, cNumOrc , 'Atualizou SL1')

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
		FTVDGeraSL( "SL2", aSL2 )	  
		
		FTVDGravaLog( lScreen, cNumOrc , 'Atualizou SL2')
		
		DbSelectArea("SL2")
		DbSkip()
	End
EndIf		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a separacao de itens de "Produto" e itens de "Servico", caso o parametro MV_LJPRDSV esteja ativo    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL2")
SL2->( DbSetOrder(1) )
SL2->( DbSeek(xFilial("SL2") + SL1->L1_NUM) )
While SL2->( !EOF() ) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM
	If lMVLJPRDSV .And. SL2->L2_VALISS > 0 //Item de "servico"
		aAdd( aItensServ, { SL2->L2_ITEM, SL2->(Recno()) } )
	else  //Item de "produto"
		aAdd( aItensProd, { SL2->L2_ITEM, SL2->(Recno()) } )
	EndIf
	SL2->( DbSkip() )
End
//Coloca os itens na ordem como serao considerados. Primeiro itens de "produto" e depois itens de "servico"
If Len(aItensProd) > 0
	aAdd( aItensSL2, aItensProd )
EndIf
If Len(aItensServ) > 0
	lTemItServ := .T. //Indica que tem itens de "servico" na venda
	aAdd( aItensSL2, aItensServ )
EndIf
If lMVLJPRDSV .And. Len(aItensServ) > 0 .And. Len(aItensProd) > 0
	lBreakNFPS := .T.
	nNumItens := Len(aItensSL2[1])
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh para fazer o controle do numero da nota pelo SD9 (qdo ³
//³ cMV_TPNRNFS for igual a "3" e nao for impressao de cupom)            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMV_TPNRNFS == "3" .AND. !lImpCupFis
	If Empty(aNotas)
		aAdd( aNotas, { cSerie,  MA461NumNf( .T., cSerie ) } )
	EndIf
	cSerie 		:= aNotas[nNotaAtu][1]
	cNumNota 	:= aNotas[nNotaAtu][2]	
    FTVDGravaLog( lScreen, cNumOrc, '11) cSerie = '   + cSerie + Chr(13) + Chr(10) + ;
			            '	12) cNumNota = ' + cNumNota )
EndIf

cFirst := cNumNota

If Select("MAH") > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criar o contrato e suas referencias no caso de uma venda forcada                              ³
	//³ Para identificarmos se uma venda foi forcada, o campo L1_FORCADA deverá estar com conteudo = 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SM0")
	DbSetOrder(1) 
	cRecno:= Recno()
	DbSeek(cEmpAnt+cFilAnt)
	
	If SL1->(FieldPos("L1_FORCADA")) > 0 .AND. SL1->L1_FORCADA == Str(FORCADA,1)
	
		If SL1->(FieldPos("L1_CGCCART")) > 0 
		
			If !Empty(SL1->L1_CGCCART)
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pesquisa pelo numero do CGC/CPF                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SA1")
				nRecnoSa1 := Recno()
				DbSetOrder(3) 	// Filial + CGC
				If DbSeek(xFilial("SA1")+SL1->L1_CGCCART)
					lCliente := .T.
				EndIf

                If !lCliente
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Pesquisa pelo numero do cartao                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("MA6")
					DbSetOrder(1)	// Filial + Num
					If DbSeek(xFilial("MA6")+SL1->L1_CGCCART)
						DbSelectArea("SA1")
						DbSetOrder(1) 	// Filial + Cod + Loja
						If DbSeek(xFilial("SA1")+MA6->MA6_CODCLI+MA6->MA6_LOJA)
							lCliente := .T.
						EndIf
					EndIf
				EndIf      

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Foi realizada uma Venda Off Line onde nao foi possivel identificar o cliente na    ³
				//³Venda porque alem do Web Service estar fora do ar, o Caixa do Front Loja nao tinha ³				
				//³o cadastro do cliente localmente. Desta forma, o cliente agora eh localizado atra- ³				
				//³vez do CPF/CGC ou atraves do numero do cartao, o que tiver sido informado.         ³				
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lCliente            
					RecLock("SL1",.F.)
					SL1->L1_CLIENTE 	:= SA1->A1_COD
					SL1->L1_LOJA		:= SA1->A1_LOJA
					MsUnlock()
				Else
					DbSelectArea("SA1")
					DbGoTo(nRecnoSa1)
				EndIf
			EndIf
		Else
			ConOut("Falta criar o campo L1_CGCCART (Caracter, Tamanho de 16). Informe ao administrador do sistema.")				
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar através do SL4 o valor da venda que foi financiada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea( "SL4" )
		DbSetOrder( 1 )
		DbSeek( xFilial( "SL4" ) + SL1->L1_NUM )
		
		SAE->( DbSetOrder( 1 ) )
	
		While !SL4->(Eof()) .AND. xFilial("SL4") == SL4->L4_FILIAL .AND. SL1->L1_NUM == SL4->L4_NUM	.AND. Empty(SL4->L4_ORIGEM)
			If SAE->(DbSeek(xFilial("SAE")+Left(SL4->L4_ADMINIS,nTamAE_COD))) .AND. AllTrim(SL4->L4_FORMA) $ cMV_FORMCRD
				If SAE->AE_PLABEL == "1" 
					nTotFin += SL4->L4_VALOR       
				EndIf
			EndIf
			SL4->(DbSkip())
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera novo contrato com status OK quando venda forcada      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNumContra   := CrdGeraContr(nTotFin   ,SL1->L1_PDV   ,SL1->L1_OPERADO)
	EndIf                     
	DbSelectArea("SM0")
	DbGoTo(cRecno)
	
	DbSelectArea("SL1")	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trava o orcamento para que ninguem o use enquanto esta sendo fechado e tambem para gravar informacoes adicionais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SL1",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazenar no SL1 a referencia do contrato criado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SL1->(FieldPos("L1_FORCADA")) > 0 .AND. SL1->L1_FORCADA == Str(FORCADA,1) .AND. SL1->(FieldPos("L1_CONTRA")) > 0
	SL1->L1_CONTRA	:= cNumContra
EndIf

If ! lScreen
	ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0006+SL1->L1_NUM)	// "Filial " ### "." "Iniciando gravacao do orcamento: "
EndIf

If lFaturar
	
	If ! lImpCupfis

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava numero de nota e serie (obtido/escolhido) no SL1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SL1->L1_SERIE := cSerie
		SL1->L1_DOC   := cNumNota
	EndIf
	
	If Empty(SL1->L1_EMISNF)
		If cHoraRMT == "3" .AND. cPaisLoc == "BRA"
			aArea2	:= GetArea()
			dbSelectArea("SM0")
			aAreaSM0	:= GetArea()
			dbSetOrder(1)
			If dbSeek(cEmpAnt+cFilAnt)
				aTimeUf := FwTimeUF(SM0->M0_ESTENT,,lHVerao)
			EndIf
			RestArea(aAreaSM0)
			RestArea(aArea2)
		
			SL1->L1_EMISNF := STOD(aTimeUf[1])
		Else
			SL1->L1_EMISNF := dDataBase
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³Identifica se sera gerado nota fiscal e se o numero de itens³
	//³na nota eh maior que o maximo configurado                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nCheck == 2 .AND. nNumItens > nMaxItens) .OR. !lScreen .Or. lBreakNFPS
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reinicia a Funcao Fiscal³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MaFisFound("NF")
			MaFisEnd()
		EndIf	

		If !lImpCupfis
			lEmisNF := .T.
		EndIf

		MaFisIni(	SL1->L1_CLIENTE	,SL1->L1_LOJA	,	"C"	,	"S"	,;
   					SA1->A1_TIPO	,	NIL			,	NIL	,	.F.	,;
   					"SB1"			,	NIL			,	NIL	,	NIL	,;
   					NIL				,	NIL			,	NIL	,	NIL	,;
   					NIL				,	NIL			,	lEmisNF	)
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica CAT/83										       	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lCAT83 := SD2->(FieldPos("D2_CODLAN")) > 0 .And. SL2->(FieldPos("L2_CODLAN")) > 0 .And. SuperGetMV("MV_CAT8309",,.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia gravacao do SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nIndnX:=1 to Len(aItensSL2) //Percorre itens do SL2 por tipos de itens separados (Itens de "Produto" e Itens de "Servico")
		
		//Verifica se quebra a SF2 gerando os demais itens de "servico" na proxima nota
		lQuebraNF := lMVLJPRDSV .And. Len(aItensSL2) > 1 .And. nIndnX > 1
		lIsNFServ := Len(aItensProd) == 0 .And. Len(aItensServ) > 0 //Verifica se eh NF de servico apenas (apenas com itens de "servicos")
				
		nNumItens := Len(aItensSL2[nIndnX])
		
		If lQuebraNF

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena o numero da nota atual a ser fechada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumNFFech	:= cNumNota
			lIsNFServ   := .T.  //Indica que eh NF de "servico"
			
			FTVDGravaLog( lScreen, cNumOrc, '13.1) Antes da FTVDGrvSF2' + Chr(13) + Chr(10) + ;
                                          '	14.1) nItens = '         + AllTrim(STR(nItens))+ Chr(13) + Chr(10) + ;
                                          '	15.1) nMaxItens = '      + AllTrim(STR(nMaxItens)) )			                                                

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Preenche a nota atual e limpa os acumuladores para iniciar outra NF (SF2).   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDGrvSF2(  .F.		,lImpCupFis		,@cNumNota	,cFirst		,;
			             aImpsSF2 	,nTotLiq		,nTotImp	,cSerie		,;
			         	 nTotDesc 	,@nBaseDup		,Nil		,Nil		,;
			         	 Nil		,Nil			,lScreen    ,aTotais	,;
			         	 Nil		,.F. 			,lIsNFServ	,@cSerieNF 	,;
			         	 ,.F.,cFilSx5Aux  )

			FTVDGravaLog( lScreen, cNumOrc, '16.1) Depois da FTVDGrvSF2')
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava numero de nota e serie de servico (RPS)    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lIsNFServ .And. lTemItServ
				SL1->L1_DOCRPS := cNumNota
				SL1->L1_SERRPS := cSerieNF
				
				//Grava o campo F2_NUMORC,  com o numero do orcamento (L1_NUM). Este campo eh gravado somente se na venda existir itens de "serviço".
				RecLock( "SF2", .F. )
				SF2->F2_NUMORC := SL1->L1_NUM
				SF2->( MsUnlock() )
			EndIf
            
			If nValIss == 0 .AND. nF2ValISS > 0
				SL1->L1_VALISS	:= nF2ValISS

				//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava o valor do ISS no SL1, atualiza o SF2 com o valor do ISS³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock( "SF2", .F. )
					SF2->F2_BASEISS	:= nF2BaseISS
					SF2->F2_VALISS	:= nF2ValISS
				SF2->( MsUnlock() )
				nF2ValISS	:= 0
				nF2BaseISS	:= 0
			EndIf
			
			If cPaisLoc == "BRA"
				nValIcm  += SF2->F2_VALICM	
				nValIpi  += SF2->F2_VALIPI
				nValIss  += SF2->F2_VALISS
				nBrIcms  += SF2->F2_BRICMS
				nIcmsRet += SF2->F2_ICMSRET
				nValPIS  += SF2->F2_VALPIS
				nValCSLL += SF2->F2_VALCSLL
				nValCOFI += SF2->F2_VALCOFI			
				nValINSS += SF2->F2_VALINSS
				nValIRRF += SF2->F2_VALIRRF 
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o cabecalho da nova NF gerada  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDInclSF2( cNumNota, lImpCupFis, cSerie, cFirst ,;
					     cEspecie, cSerieNF  , lIsNFServ ) 
			 
			//Reinicia variaveis
			nItens   := 0
			cItemNF  := "00"
			aImpsSF2 := {}
			aLivro   := {}
			nTotLiq  := 0
			nTotImp  := 0                  
			nTotDesc := 0 
			nBasePS2 := 0      	
			nValPS2  := 0
			nBaseCF2 := 0	
			nValCF2  := 0
			aTotais  := {0,0,0}
		EndIf
		
		
		For nIndnY:=1 to Len(aItensSL2[nIndnX]) //Percorre item a item do SL2
			SL2->( dbGoTo(aItensSL2[nIndnX][nIndnY][2]) ) //Posiciona no SL2
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Procura TES do item (para calculo de impostos)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4") + SL2->L2_TES))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no B1 Correspondente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(DbSetOrder(1))
			SB1->(DbSeek( xFilial("SB1") + SL2->L2_PRODUTO ))
			
			SB0->(DbSetOrder(1))
			SB0->(DbSeek( xFilial("SB0") + SL2->L2_PRODUTO ))
			nItens ++
			cItemNF	:= SomaIt(cItemNF)		
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama a inclusao do cabec. da NF (SF2)    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDInclSF2( cNumNota, lImpCupFis, cSerie, cFirst ,;
					     cEspecie, cSerieNF  , lIsNFServ )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estourou o maximo de itens por nota!³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nItens > nMaxItens
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Armazena o numero da nota atual a ser fechada³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNumNFFech	:= cNumNota
				lIsNextNF 	:= nItens > nMaxItens
	
				FTVDGravaLog( lScreen, cNumOrc, '13) Antes da FTVDGrvSF2' + Chr(13) + Chr(10) + ;
	                                          '	14) nItens = '         + AllTrim(STR(nItens))+ Chr(13) + Chr(10) + ;
	                                          '	15) nMaxItens = '      + AllTrim(STR(nMaxItens)) )			                                                
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Preenche a nota atual e limpa os acumuladores para gerar a continuacao da nota.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FTVDGrvSF2(  .F.		,lImpCupFis		,@cNumNota	,cFirst	    ,;
			                 aImpsSF2 	,nTotLiq		,nTotImp	,cSerie		,;
			         	     nTotDesc 	,@nBaseDup		,Nil		,Nil		,;
			         	     Nil		,Nil			,lScreen    ,aTotais	,;
			         	     lRetIncSx5 ,lIsNextNF 		,lIsNFServ	,@cSerieNF  ,;
			         	     lIsNFServ,cFilSx5Aux  )
					
				FTVDGravaLog( lScreen, cNumOrc, '16) Depois da FTVDGrvSF2')
	            
				If lMVLJPRDSV .And. lTemItServ
					//Grava o campo F2_NUMORC,  com o numero do orcamento (L1_NUM). Este campo eh gravado somente se na venda existir itens de "serviço".
					SF2->F2_NUMORC := SL1->L1_NUM
				EndIf
	            
				If nValIss == 0 .AND. nF2ValISS > 0
					SL1->L1_VALISS	:= nF2ValISS
	
					//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava o valor do ISS no SL1, atualiza o SF2 com o valor do ISS³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock( "SF2", .F. )
					SF2->F2_BASEISS	:= nF2BaseISS
					SF2->F2_VALISS	:= nF2ValISS
					SF2->( MsUnlock() )
					nF2ValISS	:= 0
					nF2BaseISS	:= 0
				EndIf
	
				If cPaisLoc == "BRA"
					nValIcm  += SF2->F2_VALICM	
					nValIpi  += SF2->F2_VALIPI
					nValIss  += SF2->F2_VALISS
					nBrIcms  += SF2->F2_BRICMS
					nIcmsRet += SF2->F2_ICMSRET
					nValPIS  += SF2->F2_VALPIS
					nValCSLL += SF2->F2_VALCSLL
					nValCOFI += SF2->F2_VALCOFI			
					nValINSS += SF2->F2_VALINSS
					nValIRRF += SF2->F2_VALIRRF
				EndIf
				
				If !lImpCupFis
					
					If !(lMVLJPRDSV .And. lIsNFServ) //Se nao eh NF de "Servico"
						nNotaAtu++
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se eh para fazer o controle do numero da nota pelo SD9 (qdo ³
						//³ cMV_TPNRNFS for igual a "3". Como ja' pegou o numero da nota no      ³
						//³ inicio da rotina, pega agora somente quando for outra NF (no caso da ³
						//³ quantidade de itens ser maior que a quantidade por nota.             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cMV_TPNRNFS == "3" .And. Len(aNotas) < nNotaAtu
							aAdd( aNotas, { cSerie,  MA461NumNf( .T., cSerie ) } )
						EndIf
						cSerie	 := aNotas[nNotaAtu][1]
						cNumNota := aNotas[nNotaAtu][2]
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Inicia variav. fiscais da prox. NF ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso gere uma nova Nota, reinicia o Array de Totais³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aTotais := {	0,;		//F2_VALMERC
									0,;		//F2_DESCONT
									0 }		//F2_VALACRS

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza o F2_NEXTDOC para localizacoes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cPaisLoc <> "BRA"
						RecLock("SF2",.F.)
						SF2->F2_NEXTDOC	:= cNumNota
						SF2->(MsUnlock())				
					EndIf                    

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Reinicia a Funcao Fiscal³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If MaFisFound("NF")
						MaFisEnd()
					EndIf                    
					
					MaFisIni( SL1->L1_CLIENTE , SL1->L1_LOJA , "C"  , "S" , ;
							  SA1->A1_TIPO    , NIL          , NIL , .F. , ;
						   	  "SB1"           )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava o cabecalho da nova NF gerada  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FTVDInclSF2(  cNumNota, lImpCupFis, cSerie , cFirst ,;
					              cEspecie, cSerieNF  , lIsNFServ )
				EndIf
	                    
				If cPaisLoc <> "BRA"                      
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica a qtde de casas decimais da moeda do orcamento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDecimais := MsDecimais(SL1->L1_MOEDA)
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Realiza a gravacao do Livro Fiscal³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				    If Len(aLivro) > 0
	
				    	aAreaSF2 := SF2->(GetArea())
				    	
				    	SF2->(DbSetOrder( 1 ))
						SF2->(DbSeek( xFilial( "SF2" )+ cNumNFFech + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA ))
					
						GravaLivro( @aLivro , SL1->L1_SERIE , cNumNFFech )
						
						RestArea(aAreaSF2)
	
					EndIf
					
				EndIf
				
				If lFirst
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava no orcamento informacao de que foram geradas varias notas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					SL1->L1_MULTNOT := "S"
				EndIf
				
				nItens   := 1
				cItemNF  := "01"
				lFirst   := .F.
				aImpsSF2 := {}
				aLivro   := {}
				nTotLiq  := 0
				nTotImp  := 0                  
				nTotDesc := 0 
				nBasePS2 := 0      	
				nValPS2  := 0
				nBaseCF2 := 0	
				nValCF2  := 0
	
			EndIf		
										
			If lMVLJPRDSV
				RecLock("SL2",.F.)						
				SL2->L2_DOC   	:= cNumNota
				SL2->L2_SERIE 	:= cSerieNF
				SL2->L2_ITEMNF 	:= cItemNF //Item da NF (o mesmo que sera gravado no D2_ITEM)
				SL2->(MsUnlock())
			ElseIf !lImpCupFis
		   		RecLock("SL2",.F.)
				SL2->L2_DOC   := IIf(!(lMVLJPRDSV .And. lIsNFServ),cNumNota,SL1->L1_DOC)
				SL2->L2_SERIE := IIf(!(lMVLJPRDSV .And. lIsNFServ),cSerieNF,SL1->L1_SERIE)
		   		SL2->(MsUnlock())
			EndIf 
			
			cProxNum 	 := ProxNum()
	   		
	   		FTVDGravaLog( lScreen, cNumOrc, 'Antes do bloco  FTVDGRVAD2')			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada antes da gravacao do SD2                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFTVDGRVAD2
				ExecBlock( "FTVDGRVAD2", .F., .F. )
			EndIf   
			FTVDGravaLog( lScreen, cNumOrc, 'Depois do bloco  FTVDGRVAD2')			
		
			If cPaisLoc == "BRA"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valor da Mercadoria sem Desconto e sem Acrescimo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nValMerc := (SL2->L2_PRCTAB * SL2->L2_QUANT)

	            If lScreen .AND. !Empty(aVlrAcres)          
					nZ := FR271BPegaIT(SL2->L2_ITEM,.T.)
					nVlrAcrs := aVlrAcres[nZ]
				ElseIf lCalcFin
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Valor do acrescimo calculado proporcional ao item ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Len(aAcrFin) >= nItens
						nVlrAcrs := ((aAcrFin[nItens] + SL2->L2_VALFRE + SL2->L2_SEGURO + SL2->L2_DESPESA) - SL2->L2_VALDESC - SL2->L2_DESCPRO)
					Else
						nVlrAcrs := 0
					EndIf					
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Valor do Acrescimo proporcional ao item, calculado a partir do percentual definido no campo L1_JUROS³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrAcrs := ((nValMerc + (SL2->L2_VALFRE + SL2->L2_SEGURO + SL2->L2_DESPESA) - SL2->L2_VALDESC - SL2->L2_DESCPRO) * (SL1->L1_JUROS) /100)
				EndIf 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valor do Desconto sobre o Item, descontado o Acrescimo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nVlrDesc := SL2->L2_DESCPRO + SL2->L2_VALDESC
				
				aTotais[__VALMERC] += nValMerc
				aTotais[__DESCONT] += nVlrDesc
				aTotais[__VALACRS] += nVlrAcrs
	        EndIf
	        
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Identifica se sera gerado nota fiscal e se o numero de itens³
			//³na nota eh maior que o maximo configurado                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nCheck == 2 .AND. nNumItens > nMaxItens) .OR. !lScreen .Or. lBreakNFPS
		   	    
			 	MaFisAdd(	SL2->L2_PRODUTO,;						// Produto
							SL2->L2_TES,;							// Tes
							SL2->L2_QUANT,;							// Quantidade
							SL2->L2_VRUNIT,;						// Preco unitario
							0,;										// Valor do desconto
							"",;                                    // Numero da NF original
							"",;									// Serie da NF original
							Nil,;									// Recno da NF original
							FTVDxPropItem(nTotItens, nFrete),;		// Valor do frete do item
							FTVDxPropItem(nTotItens, nDespesa),;	// Valor da despesa do item
							FTVDxPropItem(nTotItens, nSeguro),;		// Valor do seguro do item
							0,;										// Valor do frete autonomo
							SL2->L2_VLRITEM,;						// Valor da mercadoria
							0 	)									// Valor da embalagem 
	        EndIf				
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravacao do SD2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock( "SD2",.T.)
			REPLACE SD2->D2_FILIAL		WITH xFilial("SD2")
			REPLACE SD2->D2_COD	        WITH SL2->L2_PRODUTO          
			REPLACE SD2->D2_UM			WITH SL2->L2_UM   
			
			If SL2->(FieldPos( "L2_SEGUM" )) > 0 
				REPLACE SD2->D2_SEGUM		WITH SL2->L2_SEGUM
			EndIf
				
			REPLACE SD2->D2_QUANT		WITH SL2->L2_QUANT
			REPLACE SD2->D2_PRCVEN		WITH SL2->L2_VRUNIT
			REPLACE SD2->D2_TOTAL		WITH SL2->L2_VLRITEM
			REPLACE SD2->D2_TES			WITH SL2->L2_TES
			REPLACE SD2->D2_CF			WITH SL2->L2_CF
			REPLACE SD2->D2_CLIENTE		WITH SL1->L1_CLIENTE
			REPLACE SD2->D2_LOJA  		WITH SL1->L1_LOJA
			REPLACE SD2->D2_DOC			WITH cNumNota 
			REPLACE SD2->D2_PDV			WITH SL1->L1_PDV
			REPLACE SD2->D2_ORIGLAN		WITH "VD"
			REPLACE SD2->D2_EMISSAO		WITH SL1->L1_EMISNF
			REPLACE SD2->D2_GRUPO		WITH SB1->B1_GRUPO
			REPLACE SD2->D2_PESO		WITH SB1->B1_PESO 		
			REPLACE SD2->D2_SERIE		WITH cSerieNF
			REPLACE SD2->D2_PRUNIT		WITH SL2->L2_PRCTAB 
		    If HasTemplate("OTC")	
				REPLACE SD2->D2_CODGENE		WITH SL2->L2_CODGENE
				REPLACE SD2->D2_RECEITA		WITH SL2->L2_RECEITA
			EndIf	
			If cPaisLoc == "BRA"
				If cLQFrete == "1"
					nVAlFSD := (SL2->L2_VALFRE + SL2->L2_SEGURO + SL2->L2_DESPESA)
				EndIf
				If SuperGetMv("MV_ARREFAT") == "S"                        
					REPLACE SD2->D2_VALACRS	WITH Round(nVlrAcrs + nVAlFSD, nDecimais) 
				Else
					REPLACE SD2->D2_VALACRS	WITH NoRound(nVlrAcrs + nVAlFSD, nDecimais) 
				EndIf
		  	Else
		  		If SuperGetMv("MV_ARREFAT") == "S"				
					REPLACE SD2->D2_VALACRS	WITH Round(((SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)) * SL1->L1_JUROS)/100,nDecimais)
				Else
					REPLACE SD2->D2_VALACRS	WITH NoRound(((SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)) * SL1->L1_JUROS)/100,nDecimais)
				EndIf	
	    	EndIf

	   		If MaFisRet(,"NF_SUFRAMA")
	     		REPLACE SD2->D2_DESCZFR	WITH MaFisRet(nItens,"IT_DESCZF")	
	       	EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desconta o Valor do ICMS DESONERADO do valor do Item D2_PRCVEN         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_AGREG$"R"
				SD2->D2_TOTAL  -= MaFisRet(nItens,"IT_DEDICM")
				SD2->D2_PRCVEN := A410Arred(SD2->D2_TOTAL/IIf(SD2->D2_QUANT==0,1,SD2->D2_QUANT),"D2_PRCVEN")
				nDedICM += MaFisRet(nItens,'IT_DEDICM')
			EndIf
		        
			REPLACE SD2->D2_LOCAL	WITH SL2->L2_LOCAL
			REPLACE SD2->D2_TIPO	WITH "N"
			REPLACE SD2->D2_ITEM	WITH cItemNF
			REPLACE SD2->D2_ITEMPV	WITH SL2->L2_ITEM
			REPLACE SD2->D2_TP		WITH SB1->B1_TIPO
			REPLACE SD2->D2_NUMSEQ	WITH cProxNum
			REPLACE SD2->D2_EST		WITH SA1->A1_EST
			REPLACE SD2->D2_DESCON	WITH SL2->L2_VALDESC
			REPLACE SD2->D2_DESC	WITH SL2->L2_DESC
			REPLACE SD2->D2_QTSEGUM WITH ConvUm(SL2->L2_PRODUTO,SL2->L2_QUANT,0,2)

			REPLACE SD2->D2_CLASFIS	WITH ( SubStr(SB1->B1_ORIGEM, 1, 1) + SF4->F4_SITTRIB )		
			
			If cPaisLoc == "BRA"
				SFC->( DbSetOrder( 1 ) )
				If SFC->( DbSeek( xFilial( "SFC" ) + SD2->D2_TES ) )
					For nW:= 1 to 9
						cBasImp:= "D2_BASIMP"+Str(nW,1)
						cAlqImp:= "D2_ALQIMP"+Str(nW,1)
						cValImp:= "D2_VALIMP"+Str(nW,1)
						If nW <= 6
							REPLACE &cBasImp	WITH MaFisRet(nItens,"IT_BASEIV"+Str(nW,1))
							REPLACE &cAlqImp	WITH MaFisRet(nItens,"IT_ALIQIV"+Str(nW,1))
							REPLACE &cValImp	WITH MaFisRet(nItens,"IT_VALIV"+Str(nW,1))
						Else
						    If FieldPos(cBasImp)>0 .AND. FieldPos(cAlqImp)>0 .AND. FieldPos(cValImp)>0
						    	REPLACE &cBasImp	WITH MaFisRet(nItens,"IT_BASEIV"+Str(nW,1))
								REPLACE &cAlqImp	WITH MaFisRet(nItens,"IT_ALIQIV"+Str(nW,1))
								REPLACE &cValImp	WITH MaFisRet(nItens,"IT_VALIV"+Str(nW,1))
							EndIf	
						EndIf	
					Next nW
				EndIf	
							
				REPLACE SD2->D2_IPI		WITH MaFisRet(nItens,"IT_ALIQIPI")
				REPLACE SD2->D2_VALIPI	WITH MaFisRet(nItens,"IT_VALIPI")      
				REPLACE SD2->D2_BASEIPI	WITH MaFisRet(nItens,"IT_BASEIPI")
				REPLACE SD2->D2_VALFRE 	With MaFisRet(nItens,"IT_FRETE") 
				REPLACE SD2->D2_SEGURO 	With MaFisRet(nItens,"IT_SEGURO")
				REPLACE SD2->D2_DESPESA	With MaFisRet(nItens,"IT_DESPESA")
				If MaFisRet(nItens,"IT_BASEISS") > 0
					REPLACE SD2->D2_CODISS	WITH SB1->B1_CODISS
					REPLACE SD2->D2_ALIQISS	WITH MaFisRet(nItens,"IT_ALIQISS")
					REPLACE SD2->D2_BASEISS	WITH MaFisRet(nItens,"IT_BASEISS")
					REPLACE SD2->D2_VALISS	WITH MaFisRet(nItens,"IT_VALISS")
			Else
				If SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100 .AND. !Empty(SB0->B0_ALIQRED) .AND. lImpCupFis
					REPLACE SD2->D2_PICM	WITH SB0->B0_ALIQRED
				Else
					REPLACE SD2->D2_PICM	WITH MaFisRet(nItens,"IT_ALIQICM")
				EndIf
				REPLACE SD2->D2_BASEICM	WITH MaFisRet(nItens,"IT_BASEICM")
				REPLACE SD2->D2_VALICM	WITH MaFisRet(nItens,"IT_VALICM")
			EndIf
			REPLACE SD2->D2_BRICMS	WITH MaFisRet(nItens,"IT_BASESOL")
			REPLACE SD2->D2_ICMSRET	WITH MaFisRet(nItens,"IT_VALSOL")
			If SD2->(FieldPos("D2_DESCICM")) > 0
			   REPLACE SD2->D2_DESCICM	WITH MaFisRet(nItens,"IT_DEDICM")
			EndIf
			
			//Grava os campos de Base, Aliquota e Valor de (PIS, COFINS, CSLL, IRRF, INSS
			// PIS
			REPLACE D2_BASEPIS	WITH MaFisRet(nItens,"IT_BASEPIS")
			REPLACE D2_ALQPIS 	WITH MaFisRet(nItens,"IT_ALIQPIS")
			REPLACE D2_VALPIS 	WITH MaFisRet(nItens,"IT_VALPIS")
			// COFINS
			REPLACE D2_BASECOF	WITH MaFisRet(nItens,"IT_BASECOF")
			REPLACE D2_ALQCOF 	WITH MaFisRet(nItens,"IT_ALIQCOF")
			REPLACE D2_VALCOF 	WITH MaFisRet(nItens,"IT_VALCOF")
			// CSLL
			REPLACE D2_BASECSL	WITH MaFisRet(nItens,"IT_BASECSL")
			REPLACE D2_ALQCSL 	WITH MaFisRet(nItens,"IT_ALIQCSL")
			REPLACE D2_VALCSL 	WITH MaFisRet(nItens,"IT_VALCSL")
			// IRRF
			REPLACE D2_BASEIRR	WITH MaFisRet(nItens,"IT_BASEIRR")
			REPLACE D2_ALQIRRF	WITH MaFisRet(nItens,"IT_ALIQIRR")
			REPLACE D2_VALIRRF	WITH MaFisRet(nItens,"IT_VALIRR")
			// INSS
			REPLACE D2_BASEINS	WITH MaFisRet(nItens,"IT_BASEINS")
			REPLACE D2_ALIQINS	WITH MaFisRet(nItens,"IT_ALIQINS")
			REPLACE D2_VALINS 	WITH MaFisRet(nItens,"IT_VALINS")
			
			nBasePIS  += MaFisRet(nItens,"IT_BASEPIS")	//Base de calculo do PIS
			nBaseCOFI += MaFisRet(nItens,"IT_BASECOF")	//Base de calculo do COFINS
			nBaseCSLL += MaFisRet(nItens,"IT_BASECSL")	//Base de calculo do CSLL
			nBaseINSS += MaFisRet(nItens,"IT_BASEINS")	//Base de calculo do INSS
			nBaseIRRF += MaFisRet(nItens,"IT_BASEIRR")	//Base de calculo do IRRF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Procura o TES do item da NF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF4->( DbSetOrder( 1 ) )
			If SF4->( DbSeek( xFilial( "SF4" ) + SD2->D2_TES ) )
				If SF4->F4_ISS == 'S' .AND. SF4->F4_LFISS == "T"
					If SB1->B1_ALIQISS <> 0
						nAliqISS	:= SB1->B1_ALIQISS
					Else
						nAliqISS	:= cMvAliqIss
					EndIf
					REPLACE SD2->D2_ALIQISS	WITH nAliqISS

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se abater ISS mas nao descontar do titulo, e nao houver ISS somado ainda³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lMvTpAbISS .AND. !lMvDescISS .AND. SD2->D2_BASEISS == 0 .AND. nAliqISS > 0
						REPLACE SD2->D2_BASEISS	WITH SD2->D2_TOTAL
						REPLACE SD2->D2_VALISS	WITH NoRound( ( SD2->D2_TOTAL * nAliqISS ) / 100, nDecimais )
						nF2BaseISS		:= nF2BaseISS	+ SD2->D2_BASEISS
						nF2ValISS		:= nF2ValISS	+ SD2->D2_VALISS
					EndIf
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava TODOS os valores como Base, Aliquota e Valor de apuracao do PIS/COFINS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SL2->(FieldPos( "L2_VALPS2"  ))>0 .AND. SL2->(FieldPos( "L2_VALCF2"  ))>0 .AND.;
			   SL2->(FieldPos( "L2_BASEPS2" ))>0 .AND. SL2->(FieldPos( "L2_BASEPS2" ))>0 .AND.;
			   SL2->(FieldPos( "L2_ALIQPS2" ))>0 .AND. SL2->(FieldPos( "L2_ALIQCF2" ))>0

				If !Empty( nScanPis := aScan(aRelImp,{|x| x[1]=="SD2" .AND. x[3]=="IT_BASEPS2"} ) ) .AND. SL2->(FieldPos("L2_BASEPS2")) > 0
					REPLACE SD2->&(aRelImp[nScanPis,2]) WITH SL2->L2_BASEPS2     
					nBasePS2 += SL2->L2_BASEPS2
				EndIf

				If !Empty( nScanPis := aScan(aRelImp,{|x| x[1]=="SD2" .AND. x[3]=="IT_VALPS2"} ) ) .AND. SL2->(FieldPos("L2_VALPS2")) > 0
					REPLACE SD2->&(aRelImp[nScanPis,2]) WITH SL2->L2_VALPS2
					nValPS2 += SL2->L2_VALPS2
				EndIf

				If !Empty( nScanPis := aScan(aRelImp,{|x| x[1]=="SD2" .AND. x[3]=="IT_ALIQPS2"} ) ) .AND. SL2->(FieldPos("L2_ALIQPS2")) > 0
					REPLACE SD2->&(aRelImp[nScanPis,2]) WITH SL2->L2_ALIQPS2
				EndIf

				If !Empty( nScanPis := aScan(aRelImp,{|x| x[1]=="SD2" .AND. x[3]=="IT_BASECF2"} ) ) .AND. SL2->(FieldPos("L2_BASECF2")) > 0
					REPLACE SD2->&(aRelImp[nScanPis,2]) WITH SL2->L2_BASECF2    
					nBaseCF2 += SL2->L2_BASECF2
				EndIf

				If !Empty( nScanPis := aScan(aRelImp,{|x| x[1]=="SD2" .AND. x[3]=="IT_VALCF2"} ) ) .AND. SL2->(FieldPos("L2_VALCF2")) > 0
					REPLACE SD2->&(aRelImp[nScanPis,2]) WITH SL2->L2_VALCF2          
					nValCF2  += SL2->L2_VALCF2
				EndIf
			
				If !Empty( nScanPis := aScan(aRelImp,{|x| x[1]=="SD2" .AND. x[3]=="IT_ALIQCF2"} ) ) .AND. SL2->(FieldPos("L2_ALIQCF2")) > 0
					REPLACE SD2->&(aRelImp[nScanPis,2]) WITH SL2->L2_ALIQCF2
				EndIf

			EndIf

		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a gravação dos impostos - Localizações³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotLiq += SD2->D2_TOTAL //Acumula o total liquido...
			aImps := TesImpInf(SL2->L2_TES)
			For i := 1 To Len(aImps)
				If Subs(aImps[i,7],3,7) == "_BASIMP"
					cCampo := Subs(aImps[i,7],1,10)
					If FieldPos( cCampo ) > 0
						SD2->(FieldPut(FieldPos(cCampo),&("SL2->L2"+Subs(aImps[i,7],3,8))))
					EndIf
					nPos := Ascan( aImpsSF2,{|x| x[1] == Subs(aImps[i,8],1,10)})
					If nPos == 0
						Aadd(aImpsSF2,{Subs(aImps[i,8],1,10),&("SL2->L2"+Subs(aImps[i,8],3,8))})
					Else
						aImpsSF2[nPos][02] += &("SL2->L2"+Subs(aImps[i,8],3,8))
					EndIf
				EndIf
				If Subs(aImps[i,2],3,7) == "_VALIMP"
					cCampo := Subs(aImps[i,2],1,10)
					If FieldPos( cCampo ) > 0
						SD2->(FieldPut(FieldPos(cCampo),&("SL2->L2"+Subs(aImps[i,2],3,8))))
					EndIf
					nPos := Ascan( aImpsSF2,{|x| x[1] == Subs(aImps[i,6],1,10)})
					If nPos == 0
						Aadd(aImpsSF2,{Subs(aImps[i,6],1,10),&("SL2->L2"+Subs(aImps[i,6],3,8))})
					Else
						aImpsSF2[nPos][02] += &("SL2->L2"+Subs(aImps[i,6],3,8))
					EndIf
					cCampo := "D2_ALQIMP"+Str(i,1,0)
					If FieldPos( cCampo ) > 0
						SD2->(FieldPut(FieldPos(cCampo),aImps[i][9]))
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Acumula o total dos Impostos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aImps[i,3] == "1"         
						nTotImp += &("SL2->L2"+Subs(aImps[i,2],3,8))
					EndIf
				EndIf
			Next i        

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Totaliza os descontos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotDesc += (SL2->L2_VALDESC+SL2->L2_DESCPRO)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valoriza o array aImpVarSD2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aImpVarSD2 := Lj010SimSD2(SL2->L2_TES)
			
			cEspecie := If(lImpCupFis, "CF", MVNOTAFIS)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona Array para geracao dos Livros Fiscais          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Qdo for pais Mexico nao podera ser gerado livro fiscal on-line³
			//³para cupom fiscal. A geracao sera feita na rotina de Factura  ³
			//³Global.                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "MEX" .OR. (cPaisLoc == "MEX" .AND. !lImpCupFis)
				aLivro := GetBook(@aGetBook, aImpVarSD2, "V", SL1->L1_TXMOEDA, aLivro, "S")
			EndIf
		
			REPLACE SD2->D2_ESPECIE	WITH cEspecie
			REPLACE SD2->D2_TIPODOC	WITH "01" 							
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava numero da serial - Atualizacao da localizacao - SBF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		REPLACE SD2->D2_NUMSERIE	WITH SL2->L2_NSERIE
		REPLACE SD2->D2_LOTECTL		WITH SL2->L2_LOTECTL
		
		If SL2->( FieldPos( "L2_DTVALID" ) ) > 0
			REPLACE SD2->D2_DTVALID	WITH SL2->L2_DTVALID
		EndIf	
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Somente grava o D2_NUMLOTE quando for³
		//³sublote                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Rastro(SD2->D2_COD,"S")
			REPLACE SD2->D2_NUMLOTE		WITH SL2->L2_NLOTE
		EndIf
		
		REPLACE SD2->D2_LOCALIZ		WITH SL2->L2_LOCALIZ
		
		/*
		O array aSxFci é carregado no inicio da função. Parametros/Campos da FCI:
		aSxFci ->	[4] - SD2->(FieldPos("D2_FCICOD") ) > 0
					[5] - SD2->(FieldPos("D2_VLIMPOR")) > 0
					[6] - SLR->(FieldPos("LR_VLIMPOR")) > 0 .And. SL2->(FieldPos("L2_VLIMPOR")) > 0
					[8] - SLR->(FieldPos("LR_FCICOD") ) > 0 .And. SL2->(FieldPos("L2_FCICOD")) > 0
		*/
		If cPaisLoc == "BRA"
			If aSxFci[5] .And. aSxFci[6]
				REPLACE SD2->D2_VLIMPOR WITH SL2->L2_VLIMPOR
			EndIf	
		EndIf

		If cPaisLoc == "BRA"
			If aSxFci[4] .And. aSxFci[8]
				REPLACE SD2->D2_FCICOD  WITH SL2->L2_FCICOD
			EndIf	
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava a comissao do item³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA3->(DbSetOrder(1))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao tem problema se nao encontrar, pois a comissao pode estar no produto ou no cliente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SA3->(DbSeek(xFilial("SA3") + SL2->L2_VEND))
		
		Do Case
			Case ! Empty(SB1->B1_COMIS)
				REPLACE SD2->D2_COMIS1	WITH SB1->B1_COMIS
			Case ! Empty(SA3->A3_COMIS)
				REPLACE SD2->D2_COMIS1	WITH SA3->A3_COMIS
			OtherWise
				REPLACE SD2->D2_COMIS1	WITH SA1->A1_COMIS
		EndCase
		
		If ! Empty(SL2->L2_VEND) 
			nComis  := SD2->D2_COMIS1
			nPos 	:= Ascan( aVendedor, { |x| x[1] = SL2->L2_VEND } )
			If nPos == 0
				Aadd(aVendedor, {SL2->L2_VEND, nComis, SD2->D2_TOTAL,((SD2->D2_TOTAL*nComis)/100),1 } )
			Else
				aVendedor[nPos][3] += SD2->D2_TOTAL
				aVendedor[nPos][4] += (SD2->D2_TOTAL*nComis)/100          
				aVendedor[nPos][5] += 1
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Proporcionaliza a comissao da venda, de acordo com a³
			//³comissao para cada item                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			For nPos := 1 to Len(aVendedor)				
				If aVendedor[nPos][5] > 1
					aVendedor[nPos][2] := (aVendedor[nPos][4] / aVendedor[nPos][3]) * 100						
				EndIf
			Next nPos										 
		EndIf		        

		If SD2->(FieldPos("D2_VALBRUT")) > 0
     		REPLACE SD2->D2_VALBRUT WITH MaFisRet(nItens,"IT_TOTAL")
  		EndIf
  		
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para Legislação de Carga Tributária - Lei nº 12.741/2012 (Lei da Transparência)        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA" .And. nModulo == 5 .And. lLeiTran .And. FindFunction("AlqLei2741") 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento efetuado para quando há quebra de NF entre Produto e Serviços, ³
			//³pois cada NF irá possuir seu valor de carga tributária (Lei Transparência)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      			
		   	If nItens == 1
		   		nTotCargT := 0
		   	EndIf
		   	If SL1->L1_TIPOCLI == "F"  // Legislação aplicada apenas para cliente consumidor final
			 	// Função Fiscal para retorno da carga trubutária
				xAlqLeiTr := AlqLei2741(SB1->B1_POSIPI,SB1->B1_EX_NCM,SB1->B1_CODISS,SA1->A1_EST,SA1->A1_COD_MUN,SL2->L2_PRODUTO,nItens,SL2->L2_NLOTE,SL2->L2_LOTECTL,cMvFisCTrb, cMvFisAlCT,lMvFisFRas)
				
				If ValType(xAlqLeiTr) == "N"
					aAlqLeiTr := {xAlqLeiTr,0,0,0}
				Else	
					aAlqLeiTr := aClone(xAlqLeiTr)
				EndIf

				SF4->(dbSetOrder(1))
				If SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES)) .And. SF4->F4_DESCOND == "1"	//Desconto Condicional
					nDescCond := SD2->D2_DESCON		
				EndIf

				nTotAlq := ((aAlqLeiTr[1] / 100) * (SD2->D2_VALBRUT + nDescCond))
				
				If lLeiTrIBPT
			   		nAlqFed := (aAlqLeiTr[2] / 100) * (SD2->D2_VALBRUT + nDescCond)
			   		nAlqEst := (aAlqLeiTr[3] / 100) * (SD2->D2_VALBRUT + nDescCond)
			   		nAlqMun := (aAlqLeiTr[4] / 100) * (SD2->D2_VALBRUT + nDescCond)
				EndIf	
				
				SD2->D2_TOTIMP := nTotAlq
		       If lLeiTrIBPT
			       SD2->D2_TOTFED := nAlqFed	
			       SD2->D2_TOTEST := nAlqEst	
			       SD2->D2_TOTMUN := nAlqMun	
			  	EndIf 
				 
				nTotCargT += nTotAlq
				If lLeiTrIBPT 
					nTotFed += nAlqFed
					nTotEst += nAlqEst
					nTotMun += nAlqMun
				EndIf	
			EndIf	
		EndIf			

  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza CAT/83										       	   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCAT83
			REPLACE SD2->D2_CODLAN WITH "L2_COD" // SL2->L2_CODLAN
		EndIf
		SD2->(MsUnlock())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Estoque - SB2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "S"
	       FTVDGravaLog( lScreen, cNumOrc, '24) Antes da B2AtuComD2')
		
			B2AtuComD2(GravaCusD2(PegaCMAtu(SD2->D2_COD , SD2->D2_LOCAL , SD2->D2_TIPO) , SD2->D2_TIPO) 	, ;
			           NIL 							, NIL 						, !Empty(SL2->L2_RESERVA)	, 0				 ,;
			           "SC0"						, NIL 						, .T.						, SL2->L2_RESERVA,;
			           Space(TamSX3("DC_ITEM")[1])	,Space(TamSX3("DC_SEQ")[1]))
			SB2->(MsUnlock())

	       FTVDGravaLog( lScreen, cNumOrc, '25) Depois da B2AtuComD2')
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta as reservas qdo necessario                            ³
		//³ O SC0 esta sendo deletado aqui pq a B2AtuComD2 faz a atualiza³
		//³ cao do SB2->B2_RESERVA mas nao mata o SC0                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SL2->L2_RESERVA)

			aAreaSC0 := GetArea()
			
			DbSelectArea( "SC0" )
			DbSetOrder( 1 ) // filial + numero + produto + local

			If DbSeek( xFilial( "SC0" ) + SL2->L2_RESERVA + SL2->L2_PRODUTO + SL2->L2_LOCAL )
	
			    RecLock( "SC0", .F. )
				DbDelete()
				MsUnlock()        

			EndIf   
			
			RestArea(aAreaSC0)
			
		EndIf

		FTVDGravaLog( lScreen, cNumOrc, '26) Antes da FTVDGrvSB3')
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava arquivo de demandas SB3 ao gerar SD2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDGrvSB3()

	    FTVDGravaLog( lScreen, cNumOrc, '27) Depois da FTVDGrvSB3')
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizacao dos impostos na tabela SL2     ³
		//³ apartir da tabela SD2, a Atualizacao do SF2³
		//³ esta na funcao FTVDGrvSF2                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			RecLock( "SL2" ,.F.)
			SL2->L2_VALIPI	:= SD2->D2_VALIPI
			SL2->L2_BASEICM := SD2->D2_BASEICM
			SL2->L2_VALICM  := SD2->D2_VALICM
			SL2->L2_BRICMS  := SD2->D2_BRICMS
			SL2->L2_ICMSRET := SD2->D2_ICMSRET
			SL2->(MsUnlock())
		EndIf

		// Efetua a gravação da venda do Vale Presente
		If SL2->( FieldPos("L2_VALEPRE") ) > 0 .AND. !Empty( SL2->L2_VALEPRE )
			FTVDGrVVlPre(	SL2->L2_VALEPRE	, SL1->L1_VEND  , SL2->L2_DOC , SL1->L1_ESTACAO,;
						SL2->L2_PDV		, SL1->L1_EMISNF, SL1->L1_HORA, SL1->L1_CLIENTE,;
						SL1->L1_LOJA )
		EndIf
		
		Next nIndnY
	Next nIndnX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao de gravacao do SF2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItens > 0 
	    
		FTVDGravaLog( lScreen, cNumOrc, '17) Antes da FTVDGrvSF2' + Chr(13) + Chr(10) + ;
			                                        '	18) nItens = '         + AllTrim(STR(nItens)) + Chr(13) + Chr(10) + ;
			                                        '	19) cNumNota = '       + cNumNota + Chr(13) + Chr(10) + ;			                                            
			                                        '	20) cSerie = '         + cSerie )			                                        
	
		FTVDGrvSF2(  .T.		,lImpCupFis  ,@cNumNota  ,cFirst   	,;
		             aImpsSF2 	,nTotLiq	 ,nTotImp	 ,cSerie   	,;
			  		 nTotDesc 	,@nBaseDup	 ,Nil		 ,Nil		,;
				  	 nBaseCF2	, nValCF2	, lScreen	, aTotais  	,;
			         Nil		,.F. 	 	,lIsNFServ	 ,@cSerieNF ,;
			         lIsNFServ,cFilSx5Aux  )

		FTVDGravaLog( lScreen, cNumOrc, '21) Depois da FTVDGrvSF2' + Chr(13) + Chr(10) + ;
			                                        '	22) cNumNota = '        + cNumNota + Chr(13) + Chr(10) + ;			                                            
			                                        '	23) cSerie = '          + cSerie )

		If lGerInt
 			oIntVenda:Inserir("SF2", xFilial("SF2") + PADR(cNumNota,9) + PADR(cSerie,3) + SL1->L1_CLIENTE + SL1->L1_LOJA, "1", "3")
        EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava numero de nota e serie de servico (RPS)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lMVLJPRDSV .And. lIsNFServ .And. lTemItServ
			If Empty(SL1->L1_DOCRPS)
				SL1->L1_DOCRPS := cNumNota
				SL1->L1_SERRPS := cSerieNF
			EndIf
			
			//Grava o campo F2_NUMORC,  com o numero do orcamento (L1_NUM). Este campo eh gravado somente se na venda existir itens de "serviço".
			RecLock( "SF2", .F. )
			SF2->F2_NUMORC := SL1->L1_NUM
			SF2->( MsUnlock() )
        EndIf

		If nValIss == 0 .AND. nF2ValISS > 0
			SL1->L1_VALISS	:= nF2ValISS

			//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava o valor do ISS no SL1, atualiza o SF2 com o valor do ISS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRecnoSF2 := SF2->( Recno() )
			SF2->( DbSetOrder( 1 ) )
			If SF2->( DbSeek( xFilial( "SF2" ) + SD2->D2_DOC + SD2->D2_SERIE + SD2->D2_CLIENTE + SD2->D2_LOJA ) )
				RecLock( "SF2", .F. )
				SF2->F2_BASEISS	:= nF2BaseISS
				SF2->F2_VALISS	:= nF2ValISS
				SF2->( MsUnlock() )
			EndIf
			SF2->( DbGoTo ( nRecnoSF2 ) )
			nF2ValISS	:= 0
			nF2BaseISS	:= 0
		EndIf
		
		If cPaisLoc <> "BRA"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica a qtde de casas decimais da moeda do orcamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nDecimais := MsDecimais(SL1->L1_MOEDA)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a gravacao do Livro Fiscal³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If Len(aLivro) > 0
				GravaLivro( @aLivro , SL1->L1_SERIE , cNumNota )
			EndIf
		Else
			nValIcm  += SF2->F2_VALICM	
			nValIpi  += SF2->F2_VALIPI
			nValIss  += SF2->F2_VALISS
			nBrIcms  += SF2->F2_BRICMS
			nIcmsRet += SF2->F2_ICMSRET
			nValPIS  += SF2->F2_VALPIS
			nValCSLL += SF2->F2_VALCSLL
			nValCOFI += SF2->F2_VALCOFI
			nValINSS += SF2->F2_VALINSS
			nValIRRF += SF2->F2_VALIRRF
		EndIf
	EndIf
	
	// Atualizando os campos de impostos do orcamento
	// Nao faz o RecLock no SL1 pois o registro jah vem travado da funcao FTVDGrvTudo
	If cPaisLoc == "BRA"
		SL1->L1_VALICM	:= nValIcm
		SL1->L1_VALIPI  := nValIpi
		SL1->L1_VALISS  := nValIss
		SL1->L1_BRICMS  := nBrIcms
		SL1->L1_ICMSRET := nIcmsRet
	EndIf
	
	FTVDGravaLog( lScreen, cNumOrc, '24) Antes do bloco  "FTVD010SF3"')			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para gerar Livro Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("FTVD010SF3")
		ExecBlock("FTVD010SF3",.F.,.F.)
	EndIf
	FTVDGravaLog( lScreen, cNumOrc, '25) Depois do bloco  "FTVD010SF3"')			
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do F2_NEXTDOC quando o parametro MV_TPNRNFS == "3"    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV("MV_TPNRNFS",,"1") == "3" .AND. Len( aNotas ) > 1 .AND. !lImpCupFis
	nRecnoSF2 := SF2->( Recno() )
	SF2->( DbSetOrder( 1 ) )
    For nX := 1 to Len( aNotas ) - 1
		If DbSeek( xFilial("SF2") + aNotas[nX][2] + aNotas[nX][1] )
			RecLock( "SF2", .F. )
			SF2->F2_NEXTDOC := aNotas[ nX + 1 ][2]
			SF2->( MsUnlock() )
		EndIf
	Next nX 
	SF2->( DbGoTo ( nRecnoSF2 ) )
EndIf
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aqui chama a funcao para gravacao do financeiro (SE1, SE5, SEF)          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aPISCofCSL") == "A"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes da gravação dos títulos atualiza o valor do abatimento do PIS/COFINS/CSLL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDPCCAlt("SL", { , nValPIS, nValCOFI, nValCSLL })
		
	If FTVDPCCRet(1) > 0
		nValPIS := FTVDPCCRet(1)
	EndIf

	If FTVDPCCRet(2) > 0
		nValCOFI := FTVDPCCRet(2)
	EndIf

	If FTVDPCCRet(3) > 0
		nValCSLL := FTVDPCCRet(3)
	EndIf

EndIf
If !lPedFin

	FTVDGravaLog( lScreen, cNumOrc, '27) Antes da FTVDGrvFin')
	
	nRecnoSF2 := 0
	If lMVLJPRDSV
		//Caso tenha sido gerada NF de Produto e NF de Servico, entao posiciona na NF de Produto antes de executar a funcao LjGrvFin 
		If !Empty(SL1->L1_DOCRPS) .And. SL1->L1_DOC <> SL1->L1_DOCRPS
			nRecnoSF2 := SF2->( Recno() ) //Guarda a posicao atual da SF2
			SF2->( DbSetOrder( 1 ) )
			//Posiciona na NF de Produto antes de executar a funcao LjGrvFin 
			If !SF2->( DbSeek( xFilial( "SF2" ) + SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA ) )
				SF2->( DbGoTo ( nRecnoSF2 ) )
			EndIf
		EndIf
	EndIf
	
	FTVDGrvFin( lScreen   ,lFinanceiro  ,nNccUsada   ,aNccItens   ,;
	          nNccGerada ,aVendedor     ,aReceb      ,@aRecSE1    ,;
	          nValPIS    ,nValCSLL      ,nValCOFI    ,nBaseDup    ,;
	          aImpCheque ,nMoedaCor     , .T.        ,@cLjPref	  ,;
	          nBasePIS	 ,nBaseCOFI		,nBaseCSLL	 ,nValINSS 	  ,;
	          nValIRRF  , nBaseINSS  	, nBaseIRRF, nOpc	)
	
	If nRecnoSF2 > 0
		SF2->( DbGoTo ( nRecnoSF2 ) )  //Retorna a posicao anterior da SF2
	EndIf
	
	FTVDGravaLog( lScreen, cNumOrc, '28) Depois da FTVDGrvFin')

EndIf

If ExistBlock("FTVDFIMGRV")
	ExecBlock("FTVDFIMGRV",.F.,.F.) // Tomar cuidado com impress„o dentro deste PE
EndIf

FTVDGravaLog( lScreen, cNumOrc, '29) Depois do ponto de entrada FTVDFIMGRV')
RecLock("SL1", .F.)
SL1->L1_SITUA := "OK"
SL1->(MsUnlock())

If cPaisLoc <> "BRA"
	For i := 1 To MoedFin()
		AtuaTroco(&("SL1->L1_TROCO"+AllTrim(Str(i))),i)
	Next i
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Baixa os titulos automaticamente se o campo E4_BXTITAV³
	//³for igual a "1" - Localizacoes                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lScreen
		//Busca caixa, agencia e conta logados
		xNumCaixa()
		aCaixaFin  := {SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON}
	Else
		SA6->(DbSetOrder(1))
		If SA6->(DbSeek(xFilial("SA6") + SL1->L1_OPERADO))
			aCaixaFin  := {SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON}
		EndIf
	EndIf
	//Excluir do array os titulos referentes a dinheiro porque ja estao baixados
	nY         := 1
	While nY <= Len(aRecSE1)
		SE1->(DbGoTo(aRecSE1[nY]))
		If IsMoney(SE1->E1_TIPO) .OR. SE1->E1_TIPO $ (MV_CRNEG+"/"+"CR ")
			ADel(aRecSE1,nY)
			aSize(aRecSE1,Len(aRecSE1)-1)
		Else
			nY++
		EndIf
	End
	//Baixa automatica dos titulos a vista, de acordo com a condicao de pagamento
	If Len(aRecSE1) > 0
		FTVDxChkSX1()
		BaixAutSE1( SL1->L1_CONDPG , aRecSE1 , aCaixaFin , ;
		NIL            , .T.     )
	EndIf
	
Else
	If SL1->( FieldPos("L1_TROCO1") ) > 0
		AtuaTroco(	SL1->L1_TROCO1, 1	, Nil , Nil		,;
 					Nil			  , Nil	, Nil , NIL     ,;
 					cLjPref	)
	EndIf
EndIf

If !lScreen
	ConOut("FTVDGrvBatch: "+STR0079+cFilAnt+". "+STR0011+SL1->L1_NUM)   //"Filial " ### ". " "Terminando a gravacao do orcamento: "
	FRTGrvOK(SL1->L1_NUM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o valor total de acrescimo da venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lScreen
	For nI := 1 to Len(aVlrAcres)
		nVlrAcreFin += aVlrAcres[nI]
	Next nI         
	nVlrAcreFin :=	nVlrAcreFin + FTVDCalcFrete()
Else
	nVlrAcreFin	:= aTotais[__VALACRS]
EndIf

cEspecie := Alltrim(SF2->F2_ESPECIE)

//Caso tenha sido gerada NF de Produto e NF de Servico, entao proporcionaliza o valor do acrescimo entre as duas Notas (Nota de "Produto" e Nota de "Servico")
If lMVLJPRDSV .And. !Empty(SL1->L1_DOCRPS) .And. SL1->L1_DOC <> SL1->L1_DOCRPS
	//Atualiza NF de "Servico"
	RecLock("SF2",.F.)
	SF2->F2_VALACRS := nVlrAcreFin * (SF2->F2_VALMERC / SL1->L1_VALMERC) //Proporcionaliza o valor do acrescimo baseando-se no valor da mercadoria
	SF2->(MsUnlock())
	nRecnoSF2 := SF2->( Recno() ) //Guarda posicao atual da SF2
	SF2->( DbSetOrder( 1 ) )
	If SF2->( DbSeek( xFilial( "SF2" ) + SL1->L1_DOC + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA ) )
		//Atualiza NF de "Produto"
		RecLock("SF2",.F.)
		SF2->F2_VALACRS := nVlrAcreFin * (SF2->F2_VALMERC / SL1->L1_VALMERC) //Proporcionaliza o valor do acrescimo baseando-se no valor da mercadoria
		SF2->(MsUnlock())
		cEspecie := Alltrim(SF2->F2_ESPECIE)
	EndIf
	SF2->( DbGoTo ( nRecnoSF2 ) ) //Retorna a posicao anterior da SF2
Else
	RecLock("SF2",.F.)
	SF2->F2_VALACRS := nVlrAcreFin
	SF2->(MsUnlock())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desconta o Valor do ICMS DESONERADO do valor do Item D2_PRCVEN         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nDedICM > 0
	SF2->F2_VALMERC -= nDedICM
EndIf
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera SF3 OnLine³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFisLivro
	MaFisAtuSF3(1,"S",SF2->(Recno()),"SF2",NIL,NIL,"FATA701")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera Pontuação ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaCrd 

	SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
	While !SL2->( Eof() ) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM
		cGrupoProd :=  Posicione("SB1",1, xFilial("SB1") + SL2->L2_PRODUTO,"SB1->B1_GRUPO")
		AADD ( aProdCri, { SL2->L2_PRODUTO, cGrupoProd , SL2->L2_VLRITEM , SL2->L2_QUANT })
		SL2->(DbSkip())
	End
	
	Crd240_002(	"1",;					// ok
				SL1->L1_CLIENTE,;	   	// ok
				SL1->L1_LOJA,;			// Ok
				aProdCri ,;				// Ok 
				SL1->L1_VLRTOT,;     	// ok
				cNumNota,; 		  		// ok
				cSerie,;     			// ok
				Nil,;          			// ok
				Nil,;           		// ok
				"FRT",;					// ok
				.T. ,;           		// ok
				nTotPontos,;       		// ok
				cPgVc  ,;           	// ok
				.F. ,;               	// ok
				aPremio)				// ok
						
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Verifica se o Siga Loja esta integrado com o Gestao Hospitalar                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV( "MV_LOJAHSP",, .F. )
	HS_ConfRAt( SL1->L1_NUM  , 	SL1->L1_VLRTOT, SL1->L1_ENTRADA, SL1->L1_DESCONT,;
				SL1->L1_SERIE, 	SL1->L1_DOC )
EndIf

If Empty(cSerieNF)
	cSerieNF := SL1->L1_SERIE
EndIf

If !FTVDVerifGrv(cNumNota, cSerieNF , SL1->L1_ClIENTE, SL1->L1_LOJA, cNumOrc)
	If !lPedFin
		Disarmtransaction()
		FTVDGravaLog( lScreen, cNumOrc, 'Ocorreu erro na verificacao - transacao cancelada')
	EndIf	
	Return .F.
EndIf

Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDVerIfErro ³ Autor ³ Vendas Clientes     ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CONA010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDVerIfErro(e, cDescErro)
Local lRet := .F.

IF e:gencode > 0  

	FTVDGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))
	FTVDGravaLog( .T., SL1->L1_NUM, "DESCRIPTION:" + e:DESCRIPTION)				
	FTVDGravaLog( .T., SL1->L1_NUM, "ERRORSTACK:" + e:ERRORSTACK)				
	FTVDGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))

	lRet:=.T.
    cDescErro := "DESCRIPTION: " + e:DESCRIPTION + CTRL
    cDescErro += "ERRORSTACK:" + CTRL  
    cDescErro += e:ERRORSTACK
		
	Break
EndIf

Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDGrvTpFin³ Autor ³ Vendas Clientes       ³ Data ³ 09/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina definira' como serao gerados os titulos: aglutinado ou ³±±
±±³          ³nao e contra quem sera gerado o titulo.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGALOJA                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ FTVDGrvTpFin( ExpC1, ExpN1 )    								³±±
±±³			 ³ ExpC1 - identifica contra quem devera ser gerado o titulo:   ³±±
±±³			 ³    S -> Contra Adm. / N -> Contra Cliente                    ³±±
±±³			 ³ ExpN1 - Identifica se ira aglutinar as parcelas num unico    ³±±
±±³			 ³ lancamento no contas a receber : 1 -> Aglutina 2->N. Aglutina³±±
±±³			 ³   DEFAULT: 2 (Nao aglutina)            					    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ aRet( ExpL1, ExpL2 )										    ³±±
±±³			 ³ ExpL1 - Se .F. aglutina, .T. nao aglutina					³±±
±±³			 ³ ExpL2 - Se .T. titulo contra administradora, .F. contra   	³±±
±±³			 ³ cliente														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                            
Function FTVDGrvTpFin( cFinPro, nAgluPar )
Local aRet 		:= {}	  			// Retorno da funcao
Local lRetFin	:= .F.				// Retorno da Administradora financeira
Local lRetAglu	:= .F.				// Retorno da Aglutinacao

If nAgluPar == 1
	lRetAglu := .T.
EndIf

If cFinPro == "S"
	lRetFin := .T.
EndIf

Aadd( aRet, lRetAglu )
Aadd( aRet, lRetFin )

Return( aRet )				
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCalcVencºAutor³Vendas Clientes     º Data ³  25/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua o calculo da Data de Vencimento da parcela          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ lFront  - Chamada a partir do FrontLoja.                   º±±
±±º          ³ dDtParc - Data atual da parcela a calcular.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ dSaeVencto - Data de Vencimento da parcela.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCalcVenc(lFront, dDtParc, lScreen)
Local 	dSaeDias	:= dDataBase		// Dias para vencimento conforme cadastro da Administradora (SAE)
Local 	dSaeVencto	:= dDataBase		// Data de vencimento conforme cadastro da Administradora (SAE)
Local	lCalc		:= .T.				//Efetua o calculo do Vencimento

Default lFront		:= .F.				//Nao verifica se e financiamento proprio - Exclusivo Front Loja
Default lScreen		:= .F.
Default dDtParc		:= SL1->L1_EMISNF

If lFront .OR. lScreen
	If SAE->AE_FINPRO == "N"
		lCalc := .T.
	Else
		lCalc := .F.
		dSaeVencto := dDtParc
	EndIf
Else
	lCalc := .F.
	dSaeVencto := dDtParc
EndIf

If lCalc
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PRIORIDADE:																											³
	//³AE_VENCTO - indica o DIA de vencimento do titulo. Se AE_DIAS(dia da virada do cartao) estiver preenchido e for		|
	//| maior que AE_VENCTO, o sistema utiliza o valor do campo AE_VENCTO, porem o vencimento sera gerado para o proximo mes³
	//³AE_DIAS - indica a quantidade de dias que sera somado a data de vencimento, caso AE_VENCTO = 0 						³
	//³Se AE_VENCTO e AE_DIAS = 0, então a data de vencimento será a data da parcela.										³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If Empty(SAE->AE_DIAS)
		dSaeDias := dDtParc
	Else
		dSaeDias :=	CtoD(Strzero(SAE->AE_DIAS,2) + "/" + Strzero(Month(dDtParc),2) + "/" + Right(Strzero(Year(dDtParc),4),2),"ddmmyy")
	EndIf

	If Empty(SAE->AE_VENCTO)
		dSaeVencto := dDtParc + SAE->AE_DIAS
	Else
		dSaeVencto := 	CtoD(Strzero(SAE->AE_VENCTO,2) + "/" + Strzero(Month(dDtParc),2) +;
					"/" + Right(Strzero(Year(dDtParc),4),2),"ddmmyy")
	EndIf

	If !Empty(SAE->AE_VENCTO) .AND. (dSaeVencto < dSaeDias) .OR. (dSaeVencto < dDtParc)
		dSaeVencto := 	CtoD(Strzero(SAE->AE_VENCTO,2)				+ "/" +;
							Strzero(Month(LastDay(dSaeVencto)+1),2)+ "/" +;
							Right(Strzero(Year(LastDay(dSaeVencto)+1),4),2), "ddmmyy")
	EndIf

EndIf
	
Return dSaeVencto 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGrvLiqºAutor  ³Vendas Clientes     º Data ³  13/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o valor liquido da venda em dinheiro                  º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDGrvLiq()
Local nTotPagto		:= 0						// Valor total pago nas formas de pagamento
Local lDinheiro		:= .F.						// Indica que existe parcela em dinheiro
Local nX 			:= 0						// Variavel do FOR
Local aArea			:= GetArea()				// Guarda a area atual
Local nSomaFormas	:= 0						// Guarda o valor de todas as formas de pagamento <> de R$
Local nVlDinheiro	:= 0						// Valor em dinheiro a ser gravado
Local lTroco        := .F.						// Determina se o troco esta habilitado
Local cCampo        := ""						// Nome dos campos referente ao troco em varias moedas 
Local nVlrParcela	:= 0						// Valor da Parcela Arredondado   
Local nVlrTroco		:= 0						// Troco Total    
Local nMoedaParc    := 1						// Moeda da Parcela 

If cPaisLoc == "BRA"
   lTroco  := SuperGetMV( "MV_LJTROCO", , .F. )                                                                                               	
Else
   lTroco  := SuperGetMV( "MV_LJTRLOC", , .F. )   
EndIf
   
If SuperGetMV( "MV_LJTRDIN", , 0 ) > 0 .AND. FunName() == "FATA701" .AND. lTroco  

	For nX := 1 to Len( aPgtos )     
	    If cPaisLoc <> "BRA"
	       nMoedaParc  := aPgtos[nX][6]
	    EndIf
		nVlrParcela	:= xMoeda( A410Arred(aPgtos[nX][2],"L4_VALOR"), nMoedaParc, nMoedaCor, dDatabase )
		nTotPagto	+= nVlrParcela
		If IsMoney(aPgtos[nX][3]) 		
			lDinheiro    := .T.      
			nVlDinheiro  += nVlrParcela
		ElseIf aPgtos[nX][1] == dDatabase 		   
		    nSomaFormas  += nVlrParcela
		EndIf		
	Next nX                       

	For nX := 1 to MoedFin()
	   If nX == 1 .OR. cPaisLoc <> "BRA" 
	      cCampo    := "L1_TROCO" + AllTrim( STR( nX ) ) 
	      If SL1->(FieldPos(cCampo)) > 0
		     nVlrTroco += xMoeda( SL1->&( cCampo ), nX, nMoedaCor, dDatabase )  	   				
		  EndIf   
	   EndIf
	Next nX   
	
	If nTotPagto > FTVDT_Total( 2 ) .AND. lDinheiro   
	
	    nVlDinheiro  := nVlDinheiro 	- nVlrTroco
	    nSomaFormas  := ( nSomaFormas 	+ nVlDinheiro ) 
	    
		Begin TRANSACTION
		
		DbSelectArea("SL4")
		DbSetOrder(1)
		DbSeek(xFilial("SL4")+SL1->L1_NUM)		
		While !Eof() .AND. xFilial("SL4") == SL4->L4_FILIAL .AND. SL1->L1_NUM == SL4->L4_NUM			
		   If IsMoney( SL4->L4_FORMA )   
		      RecLock("SL4", .F.)
	   		  cCampo  := "L1_TROCO" + AllTrim( STR( Max(SL4->L4_MOEDA,1) ) ) 
	   		  If SL1->(FieldPos(cCampo)) > 0
			     REPLACE SL4->L4_VALOR WITH SL4->L4_VALOR - SL1->&( cCampo )
			  EndIf   
			  MsUnlock()
		   EndIf				
		   DbSkip()                                   		
		End 			
		
		RecLock( "SL1", .F. )
		REPLACE SL1->L1_DINHEIR		WITH nVlDinheiro
		REPLACE SL1->L1_ENTRADA		WITH nSomaFormas
		
		For nX := 1 to MoedFin()
	       If nX == 1 .OR. cPaisLoc <> "BRA" 		
			   cCampo  := "L1_TROCO" + AllTrim( STR( nX ) ) 
			   If SL1->(FieldPos(cCampo)) > 0
			      REPLACE SL1->&( cCampo )	WITH 0
			   EndIf   
		   EndIf
		Next nX   			
        MsUnLock()   
        
		End TRANSACTION
    EndIf
    
EndIf

RestArea(aArea)

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDxVerFretºAutor³  Vendas Clientes   º Data ³  27/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Identifica a versao do fonte para calculo do frete         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Versao do fonte 						 		              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDxVerFret()
Local nRet := 0   	//	Armazena o controle da Versão do fonte para calculo do Frete

nRet := 20060927 	// 27 de Setembro de 2006

Return (nRet) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDxTotItensºAutor³  Vendas Clientes   º Data ³  29/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna o total dos itens                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum													   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Valor Total dos Itens					 		               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJXFUNC                                                    º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDxTotItens()
Local aArea 	:= GetArea()            // Armazena area atual (alias, order e recno)
Local nSomItens	:= 0					// Total de itens
Local nX		:= 0					// Auxiliar do While  
              
DbSelectArea( "SL2" )
DbSetOrder( 1 )
DbSeek( xFilial( "SL2" ) + SL1->L1_NUM )

nX := 1
While !Eof() .AND. ( xFilial( "SL2" ) + SL1->L1_NUM == SL2->L2_FILIAL + SL2->L2_NUM )
	nSomItens += (SL2->L2_PRCTAB * SL2->L2_QUANT) - (SL2->L2_VALDESC + SL2->L2_DESCPRO)
	DbSkip()
	nX ++
End
RestArea(aArea)

Return (nSomItens)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDxPropItemºAutor³  Vendas Clientes   º Data ³  29/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna valor proporcional do para o item atual             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Numerico contendo valor total dos itens        	   º±±
±±º          ³ExpN2 - Numerico contendo os valores do frete                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Valor proporcional do frete de cada item		               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJXFUNC                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDxPropItem(nSomItens, nValor)
Local nValItem 		:= 0    // Valor do item 
Local nVlProp 		:= 0	// Valor proporcional do item

nValItem := (SL2->L2_VRUNIT * SL2->L2_QUANT) - SL2->L2_DESCPRO
nVlProp  := (nValItem / nSomItens) * nValor

Return (nVlProp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDxChkSX1 ºAutor³Vendas Clientes     º Data ³  05/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a pergunta "FIN070" possui o decimo elemento ca-º±±
±±º          ³dastrado.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDxChkSX1()
Local aArea 	:= GetArea()					// Salva a area atual
Local aHelpPor	:= {}							// Help da pergunta em portugues
Local aHelpEng	:= {}							// Help da pergunta em ingles
Local aHelpSpa	:= {}							// Help da pergunta em espanhol

DbSelectArea("SX1")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a pergunta 10³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DbSeek("FIN070" + "10") 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a resposta padrao para esta pergunta estiver em branco³
	//³(no caso 0), utiliza o padrao, 2                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(SX1->X1_PRESEL)
		RecLock("SX1",.F.)
		SX1->X1_PRESEL := 2
		MsUnLock()
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao existir, cria esta pergunta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
	AADD(aHelpPor,'Informe "Sim" se deseja considerar o')
	AADD(aHelpPor,'banco da ultima baixa ou "Nao" se deseja')
	AADD(aHelpPor,"considerar o banco padrao") 
	
	AADD(aHelpEng,'Select "Yes" if you want to consider the')
	AADD(aHelpEng,'last posting bank, or "Nao" if you')
	AADD(aHelpEng,"want the DEFAULT one")
	
	AADD(aHelpSpa,'Informe "Si" si desea considerar el')
	AADD(aHelpSpa,'banco de la ultima baja o "No" si desea')
	AADD(aHelpSpa,"considerar el banco estandar") 
	                                 
	PutSx1( "FIN070", "10","Utiliza banco anterior?","¿Utiliza banco anterior?","Uses previous bank?","MV_CHA",;
		"N",1,0,2,"C","","","","S","MV_PAR10","Sim","Si","Yes","",;
		"Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	
	
EndIf

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDValcDoc ºAutor  ³Vendas Clientes   º Data ³  07/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o cDoc de acordo com os caracteres lidos do ECF.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 -> Numero do documento com 9 digitos (string)     	  º±±   
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpC1 -> Numero do documento com 6 digitos (String)         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDValcDoc( cDoc )
Local cDocAtu	:= ""		// Retorno da funcao

If TamSX3("L1_DOC")[1] == 9                     
	cDocAtu := SubStr( cDoc, 4, Len( cDoc ) )
EndIf

Return( cDocAtu )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º  Funcao  ³FTVDAbatOrc ºAutor³ Vendas Clientes    º Data ³  31/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³o abatimento foi total E este orcamento nao seja provenienteº±±
±±º          ³de uma reserva.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Logico                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDAbatOrc()
Local lRetorno := .F.

If SL1->(FieldPos("L1_ABTOPCC")) > 0 
	If (SL1->L1_ABTOPCC == SL1->L1_VLRLIQ) 
		If SL1->(FieldPos("L1_ORCRES")) > 0
			If Empty(SL1->L1_ORCRES)
				lRetorno := .T.
			EndIf
		Else
			lRetorno := .T.
		EndIf
	Endif
EndIf

Return lRetorno
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGetVlPreºAutor  ³ Vendas Clientes  º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Captura o codido do vale presente que esta sendo vendido   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGetVlPre( cProduto, cValeOri, nPosValePre )
Local lRet		:= .F.						// Variavel de retorno. Tela confirmada ou cancelada
Local oDlgVlPre								// Objeto Dialog
Local oGrp									// Objeto group
Local oLbProduto							// Objeto label "Produto"
Local oProduto								// Objeto get para o código do produto
Local oLbValePre							// Objeto label "Vale Presente"
Local oValePre								// Objeto get para o codigo do vale presente
Local oOk									// Botao Ok
Local oCancelar								// Botao Cancelar
Local cValePre	:= PadR(cValeOri,15)		// Variavel para o get Vale Presente

DEFAULT nPosValePre := 0

oDlgVlPre := MSDIALOG():Create()
oDlgVlPre:cName := "oDlgVlPre"
oDlgVlPre:cCaption := "Vale Presente"
oDlgVlPre:nLeft := 0
oDlgVlPre:nTop := 0
oDlgVlPre:nWidth := 290
oDlgVlPre:nHeight := 160
oDlgVlPre:lShowHint := .F.
oDlgVlPre:lCentered := .T.

oGrp := TGROUP():Create(oDlgVlPre)
oGrp:cName := "oGrp"
oGrp:nLeft := 10
oGrp:nTop := 10
oGrp:nWidth := 260
oGrp:nHeight := 78
oGrp:lShowHint := .F.
oGrp:lReadOnly := .F.
oGrp:Align := 0
oGrp:lVisibleControl := .T.

oLbProduto := TSAY():Create(oDlgVlPre)
oLbProduto:cName := "oLbProduto"
oLbProduto:cCaption := "Produto"
oLbProduto:nLeft := 22
oLbProduto:nTop := 23
oLbProduto:nWidth := 80
oLbProduto:nHeight := 17
oLbProduto:lShowHint := .F.
oLbProduto:lReadOnly := .F.
oLbProduto:Align := 0
oLbProduto:lVisibleControl := .T.
oLbProduto:lWordWrap := .F.
oLbProduto:lTransparent := .F.

oProduto := TGET():Create(oDlgVlPre)
oProduto:cF3 := "SB1"
oProduto:cName := "oProduto"
oProduto:nLeft := 133
oProduto:nTop := 22
oProduto:nWidth := 121
oProduto:nHeight := 21
oProduto:lShowHint := .F.
oProduto:lReadOnly := .F.
oProduto:Align := 0
oProduto:cVariable := "cProduto"
oProduto:bSetGet := {|u| If(PCount()>0,cProduto:=u,cProduto) }
oProduto:lVisibleControl := .T.
oProduto:lPassword := .F.
oProduto:lHasButton := .F.
oProduto:bWhen := {|| .F. }

oLbValePre := TSAY():Create(oDlgVlPre)
oLbValePre:cName := "oLbValePre"
oLbValePre:cCaption := "Vale Presente"
oLbValePre:nLeft := 22
oLbValePre:nTop := 55
oLbValePre:nWidth := 79
oLbValePre:nHeight := 17
oLbValePre:lShowHint := .F.
oLbValePre:lReadOnly := .F.
oLbValePre:Align := 0
oLbValePre:lVisibleControl := .T.
oLbValePre:lWordWrap := .F.
oLbValePre:lTransparent := .F.

oValePre := TGET():Create(oDlgVlPre)
oValePre:cName := "oValePre"
oValePre:nLeft := 133
oValePre:nTop := 54
oValePre:nWidth := 120
oValePre:nHeight := 21
oValePre:lShowHint := .F.
oValePre:lReadOnly := .F.
oValePre:Align := 0
oValePre:cVariable := "cValePre"
If nModulo <> 23		// Frontloja
	oValePre:cF3 := "MDD001"
	oValePre:bValid := {|| FTVDVldVlPre( cProduto, cValePre, Nil, 1, nPosValePre ) }
EndIf
oValePre:bSetGet := {|u| If(PCount()>0,cValePre:=u,cValePre) }
oValePre:lVisibleControl := .T.
oValePre:lPassword := .F.
oValePre:lHasButton := .F.

oOk := SBUTTON():Create(oDlgVlPre)
oOk:cName := "oOk"
oOk:cCaption := "Ok"
oOk:nLeft := 155
oOk:nTop := 95
oOk:nWidth := 52
oOk:nHeight := 22
oOk:lShowHint := .F.
oOk:lReadOnly := .F.
oOk:Align := 0
oOk:lVisibleControl := .T.
oOk:nType := 1
oOk:bAction := {|| If( FTVDVldVlPre( cProduto, cValePre, Nil, 1, nPosValePre ), ( cValeOri := cValePre, lRet := .T., oDlgVlPre:End() ), NIL ) }

oCancelar := SBUTTON():Create(oDlgVlPre)
oCancelar:cName := "oCancelar"
oCancelar:cCaption := "Cancelar"
oCancelar:nLeft := 216
oCancelar:nTop := 95
oCancelar:nWidth := 52
oCancelar:nHeight := 22
oCancelar:lShowHint := .F.
oCancelar:lReadOnly := .F.
oCancelar:Align := 0
oCancelar:lVisibleControl := .T.
oCancelar:nType := 2
oCancelar:bAction := {|| oDlgVlPre:End() }

oDlgVlPre:Activate()

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldVlPreºAutor³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o codigo do vale presente digitado                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldVlPre( cProduto, cValePre, nValor, nOper, nPosValePre )
Local oSvc					// WebService
Local lRet		:= .T.		// Variavel de retorno
Local cMsg		:= ""		// Mensagem de erro
Local nI        := 0
Local aAreaSL2  := {}
Local aArea     := {}

DEFAULT cProduto	:= ""
DEFAULT nValor		:= 0
DEFAULT nPosValePre := 0

If nModulo == 23	// FrontLoja
	oSvc      := WSFRTValePre():New()
	oSvc:_URL := "http://"+FTVDGetStation("WSSRV")+"/FRTValePre.apw"
	oSvc:oWSVALEPRE				:= FRTVALEPRE_WSVALEPRE():New()
	oSvc:oWSVALEPRE:cCODIGO		:= cValePre
	oSvc:oWSVALEPRE:cPRODUTO	:= cProduto
	oSvc:oWSVALEPRE:nVALOR		:= nValor
	oSvc:oWSVALEPRE:nOPERACAO	:= nOper
		
	lRet := oSvc:VldVale()

	If !lRet 
		cMsg := STR0138+;//"A consulta do vale-presente não pode ser realizada. "
				STR0139+Chr(13)+Chr(13)+GetWSCError()//"Não será possível prosseguir com a venda deste item."
	Else
		cMsg := oSvc:cVLDVALERESULT
	EndIf

	// Validar se o vale presente nao foi associado a outro item vendido
	If Empty(cMsg)
		aAreaSL2 := SL2->(GetArea())
		aArea    := GetArea()
		
		DbSelectArea("SL2")
		SL2->(DbSetOrder(1))
		If SL2->(DbSeek(xFilial("SL2") + SL1->L1_NUM))
			While !SL2->(Eof()) .and. SL2->L2_FILIAL == xFilial("SL2") .and. SL2->L2_NUM == SL1->L1_NUM
				If SL2->L2_VALEPRE == cValePre
					cMsg := STR0140+cValePre+STR0141//"O Vale presente "#" já foi associado a outro item da venda corrente"
				Endif
				SL2->(DbSkip())
			End
		Endif
		RestArea(aAreaSL2)
		RestArea(aArea)
	Endif
Else
	cMsg := FTVDVldVP( cProduto, cValePre, nValor, nOper )
	// Validar se o vale presente nao foi associado a outro item da venda assistida
	If Empty(cMsg)
	   If Len(aColsDet) > 1
	      For nI := 1 to Len(aColsDet)
	          If nI <> n .and. !aColsDet[nI][Len(aHeaderDet)+1] .and. aColsDet[nI][nPosValePre] == cValePre
	             cMsg :=STR0140+cValePre+STR0141 //"O Vale presente "#" já foi associado a outro item da venda corrente"
	          Endif
	      Next
	   Endif
	Endif
EndIf

If !Empty( cMsg )
	Aviso( STR0115, cMsg, {STR0103} )//"Atenção"#"Ok"
EndIf

Return Empty( cMsg )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldVP ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o codigo do vale presente digitado                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldVP( cProduto, cValePre, nValor, nOper )
Local aArea	:= GetArea()		// Guarda a area anterior
Local cRet	:= ""				// Variavel de retorno

If AliasIndic("MDD")
	MDD->( DbSetOrder(1) )
	If MDD->( DbSeek( xFilial("MDD")+cValePre ) )
		If nOper == 1				//1=Venda / 2=Recebimento
			If MDD->MDD_PROD <> cProduto
				cRet := STR0118+Chr(13)+;	//"Este vale presente está relacionado a outro produto."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."
			ElseIf MDD->MDD_STATUS == "2"
				cRet := STR0120+Chr(13)+;	//"Este vale presente já foi vendido."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."
			ElseIf MDD->MDD_STATUS == "3"
				cRet := STR0121+Chr(13)+;	//"Este vale presente já foi vendido e recebido."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."
			ElseIf MDD->MDD_STATUS == "4"
				cRet := STR0122+Chr(13)+;	//"Este vale presente está indisponível para venda."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."
			ElseIf dDatabase < MDD->MDD_DTINI .OR. dDataBase > MDD->MDD_DTFIM
				cRet := STR0142+Chr(13)+;	//"Este vale presente está fora de vigência."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."						
			EndIf
		Else
			If MDD->MDD_STATUS == "1"
				cRet := STR0123				//"Este vale presente ainda não foi vendido e, portanto, não pode ser recebido como forma de pagamento."
			ElseIf MDD->MDD_STATUS == "3"
				cRet := STR0124+Chr(13)+;	//"Este vale presente já foi recebido como forma de pagamento."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."
			ElseIf MDD->MDD_STATUS == "4"
				cRet := STR0125+Chr(13)+;	//"Este vale presente está indisponível para uso."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."
			ElseIf dDatabase < MDD->MDD_DTINI .OR. dDataBase > MDD->MDD_DTFIM
				cRet := STR0142+Chr(13)+;	//"Este vale presente está fora de vigência."
						STR0119				//"Verifique o cadastro deste vale presente para mais informações."												
			EndIf
		EndIf
	Else
		cRet := STR0131		//"Número de vale presente inválido."
	EndIf
	
	RestArea( aArea )
Endif
	
Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGrVVlPreºAutor³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava a venda do vale presente na MDD                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrVVlPre( cValePre, cVend, cDoc , cEstacao,;
					 cPDV	 , dData, cHora, cCliente,;
					 cLoja 	 , cSerie )
Local oSvc			// objeto Web-Service

DEFAULT cSerie := ""// Serie do Documento

If nModulo == 23	// FrontLoja
	oSvc      := WSFRTValePre():New()
	oSvc:_URL := "http://"+FTVDGetStation("WSSRV")+"/FRTValePre.apw"
	oSvc:ccCodigo	:= cValePre
	oSvc:ccVend		:= cVend
	oSvc:ccDoc		:= cDoc
	oSvc:ccEstacao	:= cEstacao
	oSvc:ccPDV		:= cPDV
	oSvc:ddData		:= dData
	oSvc:ccHora		:= cHora
	oSvc:ccCliente	:= cCliente
	oSvc:ccLoja		:= cLoja
	oSvc:ccSerie	:= cSerie
	
	oSvc:UpdVenda()
	Sleep(1000)
Else
	FTVDGrVVP( cValePre, cVend, cDoc , cEstacao,;
			 cPDV	 , dData, cHora, cCliente,;
			 cLoja 	 , cSerie)
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGrVVP ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava a venda do vale presente na MDD                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrVVP( cValePre	, cVend, cDoc , cEstacao,;
				  cPDV		, dData, cHora, cCliente,;
				  cLoja 	, cSerie)
				  
Local lLJVENVP	:= FindFunction("U_FTVDVENVP")// Ponto de entrada apos a atualizacao da venda do VP

DEFAULT cSerie := ""						// Serie do Documento

If AliasIndic("MDD")
	MDD->( DbSetOrder(1) )
	If MDD->( DbSeek( xFilial("MDD")+cValePre ) )
		RecLock( "MDD", .F. )
		REPLACE MDD->MDD_VEND	WITH cVend
		REPLACE MDD->MDD_DOCV	WITH cDoc
		REPLACE MDD->MDD_SERIV	WITH cSerie
		REPLACE MDD->MDD_ESTV	WITH cEstacao
		REPLACE MDD->MDD_PDVV	WITH cPDV
		REPLACE MDD->MDD_DATAV	WITH dData
		REPLACE MDD->MDD_HORAV	WITH cHora
		REPLACE MDD->MDD_CLIV	WITH cCliente
		REPLACE MDD->MDD_LJCLIV	WITH cLoja
		REPLACE MDD->MDD_STATUS	WITH "2"
		MDD->( MsUnlock() )
        // Ponto de entrada apos a atualizacao da venda do VP		
		If lLJVENVP
		   U_FTVDVENVP()
		Endif
	EndIf
Endif
Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGrRVlPreºAutor³ Vendas Clientes    º Data ³  31/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o recebimento do vale presente na MDD                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrRVlPre( cValePre	, cCaixa , cDoc		, cEstacao,;
					 cPDV		, dData	 , cHora	, cCliente,;
					 cLoja 		, cSerie )
					 
Local oSvc			// objeto Web-Service

DEFAULT cSerie := ""	// Serie do Doc

If nModulo == 23		// FrontLoja
	oSvc      := WSFRTValePre():New()
	oSvc:_URL := "http://"+FTVDGetStation("WSSRV")+"/FRTValePre.apw"
	oSvc:UpdRecebto( cValePre, cCaixa, cDoc , cEstacao,;
					 cPDV	 , dData , cHora, cCliente,;
					 cLoja	 , cSerie )
Else
	FTVDGrRVP( cValePre , cCaixa  , cDoc	, cEstacao,;
			 cPDV	  , dData	, cHora	, cCliente,;
			 cLoja 	  , cSerie	)
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGrRVP ºAutor  ³ Vendas Clientes    º Data ³  31/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o recebimento do vale presente na MDD                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrRVP( cValePre	, cCaixa, cDoc	, cEstacao,;
		 		  cPDV		, dData	, cHora	, cCliente,;
				  cLoja 	, cSerie)
Local cLojaR	:= ""				// Codigo da loja recebedora

SLJ->( DbSetOrder(3) )
If SLJ->( DbSeek(xFilial("SLJ")+SM0->M0_CODIGO+FWGETCODFILIAL) )
	cLojaR := SLJ->LJ_CODIGO
EndIf
If AliasIndic("MDD")
	MDD->( DbSetOrder(1) )
	If MDD->( DbSeek( xFilial("MDD")+cValePre ) )
		RecLock( "MDD", .F. )
		REPLACE MDD->MDD_CAIXA	WITH cCaixa
		REPLACE MDD->MDD_LOJAR	WITH cLojaR
		REPLACE MDD->MDD_DOCR	WITH cDoc
		REPLACE MDD->MDD_SERIR	WITH cSerie
		REPLACE MDD->MDD_ESTR	WITH cEstacao
		REPLACE MDD->MDD_PDVR	WITH cPDV
		REPLACE MDD->MDD_DATAR	WITH dData
		REPLACE MDD->MDD_HORAR	WITH cHora
		REPLACE MDD->MDD_CLIR	WITH cCliente
		REPLACE MDD->MDD_LJCLIR	WITH cLoja
		REPLACE MDD->MDD_STATUS	WITH "3"
		MDD->( MsUnlock() )
	EndIf
Endif

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDGrvJob  ºAutor³ Vendas Clientes    º Data ³  15/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Job para gravacao da venda assistida			              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDGrvJob( cEmp, cFilTrab , cNum )
Local aFiles							// Arquivos
Local lRetValue  := .T.            		// Retorno da função 


	ConOut("            "+STR0021)  //"Iniciando processo de gravacao batch..."
	RPCSetType(3)  // Nao comer licensa
	PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFilTrab TABLES "MAL", "SLI", "SL1", "SL2", "SL4", "SA1", "SA2", "SA3", "SA6", "SAE",;
	"SB1", "SB2", "SB3", "SC7", "SE1", "SE3", "SE4", "SE5", "SE8", "SED", "SEF", "SES", "SD1", "SD2", "SF1", "SF2",;
	"SF3", "SF4", "SF7", "SFC", "SM2", "MAH"


	ConOut("            "+STR0133)  //"Ambiente preparado....."	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Todos os arquivos devem ser abertos antes de entrar no Begin Transaction.    ³
	//³Caso exista customizacao, os arquivos devem ser abertos neste PE.            ³
	//³OBS: O ADSSERVER nao permite uso da ChkFile() dentro de um Begin Transaction.³
	//³Em outros ambientes, este problema nao ocorre.                               ³
	//³Retornar um array, por exemplo {"SZ1", "SZ2"}                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("FTVDGRVOPEN")
		aFiles := ExecBlock("FTVDGRVOPEN", .F., .F.)
		RPCOpenTables(aFiles)
	EndIf
	
	dbSelectArea("SL1")
	DbSetOrder(1)

	dbSeek(xFilial("SL1") + cNum)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Protejo situação de todos os orcamentos "RX" estarem em aBadRecno, neste    ³
	//³ caso não devo processar o proximo (que eh eof), mas sim abandonar o Loop    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SL1->L1_SITUA <> 'RX'                                                                       
		ConOut("            "+STR0134 + SL1->L1_NUM)  //"Numero"	
		ConOut("            "+STR0135 + SL1->L1_SITUA)  //"Situacao"
		ConOut("            "+STR0136)  //"nao encontrou o orcamento...."	
		Return .T.
	EndIf

	If FTVDGrvTudo(.F.)
		FTVDFRTProcSZ()
	Else
		ConOut("FTVDGrvBatch: "+ STR0079 + cFilTrab + ". "+STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
		AADD(aBadRecno, SL1->(Recno()) )
	EndIf
	
	RESET ENVIRONMENT
	
	ConOut("            "+STR0075 + cEmp + STR0076 + cFilTrab+" - "+STR0024) //""Empresa:" ### " Filial: - Processo de gravacao batch finalizado..."
	
Return ( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVPValor ºAutor³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o valor de face do vale presente.                  º±±
±±º          ³ Chamado via WEBSERVICE                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVPValor( cValePre )

Local aArea	:= GetArea()		// Guarda a area anterior
Local nRet	:= 0				// Variavel de retorno

If AliasIndic("MDD")
	MDD->( DbSetOrder(1) )
	If MDD->( DbSeek( xFilial("MDD")+cValePre ) )
	   nRet := MDD->MDD_VALOR
	EndIf
	
	RestArea( aArea )
Endif
	
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVPValorºAutor ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que busca os orcamentos que foram importados        ³±±
±±³ 	 	 ³ e que ja estão finalizados.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDxCDelArq(cOrcamento)

Local aOrcsImp 		:= {}
Local nPosOrcam 	:= 0
Local nX			:= 0
Local aArea     	:= GetArea()         //Area atual
Local aAreaSL2  	:= SL2->(GetArea())  //Area do SL2

DEFAULT cOrcamento := ""

DbSelectArea("SL2")
DbSetOrder(1)
If DbSeek(xFilial("SL2") + cOrcamento)
   While !Eof() .AND. cFilAnt + cOrcamento == SL2->L2_FILIAL + SL2->L2_NUM 
      
      If !Empty(SL2->L2_NUMORIG)
	      nPosOrcam := Ascan( aOrcsImp, SL2->L2_NUMORIG ) 
	      
	      If nPosOrcam == 0
	         AADD(aOrcsImp, SL2->L2_NUMORIG )
	      EndIf
	  EndIf
	       
      DbSkip()  
   End
EndIf

If Len(aOrcsImp) > 0

	For nX := 1 To Len(aOrcsImp)
		If File( "\AUTOCOM\IMP" + cEmpAnt + cFilAnt + "\" + aOrcsImp[nX] + ".TXT" )
			FErase("\AUTOCOM\IMP" + cEmpAnt + cFilAnt + "\" + aOrcsImp[nX] + ".TXT")
		EndIf
	Next nX                                        

EndIf             

RestArea(aAreaSL2)
RestArea(aArea)

Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDVerPedErro³ Autor ³ Vendas Clientes     ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CONA010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDVerPedErro(e,lProcessou,cFilSL1,nRecnoSL1)

Local lRet 		:= .F.

DEFAULT lProcessou 	:= .T.               
DEFAULT cFilSL1		:= "" 
DEFAULT nRecnoSL1 	:= 0

IF e:gencode > 0  

	FTVDGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))
	FTVDGravaLog( .T., SL1->L1_NUM, "DESCRIPTION:" + e:DESCRIPTION)				
	FTVDGravaLog( .T., SL1->L1_NUM, "ERRORSTACK:" + e:ERRORSTACK)				
	FTVDGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))

	lRet:=.T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volta a transacao em caso de algum ero na L7pedido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If InTransact()
		DisarmTransaction()
		DbSelectArea("SL1")
		DbGoTo(nRecnoSL1)
		FTVDGravaErr()
		ConOut("FTVDGrvBatch: "+ STR0079 + cFilSL1 + ". "+STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
	EndIf
	
	__QUIT()
		
EndIf     

Return(NIL)       
   
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  FTVDEstVP ³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/06   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a venda foi paga com Vale Presete e estorna o mesmo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Front Loja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDEstVP(aValePre)

Local lRet		:= .F.							// Retorno do WebService
Local oSvc										// Objeto do WebService
Local nX		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia conexao com o WebService para consulta de NCCs abertas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSvc      := WSFRTValePre():New()
oSvc:_URL := "http://"+FTVDGetStation("WSSRV")+"/FRTValePre.apw"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o array dentro do metodo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSvc:oWSaVPreEst:OWSVERARRAY 					:= FRTValePre_ARRAYOFWSVPreEst():New()
oSvc:oWSaVPreEst:OWSVERARRAY:OWSWSVPreEst 		:= Array( Len(aValePre) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de chamar o metodo, atribui os valores as propriedades (passagem de parametros)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 To Len(aValePre)
	oSvc:oWSaVPreEst:OWSVERARRAY:OWSWSVPreEst[nX] 			:= FRTValePre_WSVPreEst():New()
	oSvc:oWSaVPreEst:OWSVERARRAY:OWSWSVPreEst[nX]:CCCODIGO	:=	aValePre[nX][1]
	oSvc:oWSaVPreEst:OWSVERARRAY:OWSWSVPreEst[nX]:CCOPERACAO:=	aValePre[nX][2]
Next nX

//"Aguarde...Estornando o Vale Presente"
LJMsgRun( STR0143,, { || lRet := oSvc:VPEstorna() } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a operacao WebService foi realizada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet   
	cSvcError := GetWSCError()
	If Left(cSvcError,9) == "WSCERR048"
		cSoapFCode  := Alltrim(Substr(GetWSCError(3),1,At(":",GetWSCError(3))-1))
		cSoapFDescr := Alltrim(Substr(GetWSCError(3),At(":",GetWSCError(3))+1,Len(GetWSCError(3))))
		Conout("Err WS :" + cSoapFDescr + " -> " + cSoapFCode)
	Else
		//"Sem comunicação com o WebService!"+"Atencao"
		MsgStop( STR0144,STR0082)
	EndIf
EndIf

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDCriaOS      ºAutor³ Vendas CRM      º Data ³  18/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a OS para entrega e montagem dos produtos informados    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cNumOS: Character por referência que conterá o número da OS  º±±
±±º          ³         criado.                                              º±±
±±º          ³ cCliente: Cliente da OS.                                     º±±
±±º          ³ cLoja: Loja do cliente da OS.                                º±±
±±º          ³ cCondPag: Condição de pagamento que é obrigatório na OS.     º±±
±±º          ³ cNumLoj: Número do orçamento responsável pela OS.            º±±
±±º          ³ aOSInfo: N produtos sendo:                                   º±±
±±º          ³          aOSInfo[n,1]: Código do produto.                    º±±
±±º          ³          aOSInfo[n,2]: Número de série do produto.           º±±
±±º          ³          aOSInfo[n,3]: Código do serviço a ser executado.    º±±
±±º          ³          aOSInfo[n,4]: Código do contato que receberá o      º±±
±±º          ³                        serviço.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Se a OS foi criada ou não.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA                                                    	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCriaOS( cNumOS, cCliente, cLoja, cCondPag, cNumLoj, aOSInfo, cErro )
	Local aCab			:= {}
	Local aItens		:= {}
	Local aItem			:= {}	
	Local nCount		:= 0
	Local lRetorno		:= .F.
	Private lMsErroAuto	:= .F.
	
	aCab :=	 {										;
				{ "AB6_CODCLI"	, cCliente	, Nil }	,;
				{ "AB6_LOJA"	, cLoja		, Nil }	,;
				{ "AB6_EMISSA"	, Date()	, Nil }	,;
				{ "AB6_ATEND" 	, cUserName	, Nil }	,;
				{ "AB6_CONPAG"	, cCondPag	, Nil }	,;
				{ "AB6_HORA"  	, Time()	, Nil }	,;
				{ "AB6_NUMLOJ"	, cNumLoj	, Nil }	;
			}
					
	For nCount := 1 To Len( aOSInfo )
		aItem	:=	{													;
						{"AB7_ITEM"		, StrZero( nCount, 2 )	, Nil }	,;
						{"AB7_TIPO"		, "1"					, Nil }	,;
						{"AB7_CODPRO"	, aOSInfo[nCount][1]	, Nil }	,;
						{"AB7_NUMSER"	, aOSInfo[nCount][2]	, Nil }	,;
						{"AB7_CODPRB"	, aOSInfo[nCount][3]	, Nil }	,;
						{"AB7_CODCON"	, aOSInfo[nCount][4]	, Nil }	;						
					}
		aAdd( aItens, aItem )
	Next

	TECA450(,aCab,aItens,,3)
	
	If !lMsErroAuto
		cNumOS := AB6->AB6_NUMOS
		lRetorno := .T.
		ConfirmSX8()
	Else
		RollBackSx8()
		// Todo: Retirar, pois está sendo usando para informações de Debug
		MostraErro()
		cErro := MemoRead(NomeAutoLog())
	EndIf	
	
Return lRetorno         

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDProIntVe³ Autor ³ Vendas Clientes       ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina chama metodo para processar integracao de venda        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDProIntVe()
	
Local lGerInt    := SuperGetMv("MV_LJGRINT",.F.,.F.) // se tem integracao ou nao

If lGerInt
	
	FTVDAdicInt(oIntVenda)
	
	oIntVenda:Gerar() 
	oIntVenda:Finalizar()
	oIntVenda := Nil
EndIf
	
Return(NIL)       

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDAdicInt ³ Autor ³ Vendas Clientes       ³ Data ³ 28/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Buscar os creditos utilizado na venda (SE1) para integracao   ³±±
±±³			 ³Buscar os itens cancelados da venda (SLX) para integracao   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJXFUNC	                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDAdicInt(oIntegracao)
	
Local aArea		:= {}							//Guarda a area atual
Local aAreaSE1 	:= {}							//Guarda a area do SE1
Local aAreaSLX 	:= {}							//Guarda a area do SLX
Local cChave 	:= ""							//Chave

aArea 		:= GetArea()
aAreaSE1 	:= SE1->(GetArea())
aAreaSLX 	:= SLX->(GetArea())	

//Creditos utilizados na venda
cChave := xFilial("SE1") + SL1->L1_SERIE + SL1->L1_DOC

DbSelectArea("SE1")

DbSetOrder(1)	//E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO

If DbSeek(cChave)
	
	While !Eof() .AND. (cChave) == (SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM)
		If AllTrim(SE1->E1_TIPO) == "CR"
			oIntegracao:Inserir("SE1", xFilial("SE1") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO, "1", "3")		
		EndIf
		SE1->(DbSkip())
	End   	
EndIf

//Itens cancelados na venda
cChave := xFilial("SLX") + SL1->L1_PDV + SL1->L1_DOC + SL1->L1_SERIE

DbSelectArea("SLX")

DbSetOrder(1)	//LX_FILIAL + LX_PDV + LX_CUPOM + LX_SERIE + LX_ITEM + LX_HORA

If DbSeek(cChave)
	
	While !Eof() .AND. (cChave) == (SLX->LX_FILIAL + SLX->LX_PDV + SLX->LX_CUPOM + SLX->LX_SERIE)
		If AllTrim(SLX->LX_TPCANC) == "I"
			oIntegracao:Inserir("SLX", xFilial("SLX") + SLX->LX_PDV + SLX->LX_CUPOM + SLX->LX_SERIE + SLX->LX_ITEM + SLX->LX_HORA, "1", "3")		
		EndIf
		SLX->(DbSkip())
	End   	
EndIf

RestArea(aArea)	
RestArea(aAreaSE1)
RestArea(aAreaSLX)
	
Return(NIL)       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDFilSX5ºAutor  ³ Vendas CRM	 	 º Data ³  03/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao criada para quando Tabela "01" do SX5 for exclusiva,º±±
±±º          ³ porem a SX5 compartilhada, centraliza Ponto de Entrada.	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ 				                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function FTVDFilSX5()

Local aArea 		:= GetArea()
Local cFilSx5		:= xFilial("SX5")			// SX5
Local __lChgX5FIL   := ExistBlock("CHGX5FIL")	// Ponto de Entrada

If __lChgX5FIL
	cFilSx5 := ExecBlock("CHGX5FIL",.F.,.F.)
EndIf

RestArea(aArea) 

Return cFilSx5

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FTVDItDedIcm³ Autor ³ Vendas Clientes       ³ Data ³ 13/07/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o valor total da dedução de ICMS dos itens.		    ³±±
±±³			 ³															   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FTVD701C                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDItDedIcm()

Local nX := 0
Local nVlrDedIcm := 0

If Type("aCols") == "A" .And. MaFisFound("NF")
	For nX := 1 To Len(aCols)
		If !aCols[nX][Len(aCols[nX])]
			nVlrDedIcm += MaFisRet(nX,"IT_DEDICM")
		EndIf		
	Next nX
Else 
	nVlrDedIcm := 0
EndIf

Return (nVlrDedIcm)

//--------------------------------------------------------
/*/{Protheus.doc} FTVDRetPes()
Retornar o Peso Liquido e o Peso Bruto quando venda feita pelo Venda Direta
@param nPesLiq		Guardar e acumular o peso liquido da venda
@param nPesBrut		Guardar e acumular o peso bruto da venda

@author  Varejo
@version P11
@since   09/03/2015
@return	 nPesLiq(Peso liquido dos produtos) nPesBrut(Peso bruto dos produtos) 
/*/
//--------------------------------------------------------
Function FTVDRetPes(nPesLiq, nPesBrut)

Local 	aArea		:= GetArea()	// Guarda area atual
Local 	aAreaSL2	:= SL2->(GetArea())		// Guarda area atual

Default nPesLiq		:= 0        		// Guarda o peso liquido total da venda
Default nPesBrut	:= 0				// Guarda o peso bruto total da venda

// Posiciona o SL2
SL2->( DbSetOrder( 1 ) )
If SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )						
	Do While !SL2->(Eof()) .AND. Alltrim(SL2->L2_NUM) == Alltrim(SL1->L1_NUM)
		// Procura pelo produto para pegar os pesos
		dbSelectArea("SB1")
		If SB1->(MsSeek( xFilial("SB1") + SL2->L2_PRODUTO ))
			nPesLiq  += (SB1->B1_PESO * SL2->L2_QUANT)
			nPesBrut += (SB1->B1_PESBRU * SL2->L2_QUANT)
		Endif			   
		dbSelectArea("SL2")		
		SL2->(DbSkip())
	Enddo
EndIf	

RestArea(aArea)
RestArea(aAreaSL2)

Return Nil
