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
#DEFINE __DOCTEF   	17		 //Num. Documento TEF
#DEFINE __FORMATEF	"CC;CD" //Formas de pagamento que utilizam operação TEF para validação

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este Log e um recurso a ser habilitado pelo departamento de desenvolvimento para averigua-³
//³cao de possiveis problemas de transacoes TEF.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE LOG_TEF LjLogTef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Defines utilizados para tratar o Array de Totais      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE __VALMERC 1
#DEFINE __DESCONT 2
#DEFINE __VALACRS 3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Defines utilizados para EventViewer |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE IDEVENT "050"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Defines utilizados para distiguir geracao de guia de despacho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE GDP_NO			"0" 	//Nao sera gerada guia de despacho.Quando a venda não tem item reservado com entrega do tipo 3 - Release 11.5 -  Chile - F2CHI
#DEFINE GDP_PARCIAL    	"1"		//Sera gerada guia de despacho parcial.Quando a venda possui pelo menos um item reservado com entrega do tipo 3 - Release 11.5 -  Chile - F2CHI
#DEFINE GDP_TOTAL		"2"		//Sera gerada guia de despacho total.Quando todos os itens da venda estao reservados e com entrega do tipo 3 - Release 11.5 -  Chile - F2CHI


STATIC cClientDir           					// Pasta de instalacao do Remote
STATIC lRemoteType := GetRemoteType() <> -1		// Verifica a origem (Front ou Venda Assistida)
STATIC lArqLog				                    // Verifica se o arquivo de log ja' foi criado
STATIC lLogHabilitado							// Verifica se o log esta' habilitado
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada no SELF-LIQUIDATE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STATIC aPremio		:= {}  				   							// Array com os premios resgatados pelo cliente				
STATIC oIntVenda   	:= Nil                        					// Responsavel por integrar venda
Static lR5			:= GetRpoRelease("R5")							// Indica se o release e 11.5
Static lR6          := GetRpoRelease("R6") .AND. cPaisLoc == "AUS" // Release 11.6 e pais Australia
Static nDecArred    := 0											// Variavel com decimal usado para arredondamento 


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
Function LjGrvTudo( _lScreen	,lFinanceiro	,nNccUsada	,aNccItens	,;
                    nNccGerada	,aImpCheque		,nMoedaCor	,aRecSE1	,;
                    aVlrAcres	,aSL1			,aSL2		,cDoc		,;
                    lVendaCup	,nNumItens		,nFrete		,nSeguro	,;
                    nDespesa	,cLQFrete		,aAcrFin	,lPedFin 	,;
                    cCgcCli		,cNomeCli		,lNfManual	,lExistNF   ,;
                    cDescErro   ,cEspecNf		,cDocFo		,aBreakNota ,;
                    aNewNCC		,cTpGeraGdp		,nOpc)
                    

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
Local cMV_TPNRNFS	:= LjTpNrNFS()							// Retorno do parametro MV_TPNRNFS, utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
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
Local cTextoErro	:= ""									// Texto do Error.log no tratamento Two Fase Commit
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
Local cMV_CLIPAD    := SuperGetMV("MV_CLIPAD") 				// Cliente padrao
Local cMV_LOJAPAD   := SuperGetMV("MV_LOJAPAD") 			// Loja do cliente padrao
Local oLJCLocker := If( FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILVLO",,"2" ) == "1", LJCGlobalLocker():New(), )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Paises:Chile/Colombia - F1CHI		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCFolLocR5	:=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL"
					    
Local cSigEspFo	:= ""										//Sigla da especie de documento fiscal escolhida no inicio da venda.
Local l2SPdvChi	:= .F.										//Indica se trata-se de uma venda gravada como nota (L1_IMPRIME=S2) no PDV.Se sim, nao passar pelo LjxDNota para manter o L1_DOC e L1_SERIE provenientes do PDV
Local aBreakTmp := {}										//Notas geradas a partir da venda, quando o numero de itens venda exceder o limite e a nota original for divida em mais de uma - Release 11.5 - Controle de Formularios							
Local cNumOrcPai:= Iif(!lScreen,SL1->L1_ORCRES,M->LQ_NUM) //Numero do orcamento pai

Private nDecimais 	:= 2									// Verifica a qtde de casas decimais da moeda do orcamento
Private cEspecie  	:= ""									// Cupom fiscal ou NF
Private cSerie    	:= Space(nTamSerie)						// Serie

If cPaisLoc <> "BRA"
	Private lAnulaSF3 := .F.
EndIf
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
DEFAULT cNomeCli	:= ""
DEFAULT cCgcCli		:= ""
DEFAULT lNfManual	:= .F.
DEFAULT cEspecNf    := Nil                                  //Especie do documento
DEFAULT aNewNCC		:= {}									//Array com as Notas de Créditos informadas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Paises:Chile/Colombia - F1CHI 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT cDocFo		:= ""									//Numero de Nota definida pelo usuário no inicio da venda
DEFAULT aBreakNota	:= {}									//Notas geradas a partir da venda, quando o numero de itens venda exceder o limite e a nota original for divida em mais de uma
DEFAULT	cTpGeraGdp	:= GDP_NO
DEFAULT nOpc		:= 3


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Instacia Integracao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGerInt
	oIntVenda := LJCAdapXMLEnvVenda():New()
EndIf

If SLG->(FieldPos("LG_IMPCUFA")) > 0  
	lImpTicFat := LjGetStation("LG_IMPCUFA")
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
	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Chile - F2CHI     ³
//³Verificar no orcamento PAI como 	³
//³sera gerada a Guia de Despacho,  ³
//³de acordo com o tipo de entrega 	³
//³de cada item da venda.          	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCFolLocR5 .AND. cPaisLoc == "CHI"
	cTpGeraGdp := Lj7ChkGdp(cNumOrcPai,!lScreen)	
	nCheck := 2
Else
	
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
		cSerie  := LjGetStation("LG_SERIE")
	Else 
		cSerie  := If(Empty(SL1->L1_SERIE),SL1->L1_SERPED,SL1->L1_SERIE)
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
	Else		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Controle de Formularios ³
		//³Paises:Chile/Colombia - F1CHI		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCFolLocR5
			If lScreen  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso a venda esteja sendo finalizada via tela (SIGALOJA).              ³
				//³Se o usuario escolheu o formulario no inicio da venda, 			      ³
				//³obter a respectiva serie para que seja validada pela funcao LJXDNOTA.  ³
				//³Senao, manter a serie default do parametro MV_LOJANF.                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If LjGRecFo() > 0
					nRecnoSFP := LjGRecFo()
					LjxDadosFo(nRecnoSFP,NIL,NIL,NIL,@cSerie)			 
				Else
					cSerie	:= cLojaNF				
				EndIf
			Else				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se a venda estiver sendo finalizada via job (LJGRVBATCH),          ³
				//³sera mantida a serie definida durante a realizacao da venda no PDV,³
				//³sem necessidade de verificacao pela funcao LJXDNOTA (l2sPdvChi=.T.)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				l2SPdvChi := .T.			
				cSerie  := SL1->L1_SERIE				
			EndIf
		Else 
			cSerie	:= cLojaNF
		EndIf
	EndIf
EndIf

If Empty(cSerie) .AND. !lScreen
	LjMsgGrvTudo( lScreen, cNumOrc, STR0001)// "Processo Batch nao pode ser utilizado qdo parametro MV_LOJANF e L1_SERIE estao em branco..."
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
	LjMsgGrvTudo(lScreen, cNumOrc, STR0071 + SL1->L1_NUM + Chr(10) + STR0002 + SL1->L1_CLIENTE + "/" + SL1->L1_LOJA )  //"Orcamento:" "Cliente não encontrado: "
	LjGravaErr()
	Return (.F.)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica Se o Cupom Ja Foi Processado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cNumNota)
	SF2->( DbSetOrder( 1 ) )
	If SF2->( DbSeek( xFilial( "SF2" ) + cNumNota + cSerie ) )
		LjMsgGrvTudo(lScreen, cNumOrc, STR0071 + SL1->L1_NUM + Chr(10) + STR0073 + SL1->L1_DOC + SL1->L1_SERIE )  //"Orcamento:" ### "DOC e SERIE ja existente no SF2: "
		LjGravaErr()
		Return(.F.)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os itens foram gravados corretamente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SL2->( DbSetOrder( 1 ) )
If ! SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
	LjMsgGrvTudo(lScreen, cNumOrc, STR0003 + SL1->L1_NUM )  //"Itens não encontrados no orçamento: "
	LjGravaErr()
	Return (.F.)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza Todas as Consistencias do SL2.            ³
	//³ Caso Haja Algo de Errado, Grava L1_SITUA := "ER". ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lError := .F.
	While SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Procura TES do item (para calculo de impostos)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! SF4->(DbSeek(xFilial("SF4") + SL2->L2_TES))
			LjMsgGrvTudo(lScreen, cNumOrc, STR0071+SL1->L1_NUM+STR0074+SL2->L2_ITEM+Chr(10)+STR0007+SL2->L2_TES)  //"Orcamento:" ### " Item:" ### "Tipo de Entrada/Saída não encontrado: "
			lError := .T.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no B1 Correspondente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! SB1->(DbSeek( xFilial("SB1") + SL2->L2_PRODUTO ))
			LjMsgGrvTudo(lScreen, cNumOrc, STR0071+SL1->L1_NUM+STR0074+SL2->L2_ITEM+Chr(10)+STR0008+SL2->L2_PRODUTO)  //"Orcamento:" ### " Item:" ### "Código de produto não encontrado: "
			lError := .T.
		EndIf
		SL2->(DbSkip())
	End
	If lError        
		LjGravaErr()
		Return(.F.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a variavel nNccGerada > 0 significa que as parcelas do SL4 foram excluidas ³
//³pelo fato de estarem com valor igual a zero. Se a soma das NCCs utilizadas for³
//³igual ao valor da venda, tambem nao gera parcelas no SL4 porque se equivalem  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNccGerada == 0 .AND. ((nNccUsada < SL1->L1_VLRTOT .AND. _lScreen) .OR. (!_lScreen .AND. SL1->L1_CREDITO < SL1->L1_VLRTOT))
	SL4->(DbSetOrder(1))
	If !SL4->(DbSeek(xFilial("SL4") + SL1->L1_NUM))
		LjMsgGrvTudo(lScreen, cNumOrc, STR0004+SL1->L1_NUM) //"Parcelas não encontradas no orçamento: "
		LjGravaErr()
		Return (.F.)
	EndIf
EndIf
If nModulo == 12
	LjGrvLiq()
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
			   	If(SL4->(FieldPos("L4_FORMAID")) > 0,SL4->L4_FORMAID," "),; //ID do Cartao de Credito ou Debito
			   	SL4->L4_NSUTEF,; // NSU da trasacao TEF
			   	SL4->L4_DOCTEF }) // Num. Documento TEF
		         
	If !SAE->(DbSeek(xFilial("SAE")+Left(SL4->L4_ADMINIS,nTamAE_COD))) .AND. AllTrim(SL4->L4_FORMA) $ "FI/CC/CD"
		LjMsgGrvTudo(lScreen, cNumOrc, STR0071+SL1->L1_NUM+Chr(10)+STR0005+AllTrim(SL4->L4_ADMINIS)) //"Orcamento:" ### "Financiadora nao encontrada: "
		LjGravaErr()
		Return (.F.)
	EndIf
	SL4->(DbSkip())
End


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ * o SL1->L1_ESPECIE so retorna "NFM" caso vir do front de notas digitadas manualmente                     ³
//³ * Release 11.5 - Controle de Formularios - O l2SPdvChi retorna T se a venda veio do front-loja			  ³
//³   como NF (L1_IMPRIME = 2S).Neste caso,numero e serie definidos no front loja serao mantidos sem          ³
//³   necessidade de passar pelo LJXDNOTA. 																	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lImpCupFis .AND. AllTrim(SL1->L1_ESPECIE) <> "NFM" .AND. !l2SPdvChi
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica numeracao maxima de itens no caso de NF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cPaisLoc == "BRA"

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
		If Empty(cSerie)
			cSerie    := Space(nTamSerie)
		EndIf
		If !LjxDNota( cSerie  , nCheck   , @lImpCupFis , nQtdeNotas , ;
		              @aNotas , cNumNota , NIL         , NIL        , ;
		              NIL     , NIL      , NIL         , @lVendaCup   )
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
		If Empty(cSerie )
			cSerie    := Space( nTamSerie )
		EndIf
 	    
		If !LjxDNota( cSerie  	, nCheck   	, @lImpCupFis , nQtdeNotas , ;
		              @aNotas 	, cNumNota 	, NIL         , NIL        , ;
		              NIL     	, NIL      	, NIL         , @lVendaCup , ;
		              NIL		,NIL		, cDocFo   )		              
			Return (.F.)	
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Controle de Formularios 		  ³
		//³Validar o controle de formulario informado     ³
		//³no inicio da venda.  						  ³
		//³Paises:Chile/Colombia - F1CHI				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If lCFolLocR5 .AND. !Empty(cDocFo) 
			nRecnoSFP := LjGRecFo()
			LjxDadosFo(nRecnoSFP,NIL,@cSigEspFo) 				
			If !ChkFolCHI(	cFilAnt	, aNotas[1,1], aNotas[1,2], "1|2|3|4",;
							NIL,	.F.)
				Return (.F.)   			
			EndIf		
		EndIf
		
		
        DbSelectArea("SF2")
        DbSetOrder(1)
        cNumNota := aNotas[1,2]
		cNumNota := PadR( cNumNota, nTamF2_DOC )        
        cNumAnt  := cNumNota
        If GetRpoRelease ("R5") .AND. cPaisLoc$"CHI|COL" .AND. Empty(cSerie)
        	cSerie := aNotas[1,1]             
        EndIf                  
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
                    While nI <= nQtdeNotas
	                	AAdd(aNotas,{cSerie,cNumNota})
		               	If nI < nQtdeNotas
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
			If DbSeek( cFilial+"01"+cSerie )
				RecLock("SX5",.F.)
				If Val(X5Descri()) <= Val(cNumNota)
	                REPLACE X5_DESCRI  WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
					REPLACE X5_DESCSPA WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
					REPLACE X5_DESCENG WITH PadR( StrZero(Val(cNumNota)+1,Len(AllTrim(cNumNota))) , nTamDoc )
				EndIf			
				MsUnlock()
			EndIf
		EndIf	
	EndIf
Elseif cPaisLoc == "ARG" .AND. lImpCupFis .AND. lImpTicFat 
     
	cSerie  := Lj7SerArg()                 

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

	If LJ7VerCmd( nRet )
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
If FindFunction("SetAbendLock") .AND. cPaisLoc <> "ARG"
	ConOut("Habilita SetAbendLock - .T.")  
	SetAbendLock(.T.)
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para caso ocorra algum erro durante     ³
//³a transação de gravação seja identificado e tratado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                         
bMTrans := {|| LjGrvTran(	lScreen		, 	cNumOrc		, 	aSL1		, 	aSL2		,;
							lImpCupFis	, 	@aNotas		, 	cNumNota	, 	cSerie		,;
							nMaxItens	, 	aImpsSF2	, 	nTotLiq		, 	nTotImp		,;
							nTotDesc	, 	nBaseDup	, 	nDecimais	, 	nBasePS2	,;
							nValPS2		, 	nBaseCF2	, 	nValCF2		, 	aRecSE1		,;
							aVlrAcres	, 	cMV_TPNRNFS	, 	lFinanceiro	, 	nNccUsada	,;
							aNccItens	,	nNccGerada	,	aReceb		,	aImpCheque	,;
							nMoedaCor	,	nNumItens	,   nFrete	  	,	nSeguro	    ,;
							nDespesa	,	nCheck      ,   cLQFrete    ,   lRetIncSx5  ,;
							aAcrFin		,	lPedFin 	,	cCgcCli   	,	cNomeCli	,;
							lNfManual	,   @cEspecNf 	,   aBreakNota	,	@aNewNCC	,;
							cTpGeraGdp	,	nOpc)}

If InTransaction()
	lRetTran := Eval(bMTrans)	
Else 
	bOldError := ErrorBlock( {|x| LjVerifErro(x,@cTextoErro) } ) // muda code-block de erro
	
	Begin Transaction
	
	Begin Sequence
		lRetTran := Eval(bMTrans)
Recover   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso tenha ocorrido erro a transaçao sera desfeita³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DisarmTransaction()      
	LjGravaLog( lScreen, cNumOrc, 'Ocorreu erro na transacao de gravacao - 1')	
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
	MaFisAtuSF3(1,"S",SF2->(Recno()),"SF2",NIL,NIL,"LOJA701")
	MaFisAtuSF3(2,"S",SF2->(Recno()),"SF2",NIL,NIL,"LOJA701")
	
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


//Função que excluirá fisicamente as temporárias do banco de dados.
If UPPER(Alltrim(TCGetDb()))=="POSTGRES"
	Fa040Drop()
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao utilizada para caso algum registro esteja locado retorne erro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("SetAbendLock") .AND. cPaisLoc <> "ARG"
	ConOut("Desabilita a funcao SetAbendLock - .F.")  
	SetAbendLock(.F.)
EndIf
		
If !lRetTran
	LjGravaLog( lScreen, cNumOrc, 'Ocorreu erro na transacao de gravacao - 2')	
	Return .F.
EndIf

LjGravaLog( lScreen, cNumOrc, '30) END TRANSACTION')

If( FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILVLO",,"2" ) == "1" )
	oLJCLocker:ReleaseLock( "LOJA701AILLock" )
	Sleep(300)
 	If !oLJCLocker:GetLock( "LOJA701AILLock" )
 		If ModType(nModulo) == 'L'
			FinishLoja(.T.)
		EndIf
 		nModulo := 0 // Impede que o final rode o FinishLoja novamente.
 		DbCloseAll() // Fecha todas as tabela para que a carga possa ser efetuada.
		Final(STR0152) // "O sistema será encerrado, pois foi solicitado a carga de dados nesse terminal."
	EndIF
Endif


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
±±³Fun‡„o    ³ljNota    ³ Autor ³  Vendas Clientes      ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Selecao do numero e serie da nota fiscal                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJXFUNC                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjNota(cSerie, cNumNota,lRetIncSx5)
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
Local cFilSx5		:= If(FindFunction("LjFilSX5"),LjFilSX5(),xFilial("SX5"))  // Retorna Filial SX5		
Local __lChgX5FIL   := ExistBlock("CHGX5FIL")				// Ponto de Entrada
Local nTamDoc       := TamSX3("L1_DOC")[1]                 // Tamanho do campo L1_DOC

DEFAULT lRetIncSx5  := .F.									// Verifica se o SX5 ja foi gravado com o numero da NF atual
If __lChgX5FIL
	cFilSx5 := ExecBlock("CHGX5FIL",.F.,.F.)
EndIf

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
	ON DBLCLICK (LjGetNota(oQual:nAt,@aSerNF),oQual:Refresh()) NOSCROLL
	
	oQual:SetArray(aSerNF)
	oQual:bLine := { || {aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2]}}
	
	DEFINE SBUTTON FROM 51,078 TYPE 1 ACTION (lRetorno := .T.,If(LjAtuNota(@cSerie,@cNumnota,oQual,@aSerNf),;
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
			ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0014+" - "+cSerie)     // "Filial " ### ". " "Tabela de Series (01) nao encontrada no SX5"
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
				ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0015+cSerie)    // "Filial " ### ". " "Registro travado no SX5, Tabela 01, Serie "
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

lRet  := LjValNota(cSerie,cNumNota)

Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ LjGetNota³ Autor ³ Vendas Clientes       ³ Data ³ 19/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Da get no numero da nota fiscal e na serie                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGetNota(nIt, aSerNF)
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
±±³Fun‡Æo    ³LjAtuNota ³ Autor ³ Vendas Clientes       ³ Data ³ 18/08/99 ³±±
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
Function LjAtuNota( cSerie , cNumNota , oQual , aSerNf )
Local cNumSX5
Local cNota
Local nRecSF2   := SF2->(Recno())
Local nOrderSF2 := SF2->(IndexOrd())
Local nTamDoc   := TamSX3("L1_DOC")[1]                 // Tamanho do campo L1_DOC
Local cFilSx5	:= If(FindFunction("LjFilSX5"),LjFilSX5(),xFilial("SX5"))  // Retorna Filial SX5		

If !LjValNota(aSerNf[oQual:nAT,1],aSerNf[oQual:nAT,2])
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
±±³Fun‡„o    ³ LjValNota³ Autor ³ Vendas Clientes       ³ Data ³ 19/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida nota informada                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjValNota(cSerie, cNumNota)
Local lRet 		  := .T.
Local lNotaManual := .F.
Local nRecSL1     := SL1->(Recno())
Local nOrderSL1   := SL1->(IndexOrd())
Local nRecSF2     := SF2->(Recno())
Local nOrderSF2   := SF2->(IndexOrd())
Local nRecSF1     := SF1->(Recno())
Local nOrderSF1   := SF1->(IndexOrd())
Local cContNF     := SuperGetMV("MV_CONTNF",,"I")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios ³
//³Paises:Chile/Colombia - F1CHI		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCFolLocR5	:=	GetRpoRelease ("R5") .AND. ;
					SuperGetMv("MV_CTRLFOL",,.F.) .AND. ;
					cPaisLoc$"CHI|COL" .AND.;
					!lFiscal
					
cSerie 		:= Padr(cSerie,TamSx3("L1_SERIE")[1])
cNumNota	:= Padr(cNumNota,TamSx3("L1_DOC")[1])

If Empty(cNumNota)
	Help(" ",1,"LJ010NOTA")
	Return .F.
EndIf

SL1->(DbSetOrder(2))
SF2->(DbSetOrder(1))
SF1->(DbSetOrder(1))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Controle de Formularios      				                  ³
//³Quando for modulo FRONTLOJA, caso o numero de documento                    ³
//³ja existir na tabela SL1 mas o registro estiver com L1_SITUA == "00"       ³
//³indicando que a venda nao foi encerrada com sucesso, o numero da nota sera ³
//³considerado valido.                                                        ³
//³Paises : Chile/Colombia - F1CHI                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCFolLocR5 .AND. nModulo == 23 
	If SL1->(DbSeek(xFilial("SL1")+cSerie+cNumNota))
		If SL1->L1_SITUA == "00" //Venda Efetuada com sucesso 
			lScreen := If(Type("lScreen") == "L",lScreen,.T.)
			If lScreen		
				Help(" ",1,"LJ010NOTA")
			Else
				ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0017+cNumNota+"/"+cSerie)  // "Filial " ### ". " "Numero de nota ja utilizado. Nota/Serie: "
			EndIf			
			lRet := .F.
		EndIf	
	EndIf	
	
Else

	If SL1->(DbSeek(xFilial("SL1")+cSerie+cNumNota)) .OR. SF2->(DbSeek(xFilial("SF2")+cNumNota+cSerie))
		lScreen := If(Type("lScreen") == "L",lScreen,.T.)
		If lScreen		
			Help(" ",1,"LJ010NOTA")
		Else
			ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0017+cNumNota+"/"+cSerie)  // "Filial " ### ". " "Numero de nota ja utilizado. Nota/Serie: "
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
				ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0017+cNumNota+"/"+cSerie)  // "Filial " ### ". " "Numero de nota ja utilizado. Nota/Serie: "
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
		 ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0101+cNumNota+"/"+cSerie+STR0102)  // "Filial " ### ". " "Numeracao: "###" nao autorizada por resolucao. Entre em contato com a SAT."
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
±±³Fun‡…o    ³ LjGrvSF2 ³ Autor ³ Vendas Clientes       ³ Data ³ 19/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Fecha uma determinada Nota Fiscal                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ LjGrvSF2(ExpL1, ExpL2, ExpC3, ExpC4, ExpA5, ExpN6, ExpN7,  ³±±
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
Function LjGrvSF2(	lFim	,	lImpCupFis	,	cNumNota	,	cFirst	,;
					aImpsSF2,	nTotLiq		,	nTotImp		,	cSerie	,;
					nTotDesc,	nBaseDup	,	nBasePS2	,   nValPS2	,;
					nBaseCF2,	nValCF2		,	lScreen		,	aTotais ,;
					lRetIncSx5, cCgcCli   	,	lNfManual	, 	nBaseRed  )
					
Local nCount     	:= 0										// Usada em lacos For..Next
Local nPosSign 		:= 0										// Posicao do sinal dentro da string
Local cTiposDoc 	:= AllTrim( SuperGetMv( 'MV_ESPECIE' ) )	// Tipos de documento (busca no param. MV_ESPECIE)
Local cEspecie  	:= SPACE(5)									// Especie do Documento
Local cMV_TPNRNFS	:= LjTpNrNFS()								// Retorno do parametro MV_TPNRNFS, utilizado pela Sx5NumNota() de onde serah controlado o numero da NF  1=SX5  2=SXE/SXF  3=SD9
Local aRelImp      	:= MaFisRelImp("MT100",{ "SF2" })      		// Array com os impostos calculados
Local nScanCpo		:= 0										// Busca o campo referente a gravacao do PIS
Local nVlrDescFin   := 0										// Valor do Desconto financeiro
Local lCondNeg		:= .F.										// Verifica se eh condicao negociada
Local nPerDescFin   := 0                                  		// Valor do desconto financeiro
Local cCondPgto		:= ""										// condição de pagamento
Local lSelNota		:= .F.										// Verifica seleção de NF
Local nPerAcrsFin   := 0                                        // Percentual de Acrescimo financeiro                    
Local nVlrAcrsFin   := 0                                        // Valor de Acreximo financeiro                          
Local cF2Ecf		:= ""
Local cPadrao		:= "700"                                    // Codigo Padrao
Local lPadrao  		:= VerPadrao(cPadrao)						// verifica padrao
Local nHdlPrv  		:= 0										// Contabilizacao
Local nTotal   		:= 0										// Contabilizacao
Local cArquivo 		:= ""										// Contabilizacao
Local lAglutina 	:= .T.										// Contabilizacao
Local lContrFol     := .F.										// Controle de formularios
Local aDados		:= Array(6)									// Array auxiliar utilizado no controle de faturas
Local nTamCodCTR	:=  0 							       		// Tamanho do Campo Codigo de Controle
Local lFisLivro 	:= (SuperGetMV("MV_LJLVFIS",,1) == 2)		// Utiliza novo conceito para geracao do SF3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacoes³
//³Paises:Chile/Colombia-F1CHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLocR5 := cPaisLoc $ "CHI|COL" .AND. GetRpoRelease("R5")

DEFAULT nBasePS2 	:= 0   										//Base de calculo do PIS
DEFAULT nValPS2 	:= 0       									//Valor do PIS
DEFAULT nBaseCF2	:= 0      									//Base de calculo do COFINS
DEFAULT nValCF2		:= 0    									//Valor do COFINS
DEFAULT lScreen		:= .T.										//Venda Assistida ou Job de Integracao Front
DEFAULT aTotais		:= {0, 0, 0}								//F2_VALMERC, F2_DESCONT, F2_VALACRS
DEFAULT lRetIncSx5  :=.F.  										// Verifica se já atualizou o SX5
DEFAULT cCGCCli		:= ""										//CGC/NIT do cliente
DEFAULT lNfManual	:= .F.										//Indica se a nota foi gerada manualmente (Bolivia)
DEFAULT nBaseRed 	:= 0                                        //Valor da base reduzida

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve ser realizado o controle de faturas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lContrFol	:=	SF1->(FieldPos("F1_NUMAUT"))  > 0 .AND. SF1->(FieldPos("F1_CODCTR")) > 0 .AND.;
				SF2->(FieldPos("F2_NUMAUT"))  > 0 .AND. SF2->(FieldPos("F2_CODCTR")) > 0 .AND.;
				SF2->(FieldPos("F2_LIMEMIS")) > 0 .AND. SF3->(FieldPos("F3_NUMAUT")) > 0 .AND.;
				SF3->(FieldPos("F3_CODCTR"))  > 0 .AND. GetNewPar("MV_CTRLFOL",.F.)
                         
If SF2->(FieldPos("F2_CODCTR")) > 0
	nTamCodCTR	:=  TamSx3("F2_CODCTR")[1]        		
Endif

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

If lImpCupFis .AND. Empty(cF2Ecf)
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
REPLACE SF2->F2_HORA	WITH SubStr(Time(),1,5)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Originarios do SL1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
REPLACE SF2->F2_SERIE	WITH SL1->L1_SERIE
REPLACE SF2->F2_PDV		WITH SL1->L1_PDV
REPLACE SF2->F2_CLIENTE	WITH SL1->L1_CLIENTE
REPLACE SF2->F2_LOJA	WITH SL1->L1_LOJA
REPLACE SF2->F2_COND	WITH SL1->L1_CONDPG
REPLACE SF2->F2_DUPL	WITH cFirst
REPLACE SF2->F2_EMISSAO	WITH SL1->L1_EMISNF
REPLACE SF2->F2_VEND1	WITH SL1->L1_VEND
REPLACE SF2->F2_PLIQUI	WITH SL1->L1_PLIQUI
REPLACE SF2->F2_PBRUTO	WITH SL1->L1_PBRUTO
REPLACE SF2->F2_TRANSP	WITH SL1->L1_TRANSP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Originarios do SA1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
REPLACE SF2->F2_EST		WITH SA1->A1_EST
REPLACE SF2->F2_TIPOCLI	WITH SA1->A1_TIPO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Originarios da MaFisRet ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"

	REPLACE SF2->F2_VALICM	WITH MaFisRet(Nil, "NF_VALICM")
	REPLACE SF2->F2_VALIPI	WITH MaFisRet(Nil, "NF_VALIPI")
	REPLACE SF2->F2_BASEIPI	WITH MaFisRet(Nil, "NF_BASEIPI")
	REPLACE SF2->F2_BASEISS	WITH MaFisRet(Nil, "NF_BASEISS")
	REPLACE SF2->F2_VALISS	WITH MaFisRet(Nil, "NF_VALISS")
	REPLACE SF2->F2_ICMSRET	WITH MaFisRet(Nil, "NF_VALSOL")
	REPLACE SF2->F2_BRICMS	WITH MaFisRet(Nil, "NF_BASESOL")
	REPLACE SF2->F2_VALPIS 	WITH MaFisRet(Nil, "NF_VALPIS")
	REPLACE SF2->F2_VALCSLL	WITH MaFisRet(Nil, "NF_VALCSL")
	REPLACE SF2->F2_VALCOFI	WITH MaFisRet(Nil, "NF_VALCOF")
	REPLACE SF2->F2_VALIRRF	WITH MaFisRet(Nil, "NF_VALIRR") //IRRF
	REPLACE SF2->F2_FRETE 	With MaFisRet(Nil, "NF_FRETE")
	REPLACE SF2->F2_SEGURO 	With MaFisRet(Nil, "NF_SEGURO")
	REPLACE SF2->F2_DESPESA With MaFisRet(Nil, "NF_DESPESA")

	If nBaseRed > 0
   		REPLACE SF2->F2_BASEICM	WITH nBaseRed
	Else
   		REPLACE SF2->F2_BASEICM	WITH MaFisRet(Nil, "NF_BASEICM")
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo de controle de faturas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContrFol

	aDados := Array(6)

	aDados[1] := SF2->F2_SERIE
	aDados[2] := SF2->F2_ESPECIE
	aDados[3] := SF2->F2_DOC  
	
	If Empty(cCGCCli)
		If Alltrim(aDados[2]) $ "NDI/NCP"
			aDados[4] := GetAdvFVal("SA2","A2_CGC",xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA,1,"")
		Else
			aDados[4] := GetAdvFVal("SA1","A1_CGC",xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA,1,"")
		Endif
	Else
		aDados[4] := cCGCCli
	EndIf  
	
	aDados[5] := DtoS(SF2->F2_EMISSAO)  
	
	If nMoedaCor <> 1 .AND. cPaisLoc == "BOL"
		aDados[6] := Round(xMoeda(SL1->L1_VALBRUT,nMoedaCor,1,SF2->F2_EMISSAO),0)
	Else
		aDados[6] := Round(SL1->L1_VALBRUT,0)		
	EndIf
	
	aRetCF := RetCF(aDados)
	
	REPLACE SF2->F2_NUMAUT	WITH aRetCF[1]	//Numero de Autorizacao
	
	If lNfManual
		If SF2->(FieldPos("F2_MANUAL")) > 0
			REPLACE SF2->F2_MANUAL WITH "1"
		EndIf
		REPLACE SF2->F2_CODCTR	WITH  Replicate("0", nTamCodCTR )		//Codigo de Controle
	Else
		If SF2->(FieldPos("F2_MANUAL")) > 0
			REPLACE SF2->F2_MANUAL WITH "2"
		EndIf
		REPLACE SF2->F2_CODCTR	WITH aRetCF[2]	//Codigo de Controle
	EndIf 
	
	REPLACE SF2->F2_LIMEMIS	WITH aRetCF[3]	//Data Limite de Emisao

Endif
 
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
	REPLACE SF2->F2_VALMERC	WITH A410Arred(aTotais[__VALMERC]	, "F2_VALMERC")
	REPLACE SF2->F2_VALBRUT	WITH MafisRet(Nil, "NF_TOTAL")
	REPLACE SF2->F2_VALFAT	WITH MafisRet(Nil, "NF_TOTAL")
	nBaseDup += MaFisRet(Nil, "NF_BASEDUP")
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Localizacoes                         ³
	//³Obter o total de acrescimos da venda ja registrados ³
	//³na tabela SD2 no campo D2_VALACRS.                  ³
	//³                                                    ³
	//³Paises:CHILE, COLOMBIA - F1CHI                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lLocR5 
		nVlrAcrsFin	:= LjVlAcrFin() 
		If nPerDescFin > 0  
			nVlrDescFin := A410Arred((MafisRet(Nil, "NF_TOTAL")* nPerDescFin)/100,"F2_VALACRS",nMoedaCor)
		EndIf
	EndIf 
			
	If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
		REPLACE SF2->F2_DESCONT	WITH xMoeda(nTotDesc,nMoedaCor,1,SF2->F2_EMISSAO)
	Else
		REPLACE SF2->F2_DESCONT	WITH nTotDesc
	EndIf
	REPLACE SF2->F2_VALMERC	WITH nTotLiq	
	

	If lLocR5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Localizacoes   ³
		//³Subtrair desconto financeiro  ³
		//³Paises:CHILE, COLOMBIA - F1CHI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		REPLACE SF2->F2_VALBRUT	WITH nTotLiq + nTotImp + nVlrAcrsFin - nVlrDescFin
		REPLACE SF2->F2_VALFAT	WITH nTotLiq + nTotImp + nVlrAcrsFin - nVlrDescFin 						
	Else
		REPLACE SF2->F2_VALBRUT	WITH nTotLiq + nTotImp + nVlrAcrsFin 
		REPLACE SF2->F2_VALFAT	WITH nTotLiq + nTotImp + nVlrAcrsFin 		
	Endif
	nBaseDup += nTotLiq + nTotImp

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao dos Impostos - Localizacoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	REPLACE SF2->F2_TIPODOC	WITH "01" 
	If cPaisLoc == "BOL"
		REPLACE SF2->F2_MOEDA	WITH 1
		REPLACE SF2->F2_TXMOEDA	WITH 1
	Else
		REPLACE SF2->F2_MOEDA	WITH SL1->L1_MOEDA
		REPLACE SF2->F2_TXMOEDA	WITH SL1->L1_TXMOEDA
	EndIf
	If !Empty(aImpsSF2)
		AEval(aImpsSF2, {|x,y| SF2->(FieldPut(FieldPos(aImpsSF2[y][01]),aImpsSF2[y][02]))})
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
	While !lFim .AND. cMV_TPNRNFS <> "3"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Campo que recebe numero da nota vinculada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		REPLACE SF2->F2_NEXTDOC WITH StrZero(Val(cNumNota)+1,Len(cNumNota))
		If lRetIncSX5
		   lSelNota  := .T.
		Else   
		   lSelNota  := ljNota(SL1->L1_SERIE,@cNumNota,lRetIncSx5)
		EndIf  
		If lSelNota

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera SF3 OnLine³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFisLivro
				MaFisAtuSF3(1,"S",SF2->(Recno()),"SF2",NIL,NIL,"LOJA701")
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
						SA1->A1_TIPO	,Nil			,Nil	,.F.	,;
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
±±³Fun‡„o    ³LjGrvBatch³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava em processo batch o com base no SL1, SL2, SL4.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Front Loja / Siga Loja                                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljGrvBatch( cEmp, cFilTrab , cIntervalo )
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
Local lLJ7051		:= FindFunction("U_LJ7051")	//Verifica se a funcao LJ7051 esta compilada 
Local lExProc 		:= .T.				// Controla o while do Killapp 
Local lMultFil 		:= .F.				// Verifica se e' passado mais de uma filial no parametro
Local lCriouAmb		:= .F.				// Verifica se o PREPARE ENVIRONMENT foi executado
Local nSleep		:= 0				// Utilizado para atribuicao na variavel nIntervalo 	
Local aAreaSL1		:= {}				// Guarda a Area do SL1
Local nRecSL1		:= 0				// Guarda o Recno do SL1
Local lGerInt 		:= .F.            	// Verifica se a integracao esta habilitada
Local aRecFail		:= {}				// Registros que nao conseguiram ser travados
Local oLJCLocker 	:= Nil
Local lLj7064       := ExistBlock("LJ7064") // Verifica se existe o ponto de entrada LJ7064
Local lR5 			:= GetRpoRelease("R5") // Verifica Release 11.5
Local nOpcProc		:= 0				// Opcao de processamento
Local lLstPresAt	:= .F.              ///SuperGetMV("MV_LJLSPRE",.F.,.F.) .AND. IIf(FindFunction("LjUpd78Ok"),LjUpd78Ok(),.F.)	//Lista de presente ativa?
Local lMvLjGrvBt	:= .F. 				//Parametro que define se utilizara o indice "14" para priorizar a integracao dos orcamentos com reserva.
DEFAULT cIntervalo  := 30000		// Conteudo do terceiro parametro (Parm3 do mp8srv.ini)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel Private para que caso seja execultada a funcao      ³
//³ via JOB, atribua o valor padrao a nMoedaCor.				 ³
//³ Rotina Utilizada para o Padrao, Lista de Presentes e Localiza³
//³ cao Chile/Colombia.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE nMoedaCor 	:= 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto para envio de mensagem pelo EventViewer ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5
	oEvent := LjcEventIntegracao():New()
EndIf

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
			ConOut("LJGrvBatch: "+STR0075 + cEmp + STR0076 + aFiliais[ nCount ][1])  // "Empresa:" ### " Filial:"
			ConOut("            "+STR0021)  //"Iniciando processo de gravacao batch..."
		
			RPCSetType(3)  // Nao comer licensa
				
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retirado PREPARE ENVARIMEND porque em alguns casos trava o JOB³   
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RPCSETENV(cEmp, aFiliais[ nCount ][1])
				
			lCriouAmb := .T.
			lGerInt := SuperGetMv("MV_LJGRINT",.F.,.F.)
			lLstPresAt:= SuperGetMV("MV_LJLSPRE",.F.,.F.) .AND. IIf(FindFunction("LjUpd78Ok"),LjUpd78Ok(),.F.)
		Endif
		
		If lCriouAmb
			If FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILJLO",,"2" ) == "1"
				oLJCLocker := LJCGlobalLocker():New()
				If !oLJCLocker:GetLock( "LOJXFUNCILLock" )
					Loop
				EndIf
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Todos os arquivos devem ser abertos antes de entrar no Begin Transaction.    ³
		//³Caso exista customizacao, os arquivos devem ser abertos neste PE.            ³
		//³OBS: O ADSSERVER nao permite uso da ChkFile() dentro de um Begin Transaction.³
		//³Em outros ambientes, este problema nao ocorre.                               ³
		//³Retornar um array, por exemplo {"SZ1", "SZ2"}                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("LJGRVOPEN")
			aFiles := ExecBlock("LJGRVOPEN", .F., .F.)
			RPCOpenTables(aFiles)
		EndIf
		                                  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se o parametro for .F. nao utiliza o indice "14" da SL1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                        
		lMvLjGrvBt := SuperGetMv("MV_LJGRVBT",.F.,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Utiliza o indice L1_FILIAL+L1_SITUA+L1_STATUS para priorizar os orcamentos com pedido. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lMvLjGrvBt .AND. AllTrim(SL1->(IndexKey(14))) = "L1_FILIAL+L1_SITUA+L1_STATUS"
			SL1->(DbSetOrder(14)) //L1_FILIAL+L1_SITUA+L1_STATUS
			If !SL1->(DbSeek(xFilial("SL1")+"RX"+"F"))		
				SL1->(DbSetOrder(9))
				SL1->(DbSeek(xFilial("SL1")+"RX"))
			EndIf   
		Else
			SL1->(DbSetOrder(9))
			SL1->(DbSeek(xFilial("SL1")+"RX"))
		EndIf
		                         
		While xFilial("SL1") ==  SL1->L1_FILIAL .AND. SL1->L1_SITUA == "RX" 
		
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
							LjGravaErr()
							ConOut( Chr(13) + Chr(10)+"LJGrvBatch: "+ STR0079 + aFiliais[ nCount ][1] + "."+STR0146+;		// "Filial " #"Registro alocado,Cliente:"
									SL1->L1_CLIENTE+ STR0147 +SL1->L1_LOJA + STR0148) // #" Loja:"# " a venda sera gravada como 'ER'."
						Else
							aRecFail[nPos][2]++
							Conout(Chr(13) + Chr(10)+"LJGrvBatch: "+ STR0079 + aFiliais[ nCount ][1] + "."+STR0146+; // "Filial " #"Registro alocado,Cliente:"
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
			
			nOpcProc := 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento de lista de presentes  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FindFunction("Lj843GrvMv") .AND. lLstPresAt
				nOpcProc := Lj843GrvMv(SL1->L1_NUM)
				//Caso a rotina tenha identificado que existem itens de entrega, alterar a variavel identificadora de reserva
				If nOpcProc == 1
					lTemReserva := .T.
				Endif
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se os itens foram gravados corretamente³
			//³Não grava como reserva, quando Template Otica   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpcProc == 0
				lTemReserva := .F.
				SL2->( DbSetOrder( 1 ) )
				If SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) ) .AND. !HasTemplate("OTC")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe item com Reserva na venda ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					While SL2->L2_FILIAL + SL2->L2_NUM == xFilial( "SL2" ) + SL1->L1_NUM
						If !Empty(SL2->L2_RESERVA) .AND. SL2->L2_ENTREGA <> "2"	//RETIRA
							lTemReserva := .T.
							nOpcProc := 1	//LJ7PEDIDO
							Exit
						Endif
						SL2->(DbSkip())					
					EndDo
				Endif
			Endif		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando orçamento(filho) possui outro orçamento com reserva,     ³
			//³Limpa L1_Status para salvar como venda e não gerar nova reserva.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTemReserva .AND. !Empty(SL1->L1_ORCRES)
				lTemReserva := .F.
				If nOpcProc == 1
					nOpcProc := 2
				Endif
				RecLock("SL1", .F.)
				REPLACE SL1->L1_STATUS WITH ""
				MsUnlock()					
			EndIf

			cEstacao  := SL1->L1_ESTACAO			
			aAreaSL1  := SL1->(GetArea())
			nRecSL1	  := SL1->(Recno())
		
			//Caso nao seja processamento de pedido (entrega) e lista de presentes do tipo credito, processar o LjGrvTudo
			If nOpcProc == 0
				nOpcProc := 2
			Endif
			ConOut("LJGrvBatch: nOpcProc = " + cValToChar(nOpcProc))
			Do Case
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³LJ7PEDIDO  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				Case nOpcProc == 1
					Begin Transaction 
						bOldError := ErrorBlock( {|x| LjVerPedErro(x,lProcessou,aFiliais[nCount][1],nRecSL1) } ) // muda code-block de erro					
						Begin Sequence
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Transforma o orcamento para pedido   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							lProcessou := LJ7Pedido(	{} , 2, NIL, .F.,;
														{} , .T. )
							
							If !lProcessou
								UserException("LJGrvBatch: "+ STR0079+ aFiliais[nCount][1] + ". "+STR0137 )// "Filial " ### ". " "Problemas na geração do Pedido"
							EndIf	
						End Sequence
						ErrorBlock( bOldError )			
					End Transaction
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
				//³LJGRVTUDO  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
				Case nOpcProc == 2
					lProcessou := LjGrvTudo(.F.)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³LJGRVFIN - LISTA DE PRESENTES EXCLUSIVA DE CREDITO  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Case nOpcProc == 3
					//Como o SL1 esta posicionado, basta chamar a funcao de gravacao
					lProcessou := LjGrvFin(.F./*Interface*/,.T./*Gera fin.*/,/*nNccUsada*/,/*aNccItens*/,/*nNccGerada*/,/*aVendedor*/,/*aReceb*/,/*aRecSE1*/,;
						/*nValPIS*/,/*nValCSLL*/,/*Valor COFIN*/,/*nBaseDup*/,/*aImpCheque*/,/*nMoedaCor*/,/*lOriFun*/,.T.,Nil,/*Lista presente de credito*/)

					If lProcessou
						//Alterar o L1_SITUA para OK
						RecLock("SL1",.F.)
						SL1->L1_SITUA := "OK"
						SL1->(MsUnlock())
					Endif
			EndCase
			RestArea(aAreaSL1)
			
			If lProcessou
				If SuperGetMv("MV_LJOFFLN", Nil, .F.) .AND. FindFunction("Lj7AtuInte")
					Lj7AtuInte(Nil, SL1->L1_NUM, SL1->L1_FILIAL, .T.)
				Endif
			
				If !lTemReserva 
					LjProIntVe()
				EndIf
				FRTProcSZ()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de entrada.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lLJ7051
					bOldError := ErrorBlock( {|x| LjVerifErro(x) } ) // muda code-block de erro
					Begin Sequence
						U_LJ7051()
					Recover   
						Conout(STR0132)//"Nao conformidades na execucao do ponto de entrada LJ7051"
					End Sequence
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Restaura rotina de erro anterior³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ErrorBlock( bOldError )
				Endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inclusao de chamada - Especifico Template  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistTemplate("LJ7002")
					ExecTemplate( "LJ7002", .F., .F., { 2, Nil, 2 } )
				EndIf
				If ExistBlock("LJ7002")
					ExecBlock( "LJ7002", .F., .F., { 2, Nil, 2 } )
				EndIf
							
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
				LjxCDelArq( SL1->L1_NUM )
				
				nIntervalo := 0
				nTimes++
				
			Else
			
				LjGravaErr()
				ConOut("LJGrvBatch: "+ STR0079 + aFiliais[ nCount ][1] + ". "+STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
				AADD(aBadRecno, SL1->(Recno()) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Envia msg pelo EventViewer ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lR5
					oEvent:SetMsg(IDEVENT, STR0079 + aFiliais[ nCount ][1] + ". " + STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
					oEvent:Enviar()
				EndIf				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Ponto de entrada que permite verificar o erro gerado no processo de gravacao batch ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lLj7064
					ExecBlock("LJ7064", .F., .F., {SL1->(Recno())})
				EndIf
					
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Utiliza o indice L1_FILIAL+L1_SITUA+L1_STATUS para priorizar os orcamentos com pedido. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If lMvLjGrvBt .AND. AllTrim(SL1->(IndexKey(14))) = "L1_FILIAL+L1_SITUA+L1_STATUS"
				SL1->(DbSetOrder(14)) //L1_FILIAL+L1_SITUA+L1_STATUS
				If !SL1->(DbSeek(xFilial("SL1")+"RX"+"F"))		
					SL1->(DbSetOrder(9))
					SL1->(DbSeek(xFilial("SL1")+"RX"))
				EndIf   
			Else
				SL1->(DbSetOrder(9))
				SL1->(DbSeek(xFilial("SL1")+"RX"))
			EndIf
		End
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄa¿
		//³Checa se a tabela MBZ e função de gravacao de estorno existem na base                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄaÙ
		If AliasInDic("MBZ") .and. FindFunction("Lj601GrPDV") 

			Lj601GrPDV()

		EndIf
			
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
		
		If( FindFunction("LOJA0051") .And. SuperGetMV( "MV_LJILJLO",,"2" ) == "1", oLJCLocker:ReleaseLock( "LOJXFUNCILLock" ),NIL)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processar a transferencia de caixa automatica, se necessario  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If GetNewPar("MV_LJTRANS",.F.)
			If FindFunction("LjVerTrans")
				LjVerTrans()
			Endif
		Endif
		
		If lMultFil
			If lCriouAmb .AND. FindFunction("LJ1415LP")
				LJ1415LP(.T.)
			EndIF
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
		ConOut("LJGrvBatch: "+STR0075 + cEmp + STR0076 + aFiliais[ nCount ][1])  // "Empresa:" ### " Filial:"
		ConOut("            "+STR0018)  //"Processo de gravacao batch ja estava rodando"
		
		lRetValue := .F.
		Exit
	EndIf
	If nCount < LEN( aFiliais )
		nCount := nCount + 1
	Else
		nCount := 1
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Execução da rotina de limpeza para loja Off-line³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCriouAmb .AND. FindFunction("LJ1415LP") .AND. !lMultFil
		Conout ("LJ1415LP - Rotina de Limpeza para Venda Off-Line ")		
		LJ1415LP(.T.)	
	Endif

End 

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
±±³Fun‡„o    ³LjGrvStart³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inicia o processo batch de gravacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Front Loja / Siga Loja                                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrvStart()

StartJob("LjGrvBatch",GetEnvServer(),.F.,cEmpAnt,cFilAnt)

MsgInfo(STR0025)   //"Gravação batch iniciada com sucesso!"

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjGrvEnd	³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Finaliza o processo batch de gravacao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Front Loja / Siga Loja                                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrvEnd()
Local nHandle := fCreate("LJGR"+cEmpAnt+cFilAnt+".FIM")

If nHandle == -1
	MsgAlert(STR0026) //"Não consegui criar o arquivo LJGRV.FIM para finalizar a gravação batch."
	Return (.F.)
EndIf

fWrite(nHandle,STR0027)  //"Finaliza Gravacao Batch"
fClose(nHandle)
ConOut("LJGrvBatch: "+STR0075+cEmpAnt+STR0076+cFilAnt)  // "Empresa:" ### " Filial:"
ConOut("            "+STR0028) //"Recebida solicitacao para finalizar gravacao batch..."
MsgInfo(STR0029) //"Solicitação para finalizar gravacao batch enviada com sucesso ao server!"

Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³LjGrvSB3    ³ Autor ³ Vendas Clientes     ³ Data ³03/07/01    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza demanda ao finalizar a venda.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³LOJA010, LOJA220, FRTA010                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrvSB3()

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
			 + " Funcao: LjGrvSB3" ;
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
±±ºPrograma  ³Lj010ReservaºAutor³ Vendas Clientes    º Data ³  29/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta de estoques por loja.                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj010Reserva()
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
Local lLjPrdRes		:= ExistBlock("LJPRDRES") 
Local lLjPrdResT	:= ExistTemplate("LJPRDRES")//Variavel utilizada por Templates
Local aLjPrdRes		:= {}  	// Retorno do P.E. LJPRDRES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para tratamento do codigo e descricao do produto             ³
//³ Retorno a posicao da aCols que contem o codigo e a descricao do produto       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLjPrdResT
	aLjPrdRes := ExecTemplate("LJPRDRES",.F.,.F.,{nPosCodProd,nPosDescPro} )
	If ValType(aLjPrdRes) == "A" .AND. Len(aLjPrdRes) >= 2
		nPosCodProd	:= aLjPrdRes[1]
		nPosDescPro	:= aLjPrdRes[2]
	EndIf
EndIf

If lLjPrdRes
	aLjPrdRes := ExecBlock("LJPRDRES",.F.,.F.,{nPosCodProd,nPosDescPro} )
	If ValType(aLjPrdRes) == "A" .AND. Len(aLjPrdRes) >= 2
		nPosCodProd	:= aLjPrdRes[1]
		nPosDescPro	:= aLjPrdRes[2]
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
			{|| aEstAux := LjRpcConsulta( AllTrim(SLJ->LJ_RPCSRV), Val(AllTrim(SLJ->LJ_RPCPORT)), AllTrim(SLJ->LJ_RPCENV),;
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
		{|| aRetorno := LjRpcReserva(aReserva) })
		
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
±±ºPrograma  ³LjRpcConsultaºAutor³ Vendas Clientes   º Data ³  06/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a conecao RPC com o servidor para consultar o saldo     º±±
±±º          ³em estoque.                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjRpcConsulta( cRPCServer , nRPCPort , cRPCEnv  , cRPCEmp , ;
                        cRPCFilial , aProdutos, cNomeLoja, aLocal  )

Local aRetorno := {}
Local oServer

ConOut(STR0049+cRPCServer) // "Tentando estabelecer comunicacao com o Server "

oServer := TRPC():New( cRPCEnv )
If oServer:Connect( cRpcServer, nRPCPort )
	oServer:CallProc("RPCSetType", 3 )
	oServer:CallProc("RPCSetEnv", cRPCEmp, cRPCFilial,,,,, {'SB2','SBF','SBE','SDC','SDB','SDA','SB8'})

	ConOut(STR0050+cRPCServer+ STR0051 + AllTrim(cNomeLoja)) // "Conexao estabelecida com o servidor " / " Loja "
	aRetorno := oServer:CallProc("LjRpcEstoque", aProdutos, aLocal )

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
±±ºPrograma  ³LjRpcEstoqueºAutor³ Vendas Clientes    º Data ³  31/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica o saldo em Estoque produto solicitado nos locais   º±±
±±º          ³indicados pelo array aLocal                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³aValores := LjRpcEstoque( aProdutos, aLocal )               º±±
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
Function LjRpcEstoque( aProdutos,aLocal )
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
±±ºPrograma  ³LjRpcReservaºAutor³ Vendas Clientes    º Data ³  20/06/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a(s) reserva(s) na(s) loja(s) selecionada(s)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³LjRpcReserva( aReserva )                                    º±±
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
Function LjRpcReserva( aReserva )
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

				aRetorno := oServer:CallProc("LjRpcIncRes",aOperacao,cNumero,cProduto,cLocal,nReserva,aLote,aHeaderAux,aColsAux,aCliente)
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
±±ºPrograma  ³LjRpcIncRes ºAutor³ Vendas Clientes    º Data ³  17/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a reserva                                               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjRpcIncRes( aOperacao , cNumero , cProduto  , cLocal  , ; 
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
±±ºPrograma  ³LjTipoRes ºAutor  ³ Vendas Clientes    º Data ³  17/07/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o tipo da Reserva.                                   º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjTipoRes()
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
±±ºPrograma  ³LjCancRes ºAutor  ³ Vendas Clientes    º Data ³  17/08/01   º±±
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
Function LjCancRes( aReserva )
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

If ExistBlock( "LJCANCRES" ) .AND. lRet
	ExecBlock( "LJCANCRES" , .F., .F., aReserva )
EndIf

RestArea(aArea)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjConsRes ºAutor  ³ Vendas Clientes    º Data ³  27/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a consulta e ou o cancelamento das reservas em       º±±
±±º          ³outras lojas                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjConsRes()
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
				{|| aReservas := oServer:CallProc("LjRpcConsRes",SA1->A1_CGC)} )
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
		If LjCancRes(aReservas)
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
±±ºPrograma  ³LjRpcConsResºAutor³ Vendas Clientes    º Data ³  28/08/01   º±±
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
Function LjRpcConsRes( cCliente )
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
±±ºPrograma  ³LjChkReservaºAutor³ Vendas Clientes    º Data ³  30/08/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Varre o aCols para verificar quais as reservas foram feitas º±±
±±º          ³em outras lojas e retira-las da venda.                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjChkReserva()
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
		
			aRetorno := oServer:CallProc("LjRpcIncFat", aPedido, aItens)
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
				If lGeraFin .AND. ExistBlock("LJResFin")
					lGeraFin := ExecBlock("LJResFin",.F.,.F.)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gera a movimentação financeira  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lGeraFin 
					aEval( aItens, {|z| nTotMovFin += z[3]*z[4]-z[7] })
					LjIncMovFin("P",nTotMovFin,xNumCaixa(),aPedido[6],aPedido[7])
					oServer:CallProc("LjIncMovFin","R",nTotMovFin,aPedido[5],cNatureza,cNomeLoja)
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
±±ºPrograma  ³LjRpcIncFatºAutor ³ Vendas Clientes    º Data ³  30/08/01   º±±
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
Function LjRpcIncFat(aPedido, aItens)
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
±±ºPrograma  ³LjIncMovFinºAutor ³ Vendas Clientes    º Data ³  05/09/01   º±±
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
Function LjIncMovFin(	cRecPag,	nTotMovFin,	cCaixa,	cNatureza,;
						cNomeLoja)

Local aArea 	:= GetArea()

DbSelectArea("SA6")
DbSetOrder(1)
If DbSeek(xFilial("SA6")+cCaixa)
	DbSelectArea("SE5")
	RecLock("SE5",.T.)
	REPLACE SE5->E5_FILIAL 	WITH xFilial("SE5")
	REPLACE SE5->E5_FILORIG	WITH SE1->( xFilial( "SE1" ) )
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
±±ºPrograma  ³LjVldRes    ºAutor³ Vendas Clientes    º Data ³  04/09/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao do campo L2_RESERVA                         º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjVldRes()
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
If (cPaisLoc$"EUA|POR" .OR. (cPaisLoc == "MEX" .AND. lR5) .OR. lR6) 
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
±±ºPrograma  ³LjRpcQtdRes ºAutor³ Vendas Clientes    º Data ³ 24/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a quantidade reservada.                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjRpcQtdRes( cReserva )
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
±±³Fun‡„o    ³PesqFormPg³ Autor ³ Vendas Clientes       ³ Data ³ 18/09/01 ³±±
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
Function PesqFormPg(cForma, aSimbs, aSimbsInc)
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
±±³Fun‡„o    ³ FRTProcSZ³ Autor ³  Vendas Clientes      ³ Data ³18/12/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa os Campos do Server Local.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FrontLoja                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FRTProcSZ()
Local aFiles 	:={}
Local i			:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.E. Para Informar Quais Arquivos Subiram. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FRTGrvSZ")
	aFiles := ExecBlock("FRTGrvSZ",.F.,.F.)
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
		If ExistBlock("FRTProSZ")
			If ExecBlock("FRTProSZ",.F.,.F.,{cAlias})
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
±±ºPrograma  ³Lj7CalcPgtºAutor  ³ Vendas Clientes    º Data ³  12/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua o calculo das parcelas da condicao de pagamento      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1:=Lj7CalcPgt(ExpN1,ExpC1,ExpA2,ExpN2,ExpN3,ExpN4,ExpN5)º±±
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
±±ºUso       ³Sigaloja/FrontLoja                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj7CalcPgt( nValor		, cCondicao	, aCondNeg	, nVlrSoma	,;
					 nTmpJuros	, nTmpDesc	, nMoeda	, nICMSSol	,;
					 lDiaFixo	, nMoedaCor	, nDecimais , nVlrAcrsFi,;
					 cFomPag	, nValJurDIa) 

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
Local nMvLjTpDes	:= SuperGetMv( "MV_LJTPDES", , 0 )	// Indica qual desconto sera' utilizado 0 - Antigo / 1 - Novo (objeto)
Local lR5			:= GetRpoRelease("R5")				// Indica se o release e 11.5
Local nVlrFrete		:= Lj7CalcFrete()                 	
Local nRetArred		:= 0						// Retorno da funcao de arredondamento

DEFAULT nVlrSoma 	:= 0						// Valor da soma
DEFAULT nTmpJuros	:= 0						// Armazena o acrescimo financeiro
DEFAULT nTmpDesc 	:= 0						// Armazena o desconto financeiro
DEFAULT nMoeda 	    := 1						// Moeda utilizada
DEFAULT nICMSSol    := 0						// ICMS Solidario
DEFAULT lDiaFixo	:= .F.						// Se existe dia fixo para a condicao de pagamento
DEFAULT nMoedaCor	:= 1 
DEFAULT nDecimais	:= MsDecimais(nMoedaCor)
DEFAULT nVlrAcrsFi	:= 0						// variavel para calculo de juros sobre valor financiado      
DEFAULT aCondNeg	:= {} 						// Array contendo os dados da condicao negociada - Release 11.5 - Localizacoes
DEFAULT cFomPag		:= ""						// Forma de Pagamento
DEFAULT nValJurDIa 	:= 0						// Valor de Juros ai Dia


If nValor < 0
	nValor := 0
EndIf   

If Type("nNccUsada") <> "N" .AND. nModulo == 23
	nNccUsada := Frt060Ret( "NCC_USADA" )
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
					nVlrAux := (nValor + nValJurDIa)* ( 1 + (aCondNeg[4] / 100 ) ) 
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o juros somente sobre o valor financiado, subtraindo a entrada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nVlrAux	:= ( nValor - aCondNeg[3] + nValJurDIa) * ( 1 + (aCondNeg[4] / 100 ) ) + aCondNeg[3] 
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
				    nVlrAux 	:= (nValor + nValJurDIa)* ( ( 1 + ( aCondNeg[4] / 100 ) ) ^ aCondNeg[5] ) 
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o juros somente sobre o valor financiado, subtraindo a entrada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nParcelas 	:= aCondNeg[5] - If( Empty( aCondNeg[3] ) ,0 ,1 )
					nVlrAux 	:= ( nValor - aCondNeg[3] + nValJurDIa ) * ( ( 1 + ( aCondNeg[4] / 100 ) ) ^ nParcelas ) + aCondNeg[3] 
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
        	LJMsgRun(STR0081,,{|| nVlrAux += LjxDRecVB(@nVlrAux,aCondNeg[4],0,0,@nVlrAux,0,nTipoJuros,aCondNeg[5],aCondNeg[3],aCondNeg[7])})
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
			aAdd( aRet, { dDataBase, Round(aCondNeg[3], nDecimais), (IIF (Empty(cFomPag), MVCHEQUE, cFomPag )), {}, NIL, nMoedaCor, dDatabase, 0 } ) 
		EndIf

		For nX := 1 to nParcelas
        	nTotAux += Round( nPrestacao, nDecimais )
			aAdd( aRet, { dDataBase, Round( nPrestacao, nDecimais ), (IIF (Empty(cFomPag), MVCHEQUE, cFomPag )), {}, NIL, nMoedaCor, dDatabase, 0 } ) 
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
		   If Empty(cFomPag)						
			   If nMoeda == 1
				  aRet[nX][3] := cMvSimb1
			   Else
			      cSimbMoeda  := SuperGetMV( "MV_SIMB" + Str( nMoeda,1 ) )    
			      aRet[nX][3]  := cSimbMoeda
			   EndIf	  
			Else
				aRet[nX][3] := cFomPag 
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
				If Month( aRet[nX][1] ) == 2 .AND. aCondNeg[6] == 31 .AND. !AnoBissexto( Year(aRet[nX][1]) )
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
		If SE4->E4_TIPO == "9"
			MsgAlert( STR0150 )		//"A condição de pagamento do tipo 9 é de uso exclusivo do faturamento."
			Lj7ZeraPgtos()
			aRet := {}
			Return aRet
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para o caso do tipo da condicao de pagamento ser A, que não gera titulos e deve ser utilizada³
		//³exclusivamente nos ambientes Veículos "SIGAVEI" e Oficinas "SIGAOFI"                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE4->E4_TIPO == "A"
			MsgAlert( STR0151 )		//"A condição de pagamento do tipo A é de uso exclusivo dos ambientes de veículos e oficinas."
			Lj7ZeraPgtos()
			aRet := {}
			Return aRet
		EndIf

		nVlrAux := nValor
		If cPaisLoc == "BRA"
			If SE4->E4_DESCFIN > 0 
				If nMvLjTpDes <> 2
					nVlrAux := NoRound( nValor - NoRound( nValor * ( SE4->E4_DESCFIN / 100 ) ), nDecimais )
				Else 
					nVlrAux := NoRound( nValor - A410Arred((nValor + nVlrSoma + nNCCUsada)*( SE4->E4_DESCFIN / 100 ), "D2_DESCON" ), nDecimais)
					If nVlrAux > 0
     					LJ7T_Total(2,LJ7T_Total(2) + nVlrAux)
					EndIf
				EndIf 
			EndIf
			If SE4->E4_ACRSFIN > 0 
				nValor := IIf(nValor <> 0, (nValor + nVlrSoma + nNCCUsada) - nVlrFrete,0)   // Para cálculo do acrescimo o frete não deve ser considerado
				nTmpJuros := SE4->E4_ACRSFIN
				nValorAcrs 	:= nValor 
							
				If nMvLjTpDes <> 2			
					nVlrAux 	:= NoRound( ( nValor * ( 1 + ( SE4->E4_ACRSFIN / 100 ) ) ), nDecimais )
				Else
					nVlrAux 	:= NoRound( nValor + A410Arred(nValor *( SE4->E4_ACRSFIN / 100 ), "D2_VALACRS"), nDecimais)
				EndIf
				nValorAcrs 	:= nVlrAux - nValorAcrs
				nValor		:= nValor  + nVlrFrete     //Devolve às variáveis o valor do frete que aqui deve ser somado para que além
				nVlrAux		:= nVlrAux + nVlrFrete     //do total ser mostrado corretamente na tela, seja gravado correto os valores de sl4 e se1				
				nVlrAux	-= nNCCUsada
				nVlrAcrsFi	:= nValorAcrs
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o campo de agregar o acrescimo na parcela esta ativo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (lVerEmpres .AND. (cFilAnt $ cMvFiliais)) .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA") 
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
				nVlrAux := NoRound( nValor * ( 1 - ( SE4->E4_DESCFIN / 100 ) ), nDecimais )
			ElseIf SE4->E4_ACRSFIN > 0 
				nValorAcrs := nValor			
				nVlrAux := NoRound( nValor * ( 1 + ( SE4->E4_ACRSFIN / 100 ) ), nDecimais )
				nValorAcrs := nVlrAux - nValorAcrs
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o campo de agregar o acrescimo na parcela esta ativo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (lVerEmpres .AND. (cFilAnt $ cMvFiliais)) .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")  
					If (SE4->(FieldPos("E4_AGRACRS")) > 0)
						If SE4->E4_AGRACRS == "2"
							lCanAgreg	:= .F.       
							nVlrAux		:= nValor
						EndIf
					EndIf		
				EndIf
	  		Else
	  			If FunName() == "LOJA701" .AND. ( aDadosJur[01] <> 0 .OR. aDadosJur[09] <> 0 )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Acerta o valor base para o calculo das parcelas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   			nVlrAux      := aDadosJur[02]  
                    nValor       := aDadosJur[02]  

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Os pagamentos são zerados para que seja realizado o recalculo dos impostos variáveis...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	  				Lj7ZeraPgtos()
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
					aParcelas := Condicao( nVlrAux , cCondicao, , , nICMSSol, , ,nValorAcrs )
				Else
					aParcelas := Condicao( nVlrAux - nValorAcrs, cCondicao, , , nICMSSol, , , )
				EndIf
			Else
				aParcelas := Condicao( nVlrAux + nVlrSoma, cCondicao, , , nICMSSol, , ,nValorAcrs )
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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
		//³Se trabalha com conceito de acrescimo separado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ((lVerEmpres .AND. (cFilAnt $ cMvFiliais)) .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")) .AND. ;   
			SL4->(FieldPos("L4_ACRSFIN")) > 0	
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
		ElseIf nValRat > nVlrAux + nVlrSoma .AND. nVlrAux > 0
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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
		//³Se trabalha com conceito de acrescimo separado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ((lVerEmpres .AND. (cFilAnt $ cMvFiliais)) .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")) .AND. ;       
			SL4->(FieldPos("L4_ACRSFIN")) > 0	        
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

		       If (cPaisLoc $ "EUA|POR" .OR. (cPaisLoc == "MEX" .AND. lR5) .OR. lR6) .AND. If( Type( "lLayAway" ) # "U", lLayAway, .F. )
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
				If AnoBissexto( Year(dDataBase))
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

// Australia - arredondamento +/- 5 centavos
If nModulo == 23 .AND. lR6 .AND. AllTrim(SE4->E4_FORMA) == AllTrim(SuperGetMV( "MV_SIMB" + Str( nMoeda,1 ),,""))
	nRetArred := LjxArredPg( aRet[Len( aRet )][2], .T. )
	If nRetArred > 0
		aRet[Len( aRet )][2] := nRetArred
	Endif
EndIf

               
RestArea( aArea )

Return (aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxArredPg  ³Autor³ Vendas e CRM       ³ Data ³  01/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza arredondamento especifico caso exista alguma       º±±
±±º          ³ regra definida                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³LjxArredPg(ExpN1)                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Valor a ser arredondado                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpN1 - Valor arredondado                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja/FrontLoja                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Function LjxArredPg(nValArred, lSetDcArr)

Local cStrArred 		:=	""					    // Variavel usada para comparacao no arredondamento
Local nRet 				:=	0						// Valor arredondado e centavos arredondado

Default nValArred 		:=	0						// Valor a ser arredondado
Default lSetDcArr       := .F.              		// Define se vai setar a variavel statica para o arredondamento

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa variavel Statica do arredondamento   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
//If lSetDcArr .AND. (Str(nDecArred) $ "-0.01|-0.02|0.01|0.02")
//	nDecArred      		:=	0						// Decimal usado para fazer arredondamento
//EndIf	

If nValArred > 0

	// Pega os 3 ultimos digitos a direita do valor
	cStrArred = Right(STR(Round(nValArred,2)),3)
	
	If AT(".",cStrArred) == 1
		cStrArred := Right(cStrArred,1)
	Else		
		cStrArred := "0"
	EndIf
	
	Do Case
	
	   	Case cStrArred $ "1|6"	// 1 e 6 = menos -0.01
	   		nValArred := nValArred - 0.01
	   		IIf(lSetDcArr, nDecArred := -0.01,)
	   		
	   	Case cStrArred $ "2|7"	// 2 e 7 = menos -0.02
	   		nValArred := nValArred - 0.02	 
	   		IIf(lSetDcArr, nDecArred := -0.02,)	   		
	   		  	
	   	Case cStrArred $ "3|8"	// 3 e 8 = mais  +0.02
	   		nValArred := nValArred + 0.02
	   		IIf(lSetDcArr, nDecArred := 0.02,) 
	   		 	
	   	Case cStrArred $ "4|9"	// 4 e 9 = mais  +0.01   	
	   		nValArred := nValArred + 0.01
	   		IIf(lSetDcArr, nDecArred := 0.01,)
	   			   	   	
	   	// 0 e 5 =  nao necessita de arredondamento
	    	
	EndCase
	
	nRet	:= nValArred			// Valor arredondado

Endif

Return (nRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxRetArr ºAutor  ³ Vendas Cliente     º Data ³  09/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para retorno o valor da variavel statica nDecArred   º±±
±±º          ³que guarda o decimal usado para fazer arredondamento na     º±±
±±º          ³funcao LjxArredPg. Zera a variavel para prox. uso           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºRetorno   ³ ExpN1 - Decimal usado para fazer arredondamento            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigaloja/FrontLoja                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
*/ 
Function LjxRetArr(lZeraDcArr)

Local nRet := 0				// Retorno

Default lZeraDcArr := .F.  // Determina se zera a variavel statica do arredondamento

nRet := nDecArred      

If lZeraDcArr
	nDecArred  	:= 0	
EndIf

Return(nRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxZeraArrºAutor  ³ Vendas Cliente     º Data ³  09/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Zera o valor da variavel statica nDecArred usada no         º±±
±±º          ³arredondamento para o proximo uso                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºRetorno   ³Nil                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigaloja/FrontLoja                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
*/
Function LjxZeraArr()

nDecArred  	:= 0

Return() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³LJGrvFin  ³Autor  ³ Vendas Clientes    ³ Data ³  25/09/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³Faz a gravacao dos arquivos do financeiro. Essa funcao foi  ³±±
±±³          ³extraida da funcao LJGRVTUDO para se tornar uma funcao      ³±±
±±³          ³generica.                                                   ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrvFin(	_lScreen,	lFinanceiro,	nNccUsada,	aNccItens,;
					nNccGerada,	aVendedor,		aReceb,		aRecSE1  ,;
					nValPIS,	nValCSLL,		nValCOFI,	nBaseDup ,;
					aImpCheque,	nMoedaCor,		lOriFun,	aNewNCC  ,;
					lLstPresC )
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
Local cOrigem 		:= If(FunName()=="RPC", "LOJA010", FunName()) 			// Origem
Local aAreaSA6      := {}													// Area do SA6
Local cL1Doc		:= ""													// Documento do SL1
Local cL1Serie		:= ""													// Serie do SL1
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
Local aRetTp		:= {}													// Retorno da Funcao LjGrvTpFin, aglutina e financeira propria
Local lAdmProp		:= .F.													// Retorna se a administradora e' propria
Local cWhileSE1		:= ""													// Variavel de busca no SE1
Local aBaixas		:= {}													// Array utilizado para o calculo das comissoes
Local nComis		:= 0										 			// Valor da comissao para o item
Local nPos			:= 0													// Auxiliar para posicionamento do vetor aVendedor
Local aLista		:= {} 
Local lRetLJTES     :=.T.													// Lista de verificação de valores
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
Local nMVLjCpNCC	:= SuperGetMV("MV_LJCPNCC",,1)							//Tratamento para compensacao de NCC 1-Compensacao atual 2 - Nova Compensacao - 3 - Total - 4 Com troco
Local lDinAtDpRe	:= .F.
Local lComiDev		:= SuperGetMV("MV_COMIDEV",,.F.)
Local aDescNCC      := {}                                                  	// Ricardo - ItensNCC
Local lCenVenda		:= SuperGetMv("MV_LJCNVDA",,.F.)						// Indica se a integracao com o cenario de vendas esta ativa
Local lR5			:= GetRpoRelease("R5")									// Indica se o release e 11.5
Local lGeraTaxa 	:= SuperGetMV("MV_LJGERTX",,.F.)   					// Verifica se ira gerar um Contas a Pagar quando existir taxa na admistradora do cartao.
Local aVetorSE2 	:= {}                                  					// Array para inclusao do contas a pagar via execauto
Local cNumSA2		:= ""							   						// Numero do fornecedor (SE2)

Local lCtaCorren	:= .F. 													// Indica se utiliza a funciolidade de conta corrente. **
Local cNatCCor		:= "" 													// Natureza referente a Conta Corrente  **

Local lGrvMEP       := .F.                                   //Verifica se está sendo utilizada a tabela de parcelamentos SITEF
Local nParcMEP		:= 0                                                    //Parcela SITEF
Local nTamParTEF    := 0													//Tamanho do Campo Parcela SITEF
Local aCampMEP      := {}                                                  //Array para retornar o tamanho do campo MEP_PARTEF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 		:= SuperGetMv("MV_LJCFID",,.F.) .AND.; 
						CrdxInt() .AND. lR5									//Indica se a recarga de cartao fidelidade esta ativa
Local nPFID			:= 0													// Controle de numeracao das parcelas de Cartao Fidelidade (FID)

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
DEFAULT nPerJur 	:= 0
DEFAULT	lOriFun 	:= .F.                                            
DEFAULT lLstPresC	:= .F.													//Lista de presentes do tipo credito?
DEFAULT aNewNCC		:= {}													//Array com as Notas de Créditos informadas



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a tabela MEP existe pelo retorno do campo³
//³TamSX3                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampMEP:= TamSX3("MEP_PARTEF")

If Len(aCampMEP) > 0
	lGrvMEP := .T.
	nTamParTEF := aCampMEP[1]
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
      			   	SL4->L4_NSUTEF,; // NSU da trasacao TEF
	    		   	SL4->L4_DOCTEF }) // Num. Documento TEF
	
		If ! SAE->(DbSeek(xFilial("SAE")+Left(SL4->L4_ADMINIS,nTamCodSAE))) .AND.;
			AllTrim(SL4->L4_FORMA) $ "FI/CC/CD"
			LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 1)" + STR0071+SL1->L1_NUM+Chr(10)+STR0005+AllTrim(SL4->L4_ADMINIS)) //"Orcamento:" ### "Financiadora nao encontrada: "
			LjGravaErr()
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

If _lScreen
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Se MV_LJTROCO = F e a venda tiver produto reservado, os titulos deverao ser gerados com valores liquidos| 
	//|Somente deve ser executado quando nao for via JOB (_lScreen)                                            |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosDin <> 0 .AND. !SuperGetMV( "MV_LJTROCO", ,.F. ) .AND. SL1->L1_RESERVA == "S"
		aReceb[nPosDin][2] -= Lj7T_Troco(2) //essa funcao retorna o troco da venda
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Reajuste dos valores de Pis/COFInS nas parcelas   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Verifica se o cliente recolhe ou nao o ISS ( A1_RECISS: 1=Sim )
If ( If( lpTPAbISS .And. SA1->A1_RECISS == "1", SL1->L1_VALISS, 0 ) ) > 0 .AND. ;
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

If (cOrigem =="LOJA701" .AND. SL1->L1_TIPO=="P") .OR. (cOrigem =="LOJA010" .AND. (SL1->L1_TIPO =="P" .OR. !Empty(SL1->L1_DOCPED))) .AND. !HasTemplate("OTC")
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
					LjGravaLog( lScreen,cNumOrc,STR0071+SL1->L1_NUM+Chr(10)+"TITULO e PREFIXO ja existe no SE1:"+SE1->E1_NUM+SE1->E1_PREFIXO) //"Orcamento:" ### "TITULO e PREFIXO ja existe no SE1 "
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
   lRetLJTES := KEXF580()
EndIf

If lRet .AND. ExistBlock("LJTES",,.T.) 
	lRetLJTES := ExecBlock("LJTES",.F.,.F.)
	If ValType(lRetLJTES) <> "L"
		lRetLJTES := .T.
	Endif
EndIf

If lScreen .AND.lRet
	lAbatOrc := LjAbatOrc()
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verifica a utilizacao da funcionalidade referente a Conta Corrente.                      | 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. (SE4->(FieldPos("E4_CCORREN")) > 0)
	If Alltrim(SL1->L1_FORMPG) == "FI"
		cNatCCor := SuperGetMv( "MV_NATCCOR" , .F. , "OUTROS" ,  )
		If !Empty(cNatCCor)
			SA1->(DbSetOrder(1))
			If SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))
		        SE4->(DbSetOrder(1)) 
		        If SE4->(DbSeek(xFilial("SE4")+SL1->L1_CONDPG)) .AND. SE4->E4_CCORREN == "1"   
					SED->(DbSetOrder(1))
					If SED->(Dbseek(xFilial("SED")+cNatCCor))
						lCtaCorren := .T. 			
					Endif 
				Endif			
		    Endif 
		Endif 
	Endif    
Endif 	  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| SE (Dinheiro maior que zero                                                              |
//|     OU (o abatimento foi total E este orcamento nao seja proveniente de uma reserva))    |
//| E o LJTES retornou verdadeiro E Brasil)                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (SL1->L1_DINHEIR > 0 .OR. lAbatOrc ) .AND. lRetLJTES .AND. (cPaisLoc == "BRA") .AND.lRet

	RecLock( "SE1",.T.)
	SE1->E1_FILIAL	:= xFilial("SE1")
	If lPedido
		REPLACE SE1->E1_NUM		WITH SL1->L1_DOCPED
		REPLACE SE1->E1_PREFIXO	WITH cL1Serie
		REPLACE SE1->E1_PORTADO	WITH IIF(lScreen,xNumCaixa(),SL1->L1_OPERADO) 
	ElseIf lLstPresC
		REPLACE SE1->E1_NUM		WITH SL1->L1_DOCPED
		REPLACE SE1->E1_PREFIXO	WITH cL1Serie
		REPLACE SE1->E1_PORTADO	WITH SL1->L1_OPERADO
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
	
	If lPedido .AND. !lLstPresC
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
		REPLACE SE1->E1_NUMMOV	WITH LJNumMov()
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
		nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRLIQ) * SL1->L1_DINHEIR,nDecimal )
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
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 2) Antes da Rotina A040DupRec")
		lDinAtDpRe := IsMoney(SE1->E1_TIPO)
		A040DupRec(cOrigem,.T.,nBaseDup, If( Type("aPISCofCSL") == "A", ( LJPCCRet() > 0 ), .F. ), lpTPAbISS, lDinAtDpRe, , , , , , ,lDinAtDpRe )
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 3) Depois da Rotina A040DupRec")
		
		If !SuperGetMV("MV_RTIPFIN", NIL, .F.)
			lFirstDupRec := .F.
		EndIf
	EndIf	
	
	SE1->( DbGoTo( aRegSE1[Len(aRegSE1)] ) )
	
	If (SE1->E1_PIS + SE1->E1_CSLL + SE1->E1_COFINS) > 0
		cCliAbat     := SE1->E1_CLIENTE
		cLojAbat     := SE1->E1_LOJA
		cPrefAbat    := SE1->E1_PREFIXO
		cNumAbat     := SE1->E1_NUM
		cParcelaAbat := SE1->E1_PARCELA
		cLoteAbat    := SE1->E1_LOTE
		
		aAliasSE1    := SE1->( GetArea() )
		
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 4) antes da Rotina SumAbatRec")
		nTotAbat := SumAbatRec(cPrefAbat,cNumAbat,cParcelaAbat,1,"S",dDataBase)
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 5) Depois da Rotina SumAbatRec")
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
	
	If ExistBlock("LJDEPSE1")
		ExecBlock("LJDEPSE1",.F.,.F.)
	EndIf
	
	RecLock("SE5" , .T. )
	REPLACE SE5->E5_FILIAL		WITH xFilial("SE5")
	REPLACE SE5->E5_FILORIG		WITH SE1->( xFilial( "SE1" ) )
	REPLACE SE5->E5_TIPODOC		WITH "LJ"
	REPLACE SE5->E5_VALOR		WITH SE1->E1_VALOR - nTotAbat
	REPLACE SE5->E5_BANCO		WITH SL1->L1_OPERADO
	REPLACE SE5->E5_AGENCIA 	WITH "."
	REPLACE SE5->E5_CONTA		WITH "."
	REPLACE SE5->E5_DATA		WITH If(Empty(SL1->L1_EMISNF),dDatabase,SL1->L1_EMISNF)
	REPLACE SE5->E5_DTDIGIT		WITH If(Empty(SL1->L1_EMISNF),dDatabase,SL1->L1_EMISNF)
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
		REPLACE SE5->E5_NUMMOV WITH  LJNumMov()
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
	LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 6) antes da Rotina AtuSalBco")
	AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DTDISPO,SE5->E5_VALOR,"+")
	LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 7) Depois da Rotina AtuSalBco")
EndIf

If lFinanceiro .AND.lRet
	LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 8) antes da Bloco LJTES")
	lFinanceiro := If(ExistBlock("LJTES",,.T.),ExecBlock("LJTES",.F.,.F.),lFinanceiro)
	LjGravaLog( lScreen, cNumOrc, "LjGrvFin - 9) depois da Bloco LJTES")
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
		
		SAE->(DbSetOrder(1))
		SAE->(DbSeek(xFilial("SAE")+Left(aReceb[i][__ADMINIS],nTamCodSAE)))
		
		aRetTp := LjGrvTpFin( SAE->AE_FINPRO, If( SAE->(FieldPos("AE_AGLPARC")) > 0, SAE->AE_AGLPARC, 2 ) )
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


	  	//Eh forma de pagamento de conciliador e alterou a forma, a administradora e  cartão, reinicia MEP 
	  	If lGrvMEP .and. AllTrim(aReceb[i][__FORMA]) $ __FORMATEF .and. i > 1 .and.;
	  		!( aReceb[i][__FORMA]   +	aReceb[i][__ADMINIS]      + aReceb[i][__FORMAID] == ;
	  	       aReceb[i - 1][__FORMA] +   aReceb[i - 1][__ADMINIS] + aReceb[i - 1][__FORMAID])
				
			nParcMEP := 0 
			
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|	Caso exista AE_TAXA > 0 cadastrada e se parametro MV_LJGERTX = .T., gera Contas a Receber³
			//|	com VALOR BRUTO sem desconto da taxa da administradora (AE_TAXA).					     ³
			//|	Sendo assim pode-se gerar um Contas a Pagar com o valor da Taxa para a administradora    ³
			//|	financeira e respeitar o fluxo de caixa.												 ³																													|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lR5 .AND. lGeraTaxa .AND. SAE->AE_TAXA > 0 .AND. AllTrim(aReceb[i][__FORMA]) $ "CC/CD"					
				REPLACE SE1->E1_VALOR	WITH SE1->E1_VALOR + aReceb[i][__VALOR]
			Else
				REPLACE SE1->E1_VALOR	WITH SE1->E1_VALOR + aReceb[i][__VALOR] - (aReceb[i][__VALOR] * (SAE->AE_TAXA / 100))
			EndIf
			  
			REPLACE SE1->E1_VLRREAL	WITH SE1->E1_VLRREAL + aReceb[i][__VALOR]
			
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
				LjGravaLog( lScreen, cNumOrc, "LjGrvFin -10) antes da funcao VerifCaixa")
				LjxDVerCx(aReceb[i][__MOEDA],SA6->A6_COD)      
				LjGravaLog( lScreen, cNumOrc, "LjGrvFin -11) depois da funcao VerifCaixa")
				RestArea(aAreaSA6)
			EndIf
			
			RecLock( "SE1",.T.)
			REPLACE SE1->E1_FILIAL WITH xFilial("SE1")
			If lPedido 
				REPLACE SE1->E1_NUM		WITH SL1->L1_DOCPED
				REPLACE SE1->E1_PREFIXO	WITH cL1Serie
				REPLACE SE1->E1_PORTADO	WITH IIF(lScreen,xNumCaixa(),SL1->L1_OPERADO)
			ElseIf lLstPresC
				REPLACE SE1->E1_NUM		WITH SL1->L1_DOCPED
				REPLACE SE1->E1_PREFIXO	WITH cL1Serie
				REPLACE SE1->E1_PORTADO	WITH SL1->L1_OPERADO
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//| Somente considerar a taxa do SAE quando nao for DINHEIRO ou CHEQUE.                      |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (AllTrim(aReceb[i][__FORMA]) == "CH") .OR. (AllTrim(aReceb[i][__FORMA]) == SuperGetMV("MV_SIMB1"))
				REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR]
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//|	Caso exista AE_TAXA > 0 cadastrada e se parametro MV_LJGERTX = .T., gera Contas a Receber³
				//|	com VALOR BRUTO sem desconto da taxa da administradora (AE_TAXA).					     ³
				//|	Sendo assim pode-se gerar um Contas a Pagar com o valor da Taxa para a administradora    ³
				//|	financeira e respeitar o fluxo de caixa.												 ³																													|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lR5 .AND. lGeraTaxa .AND. SAE->AE_TAXA > 0 .AND. AllTrim(aReceb[i][__FORMA]) $ "CC/CD"					
					REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR]
				Else
					REPLACE SE1->E1_VALOR WITH aReceb[i][__VALOR] - (aReceb[i][__VALOR] * (SAE->AE_TAXA / 100))
				EndIf
				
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿ 
			//³Se trabalha com conceito de acrescimo separado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If (lVerEmpres .AND. (cFilAnt $ cMvFiliais)	) .OR. (lR5 .AND. SuperGetMV("MV_LJICMJR",,.F.) .AND. cPaisLoc == "BRA")  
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
			
			If lPedido 
	  			REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERPED
			Else                                              
				REPLACE SE1->E1_SERIE 		WITH SL1->L1_SERIE
			EndIf	
			
			REPLACE SE1->E1_FILORIG	WITH cFilAnt
			REPLACE SE1->E1_NUMNOTA	WITH cL1Doc
			REPLACE SE1->E1_NUMCART	WITH aReceb[i][__NUMCART]
			
			For nVend := 1 To Min(Len(aVendedor),5) //  So existem 5 campos no SD2 e SE1
				nBaseCom :=  Round((aVendedor[nVend][3] / SL1->L1_VLRLIQ) * SE1->E1_VLRREAL,nDecimal )
				REPLACE &("SE1->E1_VEND"  + Str(nVend,1)) WITH aVendedor[nVend][1]
				REPLACE &("SE1->E1_COMIS" + Str(nVend,1)) WITH aVendedor[nVend][2]
				REPLACE &("SE1->E1_BASCOM"+ Str(nVend,1)) WITH nBaseCom
			Next nVend
		EndIf
		
		Do Case
			Case AllTrim(aReceb[i][__FORMA]) == "CH"	// Cheques
				
				nPCH ++
				
				REPLACE SE1->E1_PARCELA	WITH LJParcela(nPCH, c1DUP)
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

			// Cartao Credito, Vales, Vale-Presente, Convenio, Cartao de Debito, Financiamento, Cartao Fidelidade (R11.5)			
			Case AllTrim(aReceb[i][__FORMA]) $ "CC|VA|CO|CD|FI" .OR.;
				(AllTrim(aReceb[i][__FORMA]) $ "VP" .AND. lUsaVP) .OR.;
				(AllTrim(aReceb[i][__FORMA]) $ "FID" .AND. lLjcFid)  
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
						LjGravaLog( lScreen, cNumOrc, "LjGrvFin -14) antes da funcao L070IncSA1 - 2")
						L070IncSA1()					// Inclui o cliente caso nao tenha sido cadastrado
						LjGravaLog( lScreen, cNumOrc, "LjGrvFin -15) depois da funcao L070IncSA1 - 2")
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica no parametro se gera um Contas a Pagar ³
						//³ quando existir taxa na admistradora do cartao   ³
						//³ para fazer a gravacao do SA2 do fornecedor      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lR5 .AND. lGeraTaxa .AND. FindFunction("L070IncSA2")
							LjGravaLog( lScreen, cNumOrc, "LjGrvFin -16) antes da funcao L070IncSA2 - 2")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Inclui o Fornecedor caso nao tenha sido cadastrado,³
							//³e retorna com o codigo para gerar SE2              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							cNumSA2 := L070IncSA2()								
							LjGravaLog( lScreen, cNumOrc, "LjGrvFin -17) depois da funcao L070IncSA2 - 2")
						Endif
						cCodCliFin	:= SAE->AE_COD
						cCliFin		:= SAE->AE_DESC
						cLojaFin	:= "01"				// O cliente eh criado com A1_LOJA = "01" no LOJA070.
						lNotFinPro	:= .T.
				
						REPLACE SE1->E1_VENCTO	WITH LJCalcVenc(.F., aReceb[i][__DATA], lScreen)
					EndIf

					Do Case
						Case AllTrim(aReceb[i][__FORMA]) == "VA"
							nPVA ++
							cParcela	:= LJParcela(nPVA, c1DUP)
							cNatureza	:= SuperGetMV("MV_NATVALE")
						Case AllTrim(aReceb[i][__FORMA]) == "VP"
							nPVP ++
							cParcela	:= LJParcela(nPVP, c1DUP)
							cNatureza	:= SuperGetMV("MV_NATVALE")
						Case AllTrim(aReceb[i][__FORMA]) == "CC"
							nPCC ++
							cParcela	:= LJParcela(nPCC, c1DUP)               
							cNatureza	:= SuperGetMV("MV_NATCART")
						Case AllTrim(aReceb[i][__FORMA]) == "CD"
							nPCD ++                         
							cParcela	:= LJParcela(nPCD, c1DUP)             
							cNatureza	:= SuperGetMV("MV_NATTEF")
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se MV_NATTEF Iniciar com & passo o conteudo apartir do segundo byte para ser expandido via macro,  ³
							//³ senao passo o label para na expansao pegar o conteudo                                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						    If SubStr(cNatureza,1,1) == "&"
						    	cNatureza := SubStr(cNatureza,2,Len(cNatureza))
							ElseIf SubStr(cNatureza,1,1) == "'"
								cNatureza:= SuperGetMV("MV_NATTEF")
							Else
								cNatureza:= 'SuperGetMV("MV_NATTEF")'      // Tratamento no caso de o parametro MV_NATTEF nao ter sido definido com aspas
							EndIf
						Case AllTrim(aReceb[i][__FORMA]) == "CO"
							nPCO ++                     
							cParcela	:= LJParcela(nPCO, c1DUP)             
							cNatureza	:= SuperGetMV("MV_NATCONV")
						Case AllTrim(aReceb[i][__FORMA]) == "FI"
							nPFI ++
							cParcela := LJParcela(nPFI, c1DUP)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Conta Corrente - Natureza       ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
							If lCtaCorren
	                            cNatureza := SuperGetMv( "MV_NATCCOR" , .F. , "OUTROS" ,  )
							Else
								cNatureza := SuperGetMV("MV_NATFIN")
							Endif 	                              					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Release 11.5 - Cartao Fidelidade³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
       					Case AllTrim(aReceb[i][__FORMA]) == "FID"
							nPFID ++
							cParcela	:= LJParcela(nPFID, c1DUP)
							cNatureza	:= SuperGetMV("MV_LJNATFI")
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

				// Gravacao no SE1 dos campos utilizandos pelo conciliador TEF
				If AllTrim(aReceb[i][__FORMA]) $ __FORMATEF   //Forma de pagamento TEF
				   If SE1->(FieldPos("E1_NSUTEF")) > 0  
				      REPLACE SE1->E1_NSUTEF	WITH aReceb[i,__NSUTEF] 
				   Endif
				   If SE1->(FieldPos("E1_DOCTEF")) > 0             
				      REPLACE SE1->E1_DOCTEF	WITH aReceb[i,__DOCTEF]				   
				   Endif


				   If lAltParcela .and. lGrvMEP 
				   		nParcMEP++ //Incrementa o contador TEF
				   		
				   		RecLock("MEP", .T.)
				   		REPLACE MEP->MEP_FILIAL WITH xFilial("MEP")
				   		REPLACE MEP->MEP_PREFIX WITH SE1->E1_PREFIXO
				   		REPLACE MEP->MEP_NUM 	WITH SE1->E1_NUM
				   		REPLACE MEP->MEP_PARCEL WITH SE1->E1_PARCELA
				   		REPLACE MEP->MEP_TIPO   WITH SE1->E1_TIPO
				   		REPLACE MEP->MEP_PARTEF WITH StrZero(nParcMEP, nTamParTEF)
				   		
				   		MEP->(MsUnLock())
				   		MEP->(FkCommit())
				   EndIf
				Endif
			Case (cPaisLoc <> "BRA") .AND. IsMoney(aReceb[i,__FORMA])
				nPDI ++                              

				REPLACE SE1->E1_PARCELA	WITH LJParcela(nPDI, c1DUP)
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
					nBaseCom := Round((aVendedor[nVend][3] / SL1->L1_VLRLIQ) * SL1->L1_DINHEIR,nDecimal )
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
				
				nPOU ++
				                                    
				REPLACE SE1->E1_PARCELA	WITH LJParcela(nPOU, c1DUP)
				REPLACE SE1->E1_VENCTO	WITH aReceb[i][__DATA]
				REPLACE SE1->E1_CLIENTE	WITH SA1->A1_COD
				REPLACE SE1->E1_LOJA	WITH SA1->A1_LOJA
				REPLACE SE1->E1_NOMCLI	WITH SA1->A1_NREDUZ
				REPLACE SE1->E1_NATUREZ	WITH &(SuperGetMV("MV_NATOUTR"))
				REPLACE SE1->E1_PORCJUR	WITH nPerJur
				REPLACE SE1->E1_VALJUR	WITH Round( aReceb[i][__VALOR] * (nPerJur /100),2)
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
		//|   vale-presente OU Cartão fidelidade (R11.5)      |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !IsMoney(aReceb[i,__FORMA]) .AND. aReceb[i,__FORMA] <> "VP" .AND. AllTrim(aReceb[i,__FORMA]) <> "FID"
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
			nBaseCom :=  Round((aVendedor[nVend][3] / SL1->L1_VLRLIQ) * SE1->E1_VLRREAL,nDecimal )			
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
		EndIf
		
		SE1->(MsUnlock())
		SE1->(FkCommit())

		If cPaisLoc == "MEX"
			DbSelectArea( "SE1" )
			If AllTrim(SF2->F2_COND) <> "CN"
				RcFatMex(.T.,lScreen)
			Else
				RcLojMex(lScreen)
			EndIf
		EndIf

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
			LjGrRVlPre(	aReceb[i][__NUMCART]	, SL1->L1_OPERADO	, SL1->L1_DOC	, SL1->L1_ESTACAO,;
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
			RecLock( "SEF" , .T. )
			REPLACE SEF->EF_FILIAL	WITH xFilial("SEF")
			REPLACE SEF->EF_BANCO	WITH aReceb[i][__ADMINIS]
			REPLACE SEF->EF_AGENCIA	WITH aReceb[i][__AGENCIA]
			REPLACE SEF->EF_CONTA	WITH aReceb[i][__CONTA]
			REPLACE SEF->EF_NUM		WITH aReceb[i][__NUMCART]
			REPLACE SEF->EF_VALOR	WITH aReceb[i][__VALOR]
			If SEF->(Fieldpos("EF_VALORBX") ) >0   
				REPLACE SEF->EF_VALORBX WITH aReceb[i][__VALOR]			
			EndIf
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
			REPLACE SEF->EF_HIST	WITH ""
			REPLACE SEF->EF_PARCELA	WITH LJParcela(nPCH, c1DUP)
			REPLACE SEF->EF_PREFIXO	WITH cL1Serie
			REPLACE SEF->EF_ORIGEM	WITH "FINA040"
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
			
			
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se e CPF/CNPJ estiver em branco na tabela SA1,     ³
			//³será considerado o CPF/CNPJ informado na tabela SL4³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(SA1->A1_CGC)
				SEF->EF_CPFCNPJ := SA1->A1_CGC
			Else
				SL1->(DbSetOrder(2))
				SL1->(DbSeek(xFilial("SL1")+cL1Serie+cL1Doc))												
							
				SL4->(DbSetOrder(1))
				SL4->(DbSeek(xFilial("SL4")+SL1->L1_NUM))
				
				SEF->EF_CPFCNPJ := SL4->L4_CGC		
			EndIf
			
			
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
			REPLACE SE5->E5_FILORIG	WITH SE1->( xFilial( "SE1" ) )
			REPLACE SE5->E5_TIPODOC	WITH "LJ"
			REPLACE SE5->E5_VALOR	WITH Round(xMoeda(SE1->E1_VALOR,aReceb[Len(aReceb)][11],nMoedaBco,dDataBase,nRndBco+1),nRndBco)
			REPLACE SE5->E5_MOEDA	WITH StrZero(nMoedaBco,2)
			REPLACE SE5->E5_VLMOED2	WITH SE1->E1_VALOR
			REPLACE SE5->E5_BANCO	WITH SL1->L1_OPERADO
			REPLACE SE5->E5_AGENCIA WITH SE1->E1_AGEDEP
			REPLACE SE5->E5_CONTA	WITH "."
			REPLACE SE5->E5_DATA	WITH SL1->L1_EMISNF
			REPLACE SE5->E5_DTDIGIT	WITH If(Empty(SL1->L1_EMISNF),dDatabase,SL1->L1_EMISNF)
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
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//|  Gera contas a pagar para a administradora financeira	| 
		//|  caso exista AE_TAXA  > 0 cadastrada e se parametro		|
		//|  MV_LJGERTX = .T. e o fornecedor nao for vazio         	|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		If lR5 .AND. lGeraTaxa .AND. SAE->AE_TAXA > 0 ;
		   .AND. AllTrim(aReceb[i][__FORMA]) $ "CC/CD" .AND. !Empty(cNumSA2)				
					
			aVetorSE2 :={	{"E2_PREFIXO"	,SE1->E1_PREFIXO,Nil}	,;						  	 				// 01
							{"E2_NUM"	   	,SE1->E1_NUM    ,Nil}	,; 						  	 				// 02
							{"E2_PARCELA"	,SE1->E1_PARCELA,Nil}	,; 						   					// 03
							{"E2_TIPO"		,SE1->E1_TIPO   ,Nil}	,;				   		   	 				// 04		
							{"E2_NATUREZ"	,SE1->E1_NATUREZ,Nil}	,;						   					// 05
							{"E2_FORNECE"	,cNumSA2	 	,Nil}	,;											// 06
							{"E2_LOJA"		,SE1->E1_LOJA   ,Nil}	,; 							  				// 07 
							{"E2_EMISSAO"	,dDataBase      ,NIL}	,;				   			  				// 08
							{"E2_VENCTO"	,SE1->E1_VENCTO ,NIL}	,; 							   				// 09				 
			   				{"E2_VENCREA"	,SE1->E1_VENCREA,NIL}	,; 											// 10				 					
							{"E2_VALOR"		,A410Arred((SE1->E1_VALOR*SAE->AE_TAXA)/100 , "L2_VRUNIT"),NIL},;	// 11 
							{"E2_HIST"		,AllTrim(SE1->E1_NUM),NIL}} 					   					// 12  														
             
	 		lMsErroAuto := .F.  	 	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz a inclusao do contas a pagar via ExecAuto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		MSExecAuto({|x,y,z| Fina050(x,y,z)},aVetorSE2,,3) 
	   		
	   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se houveram erros durante a execucao da rotina automatica.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	If lMsErroAuto
		   		MostraErro()
		   	Endif	    			    	
		EndIf
		If ExistBlock("LJDEPSE1")
			ExecBlock("LJDEPSE1",.F.,.F.)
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
	      	 LjGravaLog( lScreen, cNumOrc, "LjGrvFin -18) antes da funcao CrdAtuFinan")
	         CrdAtuFinan(SL1->L1_CONTRA  ,aDadosFin)           
	         LjGravaLog( lScreen, cNumOrc, "LjGrvFin -19) depois da funcao CrdAtuFinan")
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

			LjGravaLog( lScreen, cNumOrc, "LjGrvFin -20) antes da funcao A040DupRec")
			A040DupRec(cOrigem,  l040duprec , nBaseDup, If( Type("aPISCofCSL") == "A", ( LJPCCRet() > 0 ), .F. ), lpTPAbISS, lAtuSalDup )
			LjGravaLog( lScreen, cNumOrc, "LjGrvFin -21) depois da funcao A040DupRec")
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
                                        
    LjGravaLog( lScreen, cNumOrc, "LjGrvFin -22) antes da funcao LjIncluiNCC") 
	LjIncluiNCC(aNCCItens	, 	nNccUsada	, 	nNccGerada, 	cL1Doc, ;
				cParcela	, 	cOrigem		, 	lUsaSPB   ,     cL1Serie,;
				aVendedor	,	@aNewNCC	)
	LjGravaLog( lScreen, cNumOrc, "LjGrvFin -23) depois da funcao LjIncluiNCC") 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza saldo dos titulos do cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! SuperGetMV( "MV_CLIPAD" )+ SuperGetMV( "MV_LOJAPAD" ) == SA1->A1_COD+SA1->A1_LOJA
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin -24) antes da funcao AtuSalDup") 
       	AtuSalDup(	"-",	SE1->E1_SALDO,	SE1->E1_MOEDA,	SE1->E1_TIPO, , ;
       				SE1->E1_EMISSAO)
       	LjGravaLog( lScreen, cNumOrc, "LjGrvFin -25) depois da funcao AtuSalDup") 
	EndIf	
	
EndIf

If lPedido .OR. lLstPresC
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

	If lPedido .OR. lLstPresC 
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
	REPLACE SE1->E1_PORTADO 	WITH IIF(lScreen,xNumCaixa(),SL1->L1_OPERADO)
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
	If nMVLjCpNCC <> 1 
		REPLACE SE1->E1_VALOR 		WITH SL1->L1_CREDITO
	Else
		REPLACE SE1->E1_VALOR 		WITH nNCCUsada
	EndIf
	REPLACE SE1->E1_SALDO 		WITH SE1->E1_VALOR
	REPLACE SE1->E1_STATUS 		WITH "A"
	REPLACE SE1->E1_VLCRUZ 		WITH Round(xMoeda(SE1->E1_VALOR, SE1->E1_MOEDA,1, SE1->E1_EMISSAO),nRndMoed1)
	REPLACE SE1->E1_VALLIQ 		WITH SE1->E1_VALOR
	REPLACE SE1->E1_SITUACA   		WITH IIf(FindFunction("LjCartTit"),LjCartTit(SL1->L1_NUM,"CR",SE1->E1_PORTADO),"0")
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
		nBaseCom := Round(SE1->E1_VLCRUZ , nDecimal) //Round((aVendedor[nVend][3] / SL1->L1_VLRLIQ) * SE1->E1_VLCRUZ,nDecimal )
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

	If lComiDev
		aadd( aRegSE1, SE1->(Recno()) )
	EndIf
	
EndIf

If lRet
	If SL1->L1_CREDITO > 0  .AND. lScreen
	
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin -26) antes da funcao LjInMovNCC") 
		
		LjInMovNCC(	aNccItens,	nRndMoed1,	cDocCred,	;
					nRecnoSE1,	nNccUsada, nNccGerada )
	
		LjGravaLog( lScreen, cNumOrc, "LjGrvFin -27) depois da funcao LjInMovNCC") 
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Zera os abatimentos de PIS/COFINS/CSLL caso tenha gerado os títulos de abatimentos no SE1|
	//| Inicio                                                                                   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("aPISCofCSL") == "A" .AND. ( ( LJPCCRet() ) > 0 ) .AND. ;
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
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -28) antes da funcao Fa440CalcE")
					SE1->(Fa440CalcE("MATA460","","zzzzzz",,.T.))    
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -29) depois da funcao Fa440CalcE") 
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -30) antes da funcao Fa440CalcB")
					If lComiDev .AND. AllTrim(SE1->E1_TIPO) == "CR"
						Fa440CalcB(	aBaixas,	.T.,			.T.,			"LOJA010",;
									"+",		""	,   	"zzzzzz",  				.T.,;
									SE1->(Recno())	)
					EndIf
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -31) depois da funcao Fa440CalcB")
				EndIf
				If IsMoney(SE1->E1_TIPO)
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -28) antes da funcao Fa440CalcE")
				   	SE1->(Fa440CalcE("MATA460","","zzzzzz",,.T.))                               
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -29) depois da funcao Fa440CalcE")
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -30) antes da funcao Fa440CalcB")
					Fa440CalcB(	aBaixas,	.T.,			.T.,			"LOJA010",;
								"+",		""	,   	"zzzzzz",  				.T.,;
								SE1->(Recno())	)
					LjGravaLog( lScreen, cNumOrc, "LjGrvFin -31) depois da funcao Fa440CalcB")
				EndIf

		Next nI
	EndIf
	
	aRecSE1 := AClone(aRegSE1)
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criação de  NCC com os valores dos Descontos concedidos³
//³     pelo Cenario de vendas ativo/regras de Desconto.  ³
//³				Somente com Release 11.5 ativo			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lR5 .AND. lCenVenda .AND. FindFunction("LJSelIncTit")
	aDescNCC := LjGetCVar()
	If Len(aDescNcc) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Execulta Funcao LJSelIncTit que Gera NCC e verifica se³
		//³execulta via WebService.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LJSelIncTit(aDescNCC, "SL1")  
    EndIf
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RcLojMexºAutor  ³ Vendas Clientes    º Data ³ 18/06/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao grava o valor dos impostos nos titulos a receber   º±±
±±º          ³gerados.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RcLojMex(_lScreen)

Local aArea		:= GetArea()    
Local aTotal1	:= {}
Local aTotal2	:= {}
Local aTotal3	:= {}
Local aTotal4	:= {}
Local aTotal5	:= {}
Local aTotal6	:= {}     

Local aBase1	:= {}
Local aBase2	:= {}
Local aBase3	:= {}
Local aBase4	:= {}
Local aBase5	:= {}
Local aBase6	:= {}     

Local cSerie	:= SF2->F2_SERIE
Local cNumero	:= SF2->F2_DOC
Local cChaveSE1	:= xFilial("SE1")+cNumero+cSerie
Local lExistE1	:= SE1->(FieldPos("E1_VALIMP1")) > 0 .And.;
					SE1->(FieldPos("E1_VALIMP2")) > 0 .And.;
					SE1->(FieldPos("E1_VALIMP3")) > 0 .And.;
					SE1->(FieldPos("E1_VALIMP4")) > 0 .And.;
					SE1->(FieldPos("E1_VALIMP5")) > 0 .And.;
					SE1->(FieldPos("E1_VALIMP6")) > 0
Local lVerCpoE1	:=  SE1->(FieldPos("E1_ALQIMP1")) > 0 .And.;
					SE1->(FieldPos("E1_ALQIMP2")) > 0 .And.;
					SE1->(FieldPos("E1_ALQIMP3")) > 0 .And.;
					SE1->(FieldPos("E1_ALQIMP4")) > 0 .And.;
					SE1->(FieldPos("E1_ALQIMP5")) > 0 .And.;
					SE1->(FieldPos("E1_ALQIMP6")) > 0 .And.;
					SE1->(FieldPos("E1_BASIMP1")) > 0 .And.;
					SE1->(FieldPos("E1_BASIMP2")) > 0 .And.;
					SE1->(FieldPos("E1_BASIMP3")) > 0 .And.;
					SE1->(FieldPos("E1_BASIMP4")) > 0 .And.;
					SE1->(FieldPos("E1_BASIMP5")) > 0 .And.;
					SE1->(FieldPos("E1_BASIMP6")) > 0
					
Local nValImp1	:= SF2->F2_VALIMP1   // Busca valor generado en la facturacion
Local nValImp2	:= SF2->F2_VALIMP2   // Busca valor generado en la facturacion
Local nValImp3	:= SF2->F2_VALIMP3   // Busca valor generado en la facturacion
Local nValImp4	:= SF2->F2_VALIMP4   // Busca valor generado en la facturacion
Local nValImp5	:= SF2->F2_VALIMP5   // Busca valor generado en la facturacion
Local nValImp6	:= SF2->F2_VALIMP6   // Busca valor generado en la facturacion
Local nConta	:= 0
Local nI		:= 0
Local cTes		:= ""
Local aImps		:= {}
Local cBase		:= ""
Local lScreen	:= If(_lScreen == NIL, .T.,_lScreen)
Local nPosTes	:= If(lScreen,aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_TES" }),0)

If lImpCupFis
	If lScreen
		If Len(aColsDet) > 1
			For nI := 1 to Len(aColsDet)
				If !aColsDet[nI][Len(aHeaderDet)+1]
					cTes := aColsDet[nI][nPosTes]
					Exit
				Endif
			Next
		Endif
	Else
		SL2->( DbSetOrder( 1 ) )
		If SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
			cTes := SL2->L2_TES
		EndIf
	EndIf
	aImps := TesImpInf(cTES)
	If Len(aImps) > 0
		cBase := SubStr(aImps[1][2],Len(aImps[1][2]),1)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente efetua o processamento se os campos do E1 e E2 para lançamento dos impostos variaveis existirem.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistE1
	// No estoy tratando IVA con retencion. Tendra que prever.
	aTotal1 := CondLoja(nValImp1) // Genera el IVA igual em todas as parcelas
	aTotal2 := CondLoja(nValImp2) // Genera el IVA igual em todas as parcelas
	aTotal3 := CondLoja(nValImp3) // Genera el IVA igual em todas as parcelas
	aTotal4 := CondLoja(nValImp4) // Genera el IVA igual em todas as parcelas
	aTotal5 := CondLoja(nValImp5) // Genera el IVA igual em todas as parcelas
	aTotal6 := CondLoja(nValImp6) // Genera el IVA igual em todas as parcelas
	       
	aBase1 := CondLoja(SF2->F2_BASIMP1) // Genera el Base IVA igual em todas as parcelas
	aBase2 := CondLoja(SF2->F2_BASIMP2) // Genera el Base IVA igual em todas as parcelas
	aBase3 := CondLoja(SF2->F2_BASIMP3) // Genera el Base IVA igual em todas as parcelas
	aBase4 := CondLoja(SF2->F2_BASIMP4) // Genera el Base IVA igual em todas as parcelas
	aBase5 := CondLoja(SF2->F2_BASIMP5) // Genera el Base IVA igual em todas as parcelas
	aBase6 := CondLoja(SF2->F2_BASIMP6) // Genera el Base IVA igual em todas as parcelas
	
	DbSelectArea("SE1")
    cChaveSE1	:= xFilial("SE1")+cSerie+cNumero
	DbSetOrder(1)
	DbSeek(xFilial("SE1")+cSerie+cNumero)
	nConta 		:= 1
	While !Eof() .And. E1_FILIAL+E1_PREFIXO+E1_NUM == cChaveSE1		
		RecLock("SE1",.F.)                  
		If Len(aTotal1) > 0 .AND. Len(aTotal1)>= nConta
			SE1->E1_VALIMP1 := aTotal1[nConta]
			If lVerCpoE1
				SE1->E1_BASIMP1 := aBase1[nConta]
				If lImpCupFis .AND. cBase == "1"
					SE1->E1_ALQIMP1 := aImps[1][9]
				Else
					SE1->E1_ALQIMP1 := SF3->F3_ALQIMP1
				EndIf
			EndIf	
		Endif
		If Len(aTotal2) > 0.AND. Len(aTotal2)>= nConta
			SE1->E1_VALIMP2 := aTotal2[nConta]
			If lVerCpoE1				
				SE1->E1_BASIMP2 := aBase2[nConta]
				If lImpCupFis .AND. cBase == "2"
					SE1->E1_ALQIMP2 := aImps[1][9]
				Else
					SE1->E1_ALQIMP2 := SF3->F3_ALQIMP2
				EndIf
			EndIf	
		Endif
		If Len(aTotal3) > 0 .AND. Len(aTotal3)>= nConta
			SE1->E1_VALIMP3 := aTotal3[nConta]
			If lVerCpoE1				
				SE1->E1_BASIMP3 := aBase3[nConta]
				If lImpCupFis .AND. cBase == "3"
					SE1->E1_ALQIMP3 := aImps[1][9]
				Else
					SE1->E1_ALQIMP3 := SF3->F3_ALQIMP3
				EndIf
			EndIf	
		Endif
		If Len(aTotal4) > 0.AND. Len(aTotal4)>= nConta
			SE1->E1_VALIMP4 := aTotal4[nConta]
			If lVerCpoE1				
				SE1->E1_BASIMP4 := aBase4[nConta]
				If lImpCupFis .AND. cBase == "4"
					SE1->E1_ALQIMP4 := aImps[1][9]
				Else
					SE1->E1_ALQIMP4 := SF3->F3_ALQIMP4
				EndIf
			EndIf	
		Endif					
		If Len(aTotal5) > 0 .AND. Len(aTotal5)>= nConta
			SE1->E1_VALIMP5 := aTotal5[nConta]
			If lVerCpoE1
				SE1->E1_BASIMP5 := aBase5[nConta]
				If lImpCupFis .AND. cBase == "5"
					SE1->E1_ALQIMP5 := aImps[1][9]
				Else
					SE1->E1_ALQIMP5 := SF3->F3_ALQIMP5
				EndIf
			EndIf	
		Endif					
		If Len(aTotal6) > 0.AND. Len(aTotal6)>= nConta
			SE1->E1_VALIMP6 := aTotal6[nConta]
			If lVerCpoE1				
				SE1->E1_BASIMP6 := aBase6[nConta]
				If lImpCupFis .AND. cBase == "6"
					SE1->E1_ALQIMP6 := aImps[1][9]
				Else
					SE1->E1_ALQIMP6 := SF3->F3_ALQIMP6
				EndIf
			EndIf	
		Endif					
		MsUnLock()
		nConta ++
	
		DbSelectArea("SE1")
		DbSkip()
	End
Endif	

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CondLojaºAutor  ³ Vendas Clientes    º Data ³ 18/06/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para avaliar condicao de pagamento                 º±±
±±º          ³                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CondLoja(nValTot)

Local aDados   := {}                                           // Array com o valor dos impostos
Local aAreaSL4 := SL4->(GetArea())                             // Area do SL4
Local nVlrBrt  := SL1->L1_VLRTOT                               // Valor Total
Local nVlrItem := Space(TamSX3("L4_VALOR")[1])                 // Valor do Item
Local cOrcament:= SL1->L1_NUM                                  // Numero do Orcamento 
Local nPercentual := 0                                         // Percentual correspondente
Local nVlrImposto := 0                                         // Valor do imposto calculado
Local nDecimais   := 2                                         // Casas decimais
Local nDiferenca  := 0                                         // Ajuste de arredondamento
Local nTotImposto := 0                                         // Total de impostos proporcionalizados

Default nValTot   := 0 

SL4->(dbSetOrder(1))
SL4->(DbSeek(xFilial("SL4")+cOrcament))
While !SL4->(EOF()) .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial("SL4") + cOrcament
	nVlrItem   := SL4->L4_VALOR
	nPercentual:= Round((( nVlrItem * 100)/ nVlrBrt),nDecimais)
	nVlrImposto:= Round(((nPercentual/100) * nValTot),nDecimais)
	nTotImposto+= nVlrImposto
	Aadd(aDados, nVlrImposto)
	SL4->(DbSkip())						
End
RestArea(aAreaSL4)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona a posicao da NCC,pois a mesma nao consta no SL4³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SL1->L1_CREDITO > 0
	nVlrItem   := SL1->L1_CREDITO
	nPercentual:= Round((( nVlrItem * 100)/ nVlrBrt),nDecimais)
	nVlrImposto:= Round(((nPercentual/100) * nValTot),nDecimais)
	nTotImposto+= nVlrImposto
	Aadd(aDados, nVlrImposto)
EndIf 

nDiferenca := nValTot - nTotImposto  

If nDiferenca > 0 .AND. Len(aDados) > 0 
	aDados[Len(aDados)]+= nDiferenca
EndIf

Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjECFxDataºAutor  ³ Vendas Clientes    º Data ³ 12/12/2003  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que compara a data do ECF com a data do sistema e fazº±±
±±º          ³a atualizacao.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjECFxData()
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
	
		If !VerifHora() 
			If lRetImp
				lRet := MsgYesNo( STR0086 + cRetorno + STR0087 + DtoC(dDataBase) + STR0088, STR0089 )//"A data do ECF ("###") é diferente da data do sistema ("###"), deseja efetuar a atualizacao da data do sistema?"###"Atenção"
		
				If ( lRet )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de entrada para atualizacao de valores e consistencias especificas  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock( "LATUDATA" )
						lRet := ExecBlock( "LATUDATA" , .F. , .F. )
					EndIf	
					dDataBase := CtoD(cRetorno)
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifico se o caixa esta aberto para o dia que foi selecionado.           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !LjCxAberto()
						lRet := .F.
						dDataBase := dDataAnt
					EndIf
				EndIf
			Else                                                    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Emite mensagem informando diferenca de 15 minutos³
				//³do sistema operacional e a impressora            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If LjAnalisaLeg(3)[1]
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
±±ºFuncao    ³LjCriaMot ºAutor  ³ Vendas Clientes    º Data ³ 23/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria um motivo especifico para o SIGALOJA                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjCriaMot()  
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
±±ºFuncao    ³LjAltSerie ºAutor ³ Vendas Clientes    º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Troca a serie automatica da estacao                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAltSerie( cEstacao, cDoc )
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
		
		cDocAtu := LjValcDoc( cDoc )
		
	 	If Val(cDocAtu) == Val(SubStr(cCOO,1, Len(SLG->LG_TAMSER) ))
	 	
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
±±ºFuncao    ³LjLJNSrDispºAutor ³ Vendas Clientes    º Data ³  14/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica o numero de serie disponivel para a estacao       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJNSrDisp()    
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
±±ºFuncao    ³ LjInclSF2 ºAutor ³ Vendas Clientes    º Data ³  26/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui o cabecalho da NF de Saida (SF2)                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ cNumNota = Nr. da NF                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjInclSF2(cNumNota, lImpCupFis, cSerie, cFirst)

Local nCount     	:= 0										// Usada em lacos For..Next
Local nPosSign 		:= 0										// Posicao do sinal dentro da string
Local cTiposDoc 	:= AllTrim( SuperGetMv( 'MV_ESPECIE' ) )	// Tipos de documento (busca no param. MV_ESPECIE)
Local cEspecie  	:= SPACE(5)									// Especie do Documento

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o tamanho da nota fiscal, caso haja diferenca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumNota := PadR(cNumNota,TamSx3("F2_DOC")[1])

SF2->(DbSetOrder( 1 ))
If !SF2->( DbSeek( xFilial( "SF2" )+ cNumNota + SL1->L1_SERIE + SL1->L1_CLIENTE + SL1->L1_LOJA ) )
	RecLock( "SF2", .T. )
	SF2->F2_FILIAL  := xFilial( "SF2" )
	SF2->F2_DOC     := cNumNota
	SF2->F2_SERIE   := SL1->L1_SERIE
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

	If cPaisLoc == "ARG"
		If SL1->(FieldPos( "L1_PROVENT" )) > 0 .AND. SF2->(FieldPos( "F2_PROVENT" )) > 0
			REPLACE SF2->F2_PROVENT	WITH SL1->L1_PROVENT
		EndIf
	EndIf	
	
	If SF2->(FieldPos("F2_TPFRETE")) > 0 .AND. SL1->(FieldPos("L1_TPFRET")) > 0
		SF2->F2_TPFRETE := SL1->L1_TPFRET
	EndIf

	If lImpCupFis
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
	SF2->F2_HORA	:= SubStr(Time(),1,5)
	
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
±±ºPrograma  ³LJTPNRNFS	  ºAutor³ Vendas Clientes    º Data ³  13/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o tratamento do parametro MV_LJTPNRNFS para o SIGALOJA  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGALOJA (V. Balcao e V. Assistida)                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjTpNrNFS()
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
±±ºFuncao    ³ LjLogTef  ºAutor ³ Vendas Clientes    º Data ³  19/07/06   º±±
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
Function LjLogTef()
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
   cDirLog  := "\AUTOCOM\TEF"+cEmpAnt+StrTran(Alltrim(cFilAnt)," ","")+"\"
EndIf

Return (cDirLog)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ LjIncluiNCC ºAutor ³  Vendas Clientes   º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui/atualiza na SE1 as NCC utilizadas na venda quando o   º±±
±±º          ³ parametro parcialmente MV_LJCPNCC estiver igual a 1          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ LjIncluiNCC( ExpA1,  ExpN2,  ExpN3,  ExpC4,					³±±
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
Static Function LjIncluiNCC(aNCCItens, 	nNccUsada, 	nNccGerada,   cL1Doc, ;
							cParcela	, cOrigem	, lUsaSPB	, cL1Serie	,;
							aVendedor	, aNewNCC )
Local nContaNCC		:= 0												// Variavel para contar as NCC's selecionadas durante a venda
Local nValorNCC		:= 0												// Variavel que identifica o valor que esta faltando a ser baixado da NCC
Local nRatFrete		:= 0												// Rateio do Frete
Local nTPCompNCC    := SuperGetMV("MV_LJCPNCC",,1)						//Tratamento para compensacao de NCC 1-Compensacao atual 2 - Nova Compensacao
Local nDecimal		:= TamSX3("E1_BASCOM1")[2] 							// N@ de decimais considerados no calculo         
Local lGeraSE1 		:= .T.												// Gera NCC
Local nVend			:= 0												// Contador de loop para vendedores 
Local lR5			:= GetRpoRelease("R5")    							// Indica se o release e 11.5

DEFAULT aNewNCC		:= {}												//Array com as Notas de Créditos informadas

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
	
				If (cOrigem == "LOJA701" .AND. SL1->L1_TIPO=="P") .OR. (cOrigem == "LOJA010" .AND. SL1->L1_TIPO=="P")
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

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se usar data de validade na NCC altera data de vencimento da NCC	   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lR5 .AND. SuperGetMV("MV_LJVLNCC",,.F.)			
					REPLACE SE1->E1_VENCTO	WITH (dDataBase + SuperGetMV("MV_LJDTNCC",,0))					
				Else
					REPLACE SE1->E1_VENCTO	WITH SL1->L1_EMISNF	
				Endif					
				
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
					nBaseCom := Round(SE1->E1_VLCRUZ ,nDecimal) //Round((aVendedor[nVend][3] / SL1->L1_VLRLIQ) * SE1->E1_VLCRUZ,nDecimal )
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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Adiciona as informacoes da NCC gerada. ³ // 
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				AADD(aNewNCC,{SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_EMISSAO,SE1->E1_VENCREA,SE1->E1_VALOR,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_MOEDA } )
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
±±ºFuncao    ³ LjInMovNCC  ºAutor ³  Vendas Clientes   º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui na SE5 os dados da NCC e baixa os titulos da SE1 con- º±±
±±º          ³ forme a necessidade                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ LjInMovNCC( ExpA1,  ExpN2,  ExpC3,  ExpN4, N5, N6)			³±±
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
Static Function LjInMovNCC(	aNccItens,	nRndMoed1,	cDocCred,	nRecnoSE1, ;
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
		//³LjInSE5( dData, 		Tipo, 		TipoDoc,	Benef, ;   ³
		//³			Valor, 		Moeda,		Saldo, 		DtDigit, ; ³
		//³			Naturez, 	DtDispo,	Banco,		Agencia, ; ³
		//³			Conta,		RecPag, 	MotBX,		Prefixo, ; ³
		//³			Numero,		Parcela, 	CliFor,		Cliente, ; ³
		//³			Loja,		Histor, 	Document	,Seq)      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If lGravaSE5
			LjInSE5(SL1->L1_EMISNF, 		SE1->E1_TIPO, 		cTipoDoc,				cBenef, ;  
					nValor, 				"01",				SE1->E1_SALDO, 			dDataBase, ;
					SE1->E1_NATUREZ, 		SE5->E5_DATA,		SL1->L1_OPERADO,		".", ;
					".",					"R", 				"CMP",					SE1->E1_PREFIXO, ;		
					SE1->E1_NUM,			SE1->E1_PARCELA, 	SE1->E1_CLIENTE,		SE1->E1_CLIENTE, ;
					SE1->E1_LOJA,			STR0010, 			cDocCred,				cSeqBxCp)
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
		//³LjInSE5( dData, 		Tipo, 		TipoDoc,	Benef, ;   ³
		//³			Valor, 		Moeda,		Saldo, 		DtDigit, ; ³
		//³			Naturez, 	DtDispo,	Banco,		Agencia, ; ³
		//³			Conta,		RecPag, 	MotBX,		Prefixo, ; ³
		//³			Numero,		Parcela, 	CliFor,		Cliente, ; ³
		//³			Loja,		Histor, 	Document,	Seq)       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGravaSE5
			LjInSE5(dDataBase, 			SE1->E1_TIPO, 		cTipoDoc,			cBenef, ;  
					nValor, 			cMoeda,				nSaldo, 			dDataBase, ;
					SE1->E1_NATUREZ,	SE5->E5_DATA,		SE1->E1_PORTADO,	".", ;
					".",				"R", 				"CMP",				SE1->E1_PREFIXO, ;		
					SE1->E1_NUM,		SE1->E1_PARCELA, 	SE1->E1_CLIENTE,	SE1->E1_CLIENTE, ;		
					SE1->E1_LOJA,		STR0010, 			cDocNCC,			cSeqBxCp)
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
±±ºFuncao    ³ LjInSE5     ºAutor ³  Vendas Clientes   º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui na SE5 conforme os parametros informados				º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ LjInSE5( ExpD1,  ExpC2,  ExpC3,  ExpC4, 						³±±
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
Static Function LjInSE5(dData, 		cTipo, 		cTipoDoc,	cBenef, ;  
						nValor, 	cMoeda,		nSaldo, 	dDtDigit, ;
						cNaturez, 	dDtDispo,	cBanco,		cAgencia, ;
						cConta,		cRecPag, 	cMotBX,		cPrefixo, ;		
						cNumero,	cParcela, 	cCliFor,	cCliente, ;		
						cLoja,		cHistor, 	cDocument,	cSeq)
DEFAULT cSeq := ""

RecLock("SE5",.T.)
SE5->E5_FILIAL	:= xFilial("SE5")
SE5->E5_FILORIG	:= SE1->( xFilial( "SE1" ) )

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

If cTipo $ "NCC/CR "
	REPLACE SE5->E5_SEQ 	WITH cSeq 
EndIf
SE5->(MsUnlock())

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjMsgGrvTudo ºAutor  ³ Vendas Clientes     º Data ³05/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mensagem de erro e grava o erro                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³LjMsgGrvTudo(ExpL1, ExpC2, ExpC3)						       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ LjMsgGrvTudo( ExpL1, ExpC2, ExpC3)					       ³±±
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
Static Function LjMsgGrvTudo( lScreen, cNumOrc, cTexto)
Local cError  := STR0075 + cEmpAnt + STR0076 + cFilAnt + "  " + DToC(dDataBase) + "  " + Time() + ;
                 Chr(10) + cTexto + Chr(10)  // "Empresa:" ### " Filial:"

If !lScreen
	ConOut(Repl("*",40)+Chr(10)+Chr(10)+cError)
	ConOut(STR0077)  //'Este registro possui inconsistencias.'
	conOut(STR0078+Chr(10)+Repl("*",40))  //'Corrija-o e altere o L1_SITUA de "ER" Para "RX".'
EndIf

LjGravaLog( lScreen, cNumOrc, cTexto)
MsgStop(cTexto)

Return .T.  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjGravaLog ºAutor  ³ Vendas Clientes     º Data ³05/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o log                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ LjGravaLog(ExpL1, ExpC2, ExpC3)					          ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ LjGravaLog(ExpL1, ExpC2, ExpC3)						      ³±±
±±³			 ³ 			                                                  ³±±
±±³			 ³ ExpL1 - Se esta utlizando venda assistida                  ³±±
±±³			 ³ ExpC2 - Numero do Orcamento                                ³±±
±±³			 ³ ExpC3 - Texto a ser gravado                 		          ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGravaLog( lScreen, cNumOrc, cTexto )  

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
±±ºPrograma  ³ LjGravaErr ºAutor  ³ Vendas Clientes     º Data ³06/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava erro no SL1                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ LjGravaErr()            								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjGravaErr()

RecLock("SL1", .F.)
REPLACE	SL1->L1_SITUA WITH "ER"
SL1->(MsUnlock())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjVerifGrv ºAutor  ³ Vendas Clientes     º Data ³14/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a venda foi grava corretamente                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ LjVerifGrv()            								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjVerifGrv( cDoc   , cSerie, cCliente, cLoja,;
						    cNumOrc )   
						    
Local cNumDoc := PadR(cDoc,TamSX3("F2_DOC")[1])	//Codigo do documento


//SF2 - indice 1 - F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
SF2->( DbSetOrder( 1 ) )
If ! SF2->( DbSeek( xFilial( "SF2" ) + cNumDoc + cSerie  + cCliente + cLoja) )
	LjGravaLog(.T., cNumOrc, "ERRO - SF2 nao encontrado Doc->" + cDoc + " Serie->" + cSerie + " Cliente->" + cCliente + " Loja->" + cLoja)
	Return .F.
EndIf
                                      
//SD2 - indice 3 - D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
SD2->( DbSetOrder( 3 ) )
If ! SD2->( DbSeek( xFilial( "SD2" ) + cNumDoc + cSerie + cCliente + cLoja) )
	LjGravaLog(.T., cNumOrc, "ERRO - SD2 nao encontrado Doc->" + cDoc + " Serie->" + cSerie + " Cliente->" + cCliente + " Loja->" + cLoja)
 	Return .F.
EndIf     

//Verificar se o L1_DOC e L1_SERIE foram gravados 
SL1->( DbSetOrder( 1 ) )
If SL1->( DbSeek( xFilial( "SL1" ) + cNumOrc) )
	If Empty( SL1->L1_DOC ) .OR. (Empty( SL1->L1_SERIE) .AND. !Empty(SuperGetMV("MV_LOJANF")))
		If Empty( SL1->L1_DOCPED ) .OR. Empty( SL1->L1_SERPED )
			LjGravaLog(.T., cNumOrc, "ERRO - SL1 ou L1_DOC ou L1_SERIE esta vazio")
    	 	Return .F.
	 	EndIf
 	EndIf
Else
	LjGravaLog(.T., cNumOrc, "ERRO - Nao encontrou ou registro no SL1 Orcamento->" + cNumOrc)
	Return .F.	
EndIf     

Return .T.                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjGrvTran  ºAutor  ³ Vendas Clientes     º Data ³21/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a venda foi grava corretamente                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ LjGrvTran()            								      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Nenhum						  							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                
Static Function LjGrvTran(	lScreen, 		cNumOrc, 		aSL1, 			aSL2		,;
							lImpCupFis, 	aNotas, 		cNumNota, 		cSerie		,;
							nMaxItens, 		aImpsSF2, 		nTotLiq, 		nTotImp		,;
							nTotDesc , 		nBaseDup, 		nDecimais, 		nBasePS2	,;
							nValPS2	 , 		nBaseCF2, 		nValCF2, 		aRecSE1		,;
							aVlrAcres, 		cMV_TPNRNFS, 	lFinanceiro, 	nNccUsada	,;
							aNccItens,		nNccGerada,		aReceb,			aImpCheque	,;
							nMoedaCor,		nNumItens,		nFrete	  ,		nSeguro	   	,;
							nDespesa ,		nCheck,         cLQFrete,		lRetIncSx5	,;
							aAcrFin	 ,		lPedFin,		cCgcCli,		cNomeCli	,;
							lNfManual,      cEspecNf,		aBreakNota,		aNewNCC		,;
							cTpGeraGdp	,	nOpc)
							
Local nTotItens		:= LjxTotItens()								// Valor total dos itens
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
Local nBaseImp		:= 0											// Base do imposto calculado
Local nValImp		:= 0											// Valor do imposto calculado
Local aLivro 		:= {}											// Array utilizado na gravacao do livro fiscal - Localizacoes 
Local nValIcm		:= 0											// Valor total do ICMS
Local nValIpi		:= 0											// Valor total do IPI
Local nBrIcms		:= 0											// Valor total de base do ICMS Retido
Local nIcmsRet  	:= 0											// Valor total de ICMS Retido
Local nValPIS    	:= 0											// Valor total do PIS
Local nValCSLL   	:= 0											// Valor total do CSLL
Local nValCOFI   	:= 0											// Valor total do COFINS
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
Local nZ			:= 0						    				// Utilizado para contadores diversos
Local i				:= 0						    				// Utilizado para contadores diversos
Local nVlrAcreFin	:= 0											//Total do Acrescimo Financeiro.
Local lLJGRVAD2 	:= ExistBlock( "LJGRVAD2" )						// Ponto de entrada antes da gravacao do SD2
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
Local lGerInt       := SuperGetMv("MV_LJGRINT",.F.,.F.) 			// Verifica se tem integracao ou nao
Local nBaseRed      := 0                                            // Valor da base reduzida
Local lHabArred 	:= SuperGetMv("MV_LJIPECF",,.F.)  				// calcula o imposto conforme o ECF
Local nValICMs		:= 0
Local nVlTotDesp    := 0                                            // Valor total das despesas
Local nTotDescFrt   := 0                                            // Total de desconto (Front Loja)
Local nVlrAcrs      := 0                                           	// Total de Acrescimo
Local lLjDespa		:= SuperGetMv("MV_LJDESPA",,.F.) .AND. GetRpoRelease("R5")	 	// Habilita desconto por Adm e banco
Local cPafMd5		:= "" 											//Chave MD5

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lLjcFid 		:= SuperGetMv("MV_LJCFID",,.F.) .AND.; 
						CrdxInt() .AND. GetRpoRelease("R5")			//Indica se a recarga de cartao fidelidade esta ativa
Local lRetFid		:= .F.											//Indica se o movimento do cartao fidelidade foi processado com sucesso
Local lMvLjPdvPa    := FindFunction("LjxBGetPaf") .AND.;
						 LjxBGetPaf()[2]							//Indica se é pdv  
Local aSE1			:= {}											//Carrega Array para titulo de patrocinio de banco
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacoes³
//³Paises:Chile/Colombia-F1CHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aItens		:= {}											//Itens das notas geradas a partir da venda, quando o numero de itens venda exceder o limite e a nota original for divida em mais de uma - Release 11.5 - Chile
Local nPosBreak		:= 0											//Posicao da nota no array aBreakNota - Release 11.5 - Chile
Local lLocR5 		:= cPaisLoc $ "CHI|COL" .AND. GetRpoRelease("R5")
Local lCFolChiR5	:= GetRpoRelease ("R5") .AND. ;
						SuperGetMv("MV_CTRLFOL",.F.,.F.) .AND. ;
						cPaisLoc$"CHI" .AND. !lFiscal         		//Localizao CHILE, Release 11.5, Controle de Formulariios Ativo,Usuario nao fiscal
Local cNumOrcPai	:= Iif(!lScreen,SL1->L1_ORCRES,M->LQ_NUM) 		//Numero do orcamento pai
Local nTotImpIt		:= 0											//Total de impostos do item
Local nVlrTrocoAux	:= 0											//Variável auxiliar para o troco do produto
Local nVlrDescItem	:= 0											//Variável auxiliar para soma do desconto, caso haja desconto no item
Local nVlrCredDesc	:= 0											//Variável que trata a soma do L1_CREDITO com L2_VALDESC

Private cEspecie  	:= ""									   		// Cupom fiscal ou NF

DEFAULT cLQFrete	:= "" 											// Recebe conteudo do campo LQ_TPFRET 1- CIF 2- FOB							 
DEFAULT lRetIncSx5  := .F.											// Verifica se já atualizou o SX5 
DEFAULT lPedFin		:= .F.									        // Indica se e um pedido
DEFAULT aAcrFin     := {}
DEFAULT cEspecNf    := Nil                                          // Especie do documento
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Localizacoes³
//³Paises:Chile/Colombia-F1CHI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT aBreakNota	:= {}											//Notas geradas a partir da venda, quando o numero de itens venda exceder o limite e a nota original for divida em mais de uma.
DEFAULT aNewNCC		:= {}											//Array com as Notas de Créditos informadas
DEFAULT	cTpGeraGdp	:= GDP_NO
DEFAULT nOpc		:= 3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Begin Transaction³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjGravaLog(lScreen, cNumOrc, '1) LOJXFUNC -- LjGrvTudo ' + Replicate('-',40) + Chr(13) + Chr(10) + ;
                             '	2) cEstacao = '            + cEstacao + Chr(13) + Chr(10) + ;
                                '	3) lFiscal = '             + If(lFiscal,'.T.','.F.') + Chr(13) + Chr(10) + ;
                                '	4) cUsuario = '            + cUserName + Chr(13) + Chr(10) + ;
                                '	5) xNumCaixa() = '         + xNumCaixa() + Chr(13) + Chr(10) + ;
                                '	6) lImpCupFis = '          + If(lImpCupFis,'.T.','.F.') + Chr(13) + Chr(10) + ;				                                
                                '	7) L1_DOC = '              + SL1->L1_DOC + Chr(13) + Chr(10) + ;
                                '	8) L1_SERIE = '            + SL1->L1_SERIE + Chr(13) + Chr(10) + ;				                                
                                '	9) Tem Log = '            + Subs(LJGetProfile("LOGERRO"),1,1) + Chr(13) + Chr(10) + ;				                                
                                '	10) Tem Monitoramento = '            + Subs(LJGetProfile("LOGERRO"),4,1) + Chr(13) + Chr(10) + ;				                                
                                '	11) BEGIN TRANSACTION')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³So devem ser atualizadas as SL1, SL2 e SF2 quando a venda for venda assistida³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lScreen
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da SL1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Lj7GeraSL( "SL1", aSL1, .F., .F. )       
	LjGravaLog( lScreen, cNumOrc , 'Atualizou SL1')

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
		
		LjGravaLog( lScreen, cNumOrc , 'Atualizou SL2')
		
		DbSelectArea("SL2")
		DbSkip()
	End
EndIf		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh para fazer o controle do numero da nota pelo SD9 (qdo ³
//³ cMV_TPNRNFS for igual a "3" e nao for impressao de cupom)            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMV_TPNRNFS == "3" .AND. !lImpCupFis
	aAdd( aNotas, { cSerie,  MA461NumNf( .T., cSerie ) } )
	cSerie 		:= aNotas[nNotaAtu][1]
	cNumNota 	:= aNotas[nNotaAtu][2]	
    LjGravaLog( lScreen, cNumOrc, '11) cSerie = '   + cSerie + Chr(13) + Chr(10) + ;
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
	ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0006+SL1->L1_NUM)	// "Filial " ### "." "Iniciando gravacao do orcamento: "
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
		SL1->L1_EMISNF := dDataBase
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³Identifica se sera gerado nota fiscal e se o numero de itens³
	//³na nota eh maior que o maximo configurado                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nCheck == 2 .AND. nNumItens > nMaxItens) .OR. !lScreen
		If SL1->L1_FRETE > 0 .OR. SL1->L1_DESPESA > 0 .OR. SL1->L1_SEGURO > 0
			nFrete 		:= SL1->L1_FRETE    	// Valor do Frete
			nDespesa    := SL1->L1_DESPESA   	// Valor das despesas
			nSeguro     := SL1->L1_SEGURO		// Valor do seguro
		EndIf
		If !lScreen
			nVlTotDesp := nFrete + nDespesa + nSeguro 
		EndIf   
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Chile - Guia de Despacho - F2CHI            ³
	//³Quando for gerada Guia de Despacho parcial, ou seja ,	  ³
	//³no minimo um item com entrega do tipo 3, repososiciona na  ³
	//³SL1 no orcamento PAI, para obter todos os itens da venda   ³
	//³e inclui-los na factura									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCFolChiR5 .AND. (cTpGeraGdp $ GDP_PARCIAL)							
		aAreaSL1 := SL1->(GetArea())
		DbSelectArea("SL1")    
	    DbSetOrder(1)
	    If !DbSeek (xFilial("SL1") + cNumOrcPai)
			SL1->(RestArea())
		EndIf								
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia gravacao do SD2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL2->(DbSetOrder(1))
	SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
	While SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Chile - Guia de Despacho - F2CHI       ³
		//³Se estiver gravando incluido na factura item com tipo ³
		//³de entrega 3,incluir apenas os itens reservados       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lCFolChiR5
			If (cTpGeraGdp $ GDP_TOTAL) .AND. !(SL1->L1_PEDRES==SL2->L2_PEDRES  .AND. !Empty(SL2->L2_PEDRES) .AND. SL2->L2_ENTREGA == "3" .AND. !Empty(SL2->L2_RESERVA))
				SL2->(DbSkip())			
				Loop			
			EndIf 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³GUIA DE DESPACHO PARCIAL/TOTAL - Nao incluir na factura os       ³
			//³itens de venda com entrega tipo 1 durante a gravacao do orcamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpGeraGdp $ GDP_TOTAL + ";"+ GDP_PARCIAL .AND. SL2->L2_ENTREGA == "1" .AND. nOpc == 3
				SL2->(DbSkip())			
				Loop			
			EndIf			
		EndIf	
		
		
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
		LjInclSF2(cNumNota,	lImpCupFis, cSerie, cFirst)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Localizacoes				³                                                    
		//³Incluir nro e serie no array aBreakNota 	³
		//³para controle de quebra de factura		³	
		//³Paises:Chile/Colombia - F1CHI/F2CHI		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
 		If lLocR5
 			LjAddBrkNF (@aBreakNota	,@aItens	,SL2->L2_ENTREGA	,cNumNota,;
						cSerie		,cTpGeraGdp	,nOpc)		
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estourou o maximo de itens por nota!³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nItens > nMaxItens 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena o numero da nota atual a ser fechada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cNumNFFech	:= cNumNota

			LjGravaLog( lScreen, cNumOrc, '13) Antes da LjGrvSF2' + Chr(13) + Chr(10) + ;
                                          '	14) nItens = '         + AllTrim(STR(nItens))+ Chr(13) + Chr(10) + ;
                                          '	15) nMaxItens = '      + AllTrim(STR(nMaxItens)) )			                                                

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Preenche a nota atual e limpa os acumuladores para gerar a continuacao da nota.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LjGrvSF2( .F.		,lImpCupFis		,@cNumNota	,cFirst	,;
			         aImpsSF2 	,nTotLiq		,nTotImp	,cSerie	,;
			         nTotDesc 	,@nBaseDup		,Nil		,Nil	,;
			         Nil		,Nil			,lScreen    ,aTotais,;
			         lRetIncSx5)

			LjGravaLog( lScreen, cNumOrc, '16) Depois da LjGrvSF2')
            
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
			EndIf

			If !lImpCupFis
			
				nNotaAtu++
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se eh para fazer o controle do numero da nota pelo SD9 (qdo ³
				//³ cMV_TPNRNFS for igual a "3". Como ja' pegou o numero da nota no      ³
				//³ inicio da rotina, pega agora somente quando for outra NF (no caso da ³
				//³ quantidade de itens ser maior que a quantidade por nota.             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nNotaAtu > 1
					If cMV_TPNRNFS == "3"
						aAdd( aNotas, { cSerie,  MA461NumNf( .T., cSerie ) } )
					EndIf						
					cSerie	 := aNotas[nNotaAtu][1]
					cNumNota := aNotas[nNotaAtu][2]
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
							  SA1->A1_TIPO    , NIL           , NIL , .F. , ;
						   	  "SB1"           )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava o cabecalho da nova NF gerada  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					LjInclSF2(cNumNota,	lImpCupFis, cSerie, cFirst)												
								
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Release 11.5 - Localizacoes				³                                                    
					//³Incluir nro e serie no array aBreakNota 	³
					//³para controle de quebra de factura		³	
					//³Paises:Chile/Colombia - F1CHI/F2CHI		³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			 		If lLocR5
			 			LjAddBrkNF (@aBreakNota	,@aItens	,SL2->L2_ENTREGA	,cNumNota,;
									cSerie		,cTpGeraGdp	,nOpc)		
					EndIf
								    				
				EndIf							                    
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

					//Nit e nome de terceiros - Bolivia
			    	If cPaisLoc == "BOL" .AND. SF3->(FieldPos("F3_NIT")) > 0 .AND. SF3->(FieldPos("F3_RAZSOC")) > 0
	
			    		//Grava o NIT de terceiro
			    		nPos := aScan(aLivro[1],"F3_NIT")
			    		If nPos == 0
			    			AAdd(aLivro[1],"F3_NIT")
			    			AAdd(aLivro[2],"")
			    			nPos := Len(aLivro[1])
			    		EndIf
			    		aLivro[2][nPos] := cCGCCli
	
			    		//Grava o nome de terceiro
			    		nPos := aScan(aLivro[1],"F3_RAZSOC")
			    		If nPos == 0
			    			AAdd(aLivro[1],"F3_RAZSOC")
			    			AAdd(aLivro[2],"")
			    			nPos := Len(aLivro[1])
			    		EndIf
			    		aLivro[2][nPos] := cNomeCli
			    		
			    	EndIf
					
					If !lFisLivro
						GravaLivro( @aLivro , SL1->L1_SERIE , cNumNFFech, cCGCCli )
					EndIf
					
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
			aTotais  := {0,0,0}

		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Chile - Guia de Despacho - F2CHI      ³
		//³Se estiver gravando Factura de venda associada a uma ³
		//³guia de despacho parcial, nao atualizar os dados do  ³
		//³documento na SL2 pois a mesma esta posicionada       ³
		//³no orcamento pai.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(lCFolChiR5 .AND. cTpGeraGdp == GDP_PARCIAL)
			If !lImpCupFis
				RecLock("SL2",.F.)		
				SL2->L2_DOC   := SL1->L1_DOC
				SL2->L2_SERIE := SL1->L1_SERIE
				SL2->(MsUnlock())						
			EndIf
		EndIf	
		
		cProxNum := ProxNum()
		
   		nVlrDescItem	+= SL2->L2_VALDESC // Esta variável será usada caso haja pagamento com NCC em localidade com troco para verificar se há desconto no item
   		
		LjGravaLog( lScreen, cNumOrc, 'Antes do bloco  LJGRVAD2')			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada antes da gravacao do SD2                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lLJGRVAD2
			ExecBlock( "LJGRVAD2", .F., .F. )
		EndIf                                                               
		LjGravaLog( lScreen, cNumOrc, 'Depois do bloco  LJGRVAD2')			
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravacao do SD2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If cPaisLoc == "BRA"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valor da Mercadoria sem Desconto e sem Acrescimo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValMerc := (SL2->L2_PRCTAB * SL2->L2_QUANT)

            If lScreen .AND. !Empty(aVlrAcres)
            
				nZ := VAL(SL2->L2_ITEM)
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
		If (nCheck == 2 .AND. nNumItens > nMaxItens) .OR. !lScreen
	   	    
	 		nTotDescFrt := SL2->L2_VALDESC + SL2->L2_DESCPRO - A410Arred(nVlrAcrs,"F3_VALOBSE") 
	 		
	   	   	MaFisAdd(	SL2->L2_PRODUTO,;							// Produto
						SL2->L2_TES,;								// Tes
						SL2->L2_QUANT,;								// Quantidade
						SL2->L2_VRUNIT,;							// Preco unitario
						If(!lScreen .AND. nTotDescFrt > 0 , nTotDescFrt, 0 ),; // Valor do desconto
						"",;                                        // Numero da NF original
						"",;										// Serie da NF original
						Nil,;										// Recno da NF original
						LjxPropItem(nTotItens, nFrete, lScreen),;  	// Valor do frete do item
						LjxPropItem(nTotItens, nDespesa, lScreen),;	// Valor da despesa do item
						LjxPropItem(nTotItens, nSeguro, lScreen),;	// Valor do seguro do item
						0,;											// Valor do frete autonomo
						a410Arred((SL2->L2_PRCTAB * SL2->L2_QUANT),"D2_TOTAL"),; 	// Valor da mercadoria
						0 )											// Valor da embalagem
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso habilitado , efetua o calculo do ICMS de acordo com o ECF ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If lHabArred
	       	LjxConfIcm(	nItens , SL2->L2_VLRITEM ,SL1->L1_EMISNF , SL1->L1_PDV ,;
        				SL2->L2_PRODUTO)
        EndIf				
        
		RecLock( "SD2",.T.)
		REPLACE SD2->D2_FILIAL		WITH xFilial("SD2")
		REPLACE SD2->D2_COD	        WITH SL2->L2_PRODUTO          
		REPLACE SD2->D2_UM			WITH SL2->L2_UM   
		
		If SL2->(FieldPos( "L2_SEGUM" )) > 0 
			REPLACE SD2->D2_SEGUM		WITH SL2->L2_SEGUM
		EndIf
			
		REPLACE SD2->D2_QUANT		WITH SL2->L2_QUANT
		If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
			REPLACE SD2->D2_PRCVEN		WITH xMoeda(SL2->L2_VRUNIT,nMoedaCor,1,SL2->L2_EMISSAO)
			REPLACE SD2->D2_TOTAL		WITH xMoeda(SL2->L2_VLRITEM,nMoedaCor,1,SL2->L2_EMISSAO)
			REPLACE SD2->D2_PRUNIT		WITH xMoeda(SL2->L2_PRCTAB,nMoedaCor,1,SL2->L2_EMISSAO)
		Else
			REPLACE SD2->D2_PRCVEN		WITH SL2->L2_VRUNIT
			REPLACE SD2->D2_TOTAL		WITH SL2->L2_VLRITEM
			REPLACE SD2->D2_PRUNIT		WITH SL2->L2_PRCTAB 
		EndIf
		REPLACE SD2->D2_TES			WITH SL2->L2_TES
		REPLACE SD2->D2_CF			WITH SL2->L2_CF
		REPLACE SD2->D2_CLIENTE		WITH SL1->L1_CLIENTE
		REPLACE SD2->D2_LOJA  		WITH SL1->L1_LOJA
		REPLACE SD2->D2_DOC			WITH cNumNota 
		REPLACE SD2->D2_PDV			WITH SL1->L1_PDV
		REPLACE SD2->D2_ORIGLAN		WITH "LO"
		REPLACE SD2->D2_EMISSAO		WITH SL1->L1_EMISNF
		REPLACE SD2->D2_GRUPO		WITH SB1->B1_GRUPO
		REPLACE SD2->D2_PESO		WITH SB1->B1_PESO 		
		REPLACE SD2->D2_CONTA		WITH SB1->B1_CONTA 		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Chile - Guia de Despacho - F2CHI       ³
		//³Gravar o valor de D2_SERIE a partir da variavel cSerie³
		//³ja que o SL1 esta posicionado no orcamento pai,que nao³
		//³tem L1_SERIE preenchido 								 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If lCFolChiR5 .AND. cTpGeraGdp == GDP_PARCIAL
			REPLACE SD2->D2_SERIE	WITH cSerie
		Else
			REPLACE SD2->D2_SERIE	WITH SL1->L1_SERIE
		EndIf


	    If HasTemplate("OTC")	
			REPLACE SD2->D2_CODGENE		WITH SL2->L2_CODGENE
			REPLACE SD2->D2_RECEITA		WITH SL2->L2_RECEITA
		EndIf	
		If cPaisLoc == "BRA"
			If cLQFrete == "2"
				nVAlFSD := (SL2->L2_VALFRE + SL2->L2_SEGURO + SL2->L2_DESPESA)
			EndIf
			If SuperGetMv("MV_ARREFAT") == "S"                        
				REPLACE SD2->D2_VALACRS	WITH Round(nVlrAcrs + nVAlFSD, nDecimais) 
			Else
				REPLACE SD2->D2_VALACRS	WITH NoRound(nVlrAcrs + nVAlFSD, nDecimais) 
			EndIf
        Else
			If lLocR5  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ	        
				//³Release 11.5 - Localizacoes³
				//³Totalizar impostos do item ³
				//³Paises: Chile/Colombia     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        	nTotImpIt	:= 0
				aTesImpInf  := TesImpInf(SL2->L2_TES)
			   	For nX := 1 to Len(aTesImpInf)	   
			    	If aTesImpInf[nX][3] == "1"  //Incide na NF			   
			     		nTotImpIt  += SL2->(FieldGet(FieldPos("L2_"+Substr(aTesImpInf[nX][2],4,7))))				     		
			      	EndIf   
			   	Next nX 	
			EndIf        
        
  			If SuperGetMv("MV_ARREFAT") == "S"				
				If lLocR5					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Release 11.5 - Localizacoes                              ³
					//³No Chile o valor do acrescimo/juros eh calculado sobre o ³
					//³valor bruto do item (considerando impostos).             ³
					//³Paises:CHILE, COLOMBIA - F1CHI                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ									
					REPLACE SD2->D2_VALACRS	WITH Round(((SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)+nTotImpIt) * SL1->L1_JUROS)/100,nDecimais)					
				Else
					REPLACE SD2->D2_VALACRS	WITH Round(((SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)) * SL1->L1_JUROS)/100,nDecimais)            
				Endif				
			Else
				If lLocR5
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Release 11.5 - Localizacoes                              ³
					//³No Chile o valor do acrescimo/juros eh calculado sobre o ³
					//³valor bruto do item (considerando impostos).             ³
					//³Paises:CHILE, COLOMBIA - F1CHI                           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					REPLACE SD2->D2_VALACRS	WITH NoRound(((SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)+nTotImpIt) * SL1->L1_JUROS)/100,nDecimais)					
				Else
					REPLACE SD2->D2_VALACRS	WITH NoRound(((SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)) * SL1->L1_JUROS)/100,nDecimais)
				EndIf				
			EndIf	
    	EndIf

		REPLACE SD2->D2_LOCAL	WITH SL2->L2_LOCAL
		REPLACE SD2->D2_TIPO	WITH "N"
		REPLACE SD2->D2_ITEM	WITH cItemNF
		REPLACE SD2->D2_ITEMPV	WITH SL2->L2_ITEM
		REPLACE SD2->D2_TP		WITH SB1->B1_TIPO
		REPLACE SD2->D2_NUMSEQ	WITH cProxNum
		REPLACE SD2->D2_EST		WITH SA1->A1_EST
		If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
			REPLACE SD2->D2_DESCON	WITH xMoeda(SL2->L2_VALDESC,nMoedaCor,1,SL2->L2_EMISSAO)
		Else
			REPLACE SD2->D2_DESCON	WITH SL2->L2_VALDESC
		EndIf
		REPLACE SD2->D2_DESC	WITH SL2->L2_DESC
		REPLACE SD2->D2_QTSEGUM WITH ConvUm(SL2->L2_PRODUTO,SL2->L2_QUANT,0,2)

		REPLACE SD2->D2_CLASFIS	WITH ( SubStr(SB1->B1_ORIGEM, 1, 1) + SF4->F4_SITTRIB )		
		
		If cPaisLoc == "BRA"
			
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
				REPLACE SD2->D2_BASEICM	WITH MaFisRet(nItens,"IT_BASEICM")
				nValICMs := MaFisRet(nItens,"IT_VALICM")
				REPLACE SD2->D2_VALICM	WITH nValICMs
			EndIf
			If cPaisLoc == "BRA" .AND. SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100 .AND. SB0->B0_ALIQRED > 0 .AND. lImpCupFis .AND. SuperGetMV("MV_MAPARES") == "N"  
   				REPLACE SD2->D2_PICM	WITH SB0->B0_ALIQRED
   				REPLACE SD2->D2_BASEICM	WITH MaFisRet(nItens,"IT_TOTAL")
   				nBaseRed    += MaFisRet(nItens,"IT_TOTAL")
			Else
   				REPLACE SD2->D2_PICM	WITH MaFisRet(nItens,"IT_ALIQICM")
   				REPLACE SD2->D2_BASEICM	WITH MaFisRet(nItens,"IT_BASEICM")
			EndIf
			REPLACE SD2->D2_BRICMS	WITH MaFisRet(nItens,"IT_BASESOL")
			REPLACE SD2->D2_ICMSRET	WITH MaFisRet(nItens,"IT_VALSOL")
			If SD2->(FieldPos("D2_DESCICM")) > 0
			   REPLACE SD2->D2_DESCICM	WITH MaFisRet(nItens,"IT_DEDICM")
			EndIf   
			If SD2->(FieldPos("D2_CFPS")) > 0
			   REPLACE SD2->D2_CFPS	WITH MaFisRet(nItens,"IT_CFPS")
			EndIf
			If SD2->(FieldPos("D2_SITTRIB" )) > 0  
				REPLACE SD2->D2_SITTRIB	WITH SL2->L2_SITTRIB
			Endif	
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
					If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
						nBaseImp := xMoeda(&("SL2->L2"+Subs(aImps[i,7],3,8)),nMoedaCor,1,SD2->D2_EMISSAO)
					Else
						nBaseImp := &("SL2->L2"+Subs(aImps[i,7],3,8))
					EndIf
					If FieldPos( cCampo ) > 0
						SD2->(FieldPut(FieldPos(cCampo),nBaseImp))
					EndIf
					nPos := Ascan( aImpsSF2,{|x| x[1] == Subs(aImps[i,8],1,10)})
					If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
						nBaseImp := xMoeda(&("SL2->L2"+Subs(aImps[i,8],3,8)),nMoedaCor,1,SD2->D2_EMISSAO)
					Else
						nBaseImp := &("SL2->L2"+Subs(aImps[i,8],3,8))
					EndIf
					If nPos == 0
						Aadd(aImpsSF2,{Subs(aImps[i,8],1,10),nBaseImp})
					Else
						aImpsSF2[nPos][02] += nBaseImp
					EndIf
				EndIf
				If Subs(aImps[i,2],3,7) == "_VALIMP"
					cCampo := Subs(aImps[i,2],1,10)
					If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
						nValImp := xMoeda(&("SL2->L2"+Subs(aImps[i,2],3,8)),nMoedaCor,1,SD2->D2_EMISSAO)
					Else
						nValImp := &("SL2->L2"+Subs(aImps[i,2],3,8))
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Acumula o total dos Impostos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//Verifica se Soma ou Subtrai valor do imposto ao valor da nota fiscal. Configuracao do campo FC_INCNOTA (1=Somar;2=Subtrair;3=Indiferente)
					If aImps[i,3] == "1" // 1=Somar
						nTotImp += nValImp
					ElseIf aImps[i,3] == "2" // 2=Subtrair
						nTotImp -= nValImp
					EndIf
					
					If FieldPos( cCampo ) > 0
						SD2->(FieldPut(FieldPos(cCampo),nValImp))
					EndIf
					nPos := Ascan( aImpsSF2,{|x| x[1] == Subs(aImps[i,6],1,10)})
					If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
						nValImp := xMoeda(&("SL2->L2"+Subs(aImps[i,6],3,8)),nMoedaCor,1,SD2->D2_EMISSAO)
					Else
						nValImp := &("SL2->L2"+Subs(aImps[i,6],3,8))
					EndIf
					If nPos == 0
						Aadd(aImpsSF2,{Subs(aImps[i,6],1,10),nValImp})
					Else
						aImpsSF2[nPos][02] += nValImp
					EndIf
					cCampo := Subs(aImps[i,10],1,10)
					If FieldPos( cCampo ) > 0
						SD2->(FieldPut(FieldPos(cCampo),aImps[i][9]))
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
			If cPaisLoc == "BOL" .AND. nMoedaCor <> 1
				REPLACE SD2->D2_VALBRUT WITH xMoeda(MaFisRet(nItens,"IT_TOTAL"),nMoedaCor,1,SL2->L2_EMISSAO)
			Else
				If lLocR5  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ	        
					//³Release 11.5 - Localizacoes³
					//³Totalizar impostos do item ³
					//³Paises: Chile/Colombia     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        	nTotImpIt	:= 0
					aTesImpInf  := TesImpInf(SL2->L2_TES)
				   	For nX := 1 to Len(aTesImpInf)	   
				    	If aTesImpInf[nX][3] == "1"  //Incide na NF			   
				     		nTotImpIt  += SL2->(FieldGet(FieldPos("L2_"+Substr(aTesImpInf[nX][2],4,7))))				     		
				      	EndIf   
				   	Next nX				   	
				   	REPLACE SD2->D2_VALBRUT WITH (SL2->L2_PRCTAB-(SL2->L2_DESCPRO+SL2->L2_VALDESC)+nTotImpIt)	
				Else					
					REPLACE SD2->D2_VALBRUT WITH MaFisRet(nItens,"IT_TOTAL")
		   		EndIf
		   	EndIf
  		EndIf
		SD2->(MsUnlock())
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Estoque - SB2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF4->F4_ESTOQUE == "S"
			If !(lCFolChiR5 .AND. (cTpGeraGdp $ GDP_PARCIAL + ";"+ GDP_TOTAL) .AND. SL2->L2_ENTREGA == "3" .AND. !Empty(SL2->L2_RESERVA))//Release 11.5 - Chile - F2CH - Item de Guia de Despacho NAO atualiza estoque.
				LjGravaLog( lScreen, cNumOrc, '24) Antes da B2AtuComD2')
				B2AtuComD2(GravaCusD2(PegaCMAtu(SD2->D2_COD , SD2->D2_LOCAL , SD2->D2_TIPO) , SD2->D2_TIPO) 	, ;
				           NIL 							, NIL 						, !Empty(SL2->L2_RESERVA)	, 0				 ,;
				           "SC0"						, NIL 						, .T.						, SL2->L2_RESERVA,;
				           Space(TamSX3("DC_ITEM")[1])	,Space(TamSX3("DC_SEQ")[1]))
				SB2->(MsUnlock())
	
		       LjGravaLog( lScreen, cNumOrc, '25) Depois da B2AtuComD2')
			EndIf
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

		LjGravaLog( lScreen, cNumOrc, '26) Antes da LjGrvSB3')
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava arquivo de demandas SB3 ao gerar SD2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		LjGrvSB3()

	    LjGravaLog( lScreen, cNumOrc, '27) Depois da LjGrvSB3')
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizacao dos impostos na tabela SL2     ³
		//³ apartir da tabela SD2, a Atualizacao do SF2³
		//³ esta na funcao LjGrvSF2                    ³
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
			LjGrVVlPre(	SL2->L2_VALEPRE	, SL1->L1_VEND  , SL2->L2_DOC , SL1->L1_ESTACAO,;
						SL2->L2_PDV		, SL1->L1_EMISNF, SL1->L1_HORA, SL1->L1_CLIENTE,;
						SL1->L1_LOJA )
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Release 11.5 - Localizacoes                  ³
		//³Verificar os itens que serao incluidos   	³
		//³na factura de acordo com  tipo de entrega	³
		//³Paises:Chile/Colombia - F1CHI/F2CHI			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If lLocR5
        	LjAddBrkIt (@aBreakNota	,@aItens			,SL2->L2_ENTREGA,cNumNota,;
        				cSerie		,SL2->(Recno())		,cTpGeraGdp		,nOpc)        										
		EndIf
                      
		SL2->(DbSkip())    
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Release 11.5 - Chile - Guia de Despacho - F2CHI            ³
	//³Quando for gerada Guia de Despacho parcial, reposiciona    ³
	//³SL1 no orcamento PAI, para obter todos os itens da venda   ³
	//³e inclui-los na factura, inclusive os que estao com pedido ³
	//³de venda.                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCFolChiR5 .AND. (cTpGeraGdp $ GDP_PARCIAL)	
		SL1->(RestArea(aAreaSL1))
		DbSelectArea("SL2")					
	EndIf

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao de gravacao do SF2³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItens > 0 
	    
		LjGravaLog( lScreen, cNumOrc, '17) Antes da LjGrvSF2' + Chr(13) + Chr(10) + ;
			                                        '	18) nItens = '         + AllTrim(STR(nItens)) + Chr(13) + Chr(10) + ;
			                                        '	19) cNumNota = '       + cNumNota + Chr(13) + Chr(10) + ;			                                            
			                                        '	20) cSerie = '         + cSerie )			                                        
	
		LjGrvSF2( .T.		, lImpCupFis, @cNumNota	, cFirst	,;
		          aImpsSF2	, nTotLiq	, nTotImp	, cSerie	,;
		          nTotDesc	, @nBaseDup	, nBasePS2	, nValPS2	,;	
				  nBaseCF2	, nValCF2	, lScreen	, aTotais	,;
				  NIL		, cCgcCli	, lNfManual	, nBaseRed)

		LjGravaLog( lScreen, cNumOrc, '21) Depois da LjGrvSF2' + Chr(13) + Chr(10) + ;
			                                        '	22) cNumNota = '        + cNumNota + Chr(13) + Chr(10) + ;			                                            
			                                        '	23) cSerie = '          + cSerie )

		If lGerInt
 			oIntVenda:Inserir("SF2", xFilial("SF2") + PADR(cNumNota,9) + PADR(cSerie,3) + SL1->L1_CLIENTE + SL1->L1_LOJA, "1", "3")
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
				
				//Nit e nome de terceiros - Bolivia
		    	If cPaisLoc == "BOL" .AND. SF3->(FieldPos("F3_NIT")) > 0 .AND. SF3->(FieldPos("F3_RAZSOC")) > 0

		    		//Grava o NIT de terceiro
		    		nPos := aScan(aLivro[1],"F3_NIT")
		    		If nPos == 0
		    			AAdd(aLivro[1],"F3_NIT")
		    			AAdd(aLivro[2],"")
		    			nPos := Len(aLivro[1])
		    		EndIf
		    		aLivro[2][nPos] := cCGCCli

		    		//Grava o nome de terceiro
		    		nPos := aScan(aLivro[1],"F3_RAZSOC")
		    		If nPos == 0
		    			AAdd(aLivro[1],"F3_RAZSOC")
		    			AAdd(aLivro[2],"")
		    			nPos := Len(aLivro[1])
		    		EndIf
		    		aLivro[2][nPos] := cNomeCli
		    		
		    	EndIf

				If !lFisLivro
					GravaLivro( @aLivro 	, SL1->L1_SERIE , cNumNota, cCGCCli		,;
							lNfManual  	)
				EndIf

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
		EndIf
	EndIf
	
	// Atualizando os campos de impostos do orcamento
	// Nao faz o RecLock no SL1 pois o registro jah vem travado da funcao LjGrvTudo
	If cPaisLoc == "BRA"
		SL1->L1_VALICM	:= nValIcm
		SL1->L1_VALIPI  := nValIpi
		SL1->L1_VALISS  := nValIss
		SL1->L1_BRICMS  := nBrIcms
		SL1->L1_ICMSRET := nIcmsRet
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o calculo do IRRF ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	If (cPaisLoc == "BRA") .AND. !Empty(SA1->A1_NATUREZ)
		DbSelectArea("SED")
		DbSetOrder(1)
		If DbSeek(xFilial("SED")+SA1->A1_NATUREZ)
			If SED->ED_CALCIRF == "S"
				If SL1->(FieldPos("L1_VALIRRF")) > 0
					REPLACE SL1->L1_VALIRRF WITH NoRound( SL1->L1_VALBRUT * (If(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, SuperGetMV("MV_ALIQIRF")) / 100) , 2)
					//Verifica primeiro o ED_PERCIRF (perc. de IRRF), caso este nao exista verifica o param. MV_ALIQIRF
				EndIf
			EndIf
		EndIf	
	EndIf	
			                                    
	LjGravaLog( lScreen, cNumOrc, '24) Antes do bloco  "LJ010SF3"')			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para gerar Livro Fiscal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("LJ010SF3")
		ExecBlock("LJ010SF3",.F.,.F.)
	EndIf
	LjGravaLog( lScreen, cNumOrc, '25) Depois do bloco  "LJ010SF3"')			
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a gravacao do F2_NEXTDOC quando o parametro MV_TPNRNFS == "3"    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cMV_TPNRNFS == "3" .AND. Len( aNotas ) > 1 .AND. !lImpCupFis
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
	LJPCCAlt("SL", { , nValPIS, nValCOFI, nValCSLL })
		
	If LJPCCRet(1) > 0
		nValPIS := LJPCCRet(1)
	EndIf

	If LJPCCRet(2) > 0
		nValCOFI := LJPCCRet(2)
	EndIf

	If LJPCCRet(3) > 0
		nValCSLL := LJPCCRet(3)
	EndIf

EndIf
If !lPedFin

	LjGravaLog( lScreen, cNumOrc, '27) Antes da LjGrvFin')
	
	LjGrvFin( lScreen   ,lFinanceiro  ,nNccUsada   ,aNccItens   ,;
	          nNccGerada ,aVendedor    ,aReceb      ,@aRecSE1    ,;
	          nValPIS    ,nValCSLL     ,nValCOFI    ,nBaseDup    ,;
	          aImpCheque ,nMoedaCor	   , .T.		,@aNewNCC) 
	
	LjGravaLog( lScreen, cNumOrc, '28) Depois da LjGrvFin')

EndIf

If ExistBlock("LJFIMGRV")
	ExecBlock("LJFIMGRV",.F.,.F.) // Tomar cuidado com impress„o dentro deste PE
EndIf

LjGravaLog( lScreen, cNumOrc, '29) Depois do ponto de entrada LJFIMGRV')
RecLock("SL1", .F.)
REPLACE		L1_SITUA	WITH	"OK"

//PAF-ECF: Gera chave MD5
If LjNfPafEcf(SM0->M0_CGC) .AND. (SL1->(FieldPos("L1_PAFMD5")) > 0) .AND. FindFunction("LjxPAFMD5")
	cPafMd5 := LjxPAFMD5("SL1")     
	REPLACE	L1_PAFMD5	WITH	cPafMd5
EndIf  

SL1->(MsUnlock())   

//PAF-ECF: Atualiza Chave MD5 SL2/SL4 para validação de registro 
If LjNfPafEcf(SM0->M0_CGC) .AND. FindFunction("LjxPAFMD5")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da SL2 para o PAF-ECF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SL2->(FieldPos("L2_PAFMD5")) > 0)	
		DbSelectArea("SL2")
		DbSetOrder(1)
		DbSeek(xFilial("SL2") + SL1->L1_NUM)
	
		While !SL2->(Eof()) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM
			RecLock("SL2",.F.)
			
			REPLACE	L2_SERPDV	WITH	SL1->L1_SERPDV
			REPLACE	L2_CONTDOC	WITH	SL1->L1_CONTDOC
			
			//Monta chave MD5 do registro
			cPafMd5 := LjxPAFMD5("SL2")            		
			REPLACE	L2_PAFMD5	WITH	cPafMd5
			
			SL2->(MsUnlock())
			SL2->(DbSkip())
		End
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados da SL4 para o PAF-ECF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SL4->(FieldPos("L4_PAFMD5")) > 0)	
		DbSelectArea( "SL4" )
		DbSetOrder( 1 )
		DbSeek( xFilial( "SL4" ) + SL1->L1_NUM )
	
		While !SL4->(Eof()) .AND. xFilial("SL4") == SL4->L4_FILIAL .AND. SL1->L1_NUM == SL4->L4_NUM	
	                
			RecLock("SL4",.F.)
			
			REPLACE	L4_SERPDV	WITH	SL1->L1_SERPDV
			REPLACE	L4_CONTDOC	WITH	SL1->L1_CONTDOC
			REPLACE	L4_DOC		WITH	SL1->L1_DOC
			REPLACE	L4_CONTONF	WITH	SL1->L1_CONTONF				
			
			//Monta chave MD5 do registro   
			cPafMd5 := LjxPAFMD5("SL4")     	
			REPLACE	L4_PAFMD5	WITH	cPafMd5
			
			SL4->(MsUnlock())
			
			SL4->(DbSkip())
		End
	EndIf
	
EndIf                                 

If cPaisLoc <> "BRA"  
	nVlrTrocoAux	:=	0
	nVlrCredDesc	:=	0
	
	For i := 1 To MoedFin()  
		nVlrTrocoAux	:=	&("SL1->L1_TROCO"+AllTrim(Str(i)))
		nVlrCredDesc	:=	SL1->L1_CREDITO + nVlrDescItem
		
		If	nVlrTrocoAux  > 0
			If !(SL1->L1_CREDITO >= SL1->L1_VLRLIQ) .AND. ;	// Se .T. então pagamento com NCC no valor total 
				!(nVlrCredDesc >= SL1->L1_VLRLIQ)				//Tratamento caso desconto seja no item e pagamento com NCC no valor total
				AtuaTroco( nVlrTrocoAux,i)
			EndIf	
		EndIf	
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
		LjxChkSX1()
		BaixAutSE1( SL1->L1_CONDPG , aRecSE1 , aCaixaFin , ;
		NIL            , .T.     )
	EndIf
	
Else
	If SL1->( FieldPos("L1_TROCO1") ) > 0
		AtuaTroco( SL1->L1_TROCO1 , 1 )
	EndIf
EndIf

If ! lScreen
	ConOut("LJGrvBatch: "+STR0079+cFilAnt+". "+STR0011+SL1->L1_NUM)   //"Filial " ### ". " "Terminando a gravacao do orcamento: "
	FRTGrvOK(SL1->L1_NUM)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o valor total de acrescimo da venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("SF2",.F.)
If  lScreen
	For nI := 1 to Len(aVlrAcres)
		nVlrAcreFin += aVlrAcres[nI]
	Next nI         
	SF2->F2_VALACRS :=	nVlrAcreFin + Lj7CalcFrete()
Else
	SF2->F2_VALACRS	:= aTotais[__VALACRS]
EndIf
cEspecNf := Alltrim(SF2->F2_ESPECIE)
SF2->(MsUnlock())
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera SF3 OnLine³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFisLivro
	MaFisAtuSF3(1,"S",SF2->(Recno()),"SF2",NIL,NIL,"LOJA701")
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Verifica se eh o SigaPhoto|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMv("MV_LJPHOTO", , .F.)
	LjGravaLog( lScreen, cNumOrc, '30) Inicia gravação dos dados pertencentes ao SIGAPHOTO.')   
	
	//Inicializa variaveis utilizadas pelo SIGAPHOTO
	KEXF610()                                      
	
	//Efetua gravacao dos dados
	KEXFA30(cNumOrc, cNumNota, cSerie)
EndIf
	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Cartao Fidelidade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLjcFid   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava recarga/inclusao de saldo em cartao  ³
	//³fidelidade nas tabelas MBP e MBN           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Obter dados da SL2
	DbSelectArea("SL2")
	DbSetOrder(1)
	DbSeek(xFilial("SL2") + SL1->L1_NUM)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusão do saldo do cartao fidelidade - Recarga³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	While !SL2->(EOF()) .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2") + SL1->L1_NUM .AND. LaFunhProd (SL2->L2_PRODUTO)		
					
		If !Empty(SL2->L2_NUMCFID) .AND. !Empty(SL2->L2_DTSDFID) .AND. (SL2->L2_VLRCFID > 0) .AND. SL2->L2_PROCFID == "B"			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Recarga do cartao fidelidade processada: ³				
			//³B - Via processo batch (LJGRVBATCH)      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			
			lRetFid := Ca280Exec("CA280ISLD",SL2->L2_NUMCFID,SL2->L2_DTSDFID,SL2->L2_VLRCFID,SL1->L1_DOC,SL1->L1_SERIE,SL1->L1_LOJA)
			If ! lScreen 
				If lRetFid
					ConOut("LJGrvBatch: "+ STR0153 + SL2->L2_NUMCFID) //"Incluído novo saldo para o cartão fidelidade "
				Else
					ConOut("LJGrvBatch: "+ STR0154 + SL2->L2_NUMCFID) //"Erro ao incluir novo saldo para o cartão fidelidade "				
				Endif
			Endif			
			Exit                                                                                                			
		EndIf                                                                                                   
		SL2->(DbSkip())
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizacao do saldo do cartao fidelidade - Venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	DbSelectArea("SL4")
	DbSetOrder(1)
	DbSeek( xFilial( "SL4" ) + SL1->L1_NUM )
	While !Eof() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial( "SL4" ) + SL1->L1_NUM
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recarga do cartao fidelidade processada: ³		
		//³B - Via processo batch (LJGRVBATCH)      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim(SL4->L4_FORMA) == "FID" .AND. SL4->L4_PROCFID == "B" .AND. !Empty(SL4->L4_NUMCFID) .AND. (SL4->L4_VALOR > 0) 						
			lRetFid := Ca280Exec("Ca280ASld",SL4->L4_NUMCFID,,,	SL1->L1_DOC,SL1->L1_SERIE,SL1->L1_LOJA,,	SL4->L4_VALOR )										
			If ! lScreen 
				If lRetFid
					ConOut("LJGrvBatch: "+ STR0155 + SL2->L2_NUMCFID) //"Atualizado saldo para o cartão fidelidade "
				Else
					ConOut("LJGrvBatch: "+ STR0156 + SL2->L2_NUMCFID) //"Erro ao atualizar saldo do cartão fidelidade "				
				Endif
			Endif			
			Exit			
		EndIf
		SL4->(DbSkip())
	End							
	
EndIf
	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera patrocinio de desconto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLjDespa 
	LJ803SE1()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//|  Verifica se o Siga Loja esta integrado com o Gestao Hospitalar                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV( "MV_LOJAHSP",, .F. )
	HS_ConfRAt( SL1->L1_NUM  , 	SL1->L1_VLRTOT, SL1->L1_ENTRADA, SL1->L1_DESCONT,;
				SL1->L1_SERIE, 	SL1->L1_DOC )
EndIf

If !LjVerifGrv(cNumNota, SL1->L1_SERIE, SL1->L1_ClIENTE, SL1->L1_LOJA, cNumOrc)
	If !lPedFin
		Disarmtransaction()
		LjGravaLog( lScreen, cNumOrc, 'Ocorreu erro na verificacao - transacao cancelada')
	EndIf	
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5 - Chile - Guia de Despacho - F2CHI   ³
//³Atualizar dados da Factura na SL2 e na SL1		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCFolChiR5 .AND. (cTpGeraGdp $ GDP_PARCIAL + ";" + GDP_TOTAL	)
	DbSelectArea("SL1")
	SL1->(DbSetOrder(1))	
	If SL1->(DbSeek(xFilial("SL1") + cNumOrcPai))	                             
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no primeiro filho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SL1->(DbSkip())
		While !SL1->(Eof()) .AND. SL1->L1_FILIAL == xFilial("SL1") .AND. !Empty(SL1->L1_ORCRES) .AND. SL1->L1_ORCRES == cNumOrcPai		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para cada orcamento filho, atualizar dados do documento na³
			//³SL2 e SL1, quando o tipo de entrega do item nao for igual ³
			//³a 1 no modo de gravacao de venda (nOPC==3)                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SL2")
			SL2->(DbSetOrder(1))
			If SL2->(DbSeek(xFilial("SL2") + SL1->L1_NUM))
				While !SL2->(Eof()) .and. SL2->L2_FILIAL == xFilial("SL2") .and. SL2->L2_NUM == SL1->L1_NUM			
					If !(SL2->L2_ENTREGA == "1"	.AND. nOpc == 3)	                                         
						RecLock ("SL1",.F.)
						If Empty(SL1->L1_DOC ) .OR. Empty(SL1->L1_SERIE)																
							SL1->L1_DOC 	:= cNumNota
							SL1->L1_SERIE 	:= cSerie							
							SL1->L1_SITUA	:= "OK"							
							SL1->L1_OPERADO := xNumCaixa()
					   		SL1->L1_EMISNF	:= dDataBase								
							
						EndIf						

						SL1->L1_IMPRIME	:= Iif(LjProFile(28),"4S","2S")
						SL1->L1_TIPO	:= "V"		
						SL1->(MsUnlock())						
												
						RecLock ("SL2",.F.)
						SL2->L2_DOC 	:= SL1->L1_DOC
						SL2->L2_SERIE 	:= SL1->L1_SERIE
						SL2->(MsUnlock())
					EndIf		    
					SL2->(DbSkip())		
				End 
			EndIf
			SL1->(DbSkip())		
		End
	EndIf
EndIf               


Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LjVerifErro ³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CONA010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjVerifErro(e)
Local lRet := .F.

IF e:gencode > 0  

	LjGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))
	LjGravaLog( .T., SL1->L1_NUM, "DESCRIPTION:" + e:DESCRIPTION)				
	LjGravaLog( .T., SL1->L1_NUM, "ERRORSTACK:" + e:ERRORSTACK)				
	LjGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))

	lRet:=.T.
	
	Break
EndIf

Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LjGrvTpFin  ³ Autor ³ Vendas Clientes       ³ Data ³ 09/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina definira' como serao gerados os titulos: aglutinado ou ³±±
±±³          ³nao e contra quem sera gerado o titulo.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGALOJA                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ LjGrvTpFin( ExpC1, ExpN1 )    								³±±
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
Function LjGrvTpFin( cFinPro, nAgluPar )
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
±±ºPrograma  ³LJCalcVencºAutor  ³Vendas Clientes     º Data ³  25/05/07   º±±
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
Function LJCalcVenc(lFront, dDtParc, lScreen)
Local 	dSaeDias	:= dDataBase		// Dias para vencimento conforme cadastro da Administradora (SAE)
Local 	dSaeVencto	:= dDataBase		// Data de vencimento conforme cadastro da Administradora (SAE)
Local	lCalc		:= .T.				//Efetua o calculo do Vencimento

DEFAULT	lFront		:= .F.				//Nao verifica se e financiamento proprio - Exclusivo Front Loja
DEFAULT	lScreen		:= .F.

If lFront .OR. lScreen
	If SAE->AE_FINPRO == "N"
		lCalc := .T.
	Else
		lCalc 		:= .F.
		dSaeVencto 	:= dDtParc
	EndIf
Else
	lCalc      := .F.
	dSaeVencto := dDtParc
EndIf

If lCalc
	If Empty(SAE->AE_DIAS)
		dSaeDias := SL1->L1_EMISNF
	Else
		dSaeDias :=	CtoD(Strzero(SAE->AE_DIAS,2) + "/" + Strzero(Month(SL1->L1_EMISNF),2) + "/" +;
					Right(Strzero(Year(SL1->L1_EMISNF),4),2),"ddmmyy")
	EndIf
	If Empty(SAE->AE_VENCTO)
		dSaeVencto := dDtParc + SAE->AE_DIAS
	Else
		dSaeVencto := 	CtoD(Strzero(SAE->AE_VENCTO,2) + "/" + Strzero(Month(SL1->L1_EMISNF),2) +;
					"/" + Right(Strzero(Year(SL1->L1_EMISNF),4),2),"ddmmyy")
	EndIf
	If dSaeDias > dSaeVencto .AND. ! Empty(SAE->AE_VENCTO)
		dSaeVencto := 	CtoD(Strzero(SAE->AE_VENCTO,2) + "/" +;
						Strzero(Month(LastDay(dSaeVencto)+1),2) + "/" +;
						Right(Strzero(Year(LastDay(dSaeVencto)+1),4),2),"ddmmyy")
	EndIf
	If SL1->L1_EMISNF > dSaeDias .AND. ! Empty(SAE->AE_VENCTO)
		dSaeVencto := 	CtoD(Strzero(SAE->AE_VENCTO,2) + "/" +;
						Strzero(Month(LastDay(dSaeVencto)+1),2)+;
						"/" + Right(Strzero(Year(LastDay(dSaeVencto)+1),4),2),"ddmmyy")
	EndIf
EndIf
	
Return dSaeVencto 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJGRVLIQ  ºAutor  ³Vendas Clientes     º Data ³  13/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o valor liquido da venda em dinheiro                  º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjGrvLiq()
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
   
If SuperGetMV( "MV_LJTRDIN", , 0 ) > 0 .AND. FunName() == "LOJA701" .AND. lTroco  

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
	
	If nTotPagto > Lj7T_Total( 2 ) .AND. lDinheiro   
	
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
±±ºFuncao    ³LjxVerFretºAutor  ³  Vendas Clientes   º Data ³  27/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Identifica a versao do fonte para calculo do frete         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Versao do fonte 						 		              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxVerFret()
Local nRet := 0   	//	Armazena o controle da Versão do fonte para calculo do Frete

nRet := 20060927 	// 27 de Setembro de 2006

Return (nRet) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³LjxTotItensºAutor  ³  Vendas Clientes   º Data ³  29/09/06   º±±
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
Function LjxTotItens()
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
±±ºFuncao    ³LjxPropItemºAutor  ³  Vendas Clientes   º Data ³  29/09/06   º±±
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
Function LjxPropItem(nSomItens, nValor,	lScreen, nDescProp)
Local nValItem 		:= 0    // Valor do item 
Local nVlProp 		:= 0	// Valor proporcional do item

DEFAULT lScreen		:= .T.  // Verifica se foi chamada pela LJGRVBATCH
DEFAULT nDescProp	:= 0

//Quando e chamada pela LjGrvBatch a soma dos itens (nSomItens) ja esta considerando o desconto proporcional. 
If !lScreen
	nValItem := (SL2->L2_VRUNIT * SL2->L2_QUANT)
Else
	nValItem := (SL2->L2_VRUNIT * SL2->L2_QUANT) - nDescProp
EndIf 

nVlProp  := (nValItem / nSomItens) * nValor

Return (nVlProp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjxChkSX1 ºAutor  ³Vendas Clientes     º Data ³  05/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a pergunta "FIN070" possui o decimo elemento ca-º±±
±±º          ³dastrado.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjxChkSX1()
Local aArea 	:= GetArea()					// Salva a area atual
Local aHelpPor	:= {}							// Help da pergunta em portugues
Local aHelpEng	:= {}							// Help da pergunta em ingles
Local aHelpSpa	:= {}							// Help da pergunta em espanhol
Local nTamSX1   := 0

DbSelectArea("SX1")
DbSetOrder(1)
nTamSX1   := Len(SX1->X1_GRUPO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a pergunta 10³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If DbSeek(Padr("FIN070",nTamSX1) + "10") 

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
±±ºPrograma  ³LjValcDoc ºAutor  ³Vendas Clientes     º Data ³  07/08/07   º±±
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
Function LjValcDoc( cDoc )
Local cDocAtu	:= ""		// Retorno da funcao

If TamSX3("L1_DOC")[1] == 9                     
	cDocAtu := SubStr( cDoc, 4, Len( cDoc ) )
EndIf

Return( cDocAtu )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º  Funcao  ³LjAbatOrc ºAutor  ³ Vendas Clientes    º Data ³  31/10/07   º±±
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
Static Function LjAbatOrc()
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
±±ºPrograma  ³LjGetVlPreºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Captura o codido do vale presente que esta sendo vendido   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGetVlPre( cProduto, cValeOri, nPosValePre )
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
Local lMvLjPdvPa:= FindFunction("LjxBGetPaf").AND. LjxBGetPaf()[2] //Indica se e PDV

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
If nModulo <> 23 .AND. !lMvLjPdvPa // Frontloja e PAF ECF(PDV)
	oValePre:cF3 := "MDD001"
	oValePre:bValid := {|| LjVldVlPre( cProduto, cValePre, Nil, 1, nPosValePre ) }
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
oOk:bAction := {|| If( LjVldVlPre( cProduto, cValePre, Nil, 1, nPosValePre ), ( cValeOri := cValePre, lRet := .T., oDlgVlPre:End() ), NIL ) }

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
±±ºPrograma  ³LjVldVlPreºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o codigo do vale presente digitado                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjVldVlPre( cProduto, cValePre, nValor, nOper, nPosValePre )
Local oSvc					// WebService
Local lRet		:= .T.		// Variavel de retorno
Local cMsg		:= ""		// Mensagem de erro
Local nI        := 0
Local aAreaSL2  := {}
Local aArea     := {}
Local lMvLjPdvPa:= FindFunction("LjxBGetPaf").AND. LjxBGetPaf()[2] //Indica se e PDV

DEFAULT cProduto	:= ""
DEFAULT nValor		:= 0
DEFAULT nPosValePre := 0

If nModulo == 23 .OR. lMvLjPdvPa 
	oSvc      := WSFRTValePre():New()
	oSvc:_URL := "http://"+LJGetStation("WSSRV")+"/FRTValePre.apw"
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
	cMsg := LjVldVP( cProduto, cValePre, nValor, nOper )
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
±±ºPrograma  ³LjVldVP   ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o codigo do vale presente digitado                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjVldVP( cProduto, cValePre, nValor, nOper )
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
±±ºPrograma  ³LjGrVVlPreºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava a venda do vale presente na MDD                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrVVlPre( cValePre, cVend, cDoc , cEstacao,;
					 cPDV	 , dData, cHora, cCliente,;
					 cLoja 	 , cSerie )
Local oSvc			// objeto Web-Service
Local lMvLjPdvPa := FindFunction("LjxBGetPaf").AND. LjxBGetPaf()[2] //Indica se e PDV

DEFAULT cSerie := ""// Serie do Documento

If nModulo == 23 .OR. lMvLjPdvPa	// FrontLoja ou PAF ECF(PDV) 
	oSvc      := WSFRTValePre():New()
	oSvc:_URL := "http://"+LJGetStation("WSSRV")+"/FRTValePre.apw"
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
	LjGrVVP( cValePre, cVend, cDoc , cEstacao,;
			 cPDV	 , dData, cHora, cCliente,;
			 cLoja 	 , cSerie)
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjGrVVP   ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava a venda do vale presente na MDD                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrVVP( cValePre	, cVend, cDoc , cEstacao,;
				  cPDV		, dData, cHora, cCliente,;
				  cLoja 	, cSerie)
				  
Local lLJVENVP	:= FindFunction("U_LJVENVP")// Ponto de entrada apos a atualizacao da venda do VP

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
		   U_LJVENVP()
		Endif
	EndIf
Endif
Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjGrRVlPreºAutor  ³ Vendas Clientes    º Data ³  31/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o recebimento do vale presente na MDD                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrRVlPre( cValePre	, cCaixa , cDoc		, cEstacao,;
					 cPDV		, dData	 , cHora	, cCliente,;
					 cLoja 		, cSerie )
					 
Local oSvc			// objeto Web-Service

DEFAULT cSerie := ""	// Serie do Doc

If nModulo == 23		// FrontLoja
	oSvc      := WSFRTValePre():New()
	oSvc:_URL := "http://"+LJGetStation("WSSRV")+"/FRTValePre.apw"
	oSvc:UpdRecebto( cValePre, cCaixa, cDoc , cEstacao,;
					 cPDV	 , dData , cHora, cCliente,;
					 cLoja	 , cSerie )
Else
	LjGrRVP( cValePre , cCaixa  , cDoc	, cEstacao,;
			 cPDV	  , dData	, cHora	, cCliente,;
			 cLoja 	  , cSerie	)
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjGrRVP   ºAutor  ³ Vendas Clientes    º Data ³  31/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava o recebimento do vale presente na MDD                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjGrRVP( cValePre	, cCaixa, cDoc	, cEstacao,;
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
±±ºPrograma  ³ljGrvJob  ºAutor  ³ Vendas Clientes    º Data ³  15/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Job para gravacao da venda assistida			              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ljGrvJob( cEmp, cFilTrab , cNum )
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
	If ExistBlock("LJGRVOPEN")
		aFiles := ExecBlock("LJGRVOPEN", .F., .F.)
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

	If LjGrvTudo(.F.)
		FRTProcSZ()
	Else
		ConOut("LJGrvBatch: "+ STR0079 + cFilTrab + ". "+STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
		AADD(aBadRecno, SL1->(Recno()) )
	EndIf
	
	RESET ENVIRONMENT
	
	ConOut("            "+STR0075 + cEmp + STR0076 + cFilTrab+" - "+STR0024) //""Empresa:" ### " Filial: - Processo de gravacao batch finalizado..."
	
Return ( lRetValue )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjVPValor ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o valor de face do vale presente.                  º±±
±±º          ³ Chamado via WEBSERVICE                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjVPValor( cValePre )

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
±±ºPrograma  ³LjVPValor ºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que busca os orcamentos que foram importados        ³±±
±±³ 	 	 ³ e que ja estão finalizados.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjxCDelArq(cOrcamento)

Local aOrcsImp 		:= {}
Local nPosOrcam 	:= 0
Local nX			:= 0
Local aArea     	:= GetArea()         //Area atual
Local aAreaSL2  	:= SL2->(GetArea())  //Area do SL2
Local lFieldNOrig	:= SL2->(FieldPos("L2_NUMORIG")) > 0  

DEFAULT cOrcamento := ""

DbSelectArea("SL2")
DbSetOrder(1)
If DbSeek(xFilial("SL2") + cOrcamento) .AND. lFieldNOrig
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
		If File( "\AUTOCOM\IMP" + cEmpAnt + StrTran(Alltrim(cFilAnt)," ","") + "\" + aOrcsImp[nX] + ".TXT" )
			FErase("\AUTOCOM\IMP" + cEmpAnt + StrTran(Alltrim(cFilAnt)," ","") + "\" + aOrcsImp[nX] + ".TXT")
		EndIf
	Next nX                                        

EndIf             

RestArea(aAreaSL2)
RestArea(aArea)

Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LjVerPedErro³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina analizadora do erro                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CONA010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjVerPedErro(e,lProcessou,cFilSL1,nRecnoSL1)

Local lRet 		:= .F.

DEFAULT lProcessou 	:= .T.               
DEFAULT cFilSL1		:= "" 
DEFAULT nRecnoSL1 	:= 0

IF e:gencode > 0  

	LjGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))
	LjGravaLog( .T., SL1->L1_NUM, "DESCRIPTION:" + e:DESCRIPTION)				
	LjGravaLog( .T., SL1->L1_NUM, "ERRORSTACK:" + e:ERRORSTACK)				
	LjGravaLog( .T., SL1->L1_NUM, Replicate("*", 40))

	lRet:=.T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Volta a transacao em caso de algum ero na L7pedido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If InTransact()
		DisarmTransaction()
		DbSelectArea("SL1")
		DbGoTo(nRecnoSL1)
		LjGravaErr()
		ConOut("LJGrvBatch: "+ STR0079 + cFilSL1 + ". "+STR0022) // "Filial " ### ". " "Ocorreu algum erro no processo de gravacao batch..."
	EndIf
	
	__QUIT()
		
EndIf     

Return(NIL)       
   
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  LjEstVP   ³ Autor ³ Vendas Clientes       ³ Data ³ 22/09/06   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a venda foi paga com Vale Presete e estorna o mesmo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Front Loja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LjEstVP(aValePre)

Local lRet		:= .F.							// Retorno do WebService
Local oSvc										// Objeto do WebService
Local nX		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia conexao com o WebService para consulta de NCCs abertas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSvc      := WSFRTValePre():New()
oSvc:_URL := "http://"+LJGetStation("WSSRV")+"/FRTValePre.apw"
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

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LjxConfIcm ³ Autor ³ Vendas Clientes       ³ Data ³ 22/03/10   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua o calculo do ICMS deacordo com a impressora fiscal      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Front Loja                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Static Function LjxConfIcm( nItem , nTotItem , dDatRef , cPdv ,;
							cCodProd )

Local nAliqProd := MaFisRet( nItem ,"IT_ALIQICM")
Local nIcmProd	:= MaFisRet( nItem ,"IT_VALICM")
Local cCpoBas	:= "MDS_BA"
Local nBasMDS	:= 0
Local nValAual	:= 0
Local nDifIcm	:= 0
Local nAliqRed	:= 0
Local nPosPont	:= 0
Local nAliqNew	:= 0
Local nValEcfIcm:= 0

DEFAULT nTotItem := 0

If AliasInDic("MDS") .AND. nAliqProd > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca se existe aliquota reduzida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nAliqRed := LjxRetAliq(cCodProd)
	If nAliqRed > 0
		nAliqProd := nAliqRed
	EndIf
    
	nPosPont := AT(".",AllTrim(Str(nAliqProd)))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o campo que sera verificado de acordo com a aliquota ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPosPont > 0
		nAliqNew := Val(SubStr(AllTrim(Str(nAliqProd)) ,1, nPosPont -1 )) 
	Else
		nAliqNew := nAliqProd
	EndIf	
	
	If nAliqNew  >= 10
		cCpoBas := cCpoBas+ PadR(StrTran(AllTrim(Str(nAliqProd)),".",""),4,"0")
	Else
		cCpoBas := cCpoBas+ "0"+ PadR(StrTran(AllTrim(Str(nAliqProd)),".",""),3,"0")
	Endif         

	If MDS->(FieldPos(cCpoBas) ) > 0		
		DbSelectArea("MDS")
		DbSetOrder(1)
		If DbSeek(xFilial("MDS") + DTOS(dDatRef) + cPdv )

	        nBasMDS := MDS->(&cCpoBas)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe diferenca com o que foi vendido  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        nValAual	:= NoRound( (nBasMDS) * (nAliqProd/100) , nDecimais )
	        nValEcfIcm	:= NoRound( (nBasMDS+nTotItem) * (nAliqProd/100) , nDecimais )
			nDifIcm     := (nValAual + nIcmProd ) - nValEcfIcm
			
	        If nDifIcm > 0
				MaFisAlt("IT_VALICM", nIcmProd - nDifIcm, nItem)
			ElseIf nDifIcm < 0
				MaFisAlt("IT_VALICM", nIcmProd + Abs(nDifIcm), nItem)
			EndIf
			
	    	RecLock("MDS",.F.)
       	    REPLACE &(cCpoBas)		WITH MDS->(&cCpoBas)+ nTotItem
		    MDS->(MsUnlock())	
    	Else
	    	RecLock("MDS",.T.)
	        REPLACE MDS_FILIAL	WITH xFilial("MDS")	
   	        REPLACE MDS_DATA	WITH dDatRef
	        REPLACE MDS_PDV		WITH cPdv
   	        REPLACE &(cCpoBas)	WITH nTotItem	        
		    MDS->(MsUnlock())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua a mesma verificacao quando for o primeiro item dessa tributacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        nValEcfIcm	:= NoRound( nTotItem * (nAliqProd/100) , nDecimais )
			nDifIcm     := nIcmProd - nValEcfIcm
			If nDifIcm > 0
				MaFisAlt("IT_VALICM", nIcmProd - nDifIcm, nItem)
			ElseIf nDifIcm < 0
				MaFisAlt("IT_VALICM", nIcmProd + Abs(nDifIcm), nItem)
			EndIf
	    EndIf
	EndIf
EndIf	

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjxRetAliq³ Autor ³ Vendas Clientes       ³ Data ³22/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca no arquivo SB0 se o produto tem aliquota reduzida    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAFRT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjxRetAliq(cProd)

Local nRet	:= 0

DEFAULT cProd := ""

DbSelectArea("SB0")
DbSetOrder(1)
If DbSeek(xFilial("SB0")+ cProd)
	nRet := SB0->B0_ALIQRED
EndIf

Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjCriaOS      ºAutor³ Vendas CRM        º Data ³  18/10/09   º±±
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
Function LjCriaOS( cNumOS, cCliente, cLoja, cCondPag, cNumLoj, aOSInfo, cErro )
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
±±³Fun‡…o    ³LjProIntVe  ³ Autor ³ Vendas Clientes       ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina chama metodo para processar integracao de venda        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LjProIntVe()
	
Local lGerInt    := SuperGetMv("MV_LJGRINT",.F.,.F.) // se tem integracao ou nao

If lGerInt
	
	LjAdicInt(oIntVenda)
	
	oIntVenda:Gerar() 
	oIntVenda:Finalizar()
	oIntVenda := Nil
EndIf
	
Return(NIL)       

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LjAdicInt   ³ Autor ³ Vendas Clientes       ³ Data ³ 28/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Buscar os creditos utilizado na venda (SE1) para integracao   ³±±
±±³			 ³Buscar os itens cancelados da venda (SLX) para integracao   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJXFUNC	                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjAdicInt(oIntegracao)
	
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
±±ºPrograma  ³ LjFilSX5 ºAutor  ³ Wilson A. Silva Jr º Data ³  20/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao criada para quando Tabela "01" do SX5 for exclusiva,º±±
±±º          ³ porem a SX5 compartilhada, centraliza Ponto de Entrada.	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Fontes do Loja                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/ 
Function LjFilSX5()

Local aArea 		:= GetArea()
Local cFilSx5		:= xFilial("SX5")			// SX5
Local __lChgX5FIL   := ExistBlock("CHGX5FIL")	// Ponto de Entrada

If __lChgX5FIL
	cFilSx5 := ExecBlock("CHGX5FIL",.F.,.F.)
EndIf

RestArea(aArea) 

Return cFilSx5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjVlAcrFinºAutor  ³ Vendas  CRM		 º Data ³  11/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o total de acrescimos (Juros+Acrescimos Financeiros)º±±
±±º			 ³gravadsos na SD2.     									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºRetorno   ³ ExpC1 - Retorno Total de Acrescimos da Venda         	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigaloja/FrontLoja		                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
*/ 
Static Function LjVlAcrFin ()
Local nVlrAcrs 	:= 0  		//Valor de acrescimo
Local nMoedaCor	:= 1		//Moeda Corrente 
Local aAreaSD2 	:= SD2->(GetArea())

DbSelectArea("SD2")
DbSetOrder(3)
If DbSeek (xFilial("SD2")+SL1->L1_DOC+SL1->L1_SERIE+SL1->L1_CLIENTE)

While !SD2->(Eof()) .AND. SD2->D2_DOC==SL1->L1_DOC .AND. SD2->D2_SERIE==SL1->L1_SERIE .AND. SD2->D2_CLIENTE==SL1->L1_CLIENTE
	If SuperGetMv("MV_ARREFAT") == "S"
		nVlrAcrs+= Round(D2_VALACRS,MsDecimais(nMoedaCor))
	Else
		nVlrAcrs += NoRound(D2_VALACRS,MsDecimais(nMoedaCor))
	EndIf	
	SD2->(DbSkip())
End               
EndIf
SD2->(RestArea(aAreaSD2))
Return nVlrAcrs

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjAddBrkNF    ºAutor³ Vendas CRM        º Data ³  14/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Acertar o array aBreakNota com as facturas que serao		    º±±
±±º		     ³ impressas a partir da venda									º±±
±±º		     ³ Release 11.5 - Localizacoes - F2CHI							º±±
±±º		     ³ Paises: Chile/Colombia 										º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpA1 - Array com as Facturas que serao impressas			º±±
±±³			 ³ ExpA2 - Array com os itens da factura 						º±±
±±³			 ³ ExpC3 - Tipo de Entrega				    				  	º±±
±±³			 ³ ExpC4 - Numero da Factura			    				  	º±±
±±³			 ³ ExpC5 - Serie da Factura			    				  		º±±
±±³			 ³ ExpC6 - Tipo geracao da Guia de Despacho (Chile)				º±±
±±³			 ³ ExpN7 - Tipo de Operacao 									º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ NIL								                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA/SIGAFRT                                            	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAddBrkNF (aBreakNota	,aItens		,cEntrega	,cNumNota,;
					cSerie		,cTpGeraGdp	,nOpc)

DEFAULT aBreakNota 	:= {}
DEFAULT aItens		:= {}
DEFAULT	cEntrega	:= {}
DEFAULT	cNumNota	:= ""				
DEFAULT	cSerie		:= ""
DEFAULT	cTpGeraGdp 	:= GDP_NO
DEFAULT nOpc		:= 3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar quebra de impressao da venda em +  ³
//³de uma factura de acordo com  tipo de entrega³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
Do Case
	Case cPaisLoc == "CHI"					
		If (nModulo == 12 .AND. !(cTpGeraGdp == GDP_PARCIAL .AND. cEntrega == "1" .AND. nOpc == 3)) .OR.;
			(nModulo == 23 .AND. cEntrega <> "1")
			If (AScan(aBreakNota,{|x| x[1] == cNumNota .AND. x[2] == cSerie})) == 0			
				Aadd(aBreakNota,{cNumNota,cSerie,{}})
				aItens		:= {}
			EndIf
		EndIf					
	Case cPaisLoc == "COL"
		If (nModulo == 12 .AND. !(cEntrega $ "1|3" .AND. nOpc == 3)) .OR.;
			(nModulo == 23 .AND. !(cEntrega $ "1|3"))			
			If (AScan(aBreakNota,{|x| x[1] == cNumNota .AND. x[2] == cSerie})) == 0			
				Aadd(aBreakNota,{cNumNota,cSerie,{}})
				aItens		:= {}
			EndIf
		EndIf					
EndCase


Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ LjAddBrkIt    ºAutor³ Vendas CRM        º Data ³  14/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Acertar os arrays aBreakNota e aItens com as facturas que    º±±
±±º		     ³ serao impressas e seus respectivos itens 					º±±
±±º		     ³ Release 11.5 - Localizacoes - F2CHI							º±±
±±º		     ³ Paises: Chile/Colombia 										º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpA1 - Array com as Facturas que serao impressas			º±±
±±³			 ³ ExpA2 - Array com os itens da factura 						º±±
±±³			 ³ ExpC3 - Tipo de Entrega				    				  	º±±
±±³			 ³ ExpC4 - Numero da Factura			    				  	º±±
±±³			 ³ ExpC5 - Serie da Factura			    				  		º±±
±±³			 ³ ExpN6 - Numero do RECNO no item na SL2						º±±
±±³			 ³ ExpC7 - Tipo de geracao da Guia de Despacho (Chile)			º±±
±±³			 ³ ExpC8 - Tipo de operacao										º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ NIL								                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA/SIGAFRT                                            	º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LjAddBrkIt (aBreakNota	,aItens		,cEntrega	,cNumNota,;
					cSerie		,nRecNoSL2	,cTpGeraGdp	,nOpc)


DEFAULT aBreakNota 	:= {}
DEFAULT aItens		:= {}
DEFAULT	cEntrega	:= {}
DEFAULT	cNumNota	:= ""				
DEFAULT	cSerie		:= ""
DEFAULT	nRecNoSL2	:= 0
DEFAULT	cTpGeraGdp 	:= GDP_NO
DEFAULT nOpc		:= 3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar os itens que serao incluidos   	³
//³na factura de acordo com  tipo de entrega	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    	
Do Case
	Case cPaisLoc == "CHI"								
		If (nModulo == 12 .AND. !(cTpGeraGdp == GDP_PARCIAL .AND. cEntrega == "1" .AND. nOpc == 3)) .OR.;
			(nModulo == 23 .AND. !(cEntrega == "1"))
						
			If (nPosBreak := AScan(aBreakNota,{|x| x[1] == cNumNota .AND. x[2] == cSerie})) > 0
        		Aadd(aItens,nRecNoSL2)        		
        		aBreakNota[nPosBreak][3] := Aclone(aItens)
   			EndIf
		EndIf
	Case cPaisLoc == "COL"		
		If (nModulo == 12 .AND. !(cEntrega $ "1|3" .AND. nOpc == 3)) .OR.(nModulo == 23 .AND. !(cEntrega $ "1|3"))
			If (nPosBreak := AScan(aBreakNota,{|x| x[1] == cNumNota .AND. x[2] == cSerie})) > 0
        		Aadd(aItens,nRecNoSL2)        		
        		aBreakNota[nPosBreak][3] := Aclone(aItens)
        	EndIf
		EndIf				
EndCase

Return NIL						
