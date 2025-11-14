#INCLUDE "LOJA701B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"

#DEFINE _MOEDA		6  			//Posicao do campo Moeda no array aPgtos(Localizacoes)
#DEFINE _EMISSAO	7  			//Posicao do campo Data de emissao no array aPgtos(Localizacoes)
#DEFINE _FORMATEF	"CC;CD"     //Formas de pagamento que utilizam operação TEF para validação
#DEFINE TEF_SEMCLIENT_DEDICADO  	"2"     //Utiliza TEF Dedicado Troca de Arquivos                      
#DEFINE TEF_COMCLIENT_DEDICADO  	"3"		//Utiliza TEF Dedicado com o Client
#DEFINE TEF_DISCADO             	"4"		//Utiliza TEF Discado 
#DEFINE TEF_LOTE                	"5"		//Utiliza TEF em Lote
#DEFINE TEF_CLISITEF				"6"		//Utiliza a DLL CLISITEF

Static aMoeda
Static _nHeight 
Static	lAtuCond
Static lAtuPgto 	:= .F.                                                                                       
Static lDesSelNCC	:= .F.		// Variavel para verificar se a NCC foi selecionada e depois (F7)(F7) nao foi selecionada novamente
Static lCalcFrete	:= .T. 		//Variavel de controle, com o objetivo de nao somar mais de uma vez o frete no valor total 
Static lR5			:= GetRpoRelease("R5")	//Indica se o release e 11.5

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDDefPag ³ Autor ³ Vendas Clientes      ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina para definicao do pagamento						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDDefPag(lExp1, oExp2, oExp3, aExp4) 		              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp1 - Define se e para criar os objetos 				  ³±±
±±³          ³ oExp2 - Objeto que contera o Panel						  ³±±
±±³          ³ oExp3 - Objeto que contem a dialog principal (FATA701)	  ³±±
±±³          ³ aExp4 - Array que contem a posicao do Panel				  ³±±
±±³          ³ nExp5 - Numero da operacao do sistema      				  ³±±
±±³          ³ lExp2 - Indica se possui TEF Pendente CLISITEF       	  ³±±
±±³          ³ nExp2 - Guarda a transacao TEF que foi aprovada            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDefPag(	lCria, 		oPanVA3		, aPosObj4	, 	oEncVA,;
					nOpc ,  	lTefPendCS	, aTefBKPCS	,  cAlterCond,;
					lDefPagto, 	nVlrAcrsFi 	)
					
Local aObjectsPg	:= {}																	   		// Array dos objetos do Painel da cond. de pagto
Local aPosObjPg		:= {}																			// Array com a posicao dos objetos da tela
Local aArea			:= { 0, 0, aPosObj4[2,3], aPosObj4[2,4], 2, 2 }								// Area dos objetos na tela
Local nVlrAux	 	:= 0																			// Valor auxiliar usado em calculos
Local nX            := 0																	  		// Variavel usada em lacos For...Next
Local lFTVD7011		:= ExistBlock("FTVD7011")													  		// Indica se existe o PE FTVD7011
Local lFTVD7012		:= ExistBlock("FTVD7012")													   		// Indica se existe o PE FTVD7012
Local lContinua 	:= .T.																	   		// Indica se continua a execucao da funcao
Local nPosDtDProp   := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESCPRO"})				// Posicao do campo Data no aColsDet
Local nPosVlItem    := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]   	// Posicao do Valor Total do Item
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local bPgtosDblClick                                                						   		// Bloco de codigo ao dar duplo clique no grid de parcelas
Local bBloco        := {|| NIL }                                    						   		// Bloco de codigo executado quando tenta mudar a forma de pagamento para Lay-Away
Local oPanVAPg                                                      						   		// Objeto do panel da condicao de pagamento
Local oPanCondNeg                                                   						   		// Objeto do panel da condicao negociada
Local cCond         := ""                                           						   		// Condicao de pagamento da venda
Local cCondPad      := SuperGetMV( "MV_CONDPAD" )                   						   		// Condicao de pagamento padrao
Local nLJValPIS 	:= 0                                            						   		// Valor do PIS da venda
Local nLJValCof 	:= 0                                            						   		// Valor do CONFINS da venda
Local nLJValCSL 	:= 0                                           									// Valor do CSLL da venda
Local lHomol		:= .F.                                         									// Uso interno da Microsiga
Local nTotVenda  	:= 0																			// Valor total da venda
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.) 												// Utiliza Fidelizacao de cliente ??
Local lLog4         := Subs(FTVDGetProfile("LOGERRO"),4,1) == "S" 									// Log de Recuperacao, grava as parcelas
Local lFTVD7031		:= ExistBlock("FTVD7031")															// Verifica a existencia do PE FTVD7031
Local lPanVA3		:= .F.																			// Define se o Painel de Pagamentos esta visivel
Local nMV_LJCPNCC   := SuperGetMV("MV_LJCPNCC",,1) 													// Parametro que define a forma de baixa da NCC na compensacao
Local nTamCondPg	:= TamSX3("L1_CONDPG")[1]													    // Tamanho do Campo L1_CONDPG
Local lAltCond      := .F.																			// Verifica se foi alterada a condicao de pagamento				
Local lTemGeraNOrc	:= .F.							       											// Se tem funcao de geracao de numero de orcamento diferente
Local lObrigatorio	:= .T.																			//Se os campos obrigatorios estao preenchidos
Local lAtuList      := .T. 																			//Define se atualiza list box de parcelas
Local nTamL4_FORMAID  	:= 0
Local nTamL4_CHEQUEID	:= IIf(SL4->(FieldPos("L4_CHEQID"))>0,TamSx3("L4_CHEQID")[1],1)				// Tamanho do campo L4_CHEQID
Local cOrigem       := IIf(SL1->(FieldPos("L1_ORIGEM"))>0,SL1->L1_ORIGEM,"")  						// variavel da gestão de concessionarias, define se o orçamento foi gerado pela integração com a gestão de concessionarias
Local nOpca         := 0
Local lTemICMSol	:= .F.																			//Verifica se a venda tem ICMS Solidario
Local nIcmSolDif	:= 0																			//Diferenca do valor do ICMS solidario COM ou SEM frete 
Local nValFrete		:= 0																			// Valor do Frete

DEFAULT lCria 		:= .F.
DEFAULT lDefPagto	:= .F.																			// Verifica se passou pela tela de definição de pagamentos
DEFAULT nVlrAcrsFi  := 0 																			// variavel para calculo de juros sobre o valor financiado

Static aLayPgtos    := {}																			// Array com as formas de pagamento para mudar o Action dos botoes na finalizacao do Lay-Away

lCalcFrete := .T.
																									// dos botoes na finalizacao do Lay-Away
If !lCria .AND. lFTVD7031
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se existir o PE FTVD7031, guarda  ³
	//³a origem da chamada da funcao.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando igual a .T., foi chamado a partir da Tela de Definicao de Pagamentos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lPanVA3 := oPanVA3:lVisible		
EndIf          
If !lCria
	lDefPagto	:= .T.
EndIf

lAtuCond   := .T.
cAlterCond := M->LQ_CONDPG																		// Guara a condicao de pagamento padrao

If FindFunction("U_FTVDHOMTEF") .AND. FTVDMSSM0(SM0->M0_CGC)
	lHomol := .T.
EndIf

If MaFisFound("NF")
	nLjValPis := MaFisRet(,'NF_VALPIS')
	nLjValCof := MaFisRet(,'NF_VALCOF')
	nLjValCsl := MaFisRet(,'NF_VALCSL')
	
	If nLJValPIS <= SuperGetMV("MV_VRETPIS")
		nLJValPis := 0
	EndIf
	If nLJValCof <= SuperGetMV("MV_VRETCOF")
		nLJValCof := 0
	EndIf
	If nLJValCSL <= SuperGetMV("MV_VRETCSL")
		nLJValCSL := 0
	EndIf
	
	FTVDPCCIni( M->LQ_CLIENTE, M->LQ_LOJA, dDataBase)
	FTVDPCCAlt("SL", { FTVDT_Subtotal(2), nLJValPIS, nLJValCof, nLJValCSL })
EndIf

If lCria
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao do painel que irah conter as formas de pagto e     ³
	//³ os botoes para escolha das formas                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanVA3	:= TPanel()		:New(	aPosObj4[2,1]	, aPosObj4[2,2]		, ""				, oDlgVA	,;
									Nil				, .T.				, .F.				, Nil		,;
									Nil				, aPosObj4[2,3]		, aPosObj4[2,4]		, .T.		,;
									.F. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao da posicao dos objetos  que estarao contidos no    ³
	//³ Painel da condicao de pagamento                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aObjectsPg, { 100, 100, .T., .T. })
	aAdd( aObjectsPg, { 100, 100, .T., .T. })
	
	aPosObjPg := MsObjSize( aArea, aObjectsPg, .T., .T. )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao dos objectos contidos no painel da cond. pagto     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanVAPg 	:= TPanel()	:New( aPosObjPg[1,1], aPosObjPg[1,2], "", oPanVA3, Nil, .T., .F.,;
								 Nil, Nil, aPosObjPg[1,4]-aPosObjPg[1,2], (aPosObjPg[1,3]-aPosObjPg[1,1]), .T., .F. )
	
	oPanCondNeg := TPanel()	:New( aPosObjPg[1,1], aPosObjPg[1,2], "", oPanVA3, Nil, .T., .F.,;
								 Nil, Nil, aPosObjPg[1,4]-aPosObjPg[1,2], (aPosObjPg[1,3]-aPosObjPg[1,1]), .T., .F. )
	oPanCondNeg:Hide()
	oPanCondNeg:lReadOnly := .T.
	
	oPgtos 		:= TCBrowse()	:New( aPosObjPg[2,1], aPosObjPg[2,2], aPosObjPg[2,4]-aPosObjPg[2,2], aPosObjPg[2,3]-aPosObjPg[2,1]-15,;
								 Nil, Nil, Nil, oPanVA3, Nil, Nil, Nil, Nil, bPgtosDblClick,,,,,,,,, .T. )
	
	If lVisuSint
		oPgtosSint	:= TCBrowse()	:New( aPosObjPg[2,1], aPosObjPg[2,2], aPosObjPg[2,4]-aPosObjPg[2,2], aPosObjPg[2,3]-aPosObjPg[2,1]-15,;
								 Nil, Nil, Nil, oPanVA3, Nil, Nil, Nil, Nil, bPgtosDblClick,,,,,,,,, .T. )
	EndIf
	
	If cPaisLoc <> "BRA" .AND. SuperGetMV("MV_LJTRLOC") .AND. nMV_LJCPNCC <> 3
		_nHeight := oPgtos:nHeight
		
		LjCalcTrc("ASSISTIDA",,,oPanVA3,@aMoedas,@aTroco,aPosObjPg)
		
		oLBBaixa:Hide()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para Total Parcelas e Troco                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ aPosObjPg[2,3]-aPosObjPg[2,1]-8, aPosObjPg[2,2]+3	SAY aTotais[5, 5]	VAR aTotais[5, 1]								SIZE 100,08 OF oPanVA3	PIXEL 						FONT aFontes[2]
	@ aPosObjPg[2,3]-aPosObjPg[2,1]-8, aPosObjPg[2,2]+40	SAY aTotais[5, 3]	VAR Transform( aTotais[5, 2], aTotais[5, 4] )	SIZE 050,10 OF oPanVA3	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[2]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria os objetos para Total Parcelas e Troco                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ aPosObjPg[2,3]-aPosObjPg[2,1]-8, aPosObjPg[2,2]+100	SAY aTotais[6, 5]	VAR aTotais[6, 1]								SIZE 100,08 OF oPanVA3	PIXEL 						FONT aFontes[2]
	@ aPosObjPg[2,3]-aPosObjPg[2,1]-8, aPosObjPg[2,2]+136	SAY aTotais[6, 3]	VAR Transform( aTotais[6, 2], aTotais[6, 4] )	SIZE 050,10 OF oPanVA3	PIXEL RIGHT COLOR CLR_HRED	FONT aFontes[2]
	
	If nOpc <> 2
		If Empty(cOrigem)
			If nOpc == 4 .AND. !Empty(SL1->L1_ORCRES) .AND. !Empty(SL1->L1_FILRES)
				If lVisuSint
					oPgtosSint:bLDblClick	:= { || Aviso( STR0001, STR0002,{STR0003} ) } 	//'Atenção'###'Não é permitida a alteração das formas de pagamento de um orçamento gerado com reserva.'###'Ok'
				Else
					oPgtos:bLDblClick		:= { || Aviso( STR0001, STR0002,{STR0003} ) } 	//'Atenção'###'Não é permitida a alteração das formas de pagamento de um orçamento gerado com reserva.'###'Ok'
				EndIf
			Else
				If lVisuSint
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Durante a homologação o sistema não deve permitir entrar na tela de detalhe da forma de pagamento devido a exibição do parcelamento³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lHomol
						oPgtosSint:bLDblClick	:= {|| If(!oPanCondNeg:lVisibleControl,FTVDAltPgSi( oPgtosSint:nAt, nOpc,lTefPendCS ),Nil) }
					EndIf
				Else
					oPgtos:bLDblClick		:= {|| If(!oPanCondNeg:lVisibleControl,FTVDAltPgt( oPgtos:nAt, Nil , Nil, lTefPendCS ),Nil) }
				EndIf
			EndIf
		ElseIf !Empty(cOrigem)
			If lVisuSint
				oPgtosSint:bLDblClick	:= { || Aviso( STR0001, STR0196,{STR0003} ) } 	//'Atenção'###"Não é permitida a alteração da forma de pagamento na gestao de concessionarias"###'Ok'
			Else
				oPgtos:bLDblClick		:= { || Aviso( STR0001, STR0196,{STR0003} ) } 	//'Atenção'###"Não é permitida a alteração da forma de pagamento na gestao de concessionarias"###'Ok'
			EndIf	
		EndIf	
	ElseIf !Empty(cOrigem)
		If lVisuSint
			oPgtosSint:bLDblClick	:= { || Aviso( STR0001, STR0196,{STR0003} ) } 	//'Atenção'###"Não é permitida a alteração da forma de pagamento na gestao de concessionarias"###'Ok'
		Else
			oPgtos:bLDblClick		:= { || Aviso( STR0001, STR0196,{STR0003} ) } 	//'Atenção'###"Não é permitida a alteração da forma de pagamento na gestao de concessionarias"###'Ok'
		EndIf	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estrutura do array aPgtos                                    ³
	//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
	//³ [1] - Data de pagamento das parcelas                         ³
	//³ [2] - Valor da parcelas                                      ³
	//³ [3] - Forma de Pagamento                                     ³
	//³ [4] - Codigo da Administradora financeira                    ³
	//³ [5] - Coluna Customizada pelo ponto de entrada FTVD7012        ³
	//³ [6] - Moeda(Localizacoes)                                    ³
	//³ [7] - Data de emissao(Localizacoes)                          ³
	//| [8] - Sequencia para controle de múltiplas transaçõies		 |
	//| [9] - Sequencia para controle de multiplas transacoes Cheque |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPgtos:SetArray( aPgtos )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A validacao da 5 coluna abaixo foi efetuada devido a um       ³
	//³procedimento utilizado para atualizacao do ListBox, onde a    ³
	//³sintaxe que insere  uma nova coluna sao reprocessadas novamente
	//³sob efeito do comando Refresh(), sendo assim, o mesmo nao deve³
	//³ser desenvolvido dinamicamente.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7012
		aColCustom := ExecBlock( "FTVD7012",.F.,.F. )
		
		If aColCustom[2] == 1
			ADD COLUMN TO oPgtos HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtos:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL
		EndIf
		
		ADD COLUMN TO oPgtos HEADER STR0004 			OEM DATA { || aPgtos[oPgtos:nAt,1] } 										ALIGN LEFT  SIZE 40 PIXEL //"Data"
		
		If aColCustom[2] == 2
			ADD COLUMN TO oPgtos HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtos:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL
		EndIf
		
		ADD COLUMN TO oPgtos HEADER STR0145 			OEM DATA { || Transform(aPgtos[oPgtos:nAt,2],PesqPict("SL1","L1_VLRTOT")) } ALIGN RIGHT SIZE 50 PIXEL //"Valor Pago"
		
		If aColCustom[2] == 3
			ADD COLUMN TO oPgtos HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtos:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL
		EndIf
		
		ADD COLUMN TO oPgtos HEADER STR0006 			OEM DATA { || aPgtos[oPgtos:nAt,3] } 										ALIGN LEFT  SIZE 20 PIXEL //"Forma Pgto"
		
		If aColCustom[2] == 4
			ADD COLUMN TO oPgtos HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtos:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL
		EndIf
	Else
		ADD COLUMN TO oPgtos HEADER STR0004 			OEM DATA { || aPgtos[oPgtos:nAt,1] } 										ALIGN LEFT  SIZE 40 PIXEL //"Data"
		ADD COLUMN TO oPgtos HEADER STR0145		  		OEM DATA { || Transform(aPgtos[oPgtos:nAt,2],PesqPict("SL1","L1_VLRTOT")) } ALIGN RIGHT SIZE 50 PIXEL //"Valor Pago"
		ADD COLUMN TO oPgtos HEADER STR0006 			OEM DATA { || aPgtos[oPgtos:nAt,3] } 										ALIGN LEFT  SIZE 20 PIXEL //"Forma Pgto"
		If cPaisLoc <> "BRA"
		   ADD COLUMN TO oPgtos HEADER STR0078 			OEM DATA { || aPgtos[oPgtos:nAt,_MOEDA] } 									ALIGN LEFT  SIZE 20 PIXEL //"Moeda"
		   ADD COLUMN TO oPgtos HEADER STR0079			OEM DATA { || aPgtos[oPgtos:nAt,_EMISSAO] } 								ALIGN LEFT  SIZE 40 PIXEL //"Emissao"
		EndIf
	EndIf
	
	If lVisuSint
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do array aPgtosSint                                ³
		//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
		//³ [1] - Forma de Pagamento                                     ³
		//³ [2] - Qtde de Parcelas da forma de pagto                     ³
		//³ [3] - Valor total desta forma de pagamento                   ³
		//| [4] - Sequencia para controle de múltiplas transaçõies		 |
		//³ [5] - Data da primeira parcela                               ³
		//³ [6] - Codigo da Administradora financeira                    ³
		//³ [7] - Sequencia para controle de multiplas transacoes Cheque ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPgtosSint:SetArray( aPgtosSint )
		
		ADD COLUMN TO oPgtosSint HEADER STR0004	OEM DATA { || aPgtosSint[oPgtosSint:nAt,5] } ALIGN LEFT  SIZE 40 PIXEL 	//"Data"
		ADD COLUMN TO oPgtosSint HEADER STR0006	OEM DATA { || aPgtosSint[oPgtosSint:nAt,1] } ALIGN LEFT  SIZE 40 PIXEL 	//"Forma Pgto"
		ADD COLUMN TO oPgtosSint HEADER STR0145	OEM DATA { || aPgtosSint[oPgtosSint:nAt,3] } ALIGN LEFT  SIZE 40 PIXEL  //"Valor Pago"
		ADD COLUMN TO oPgtosSint HEADER STR0040	OEM DATA { || aPgtosSint[oPgtosSint:nAt,2] } ALIGN LEFT  SIZE 40 PIXEL 	//"Parcelas"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Só inserir a coluna ID Cartão quando o cliente trabalhar com múltiplas transações TEF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			If lUsaTef .AND. SuperGetMV("MV_TEFMULT")
				ADD COLUMN TO oPgtosSint HEADER STR0104	OEM DATA { || aPgtosSint[oPgtosSint:nAt,4] } ALIGN LEFT  SIZE 40 PIXEL  //"ID Cartão"
			EndIf
		Else
			If SuperGetMV("MV_TEFMULT")
				ADD COLUMN TO oPgtosSint HEADER STR0104	OEM DATA { || aPgtosSint[oPgtosSint:nAt,4] } ALIGN LEFT  SIZE 40 PIXEL  //"ID Cartão"
			EndIf
		EndIf
		If (cPaisLoc == "ARG") .AND. (SL4->(FieldPos("L4_CHEQID")) > 0)
			ADD COLUMN TO oPgtosSint HEADER STR0171	OEM DATA { || aPgtosSint[oPgtosSint:nAt,7] } ALIGN LEFT  SIZE 40 PIXEL  //"ID Cheque"
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o orçamento for gerado pela integração da gestão de concessionarias     ³
	//³ não permite alteras a forma de pagamento										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If !Empty(cOrigem).AND. nOpc <> 2 .AND. !ISBlind()
		nOpca := nOpc
		nOpc := 2
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta os botoes com as formas de pagamento                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	FTVDMontPg(	@oPanVAPg,	@oPanCondNeg,	aPosObjPg,	nOpc,;
				@aLayPgtos,	@lTefPendCS,	@aTefBKPCS,	@cAlterCond, @nVlrAcrsFi)
	
	If nOpca <> 0 .AND. !ISBlind()
		nOpc := nOpca
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Esconde o objeto Panel, ou seja, aparece com a tela de vendas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanVA3:Hide()
	
ElseIf oPanVA3:lVisible
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama o ponto de entrada FTVD7011 para controlar o acesso aos  ³
	//³ itens                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7011
		lContinua := ExecBlock("FTVD7011",.F.,.F.)
	EndIf
	
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Esconde a tela de pagto, ou seja, aparece com a tela de vendas. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPanVA3:Hide()
		
		If nOpc == 4
			lAtuPgto := .T.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura o Valor total da venda para o caso de este ter sido ³
		//³ alterado devido a uma condicao de pagamento com acrescimo ou ³
		//³ desconto.                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA"
			If FTVDGetSubTot() > 0 
				FTVDT_Subtotal(2, FTVDGetSubTot()) 						  
			EndIf
			nTotVenda := FTVDT_Subtotal(2) - FTVDT_DscV(2)
			If CrdXint() .AND. lUsaFD
				FTVDT_TotPar(2, FTVDT_TotPar(2) - FTVDAtuPremio() )
				FTVDT_Subtotal( 2, FTVDT_Subtotal(2) - FTVDAtuPremio() )
				nTotVenda -=  FTVDAtuPremio(.T.)
			EndIf
			FTVDT_Total( 2, nTotVenda )
		Else
			If aDadosJur[09] <> 0 .OR. aDadosJur[01] <> 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Zera o array aDadosJur³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AEval(aDadosJur,{|x,y| aDadosJur[y]:=0 })
				FTVDT_Total( 2, 0 )
				FTVDT_Subtotal( 2, 0 )
				For nX := 1 To Len(aCols)
					aColsDet[nX][nPosDtDProp] := 0
					MaFisAlt("IT_PRCUNI",aCols[nX][nPosVlUnit],nX)
					MaFisAlt("IT_VALMERC",aCols[nX][nPosVlItem],nX)
					FTVDRecalImp(nX,1)
				Next nX
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a tela e toolbar  							 		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDPrepTV( .F., oEncVA )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta o titulo do TOTAL da venda / mercadorias              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDT_Total( 1, STR0007 ) // "Total de Mercadorias"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta a variavel na tela do Troco                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDAjustaTroco()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta os valores de PIS/COFINS caso Haja                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDPisCof()
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o arquivo para recuperação³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If FindFunction("FTVDTemGeraNOrc")
   		lTemGeraNOrc := FTVDTemGeraNOrc()	
 	Else
    	lTemGeraNOrc := .F.
    EndIf

	If (LjNfPafEcf(SM0->M0_CGC) .AND. !lTemGeraNOrc) .OR. (!LJAnalisaLeg(37)[1] .OR. !lTemGeraNOrc)
		lObrigatorio := lRecebe .OR. Obrigatorio( aGets, aTela )
	Else
		lObrigatorio := .T.
	EndIf	

	If lLog4
		If Len(aCols) == 0
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				MsgStop(STR0009) //"Não é possível finalizar a venda pois ainda não foi vendido nenhum produto."
			Else
				ConOut(STR0009) //"Não é possível finalizar a venda pois ainda não foi vendido nenhum produto."
			EndIf			
			Return .F.
		EndIf
		If lRecebe .OR. (lObrigatorio .AND. FTVDTudOk()) //Checa se existe linha vazia 
			If cPaisLoc == "BRA"
				If !lRecebe .AND. MaFisFound("NF") 
		    		If FTVDCORRIPI()
						FTVDT_Total( 2, aTotais[1][2])
					Else				
					FTVDT_Total( 2, MaFisRet(nil, "NF_TOTAL") )
				EndIf                              	
			EndIf
			EndIf
			LjDeLogR(M->LQ_NUM)
			For nX := 1 To Len(aCols)
				If !aCols[nX][Len(aCols[nx])] .AND. !lRecebe
					LJGrLogR(M->LQ_NUM, aCols, nX)
				EndIf
			Next nX
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Checa a obrigatoriedade dos campos da enchoice e da getdados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (LjNfPafEcf(SM0->M0_CGC) .AND. !lTemGeraNOrc) .OR. (!LJAnalisaLeg(37)[1] .OR. !lTemGeraNOrc)
		lObrigatorio := lRecebe .OR. Obrigatorio( aGets, aTela )
	Else
		lObrigatorio := .T.
	EndIf	

	If lRecebe .OR. (lObrigatorio .AND. FTVDTudOk())
	    If cPaisLoc == "BRA"            
	    	If !lRecebe .AND. MaFisFound("NF")
	    		If FTVDCORRIPI()
					FTVDT_Total( 2, aTotais[1][2] + aAcrescimo[1] - FTVDT_DscV(2) + FTVDCalcFrete() )
				Else
					If nOpc == 4
						FTVDT_Total( 2, MaFisRet(nil, "NF_TOTAL") + aAcrescimo[1] - FTVDT_DscV(2) - MaFisRet(,"NF_VALSOL") )
					Else
						If nOpc == 3
							FTVDCalcFrete(Nil,.T.)
						EndIf
						FTVDT_Total( 2, MaFisRet(nil, "NF_TOTAL") + aAcrescimo[1] - FTVDT_DscV(2) )
					EndIf
					lCalcFrete := .F.
				EndIf
		EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra o objeto Panel, ou seja, a "tela" para definicao dos	 ³
		//³ pagamentos somente se houver venda.		                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTVDT_Total( 2 ) > 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Habilita a tela de pagamento.                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPanVA3:Show()
			oPgtos:SetFocus()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta o subtotal do pedido.                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lRecebe
			   If FTVDGetSubTot() > 0 
					If FTVDT_Subtotal(2) > 0 .AND. FTVDT_Subtotal(2) <> FTVDGetSubTot()
						FTVDSetSubTot(FTVDT_Subtotal(2))
					EndIf   
					FTVDT_Subtotal(2, FTVDGetSubTot()) 						  
				ElseIf MaFisFound("NF") 
					If FTVDCORRIPI()
						FTVDT_Total( 2, aTotais[1][2] + aAcrescimo[1] - FTVDT_DscV(2) + FTVDCalcFrete() )
					Else
						// Se a venda tiver Frete com ICMS Solidario, subtraimos esses valores do SubTotal
						If MaFisRet(,"NF_DESPESA") > 0
							If nOpc == 2
								FTVDT_Subtotal( 2, (MaFisRet(,"NF_TOTAL") - (FTVDCalcFrete() + MaFisRet(,"NF_VALSOL"))) )
							Else
								FTVDT_Subtotal( 2, (MaFisRet(,"NF_TOTAL") - FTVDCalcFrete() - MaFisRet(,"NF_VALSOL")) )
							EndIf
							//Se a venda possui ICMS Solidario, o valor de ICMS deve ser recalculado, pois o Frete altera a Base de Calculo
							If MaFisRet(,"NF_VALSOL") > 0 .AND. nOpc <> 2
								lTemICMSol := .T.
							Else
								lTemICMSol := .F.
							EndIf
							//Incluir o valor de frete no total da venda
							If nOpc == 3
								nValFrete := FTVDCalcFrete(Nil,lTemICMSol,@nIcmSolDif)
							Else
								nValFrete := FTVDCalcFrete()
							EndIf
							lCalcFrete := .F. //Seta a variavel para .F. para que nao seja somado novamente o valor do frete no valor total dentro da funcao Lj7AjustaTroco
							If nOpc == 3
								FTVDT_Total( 2, FTVDT_Subtotal(2) + aAcrescimo[1] - FTVDT_DscV(2) + nValFrete + nIcmSolDif )
							ElseIf nOpc == 2
								FTVDT_Total( 2, FTVDT_Subtotal(2) + aAcrescimo[1] - FTVDT_DscV(2) + nValFrete + MaFisRet(,"NF_VALSOL"))
							Else
								FTVDT_Total( 2, FTVDT_Subtotal(2) + aAcrescimo[1] - FTVDT_DscV(2) + nValFrete )
							EndIf
						ElseIf nOpc <> 2
							FTVDT_Subtotal( 2, MaFisRet(,"NF_TOTAL")  )
						EndIf							
					EndIf	
				EndIf   
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se ha desconto e se foi dado depois da condicao de  ³
			//³ pagamento, caso afirmativo, faz o acerto dos totais          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aDesconto[1] == 2
				FTVDT_DscP( 2, aDesconto[2] )
				FTVDT_DscV( 2, aDesconto[3] )
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o desconto foi efetuado antes ou depois da condi-³
			//³ cao de pagamento para acertar o total da venda               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA"
				If GetNewPar("MV_LJREST", .F.)
					If FindFunction("FTVDRestTotal")
						FTVDRestTotal(@aAcrescimo)
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se for finalizacao da venda e Condicao Negociada³
					//³com Acrescimo, efetua o recalculo do Acrescimo. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
					If nOpc == 4 .AND. lAtuPgto .AND. AllTrim(SL1->L1_CONDPG) == "CN" .AND. SL1->L1_JUROS > 0 .AND. MaFisFound("NF") 
					    aAcrescimo[1] := (	FTVDT_TotPar(2) + FTVDPCCRet() + Iif( LJ220AbISS(), MaFisRet(Nil,'NF_VALISS'), 0 ) + SL1->L1_CREDITO - ;
                   							FTVDT_Subtotal(2) + aDesconto[3] )								// Valor do acrescimo
         				aAcrescimo[2] := SL1->L1_JUROS														// Percentual do acrescimo
						FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) + aAcrescimo[1])
					EndIf
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Seleciona as NCCs a serem usadas como parte do pagamento     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 2 .AND. Empty( Trim(SL1->L1_FILRES + SL1->L1_ORCRES) )
				FTVDSeleNCC()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Quando for finalizacao e a NCC for maior que a venda deve inicializar o apagtos ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nOpc == 4 .AND. nNCCUsada >= FTVDT_Total(2)				
					aPgtos := { {Ctod(Space(8)),0,Space(2),{},NIL,NIL,NIL,If(lVisuSint,Space(nTamL4_FORMAID),Space(01)),Space(nTamL4_CHEQUEID)} } // Array para o objeto oPgtos					
				EndIf				
			EndIf
			
			If nNCCUsada <> 0 .AND. nVlrAux > 0
				If nOpc <> 3 .AND. !Empty( SL1->L1_CONDPG )
					FTVDCondPg(	2	, 	SL1->L1_CONDPG	, Nil, Nil, ;
								Nil	, 	Nil				, Nil, Nil, ;
								nOpc, 	lTefPendCS		, Nil, Nil, ;
								@nVlrAcrsFi )
				EndIf
			Else
				If Len(aPgtos) == 1 .AND. aPgtos[1][1] == CtoD(Space(8)) .AND. aPgtos[1][2] == 0 .AND. Empty( aPgtos[1][3] )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Utiliza a condicao de pagamento DEFAULT do cliente, caso esteja habilitado para usa-lo³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SuperGetMV( "MV_CONFCLI" ) == "S"
						cCond := Posicione("SA1",1,xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA,"SA1->A1_COND")
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se a condicao estiver vazia, utilizar a condicao DEFAULT do parametro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(cCond) .OR. nNCCUsada > 0
						If Empty(cCondPad)
							cCond := Space(nTamCondPg)
						Else		
							cCond 	:= cCondPad
							lAltCond:= .T.
							nVlrAcrsFi := 0
						EndIf	
					EndIf
	   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualizo campo de codigo de condicao de pagamento       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					M->LQ_CONDPG := cCond
					FTVDCondPg(	2	, cCond		, Nil, (!nNCCUsada > 0)	, ;
								Nil	, Nil		, Nil, 	Nil				, ;
								nOpc, lTefPendCS, .T., lAltCond			, ;
								@nVlrAcrsFi, @cAlterCond )
					
				ElseIf nOpc <> 2 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Recalcular a condicao de pagamento na tela de pagamento qdo   ³
					//³nao for visualizacao. Chama a funcao de recalculo pq os  va-  ³
					//³lores do SL4 nao sao gravados com os descontos/acrescimos     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cCond := M->LQ_CONDPG   
					If ( AllTrim(cOldTpFrete) <> AllTrim(M->LQ_TPFRET) )
						If SuperGetMV( "MV_CONFCLI" ) <> "S"
							cCond := cCondPad
							M->LQ_CONDPG := cCond
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Setar lAtuList para .F. para nao solicitar senha de "Alteracao³
					//³de parcelas" na finalizacao da venda (nOpc == 4)				 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                    
                    If nOpc == 4
                       lAtuList  := .F.
                    EndIf

					FTVDCondPg(	2	, cCond         , Nil,lAtuList, ;
								Nil	, Nil			, Nil, Nil, ;
								nOpc, lTefPendCS    , .T., lAltCond, ;
								@nVlrAcrsFi )
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Modifica o Action dos botoes das formas de pagamento para nao³
			//³ permitir nova selecao. A forma de pagamento para Lay-Away eh ³
			//³ NF.                                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If cPaisLoc $ "EUA|POR" .AND. lLayAway 			
				bBloco := &("{ || Aviso( '" + STR0001 + "', '" + STR0090 + CRLF +;		// "Como se trata de finalizacao"
							STR0091 + "',{'" + STR0003 + "'} ) }" )						// "de Lay-Away nao e possivel selecionar outra forma de pagamento."
               For nX := 1 to Len(aLayPgtos)
                  aLayPgtos[nX][3]:bAction := bBloco
               Next nX
               FTVDCondPg(1,"NF") 
            EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Prepara a tela e a toolbar para a definicao dos pagamentos 	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			FTVDPrepTV( .T., oEncVA )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta o titulo do TOTAL da venda / mercadorias              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDT_Total( 1, STR0008 ) // "Total da Venda"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta a variavel na tela do Troco                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDAjustaTroco(Nil)
		
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta os valores de PIS/COFINS caso Haja                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDPisCof()
	 	Else
	 		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				MsgStop(STR0009) //"Não é possível finalizar a venda pois ainda não foi vendido nenhum produto."
			Else
				ConOut(STR0009) //"Não é possível finalizar a venda pois ainda não foi vendido nenhum produto."
			EndIf			
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada incluindo para atender a BOPS que solicita o zeramento            ³
//³das formas de pagamento no momento em que entra na tela de Definição de Pagamentos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7031
	ExecBlock( "FTVD7031",.F.,.F., { lCria, lPanVA3 } )
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FTVDDetItem³Autor  ³ Vendas Clientes    ³ Data ³  15/10/2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Faz o detalhamento dos itens da venda                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FATA701 - BTNBMP de Detalhe do Item.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Numero da operacao do sistema(aRotina)             ³±±
±±³          ³ ExpL2 - Indica se possui TEF Pendente CLISITEF             ³±±
±±³          ³ ExpA3 - Array com transacao TEF que foi aprovada           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDetItem(nOpc, lTefPendCS, aTefBKPCS)
Local aArea      := GetArea()          	 													// Area atual do sistema

Local oBtOk																					// Botao Ok
Local oBtSair          					 													// Objetos da Dialog de Detalhes do Item
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local aPos       := {56,6,110,310}      													// Coordenadas da Enchoice
Local aBackGets  := aClone(aGets)       													// Backup do aGets da tela principal
Local aBackTela  := aClone(aTela)       													// Backup do aTela da tela principal
Local aCpoList   := {}                  													// Campos da ListBox
Local oDlgDetIt																				// Objeto deleta item
Local cLine      := ""                  													// String que guarda a codeblock das colunas da listbox
Local aCpoEnch   := {}                  													// Campos da Enchoice
Local oEnchDetIt                        													// Objetos da Enchoice
Local nX         := 0                   													// Variavel Auxiliar
Local nLenHDet   := 0                   													// Qtde. de campos da Array
Local lConfirma  := .F.                 													// Var. de confirmação
Local cNomeCpo   := ""                  													// Campos que serao filtrados para Enchoice
Local nPosDtTes	 := 0                   													// Posicao do Codigo do TES
Local cTesOri    := 0                   													// Tes Original
Local xCampo																				// Campos
Local nPos																					// Posicao
Local nVlrItem		:= 0 																	// Variavel utilizada para recalculo do valor da venda no caso de alteracao do TES
Local nVlrTotal		:= 0 																	// Variavel utilizada para recalculo do valor da venda no caso de alteracao do TES
Local lVassConc	 	:= FTVDVassConc()															//Indica se o cliente utiliza a Vda Assistida Concomitante

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ As variaveis aDadList e oListDetIt foram alteradas suas visibilidades	|
//³ para private para serem visiveis na funcao FTVDAltCF, que sera usada     |
//³ no valid do campo LR_TES                                                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aDadList   := {}        // Dados do ListBox
Private oListDetIt  		   	// Objetos da ListBox com os Detalhes do Item

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializacao das variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosProd := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel Private utilizada na consulta "SB8" do SXB.						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nPosCProd := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]

DEFAULT lTefPendCS := .F.
DEFAULT aTefBKPCS  := {}
                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas de atalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consistencia do produto.                                   				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If n == 0 .OR. aTail(aCols[n]) .OR. Empty(aCols[n][nPosProd])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra a mensagem de erro e habilita as teclas antes de retornar         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		MsgStop(STR0010) //"Selecione um produto válido!"
	Else
		ConOut(STR0010) //"Selecione um produto válido!"
	EndIf	
	FTVDSetKeys(.T.)
	Return Nil
EndIf

nLenHDet  := Len( aHeaderDet )      // Qtde. de campos da Array
nPosDtTes := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})	   	// Posicao do Codigo do TES
cTesOri   := aColsDet[n][nPosDtTes]	// Tes Original

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Campos a serem visualizados na Enchoice.                   				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	aCpoEnch := {"LR_TES", "LR_NLOTE", "LR_LOTECTL", "LR_LOCAL", "LR_NSERIE"}
	If SLR->(FieldPos( "LR_DTVALID" ) ) > 0
		aAdd( aCpoEnch, "LR_DTVALID" )
	EndIf
	If !__lPyme .Or. (FindFunction("LocalizS3") .And. LocalizS3())
		aaDD( aCpoEnch, "LR_LOCALIZ")
	EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para alterar o aCpoEnch									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FTVD7005")
	aCpoEnch := ExecBlock("FTVD7005",.F.,.F.)
	If Empty( aCpoEnch )                                                          
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0011 , STR0012 , {STR0013} ) //"Inconsistência"###"Verifique o retorno do ponto de entrada LJ7005."###"Ok"
		Else
			ConOut(STR0012)
		EndIf	
		Return Nil
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faco o posicionamento do arquivo de produtos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SB1" )
DbSetOrder( 1 )
DbSeek( xFilial( "SB1" ) + aCols[n][nPosProd] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faco a limpeza das var. abaixo para que SB8" do SXB.						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTela := Nil
aGets := Nil

aEval( aHeaderDet,{|ExpA1|AAdd(aCpoList,ExpA1[1]) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Colunas da ListBox.                                        				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLine := "{|| {"

For nX := 1 To nLenHDet
	cLine += "aDadList[oListDetIt:nAt,"+AllTrim(Str(nX))+"]"+If(nX < nLenHDet,",","")
Next nX

cLine += "}}"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrego variaveis de memoria do arquivo SLR                				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nX := 1 to Len( aCpoEnch )
	//Cria variaveis de memoria por _SetOwnerPrvt
	_SetOwnerPrvt(Trim(aCpoEnch[nX]),aColsDet[n][aScan(aHeaderDet,{ |ExpA1| AllTrim( ExpA1[2] ) == aCpoEnch[nX] })])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega a TES para verificar se teve alteração							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCpoEnch[nX] == "LR_TES"
		cTesAnt := M->&( aCpoEnch[nX] )
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrego o item selecionado no aCols atual para o Array da ListBox        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aDadList,Array( nLenHDet ) )

For nX := 1 To nLenHDet
	aDadList[1][nX] := aColsDet[n][nX]
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Layout da Tela de Detalhes.                                				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgDetIt TITLE STR0014 FROM 10.5,12 to 280,640 OF oDlgDetIt PIXEL //"Detalhes do Item"

oEnchDetIt := MsMGet():New("SLR",0,3,,,,aCpoEnch,aPos,,,,,,,,.T.)

DEFINE SBUTTON oBtOk FROM 118,250 TYPE 1 ENABLE OF oDlgDetIt ACTION ( lConfirma := .T.,oDlgDetIt:End() )
DEFINE SBUTTON oBtSair FROM 118,283 TYPE 2 ENABLE OF oDlgDetIt ACTION ( lConfirma := .F.,oDlgDetIt:End() )

oListDetIt := TWBrowse():New( 0.5,0.8 ,304, 43,,aCpoList,,oDlgDetIt)

oListDetIt:SetArray( aDadList )
oListDetIt:bLine := &cLine

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida se a Venda Assitida estah configurada para vendas concomitante³
//³ Se o produto jah foi impresso no ECF, a campo da TES nao pode ser    ³
//³ alterado, assim, trava ele na enchoice.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVAssConc 
	If !Empty( aCols[n][nPosProd] )    

		If LjNfPafEcf(SM0->M0_CGC) 
			oEnchDetIt:oBox:lReadOnly := .T.
		Else
		For nX := 1 To Len(oEnchDetIt:AENTRYCTRLS)
			If "M->LR_TES" $ oEnchDetIt:AENTRYCTRLS[nX]:CREADVAR  
				oEnchDetIt:AENTRYCTRLS[nX]:LREADONLY := .T.  	// Marca como somente leitura
				oEnchDetIt:AENTRYCTRLS[nX]:LACTIVE 	 := .F.     // Marca como disable
			EndIf
		Next	
	EndIf
EndIf	
EndIf	

ACTIVATE MSDIALOG oDlgDetIt CENTERED ON INIT ( oEnchDetIt:SetFocus() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Confirmacao da tela de Detalhes.                           				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lConfirma
	For nX := 1 to Len( aCpoEnch )
		nPos := aScan(aHeaderDet,{ |ExpA1| AllTrim( ExpA1[2] ) == aCpoEnch[nX] })
		xCampo := M->&( aCpoEnch[nX] )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ao alterar a TES, deve-se atualizar tambem o CFO e recalcular os     ³
		//³ valores da venda, pois pode haver cálculo de substituicao tributária ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aCpoEnch[nX] == "LR_TES" .And. cTesOri <> xCampo
			FTVDAltTes( xCampo, @lTefPendCS, @aTefBKPCS )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se houve alguma alteração nas informacoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aColsDet[n][nPos] <> xCampo
			aColsDet[n][nPos] := xCampo
		EndIf
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Recalcula os impostos variaveis...                                              ³
	//³Valoriza os campos de impostos no aColsDet e atualiza interface com o usuario...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc <> "BRA" .AND. cTesOri <> aColsDet[n][nPosDtTes]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³BOPS 111545/109909 - Envia cTesOri como parametro para   ³
		//³a função FTVDRecalImp, para recalculo correto dos impostos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDRecalImp(n,2,"IT_TES",Nil,cTesOri)
	EndIf
EndIf

aGets := aClone(aBackGets)
aTela := aClone(aBackTela)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recuperando area do sistema                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita as teclas de atalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys(.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSerialºAutor  ³ Vendas Clientes    º Data ³  16/10/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a validacao do Serial digitado              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 - Indica que a chamada foi a partir da finalizacao   º±±
±±º          ³         da venda atual.                                    º±±
±±º          ³         .T. - Indica que foi chamado no final da venda.    º±±
±±º          ³         .F. - Indica que foi chamado de qualquer ponto     º±±
±±º          ³               do programa.                                 º±±
±±º          ³ ExpN2 - Posicao do Produto no aCols que esta sendo validadoº±±
±±º          ³         (para o caso do 1 parametro estiver .T.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ FATA701 													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSerial(lFinalVend, nLinProd)
Local cProduto   	:= ""                                										// Codigo do Produto
Local cTES       	:= ""                                										// Codigo do Tes
Local cLocal     	:= ""                          										    // Armazem padrao
Local cNSerie    	:= ""							 										    // Numero de Serie
Local cLoteCtl   	:= ""								  										// Numero do Lote
Local cNLote     	:= ""                                										// Numero do Sub-Lote
Local cLocaliza  	:= ""                                										// Codigo da Localizacao
Local nQtdVen    	:= ""                                										// Qtde de itens vendidos
Local nX         	:= 0 								  										// Variavel Auxiliar
Local lRet       	:= .T.								  										// Retorno da Funcao
Local nPosQuant	 	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade
Local nLinSerie  	:= 0								  										// Numero de linha do acols para validar o numero de serie
Local nPosProd   	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})          // Posicao do codigo do produto
Local nPosTes	 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})		        // Posicao do Codigo do TES
Local nPosLocal  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCAL" })		    // Posicao do local (armazem)
Local nPosNSerie 	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NSERIE" })	        // Posicao do Numero de serie
Local nPosLoteCTL	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOTECTL" })			// Posicao do Lote            
Local nPosNLote  	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_NLOTE" })			// Posicao do Sub Lote
Local nPosLocaliz	:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_LOCALIZ"})			// Posicao do Localizacao    
Local lFTVD7055		:= ExistBlock("FTVD7055")														// Bloco de código para evitar a validação do número de série
Local lRetFTVD7055	:= .F.

Default lFinalVend 	:= .F.
Default nLinProd	:= n

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o bloco de código que pode cancelar a validação³
//³do número de série do produto.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7055
	lRetFTVD7055 := ExecBlock("FTVD7055")
	If !lRetFTVD7055
		Return .T.
	EndIf
EndIf
	

SBF-> ( DbSetOrder(3) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi chamado do LR_NSERIE e atualiza o campo lote se o mesmo ³
//³ ainda nao foi informado.                                                ³
//³ Antes posiciona no registro correto da tabela SBF                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "LR_NSERIE" $ ReadVar() .AND. !Empty(&(ReadVar()))
	SBF-> ( DbSeek(xFilial( "SBF" ) + &(ReadVar())) )
	M->LR_LOTECTL := SBF->BF_LOTECTL
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executo a atualizacao das variaveis necessarias para a finalizacao da   ³
//³ venda ou para validacao do campo na Enchoice de Detalhes do Item.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lFinalVend
	cProduto   := aColsDet[nLinProd][aPosCpoDet[nPosProd,2]]
	nQtdVen    := aCols[nLinProd][nPosQuant]    
	
	cTES       := aColsDet[nLinProd][aPosCpoDet[nPosTes][2]]
	cLocal     := aColsDet[nLinProd][aPosCpoDet[nPosLocal][2]]
	cNSerie    := aColsDet[nLinProd][aPosCpoDet[nPosNSerie][2]]
	cLoteCtl   := aColsDet[nLinProd][aPosCpoDet[nPosLoteCTL][2]]
	cNLote     := aColsDet[nLinProd][aPosCpoDet[nPosNLote][2]]
	cLocaliza  := aColsDet[nLinProd][aPosCpoDet[nPosLocaliz][2]]
Else
	cProduto   := aColsDet[n][aPosCpoDet[nPosProd,2]]
	nQtdVen    := aCols[n][nPosQuant]    
	cTES       := aColsDet[nLinProd][aPosCpoDet[nPosTes][2]]		

	cLocal     := M->LR_LOCAL
	cNSerie    := M->LR_NSERIE
    
    If !__lPyme .Or. (FindFunction("LocalizS3") .And. LocalizS3())
    	cLoteCtl   := M->LR_LOTECTL
	    cNLote     := M->LR_NLOTE
	    cLocaliza  := M->LR_LOCALIZ
    Else 
    	cLoteCtl   := Space(Len(SLR->LR_LOTECTL))
	    cNLote     := Space(Len(SLR->LR_NLOTE))
	    cLocaliza  := Space(Len(SLR->LR_LOCALIZ))
    EndIf
    
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o produto dentro do SB1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SB1->(DbSetOrder(1))
SB1->(DbSeek(xFilial("SB1") + cProduto))

SF4->(DbSetOrder(1))
SF4->(DbSeek(xFilial("SF4") + cTes))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o produto possui controle de rastro.                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ\ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Rastro(cProduto) 
	If (SB1->B1_RASTRO == "L") .AND. Empty(cLoteCtl) .AND. (SF4->F4_ESTOQUE == "S")        
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0015, STR0162 + cProduto, {STR0013} ) //"Atenção"###" "Checar o campo Lote para o produto " "###"Ok"
		Else
			ConOut(STR0162 + cProduto)
		EndIf	
		lRet := .F.			
	ElseIf (SB1->B1_RASTRO == "S")  .AND. (Empty(cNLote) .OR. Empty(cLoteCtl)) .AND. (SF4->F4_ESTOQUE == "S")   
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0015, STR0163 + cProduto, {STR0013} ) //"Atenção"### "Checar os campos Lote e Sub-Lote para o produto "###"Ok"
		Else
			ConOut(STR0163 + cProduto)
		EndIf	
		lRet := .F.	
	EndIf
EndIf

If ( lRet )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o item selecionado esta excluido.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aTail( aCols[nLinProd] )
		lRet := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o produto usa localizacao fisica.                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf Localiza( cProduto ) .AND. Empty(cLocaliza) .AND. (SF4->F4_ESTOQUE == "S")      
		If lFinalVend .And. (Type("lAutoExec") <> "L" .OR. !lAutoExec)
			Aviso( STR0015 , STR0164 + cProduto, {STR0013} ) //"Atenção"### "Checar o campo Endereço para o produto "###"Ok"
		Else
			ConOut(STR0164 + cProduto)
		EndIf		
		lRet := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se foi informado o Armazem.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf lFinalVend .And. Empty( cLocal )                                                                 
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0015 , STR0018 , {STR0013} ) //"Atenção"###"Digitação do Armazém é obrigatória !"###"Ok"
		Else
			ConOut(STR0018)
		EndIf	
		lRet := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a tes selecionada permite baixa no estoque.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf lFinalVend .And. !A410ValTES( cTes )
		lRet := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a quantidade digitada na venda corresponde a 1 item.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf lFinalVend .And. !Empty(cNSerie) .AND. nQtdVen <> 1 // Quantidade deve ser validada (1 item para cada serial)
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0015 , STR0019 , {STR0013} ) //"Atenção"###"A Quantidade por serial deve ser igual a 1 !"###"Ok"
		Else
			ConOut(STR0019)
		EndIf		
		lRet := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso o numero de serie estiver devidamente digitada...              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf lFinalVend .And. !Empty(cNSerie)
		
		If lFinalVend					// Se for finalizacao de venda, nLinSerie sera o nLinProd, senao sera o n
			nLinSerie := nLinProd
		Else
			nLinSerie := n
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o numero de serie foi utilizado por outros itens do mesmo porduto. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len( aColsDet ) // Verifica se a serial ja foi utilizada
			If !aTail(aCols[nX]) .AND. (nX <> nLinSerie )							// Nao verifico no item atual
				If (aColsDet[nX][aPosCpoDet[nPosNSerie][2]] == cNSerie) .AND. (aColsDet[nX][nPosProd] == aColsDet[nLinSerie][nPosProd] ) // Deve validar com relacao aos outros campos
					If Type("lAutoExec") <> "L" .OR. !lAutoExec     
						Aviso( STR0015 , STR0020 , {STR0013} ) 							//"Atenção"###"Numero de Serial já foi utilizada em outro item !"###"Ok"
					Else
						ConOut(STR0020)
					EndIf				
					lRet := .F.
				EndIf
			EndIf
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso o numero foi digitado, conferir se o mesmo esta cadastrado     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea( "SBF" )
		DbSetOrder(4)
		If !DbSeek(xFilial( "SBF" ) + cProduto + cNSerie)
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				Aviso( STR0015 , STR0021 , {STR0013} ) //"Atenção"###"Não existe este número de serial disponível para uso !"###"Ok"
			Else
				ConOut(STR0021)
			EndIf			
			lRet := .F.
		EndIf
		
		If ( lRet )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verificando a integridade das informacoes cadastradas.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SBF->BF_PRODUTO     <> cProduto
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					Aviso( STR0015 , STR0022 , {STR0013} ) //"Atenção"###"Este serial está sendo utilizado por outro produto da loja !"###"Ok"
				Else
					Conout(STR0022)
				EndIF				
				lRet := .F.
			ElseIf SBF->BF_LOCAL   <> cLocal
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					Aviso( STR0015 , STR0023 + SBF->BF_LOCAL , {STR0013} ) //"Atenção"###"Rever Localização do Produto... Local: "###"Ok"
				Else
					ConOut(STR0023 + SBF->BF_LOCAL)
				EndIf				
				If lFinalVend
					lRet := .F.
				EndIf
			ElseIf SBF->BF_LOCALIZ <> clocaliza
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					Aviso( STR0015 , STR0024+ SBF->BF_LOCALIZ , {STR0013} ) //"Atenção"###"Rever Localização do Produto... Localização: "###"Ok"
				Else
					ConOut(STR0024+ SBF->BF_LOCALIZ)
				EndIf				
				If lFinalVend
					lRet := .F.
				EndIf
			ElseIf SBF->BF_NUMLOTE <> cNLote .AND. Rastro(cProduto, 'S')
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					Aviso( STR0015 , STR0025 + SBF->BF_NUMLOTE, {STR0013} ) //"Atenção"###"Rever Localização do Produto... Lote: "###"Ok"
				Else
					ConOut(STR0025 + SBF->BF_NUMLOTE)
				EndIf				
				If lFinalVend
					lRet := .F.
				EndIf
			ElseIf SBF->BF_LOTECTL <> cLotectl
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					Aviso( STR0015 , STR0026 + SBF->BF_LOTECTL , {STR0013} ) //"Atenção"###"Rever Localização do Produto... Sub-Lote: "###"Ok"
				Else                                 
					ConOut(STR0026 + SBF->BF_LOTECTL)							
				EndIf				
				If lFinalVend
					lRet := .F.
				EndIf
			EndIf         
			
		EndIF
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDLote  ºAutor  ³ Vendas Clientes    º Data ³  20/10/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a validacao do lote digitado nos detalhes   º±±
±±º          ³ da venda Assistida (resolucao do BOPS 109225)              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Armazem do produto(opcional)                       º±±
±±º          ³ ExpC2 - Lote do produto(opcional)                          º±±
±±º          ³ ExpC3 - Sublote do produto(opcional)                       º±±
±±º          ³ ExpN4 - Quantidade solicitada para o produto(opcional)     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLote(cLocal	, cLoteSel	, cSubLoteSel, nQuant)

Local aArea		:= GetArea()
Local lRet		:= .T.																// Retorno da funcao, liberando ou nao o campo para edicao
Local lRetSB1	:= .T.																// Retorno da pesquisa do produto, necessaria para validar se o mesmo tem controle por lote/rastro
Local cRastro	:= SuperGetMV("MV_RASTRO")											// Verifica se a rastreabilidade esta' habilitada
Local cEstNeg  := SuperGetMV("MV_ESTNEG")											// Verifica se e' permitido fazer movimentacoes de estoque com saldo negativo
Local nPosProd	:= Ascan(aHeaderDet,{|x| AllTrim(Upper(x[2])) == "LR_PRODUTO"}) 	// Guarda posicao do campo LR_PRODUTO para procura no aColsDet
Local nPosQtde	:= Ascan(aHeader,   {|x| AllTrim(Upper(x[2])) == "LR_QUANT"})   	// Guarda posicao do campo LR_QUANT para procura no aCols
Local aAreaSB1	:= SB1->(GetArea())												// Guarda area atual do SB1
Local aAreaSB8	:= SB8->(GetArea())												// Guarda area atual do SB8
Local nQtdVda	:= 0																// Quantidade vendida, informada no aCols
Local cLote		:= Space(TamSX3("LR_LOTECTL")[1])									// Retorno para o campo Lote
Local cSubLote	:= Space(TamSX3("LR_NLOTE")[1])									// Retorno para o campo SubLote
Local dDtValid	:= ""																// Retorno para o campo SubLote
Local nSaldo	:= 0																// Data de validade do lote
Local lEmpPrev 	:= (SuperGetMV("MV_QTDPREV")== "S")								// Verifica se esta baixando empenho previsto

DEFAULT nQuant		:= aCols[n][nPosQtde]										 	// Quantidade vendida da linha atual
DEFAULT cLocal		:= M->LR_LOCAL													// Armazem (Local) em que o produto foi vendido
DEFAULT cLoteSel	:= M->LR_LOTECTL												// Lote selecionado pelo usuario
DEFAULT cSubLoteSel := M->LR_NLOTE													// SubLote selecionado pelo usuario

Static _aItensLote	:= {"",{}}														// Controla a notificacao sobre a validade do lote para cada item


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a versao 10, verifica se o campo existe antes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SLR->(FieldPos( "LR_DTVALID" ) ) > 0
	dDtValid	:= Space(TamSX3("LR_DTVALID")[1])
Else
	dDtValid	:= Space(TamSX3("LQ_EMISSAO")[1])
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A cada novo orcamento, a variavel _aItensLote sera reiniciada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _aItensLote[1] <> M->LQ_NUM
	_aItensLote[1] := M->LQ_NUM
	_aItensLote[2] := {}
EndIf

If Empty(cLoteSel)
	Return(lRet)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o sistema esta' configurado para controle por lote.                          ³
//³Se estiver, prossegue com as validacoes somente se for digitado alguma coisa,            ³
//³para nao ficar apresentando mensagens toda vez que o usuario passar pelo campo LR_LOTECTL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cRastro <> "S" .AND. AllTrim(cLoteSel) <> ""
	lRet := .F.
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		Aviso(STR0148,STR0149,{STR0003},2) //"Lote","O sistema não está configurado para controle por lote/rastro.","Ok"
	Else
		ConOut(STR0149)
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quantidade vendida no aCols, ja' que aColsDet nao possui quantidade. ³
//³Se o campo "Quantidade" nao existir no aCols, assume 1 como quantidade vendida³
//³(porque pelo menos 1 unidade tem que ser vendida                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If nPosQtde > 0
		nQtdVda := nQuant
	Else
		nQtdVda := 1
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura no SB1, para verificar se o produto possui controle por lote/rastro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. cRastro == "S" .AND. Len(aColsDet) > 0 
	DbSelectArea("SB1")
	DbSetOrder(1) // B1_FILIAL + B1_COD
	If ( DbSeek( xFilial("SB1") + aColsDet[n][nPosProd] ) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o armazem (local) nao foi alimentado pelo aColsDet, pega o local do cadastro de produtos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim(cLocal) == ""
			cLocal := SB1->B1_LOCPAD
		EndIf
		If SB1->B1_RASTRO == "N"
			lRetSB1 := .F.
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				Aviso(STR0148,STR0150,{STR0003},2)//"Lote","Este produto não possui controle por lote/rastro.","Ok"
			Else
				ConOut(STR0150)
			EndIf			
		EndIf
	Else
		lRet := .F.
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso(STR0148,STR0151,{STR0003},2)//"Lote", "Produto não cadastrado.","Ok"
		Else
			ConOut(STR0151)
		EndIf		
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se o lote existe, e se ha' quantidade disponivel para ser vendida,                           ³
//³observando o conteudo do parametro MV_ESTNEG (permite movimentacoes em produtos com saldo negativo0.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. lRetSB1 .AND. cRastro == "S" .AND. Len(aColsDet) > 0
	If Empty(cSubLoteSel)
		cSubLoteSel	:= ""
	EndIf
	
	DbSelectArea("SB8")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSetOrder(3)
	If (DbSeek( xFilial("SB8") + aColsDet[n][nPosProd] + cLocal + cLoteSel + cSubLoteSel))
	
		nSaldo	:= SB8Saldo(NIL,NIL,NIL,NIL,NIL,lEmpPrev)
	
		If nSaldo < nQtdVda
			lRet := .F.
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				Aviso(STR0148,STR0152,{STR0003},2)//"Lote", "A quantidade disponível neste lote não é suficiente para suprir a quantidade informada.","Ok"
			Else
				ConOut(STR0152)
			EndIf			
		EndIf          
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a data de validade do produto, e apresenta uma mensagem para o usuario,         ³
		//³permitindo ou nao a escolha do produto (somente se a data de validade estiver preenchida)³
		//³Ao confirmar o lote vencido, a resposta sera armazenada para este item durante a venda.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .AND. (aScan(_aItensLote[2],{|x|	(x[1] == N) .AND.;
													(x[2] == aColsDet[n][nPosProd])  .AND.;
													(x[3] == cLoteSel+cSubLoteSel)}) == 0)
			If !Empty(SB8->B8_DTVALID)
				If SB8->B8_DTVALID < dDataBase
					If (Type("lAutoExec") == "L" .AND. lAutoExec) .Or. ((Type("lAutoExec") <> "L" .OR. !lAutoExec) .And. MsgYesNo(STR0153,STR0154))  //"Este produto deste lote está com a validade vencida. Continua?","Data de Validade"					
						lRet := .T.
						AAdd(_aItensLote[2],{N , aColsDet[n][nPosProd], cLoteSel + cSubLoteSel, SB8->B8_DTVALID })
						dDtValid := SB8->B8_DTVALID   
 			   			M->LR_DTVALID := dDtValid
					Else
						lRet := .F.
					EndIf
		 		Else
		   			dDtValid := SB8->B8_DTVALID   
		   			M->LR_DTVALID := dDtValid
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Guarda o sublote, para retorno ao campo "Sublote" da tela, ao final da funcao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			cSubLote := SubStr(SB8->B8_NUMLOTE,1,Len(cSubLote))
		EndIf
	Else
		lRet := .F.
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso(STR0148,STR0155,{STR0003},2)//"Lote", "O lote não foi informado ou não existe.","Ok"
		Else
			ConOut(STR0155)
		EndIf		
	EndIf
EndIf

RestArea(aAreaSB1)
RestArea(aAreaSB8)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa o campo antes de retornar e deixa prosseguir, caso o sistema ou produto nao tenha controle por lote³
//³OBS.: em caso de implementacoes futuras, este tratamento deve estar sempre antes do retorno para o campo ³
//³LR_LOTECTL                                                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cRastro <> "S" .OR. !lRetSB1
	lRet := .T.
	M->LR_LOTECTL := cLote
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna o campo "Sublote" preenchido, simulando a pesquisa padrao do SXB, caso o campo exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Ascan(aHeaderDet,{|x| AllTrim(Upper(x[2])) == "LR_NLOTE"}) > 0
	M->LR_NLOTE := cSubLote
EndIf

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDPrepTV ³ Autor ³ Vendas Clientes      ³ Data ³ 17/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina que prepara a tela de venda para a definicao dos 	  ³±±
±±³			 ³ pagamentos.												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ void FATA701( ExpL1, ExpO1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 -	.T. - Prepara para pagamentos (DEFAULT)           ³±±
±±³			 ³          .F. - Restaura a anterior                         ³±±
±±³			 ³ ExpO1 -  Enchoice da venda (SL1)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ FATA701 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPrepTV( lPrepara, oEncVA )

DEFAULT lPrepara := .T.

If lPrepara                    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salva a posicao atual das funcoes (aFuncoes)				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	FTVDF_Salva(.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Muda titulo e a dica da opcao \Detalhar\Pagamento 			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Titu(  4, STR0027 ) // "Venda"
	FTVDF_Dica(  4, STR0028 ) // "Retornar para venda"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita no menu as opcoes padrao                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Menu(  1, !lRecebe )	// Gravar orcamento
	FTVDF_Menu(  4, !lRecebe )	// Retornar para venda
	FTVDF_Menu(  5, .F. )		// Item
	FTVDF_Menu(  6, .F. )		// Frete
	FTVDF_Menu(  8, .F. )		// Efetuar reserva
	FTVDF_Menu(  9, .F. )		// Consultar reserva
	FTVDF_Menu( 10, .F. )		// Consultar estoque
	FTVDF_Menu( 11, .F. )		// Desconto
	FTVDF_Menu( 12, .F. )		// Tabela de precos
	FTVDF_Menu( 15, .T. )		// Financiamento
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita as opcoes de venda e Financiamento (fator)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Menu(  2, .T. )		// Venda
	FTVDF_Menu( 14, .T. )		// Consulta Eletronica
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a posicao das funcoes (aFuncoes)					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Salva(.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Muda titulo e a dica da opcao \Detalhar\Pagamento 			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Titu(  4, FTVDF_Titu(4) ) // "Pagamento"
	FTVDF_Dica(  4, FTVDF_Dica(4) ) // "Definir pagamento"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita no menu as opcoes padrao                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Menu(  5, .T. )		// Item
	FTVDF_Menu(  6, .T. )		// Frete
	FTVDF_Menu(  8, .T. )		// Efetuar reserva
	FTVDF_Menu(  9, .T. )		// Consultar reserva
	FTVDF_Menu( 10, .T. )		// Consultar estoque
	FTVDF_Menu( 11, .T. )		// Desconto
	FTVDF_Menu( 12, .T. )		// Tabela de precos
	FTVDF_Menu( 15, .T. )		// Troca de mercadorias
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita as opcoes de venda e Financiamento (fator)   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDF_Menu(  2, .F. )		// Venda
	FTVDF_Menu( 14, .F. )		// Financiamento
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita os objetos da enchoice							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEncVA:oBox:lReadOnly := lPrepara

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDMontPg ºAutor  ³ Vendas Clientes    º Data ³  08/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o painel dos botoes com as formas de pagamento        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Void FTVDMontPg( ExpO1, ExpO2, ExpA1 )                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Objeto Panel que deverah conter os botoes com as    º±±
±±º          ³        formas de pagamento                                 º±±
±±º          ³ExpO2 - Objeto Panel que deverah conter as informacoes da   º±±
±±º          ³        Condicao Negociada                                  º±±
±±º          ³ExpA3 - Array com a posicao relativa do Panel               º±±
±±º          ³ExpN4 - Numero da operacao do sistema                       º±±
±±º          ³ExpA5 - Array com as formas de pagto. para finalizacao de   º±±
±±º          ³        Lay-Away                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FTVDDefPag                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDMontPg( oPanVAPg	, oPanCondNeg, aPosObjPg, nOpc,;
	 				aLayPgtos 	, lTefPendCS , aTefBKPCS, cAlterCond,;
	 				nVlrAcrsFi  )
	 				
Local aArea 		:= GetArea()
Local aObjButtons 	:= {}																					// Array contendo o objeto dos botoes
Local aInfButtons 	:= {}																					// Array contendo informações dos botoes
Local aPosObjBut	:= {}
Local aObjCondNeg 	:= {}
Local aInfCondNeg 	:= {}
Local aPosCondNeg	:= {}                                                             
Local aTipoJuros 	:= { STR0029, STR0030, STR0031 }														// Variavel para o combo box da condicao negociada //"1 - Simples"###"2 - Composto"###"3 - Tabela Price"
Local lCalcFin      := (SuperGetMv("MV_CALCFIN",,"M")== "M")
Local aDadosCNeg	:= { { aTipoJuros[1], dDatabase, 0, M->LQ_JUROS, 1, 30, lCalcFin, .F. }, Array(8) }		// Variavel para os objetos da tela da condicao negociada
Local aTecAtalho    := {}																					// Array contendo teclas de atalho
Local aAreaSX3 		:= {}																					// Array contendo a area do SX3
Local oIntDVenc
Local nItensLin		:= 0																					// Variavel que recebe item da linha
Local nLinha 		:= 0																					// Variavel que recebe numero da linha
Local nX, nY		:= 0																					// Variavel contador
Local nObjetos		:= 7																					// Variavel que recebe numero de objetos
Local cMvSimb1		:= SuperGetMV("MV_SIMB1")																// Variavel que recebe o parametro MV_SIMB1
Local cVldLQCondPg	:= ""
Local cWhenQCondPg	:= ""
Local bBloco        := {|| NIL }
Local aRet
Local lLj7010		:= ExistBlock("LJ7010")																	// Variavel logica para checar Ponto de entrada
Local lFTVD7020		:= ExistBlock("FTVD7020")																	// Variavel logica para checar Ponto de entrada
Local lAddBtn
Local lHideBtn		:= .F.
Local lCriaBt       := .T. 																					// Variavel para utiliacao de Templates
Local nTamAE_COD    := TamSX3("AE_COD")[1]    																// Tamanho do campo AE_COD
Local nTamE4_COD    := TamSX3('E4_CODIGO')[1] 																// Tamanho do campo E4_CODIGO
Local nTamLQ_CON    := TamSX3("LQ_CONDPG")[1] 																// Tamanho do campo LQ_CONDPG
Local nPosAE_MSBL	:= SAE->(FieldPos( "AE_MSBLQL" ) )														// Verifica se existe o campo AE_MSBLQL

DEFAULT nVlrAcrsFi 	:= 0

Static aFormPgtos	:= {} 

If Empty(M->LQ_CONDPG) .OR. M->LQ_CONDPG == "CN "
	M->LQ_CONDPG		:= Space(nTamAE_COD)
Else
	cDescCondPg := Posicione("SE4",1,xFilial("SE4")+M->LQ_CONDPG,"SE4->E4_DESCRI")
EndIf
If Empty(M->LQ_TIPOJUR)
	M->LQ_TIPOJUR		:= 0
EndIf
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa o X3_VLDUSER do campo LQ_CONDPG                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
DbSelectArea("Sx3")
aAreaSX3 := GetArea()
DbSetOrder(2)
If DbSeek( "LQ_CONDPG" )
	If !Empty(SX3->X3_VLDUSER)
		cVldLQCondPg := AllTrim(SX3->X3_VLDUSER)
	Else
		cVldLQCondPg := ".T."
	EndIf
	If !Empty(SX3->X3_WHEN)
		cWhenQCondPg := AllTrim(SX3->X3_WHEN)
	Else
		cWhenQCondPg := ".T."
	EndIf
EndIf
RestArea( aAreaSX3 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o Campo para a Condicao de Pagamento (via SE4)       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
@ aPosObjPg[1,3]-aPosObjPg[1,1]-10, 002 SAY STR0032 PIXEL OF oPanVAPg  //"Condição de Pgto"

@ aPosObjPg[1,3]-aPosObjPg[1,1]-12, 060 MSGET oCondPg 	VAR M->LQ_CONDPG F3 Posicione("SX3",2,"LQ_CONDPG ","X3_F3") ;
														Valid (  (	Empty(M->LQ_CONDPG).OR.ExistCpo("SE4",M->LQ_CONDPG)) .AND.;
																 	&(cVldLQCondPg)	.AND. 									    ;
																	(FTVDVldCond(M->LQ_CONDPG, @cDescCondPg, @oDescCondPg, @oPgtos, @cAlterCond, nOpc, @nVlrAcrsFi)) ) ; 
														WHEN ( nOpc <> 2 .AND. !lLayAway ) .AND. !lTefPendCS .AND. &(cWhenQCondPg) PIXEL OF oPanVAPg      
oCondPg:bGotFocus := {|| oCondPg:bGotFocus := NIL }
oCondPg:SetFocus()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o oPgto com a condicao selecionada assim que sair do oCondPgto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCondPg:bLostFocus := { ||If(!Empty( M->LQ_CONDPG ), FTVDVldCond(M->LQ_CONDPG, @cDescCondPg, @oDescCondPg, @oPgtos, @cAlterCond, nOpc, @nVlrAcrsFi), .T. ) }
oPgtos:Refresh()

@ aPosObjPg[1,3]-aPosObjPg[1,1]-10, 090 SAY oDescCondPg VAR cDescCondPg PIXEL OF oPanVAPg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os botoes com base nas administradoras financeiras     ³
//³ Mantem sempre Dinheiro e cheque como os primeiros e          ³
//³ Condicao Negociada por ultimo                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFormPgtos	:= {}
DbSelectArea("SX5")
If DbSeek(xFilial("SX5")+"24"+cMvSimb1)	// Dinheiro
	aAdd( aFormPgtos, { AllTrim(SX5->X5_CHAVE), X5Descri() })
EndIf
If DbSeek(xFilial("SX5")+"24"+MVCHEQUE)	// Cheque
	aAdd( aFormPgtos, { AllTrim(MVCHEQUE), X5Descri() })
EndIf

DbSelectArea("SAE")
DbSetOrder(1)	// AE_FILIAL + AE_COD
DbSeek( xFilial("SAE") )

lAddBtn := .T.

While SAE->AE_FILIAL == xFilial("SAE") .AND. !Eof()
	If !(SAE->AE_TIPO $ MVCHEQUE .OR. IsMoney(SAE->AE_TIPO))
	    If SX5->(DbSeek(xFilial("SX5")+"24"+SAE->AE_TIPO))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada para informar se o botão de forma de pagto deve ou não aparecer.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFTVD7020
				lAddBtn := ExecBlock("FTVD7020", .F., .F., { Upper(AllTrim(X5Descri())) })
			EndIf
	
			If lAddBtn
		    
		    	If aScan( aFormPgtos, { |x| AllTrim(x[1]) == AllTrim(SAE->AE_TIPO) } ) == 0
		    		aAdd( aFormPgtos, { AllTrim(SAE->AE_TIPO), X5Descri() } )
		    	EndIf

				If ( nPosAE_MSBL > 0 .AND. SAE->AE_MSBLQL <> "1" ) .OR. nPosAE_MSBL == 0
					aAdd( aAdmFinanc, { SAE->AE_TIPO, SAE->AE_DESC, SAE->AE_COD } )
		    	EndIf
		    EndIf
		    
		EndIf

	EndIf
	
	DbSkip()
End

If ! lFTVD7020 .OR. ( lFTVD7020 .AND. ExecBlock("FTVD7020", .F., .F., { Upper(STR0033) }) ) // Cond.Negociada //"Cond.Negociada"
	aAdd( aFormPgtos, { "CN", STR0033 } )   // Cond.Negociada //"Cond.Negociada"
EndIf

If ! lFTVD7020 .OR. ( lFTVD7020 .AND. ExecBlock("FTVD7020", .F., .F., { Upper(STR0034) }) ) // Cond.Negociada //"Cond.Negociada"
	aAdd( aFormPgtos, { ""  , STR0034 } )   // Zerar Pagamentos //"Zerar Pagamentos"
EndIf

If Len( aAdmFinanc ) > 4
	aSort( aAdmFinanc, 3, Len(aAdmFinanc)-4, { |x,y| x[1]+x[2] < y[1]+y[2] })
EndIf
If Len( aFormPgtos ) > 4
	aSort( aFormPgtos, 3, Len(aFormPgtos)-4, { |x,y| x[1]+x[2] < y[1]+y[2] })
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criação de um botao customizado                                           ³
//³------------------------------------------------------------------------------------------------³
//³Observacao : So podera ser incluido um unico botao para customizacao                            ³
//³o segundo parametro devera ser passado como caracter                                            ³
//³------------------------------------------------------------------------------------------------³
//³Retorno  Array com dados do Botao:                                                              ³
//³aRet[1]:='Nome do Botao"                                                                        ³
//³aRet[2]:='Nome da funcao que sera executada                                                     ³
//³Exemplo :                                                                                       ³
//³aRet:= {'Gabryella',Execblock('GABCN',.F.,.F.)}                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("FTVD7007")

	aRet := ExecBlock("FTVD7007",.F.,.F.)

    If ValType(aRet)=='A' .AND. Len(aRet) % 2 <> 0
    	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0011 , STR0035 , {"Ok"} ) //"Inconsistência"###"Verifique o retorno do ponto de entrada LJ7007!"
		Else
			ConOut(STR0035)
		EndIf		
		Return Nil
    EndIf   

    For nX := 1 To Len(aRet) Step 2
	    aAdd( aFormPgtos, { "BOTAO_CUSTOMIZADO", aRet[nX] ,,, aRet[nX+1]} )		// Botão customizado
	Next nX

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a Template Function "TPLDRO_PGTO", para que o array de formas de pagamento seja limpo e ³
//³nenhum botão de forma de pagamento seja carrecado                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("TPLDRO_PGTO")
	lCriaBt := ExecTemplate("TPLDRO_PGTO",.F.,.F.)
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo para saber quantos botoes cabem por linha      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nItensLin := Int( (aPosObjPg[1,4] - aPosObjPg[1,2] - 8) / 54 )
If Len(aFormPgtos) < nItensLin
	nItensLin := Len(aFormPgtos)
EndIf

For nX := 1 to nItensLin
	aAdd( aObjButtons, { 015, 050, .T., .T. } )
Next nX
aInfButtons := { 0, 0, aPosObjPg[1,4]-aPosObjPg[1,2], aPosObjPg[1,3]-aPosObjPg[1,1], 4, 4 }
aPosObjBut 	:= MsObjSize( aInfButtons, aObjButtons, .T., .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara a array aFormPgtos para os Blocos de Codigo          ³
//³ para o Action dos Botoes                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aFormPgtos)
	aAdd( aFormPgtos[nX], "oBtn"+StrZero(nX,2) )
Next nX 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Botoes                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := 1
nLinha := 1
While nX <= Len( aFormPgtos )
	nY := 1
	While nY <= nItensLin .AND. nX <= Len( aFormPgtos )
		@ 19*(nLinha-1)+4, aPosObjBut[nY,2] BUTTON aFormPgtos[nX][3] PROMPT FTVDTitBotoes(aFormPgtos,@aTecAtalho,nX) PIXEL ;
		SIZE 50,15 MESSAGE Capital(AllTrim(aFormPgtos[nX][2])) OF oPanVAPg 
		If nOpc <> 2
			If nOpc <> 3 .AND. !Empty( Trim(SL1->L1_FILRES + SL1->L1_ORCRES) )
				bBloco := &("{ || Aviso( '" + STR0001 + "', '" + STR0002 + "',{'" + STR0003 + "'} ) }" ) //'Atenção'###'Não é permitida a alteração das formas de pagamento de um orçamento gerado com reserva.'###'Ok'
			Else
				If aFormPgtos[nX][1] == "CN"
					bBloco := &("{ || FTVDCondNeg(oPanCondNeg) }" )
				ElseIf Empty(aFormPgtos[nX][1])
					If lLj7010
						bBloco := &("{ || U_LJ7010() }")
					Else
						bBloco := &("{ || FTVDZeraPgtos(@lTefPendCS, @aTefBKPCS) }")
					EndIf
				ElseIf aFormPgtos[nX][1] == "BOTAO_CUSTOMIZADO" //Executa a funcao do botao customizado
					bBloco := &("{ || "+aFormPgtos[nX][5]+"}" )
				Else
					bBloco := &("{ || M->LQ_CONDPG:=Space(nTamE4_COD), FTVDCondPg( 1, '" + aFormPgtos[nX][1] + "',Nil ,Nil ,Nil ,Nil ,Nil ,Nil ,Nil , lTefPendCS, Nil, Nil, @nVlrAcrsFi ) }")
				EndIf
			EndIf
		EndIf
		aFormPgtos[nX][3]:bAction := bBloco
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para desabilitar os botoes de Formas de Pagto desejados               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lHideBtn := .F.
		If ExistBlock("FTVD7023")
			lHideBtn := ExecBlock("FTVD7023", .F., .F.,{AllTrim(Upper(aFormPgtos[nX][2]))})
		EndIf
		If lHideBtn
			aFormPgtos[nX][3]:Hide()
		EndIf		
		
		nX ++
		nY ++
	End
	nLinha ++
End
aLayPgtos  := AClone(aFormPgtos)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                                                              ³
//³            Monta o panel "Condicao Negociada"                ³
//³                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o calculo para montar os objetos na tela                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
nObjetos := (If (SL1->(FieldPos("L1_DIAFIXO")) > 0, 8, 7))
For nX := 1 to nObjetos
	aAdd( aObjCondNeg, { 015, 050, .T., .T. } )
Next nX
aInfCondNeg := { 0, 0, aPosObjPg[1,4]-aPosObjPg[1,2], aPosObjPg[1,3]-aPosObjPg[1,1], 4, 4 }
aPosCondNeg 	:= MsObjSize( aInfCondNeg, aObjCondNeg, .T. )

@ aPosCondNeg[1][1], 010 SAY STR0036 PIXEL OF oPanCondNeg //"Tipo Juros"
@ aPosCondNeg[1][1], 070 MSCOMBOBOX aDadosCNeg[2][1] VAR aDadosCNeg[1][1] ITEMS aTipoJuros SIZE 60,07 PIXEL OF oPanCondNeg
aDadosCNeg[2][1]:cSx1Hlp := "LQ_TIPOJUR"
aDadosCNeg[2][1]:bChange := { || M->LQ_TIPOJUR := Val(Subst(aDadosCNeg[1][1],1,1)) }

@ aPosCondNeg[2][1], 010 SAY STR0037 PIXEL OF oPanCondNeg //"Primeira Parcela"
@ aPosCondNeg[2][1], 070 MSGET aDadosCNeg[2][2] VAR aDadosCNeg[1][2] VALID aDadosCNeg[1][2]>=dDataBase SIZE 45,07 PIXEL OF oPanCondNeg
aDadosCNeg[2][2]:cSx1Hlp := "LJ701DTPAR"

@ aPosCondNeg[3][1], 010 SAY STR0038 PIXEL OF oPanCondNeg //"Entrada"
@ aPosCondNeg[3][1], 070 MSGET aDadosCNeg[2][3] VAR aDadosCNeg[1][3] VALID aDadosCNeg[1][3]>=0 SIZE 60,07 PICTURE PesqPict("SL1","L1_VLRTOT") PIXEL OF oPanCondNeg
aDadosCNeg[2][3]:cSx1Hlp := "LQ_ENTRADA"
               
@ aPosCondNeg[4][1], 010 SAY STR0039 PIXEL OF oPanCondNeg //"Taxa de Juros"
@ aPosCondNeg[4][1], 070 MSGET aDadosCNeg[2][4] VAR aDadosCNeg[1][4] SIZE 20,07 PICTURE "@E 999.99" PIXEL OF oPanCondNeg
aDadosCNeg[2][4]:cSx1Hlp := "LQ_JUROS"

@ aPosCondNeg[5][1], 010 SAY STR0040 PIXEL OF oPanCondNeg //"Parcelas"
@ aPosCondNeg[5][1], 070 MSGET aDadosCNeg[2][5] VAR aDadosCNeg[1][5] VALID aDadosCNeg[1][5]>0 SIZE 13,07 PICTURE "99" PIXEL OF oPanCondNeg
aDadosCNeg[2][5]:cSx1Hlp := "LQ_PARCELA"

@ aPosCondNeg[6][1], 010 SAY oIntDVenc VAR If(aDadosCNeg[1][8],STR0103,STR0041) PIXEL OF oPanCondNeg //"Intervalo"
@ aPosCondNeg[6][1], 070 MSGET aDadosCNeg[2][6] VAR aDadosCNeg[1][6] SIZE 13,07 PICTURE "99" PIXEL OF oPanCondNeg
aDadosCNeg[2][6]:cSx1Hlp := "LQ_INTERV"

@ aPosCondNeg[7][1], 010 CHECKBOX aDadosCNeg[2][7] VAR aDadosCNeg[1][7] PROMPT STR0042 SIZE 100,07  WHEN (Subst(aDadosCNeg[1,1],1,1)$"12") PIXEL OF oPanCondNeg //"Calcula juros na 1a parcela ?"

If SL1->(FieldPos("L1_DIAFIXO")) > 0
	@ aPosCondNeg[8][1], 010 CHECKBOX aDadosCNeg[2][8] VAR aDadosCNeg[1][8] PROMPT STR0102 SIZE 100,07  WHEN (Subst(aDadosCNeg[1,1],1,1)$"12") PIXEL OF oPanCondNeg; //"Dia Fixo"
	ON CHANGE (If (aDadosCNeg[1][8],aDadosCNeg[1][6]:=Day(dDataBase),aDadosCNeg[1][6] := 30), aDadosCNeg[2][6]:Refresh(), oIntDVenc:Refresh())	
EndIf

DEFINE SBUTTON FROM aPosCondNeg[nObjetos][1],aPosObjPg[1,4]-aPosObjPg[2,1]-068 TYPE 1 ENABLE OF oPanCondNeg ;
ACTION ( oPanCondNeg:Hide(), oPanCondNeg:lReadOnly:=.T.	,;
M->LQ_CONDPG:=cDescCondPg:=cCondSE4:=Space(nTamLQ_CON)	,;
FTVDCondPg( 1			 , "CN"		 , aDadosCNeg[1]  	, Nil 							  ,;
		 aDadosCNeg[1][8], Nil		 , Nil			  	, Nil							  ,;
		 nOpc			 , lTefPendCS, Nil			  	, If(nOpc <> 4, aDadosCNeg[1][4] <> M->LQ_JUROS, .T.) ,;
		 @nVlrAcrsFi	 )) 

DEFINE SBUTTON FROM aPosCondNeg[nObjetos][1],aPosObjPg[1,4]-aPosObjPg[2,1]-032 TYPE 2 ENABLE OF oPanCondNeg ACTION (oPanCondNeg:Hide(),oPanCondNeg:lReadOnly:=.T.)

RestArea( aArea )
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCondPg ºAutor  ³ Vendas Clientes    º Data ³  12/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o browse  com as parcelas para o pagamento            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³void FTVDCondPg( ExpN1, ExpC2, ExpA3, ExpL4 )                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Tipo da condicao                                    º±±
±±º          ³        1 - Chamada por um botao da tela de negociacao      º±±
±±º          ³        2 - Chamada por uma condicao de pagamento (SE4)     º±±
±±º          ³                                                            º±±
±±º          ³ExpC2 - Forma de pagto. Ex. "R$" / "CH" (Se ExpN1 == 1)     º±±
±±º          ³        ou                                                  º±±
±±º          ³        Codigo da condicao de pagamento (Se ExpN1 == 2)     º±±
±±º          ³                                                            º±±
±±º          ³ExpA3 - Dados para o calculo da condicao de pagamento se    º±±
±±º          ³        ExpC2 == "CN" (Condicao Negociada)                  º±±
±±º          ³        [1] - Tipo Juros (1)-Simples                        º±±
±±º          ³                         (2)-Composto                       º±±
±±º          ³                         (3)-Price                          º±±
±±º          ³        [2] - Data de Entrada                               º±±
±±º          ³        [3] - Valor da Entrada                              º±±
±±º          ³        [4] - Taxa de Juros                                 º±±
±±º          ³        [5] - Quantidade de parcelas                        º±±
±±º          ³        [6] - Intervalo                                     º±±
±±º          ³        [7] - Calcula juntos na 1a parcela (.T. ou .F.)     º±±
±±º          ³        [8] - Re-Calcula parcelas (.T. ou .F.)              º±±
±±º          ³                                                            º±±
±±º          ³ExpL4 - .T. - Atualiza ListBox                              º±±
±±º          ³        .F. - Apenas faz o calculo (para atualizacao das    º±±
±±º          ³              variaveis).                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCondPg( nTipo, 		cCondicao,	aCondNeg,	lAtuList,;
					lDiaFixo,	cFormTroca,	cFormaId,	nFormValor,;
					nOpc, 		lTefPendCS, lAtuParc,	lAltCond, ;
					nVlrAcrsFi, cAlterCond )
					
Local nVlrPago			:= 0    													// Valor pago
Local nPosForma			:= 0  														// Posicao da forma de pagamento
Local aRetPgto			:= {}                                  						// Array de Pagtos
Local aParcelas 		:= {}														// Array de parcelas
Local aE4 				:= {}														// Array do E4
Local aParcDiaFixo		:= {}														// Array parcelas dia fixo
Local nSobraNCC			:= 0														// Tira o frete e a NCC para nao entrar no calculo de juros
Local nX          		:= 0														// Contador			
Local nVlrParc          := 0  														// Valor da parcela        
Local cFTVD7015           := ""  														// Ponto de Entrada FTVD7015
Local nValICMSSol       := 0														// Valor Icms solidario
Local nValor            := 0														// Total - descontos
Local dDataHj          																// Data atual
Local nPos				:= 0														// Data de hoje
Local cSimbMoeda		:= SuperGetMV("MV_SIMB"+Ltrim(Str(nMoedaCor)))				// Simbolo da moeda
Local nVlrAux 		    := 0 														// Valor auxiliar
Local cCondPad			:= SuperGetMV( "MV_CONDPAD" ) 								// Condicao de pagamento padrao
Local nTroco			:= 0														// Variavel que recebe o troco caso o parametro MV_LJTRLOC = .T.
Local lConcNota			:= FTVDConcNota() .AND. LJNFFimVd()			  				// Verifica se eh emissao de NF
Local lContinua			:= .T.														// Define se Continua a Execucao
Local nValAbISS         := 0														// Valor do ISS
Local nVlrSub           := 0														// Valor do Sub Total da Venda
Local nVlrParcela       := 0														// Valor da Parcela
Local nValFrete 		:= 0       													// Valor do frete
Local nVlrSoma          := 0														// Auxiliar para Criacao da Parcela
Local nDifNCCTot		:= 0 														// Diferença entra NCC e Total Venda
Local lFreteAlt 		:= .F.														//Indica que ocorreu alteracao no valor do frete, despesa ou seguro.
Local cFormVale			:= IIf(SuperGetMV("MV_LJVALEP",,.F.),"VA|VP","VA")			// Utiliza Vale Presente
Local lFTVDPagtos		:= ExistBlock("FTVDPagtos")
Local lPagtos			:= .T.
Local aBckPgtos			:= aClone(aPgtos) 
Local nValorAcrs		:= 0
Local nExcedent			:= 0
Local nIcmSolDif		:= 0														// Diferenca do valor do ICMS Solidario com e sem frete aplicado
Local lpTPAbISS		:= (SuperGetMV("MV_TPABISS", NIL, "1") == "2")			// GetMv do MV_TPABISS

DEFAULT aCondNeg 		:= {}                                                     	// Default do array aCondNeg igual a vazio 
DEFAULT lAtuList        := .T.        												// Default da variavel lAtulist é T
DEFAULT lDiaFixo		:= .F.														// Default da variavel lDiaFixo e F
DEFAULT cFormTroca		:= ""														// Default da variavel cFormaTroca e vazio
DEFAULT cFormaId		:= If(lVisuSint,Space(TamSX3("L4_FORMAID")[1]),Space(01)) // Identificação do cartao
DEFAULT nFormValor		:= 0														// Default da variavel nFormaValor é 0
DEFAULT nOpc			:= 0														// Default da variavel nOpc é 0
DEFAULT lAtuParc        := .F.                                                     // Verifica se atualiza a parcela
DEFAULT lAltCond		:= .F.              										//Verifica se veio do menu ou ira finalizar a venda direto
DEFAULT nVlrAcrsFi		:= 0
DEFAULT cAlterCond		:= ""

If !lAtuPgto .AND. lAtuParc
	lAtuPgto := lAtuParc
EndIf

If !(MafisFound("NF"))
	Return Nil
EndIf

If ( Len(aCondNeg) >= 7 ) .AND.  ( aCondNeg[4] < 0 )
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		MsgStop(STR0095) //"O campo Taxa Juros deve ter valor positivo."
	Else
		ConOut(STR0095)
	EndIf	
	lContinua := .F.
EndIf     

If ( Len(aCondNeg) >= 7 ) .AND.  (aCondNeg[4] > 0 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Usuario tem acesso para efetuar acrescimo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ChkPsw(46) 
		lContinua := .F.
	EndIf	
EndIf  

If lContinua .AND. nTipo == 1 .AND. ExistBlock("FTVD7015")
	cFTVD7015 := ExecBlock("FTVD7015", .F., .F., {lRecebe,cCondicao})
	If !(Empty(cFTVD7015) .OR. cCondicao $ cFTVD7015)
		lContinua := .F.
	EndIf
EndIf

If lContinua
	If lConcNota
		If nTipo == 1
			If cCondicao $ _FORMATEF .AND. cTipTEF $ TEF_SEMCLIENT_DEDICADO+";"+TEF_COMCLIENT_DEDICADO+";"+TEF_DISCADO+";"+TEF_CLISITEF
				lContinua := .F.
			EndIf
	    ElseIf nTipo == 2
	    	If AllTrim(Posicione("SE4",1,xFilial("SE4") + cCondicao, "E4_FORMA")) $ _FORMATEF
				lContinua := .F.
				FTVDZeraPgtos()
			EndIf
	    EndIf
		If !lContinua
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				Aviso(STR0001, STR0158, {STR0003})    //"Atencao"##"Vendas TEF devem ser encerradas na Impressora Fiscal"##"Ok"
			Else
				ConOut(STR0158)
			EndIf			
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario pode utilizar condicoes negociadas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua
	If lAtuCond 	
		lAtuCond := .F.
		If nOpc == 3 .AND. Empty(cAlterCond)
			cAlterCond := cCondPad
		EndIf
	Else
		If lAtuList 
			If cCondicao <> "CN"
				If  !FTVDProfile( 9 )
					If Type("lAutoExec") <> "L" .OR. !lAutoExec     
						MsgStop(STR0043) //"Caixa não autorizado"
					Else
						ConOut(STR0043) //"Caixa não autorizado"
					EndIf					
					M->LQ_CONDPG	:= cCondPad
					lContinua		:= .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
			
If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Na troca da condicao de pagto                        ³
	//³ Zera as variaveis que indicam fator de financiamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->LQ_FATOR > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Na finaliz. da venda, verifica primeiro se a cond. foi alterada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc == 4
			If (M->LQ_CONDPG <> SL1->L1_CONDPG)
				M->LQ_FATOR := 0
				M->LQ_ADMFIN:= ""                 
			EndIf
		Else 
			M->LQ_FATOR := 0
			M->LQ_ADMFIN:= ""       	
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica quanto ja foi pago                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"
		If !IsBlind()     
			aEval( aPgtos, {|x| nVlrPago+=x[2] } )
		EndIf	   
	Else 
	   aEval( aPgtos, {|x| nVlrPago+=Round(xMoeda(x[2],x[_MOEDA],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)})
	EndIf      
	nVlrPago := nVlrPago + nNCCUsada  // Considera a NCC selecionada
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta as parcelas de acordo com o Botao selecionado          ³
	//³ ou com a condicao de pagamento (SE4) escolhida               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipo == 1 .AND. cCondicao <> "CN"
	
	    If lLayAway
	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³ Para Lay-Away jah preenche as parcelas com a forma de paga-  ³
	       //³ mento NF - Loc. POR|EUA                                      ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	       aParcelas := { dDataBase, FTVDT_Total( 2 ) - nVlrPago, cCondicao, "", nMoedaCor, dDataBase }
	
	    ElseIf cPaisLoc == "BRA"
	
			nValor := nValor := FTVDT_Total( 2 )- nVlrPago - If( FTVDAbISS(Nil,cCondicao), MaFisRet(,'NF_VALISS'), 0 )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Nao aceitar parcela negativa³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nValor < 0
				nValor := 0
			EndIf
		
			aParcelas := FTVDAltPgt( Nil, {dDataBase,nValor,cCondicao,.F.}, lAtuCond, lTefPendCS )
	
		Else 
	
		   aParcelas := FTVDAltPgt(	Nil													,; 
		   							{	dDataBase										,;
		   								FTVDT_Total( 2 )-nVlrPago						,;
		   								cCondicao										,;
		   								.F.												,;
		   																				,;	
		   								SuperGetMV("MV_MOEDA"+LTrim(Str(nMoedaCor)))	,;
		   								dDataBase	}									,;
		   							lAtuCond 											,;
		   							lTefPendCS)	
	
		EndIf   
	
		If Len(aParcelas) > 0 
			If cPaisLoc=="BRA"
				nVlrParc  := aParcelas[2]
			Else		
				nVlrParc  := Round(xMoeda(aParcelas[2],aParcelas[5],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)	
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|	A mensagem abaixo so sera apresentada caso o sistema nao	|
			//|	esteja utilizando o troco para qualquer numerario           |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cPaisLoc == "BRA" .OR. !SuperGetMV("MV_LJTRLOC")) .AND. ((nVlrPago + nVlrParc) > FTVDT_Total( 2 )) .AND. !(aParcelas[3] $ cFormVale .OR. IsMoney(aParcelas[3])) .AND. ( SL1->( FieldPos( "L1_TROCO1" ) ) <= 0 .OR. !GetNewPar( "MV_LJTROCO", .F. ) )
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					MsgStop(STR0044) //"Foi ultrapassado o valor total da venda. Só será permitida a inclusão de numerário em Dinheiro"
				Else
					ConOut(STR0044) //"Foi ultrapassado o valor total da venda. Só será permitida a inclusão de numerário em Dinheiro"
				EndIf				
			Else
				If (Len(aPgtos) == 1 .AND. nVlrPago == 0) .OR. (Len(aPgtos) == 1 .AND. nVlrPago == (nNCCUsada + FTVDPCCRet() + If( FTVDAbISS(Nil,cCondicao), MaFisRet(,'NF_VALISS'), 0 ) ))
					aPgtos := {}
				EndIf
				If AllTrim(aParcelas[3]) $ _FORMATEF .AND. !Empty(aParcelas[4])
					aAdd( aPgtos, { aParcelas[1], aParcelas[2], aParcelas[3],{},NIL,;
					      If(cPaisLoc <> "BRA" ,aParcelas[5], NIL), If(cPaisLoc<>"BRA",aParcelas[6],NIL), ;
					      AllTrim(aParcelas[4]), If(cPaisLoc <> "BRA", AllTrim(aParcelas[7]),NIL )      } )					         
				ElseIf cPaisLoc == "ARG" .AND. AllTrim(aParcelas[3]) $ "CH" .AND. !Empty(aParcelas[7])
					aAdd( aPgtos, { aParcelas[1], aParcelas[2], aParcelas[3],{},NIL,;
					      If(cPaisLoc<> "BRA" ,aParcelas[5], NIL), If(cPaisLoc<>"BRA",aParcelas[6],NIL), ;
					      AllTrim(aParcelas[4]), If(cPaisLoc <> "BRA", AllTrim(aParcelas[7]),NIL )     } )
				Else
					nPosForma := aScan( aPgtos, {|x| Dtos(x[1])+AllTrim(x[3])+AllTrim(x[4]) == Dtos(aParcelas[1])+AllTrim(aParcelas[3])+AllTrim(aParcelas[4]) } )
					If nPosForma > 0 
						aPgtos[nPosForma][2] += aParcelas[2]
					Else
						aAdd( aPgtos, { aParcelas[1], aParcelas[2], aParcelas[3],{},NIL,;
						      If(cPaisLoc<>"BRA",aParcelas[5],NIL),If(cPaisLoc<>"BRA",aParcelas[6],NIL), ;
						      AllTrim(aParcelas[4]),If(cPaisLoc<>"BRA",AllTrim(aParcelas[7]),NIL)      } )
					EndIf
				EndIf
			EndIf
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Através dos novos dados inseridos na tela de forma de pagamento         ³
	//³será efetuado um tratamento específico para cartões de crédito ou débito³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf nTipo == 3 .AND. AllTrim(cCondicao) == "CN"
	
		M->LQ_JUROS 	:= 0
		M->LQ_TIPOJUR 	:= 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao para calculo das parcelas, e tira o frete e a NCC Usada   ³
		//³ para nao entrar no calculo de juros                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nSobraNCC := If(nNCCUsada-(FTVDT_Subtotal(2)-(FTVDPCCRet() + If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 )))>0, (FTVDT_Subtotal(2)-(FTVDPCCRet() + If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ))), nNCCUsada)
		aRetPgto  := FTVD7CalcPgt( ( nFormValor	- (FTVDPCCRet() +	If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ))),;  //01 Valor a ser parcelado
									cCondicao	,;  	//02 Condicao - "CN" ou o Codigo da condicao de pagamento
									aCondNeg	,;		//03 Array contendo os dados da condicao negociada 
									/*FTVDCalcFrete()*/,;	//04 Valor que devera ser somado ao total da venda
									Nil			,;		//05 Percentual de acrescimo na venda (Localizacoes)
									Nil			,;		//06 Percentual de desconto financeiro (Localizacoes) 
									Nil			,;		//07 Moeda da venda (Localizacoes) 
									nValICMSSol	,;		//08 ICMS Solidario
									Nil			,;		//09 Dia Fixo
									Nil			,;		//10 Moeda Corrente
									Nil			,;		//11 Casas Decimais									
									@nVlrAcrsFi	)		//12 Valor do Acrescimo sobre o valor Financiado
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o acerto do total na tela de Venda e nas parcelas                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aRetPgto) > 0
			nVlrAux := 0
			For nX := 1 to Len(aPgtos)
				nVlrAux += aPgtos[nX][2]
			Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se não existirem informações na aPgtos zerar para adicionar as parcelas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nVlrAux == 0
				aPgtos := {}
			EndIf 
				
			For nX := 1 To Len(aRetPgto)
				aAdd( aPgtos, { aRetPgto[nX][1], aRetPgto[nX][2], cFormTroca ,{},NIL,NIL,NIL,cFormaId } )
				nVlrAux += aRetPgto[nX][2]
			Next nX
				
			FTVDT_Total(2)
		EndIf    
	
	Else
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atribui os valores ref. ao calculo de juros                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim(cCondicao) == "CN"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Identifica que foi a escolha de uma NCC³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aCondNeg)
				M->LQ_JUROS 	:= aCondNeg[4]
				M->LQ_TIPOJUR 	:= If(ValType(aCondNeg[1])=="C",Val(Substr(aCondNeg[1],1,1)),aCondNeg[1])
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atribui os juros somente quando nao usou fator financ.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (M->LQ_FATOR == 0) .AND. !Empty(cCondicao)
				M->LQ_JUROS 	:= Posicione("SE4",1,xFilial("SE4")+cCondicao,"E4_ACRSFIN")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Quando for calculado via SE4 (formas de pagamento) sera sempre Juros Simples³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				M->LQ_TIPOJUR 	:= If(M->LQ_JUROS>0,1,0) 
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao para calculo das parcelas, e tira o frete e a NCC Usada   ³
		//³ para nao entrar no calculo de juros                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If LJ220AbISS()
		   nValAbISS := MaFisRet(,'NF_VALISS')
		EndIf          

		nVlrSub  := FTVDT_Subtotal(2) 

		If nNCCUsada - nVlrSub > 0
		   nSobraNCC := nVlrSub 
		Else   
		   nSobraNCC := nNCCUsada
		EndIf   

		If cPaisLoc == "BRA"
		
			If MaFisFound("NF")
				nValICMSSol := FTVDVlrIcmsSol()
			Else
				nValICMSSol := 0
			EndIf
			
			//Verifica se houve alguma alteracao nos valores de frete, despesa ou seguro
			lFreteAlt := FTVDGetFret()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Na finalizacao do orcamento considerar o que foi gravado no L4. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc >= 0 .OR. lAtuPgto  
			    nVlrParcela := nVlrSub - FTVDT_DscV( 2 ) - nSobraNCC
			    nValFrete   := FTVDCalcFrete(Nil,IIf(nOpc==3,.T.,.F.),@nIcmSolDif)
			    nVlrSoma    := nValFrete + IIf(nOpc<>2,nIcmSolDif,0)
			    If nNCCUsada >= (nVlrSub + nValFrete) 
			       nVlrSoma  := 0     
			    ElseIf (nNCCUsada - nVlrSub)  >  0 .AND. nVlrSoma <> 0 
				    nExcedent := nNCCUsada - nVlrSub
				    If nExcedent <= nVlrSoma
				    	nVlrSoma -= nExcedent
				    Else  
				    	nExcedent -= nVlrSoma
				    	nVlrSoma  := nExcedent
				    EndIf  	 
			    EndIf

				If nOpc == 4 .AND. (nVlrParcela <> nVlrPago .AND. SL1->L1_JUROS == 0)
				    lAltCond := .T.
			    EndIf
			    
			    If nOpc == 4 .AND. lAltCond					 // Caso na finalizacao do orcamento seja aplicado o valor de uma NCC
			    	If Empty(cCondicao) .AND. nNCCUsada > 0  // que nao foi previamente selecionada na gravacao do orcamento, 
			    		cCondicao := cCondPad 			     // sera considerada a condicao de pagamento padrao para o recalculo.
					EndIf								    
			    EndIf  
   			   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³So vai recalcular a Cond de Pagto se ela for alterada ou se o usuario ³
				//³selecionar uma NCC,isso para preservar a Cond selecionad no Orcamento ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    If lAltCond .OR. nOpc <> 4 .OR. ( nNCCUsada > 0 ) .OR. lDesSelNCC .OR. lFreteAlt
			  		aRetPgto    := FTVD7CalcPgt( nVlrParcela 	, cCondicao , aCondNeg , nVlrSoma 	,;
				                          		NIL    		,   NIL     ,   NIL    , nValICMSSol,;
				                          		NIL    		,   NIL     ,   NIL    , @nVlrAcrsFi	)


	   			   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Abate valor de ISS ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If LJ220AbISS() .AND. (nValAbISS > 0) .AND. ( nValAbISS > SuperGetMV( "MV_VRETISS") )
						
						nVlrParcela -= nValAbISS

						//Abate o valor na primeira parcela						
						If !lpTPAbISS .AND. Len(aRetPgto) >= 1 .AND. ( nValAbISS < aRetPgto[1][2] )
							aRetPgto[1][2]-= nValAbISS
						Else
							//Realiza novamente o calculo das parcelas						
					  		aRetPgto    := FTVD7CalcPgt( nVlrParcela 	, cCondicao , aCondNeg , nVlrSoma 	,;
						                          		NIL    		,   NIL     ,   NIL    , nValICMSSol,;
						                          		NIL    		,   NIL     ,   NIL    , @nVlrAcrsFi	)							
						EndIf 
					
					EndIf


				   	lDesSelNCC 	:= .F.
					//Atribuindo valor falso a variavel static lFreteAlt do fonte FATA701A.PRW
					FTVDSetFret(.F.)
				EndIf    	                   		
			    lAtuPgto := .F.					
			EndIf
		Else
			If nOpc <> 4 .OR. lAtuPgto
			    nVlrParcela := FTVDT_Subtotal(2) - nSobraNCC
				aRetPgto := FTVD7CalcPgt( nVlrParcela , cCondicao	, aCondNeg 	, FTVDCalcFrete() ,;
				                      	NIL     	, NIL    	, nMoedaCor	, NIL        	,;
				                      	NIL    		, nMoedaCor	, NIL    	, @nVlrAcrsFi	) 
				lAtuPgto := .F.
			EndIf
		EndIf
		
		If !lAutoExec 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Valida Condicao de Pagto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !FTVDVldCond(M->LQ_CONDPG, @cDescCondPg, @oDescCondPg, @oPgtos, Nil, nOpc, @nVlrAcrsFi)
				M->LQ_CONDPG	:= "   "
				lContinua 		:= .F.                   
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o acerto do total na tela de Venda e nas parcelas                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lContinua
			If Len(aRetPgto) > 0
				nVlrAux := 0 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Zera o array aPgtos para gravar o novo calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aPgtos := {} 
				For nX := 1 to Len(aRetPgto)		   
					aRetPgto[nX][2] := Round( aRetPgto[nX][2], nDecimais ) 		   
					aAdd( aPgtos, {	aRetPgto[nX][1],;
									aRetPgto[nX][2],;
									aRetPgto[nx][3],;
									{},;
									NIL,;
									If(cPaisLoc<>"BRA",aRetPgto[nX][_MOEDA],NIL),If(cPaisLoc<>"BRA",aRetPgto[nX][_EMISSAO],NIL),;
									If(AllTrim(aRetPgto[nx][3])$_FORMATEF,"1",Space(01)),;
									aRetPgto[nx][8]} )
					nVlrAux += aRetPgto[nX][2]
				Next nX
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz o recalculo do vencimento das parcelas no caso de uso de Dia Fixo    ³
				//³ para vencimento das parcelas.                                            ³		
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lDiaFixo    
					dDataHj := dDataBase
					dDataBase := aCondNeg[2]
					aE4 := {,Str(aCondNeg[5])+',0,'+Str(aCondNeg[6]), "3"," "," "," "}
					aParcDiaFixo := AvalCond( FTVDT_Subtotal( 2 ) , , , , NIL,,aE4,"0",aE4,,{0,aCondNeg[6]} ) 
					For nX := 1 to Len(aPgtos)
						aPgtos[nX][1] := aParcDiaFixo[nX][1]
						If Month(aPgtos[nX][1]) == 2 .AND. aCondNeg[6] == 31 .AND. !FTVDnoBissexto( Year(aPgtos[nX][1]) )
							aPgtos[nX][1] := Ctod('01/03/'+ Str(Year(aPgtos[nX][1])))
						EndIf				
					Next nX
					dDataBase := dDataHj
				EndIf

				nDifNCCTot := nSobraNCC
				If nNCCUsada >= (nVlrSub + nValFrete) 
					nDifNCCTot := nVlrSub + nValFrete
				EndIf
				
				FTVDT_Total( 2, ( nVlrAux + nDifNCCTot + iIf( LJ220AbISS(), MaFisRet(,'NF_VALISS') , 0 ) ))
			Else
				nVlrAux := 0
				For nX := 1 to Len(aPgtos)
					nVlrAux += Round(xMoeda(aPgtos[nX, 2], aPgtos[nX, _MOEDA], nMoedaCor, dDatabase, ;
											 nDecimais + 1, NIL               , nTxMoeda), nDecimais)
				Next nX
				If cPaisLoc == "BRA"
					If nVlrPago > 0 .And. nNCCusada == 0
						nTroco := FTVDT_Troco(2)
					EndIf
				Else
					If SuperGetMV("MV_LJTRLOC",,.F.) .AND. nVlrPago > 0 .AND. nNCCusada == 0
						nTroco := FTVDT_Troco(2)
					EndIf
				EndIf

				nDifNCCTot := nSobraNCC
				If nNCCUsada >= (nVlrSub + nValFrete) 
					nDifNCCTot := nVlrSub + nValFrete
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando for realizada uma finalização de venda após a gravação de um         ³
				//³orçamento, e ao montar o Total da venda de acordo com as parcelas,          ³
				//³antes, verifica se o TOTAL DE PARCELAS é igual ao TOTAL DA VENDA            ³
				//³já definido na primeira tela da Venda Assistida.                            ³
				//³                                                                            ³
				//³Necessária essa alteração pois antes acontecia a seguinte situação:         ³
				//³- Finalizar a venda de um orçamento em aberto                               ³
				//³- Em pagamentos, zerar e escolher Dinheiro                                  ³
				//³- Digitar um valor INFERIOR ao total já estabelecido anteriormente          ³
				//³- Finalizar a venda                                                         ³
				//³- Verificar que a venda era executada. O correto era validar se o total     ³
				//³de parcelas está igual ou superior ao total da venda, para aí sim finalizar ³
				//³a venda.                                                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If FTVDT_TotPar(2) == FTVDT_Total(2)
					FTVDT_Total( 2, ( nVlrAux + nDifNCCTot + IIf( LJ220AbISS(), MaFisRet(,'NF_VALISS') , 0 ) - nTroco ))
				EndIf
			
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Alimenta o array de acrescimo. Avalia se o desconto foi concedido antes³
			//³ou depois do acrescimo.                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If M->LQ_JUROS > 0
				aAcrescimo[1] := Abs( nNCCUsada + nVlrAux - FTVDT_Subtotal(2) -FTVDCalcFrete()) + If(aDesconto[1]==1,aDesconto[3],0) 	// Valor do acrescimo
				aAcrescimo[2] := M->LQ_JUROS															// Percentual do acrescimo
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valor do acrescimo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAcrescimo[1] := 0							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Percentual do acrescimo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAcrescimo[2] := 0								
			EndIf
		Endif	
	EndIf
	If lFTVDPagtos .And. !IsIncallStack("FTVDDEFPAG") 
		lPagtos:= ExecBlock("FTVDPagtos",.F.,.F.,{aPgtos})
		If ValType(lPagtos) == "L"
			If !lPagtos
				aPgtos:= aClone(aBckPgtos)
		   	EndIf
		EndIf		 
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Forma $ sempre sera a primeira!!!  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPos:=AScan(aPgtos, {|x| AllTrim(x[3]) == AllTrim(cSimbMoeda)})) > 1
		AAdd(aPgtos, {})
		AIns(aPgtos, 1)
		nPos++
		aPgtos[1] := aPgtos[nPos]
		ADel(aPgtos, nPos)
		ASize(aPgtos, Len(aPgtos)-1)
	EndIf   
	
	If lAtuList
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			oPgtos:SetArray( aPgtos )
			oPgtos:Refresh()         
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta o Valor das Parcelas e o Valor do Troco³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDAjustaTroco(Nil)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta os valores de PIS/COFINS caso Haja                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDPisCof()	
	EndIf
	
	If lVisuSint
		aPgtosSint := FTVDMoPgt(aPgtos)
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			oPgtosSint:SetArray( aPgtosSint )
			oPgtosSint:Refresh()
		EndIf		
	EndIf
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAltPgt ºAutor  ³ Vendas Clientes    º Data ³  13/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a tela para alteracao dos dados das parcelas de pgto  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpU1 := FTVDAltPgt( ExpN1, ExpA1 )                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Numero da linha do objeto oPgtos que esta sendo     º±±
±±º          ³        alterada.                                           º±±
±±º          ³ExpA1 - Array contendo os dados DEFAULT. Utilizado quando   º±±
±±º          ³        ExpN1 for Nil ou 0 (zero)                           º±±
±±º          ³ExpL1	- Define se mostra a tela de permissao para alterar   º±±
±±º          ³        parcelas                                            º±±
±±º          ³ExpL2	- Define se existe Tef Pendente						  º±±                                            
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpU1 - Se ExpN1 for 0 (zero) ou Nil:                       º±±
±±º          ³        A funcao retorna um array contendo:                 º±±
±±º          ³           [1] - Data                                       º±±
±±º          ³           [2] - Valor                                      º±±
±±º          ³           [3] - Forma de pagamento                         º±±
±±º          ³           [4] - Moeda(Localizacoes)                        º±±
±±º          ³           [5] - Data de Emissao(Localizacoes)              º±±
±±º          ³                                                            º±±
±±º          ³        Se for cancelada a janela e ExpN1 = 0 a funcao      º±±
±±º          ³        retornara um array vazio {}                         º±±
±±º          ³                                                            º±±
±±º          ³        Se ExpN1 for > 0 (zero)                             º±±
±±º          ³        A funcao nao retornara nada e irah alterar o objeto º±±
±±º          ³        oPgtos.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAltPgt( nLinha, aDados, lSenha , lTefPendCS )
Local dData			:= Ctod(Space(8))
Local nValor		:= 0
Local nVlrPago 		:= 0
Local nX 			:= 0
Local nPos 			:= 0
Local nMoedaParc    := 1
Local nPosMoeda1    := 0
Local nPosParc      := 0
Local cForma 		:= Space(10)
Local cFormaRed		:= ""
Local cMvSimb1		:= SuperGetMV("MV_SIMB1")
Local cMoeda        := ""
Local cSimb         := ""
Local cFormaPgto    := ""      
Local lConfirma 	:= .F.
Local lCheckPag		:= .F.
Local lValidaTudo	:= .F.
Local lFTVD7009		:= ExistBlock("FTVD7009")
Local lDinheiro     := .F.
Local aFormas 		:= {}
Local aFormas2 		:= {}
Local aFTVD7009		:= {}
Local aValores      := {}
Local aBckPgtos     := AClone(aPgtos)
Local uRetorno
Local dEmissao      := Ctod(Space(8))
Local oDlgPgto
Local oData 
Local oValor 
Local oForma
Local oCheckPag
Local oEmissao
Local oMoeda 
Local oParc
Local oCart
Local oCheque
Local nPosObj		:= IIF(Type("lAutoExec") == "L" .AND. lAutoExec,1,IIf(lVisuSint .AND. Type("oPgtosAna")=="O", oPgtosAna:nAt , oPgtos:nAt ))   
Local cFormaId		:= If(lVisuSint,Space(TamSX3("L4_FORMAID")[1]),Space(01))			//Identificação do cartao
Local cChequeId		:= IIf(SL4->(FieldPos("L4_CHEQID"))>0,Space(TamSx3("L4_CHEQID")[1]),Space(1))			//Identificação do cheque
Local cFormaIdAnt	:= cFormaId
Local nParc			:= 1
Local cCodForma		:= Space(02)
Local nDiferenca    := 0
Local nRestDif      := 0
Local nFixo         := 0
Local nConta		:= 0												//Utilizada no for, para calculo dos valores restantes
Local nVlrTotal     := 0                        						//Valor total da venda
Local nDifArred     := 0                        						//Diferenca de arredondamento entre o total e as parcelas
Local nToler        := 0                        						//Tolerancia permitida na conversao de valores 
Local cSimbMoeda	:= SuperGetMV("MV_SIMB"+Ltrim(Str(nMoedaCor)))
Local lContinua	    := .T.                     							// Controla se continua a operacao
Local xRet                                      						// Retorno do PE FTVD7009
Local aParcEsp      := {}                      							// Parcelas devolvidas pelo PE FTVD7009
Local lUsouFator	:= If(M->LQ_FATOR > 0, .T., .F.)					// Indica se esta usando fator financeiro
Local lTransCart	:= .T.												// Se esta trabalhando com transacao com cartao
Local cFormVale		:= IIf(SuperGetMV("MV_LJVALEP",,.F.),"VA|VP","VA")	// Utiliza Vale Presente
Local lRecPar		:= SuperGetMV("MV_LJRECPA",,.T.)                   //Recalcula as parcelas ao alterar o valor?
Local nTamL4Vlr		:= TamSX3("L4_VALOR")[1]                           // Tamanho do campo Valor
Local nTamL4VlrD	:= TamSX3("L4_VALOR")[2]                           // Casas Decimais do campo Valor

DEFAULT nLinha 		:= 0
DEFAULT aDados		:= {}
DEFAULT lSenha		:= .T.												//Variavel utilizada para pedir senha de liberacao para alterar parcelas
DEFAULT lTefPendCS  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a parcela for igual a de Financiamento e utilizar      ³
//³ Fator de multiplicacao, sai da tela. 					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsouFator .AND. ( AllTrim(aPgtos[nLinha][3]) == "FI" )
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		MsgInfo(STR0115)  //"Num financiamento com fator nao se permitira a alteracao da forma de pagamento. Para alterar, escolha outra Condicao de Pagamento."
	Else
		ConOut(STR0115)  //"Num financiamento com fator nao se permitira a alteracao da forma de pagamento. Para alterar, escolha outra Condicao de Pagamento."
	EndIf	
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara o array das formas de pagamento                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aFormPgtos)
	If aFormPgtos[nX][1] <> "CN" .AND. !Empty(aFormPgtos[nX][1])
		aAdd( aFormas, Capital(aFormPgtos[nX][2]) )
		aAdd( aFormas2, AllTrim(aFormPgtos[nX][1]) )
	EndIf
Next nX

If nLinha > 0 
	dData 	:= aPgtos[nLinha][1]
	nValor 	:= aPgtos[nLinha][2]
	nPos 	:= aScan(aFormPgtos, {|x| AllTrim(x[1])==AllTrim(aPgtos[nLinha][3])})
	If nPos > 0
		cForma 	  := Capital(aFormPgtos[nPos][2])
		cCodForma := AllTrim(aFormPgtos[nPos][1])
	Else
		cForma 		:= ""
		cCodForma 	:= Space(02)
	EndIf
    If SuperGetMV("MV_TEFMULT") .AND. lVisuSint 
		cFormaID 	:= aPgtos[nLinha][8]
		cFormaIdAnt := cFormaID   
	EndIf
	If cPaisLoc <> "BRA"
		If (cForma $ "CH") .AND. (SL4->(FieldPos("L4_CHEQID")) > 0)
			cChequeId	:= aPgtos[nLinha][9]
		EndIf
		nMoedaParc	:= aPgtos[nLinha][_MOEDA]	
		cMoeda		:= SuperGetMV("MV_MOEDA"+Ltrim(Str(aPgtos[nLinha,_MOEDA])))	   
		dEmissao	:= aPgtos[nLinha][_EMISSAO]	   
	EndIf
Else
	dData 	:= If(!Empty(aDados).AND.aDados[1]<>Nil,aDados[1],dDataBase)
	nValor 	:= If(!Empty(aDados).AND.aDados[2]<>Nil,aDados[2],0)
	If !Empty(aDados) .AND. aDados[3] <>  Nil
		nPos 	:= aScan(aFormPgtos,{|x|AllTrim(Upper(x[1]))==AllTrim(Upper(aDados[3]))})
		If nPos > 0
			cForma 	  := Capital(aFormPgtos[nPos][2])
			cCodForma := AllTrim(aFormPgtos[nPos][1])
		Else
			cForma 		:= ""
			cCodForma 	:= Space(02)
		EndIf
	Else
		cForma 		:= ""
		cCodForma 	:= Space(02)
	EndIf
	If cPaisLoc <> "BRA"
       cMoeda 	:= If(!Empty(aDados) .AND. aDados[_MOEDA]<>Nil,aDados[_MOEDA],SuperGetMV("MV_MOEDA"+LTrim(Str(nMoedaCor))))	
       FTVDFillPgto(cMoeda,@nMoedaParc,nLinha,nValor)       
	   dEmissao := If(!Empty(aDados) .AND. aDados[_EMISSAO]<>Nil,aDados[_EMISSAO],dDataBase)
	EndIf
EndIf

While !lValidaTudo
	lConfirma := .F.
	     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se existe o P.E. FTVD7009 alimenta o array que sera passado como        ³
	//³ parametro                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7009
		aAdd( aFTVD7009, { dData, nValor, cForma, lCheckPag, cFormaId } )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria interface com o usuario                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "BRA"   
		If Type("lAutoExec") <> "L" .OR. !lAutoExec	
			FTVDTELAALTPG(@oDlgPgto	, @oDlgVA		, @oData	, @oValor		, ;
					     @oForma	, @oCheckPag	, @oParc	, @oCart		, ;
					     Nil		, Nil 			, @dData	, @nValor		, ;
					     @aFormas	, aPgtos        , @nLinha	, @cCodForma	, ;
					     lVisuSint	, @cFormaId		, @cForma	, @nParc		, ;
					     aFormPgtos	, @lCheckPag	, @lConfirma, @dEmissao		, ;
					     1 			, Nil			, Nil		, Nil			, ;
					     Nil		, Nil			, lSenha	, lTefPendCS)
		EndIf				     
	Else 
 		If (aMoeda == Nil)
          	aMoeda := {}
	  		For nX := 1	To MoedFin()
	        	If(!(Empty(SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))))
	                AAdd(aMoeda,SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))
	            Else
	            	Exit
	         	EndIf
	    	Next nX   
	  	EndIf
       
	   	If nLinha > 0
	    	cFormaPgto  := AllTrim(aPgtos[nLinha,3])
	    ElseIf !Empty(aDados) .AND. aDados[3] <> Nil
	        cFormaPgto  := aDados[3]
	    Else
	        cFormaPgto  := ""      
	    EndIf   
	    If IsMoney(cFormaPgto)
			lDinheiro := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posicao do simbolo da moeda 1 para ser usada de forma generica para todas as moedas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    nPosMoeda1 := Ascan(aFormPgtos,{|x|AllTrim(x[1]) == cMvSimb1})
	  	EndIf
	       nPosParc := Ascan(aFormPgtos,{|x|AllTrim(x[1]) == cFormaPgto})
		If lDinheiro .AND. nPosMoeda1 > 0
			cForma := Capital(aFormPgtos[nPosMoeda1,2])  //Para todas as moedas, mostra a descricao Dinheiro
	   	ElseIf nPosParc > 0 .AND. Empty(cForma)
		  	cForma := Capital(aFormPgtos[nPosParc,2])
	   	EndIf
	   	
        If Type("lAutoExec") <> "L" .OR. !lAutoExec
			FTVDTELAALTPG( @oDlgPgto	, @oDlgVA		, @oData	, @oValor		, ;
					     @oForma	, @oCheckPag	, @oParc	, @oCart		, ;
					     oEmissao	, oPgtos		, @dData	, @nValor		, ;
					     @aFormas	, @aPgtos		, @nLinha	, @cCodForma	, ;
					     lVisuSint	, @cFormaId		, @cForma	, @nParc		, ;
					     aFormPgtos	, @lCheckPag	, @lConfirma, @dEmissao		, ;
					     2 			, @oMoeda    	, @cMoeda 	, @aMoeda 		, ; 
					     @aValores 	, @nMoedaParc	, lSenha	, lTefPendCS	, ;
					     @oCheque	, @cChequeId	)
		EndIf
				     
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se existe o P.E. FTVD7009 alimenta o array que sera passado como        ³
	//³ parametro                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7009 .AND. lConfirma
		aAdd( aFTVD7009, { dData, nValor, cForma, lCheckPag, cFormaId } )
	EndIf
	If lConfirma 
		cFormaRed := aFormPgtos[aScan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})][1]
	    If SuperGetMV("MV_TEFMULT") .AND. lVisuSint .AND. cFormaRed $ _FORMATEF .AND. Empty(cFormaId)
	    	If Type("lAutoExec") <> "L" .OR. !lAutoExec
				MsgAlert(STR0110,STR0001) //"Informe o ID do Cartão para a operação TEF.","Atenção"
			Else
				ConOut(STR0110) //"Informe o ID do Cartão para a operação TEF.","Atenção"
			EndIf			
		ElseIf cPaisLoc == "ARG" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0) .AND. cFormaRed $ "CH" .AND. Empty(cChequeId)
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				MsgAlert(STR0174,STR0001) //"Informe o ID do Cheque.","Atenção"
			Else
				Conout(STR0174)
			Endif			
		ElseIf !(cFormaRed == "VA" .OR. IsMoney(cFormaRed)) .OR. ((cFormaRed == "VA" .OR. IsMoney(cFormaRed)) .AND. (dData == dDatabase))
			lValidaTudo := .T.
		Else
			If Type("lAutoExec") <> "L" .OR. !lAutoExec     
				MsgStop( STR0047+cFormaRed+STR0048 ) //"Não é possível fazer um pagamento em "###" se o vencimento não for a vista."
			Else
				ConOut( STR0047 + cFormaRed + STR0048 ) //"Não é possível fazer um pagamento em "###" se o vencimento não for a vista."
			EndIf			
		EndIf
	Else
		lValidaTudo := .T.
	EndIf
	
End

If lConfirma
	If lFTVD7009
		xRet  := ExecBlock("FTVD7009",.F.,.F.,{aFTVD7009[1],aFTVD7009[2]})
		If ValType(xRet) == "L"
			lContinua  := xRet
		ElseIf ValType(xRet) == "A"
			If Len(xRet) >= 4
				aParcEsp   := AClone(xRet)
				lContinua  := .T.
			Else
			    lContinua  := .F.	
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se eh para ajustar as parcelas ou para retornar as informacoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lContinua
		If nLinha == 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Não permite inserir dois cartões quando não utiliza múltiplas transações TEF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          	If cPaisLoc == "BRA"
				lTransCart := lUsaTef
          	EndIf
			
			If lTransCart .AND. !SuperGetMV("MV_TEFMULT") .AND. AllTrim(cFormaRed) $ _FORMATEF .AND. Ascan(aPgtos, { |x| AllTrim(x[3]) $ _FORMATEF } ) > 0
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					MsgStop(STR0105,STR0001) //"Para utilizar mais de um cartão como forma de pagamento você deve acionar o recurso de Múltiplas Transações TEF!"
				Else
					ConOut(STR0105) //"Para utilizar mais de um cartão como forma de pagamento você deve acionar o recurso de Múltiplas Transações TEF!"
				EndIf				
				uRetorno := {}
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Dispara a geração das parcelas quando cadastradas pelo botão de condições³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf nParc > 1 .AND. AllTrim(cFormaRed) $ _FORMATEF .AND. nValor <> 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Chamo a função de recalculo para que o sistema divida o valor das parcelas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FTVDCondPg(	3	, "CN"		, {"1 - Simples", dData, 0, 0, nParc, 30, .F., .F. }	,NIL	, ;
							NIL	, cFormaRed	, cFormaId												,nValor	, ;
							Nil, lTefPendCS)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Retorno a array zerada pois a função já preencheu o aPgtos³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				uRetorno := {}
				
			ElseIf nValor <> 0
				
				If lFTVD7009 .AND. Len(aParcEsp) >= 4
					uRetorno := AClone(aParcEsp)
				Else
					uRetorno := { dData, nValor, aFormPgtos[aScan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})][1],cFormaId}
				EndIf
				If cPaisLoc <> "BRA"
					aAdd(uRetorno, nMoedaParc)
					aAdd(uRetorno, dEmissao)
					aAdd(uRetorno, cChequeId)
					If IsMoney(uRetorno[3])
						cSimb := "MV_SIMB"+AllTrim(Str(nMoedaParc))
						uRetorno[3] := SuperGetMV(cSimb)
					EndIf
				EndIf
				
			Else
				uRetorno := {}
			EndIf
			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Soma os valores de aPgtos mais o que foi informado para fazer a validacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			uRetorno := Nil
			nVlrPago := 0
			nFixo    := 0
			
			If lFTVD7009 .AND. Len(aParcEsp) >= 4 
				dData    := aParcEsp[1]   
			 	nValor   := aParcEsp[2]   					   
			  	aFormas2[aScan(aFormas,cForma)]  := aParcEsp[3]					   
			  	lCheckPag := aParcEsp[4]   					   	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³O 5º elemento do array FTVD7009 (enviado e recebido do P.E. FTVD7009) foi criado a posterior,             ³
				//³ por isto é conferido a sua existencia para proteger customizacoes anteriores                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 	If Len(aParcEsp) >= 5 
					cFormaID  := aParcEsp[5]
				EndIf
			EndIf
			
			If cPaisLoc == "BRA"
				aEval(aPgtos, { |x, y| nVlrPago += x[2] })
			Else
				aEval( aPgtos, { |x, y| nVlrPago+=Round(xMoeda(x[2],x[_MOEDA],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)})
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Soma os valores das linhas e o novo valor digitado pelo usuario³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nConta := 1 to nLinha
				If nConta == nLinha
					nFixo      += Round(xMoeda(nValor,nMoedaParc,nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)
				ElseIf cPaisLoc == "BRA"
					nFixo      += aPgtos[nConta][2]
				Else
					nFixo      += Round(xMoeda(aPgtos[nConta][2],aPgtos[nConta][6],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)
				EndIf
			Next nConta
			
			lRecPar := lRecPar .OR. ( Str(nValor,nTamL4Vlr,nTamL4VlrD) <> Str(aPgtos[nLinha][2],nTamL4Vlr,nTamL4VlrD)  ) 
			//Recalcula o valor das Parcelas? - Parametro habilitado ou alteração do valor da venda
			
			If Len(aPgtos) > nLinha .AND. !lRecPar 
				//Se houver reedição do Pagtos e não estiver sinalizado para recalcular parcelas, soma até a última 
				//linha
				For nConta := ( nLinha + 1) to Len(aPgtos)   
					If cPaisLoc == "BRA"
						nFixo      += aPgtos[nConta][2]
					Else
						nFixo      += Round(xMoeda(aPgtos[nConta][2],aPgtos[nConta][6],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)
					EndIf 
				Next nConta
			EndIf
			
			nDiferenca := ( nVlrPago - nFixo )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso seja a ultima linha e ainda exista diferenca o valor sera calculado automaticamente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nDiferenca > 0 .AND. nLinha == Len(aPgtos)
				nValor := nValor + Round(xMoeda(nDiferenca,nMoedaCor,nMoedaParc,dDatabase,nDecimais+1),nDecimais)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratar diferencas de arredondamento quando as moedas das parcelas sao diferentes da moeda da venda³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA"
				nToler  := 1/(10**nDecimais)
				If nDiferenca <> 0 .AND. ABS(nDiferenca) <= nToler
					nFixo  := nVlrPago
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|	A mensagem abaixo so sera apresentada caso o sistema nao	|
			//|	esteja utilizando o troco para qualquer numerario           |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se eh possivel informar esse valor³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( nFixo > nVlrPago .OR. nValor > nVlrPago ) .AND. !(aFormPgtos[aScan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})][1] $ cFormVale .OR.;
				IsMoney(aFormPgtos[aScan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})][1])) .AND.;
				(cPaisLoc == "BRA" .OR. !SuperGetMV("MV_LJTRLOC")) .AND. ( SL1->( FieldPos( "L1_TROCO1" ) ) <= 0 .OR. !GetNewPar( "MV_LJTROCO", .F. ) )
				
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					MsgStop(STR0044) //"Foi ultrapassado o valor total da venda. Só será permitida a inclusão de numerário em Dinheiro"
				Else
					ConOut(STR0044) //"Foi ultrapassado o valor total da venda. Só será permitida a inclusão de numerário em Dinheiro"
				EndIf				
				aPgtos  := AClone(aBckPgtos)
				
			Else
				If nValor <> 0								
					aPgtos[nPosObj][1] := dData
					aPgtos[nPosObj][2] := nValor
					aPgtos[nPosObj][3] := aFormas2[aScan(aFormas,cForma)]
					aPgtos[nPosObj][8] := cFormaID
					
					If cPaisLoc <> "BRA"
						aPgtos[nPosObj][_MOEDA]  := nMoedaParc
						aPgtos[nPosObj][_EMISSAO]:= dEmissao
						If IsMoney(aPgtos[nPosObj,3])
							cSimb := "MV_SIMB"+AllTrim(Str(nMoedaParc))
							aPgtos[nPosObj,3] := SuperGetMV(cSimb)
						EndIf
					EndIf
					
					If Len(aPgtos) > 1 .AND. (lRecPar .OR. nDiferenca > 0)  //Incluida a validacao de alteração de parcela ou diferenca
						
						nRestDif := 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Recalcula o valor das parcelas restantes com o valor que sobrou.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nX := ( nPosObj + 1 ) To Len(aPgtos)
							If cPaisLoc == "BRA"
								aPgtos[nX][02] := Round(( nDiferenca / ( Len(aPgtos) - nPosObj ) ), 2)
								nRestDif       += Round(( nDiferenca / ( Len(aPgtos) - nPosObj ) ), 2)
							Else
								nDifParc       := ( nDiferenca / ( Len(aPgtos) - nPosObj ) )
								aPgtos[nX][02] := xMoeda(nDifParc,nMoedaCor,aPgtos[nX][06],dDatabase)
								nRestDif       += Round(( nDiferenca / ( Len(aPgtos) - nPosObj ) ), nDecimais)
							EndIf
						Next nX
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Para que não dê diferenças o saldo que restou das divisões vão para a última parcela.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nRestDif <> nDiferenca
							
							nDiferenca := ( nDiferenca - nRestDif )
							
							If nPosObj <> Len(aPgtos)
								If nDiferenca > 0
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Esta faltando, soma a diferenca na ult. parcela ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If cPaisLoc == "BRA"
										aPgtos[Len(aPgtos)][02] += nDiferenca
									Else
										aPgtos[Len(aPgtos)][02] += xMoeda(nDiferenca,nMoedaCor,aPgtos[Len(aPgtos)][06],dDatabase)
									EndIf
								Else
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Esta sobrando, subtrai a diferenca da ult. parcela³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If cPaisLoc == "BRA"
										aPgtos[Len(aPgtos)][02] -= -nDiferenca
									Else
										aPgtos[Len(aPgtos)][02] -= xMoeda(nDiferenca,nMoedaCor,aPgtos[Len(aPgtos)][06],dDatabase)
									EndIf
								EndIf
							EndIf
							
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Apaga as linhas que foram zeradas.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						While ( nPos := aScan(aPgtos, { |x| x[02] == 0 }) ) > 0
							aDel(aPgtos, nPos)
							aSize(aPgtos, ( Len(aPgtos) - 1 ))
						End
						
						If cPaisLoc <> "BRA"
							nVlrTotal  := FTVDT_Total(2)
							nVlrPago   := 0
							aEval( aPgtos, { |x, y| nVlrPago+=Round(xMoeda(x[2],x[_MOEDA],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)})
							nDifArred  := nVlrTotal - nVlrPago
							If nDifArred <> 0 .AND. !SuperGetMV("MV_LJTRLOC")
								For nX := 1 to Len(aPgtos)
									If nX == nLinha
										Loop
									EndIf
									If aPgtos[nX][6] == nMoedaCor
										aPgtos[nX][2]  += nDifArred
										Exit
									EndIf
								Next nX
							EndIf
						EndIf
					EndIf
				Else
					aDel( aPgtos, nPosObj )
					aSize( aPgtos, (Len(aPgtos)-1) )
					If Len(aPgtos) == 0
						aPgtos := { { Ctod(Space(8)),0                          ,Space(2)                                ,{}  ,;
						                    NIL      ,If(cPaisLoc<>"BRA",1,NIL),If(cPaisLoc<>"BRA",Ctod(Space(8)),NIL),;
						              If(lVisuSint,Space(TamSX3("L4_FORMAID")[1]),Space(01)) } }
					EndIf
				EndIf					
			EndIf
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se eh para ajustar as proximas parcelas com a forma de pgto ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCheckPag
		   For nX := nPosObj + 1 To Len(aPgtos)
			  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			  //³Só alterar as próximas parcelas iguais a originária devido ao controle de datas³
			  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  If !IsMoney(cCodForma) .AND. AllTrim(aPgtos[nX][3]) == AllTrim(cCodForma) .AND. AllTrim(aPgtos[nX][8]) == AllTrim(cFormaIdAnt)
			     aPgtos[nX][3] := aPgtos[nPosObj][3]
				 aPgtos[nX][8] := aPgtos[nPosObj][8]
		      EndIf
		   Next nX
		EndIf
	Else
	    If nLinha == 0
		   uRetorno := {}
	    Else
		   uRetorno := Nil
	    EndIf
	EndIf
Else
   If nLinha == 0
      uRetorno := {}
   Else
      uRetorno := Nil
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reordenacao do array conforme a selecao das formas de pagamento.      ³
//³Pagamentos em dinheiro, serao acumulados na primeira posição do array.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    
nFor := Len(aPgtos)
nx   := 1

While nX <= nFor
	If aPgtos[nX][3] == AllTrim(cSimbMoeda) 
		If aPgtos[1][3] <>AllTrim(cSimbMoeda)
			nPos := nX+1		
			AAdd(aPgtos, {})		
			AIns(aPgtos, 1)             
			aPgtos[1] := aPgtos[nPos]			                
			ADel(aPgtos, nX + 1)			
			ASize(aPgtos,  Len(aPgtos)-1)			
		Else   
			If nX <> 1
				aPgtos[1][2] += aPgtos[nX][2] 	
				ADel(aPgtos, nX)			
				ASize(aPgtos,  Len(aPgtos)-1)				
				nFor--
			EndIf	
		EndIf
	EndIf  
	nX++
End             

If Type("lAutoExec") <> "L" .OR. !lAutoExec     
	oPgtos:SetArray(aPgtos)
	oPgtos:Refresh()
EndIf
If Type("oPgtosAna") == "O" .And. (Type("lAutoExec") <> "L" .OR. !lAutoExec)
	oPgtosAna:nAt:= Len(aPgtos)
	oPgtosAna:SetArray(aPgtos)
	oPgtosAna:Refresh()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta o Valor das Parcelas e o Valor do Troco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDAjustaTroco()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta os valores de PIS/COFINS caso Haja                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDPisCof()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ATUALIZA A ARRAY SINTETIZADA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisuSint .AND. lConfirma
	aPgtosSint:=FTVDMoPgt(aPgtos)
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		oPgtosSint:SetArray( aPgtosSint )
		oPgtosSint:Refresh()
	EndIf
EndIf	

Return uRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDZeraPgtosºAutor³ Vendas Clientes    º Data ³  16/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Zera a array aPgtos, que contem as parcelas de pagamento    º±±
±±º          ³da venda                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 - Define se e para criar os objetos 				  º±±
±±º          ³ ExpA1 - Guarda a transacao TEF que foi aprovada            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDZeraPgtos(lTefPendCS, aTefBKPCS, lIncFrete )
Local nPosValItem := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]
Local nPosValUnit := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2] 
Local nTamLQ_CON  := TamSx3("LQ_CONDPG")[1]  	// Tamanho do campo LQ_CONDPG
Local nTamE4_DES	:= TamSX3("E4_DESCRI")[1]	// Tamanho do campo E4_DESCRI
Local nX			:= 0						// Variavel auxiliar para loop
Local nValFrete		:= 0						// Valor do Frete
Local lCenVenda := SuperGetMv("MV_LJCNVDA",,.F.) // validacao para cenario de vendas
Local lTemICMSol	:= .F.						//Verifica se a venda tem ICMS Solidario
Local nIcmSolDif	:= 0						//Diferenca do valor do ICMS solidario COM ou SEM frete 

DEFAULT lTefPendCS := .F.						// Parametro putilizado para TEF
DEFAULT aTefBKPCS  := {}						// Parametro putilizado para TEF
DEFAULT lIncFrete  := .T.						// Incluir o valor do Frete no Valor Total

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao zera os pagamentos se as chamadas desta funcao     ³
//³ocorrerem durante o processamento de bonus, visto que o³
//³bonus nao deve interferir no valor total da venda      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCenVenda .AND. IsInCallStack("FTVD7Bonus")
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lAtuPgto esta  = T  para evitar que a condição de pagamento fique em branco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lAtuPgto := .T.

aPgtos := { {Ctod(Space(8)),0,Space(2),{},NIL,If(cPaisLoc<>"BRA",nMoedaCor,NIL),If(cPaisLoc<>"BRA",Ctod(Space(8)),NIL),;
              If(lVisuSint,Space(TamSX3("L4_FORMAID")[1]),Space(01))} }
If cPaisLoc <> "BRA"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera as configuracoes de troco para a venda³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Type("aMoedas") == "A") .AND. (Len(aMoedas) > 0)
		For nX := 1 to Len(aMoedas)
			aMoedas[nX][2] := 0
			aMoedas[nX][3] := 0
			aMoedas[nX][4] := 0
			aMoedas[nX][5] := 0
		Next nX
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso tenha juros ou desconto financeiro é necessario realizar o recalculo dos impostos variáveis...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If (aDadosJur[1] <> 0 .OR. aDadosJur[09] <> 0)  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera o array aDadosJur³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AEval(aDadosJur,{|x,y| aDadosJur[y]:=0 })
       			 
 		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			LJMsgRun(STR0089,,{|| aEval(aCols,{|x,y| MaFisAlt("IT_PRCUNI",x[nPosValUnit],y),; //"Fazendo o recalculo dos impostos..."
	       			 FTVDRecalImp(y,6,"IT_VALMERC",x[nPosValItem])}) })	       			 
  		Else
  			aEval(aCols,{|x,y| 	MaFisAlt("IT_PRCUNI",x[nPosValUnit],y),; //"Fazendo o recalculo dos impostos..."
       			 				FTVDRecalImp(y,6,"IT_VALMERC",x[nPosValItem])})
  		EndIf         			 
	EndIf
EndIf

//se a venda possui ICMS Solidario, o valor de ICMS deve ser recalculado, pois o Frete altera a Base de Calculo
If MaFisFound("NF") .AND. MaFisRet(,"NF_VALSOL") > 0
	lTemICMSol := .T.
Else
	lTemICMSol := .F.
EndIf

// Incluir o valor de frete no total da venda
If lIncFrete
	nValFrete := FTVDCalcFrete(Nil,lTemICMSol,@nIcmSolDif)
	lCalcFrete := .F. //Seta a variavel para .F. para que nao seja somado novamente o valor do frete no valor total dentro da funcao Lj7AjustaTroco
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No produto localizado, o valor do desconto ja encontra-se³
//³aplicado ao Subtotal da venda                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) + nValFrete + nIcmSolDif )
Else
	FTVDT_Total( 2, FTVDT_Subtotal(2) + nValFrete )
EndIf

//Zera os acrescimos
If Len(aAcrescimo) >= 2
	aAcrescimo[1] := 0
	aAcrescimo[2] := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a array aPgtos para o objeto oPgtos                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("lAutoExec") <> "L" .OR. !lAutoExec     
	oPgtos:SetArray( aPgtos )
	oPgtos:Refresh()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zera as variaveis da condicao de pagamento                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->LQ_CONDPG	:= Space(nTamLQ_CON) 
M->LQ_JUROS 	:= 0
M->LQ_TIPOJUR 	:= 0
cDescCondPg		:= Space(nTamE4_DES)                                                    
cCondSE4 		:= Space(nTamLQ_CON)      
If Type("lAutoExec") <> "L" .OR. !lAutoExec     
	oCondPg:Refresh()
	oDescCondPg:Refresh()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Zera o desconto no total apenas se foi informado depois da condicao ³
//³ de pagamento                                                        ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Identifica em que momento foi dado o desconto no total              ³
//³ aDesconto[1] := 0	// Nao tem desconto                             ³
//³ aDesconto[1] := 1	// Antes da condicao de pagamento               ³
//³ aDesconto[1] := 2	// Depois da condicao de pagamento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDesconto[1] == 2
	FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
	FTVDT_DscV( 2, 0 )
	FTVDT_DscP( 2, 0 )
	FTVDT_Total( 2, FTVDT_Subtotal(2) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o Valor das Parcelas e o Valor do Troco                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDAjustaTroco()		
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta os valores de PIS/COFINS caso Haja                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDPisCof()

If lVisuSint 
	aPgtosSint := FTVDMoPgt(aPgtos)
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		oPgtosSint:SetArray( aPgtosSint )
		oPgtosSint:Refresh()
	EndIf	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se tiver alguma operacao TEF pendente, manda uma ³
//³nao-confirmacao.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTefPendCS
	oTEF:FinalTrn(0)
	lTefPendCS := .F.
	aTefBKPCS  := {}
EndIf
	
Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDInfPgtosºAutor ³ Vendas Clientes    º Data ³  02/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se eh necessario pegar as informacoes de cheque    º±±
±±º          ³e / ou administradora financeira                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Void  FTVDInfPgtos(ExpN1, Exp2 )                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ExpN1 - tipo da operacao                                    º±±
±±º          ³      1 - Salvar como orcamento                             º±±
±±º          ³      2 - Salvar como venda                                 º±±
±±º          ³      3 - Salvar como pedido                                º±±
±±º          ³Exp2  - Array Vale Compra                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDInfPgtos( nTipo		, aVales, nMoedaAux, lJob,;
					  aAuxaPgtos )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do array aDadosChq                                        ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Linha [1] - Dados                                                   ³
//³ Linha [2] - Objetos                                                 ³
//³ Linha [3] - Define as informacoes obrigatorias                      ³
//³ Linha [4] - Titulo dos campos                                       ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ [n][1] - Valor da parcela                                           ³
//³ [n][2] - Data do vencimento                                         ³
//³ [n][3] - Numero da parcela                                          ³
//³ [n][4] - Banco                                                      ³
//³ [n][5] - Agencia                                                    ³
//³ [n][6] - Conta                                                      ³
//³ [n][7] - Numero do cheque                                           ³
//³ [n][8] - Compensacao                                                ³
//³ [n][9] - RG                                                         ³
//³ [n][10] - Telefone                                                  ³
//³ [n][11] - Utiliza nas proximas parcelas                             ³
//³ [n][12] - Cheques de terceiros                                      ³
//³ [n][13] - Simbolo da Moeda(Localizacoes)                            ³
//³ [n][14] - Emitente                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do array aDadosAdm                                        ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Linha [1] - Dados                                                   ³
//³ Linha [2] - Objetos                                                 ³
//³ Linha [3] - Define as informacoes obrigatorias                      ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ [n][1] - Valor da parcela                                           ³
//³ [n][2] - Data do vencimento                                         ³
//³ [n][3] - Numero da parcela                                          ³
//³ [n][4] - Numero do cartao                                           ³
//³ [n][5] - Administradora                                             ³
//³ [n][6] - Utiliza nas proximas parcelas                              ³
//³ [n][7] - 4 ult.dig.cartao magnetico ou ID Cartao - Nova visualização³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lCheckParc:= .T.
Local cSimbMoeda:= ""
Local aAux		:= {}                                                  // Array temporario com as parcelas 
Local aDadosChq	:= {}
Local aDadosAdm	:= { { 0,dDatabase,1,Space(TamSx3("L4_ADMINIS")[1]),Space(TamSx3("L4_NUMCART")[1]),.T.,space(4)},;
						Array(7),;
						{ .F., .F., .F., .F., .T., .F.,.F. } }
Local nPos		:= 0						
Local aAdminist	:= {}
Local aCMC7		:= {}								// Array contendo dados do CMC7
Local lBotaoOk 	:= .F.								// Variavel logica referente ao botão OK
Local lContinua	:= .T.								// Variavel que recebe validação  	
Local lCancela 	:= .F.								// Variavel que recebe validação do cancelamento sda tela de dados do cheque	
Local nCont,nX 	:= 0								// Variavel contador
Local nY		:= 0								// Variavel contador
Local nZ		:= 0 								// Variavel para controle de laco
Local nVezes 	:= 0								// Variavel contador
Local cMens 	:= ""								// Variavel que recebe mensagens
Local cDescri   := "" 								// Variavel que recebe a descrição 
Local cMV_PRXPARC := SuperGetMV("MV_PRXPARC")  		// Controla o conteudo DEFAULT da opcao "Utiliza nas proximas parcelas"
Local oDlgChq, oDlgAdm								// Objeto da tela de adm fim e dados do cheque
Local oBt1,oBt2										// Objeto do botão
Local lFTVD7021	:= ExistBlock("FTVD7021")     		// Variavel que recebe ponto de entrada
Local lDadosFin  									// Variavel para validar se deve ser exibida tela para dados da financiadora
Local lMV_LJRest   := GetNewPar("MV_LJREST",.F.) 	// Utiliza ambiente de Restaurante?
Local bActionBt1 									// Variavel utilizada no action do botao das administradoras qdo usa vale-compra
Local bActionBt2 									// Variavel utilizada no action do botao das administradoras qdo nao usa vale-compra


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizada no vale compra³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lUsafd      	:= SuperGetMV("MV_LJUSAFD",,.F.) 		// Utiliza Fidelizacao de cliente ??
Local oDlgNrVale 
Local oGetDadMAV           
Local cNroVale		:= ""                     
Local cCodVale		:= ""
Local nCntFor		:= 0
Local aHeaderMAV	:= {}
Local aColsMAV		:= {}
Local aCamposMAV	:= {}
Local lControlaVale	:= .F.												// Identifica se vai pedir o numero do vale compras na tela da administradora
Local cCodAdmin		:= "" 												// Codigo da administradora. Utilizado para buscar no SAE se a ADM controla ou nao os vales-compras
Local oGetDad															// Get Dados com numero dos Vale-Compras	
Local lFTVD7039       := (ExistBlock("FTVD7039"))	            			// Ponto de entrada antes de apresentar a tela de parcelas
Local nTamEF_NUM    := TamSX3("EF_NUM")[1]                 				// Tamanho do campo EF_NUM
Local nTamAE_COD    := TamSx3("AE_COD")[1]                 				// Tamanho do campo AE_COD
Local nTamL4_NUM    := TamSX3("L4_NUMCART")[1]             				// Tamanho do campo L4_NUMCART
Local lMVTELAFIN	:= SuperGetMv("MV_TELAFIN",,.T.)					// Define se mostra a tela de administradora
Local nF 			:= 0												// Variavel contador  
Local aBkpAdmFin	:= {}												// BackUp do aAdmFinanc
Local cFormVale		:= IIf(SuperGetMV("MV_LJVALEP",,.F.),"FI|VP","FI")	// Utiliza Vale Presente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel que verifica se o sistema está configurado para trabalhar com Comunicacao direta no CMC7³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lComCMC7Dir	:= IIF(FindFunction("LJCOMCMC7D"),LjComCMC7D(),.F.) //Caso a funcao LjComCMC7D() existe verifico ela, caso contrario retorno .F.

DEFAULT aVales		:= {}
DEFAULT nMoedaAux	:= 1
DEFAULT nTipo  		:= 0
DEFAULT lJob 		:= .F.
DEFAULT aAuxaPgtos	:= {}

If !lJob

	aBkpAdmFin := aClone(aAdmFinanc)
	
	If lFTVD7039
	   ExecBlock("FTVD7039",.F.,.F.)
	EndIf
	
	nMoedaAux := nMoedaCor
Endif

cSimbMoeda	:= SuperGetMV("MV_SIMB"+Ltrim(Str(nMoedaAux)))
aDadosChq	:= { {	0								, dDatabase						, 1							, Space(TamSx3("EF_BANCO")[1])	, ;
					Space(TamSx3("EF_AGENCIA")[1])	, Space(TamSx3("EF_CONTA")[1])	, Space(TamSx3("EF_NUM")[1]),Space(TamSx3("EF_COMP")[1])	, ;
                   	Space(TamSx3("L4_RG")[1])		, Space(TamSx3("L4_TELEFON")[1]),.F.,.F.,cSimbMoeda, Space(TamSx3("EF_EMITENT")[1]),Space(TamSx3("EF_HIST")[1])},;
                   	Array(15), { .F., .F., .F., .T., .T., .T., .T., .F., .F., .F., .F., .F., .F., .F.,.F. },;
                   	{ STR0049, STR0050, STR0051, STR0052, STR0053, STR0054, STR0055,; //"Valor do Titulo"###"Data do Vencimento"###"Parcela"###"Banco"###"Agência"###"Conta"###"Num.Cheque"
					STR0056, RetTitle("A1_RG"), STR0058, STR0046, STR0059, STR0078, STR0147,STR0195 } } //"Compensação"###"RG"###"Telefone"###"Utiliza nas próximas parcelas"###"Cheque de Terceiro" //"Moeda"###"Emitente"//"Historico"

If lJob
	aPgtos 		:= aClone( aAuxaPgtos )
	lVisuSint	:= If(SL4->(FieldPos("L4_FORMAID"))>0,.T.,.F.)  
	If lVisuSint
		aPgtosSint := FTVDMoPgt(aPgtos, nMoedaAux, lJob)			
	Endif	
Endif
aAux := aClone( aPgtos )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acrescenta uma coluna em aPgtos para receber os dados da forma de pgto ³
//³e uma coluna em aAux para controle                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aPgtos[Len(aPgtos)]) == 3
	aEval( aPgtos, {|x| aAdd(x,{}) } )
EndIf

aEval( aAux, { |x,y| x[5] := y } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o controle da interface com o ususrio para pegar os dados da Financiadora  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nX := 1
While nX <= Len(aAux) .AND. !lCancela .AND. !lLayAway
	If lMV_LJRest
		If FindFunction("FTVDRestFin")
	  		lDadosFin := FTVDRestFin( aAux , nX )
	  	EndIf
	Else
	  lDadosFin := Empty(aAux[nX][4])
	EndIf

	If !IsMoney(aAux[nX][3]) .AND. !Empty(aAux[nX][3]) .AND. lDadosFin
	    
		nVezes := 0
		aEval( aAux, {|x| If(Trim(x[3])==Trim(aAux[nX][3]),nVezes++,Nil) } )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz o tratamento para Cheque                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Trim(aAux[nX][3]) == Trim(MVCHEQUE)
			nCont := 0

		        nCont ++
				lBotaoOk := .F.
				lCheckParc      := (AllTrim(aAux[nX][3]) $ cMV_PRXPARC)

				aDadosChq[1][1] := aPgtos[nX][2]
				aDadosChq[1][2] := aPgtos[nX][1]
				aDadosChq[1][3] := StrZero(nX,2,0)
				If cPaisLoc <> "BRA"
				   aDadosChq[1][13] := SuperGetMV("MV_SIMB"+LTrim(Str(aPgtos[nX][_MOEDA])))
				EndIf
				
				SA1->(DbSetOrder(1))
				If !lJob
					SA1->(DbSeek(xFilial("SA1")+M->LQ_CLIENTE+M->LQ_LOJA))
				Else 
					SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))				
				Endif
				
				aDadosChq[01,09] := SA1->A1_RG
				aDadosChq[01,10] := SA1->A1_TEL
				aDadosChq[01][11] := lCheckParc					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se usa o CMC7 e faz o tratamento                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lContinua := .T.
				aCMC7 := {}
				While lContinua .AND. Empty(aCMC7) .AND. (lUsaCmc7 .OR. lComCMC7Dir)
					aCMC7 := LjLeCMC7( nX )
					If !Empty(aCMC7)
						aDadosChq[1][4] := aCMC7[1]	// Banco
						aDadosChq[1][7] := aCMC7[2]	// Num.Cheque
						aDadosChq[1][5] := aCMC7[3]	// Agencia
						aDadosChq[1][6] := aCMC7[4]	// Conta
						aDadosChq[1][8] := aCMC7[5]	// Compensacao
					EndIf
					
					If Empty(aCMC7)
						If Aviso(STR0015, STR0060,;	//"Atenção"###"Não foi possível ler os dados do cheque. Deseja tentar novamente ?"
						{STR0061,STR0062}) == 1    	//"Sim"###"Digitar"
							lContinua := .T.
						Else                                     						
							lContinua := .F.
						EndIf
					EndIf					
				End
				
				lContinua := .T.
				If SuperGetMV("MV_INFCHEQ")
					If !lJob
						While lContinua .AND. !lCancela
							If ExistBlock("FTVD7054")
								aDadosChq[1] := AClone(Execblock("FTVD7054",.F.,.F.,{aDadosChq[1]}))
								If ValType(aDadosChq[1]) <> "A" .OR. Len(aDadosChq[1]) == 0
									lCancela := .T.
								Else
									lBotaoOk := .T.
								EndIf
							Else
								DEFINE MSDIALOG oDlgChq FROM 18, 13 TO 42, 66 TITLE STR0063 OF oDlgVA //"Dados do Cheque"
							
								@ .3,1 TO 2.9,25.2 OF oDlgChq
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Valor do título:³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								@ 01.0, 02.0 SAY aDadosChq[4][1] SIZE 17,1 FONT aFontes[1] OF oDlgChq 
								@ 01.0, 12.0 SAY aDadosChq[2][1] VAR aDadosChq[1][1] SIZE 10,1 PICTURE PesqPict("SL1","L1_VLRTOT") RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgChq
								If cPaisLoc <> "BRA"
								   @ 01.0, 22.0 SAY "("+aDadosChq[1][13]+")" SIZE 06,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgChq 					
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Data do Vencimento:³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
								@ 02.0, 02.0 SAY aDadosChq[4][2] SIZE 17,1 FONT aFontes[1] OF oDlgChq
								@ 02.0, 10.0 SAY aDadosChq[2][2] VAR aDadosChq[1][2] SIZE 8,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgChq
								//ÚÄÄÄÄÄÄÄÄÄ¿
								//³ Parcela:³
								//ÀÄÄÄÄÄÄÄÄÄÙ
								@ 02.0, 15.0 SAY aDadosChq[4][3] SIZE 8,1 FONT aFontes[1] OF oDlgChq
								@ 02.0, 20.0 SAY aDadosChq[2][3] VAR aDadosChq[1][3] SIZE 5,1 RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgChq
								
								@ 3,1 TO 11.3,25.2 OF oDlgChq
								//ÚÄÄÄÄÄÄÄ¿
								//³ Banco:³
								//ÀÄÄÄÄÄÄÄÙ
								@ 4.0,02 Say aDadosChq[4][4] SIZE 10,1 OF oDlgChq
								@ 4.0,05 MSGET aDadosChq[2][4] VAR aDadosChq[1][4] Picture PesqPict("SEF","EF_BANCO",3) SIZE 15, 1 OF oDlgChq
								  aDadosChq[2][4]:cSx1Hlp:="EF_BANCO"					
								//ÚÄÄÄÄÄÄÄÄÄ¿
								//³ Agência:³
								//ÀÄÄÄÄÄÄÄÄÄÙ
						
								@ 4.0,08 Say aDadosChq[4][5] SIZE 10,1 OF oDlgChq
								@ 4.0,11 MSGET aDadosChq[2][5] VAR aDadosChq[1][5] Picture PesqPict("SEF","EF_AGENCIA",5) SIZE 18, 1 OF oDlgChq
								  aDadosChq[2][5]:cSx1Hlp:="EF_AGENCIA"
								//ÚÄÄÄÄÄÄÄ¿
								//³ Conta:³
								//ÀÄÄÄÄÄÄÄÙ
								@ 4.0,16 Say aDadosChq[4][6] SIZE 5,1
								@ 4.0,18 MSGET aDadosChq[2][6] VAR aDadosChq[1][6] Picture PesqPict("SEF","EF_CONTA",10) SIZE 36, 1 OF oDlgChq
								  aDadosChq[2][6]:cSx1Hlp:="EF_CONTA"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Num Cheque:³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
								@ 5.0,02 Say aDadosChq[4][7] SIZE 15,1 OF oDlgChq
								@ 5.0,07 MSGET aDadosChq[2][7] VAR aDadosChq[1][7] Picture PesqPict("SEF","EF_NUM",15) SIZE 51, 1 OF oDlgChq
								  aDadosChq[2][7]:cSx1Hlp:="EF_NUM"
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Compensação:³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
								@ 5.0,14 Say aDadosChq[4][8] SIZE 10,1 OF oDlgChq
								@ 5.0,19 MSGET aDadosChq[2][8] VAR aDadosChq[1][8] Picture PesqPict("SL4","L4_COMP",3) SIZE 10,1 OF oDlgChq
								  aDadosChq[2][8]:cSx1Hlp:="L4_COMP"
								//ÚÄÄÄÄ¿
								//³ RG:³
								//ÀÄÄÄÄÙ
								
								@ 6.0,02 Say aDadosChq[4][9] SIZE 10,1 OF oDlgChq
								@ 6.0,04 MSGET aDadosChq[2][9] VAR aDadosChq[1][9] Picture PesqPict("SEF","EF_RG",15) SIZE 51, 1 OF oDlgChq
								  aDadosChq[2][9]:cSx1Hlp:="EF_RG"
								//ÚÄÄÄÄÄÄÄÄÄÄ¿
								//³ Telefone:³
								//ÀÄÄÄÄÄÄÄÄÄÄÙ
								
								@ 6.0,11 Say aDadosChq[4][10] SIZE 10,1 OF oDlgChq
								@ 6.0,14 MSGET aDadosChq[2][10] VAR aDadosChq[1][10] Picture PesqPict("SEF","EF_TEL",15) SIZE 51,1 OF oDlgChq
								 aDadosChq[2][10]:cSx1Hlp:="EF_TEL" 
								  
								//ÚÄÄÄÄÄÄÄÄÄÄ¿
								//³ Historico³
								//ÀÄÄÄÄÄÄÄÄÄÄÙ
								If SEF->(FieldPos("EF_HIST")) > 0
									@ 7,2 Say aDadosChq[4][15] SIZE 10,1 OF oDlgChq 
									@ 7,5 MSGET aDadosChq[2][15] VAR aDadosChq[1][15] Picture PesqPict("SEF","EF_HIST",15) SIZE 130,1 OF oDlgChq
									aDadosChq[2][15]:cSx1Hlp:="EF_HIST"
								EndIf  
									
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Cheque de Terceiro³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
								@ 107,17 CHECKBOX aDadosChq[2][12] VAR aDadosChq[1][12] PROMPT aDadosChq[4][12] ON CHANGE FTVDEmitTer(@aDadosChq, @oDlgChq) SIZE 70,7 OF oDlgChq
								//ÚÄÄÄÄÄÄÄÄ¿
								//³Emitente³
								//ÀÄÄÄÄÄÄÄÄÙ
								@ 9,2 Say aDadosChq[4][14] SIZE 10,1 OF oDlgChq 
								@ 9,5 MSGET aDadosChq[2][14] VAR aDadosChq[1][14] Picture PesqPict("SEF","EF_EMITENT",15) SIZE 130,1 OF oDlgChq
								  aDadosChq[2][15]:cSx1Hlp:="EF_EMITENT"                                                         
								                                                                
								  
								aDadosChq[2][14]:Disable()
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Utiliza nas próximas parcelas³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								@ 140,17 CHECKBOX aDadosChq[2][11] VAR aDadosChq[1][11] PROMPT aDadosChq[4][11] SIZE 90,7 WHEN (nVezes>1.AND.nVezes>nCont) OF oDlgChq
								
						
								DEFINE SBUTTON FROM 162,137 TYPE 1 ACTION (lBotaoOk := .T.,oDlgChq:End()) ENABLE OF oDlgChq
							
								DEFINE SBUTTON FROM 162,171.1 TYPE 2 ACTION (lCancela:=.T.,oDlgChq:End()) ENABLE OF oDlgChq
						
						
								ACTIVATE MSDIALOG oDlgChq CENTERED 
							
							EndIf

							If lCancela
								lContinua := .F.
							Else
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica se existem informacoes obrigatorias que nao foram informadas  ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								cMens := ""
								For nY := 1 to Len(aDadosChq[1])
									If aDadosChq[3][nY] .AND. Empty(aDadosChq[1][nY])
										cMens := cMens + aDadosChq[4][nY] + ", "
									EndIf 
								Next nY
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Caso tenha sido selecionado como cheque de terceiro porem nao foi informado o emetente³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If aDadosChq[1][12] .AND. Empty(aDadosChq[1][14])
									cMens := cMens + aDadosChq[4][14] + ", "
								EndIf
							
								If !Empty(cMens)
									cMens := Substr(cMens,1,Len(cMens)-2)
									If Type("lAutoExec") <> "L" .OR. !lAutoExec     
										MsgStop(STR0064 + CRLF + cMens) //"Existem informações obrigatórias a serem informadas. Verifique os campos: "
									Else
										ConOut(STR0064 + CRLF + cMens) //"Existem informações obrigatórias a serem informadas. Verifique os campos: "
									EndIf									
									lContinua := .T.
								Else
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Verifica se ainda tem parcelas a informar                              ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									lContinua := .F.
								EndIf
							EndIf
							
						End
					EndIf
				Else
					lBotaoOk := .T.
				 	aDadosChq[1][5] := '.'
				 	aDadosChq[1][6] := '.'
				 	aDadosChq[1][7] := '.'
				 	aDadosChq[1][13] := 'R$'
				EndIf
				
				If lBotaoOk
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Utiliza nas próximas parcelas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aDadosChq[1][11]
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Alimenta a linha da parcela atual³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aAux[nX][4] := aClone(aDadosChq[1])
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Alimenta as outras parcelas ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nCont := nX + 1  to Len(aAux)
							If AllTrim(aAux[nCont][3]) == AllTrim(aAux[nX][3])
								aDadosChq[1][7] := Soma1( Alltrim(aDadosChq[1][7] ) )
								aAux[nCont][4] := aClone(aDadosChq[1])

                                // Quando o usuario deseja replicar as informacoes do cheque,
                                // definir a data e o valor do cheque subsequente
								aAux[nCont][4][1] := aPgtos[nCont][2] // Valor do Cheque
								aAux[nCont][4][2] := aPgtos[nCont][1] // Data do Cheque
							EndIf
						Next nCont
						nX ++
					Else
						aAux[nX][4] := aClone(aDadosChq[1])
						aDadosChq[1][7] := Soma1( Alltrim(aDadosChq[1][7] ) )
						nX ++ 
					EndIf
				EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Só captura os dados pelo aPgtos detalhado quando o cliente não utiliza o novo conceito de TEF³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    ElseIf !lVisuSint

	    	aAdminist := {}
			If lMv_LjRest
				If FindFunction("FTVDRestAdmFin")
					FTVDRestAdmFin( aAux , nX , @aBkpAdmFin , @aAdminist )
				EndIf
			Else
		    	aEval( aBkpAdmFin, {|x| IF( AllTrim(x[1])==AllTrim(aAux[NX][3]),aAdd(aAdminist, x[3] + " - " + Capital(x[2])),Nil) } )
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Identifica se alguma das administradoras controla vale compras        ³
			//³ (AE_VCOMPRA = SIM). Se afirmativo, habilita a tela para a digitacao   ³
			//³ dos vales-compras, caso negativo, mantem a tela so' com a ADM.        ³
			//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
			//³ IMPORTANTE: So faz este controle caso o parametro MV_LJUSAFD esteja   ³
			//³ ativo e se existir o campo AE_VCOMPRA                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsafd .AND. SAE->( FieldPos( "AE_VCOMPRA" ) ) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Define lControlaVale como falso por DEFAULT³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lControlaVale := .F.	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializa o contador do looping³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nZ := 1					
				While nZ <= Len( aAdminist ) .AND. !lControlaVale
					cCodAdmin := PadR( Substr(aAdminist[nZ],1,3), nTamAE_COD )
					If Posicione( "SAE", 1, xFilial("SAE") + cCodAdmin, "SAE->AE_VCOMPRA" ) == "1"
						lControlaVale := .T.
					EndIf
					nZ ++
				End
			EndIf
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz o tratamento para as Financiadores                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCont := 1

			If Empty(aAux[nX][4]) .OR. (If (lMVRest,Empty(aAux[nX][4][4]),.T.)) //Se o numero do cartao estiver em branco
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A tela de solicitaçaõ de ADM não poderá ser exibida nos seg. casos:    ³
			//³1. TEF Discado, pois utilizamos esta inf. para chamar o software da ADM³
			//³2. Múltiplas Transações, pois utilizamos a informação dos dígitos      ³
			//³3. lUsaTEF estiver falso, ele solicita o número para gravação          ³
			//³4. Se o parâmetro LJSLFIN estiver como verdadeiro                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    lCheckParc       := (AllTrim(aAux[nX][3]) $ cMV_PRXPARC)
				If !GetNewPar("MV_LJSLFIN", .T.) .AND. !SuperGetMV("MV_TEFMULT") .AND. cTipTef <> TEF_DISCADO

					aDadosAdm[1][1] := aAux[nX][2]
					aDadosAdm[1][2] := aAux[nX][1]
					aDadosAdm[1][3] := StrZero(nX,2,0)
					aDadosAdm[1][5] := ""
					aDadosAdm[1][6] := lCheckParc
					aAux[nX][4]     := aClone(aDadosAdm[1])
					nx++

				Else

					lBotaoOk := .F.
					aDadosAdm[1][1] := aAux[nX][2]
					aDadosAdm[1][2] := aAux[nX][1]
					aDadosAdm[1][3] := StrZero(nX,2,0)
					If lMv_LjRest
						If FindFunction("FTVDRestAtuAdm")
							FTVDRestAtuAdm( @aDadosAdm , nTamL4_NUM , aAux , nX   )
						EndIf
					EndIf
					
					aDadosAdm[1][6] := lCheckParc
					
					DEFINE MSDIALOG oDlgAdm FROM 12, 20 TO If( lControlaVale, 33, 27 ), 60 TITLE STR0065 OF oDlgVA 	//"Financiadora"
					
					@ 00.3 , 01 TO 7,18.9 OF oDlgAdm
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Valor do t¡tulo:³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					@ 01.0, 02.0 SAY STR0066 SIZE 10,1 FONT aFontes[1] OF oDlgAdm  //"Valor do título:"
					@ 01.0, 11.0 SAY aDadosAdm[2][1] VAR aDadosAdm[1][1] SIZE 7,1 PICTURE PesqPict("SL1","L1_VLRTOT") RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Data do Vencimento:³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					@ 02.0, 02.0 SAY STR0067 SIZE 10,1 FONT aFontes[1] OF oDlgAdm //"Data do Vencimento:"
					@ 02.0, 10.0 SAY aDadosAdm[2][2] VAR aDadosAdm[1][2] SIZE 8,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
					//ÚÄÄÄÄÄÄÄÄÄ¿
					//³ Parcela:³
					//ÀÄÄÄÄÄÄÄÄÄÙ
					@ 02.0, 14.0 SAY STR0068 SIZE 5,1 FONT aFontes[1] OF oDlgAdm //"Parcela:"
					@ 02.0, 17.2 SAY aDadosAdm[2][3] VAR aDadosAdm[1][3] SIZE 1,1 RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
						
					If ! lUsaTef
						//ÚÄÄÄÄÄÄÄ¿
						//³Número:³
						//ÀÄÄÄÄÄÄÄÙ
						@ 03.0, 02.0 SAY STR0069 OF oDlgAdm //"Número:"
						@ 37.0, 60.5 MSGET aDadosAdm[2][4] VAR aDadosAdm[1][4] RIGHT SIZE 62,10 PIXEL OF oDlgAdm
					      aDadosAdm[2][4]:cSx1Hlp:="L4_ADMINIS"						
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Administradora:³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					@ 04.0, 02.0 SAY STR0070 OF oDlgAdm //"Administradora:"
					@ 04.0, 07.5 MSCOMBOBOX aDadosAdm[2][5] VAR aDadosAdm[1][5] ITEMS aAdminist SIZE 80,40 OF oDlgAdm
					aDadosAdm[2][5]:cSx1Hlp:="L4_ADMINIS"						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Controle do bChange da administradora financeira. Valida se existe controle de   ³
					//³ vale-compras para habilitar ou desabilitar os controles ou o action do botao Ok  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aDadosAdm[2][5]:bChange := { || If( FTVD_VldAdm( Substr( aDadosAdm[1][5], 1, nTamAE_COD ) ),;
					      								( oBt1:bAction:=bActionBt1, If(oGetDad <> NIL,(oGetDad:oBrowse:lVisibleControl := .T.,oGetDad:Refresh()),.F.) ),;
					      								( oBt1:bAction:=bActionBt2, If(oGetDad <> NIL,(oGetDad:oBrowse:lVisibleControl := .F.,oGetDad:Refresh()),.F.) )) }
					

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Utiliza nas próximas parcelas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					@ 67.0, 15.0 CHECKBOX aDadosAdm[2][6] VAR aDadosAdm[1][6] PROMPT STR0046 SIZE 90,7 PIXEL ; //"Utiliza nas próximas parcelas"
					                                       WHEN (nVezes>1) ON CHANGE FTVD01BPAR(aDadosAdm,@oBt1) OF oDlgAdm
					If lUsaTef .AND. SuperGetMV("MV_TEFMULT")
						@ 82, 15 SAY STR0071 SIZE 100, 10 OF oDlgAdm PIXEL  //"Informe os 4 últimos dígitos do cartão:"
						@ 82, 115 MSGET aDadosAdm[2][7] VAR aDadosAdm[1][7] RIGHT SIZE 10,08 PIXEL WHEN !aDadosAdm[1][6] OF oDlgAdm 
						aDadosAdm[2][7]:cSx1Hlp:="LJ701FCAR" 
					EndIf	
					
	        		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Vale Compra - Se o cliente utiliza campanha de fidelizacao e a                   ³
					//³forma de pagamento for VA, o Sistem assume que o pagamento                        ³
					//³e vale compra e solicita o numero do vale compra                                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lControlaVale
						aHeaderMAV := {}
						aColsMAV   := {}	   
						
						Aadd(aHeaderMAV,{RTrim(RetTitle("MAV_CODIGO")),"MAV_CODIGO","@!",;   //"Codigo"
										15,0,"FTVDPesqVale()",Nil,"C","",,,,,".F.",,,,})
										
						Aadd(aHeaderMAV,{RTrim(RetTitle("MAV_VALOR")),"MAV_VALOR","@E 9,999,999.99",;   //"VALOR"
										15,0,"",Nil,"N","","V",,,,".F.",,,,})
		
						nUsado := Len(aHeaderMAV)
						aColsMAV := Array( 1 , (nUsado+1) )
						aColsMAV[1,nUsado+1] := .F.
						For nCntFor := 1 To nUsado
							aColsMAV[1,nCntFor] := CriaVar(aHeaderMAV[nCntFor,2],.T.)
						Next nCntFor
		                
						oGetDad := MsNewGetDados():New(87,08,140,150,;
													GD_INSERT + GD_DELETE + GD_UPDATE,;
													"AllwaysTrue",;
													"AllwaysTrue"	,;
													Nil,;
													{"MAV_CODIGO"}  ,;
													NIL				,;
													999				,;
													NIL				,;
													NIL				,;
													NIL				,;
													oDlgAdm			,;
													aHeaderMAV		,;
													aColsMAV )   

						oGetDad:oBrowse:lVisibleControl:= FTVD_VldAdm( Substr( aDadosAdm[1][5], 1, nTamAE_COD ) )
						oGetDad:Refresh()
						

					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Define o bloco de codigo da acao do botao OK quando houver controle  ³
					//³ de vale-compras                                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					bActionBt1 := { || (   lBotaoOk := FTVDCtrVale(oGetDad:aCols),;
											If(lBotaoOk, aVales:=oGetDad:aCols, Nil),;				
											If(lBotaoOk, oDlgAdm:End(),Nil) ) }
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Define o bloco de codigo da acao do botao OK quando nao houver       ³
					//³ controle de vale-compras                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					bActionBt2 := { || ( lBotaoOk := .T., oDlgAdm:End() ) }
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Define o botao Ok dependendo do controle de vale-compras             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lControlaVale
						DEFINE SBUTTON oBt1 FROM 145, 088 TYPE 1 ENABLE OF oDlgAdm
						oBt1:bAction := bActionBt1
					Else	
						DEFINE SBUTTON oBt1 FROM 100, 088 TYPE 1 ENABLE OF oDlgAdm
						oBt1:bAction := bActionBt2
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Define o botao de cancelamento                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                          
					DEFINE SBUTTON oBt2 FROM If( lControlaVale, 145, 100 ),121.1 TYPE 2 ACTION (lCancela := .T.,oDlgAdm:End()) ENABLE OF oDlgAdm

					ACTIVATE MSDIALOG oDlgAdm CENTERED
					
					If !lCancela .AND. lBotaoOk
						If aDadosAdm[1][6]
							For nCont := nX to Len(aAux)
								If AllTrim(aAux[nCont][3]) == AllTrim(aAux[nX][3])
									aAux[nCont][4] := aClone(aDadosAdm[1])
								EndIf
							Next nCont
							aDadosAdm[2][4] := Space(nTamL4_NUM)
						Else
							aAux[nX][4] := aClone(aDadosAdm[1])
						EndIf
						nX ++ 
					EndIf
				EndIf
			Else
				nX ++
			EndIf
		Else
			nX ++
		EndIf
	Else
		nX ++	
	EndIf
End

If lJob 
	DbSelectArea("SAE")
	DbSetOrder(1)	// AE_FILIAL + AE_COD
	DbSeek( xFilial("SAE") )
	
	While SAE->AE_FILIAL == xFilial("SAE") .AND. !Eof()
		If !(SAE->AE_TIPO $ MVCHEQUE .OR. IsMoney(SAE->AE_TIPO))
		    If SX5->(DbSeek(xFilial("SX5")+"24"+SAE->AE_TIPO))
		    	aAdd( aBkpAdmFin, { SAE->AE_TIPO, SAE->AE_DESC, SAE->AE_COD } )
			EndIf
		EndIf
		SAE->(DbSkip())
	End
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o tratamento para a digitação da FINANCIADORA com os dados sintetizados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lVisuSint
	nX := 1
	While nX <= Len(aPgtosSint) .AND. !lCancela .AND. !lLayAway
	   
					
		If !Empty(aPgtosSint[nX][1]) .AND. !IsMoney(AllTrim(aPgtosSint[nX][1])) .AND. Trim(aPgtosSint[nX][1]) <> Trim(MVCHEQUE) .AND. Empty(aPgtosSint[nX][6])
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta o array aAdminist que vai ser usado pelo combo box das       ³
			//³ administradoras                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAdminist := {}
			aEval( aBkpAdmFin, {|x| IF( AllTrim(x[1])==AllTrim(aPgtosSint[nX][1]),aAdd(aAdminist, x[3] + " - " + Capital(x[2])),Nil) } )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Identifica se alguma das administradoras controla vale compras        ³
			//³ (AE_VCOMPRA = SIM). Se afirmativo, habilita a tela para a digitacao   ³
			//³ dos vales-compras, caso negativo, mantem a tela so' com a ADM.        ³
			//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
			//³ IMPORTANTE: So faz este controle caso o parametro MV_LJUSAFD esteja   ³
			//³ ativo e se existir o campo AE_VCOMPRA                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsafd .AND. SAE->( FieldPos( "AE_VCOMPRA" ) ) > 0
				lControlaVale := .F.	// Define lControlaVale como falso por DEFAULT
				nZ := 1					// Inicializa o contador do looping
				While nZ <= Len( aAdminist ) .AND. !lControlaVale
					cCodAdmin := PadR( Substr(aAdminist[nZ],1,3), nTamAE_COD )
					If Posicione( "SAE", 1, xFilial("SAE") + cCodAdmin, "SAE->AE_VCOMPRA" ) == "1"
						lControlaVale := .T.
					EndIf
					nZ ++
				End
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A tela de solicitaçaõ de ADM não poderá ser exibida nos seg. casos:    ³
			//³1. TEF Discado, pois utilizamos esta inf. para chamar o software da ADM³
			//³2. lUsaTEF estiver falso, ele solicita o número para gravação          ³
			//³3. Se o parâmetro LJSLFIN estiver como verdadeiro                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lCheckParc  := (AllTrim(aPgtosSint[nX][1]) $ cMV_PRXPARC)
			If lUsaTef .AND. cTipTef <> TEF_DISCADO .AND. !GetNewPar("MV_LJSLFIN", .T.)
				
				aDadosAdm[1][1] 	:= aPgtosSint[nX][3] 				//Valor
				aDadosAdm[1][2] 	:= aPgtosSint[nX][5] 				//Data
				aDadosAdm[1][3] 	:= StrZero(aPgtosSint[nX][2],2,0) 	//Parcela
				aDadosAdm[1][5] 	:= ""								//Administradora
				aDadosAdm[1][6] 	:= lCheckParc						//Utiliza nas próximas parcelas
				aDadosAdm[1][7] 	:= AllTrim(aPgtosSint[nX][4])		//Sequencia para controle das multiplas transacoes
				aPgtosSint[nX][6]	:= aClone(aDadosAdm[1])				//Dados da Adm
				nx++
				
			ElseIf Len(aAdminist) > 0
	
				nCont := 1
				lBotaoOk := .F.
				
				aDadosAdm[1][1] 	:= aPgtosSint[nX][3]
				aDadosAdm[1][2] 	:= aPgtosSint[nX][5]
				aDadosAdm[1][3] 	:= StrZero(aPgtosSint[nX][2],2,0)
				aDadosAdm[1][6] 	:= lCheckParc						//Utiliza nas próximas parcelas				
				aDadosAdm[1][7] 	:= AllTrim(aPgtosSint[nX][4])
				
				If (lMVTELAFIN .OR. lControlaVale .OR. aPgtosSint[nX][1] $ cFormVale) .OR. (lR5 .AND. Empty(aAux[nX][4])) 
					// Para Argentina a forma DC e tratada como conta corrente
					// por isso nao solicitamos a administradora financeira
					If cPaisLoc <> "ARG" .OR. ( cPaisLoc == "ARG" .AND. aPgtosSint[nX][1] <> "DC" )
						If !lJob
							FTVDTelaFin(	lControlaVale	, oDlgAdm	 	, @aDadosAdm	, aFontes		, ;
										lUsaTef			, nTamAE_COD 	, @oGetDad		, @bActionBt1	, ;
										@bActionBt2		, @aHeaderMAV	, @aColsMAV		, @lBotaoOK		, ;
										oBt1			, oBt2			, aAdminist 	, @lCancela		, ;
										aVales	)
						Else
							lCancela := .F.
							lBotaoOk := .T.					
						Endif 
					Else 
						lCancela := .F.
						lBotaoOk := .T.
					EndIf			
				Else
					lCancela := .F.
					lBotaoOk := .T.
				EndIf	
				
				If !lCancela .AND. lBotaoOk
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Gravando a sequencia como dígígito do cartão, antigamente era digitado³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aDadosAdm[1][6]
						For nCont := nX To Len(aPgtosSint)
							If AllTrim(aPgtosSint[nCont][1]) == AllTrim(aPgtosSint[nX][1])
								aDadosAdm[1][7] := AllTrim(aPgtosSint[nCont][4]) 
								aPgtosSint[nCont][6] := aClone(aDadosAdm[1])
							EndIf
						Next nCont
						aDadosAdm[2][4] := Space(nTamL4_NUM)
					Else
						aDadosAdm[1][7]   := AllTrim(aPgtosSint[nX][4]) 
						aPgtosSint[nX][6] := aClone(aDadosAdm[1])
					EndIf
					nX ++
				EndIf
			Else
			   cDescri := AllTrim(Tabela("24",AllTrim(aPgtosSint[nX][1]),.F.))
			   //"Não há nenhuma Administradora Financeira cadastrada para a forma de pagamento "		
				If Type("lAutoExec") <> "L" .OR. !lAutoExec     
					MsgStop(STR0112+cDescri)
				Else
					ConOut(STR0112+cDescri)
				EndIf			   
			   lCancela  := .T.	
			EndIf
		Else
			nX ++
		EndIf
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se os cheques informados jah existem na base de dados         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


cMens := ""
If !lCancela .AND. lBotaoOk
	For nX := 1 to Len( aAux )
		If AllTrim(aAux[nX][3]) == AllTrim(MVCHEQUE)
			If Valtype( aAux[nX][4] ) == "A" .AND. Len( aAux[nX][4] ) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ FILIAL + BANC0 + AGENCIA + CONTA + NUM³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SEF->(DbSetOrder(1))
				If SEF->(DbSeek( xFilial("SEF")+aAux[nX][4][4]+aAux[nX][4][5]+aAux[nX][4][6]+aAux[nX][4][7] ))
					cMens += STR0097 + AllTrim(aAux[nX][4][4]) + "' "		//"Banco: '"
					cMens += STR0098 + AllTrim(aAux[nX][4][5]) + "' "		//"Agencia: '"
					cMens += STR0099 + AllTrim(aAux[nX][4][6]) + "' "		//"Conta: '"
					cMens += STR0100 + AllTrim(aAux[nX][4][7]) + "' "		//"Número: '"
					cMens += CRLF
				EndIf
			EndIf
		EndIf
	Next nX
EndIf

If !Empty( cMens )
	If (Type("lAutoExec") == "L" .AND. lAutoExec) .Or. ((Type("lAutoExec") <> "L" .OR. !lAutoExec) .And. MsgYesNo( STR0101 + CRLF + cMens ))  //"Os cheques abaixo já estão gravados na base de dados, deseja corrigir as informações ?"
		aEval( aAux, { |x| If( AllTrim(x[3])==AllTrim(MVCHEQUE), (x[4]:={}),Nil) } )
		lCancela := .T.
	EndIf 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimenta o array aPgtos com os dados do cheque ou da financeira        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lCancela .AND. lBotaoOk
	If !lVisuSint
		For nX := 1 to Len(aAux)
			If !IsMoney(aAux[nX][3])
				aPgtos[aAux[nX][5]][4] := aClone( aAux[nX][4] )
			EndIf
		Next nX
	Else
		For nX := 1 to Len(aAux)
			If Trim(aAux[nX][3]) == Trim(MVCHEQUE)
				aPgtos[aAux[nX][5]][4] := aClone( aAux[nX][4] )
			Else
				nPos := Ascan(aPgtosSint, { |x| ( AllTrim(x[1]) == AllTrim(aAux[nX][3]) .AND. AllTrim(x[4]) == AllTrim(aAux[nX][8]) ) })
				If nPos > 0 .OR. (lR5 .AND. Empty(aAux[nX][4])) 
					aPgtos[aAux[nX][5]][4] := aClone( aPgtosSint[nPos][6] )
				ElseIf (!(AllTrim(aAux[1][3]) == "FI") .AND. Empty(aAux[nX][4]))  
					aPgtos[aAux[nX][5]][4] := {}
				EndIf				
			EndIf
		Next nX
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para validacao das informacoes digitadas de CC/CD/CH  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFTVD7021
	lCancela := ExecBlock("FTVD7021",.F.,.F.,{lCancela, nTipo})
	If Valtype(	lCancela) == "L"
		If lCancela  
			For nF := 1 To Len(aPgtos)
				If AllTrim(UPPER(aPgtos[nF][3]))== "CH"
					aPgtos[nF][4] := {}
				EndIf
			Next nF
		EndIf
	Else
		lCancela := .F.
	EndIF
EndIf

If !lJob

	aAdmFinanc := aClone(aBkpAdmFin)

EndIf

Return !lCancela

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCtrValeºAutor  ³ Vendas Clientes    º Data ³  05/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a verificacao do(s) vale(s) compra(s) digitado         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aGdados: Recebe a Get dados com os vales compras digitados º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Function FTVDCtrVale( aGdados )
Local lRet 			:= .T.				//Retorno da funcao
Local nTotVale		:= 0   				//Total de Vale Informado no aPagtos
Local nTotValeDig   := 0       			//Total de Vale-Compra digitado
Local nTotVen		:= 0				//Total da Venda
Local nX			:= 0             	//Contador

	                                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Soma o total de vale-compra informado na tela de pagamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:= 1 to Len( aPgtos )	
	nTotVen	+= aPgtos[nX][2]	   
	If aPgtos[nX][3] =="VA"
		nTotVale += aPgtos[nX][2]
	EndIf
Next nX	                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a somatoria dos Vale-Compras informados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:= 1 to Len( aGdados )   
	If !aGdados[nX][Len(aGdados[nx])]
		nTotValeDig += aGdados[nX][2]
	EndIf
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao permitir o fechamento da venda se o total de vales digitados,³
//³for menor que o total  informado na tela de pagamento.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nTotVale > nTotValeDig
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		Aviso(STR0006, STR0146 , { STR0003 } )  //"Forma Pagto","Valor de Vale-Compra menor que o informado na condição de pagamento.", "OK"
	Else
		ConOut(STR0146)
	EndIf
	lRet:= .F.
Else                         
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a diferenca entre o pagamento com vale-compra e³
	//³o total da compra esta dentro da diferenca permitida.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := Crd240TvendXTvale(aGdados, nTotVen, nTotValeDig )
EndIf

Return lRet           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDPesqValeºAutor  ³ Vendas Clientes    º Data ³ 06/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o codigo do vale ja foi digitado               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPesqVale()

Local nX		:= 0
Local lRet		:= .T.
Local cCodVale	:= M->MAV_CODIGO 	
Local nValor	:= 0                                                     
Local dValidade                                                   
Local oWs



If nModulo == 23

	oWs := WSFRTCRDPSVPG():New()
	oWs :_URL := "http://"+AllTrim(FTVDGetStation("WSSRV"))+"/FRTCRDPSVPG.apw"
																
	
	oWs:CrdPSVcPg(cCodVale) //"Executando consulta na retaguarda"
	lRet := oWs:OWSCrdPSVcPgRESULT:OWSLSVC[1]:lRet

	If lRet
		aCols[n,2] 	:=	oWs:OWSCrdPSVcPgRESULT:OWSLSVC[1]:nValor
	EndIf

Else
For nX:= 1 to Len( aCols )
	
	If aCols[nX][1] == cCodVale
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso(STR0113, STR0114 , {"OK"} ) //"Nro Vale Compra"/"Numero ja ditado. Informe outro numero."
		Else
			ConOut(STR0114)
		EndIf		
		lRet := .F.
		Exit
	EndIf
Next nX

If lRet
	lRet := Crd240ValidUsoVale( cCodVale, "2", @nValor, @dValidade )
	If lRet
		aCols[n,2] := nValor  
		If MAV->( FieldPos( "MAV_DTVALI" ) ) > 0
			 aCols[n,3]:= dValidade
		EndIf	
	EndIf
	
EndIf
EndIf	

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCondNegºAutor ³ Vendas Clientes    º Data ³  17/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Chamada do botao de condicao negociada                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Painel da condicao negociada(objeto)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCondNeg(oPanCondNeg)
Local lFTVD7004		:= ExistBlock("FTVD7004")
Local aRet 			:= {}
Local nX			:= 0
Local nVlrAux 		:= 0
Local nVlrParcelas	:= 0
Local cFTVD7015

If ExistBlock("FTVD7015")
	cFTVD7015 := ExecBlock("FTVD7015", .F., .F., {lRecebe,"CN"})
	If !(Empty(cFTVD7015) .OR. 'CN' $ cFTVD7015)
		Return(NIL)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o ponto de entrada, caso contrario chama a rotina   ³
//³padrao da condicao negociada                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrAux := FTVDT_Total( 2 )
If lFTVD7004
	aRet := ExecBlock('FTVD7004',.F.,.F.)
	If ValType( aRet ) == "A"
		If Len(aRet) > 0 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Zera o array aPgtos para gravar o novo calculo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aPgtos := {} 
			For nX := 1 to Len(aRet)
				If Len(aRet[nX]) > 3 .AND. ValType(aRet[nX][4]) == "A" .AND. (Len(aRet[nX][4]) == 7 .OR. Len(aRet[nX][4]) == 12)
					aAdd( aPgtos, { aRet[nX][1], aRet[nX][2], aRet[nX][3], aRet[nX][4], NIL, If(cPaisLoc <>" BRA", nMoedaCor, NIL),;
					                If(cPaisLoc <> "BRA", aRet[nX][1], NIL), If(lVisuSint, SL4->L4_FORMAID, Space(01)) } )
				Else
					aAdd( aPgtos, { aRet[nX][1], aRet[nX][2], aRet[nX][3], {}, NIL, If(cPaisLoc <> "BRA", nMoedaCor, NIL),;
				                	If(cPaisLoc <> "BRA", aRet[nX][1], NIL),If(lVisuSint, SL4->L4_FORMAID, Space(01)) } )
				EndIf
				nVlrParcelas += aRet[nX][2]
			Next nX
			If lVisuSint
				aPgtosSint := FTVDMoPgt(aPgtos)
				oPgtosSint:SetArray( aPgtosSint )
				oPgtosSint:Refresh()
			EndIf
			oPgtos:SetArray( aPgtos )
			oPgtos:Refresh()
			FTVDT_Total( 2, If(nVlrParcelas>nVlrAux,nVlrParcelas,nVlrAux) )
			
			FTVDAjustaTroco()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta os valores de PIS/COFINS caso Haja                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FTVDPisCof()			
		EndIf
	EndIf		
Else
	If FTVDProfile(9) .AND. VerSenha(46)
		oPanCondNeg:Show()
		oPanCondNeg:lReadOnly := .F.
	Else
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgStop(STR0072) //'Caixa não autorizado.'
		Else
			ConOut(STR0072) //'Caixa não autorizado.'
		EndIf		
	EndIf	
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7AjustaTºAutor  ³ Vendas Clientes    º Data ³  17/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o ajuste do troco e do valor das parcelas na tela       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpL1 - Determina que a função esta sendo chamada da rotina º±±
±±º          ³        de gravacao do orçamento. Nesse caso para localiza- º±±
±±º          ³        coes eh necessário realizar um tratamento diferen-  º±±
±±º          ³        ciado para o troco.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAjustaTroco(lGrvOrc)
Local nVlrParcelas	:= nNCCUsada        	// Valor das Pacelas
Local nVlrTotal     := FTVDT_Total(2)		// Valor Total 
Local nVlrTroco		:= 0					// Valor do troco
Local nI            := 0					// Variavel contador de loop
Local lTrocoPad     := .T.					// Variavel logica de troco

DEFAULT lGrvOrc := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o ajuste das variaveis de total das parcelas e troco considerando a NCC Usada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc == "BRA"
   aEval( aPgtos, {|x| nVlrParcelas+=x[2] })
Else 
   aEval( aPgtos, {|x| nVlrParcelas+=Round(xMoeda(x[2],x[_MOEDA],nMoedaCor,dDatabase,nDecimais+1,,nTxMoeda),nDecimais)})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Determina que o orçamento esta sendo gravado. O troco nao deve ser recalculado...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SuperGetMV("MV_LJTRLOC")
		If !lGrvOrc          
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o Array para o calculo do troco...³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nVlrParcelas > FTVDT_Total(2))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Valida se o objeto ja existe.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(oLBBaixa) == "O"	
					oLBBaixa:Show()
					oPgtos:nHeight := (_nHeight-70)
					CalcValTrc(FTVDT_Total(2),aPgtos, cSimbCheq , @aMoedas,;
							   @aTroco      ,4     , nNCCUsada )
				EndIf
			Else
				If (Type("oLBBaixa") == "O") .AND. (oLBBaixa:lVisible)
					oLBBaixa:Hide()
					oPgtos:nHeight := _nHeight
				EndIf
			EndIf
		Else
			For nI := 1 To Len(aMoedas)
				If aMoedas[nI][03] <> 0
					lTrocoPad := .F.
					Exit
				EndIf						
			Next nI
		EndIf
	EndIf
EndIf  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe acrescimo e se não faz parte do valor total ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aAcrescimo) > 0
	If aAcrescimo[1] >= 0     
		If nVlrTotal < nVlrParcelas
			 nVlrTotal := nVlrTotal + aAcrescimo[1] 
		EndIf	 
	EndIf
EndIf		 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona o valor do frete no total                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If M->LQ_TPFRET == "2" .AND. MaFisFound("NF") .AND. cPaisLoc == "BRA" .AND. lCalcFrete  // FOB
	nVlrTotal += FTVDCalcFrete() + FTVDVlrIcmsSol()
	lCalcFrete := .F. //Seta a variavel para .F. para que nao seja somado novamente o valor do frete no valor total
EndIf

If nVlrParcelas >= nVlrTotal .AND. lTrocoPad
	nVlrTroco 	:= ( nVlrParcelas - nVlrTotal )
EndIf

FTVDT_Troco( 2, nVlrTroco )
FTVDT_TotPar( 2, nVlrParcelas )

Return nVlrTroco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDPisCofºAutor  ³ Vendas Clientes    º Data ³ 11/05/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz o ajuste dos valores de PIS/COFINS para os totalizadoresº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDPisCof()

Local nVlrParcelas	:= 0 															// Valor Total das parcelas
Local nVlrTotal     := FTVDT_Total( 2 )                 								// Valor Total
Local nPosValISS	:= aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_VALISS" })	// Posicao do elemento LR_VALISS no array acolsdet
Local nPosTES		:= aScan(aHeaderDet, { |x| AllTrim(x[02]) == "LR_TES" })		// Posicao do elemento LR_TES no array acolsdet
Local nSumValISS	:= 0 															// Acumula o total do ISS contido no acolsdet na posicao LR_VALICM
Local nX  			:= 0															// Contador para o Loop que soma os registros com ISS

If MaFisFound()
	nVlrParcelas	:= FTVDT_TotPar(2)
Else
	For nX := 1 To Len(aColsDet)
		If !aColsDet[nX][Len(aColsDet[nX])]
			If Posicione("SF4", 1, xFilial("SF4") + PadR(aColsDet[nX][nPosTES], TamSx3("F4_CODIGO")[1]), "SF4->F4_ISS") == "S"	//Se for Servico
				nSumValISS += aColsDet[nX][nPosValISS]
			EndIf
		EndIf
	Next nX
	nVlrParcelas	:= FTVDT_TotPar(2) + If( LJ220AbISS(), nSumValISS, 0 )	
EndIf

// Verifico se o sistema possui valor de PIS/COFINS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Regra para o cAlculo do PIS/COFINS/CSLL                                            ³
//³=======================================                                            ³
//³O calculo podera ser realizado de duas formas:                                     ³
//³                                                                                   ³
//³1) Por Apuracao: Neste caso e` rodado no faturamento um programa                   ³
//³para fazer a apuracao dos impostos: L2_VALPS2,  L2_VALCF2 etc                      ³
//³Na venda o sistema verifica se a TES calcula PIS/COFINS/CSLL e alimenta            ³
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
If	SA1->A1_RECPIS  == "S" .OR. ;
	SA1->A1_RECCOFI == "S" .OR. ;
	SA1->A1_RECCSLL == "S" .OR. ;
	( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) )
   
	FTVDT_TotPar( 2, nVlrParcelas)

	If nVlrParcelas >= nVlrTotal
		FTVDT_Troco(  2, nVlrParcelas - nVlrTotal  )
	EndIf		
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSeleNCCºAutor  ³ Vendas Clientes    º Data ³  24/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a selecao das NCCs a serem usadas.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ FATA701 													  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSeleNCC()
Local oNCCWindow, oFntNCC, oFntNCCL				   			// Objetos de telas
Local oNCCUsada												// Objeto da NCC Usada
Local oNCC													// Objeto da NCC
Local oOk       := LoadBitmap( GetResources(), "LBOK" )		// Objeto do botao OK
Local oNo       := LoadBitmap( GetResources(), "LBNO" )		// Objeto do botao cancela
Local cCliente  := M->LQ_CLIENTE							// Cliente corrente
Local cLoja     := M->LQ_LOJA								// Loja corrente
Local nVlrParc	:= 0 										// Valor das parcelas
Local nSaldoNCC := 0										// Saldo da NCC
Local lFTVD7026   := (ExistBlock("FTVD7026"))					// Ponto de entrada para selecao de NCC
Local lLJ7038   := (ExistBlock("LJ7038"))					// Ponto de entrada para validar a tela de selecao de NCC
Local cMVCliPad := SuperGetMV("MV_CLIPAD") 					// Cliente padrao
Local cMVLojaPad:= SuperGetMV("MV_LOJAPAD")					// Loja Padrao
Local nNccUsaBkp:= If(nNCCUsada > 0,nNCCUsada , 0 )			// Guarda a Ncc que ja foi selecionada 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas de atalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys(.F.)

If Substr(SuperGetMV("MV_USACRED"),2,1) == "S"
	aNCCItens := {}
	nNCCUsada := 0
	If Len(aNCCItens) == 0
		If lFTVD7026
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Permite adcionar as NCC's conforme uma regra de negocio do ³
			//³cliente.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ExecBlock("FTVD7026", .F., .F.)
	    Else
	    	If (Alltrim(cMVLojaPad) + Alltrim(cMVCliPad)) <> (Alltrim(cLoja) + Alltrim(cCliente))
				SE1->(DbSetOrder(8))
				SE1->(DbSeek(xFilial("SE1")+cCliente+cLoja+"A",.T.))
				While ! SE1->(EOF()) .AND. SE1->E1_CLIENTE == cCliente .AND. SE1->E1_LOJA == cLoja .AND. SE1->E1_STATUS == "A"
					If SE1->E1_TIPO $ MV_CRNEG
					   If cPaisLoc == "BRA"
						  AAdd(aNCCItens, {.F., SE1->E1_SALDO, SE1->E1_NUM, SE1->E1_EMISSAO, SE1->(Recno()),;
						                   SE1->E1_SALDO, SuperGetMV("MV_MOEDA1"),;
						                   SE1->E1_MOEDA,SE1->E1_PREFIXO,SE1->E1_PARCELA,SE1->E1_TIPO})
					   Else 
					      nSaldoNCC  := Round(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,nMoedaCor,dDataBase,nDecimais+1,,nTxMoeda),nDecimais) 
						  AAdd(aNCCItens, {.F., nSaldoNCC, SE1->E1_NUM, SE1->E1_EMISSAO, SE1->(Recno()),;
						                   SE1->E1_SALDO, SuperGetMV("MV_MOEDA"+Str(SE1->E1_MOEDA,1)),;
										   SE1->E1_MOEDA,SE1->E1_PREFIXO,SE1->E1_PARCELA,SE1->E1_TIPO})
					   EndIf	  
					EndIf
					SE1->(dbSkip())
				End
			EndIf
		EndIf
		If Len(aNCCItens) > 0
			aNCCItens := aSort(aNCCItens,,,{|x,y| x[4]<y[4]})
		EndIf
		SE1->(DbSetOrder(1))
	EndIf

	If Len(aNCCItens) > 0 
		FTVDSelNCC(aNCCItens,"LOJ",NIL,nNCCUsada)
	Else
		nNCCUsada := 0
	EndIf
	FTVDAjustaTroco() 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a NCC escolhida anteriormente depois de dar (F7)(F7) nao foi selecionada novamente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nNccUsaBkp > 0 ) .AND. ( nNccUsaBkp <> nNCCUsada )
		lDesSelNCC	:= .T.	
	EndIf	
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita as teclas de atalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTVDSetKeys(.T.)

Return(NIL)
      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldCondºAutor  ³ Vendas Clientes    º Data ³  20/11/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do código da condicao de pagamento digitada       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701B                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldCond(cCond, 			cDescCondPg, 	oDescCondPg, 	oPgtos,;
					cAlterCond, 	nOpc, 			nVlrAcrsFi		)
					
Local lRet 			:= .T. 		   		//Retorno da funcao
Local bLostFocus 	:= {|| }
Local nVlrTot       := FTVDT_Total( 2 ) 	// Retorna o valor total da venda
Local lAltCond      := .F.				// Verifica se foi alterada a condicao de pagamento
	
DEFAULT nOpc 		:= 0
DEFAULT nVlrAcrsFi 	:= 0
DEFAULT cAlterCond	:= "   "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A variavel cCondSE4 foi criada para controlar a alteracao do objeto      ³
//³ oCondPg para saber quando ele foi realmente alterado ou quando so foi    ³
//³ passado o cursor sobre o campo.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static cCondSE4		:= ""  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se houve modificacoes no campo de condicao de pagamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCondSE4 <> ""
	lAltCond := (cCond <> cCondSE4)	
EndIf

If lAltCond
	nVlrAcrsFi := 0
EndIf

cAlterCond := cCond

If cCondSE4 == cCond 
	bLostFocus := { ||  }
Else
	bLostFocus := { || ( If(!Empty(cCond),cDescCondPg := SE4->E4_DESCRI,Nil), oDescCondPg:Refresh(), M->LQ_TIPOJUR := 0,;
						FTVDCondPg( 2, cCond, Nil, Nil, Nil, Nil, Nil, Nil, nOpc, Nil,.T.,lAltCond, @nVlrAcrsFi),; 
						If(lVisuSint,oPgtosSint:SetFocus(),oPgtos:SetFocus()) ) }
	cCondSE4 := cCond
EndIf

If !Empty(cCond)
	If !Empty( Trim(SL1->L1_FILRES+SL1->L1_ORCRES) ) .AND. cCond <> SL1->L1_CONDPG
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			Aviso( STR0001, STR0002,{STR0003} ) //'Atenção'###'Não é permitida a alteração das formas de pagamento de um orçamento gerado com reserva.'###'Ok'
		Else
			ConOut(STR0002)
		EndIf		
		lRet := .F.
	EndIf
EndIf               

If lRet
	SE4->(DbSetOrder(1))
	SE4->(DbSeek(xFilial("SE4")+cCond))
	Do Case
		Case nVlrTot > SE4->E4_SUPER .AND. SE4->E4_SUPER <> 0
			Help(" ","1","LJLIMSUPER")
			lRet := .F.
		Case nVlrTot < SE4->E4_INFER .AND. SE4->E4_INFER <> 0
			Help(" ","1","LJLIMINFER")
			lRet := .F.	
    OtherWise
		Eval( bLostFocus )
		cDescCondPg := Posicione("SE4",1,xFilial("SE4")+M->LQ_CONDPG,"SE4->E4_DESCRI")
		If oDescCondPg <> Nil
	    	oDescCondPg:Refresh()    
	 	EndIf
    EndCase
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7TitBotoºAutor  ³ Vendas Clientes    º Data ³  21/11/2002 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Prepara os titulos dos botoes da tela de forma de pagamento º±±
±±º          ³e define tambem suas teclas de atalho                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701B - Montagem da tela de forma de pagamento           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDTitBotoes(aFormPgtos, aTecAtalho, nPos)
Local cRet    := ""											//Retorno da Funcao
Local cTitulo := AllTrim(Capital(aFormPgtos[nPos][2]))		//Titulo do Botao
Local nX      := 0                                  		//Var. Auxiliar
Local cLetra  := ""                                 		//Letra que sera utilizada na tecla

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Na primeira vez, pega a primeira letra e coloca a tecla de atalho      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( aTecAtalho )
	cRet := "&" + cTitulo
	AAdd(aTecAtalho,SubStr(Upper(cTitulo),1,1))
Else  
	cRet := cTitulo
	For nX := 1 to Len(cTitulo)
		cLetra := SubStr(cTitulo,nX,1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se a letra selecionada nao possui atalho, utilizo e guardo para o proximo atalho³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aScan(aTecAtalho,Upper(cLetra)) == 0
			If nX == 1
				cRet := "&" + cTitulo
			Else
				cRet := SubStr(cTitulo,1,AT(cLetra,cTitulo)-1) + "&" + SubStr(cTitulo,AT(cLetra,cTitulo))
			EndIf

			AAdd(aTecAtalho,Upper(cLetra))
			Exit
		EndIf
	Next nX
EndIf

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVD01BPAR    ³ Autor ³ Vendas Clientes  ³ Data ³ 17/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seta o foco para o Get dos Ultimos 4 digitos do cartao qdo ³±±
±±³          ³ desabilitdo o CHECKBOX                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVD01BPAR()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Array aDadosAdm ( Veja definicao no inicio do fonte³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Sigaloja - Venda Assistida                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVD01BPAR(aDadosAdm, oBt1)
If lUsaTef .AND. SuperGetMV("MV_TEFMULT")
   If !aDadosAdm[1][6]
       aDadosAdm[2][7]:SetFocus()
   Else
       oBt1:SetFocus()
       aDadosAdm[2][7]:Disable()
       aDadosAdm[2][7]:Refresh()
   EndIf 
EndIf
Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7RecalImºAutor  ³ Vendas Clientes    º Data ³  08/01/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que recalcula os impostos variaveis(Localizacoes)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - Item do array aColsDet que deve ser atualizado     º±±
±±º          ³ ExpN2 - Tipo de operacao que esta sendo realizada:         º±±
±±º          ³         1 - Troca de Cliente/Loja                          º±±
±±º          ³         2 - Alteracao do TES ou qualquer campo que necessi-º±±
±±º          ³             te recalculo dos impostos                      º±±
±±º          ³         3 - Inclusao de um novo item na venda              º±±
±±º          ³         4 - Exclusao de um Item                            º±±
±±º          ³         5 - Desmarca a delecao de Item                     º±±
±±º          ³ ExpC3 - Item que deve ser informado na função MaFisAlt.    º±±
±±º          ³         Ex: "IT_TES"                                       º±±
±±º          ³ ExpX4 - Conteudo do campo indicado no parametro ExpC3 para º±±
±±º          ³         a funcao MaFisAlt()                                º±±
±±º          ³ ExpC5 - TES antigo, para o caso de alteracao de TES        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                           
Function FTVDRecalImp( nItem  , nTipOper  , cItRecal  , xConteudo,;
					  cTesOri, nVlrItDesc, lPrimItem )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nItem 	=> Item do array aColsDet que deve ser atualizado                               ³
//³ nTipOper	=> Tipo de operacao que esta sendo realizada:                               ³
//³              1 - Troca de Cliente/Loja ou Recalculo total dos impostos                  ³
//³              2 - Alteracao do TES ou qualquer campo que necessite recalculo dos impostos³
//³              3 - Inclusao de um novo item na venda                                      ³
//³              4 - Exclusao de um Item                                                    ³
//³              5 - Desmarca a delecao de Item                                             ³
//³              6 - Desconto Total na Venda                                                ³
//³ cItRecal => Item que deve ser informado na função MaFisAlt. Ex: "IT_TES"                ³
//³ xConteudo => Conteudo do campo alterado                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static nAuxTotal := 0	// Variavel auxiliar que armazena o total da venda

Local nX         := 0  	// Variavel Contador
Local cIndImp    := ""	// Indice do imposto variavel
Local nLin       := 0  	// Posicao do campo de imposto variavel
Local aDadosImps := {}	// Array com informacoes sobre os impostos variaveis referentes a um TES
Local nValBase   := 0	// Base do Imposto Variavel
Local nValImp    := 0	// Valor do Imposto Variavel
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDtTes	 := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})				// Posicao do Codigo do TES
Local cMsg       := ""  // Mensagem com o total dos impostos discriminados e incluidos
Local lItemOk	 := .T.	// Identifica se o item pode ser calculado (nao esta excluido)

DEFAULT cItRecal	:= "IT_TES"
DEFAULT xConteudo	:= If(nItem <= Len(aColsDet),aColsDet[nItem][nPosDtTes],"")
DEFAULT cTesOri		:= ""	// Tes antigo, para o recalculo de impostos quando houver troca de TES
DEFAULT nVlrItDesc	:= 0
DEFAULT lPrimItem	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o array aColsDet esteja vazio ou o campo do codigo do produto esteja em branco nao é necessario³
//³realizar o calculo dos impostos variaveis...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nItem > Len(aColsDet) .OR. Empty(aCols[nItem][nPosProd])
	Return( .F. )
EndIf

If nTipOper == 1

	If nItem == 1 .OR. lPrimItem
		aTotImpsV := {}
		nAuxTotal := 0
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o item atual esta deletado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lItemOk	:= !MaFisRet( nItem, "IT_DELETED" )
    If lItemOk
		nAuxTotal += MaFisRet( nItem, "IT_TOTAL" )
	EndIf

	FTVDT_Subtotal( 2, nAuxTotal )
	FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
	FTVDZeraPgtos()
	aDesconto := { 0, 0, 0 }

	If lItemOk
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acerta array com o total dos Impostos Variaveis...³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FTVDTotImpsV(nItem,nTipOper)

		cMsg := STR0082+TransForm(FTVDT_ImpsV("3",2),PesqPict("SLR","LR_VALIMP1",,nMoedaCor))+Space(10)+; //"Total Impostos Incluidos "
	            STR0083+TransForm(A410Arred(FTVDT_ImpsV("1",2),"L1_VALIMP1"),PesqPict("SLR","LR_VALIMP1",,nMoedaCor))	           //"Total Impostos Discriminados"
	
		If aDadosJur[1] > 0
			cMsg := cMsg+Space(10)+STR0087+TransForm(aDadosJur[07],PesqPict("SL1","L1_JUROS",,nMoedaCor))+; //"Acrescimo % "
			        Space(10)+STR0088+TransForm(aDadosJur[01],PesqPict("SL1","L1_VLRTOT",,nMoedaCor))        //"Acrescimo $ "
		EndIf 
		FTVDR_Rodape(cMsg)
	EndIf

Else     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta array com o total dos Impostos Variaveis... Nesse momento a funcao eh chamada para que os valores³
	//³antigos sejam subtraidos do array do total dos impostos variaveis...                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipOper == 2 .OR. nTipOper == 6
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³BOPS 111545/109909 - Envio do TES antigo (original) para ³
		//³a funcao FTVDTotImpsV, para recalculo correto dos impostos³
        //³quando se tratar de troca de TES                         ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If  nVlrItDesc > 0 .AND. nTipOper == 6
            //Valor do desconto no item que eh zerado anteriormente e eh necessario para o recalculo do imposto
			MaFisAlt(cItRecal,MaFisRet(nItem, "IT_VALMERC") - nVlrItDesc,nItem)        
		EndIf	
		FTVDTotImpsV(nItem,nTipOper,cItRecal,cTesOri)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retira o valor antigo do item do SubTotal e Total              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipOper <> 3 .AND. nTipOper <> 4 .AND. nTipOper <> 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizo variaveis da tela                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nTipOper <> 6
			FTVDT_Subtotal( 2, FTVDT_Subtotal(2) - MaFisRet( nItem, "IT_TOTAL" ) )
			FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza o recalculo dos impostos...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipOper == 2 .OR. nTipOper == 6
		MaFisAlt(cItRecal,xConteudo,nItem)
	EndIf
		
	If nTipOper <> 4 .AND. nTipOper <> 5
		aDadosImps := TesImpInf(aColsDet[nItem][nPosDtTes])
		For nX := 1 To Len(aDadosImps)      
			cIndImp := Substr(aDadosImps[nX][2],10,1)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o array de detalhes...³
			//³Base do Imposto...             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
			nLin     := aPosCpoDet[ aScan(aPosCpoDet,{|x| Trim(x[1]) == "LR_BASIMP"+cIndImp}) ][02]
			aColsDet[nItem][nLin] := nValBase
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valor Imposto..³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
			nLin := aPosCpoDet[ aScan(aPosCpoDet,{|x| Trim(x[1]) == "LR_VALIMP"+cIndImp}) ][02]		
			aColsDet[nItem][nLin] := nValImp
		Next nX
	EndIf			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acerta array com o total dos Impostos Variaveis...³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDTotImpsV(nItem,nTipOper)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Soma o valor novo do item do SubTotal e Total                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipOper <> 3 .AND. nTipOper <> 4 .AND. nTipOper <> 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualizo variaveis da tela                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If nTipOper <> 6    
			FTVDT_Subtotal( 2, FTVDT_Subtotal(2) + MaFisRet( nItem, "IT_TOTAL" ) )
			FTVDT_Total( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
		Else 
		    FTVDT_Total( 2,  MAX(FTVDT_Total(2),0) + MaFisRet( nItem, "IT_TOTAL" ))		
		EndIf
	EndIf				
	
	cMsg := STR0082+TransForm(FTVDT_ImpsV("3",2),PesqPict("SLR","LR_VALIMP1",,nMoedaCor))+Space(10)+; //"Total Impostos Incluidos "
            STR0083+TransForm(A410Arred(FTVDT_ImpsV("1",2),"L1_VALIMP1"),PesqPict("SLR","LR_VALIMP1",,nMoedaCor))		 		//"Total Impostos Discriminados"

	If aDadosJur[1] > 0
		cMsg := cMsg+Space(10)+STR0087+TransForm(aDadosJur[07],PesqPict("SL1","L1_JUROS",,nMoedaCor))+; 	//"Acrescimo % "
		        Space(10)+STR0088+TransForm(aDadosJur[01],PesqPict("SL1","L1_VLRTOT",,nMoedaCor)) 			//"Acrescimo $ "
	EndIf 
	        
	FTVDR_Rodape(cMsg)
EndIf

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj7FillPgtºAutor  ³ Vendas Clientes    º Data ³  08/01/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que preenche o array aPgtos ao modificar a parcela  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Nome da moeda selecionada                          º±±
±±º          ³ ExpN1 - Moeda da parcela                                   º±±
±±º          ³ ExpN2 - Numero da linha do objeto oPgtos que esta sendo    º±±
±±º          ³        alterada.                                           º±±
±±º          ³ ExpN3 - Valor da parcela                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                           
Static Function FTVDFillPgto(cNomeMoeda, nMoedaParc, nLinha, nValorParc)

Local nX
Local nPosObj		:= If(lVisuSint .AND. Type("oPgtosAna")=="O", oPgtosAna:nAt, oPgtos:nAt)

For nX := 1 To MoedFin()
   If(!(Empty(SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))))))
      If SuperGetMV("MV_MOEDA"+Ltrim(STR(nX))) == cNomeMoeda
         If nLinha > 0
	        aPgtos[nPosObj][_MOEDA] := nX
	        aPgtos[nPosObj][2]      := nValorParc	        
	     EndIf   
	     nMoedaParc  := nX
		 Exit
      EndIf
   Else
      Exit
   EndIf
Next nX

Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³FTVDDtEmis  ³ Autor ³ Vendas Clientes       ³Data  ³12/01/04   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da data de emissao do cheque                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FTVDDtEmis(dDataEmis,dDataForm,cComboPag,oPgtos,    ³±±
±±³          ³                      aPgtos)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 := Data de Emissao     				               ³±±
±±³          ³ ExpD1 := Data              				                   ³±±
±±³          ³ ExpC1 := Combo de pagamento				                   ³±±
±±³          ³ ExpO1 := Tela de pagamentos				                   ³±±
±±³          ³ ExpA1 := Matriz contendo as datas e valores para pagamentos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FATA701      											   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDDtEmis(	dDataEmis,	dDataForm,	cComboPag,	oPgtos,;
							aPgtos)

Local lRet := .T.

If dDataBase <= dDataEmis .AND. dDataForm >= dDataEmis
   lRet := .T.
Else
	If cPaisLoc == "ARG"
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgStop(STR0170) // "A data de emissao nao pode ser maior que a data de vencimento!"
		Else
			ConOut(STR0170) // "A data de emissao nao pode ser maior que a data de vencimento!"
		EndIf		
	Else
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgStop(STR0084 + CRLF +; //"A data de emissao nao pode ser menor do que a data do sistema "
					STR0085) //"nem maior do que o vencimento!"
		Else
			ConOut(STR0084 + CRLF +; //"A data de emissao nao pode ser menor do que a data do sistema "
					STR0085) //"nem maior do que o vencimento!"
		EndIf				
	EndIf
	lRet := .F.
EndIf			  

Return( lRet )	          

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³FTVDConvMoeda³ Autor ³ Vendas Clientes       ³Data  ³12/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retornar o valor da parcela convertido para a moeda           ³±±
±±³          ³ selecionada.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³FTVDConvMoeda(ExpC1,ExpO1,ExpN1,ExpO2,ExpA1,ExpA2,ExpN2)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Moeda da parcela     				                 ³±±
±±³          ³ ExpO1 := Objeto referente ao combo da moeda da parcela        ³±±
±±³          ³ ExpN1 := Valor da parcela				                     ³±±
±±³          ³ ExpO2 := Objeto do get do valor da parcela                    ³±±
±±³          ³ ExpA1 := Matriz utilizada no combo da moeda da parcela        ³±±
±±³          ³ ExpA2 := Matriz com o valor da parcela em diversas moedas     ³±±
±±³          ³ ExpN2 := Moeda selecionada                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FATA701  	     									         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDConvMoeda(cMoedaTit  , oComboMoeda, nValor     , oValor,;
                             aCbxMoeda  , aVal       , nMoedaSel            )
Local oDlgConv
Local oLbx
Local oOk  	  := LoadBitMap(GetResources(), "LBOK")
Local oNo	  := LoadBitMap(GetResources(), "LBNO")
Local aSizes  := {05,40,25}
Local aFields := {" ",STR0005,STR0078}   //"Valor"###"Moeda"
Local nI      := 0
Local nOpc    := 0  
Local nValParc:= 0
Local lIgual  := .F.

If Empty(aVal)
	For nI := 1 To Len(aCbxMoeda)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao usar Round para nao causar diferencas de arredondamento                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValParc := xMoeda(nValor,oComboMoeda:nAt,nI,dDataBase,MsDecimais(nI)+1)
		AAdd(aVal,{-1,nValParc,aCbxMoeda[nI],MsDecimais(nI),nValParc,SuperGetMV("MV_SIMB"+AllTrim(Str(nI)))})
	Next nI
Else
	If aVal[ ASCAN( aVal, { |x| TRIM(x[3]) == TRIM(cMoedaTit)})][5] == nValor
		lIgual := .T.
	EndIf

	For nI := 1 To Len(aCbxMoeda)
		If lIgual
			aVal[nI,1] := -1
			aVal[nI,2] := aVal[nI,5]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Nao usar Round para nao causar diferencas de arredondamento                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else            
			nValParc := xMoeda(nValor,oComboMoeda:nAt,nI,dDataBase,MsDecimais(nI)+1)
			aVal[nI,1] := -1
			aVal[nI,2] := nValParc
			aVal[nI,5] := nValParc
		EndIf
	Next nI
EndIf

DEFINE MSDIALOG oDlgConv FROM 12,65 TO 25,95 TITLE STR0086  ;  //"Selecao do Valor e da Moeda"  
STYLE nOr( DS_MODALFRAME, WS_DLGFRAME ) OF oDlgVA

//                      LS  CE  CD  LI
oLBx := TWBrowse():New(010,004,110,060,,aFields,aSizes,oDlgConv,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLBx:SetArray(aVal)       
oLBx:bLDblClick	:= {|| FTVDMkBrw(@aVal,@oLbx)}
oLBx:bLine := {|| {If(aVal[oLBx:nAt,1]==-1,oNo,oOk),TransForm(aVal[oLBx:nAt,2],Tm(aVal[oLBx:nAt,2],16,aVal[oLBx:nAt,4])),aVal[oLBx:nAt,3]}}

DEFINE SBUTTON FROM 075,058 TYPE 1 ACTION (nOpc:=1,oDlgConv:End()) ENABLE OF oDlgConv
DEFINE SBUTTON FROM 075,088 TYPE 2 ACTION (nOpc:=2,oDlgConv:End()) ENABLE OF oDlgConv

ACTIVATE MSDIALOG oDlgConv

If nOpc == 1
	If ( nI := ASCAN( aVal, { |x| x[1] == 1 } ) ) > 0
	    nMoedaSel := nI 
		nValor    := aVal[nI,2]
		oValor:Refresh()
			
		cMoedaTit  := aVal[nI,3]
		oComboMoeda:nAt := ASCAN( oComboMoeda:aItems, { |x| TRIM(x) == TRIM(cMoedaTit) } )
		oComboMoeda:Refresh()
	EndIf
EndIf

Return(Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³FTVDMkBrw    ³ Autor ³ Vendas Clientes       ³Data  ³29/01/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Controla a marca/desmarca realizada na selecao do valor da    ³±±
±±³          ³ parcela convertido.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FTVDMkBrw(ExpA1,ExpO1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Matriz com o valor da parcela em diversas moedas     ³±±
±±³          ³ ExpO1 := Objeto referente ao TWBrowse                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FATA701      	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FTVDMkBrw(aVal, oLbx)
           
Local nPosCol := oLBx:ColPos 
Local nValParc:= aVal[oLBx:nAt,1]
                                    
If nPosCol == 1
	aEval(aVal,{|x,y| x[1]:=If(y <> oLBx:nAt,-1,1)})
ElseIf aVal[oLBx:nAt,1] == 1
	oLBx:ColPos := 2
	MaFisEditCell(@nValParc,oLBx,PesqPict("SL4","L4_VALOR",16,oLBx:nAt),2,'FTVDVldGetMoeda()') 
EndIf

oLBx:ColPos := 1
SysRefresh()
oLBx:Refresh()

Return(Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³Lj7VldGetMoed³ Autor ³ Vendas Clientes       ³Data  ³12/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a validacao do valor informado pelo usuario no        ³±±
±±³          ³ TWBrowse.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := FTVDVldGetMoeda()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := .T. para o dado valido e .F. para o dado invalido    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FATA701      	     									     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDVldGetMoeda()

Local lRet := .T.

If M->CELL <= 0
	lRet := .F.
Else
	lRet := .T.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTotImpsVºAutor  ³ Vendas Clientes   º Data ³  12/01/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que recalcula os impostos variaveis(Localizacoes)   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1 - Item do array aColsDet que deve ser atualizado     º±±
±±º          ³ ExpN2 - Tipo de operacao que esta sendo realizada:         º±±
±±º          ³         1 - Troca de Cliente/Loja                          º±±
±±º          ³         2 - Alteracao do TES ou qualquer campo que necessi-º±±
±±º          ³             te recalculo dos impostos                      º±±
±±º          ³         3 - Inclusao de um novo item na venda              º±±
±±º          ³         4 - Exclusao de um Item                            º±±
±±º          ³         5 - Desmarca a delecao de Item                     º±±
±±º          ³ ExpC3 - Item que deve ser informado na função MaFisAlt.    º±±
±±º          ³         Ex: "IT_TES"                                       º±±
±±º          ³ ExpC4 - TES antigo, para o caso de recalculo de TES quando º±±
±±º          ³         alterado                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                           
Function FTVDTotImpsV(nItem, nTipOper, cItRecal,cTesOri)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nTipOper	=> Tipo de operacao que esta sendo realizada:                               ³
//³              1 - Troca de Cliente/Loja                                                  ³
//³              2 - Alteracao do TES ou qualquer campo que necessite recalculo dos impostos³
//³              3 - Inclusao de um novo item na venda                                      ³
//³              4 - Exclusao de um Item                                                    ³
//³              5 - Desmarca a delecao de Item                                             ³
//³              6 - Desconto no total da Venda                                             ³
//³ nItem 	=> Item do array aColsDet que deve ser atualizado                               ³
//³ cItRecal => Item que deve ser informado na função MaFisRet. Ex: "IT_TES"                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Static nPasso := 1    

Local nX    := 0																		// Contador de For
Local nLin  := 0																		// Linha
Local nPosDtTes := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})			// Posicao do Codigo do TES
Local aAreaSFB  := {}																	// Area do SFB

DEFAULT cItRecal := "IT_TES"															// TES
DEFAULT cTesOri  := ""																	// TES antigo, para recalculo de impostos quanto for troca de TES (nTipOper = 2)

If nTipOper == 6                  
	aDadosImps := TesImpInf(MaFisRet(nItem,"IT_TES"))
	For nX := 1 To Len(aDadosImps)      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Indice do Imposto (Ex: ValImp"1", ValImp"2"...)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIndImp := Substr(aDadosImps[nX][2],10,1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Base do Imposto...                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Imposto..³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
		If aDadosImps[nX][3] == "1"		
           nVlrImpDisc += nValImp
        EndIf   
		If nValBase > 0 .AND. nValImp > 0	
			nLin := aScan(aTotImpsV,{|x| Trim(x[1])==AllTrim(aDadosImps[nX][1])})
			If nLin == 0                          
				aAreaSFB := SFB->(GetArea())
				DbSetOrder(1)
				SFB->(DbSeek(xFilial("SFB")+aDadosImps[nX][1]))		
				AAdd(aTotImpsV,{aDadosImps[nX][1],SFB->FB_DESCR,nValBase,nValImp,aDadosImps[nX][03]})
				SFB->(RestArea(aAreaSFB))
				If nPasso > 1
					nPasso--
				EndIf
			Else    
				If nPasso == 1
					aTotImpsV[nLin][03] -= nValBase
					aTotImpsV[nLin][04] -= nValImp
					nPasso++
					If aTotImpsV[nLin][03] < 0
					   aTotImpsV[nLin][03]  := 0
					EndIf   
					If aTotImpsV[nLin][04] < 0
					   aTotImpsV[nLin][04]  := 0
					EndIf   					
				Else
					aTotImpsV[nLin][03] += nValBase
					aTotImpsV[nLin][04] += nValImp
					nPasso--
				EndIf			
			EndIf
		EndIf
	Next nX
ElseIf nTipOper == 1 .OR. nTipOper == 3 .OR. nTipOper == 5
	If nTipOper == 1 .AND. nItem == 1
		aTotImpsV := {}
	EndIf
    
	aDadosImps := TesImpInf(aColsDet[nItem][nPosDtTes])	
	For nX := 1 To Len(aDadosImps)      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Indice do Imposto (Ex: ValImp"1", ValImp"2"...)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIndImp := Substr(aDadosImps[nX][2],10,1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Base do Imposto...                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Imposto..³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
		If aDadosImps[nX][3] == "1"		
           nVlrImpDisc += nValImp
        EndIf   
        
		If nValBase > 0 .AND. nValImp > 0	
			nLin := aScan(aTotImpsV,{|x| Trim(x[1])==AllTrim(aDadosImps[nX][1])})
			If nLin == 0                          
				aAreaSFB := SFB->(GetArea())
				DbSetOrder(1)
				SFB->(DbSeek(xFilial("SFB")+aDadosImps[nX][1]))		
				AAdd(aTotImpsV,{aDadosImps[nX][1],SFB->FB_DESCR,nValBase,nValImp,aDadosImps[nX][03]})
				SFB->(RestArea(aAreaSFB))
			Else    
				aTotImpsV[nLin][03] += nValBase
				aTotImpsV[nLin][04] += nValImp
			EndIf
		EndIf
	Next nX          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alteracao de TES³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nTipOper == 2 
    If AllTrim(cTesOri) <> ""
        If AllTrim(cTesOri) <> aColsDet[n][nPosDtTes]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³BOPS 111545/109909 - Recalcula e subtrai os³
			//³valores referentes ao TES antigo           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            MaFisAlt("IT_TES", cTesOri, nItem) 
	        aDadosImps := TesImpInf(MaFisRet(nItem,"IT_TES"))
	        For nX := 1 To Len(aDadosImps)      
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Indice do Imposto (Ex: ValImp"1", ValImp"2"...)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        cIndImp := Substr(aDadosImps[nX][2],10,1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Base do Imposto...                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Valor Imposto..³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
		        If aDadosImps[nX][3] == "1"		
                    nVlrImpDisc -= nValImp
                EndIf   
		        If nValBase > 0 .AND. nValImp > 0
			        nLin := aScan(aTotImpsV,{|x| Trim(x[1])==AllTrim(aDadosImps[nX][1])})
			        If nLin <> 0                          
				        aTotImpsV[nLin][03] -= nValBase
				        aTotImpsV[nLin][04] -= nValImp
				    EndIf
                EndIf
            Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³BOPS 111545/109909 - Recalcula e adiciona os³
			//³valores referentes ao novo TES              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            MaFisAlt("IT_TES", aColsDet[nItem][nPosDtTes], nItem) 
	        aDadosImps := TesImpInf(MaFisRet(nItem,"IT_TES"))
	        For nX := 1 To Len(aDadosImps)      
		        // Indice do Imposto (Ex: ValImp"1", ValImp"2"...)
		        cIndImp := Substr(aDadosImps[nX][2],10,1)
		        //Base do Imposto...                              
		        nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
		        //Valor Imposto..
		        nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
		        If aDadosImps[nX][3] == "1"		
                    nVlrImpDisc += nValImp
                EndIf   
		        If nValBase > 0 .AND. nValImp > 0	
			        nLin := aScan(aTotImpsV,{|x| Trim(x[1])==AllTrim(aDadosImps[nX][1])})
			        If nLin == 0
				        aAreaSFB := SFB->(GetArea())
				        DbSetOrder(1)
				        SFB->(DbSeek(xFilial("SFB")+aDadosImps[nX][1]))		
				        AAdd(aTotImpsV,{aDadosImps[nX][1],SFB->FB_DESCR,nValBase,nValImp,aDadosImps[nX][03]})
				        SFB->(RestArea(aAreaSFB))
				    Else
				        aTotImpsV[nLin][03] += nValBase
				        aTotImpsV[nLin][04] += nValImp
                    EndIf
                EndIf
            Next nX
        EndIf
    EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finalizacao de Venda³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nTipOper == 7 
	aDadosImps := TesImpInf(aColsDet[nItem][nPosDtTes])	
	For nX := 1 To Len(aDadosImps)      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Indice do Imposto (Ex: ValImp"1", ValImp"2"...)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIndImp := Substr(aDadosImps[nX][2],10,1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Base do Imposto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Imposto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
		If aDadosImps[nX][3] == "1"		
           nVlrImpDisc += nValImp
        EndIf   
        
		If nValBase > 0 .AND. nValImp > 0	
			nLin := aScan(aTotImpsV,{|x| Trim(x[1])==AllTrim(aDadosImps[nX][1])})
			If nLin == 0                          
				aAreaSFB := SFB->(GetArea())
				DbSelectArea("SFB")
				DbSetOrder(1)
				If DbSeek(xFilial("SFB")+aDadosImps[nX][1])
					AAdd(aTotImpsV,{aDadosImps[nX][1],SFB->FB_DESCR,nValBase,nValImp,aDadosImps[nX][03]})
				EndIf
				RestArea(aAreaSFB)
			Else    
				aTotImpsV[nLin][03] += nValBase
				aTotImpsV[nLin][04] += nValImp
			EndIf
		EndIf
	Next nX
Else
	aDadosImps := TesImpInf(aColsDet[nItem][nPosDtTes])
	For nX := 1 To Len(aDadosImps)      
		// Indice do Imposto (Ex: ValImp"1", ValImp"2"...)
		cIndImp := Substr(aDadosImps[nX][2],10,1)
		
		//Base do Imposto...                              
		nValBase := MaFisRet(nItem,"IT_BASEIV"+cIndImp)       	
		
		//Valor Imposto..
		nValImp  := MaFisRet(nItem,"IT_VALIV"+cIndImp)
		If aDadosImps[nX][3] == "1"		
           nVlrImpDisc += nValImp
        EndIf   
		
		If nValBase > 0 .AND. nValImp > 0
			nLin := aScan(aTotImpsV,{|x| Trim(x[1])==AllTrim(aDadosImps[nX][1])})
			If nLin > 0                          
				aTotImpsV[nLin][03] -= nValBase
				aTotImpsV[nLin][04] -= nValImp
			EndIf
		EndIf
	Next nX
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDMoPgt³Autora ³ Vendas Clientes       ³ Data ³ 18/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Prepara a array sintetizada para exibição                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDMoPgt(aParc, nMoedaAux, lJob)
Local nFor 	 		:= 0
Local cCond  		:= ""
Local nValor 		:= 0
Local nParc	 		:= 0
Local cFormaId 		:= Space(01)
Local cChequeId		:= IIf(SL4->(FieldPos("L4_CHEQID"))>0,Space(TamSx3("L4_CHEQID")[1]),Space(1))
Local nPos	 		:= 0
Local aParcSint		:= {}
Local aSequencia	:= {}
Local cSimbMoeda	:= SuperGetMV("MV_SIMB1")				// Simbolo da moeda da venda (parcela em dinheiro)
Local lVisualSint   := .F.									// Controla se esta habilitada a visualizacao sintetica das parcelas
Local nMoedaAtu     := 1									// Moeda corrente da venda
Local lVendaAss     := IsInCallStack("FTVDVenda")			// Controla se foi chamado da Venda Assistida

DEFAULT aParc	  	:= {}									// Array para com as parcelas a sintetizar
DEFAULT nMoedaAux	:= 1									// Moeda corrente
DEFAULT lJob		:= .F.									// Verifica se esta' sendo execuitado via JOB

If !lJob .AND. Type("nMoedaCor") == "N"
	nMoedaAux := nMoedaCor	
Endif

If SL4->(FieldPos("L4_FORMAID")) > 0 
   lVisualSint   := .T.
EndIf

If lVisualSint
   cFormaId  := Space(TamSX3("L4_FORMAID")[1])
EndIf

If lVendaAss
   cSimbMoeda	:= SuperGetMV("MV_SIMB"+ALLTRIM(STR(nMoedaAux)))
   nMoedaAtu    := nMoedaAux
EndIf

//Verifica se a aPgtos ou a aDados está zerada
If Len(aParc) == 1 .AND. aParc[1][2] == 0
	aParcSint := { {Space(02),0,TransForm(0,PesqPict("SL4","L4_VALOR",,nMoedaAtu)),Space(TamSX3("L4_FORMAID")[1]),Ctod(Space(8)),{},cChequeId} }

//Efetua o tratamento para a sintetização das informações
ElseIf Len(aParc) > 0
	aParcSint := {}						//Limpa o array para soma dos valores sintetizados

	For nFor:= 1 To Len(aParc)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera array sintetico de acordo com a quantidade de cartoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCond  		:= AllTrim(aParc[nFor][3])
		cFormaId 	:= aParc[nFor][8]
		If cPaisLoc == "ARG" .AND. cCond $ "CH" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0)
			cChequeId	:= aParc[nFor][9]
			nPos		:= Ascan(aParcSint, { |x| ( AllTrim(x[1]) == cCond .AND. AllTrim(x[7]) == AllTrim(cChequeId) ) })
		Else
			cChequeId	:= Space(1)
			nPos		:= Ascan(aParcSint, { |x| ( AllTrim(x[1]) == cCond .AND. AllTrim(x[4]) == AllTrim(cFormaId) ) })
		EndIf

		If nPos > 0
			aParcSint[nPos][2] := aParcSint[nPos][2] + 1				//Parcela
			aParcSint[nPos][3] := aParcSint[nPos][3] + aParc[nFor][2]	//Valor
		Else
			nParc	:= 1
			nValor	:= aParc[nFor][2]
			Aadd( aParcSint , { cCond , nParc , nValor , cFormaId, aParc[nFor][1], {}, cChequeId  } )
		EndIf
		
    	Aadd( aSequencia , {nFor , cCond , nValor, cFormaId} )
	Next nFor

	//Atualizando a sequencia para a array apgtos
	If lVendaAss
		For nFor := 1 To Len(aPgtos)
			nPos := Ascan(aSequencia,{|x| x[1] == nFor})
			If nPos > 0
				aPgtos[nFor][8] := aSequencia[nPos][4]
			EndIf
		Next nFor
	Else
		For nFor := 1 To Len(aParc)
			nPos := Ascan(aSequencia,{|x| x[1] == nFor})
			If nPos > 0
				aParc[nFor][8] := aSequencia[nPos][4]
			EndIf
		Next nFor		
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Formata na Picture do L4_VALOR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor := 1 to Len(aParcSint)
		aParcSint[nFor][3] := TransForm(aParcSint[nFor][3],PesqPict("SL4","L4_VALOR",,nMoedaAtu))
	Next nFor
EndIf

aSort( aParcSint,,, {|x,y| Dtos(x[5])+x[1]+x[4] < Dtos(y[5])+y[1]+y[4] } ) //Data + Cond + Seq.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A Forma $ sempre sera a primeira!!!  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nPos := Ascan(aParcSint, {|x| x[1] == cSimbMoeda})) > 1
	aAdd(aParcSint,{})
	aIns(aParcSint,1)
	nPos++
	aParcSint[1] := aParcSint[nPos]
	aDel(aParcSint, nPos)
	aSize(aParcSint,Len(aParcSint)-1)
EndIf

Return(aParcSint)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAltPgSiºAutor  ³ Vendas Clientes    º Data ³  10/18/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Prepara a array apgtos para ser tratada a partir de uma novaº±±
±±º          ³tela, pois na principal será exibida a Sintetizada.         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAltPgSi( nLinha, nOpc ,lTefPendCS)
Local lContinua	  := .T.					//Laço para o controle da abertura de tela
Local lConfirma   := .F.					//Indica se o operador confirmou a alteração das parcelas
Local lFTVD7012	  := ExistBlock("FTVD7012")	//Validação para o ponto de entrada
Local nPos		  := 0						//Identifica a posição da informação na Array
Local oDlgPgtoSin							//Objeto para tratamento da janela

Private oPgtosAna							//Cópia do Objeto oPgtos que será aberto em outra tela

DEFAULT nLinha 	  := 0
Default lTefPendCS:=.F.
          
While lContinua

	lConfirma := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria interface com o usuario                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgPgtoSin TITLE STR0109 FROM 0,0 TO 20,50 OF oDlgVA //"Detalhes da Forma de Pagamento"
	
	DEFINE SBUTTON FROM 136,170	TYPE 1 ACTION (lConfirma := .T. , oDlgPgtoSin:End()) ENABLE
	
	oPgtosAna	:= TCBrowse()	:New( 5, 5, 190, 125,;
								 Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil, Nil,,,,,,,,, .T. )
	If nOpc <> 2
		If nOpc == 4 .AND. !Empty(SL1->L1_ORCRES) .AND. !Empty(SL1->L1_FILRES)
			oPgtosAna:bLDblClick	    := { || Aviso( STR0001, STR0002,{STR0003} ) } //'Atenção'###'Não é permitida a alteração das formas de pagamento de um orçamento gerado com reserva.'###'Ok'
		Else
			oPgtosAna:bLDblClick	    := {|| FTVDAltPgt(oPgtosAna:nAt, Nil, Nil, lTefPendCS) }
		EndIf
	EndIf

	oPgtosAna:SetArray( aPgtos )
	
	If cPaisLoc == "ARG" .AND. aPgtosSint[oPgtosSint:nAt][1] $ "CH" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0)
		nPos := Ascan(aPgtos, { |x| ( AllTrim(x[3]) == AllTrim(aPgtosSint[oPgtosSint:nAt][1]) .AND. AllTrim(x[9]) == AllTrim(aPgtosSint[oPgtosSint:nAt][7]) ) })
	Else
		nPos := Ascan(aPgtos, { |x| ( AllTrim(x[3]) == AllTrim(aPgtosSint[oPgtosSint:nAt][1]) .AND. AllTrim(x[8]) == AllTrim(aPgtosSint[oPgtosSint:nAt][4]) ) })
	EndIf
	
	If nPos>0
		oPgtosAna:nAt 	:= nPos
	EndIf
	oPgtosAna:Refresh()	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A validacao da 5 coluna abaixo foi efetuada devido a um       ³
	//³procedimento utilizado para atualizacao do ListBox, onde a    ³
	//³sintaxe que insere  uma nova coluna sao reprocessadas novamente
	//³sob efeito do comando Refresh(), sendo assim, o mesmo nao deve³
	//³ser desenvolvido dinamicamente.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7012 
		aColCustom := ExecBlock( "FTVD7012",.F.,.F. )
		
		If aColCustom[2] == 1
			ADD COLUMN TO oPgtosAna HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtosAna:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL		
		EndIf
		
		ADD COLUMN TO oPgtosAna HEADER STR0004 				OEM DATA { || aPgtos[oPgtosAna:nAt,1] } 										ALIGN LEFT  SIZE 40 PIXEL //"Data"
	
		If aColCustom[2] == 2
			ADD COLUMN TO oPgtosAna HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtosAna:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL
		EndIf
				
		ADD COLUMN TO oPgtosAna HEADER STR0145 				OEM DATA { || Transform(aPgtos[oPgtosAna:nAt,2],PesqPict("SL1","L1_VLRTOT")) } 	ALIGN RIGHT SIZE 50 PIXEL //"Valor Pago"
	
		If aColCustom[2] == 3
			ADD COLUMN TO oPgtosAna HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtosAna:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL		
		EndIf		
		
		ADD COLUMN TO oPgtosAna HEADER STR0006 				OEM DATA { || aPgtos[oPgtosAna:nAt,3] } 										ALIGN LEFT  SIZE 20 PIXEL //"Forma Pgto"
		
		If aColCustom[2] == 4
			ADD COLUMN TO oPgtosAna HEADER aColCustom[1] 	OEM DATA { || aPgtos[oPgtosAna:nAt,5] } 										ALIGN LEFT  SIZE 40 PIXEL		
		EndIf           
		
		//Só inserir a coluna ID Cartão quando o cliente trabalhar com múltiplas transações TEF
		If cPaisLoc == "BRA"
			If lUsaTef .AND. SuperGetMV("MV_TEFMULT") .AND. lVisuSint
				ADD COLUMN TO oPgtosAna HEADER STR0104 			OEM DATA { || aPgtos[oPgtosAna:nAt,8] } 											ALIGN LEFT  SIZE 20 PIXEL //"ID Cartão"
			EndIf			
		Else
			If SuperGetMV("MV_TEFMULT") .AND. lVisuSint
				ADD COLUMN TO oPgtosAna HEADER STR0104 			OEM DATA { || aPgtos[oPgtosAna:nAt,8] } 											ALIGN LEFT  SIZE 20 PIXEL //"ID Cartão"
			EndIf					
		EndIf
	Else

		ADD COLUMN TO oPgtosAna HEADER STR0004 				OEM DATA { || aPgtos[oPgtosAna:nAt,1] } 										ALIGN LEFT  SIZE 40 PIXEL //"Data"
		ADD COLUMN TO oPgtosAna HEADER STR0145 				OEM DATA { || Transform(aPgtos[oPgtosAna:nAt,2],PesqPict("SL1","L1_VLRTOT")) } 	ALIGN RIGHT SIZE 50 PIXEL //"Valor Pago"
		ADD COLUMN TO oPgtosAna HEADER STR0006 				OEM DATA { || aPgtos[oPgtosAna:nAt,3] } 										ALIGN LEFT  SIZE 20 PIXEL //"Forma Pgto"

		If cPaisLoc <> "BRA"
		   ADD COLUMN TO oPgtosAna HEADER STR0078 			OEM DATA { || aPgtos[oPgtosAna:nAt,_MOEDA] } 									ALIGN LEFT  SIZE 20 PIXEL //"Moeda"		 
		   ADD COLUMN TO oPgtosAna HEADER STR0079 			OEM DATA { || aPgtos[oPgtosAna:nAt,_EMISSAO] } 									ALIGN LEFT  SIZE 40 PIXEL //"Emissao"	
		EndIf   

		//Só inserir a coluna ID Cartão quando o cliente trabalhar com múltiplas transações TEF
		If cPaisLoc == "BRA"
			If lUsaTef .AND. SuperGetMV("MV_TEFMULT") .AND. lVisuSint
				ADD COLUMN TO oPgtosAna HEADER STR0104 			OEM DATA { || aPgtos[oPgtosAna:nAt,8] } 										ALIGN LEFT  SIZE 20 PIXEL //"ID Cartão"
			EndIf			
        Else
			If SuperGetMV("MV_TEFMULT") .AND. lVisuSint
				ADD COLUMN TO oPgtosAna HEADER STR0104 			OEM DATA { || aPgtos[oPgtosAna:nAt,8] } 										ALIGN LEFT  SIZE 20 PIXEL //"ID Cartão"
			EndIf			        
        EndIf
        If cPaisLoc == "ARG" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0) .AND. (aPgtos[oPgtosAna:nAt,3] $ "CH" )
        	ADD COLUMN TO oPgtosAna HEADER STR0171 			OEM DATA { || aPgtos[oPgtosAna:nAt,9] } 										ALIGN LEFT  SIZE 20 PIXEL //"ID Cheque"
        EndIf
	EndIf
	
	ACTIVATE MSDIALOG oDlgPgtoSin CENTERED
	
	If lConfirma
		oPgtos:SetArray(aPgtos)
		oPgtos:Refresh()

		aPgtosSint := FTVDMoPgt(aPgtos,.T.)
		oPgtosSint:SetArray( aPgtosSint )
		oPgtosSint:Refresh()

		lContinua := .F.
	EndIf
End
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDWhenID ºAutora ³ Vendas Clientes    º Data ³  11/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se eh necessaria a digitacao do digito de controleº±±
±±º          ³ de cartoes                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                           
Static Function FTVDWhenID(nLinha, cForma, cFormaID, oCart, oIDCart)
Local lRet 		:= .F.
Local nPos 		:= Ascan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})
Local cFormVale	:= IIf(SuperGetMV("MV_LJVALEP",,.F.),_FORMATEF+";VP",_FORMATEF)			// Utiliza Vale Presente
Local lAutoExB	:= IsBlind()

If nPos > 0
	If AllTrim(Upper(aFormPgtos[nPos][1]))$ cFormVale
		lRet := .T.
		If !lAutoExB
			oCart:Show()
			oIdCart:Show()
		EndIf
	Else
		cFormaID := If(lVisuSint,Space(TamSX3("L4_FORMAID")[1]),Space(01))
		lRet 	 := .F.
		If !lAutoExB
			oCart:Hide()
			oIdCart:Hide()
		EndIf
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDValidIDºAutora ³ Vendas Clientes    º Data ³  11/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o dígito informado é correto para o controle de  º±±
±±º          ³ múltiplos cartões                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                           
Static Function FTVDValidID(cForma, cFormaID, lTefPendCS)
Local lRet 	 := .T.
Local nPos 	 := Ascan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})
Local cCond  := If(nPos>0,AllTrim(Upper(aFormPgtos[nPos][1])),Space(02))
Local nPosId := Ascan(aPgtosSint,{|x| Alltrim(Upper(x[4]))==Alltrim(Upper(cFormaID))})

Default lTefPendCS := .F.

If cCond $ _FORMATEF
	If Empty(cFormaId)
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgAlert(STR0110,STR0001) //"Informe o ID do Cartão para a operação TEF.","Atenção"
		Else
			ConOut(STR0110) //"Informe o ID do Cartão para a operação TEF.","Atenção"
		EndIf		
		lRet := .F.
	ElseIf lTefPendCS .And. (nPosId > 0)
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgAlert(STR0156, STR0001)// "Já existe uma transação pendente para este cartão. Altere a sequência ou clique em Zere Pagamentos para reiniciar a negociação.","Atenção"
		Else
			ConOut(STR0156)// "Já existe uma transação pendente para este cartão. Altere a sequência ou clique em Zere Pagamentos para reiniciar a negociação.","Atenção"
		EndIf		
		lRet := .F.	
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDWhenChIDºAutora ³ Vendas Clientes    º Data ³  06/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se eh necessaria a digitacao do digito de controle º±±
±±º          ³ de cheques                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                           
Static Function FTVDWhenChID(nLinha, cForma, cChequeID)
Local lRet 		:= .F.
Local nPos 		:= Ascan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})

If nPos > 0
	If cPaisLoc == "ARG" .AND. AllTrim(Upper(aFormPgtos[nPos][1]))$"CH"
		lRet := .T.
	Else
		cChequeID := IIf(SL4->(FieldPos("L4_CHEQID"))>0,Space(TamSX3("L4_CHEQID")[1]),Space(01))
		lRet 	 := .F.
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDValChIDºAutora ³ Vendas Clientes    º Data ³  06/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida se o dígito informado é correto para o controle de  º±±
±±º          ³ múltiplos cheques                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                           
Static Function FTVDValChID(cForma, cChequeID)
Local lRet 	 := .T.
Local nPos 	 := Ascan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})
Local cCond  := If(nPos>0,AllTrim(Upper(aFormPgtos[nPos][1])),Space(02))
Local nPosId := Ascan(aPgtosSint,{|x| Alltrim(Upper(x[7]))==Alltrim(Upper(cChequeID))})

If cCond $ "CH"
	If Empty(cChequeID)
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgAlert(STR0172,STR0001) //"Informe o ID do Cheque para a operação.","Atenção"
		Else
			Conout(STR0172)
		Endif		
		lRet := .F.
	ElseIf nPosId > 0
		If Type("lAutoExec") <> "L" .OR. !lAutoExec     
			MsgAlert(STR0173, STR0001)// "Já existe uma transação para este cheque. Altere a sequência ou clique em Zere Pagamentos para reiniciar a negociação.","Atenção"
		Else
			Conout(STR0173)
		Endif		
		lRet := .F.	
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVD_VldAdmºAutora ³ Vendas Clientes    º Data ³  09/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a administrador e administrador de vale compra º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                                        
Static Function FTVD_VldAdm( cCodAdmin )
Local lRet := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a administradora informada controla Vale-compras         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SAE->( FieldPos( "AE_VCOMPRA" ) ) > 0
	If Posicione( "SAE", 1, xFilial("SAE") + cCodAdmin, "SAE->AE_VCOMPRA" ) == "1"
		lRet := .T.
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Lj7RetFato³ Autor	³ Vendas Clientes       ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna o fator cadastrado para uma condicao de pagto. 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTVDRetFator(ExpC1, ExpC2, ExpN1)						  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Cod. da Adm. Financeira				              ³±±
±±³          ³ ExpC2 := Cod. da condicao de pagamento                     ³±±
±±³          ³ ExpN1 := Fator de financiamento				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRetFator( cCodFin , cCondicao, nFator )

Local lRet		  := .T.		//variav. de retorno da funcao
Local aArea 	  := GetArea()	//guarda a area atual

DbSelectArea("SAF")
DbSetOrder(1)

If DbSeek( xFilial( "SAF" ) + cCodFin + cCondicao )
	nFator := SAF->AF_FATOR
Else
	
	// A condi‡„o de pagamento atual n„o cont‚m
	// fator financeiro para a administradora escolhida.
	// Escolha outra condi‡„o, e caso n„o exista nenhuma, favor cadastra-l 
	// previamente.
	// Aten‡„o
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		MsgInfo(STR0116 + STR0117 + STR0118 + STR0119 ,;
				STR0001)
	Else
		ConOut(STR0116 + STR0117 + STR0118 + STR0119)
	EndIf			
	nFator := 0
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDFator	³ Autor ³ Vendas Clientes       ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Calcula e mostra em tela as parcelas com fator multiplicador³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTVDFator(ExpO1, ExpL1, ExpN1, ExpC1)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Dialog da janela principal 			              ³±±
±±³          ³ ExpL1 := Usou fator  (.T. ou .F.)                          ³±±
±±³          ³ ExpN1 := Fator de financiamento				              ³±±
±±³          ³ ExpC1 := Adm. financeira        			              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FATA701                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDFator(oDlgLoja,	lUsouFator,	nFator,	cAdmFator)

Local oBtn1								//Botao OK
Local oBtn2								//Botao Cancel	
Local oCbxFat							//ComboBox das Administradoras
Local cCbxFat		:= ""				//Adm. selecionada
Local aCbxFat	 	:= {}             	//Array da administradoras
Local nTotFat	 	:= FTVDT_Total( 2 )	//Total da Venda
Local nLiq			:= nTotFat			//Total liquido 
Local nNumParc 		:= 0				//Nr. de parcelas financiadas
Local nNumParcelas	:= Len(aPgtos)		//Nr. de parcelas origem
Local cCondicao 	:= ""            	//Descr. da condicao de pagto
Local cCondPag  	:= M->LQ_CONDPG		//Condicao de pagto informada
Local lFinPro	 	:= .F.				//Indica se eh financiamento proprio
Local nEntrada	 	:= 0				//Vlr. de Entrada
Local nFinanciado   := 0 				//Vlr. Financiado
Local cTipoJuros	:= ""				//Tipo de Juros
Local nX			:= 1				//variav. auxiliar em lacos For...Next
Local nTamAE_COD    := TamSX3("AE_COD")[1] // Tamanho do campo AE_COD
Local lCarVarFat 	:= .F.				// Retorno da funcao FTVDCarVarFat

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao podera entrar nesta condicao, caso o valor das compras seja 0 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotFat == 0
	Help(" ","1","SEMVALOR")
	Return Nil
EndIf

If Empty(M->LQ_CONDPG) .OR. M->LQ_CONDPG == "CN "
	M->LQ_CONDPG	:= Space(nTamAE_COD)
	cCondPag  		:= M->LQ_CONDPG
Else
	cCondicao := Posicione("SE4",1,xFilial("SE4")+M->LQ_CONDPG,"SE4->E4_DESCRI")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem parc. de entrada  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:=1 to Len(aPgtos)
	If aPgtos[nX,1] == dDataBase
		nEntrada += aPgtos[nX,2]
	EndIf
Next nX

nFinanciado := nTotFat - nEntrada

// Administradora
DEFINE MSDIALOG oDlgFator FROM  34,155 TO 170,335 ;
TITLE STR0120 PIXEL OF oDlgLoja

// Administradora
@ 4, 4 TO 46, 85 LABEL STR0120 OF oDlgFator	PIXEL

@ 20, 12 COMBOBOX oCbxFat VAR cCbxFat ITEMS aCbxFat SIZE 63, 35 ;
OF oDlgFator PIXEL

DEFINE SBUTTON oBtn1 FROM 50,020 TYPE 1 ENABLE;
ACTION If(FTVDRetFator(Substr(cCbxFat,1,3), cCondPag, @nFator ),;
(If(FTVDShowFator(oDlgLoja		,@nTotFat		,@nNumParc		,@nFator,;
				  @cCondicao	,@cCbxFat		,@cCondPag		,@nEntrada,;
				  @nFinanciado	,@cTipoJuros	,@lFinPro		,@lUsouFator,;
				  @nLiq			,@nNumParcelas	,@cAdmFator		,oDlgFator),;
oDlgFator:End(),)),.T.) ;
OF oDlgFator PIXEL

DEFINE SBUTTON oBtn2 FROM 50,055 TYPE 2 ENABLE ACTION oDlgFator:End( ) OF oDlgFator PIXEL

lCarVarFat := FTVDCarVarFat(	@nTotFat	,@nNumParc	,@cCondPag	,@aCbxFat,;
				 			@cCbxFat	,@nFator	,oCbxFat)
If lCarVarFat
	ACTIVATE MSDIALOG oDlgFator CENTER ON INIT .T.
Else
	ACTIVATE MSDIALOG oDlgFator CENTER ON INIT oDlgFator:End()
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDCarVarFat³Autor³ Vendas Clientes      ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se todas as vari veis necess rias para o financia- ³±±
±±³          ³mento existem.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTVDFator(ExpN1, ExpN2, ExpC1, ExpA1, ExpC2, ExpN3, ExpO1)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := Total Fator                			              ³±±
±±³          ³ ExpN2 := Nr. de parcelas                                   ³±±
±±³          ³ ExpC1 := Condicao de pagto     				              ³±±
±±³          ³ ExpA1 := Array das adm. financeiras		              	  ³±±
±±³          ³ ExpC2 := Adm. selecionada no combobox	              	  ³±±
±±³          ³ ExpN3 := Fator de financimento     		              	  ³±±
±±³          ³ ExpO1 := Objeto combobox de adm. financ.	             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FATA701                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCarVarFat(nTotFat	,nNUmParc	,cCondPag	,aCbxFat,;
					 cCbxFat	,nFator		,oCbxFat )

Local lRet		  := .T.	//retorno da funcao

aCbxFat	 := Lj010LerCart("FI",.T.)
If Empty( aCbxFat )
	
	// N„o existem administradoras de financiamento habilitadas
	// a utilizar Fator. Incluir uma adminitradora e cadastrar os fatores
	// referˆntes a ela.	
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		MsgInfo( STR0121 + STR0122 + STR0123 )
	Else
		ConOut( STR0121 + STR0122 + STR0123 )
	EndIf	
	lRet := .F.
Else
	oCbxFat:SetItems( aCbxFat )
	cCbxFat := aCbxFat[1]
	oCbxFat:Refresh()
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDShowFator³Autor³ Vendas Clientes       ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Mostra na tela as parcelas e totais do financiamento.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDShowFator(ExpO1, ExpN1, ExpN2, ExpN3, ExpC1, ExpC2,;    ³±±
±±³          ³              ExpC3, ExpN4, ExpN5, ExpC4, ExpL1, ExpL2,;    ³±±
±±³          ³              ExpL3, ExpN6, ExpC5, ExpO1)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 := Dialog da janela principal 			              ³±±
±±³          ³ ExpN1 := Total Fator                                       ³±±
±±³          ³ ExpN2 := Nr. de parcelas financiadas				          ³±±
±±³          ³ ExpN3 := Fator financeiro      				              ³±±
±±³          ³ ExpC1 := Descr. da condicao de pagto     				  ³±±
±±³          ³ ExpC2 := Adm. selecionada no combobox			          ³±±
±±³          ³ ExpC3 := Condicao de pagto     				              ³±±
±±³          ³ ExpN4 := Valor da entrada      				              ³±±
±±³          ³ ExpN5 := Valor Financiado      				              ³±±
±±³          ³ ExpC4 := Tipo de Juros         				              ³±±
±±³          ³ ExpL1 := Financiamento proprio (.T. ou .F.)                ³±±
±±³          ³ ExpL2 := Indica se usou fator (.T. ou .F.)				  ³±±
±±³          ³ ExpL3 := Valor liquido da venda   				          ³±±
±±³          ³ ExpN6 := Nr. de parcelas       				              ³±±
±±³          ³ ExpC5 := Administradora com fator			              ³±±
±±³          ³ ExpO1 := Dialog da tela de Fator 			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FATA701                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDShowFator(oDlgLoja		,nTotFat		,nNumParc	,nFator,;
                   	cCondicao		,cCbxFat		,cCondPag	,nEntrada,;
                   	nFinanciado		,cTipoJuros		,lFinPro	,lUsouFator,;
                   	nLiq			,nNumParcelas	,cAdmFator	,oDlgFator)

Local oDlgShow			//Dialog principal
Local oLbxFat			//Listbox das parcelas com fator
Local oCondPag			//Exibe cond. de pagto
Local oBtn1				//Botao confirma
Local oBtn2				//Botao cancel
Local oTotFat			//Exibe total com fator
Local oNumParc			//Exibe nr. de parcelas
Local oFator            //Exibe fator usado
Local oFnt1				//Tipo de fonte usada
Local oCondicao			//Exibe cod. da condicao de pagto 
Local nI            := 1  											//variav. auxiliar
Local aArea			:= GetArea()									//guarda a area atual
Local lRet 			:= .F.											//retorno da funcao
Local aLbxFat		:= {}											//array das parcelas com fator
Local cAdmin   		:= Substr( cCbxFat , 7, Len(cCbxFat ) )		//descricao da administradora
Local cCodAdm   	:= Substr( cCbxFat ,1,3)						//cod. da administradora
Local aValores  	:= {}											//array das parcelas recalculadas
Local nTotFatTel	:= 0											//valor total com aplicacao do fator
Local nDiasVenc		:= 0											//Dias para vencto
Local lLjAdmFin 	:= ExistBlock("FTVD7034")							//PE que retorna a taxa administrativa
Local nTaxaJur  	:= 0											//taxa de juros
Local dDataAnt     	:= MsDate()										//data anterior
Local nNaoFinanc	:= 0											//valor total nao-financiado
Local lContinua 	:= .T.											//indica se continua a operacao
Local nSobraNCC 	:= 0											//Valor restante da NCC
Local nValICMSSol	:= 0											//Valor do ICMS solid.
Local nVlrFSD		:= FTVDCalcFrete()								//Valor de Frete/Seguro/Despesa
Local nVlrBase		:= 0											//Valor base para uso na FTVD7CalcPgt

DbSelectArea("SAE")
DbSetOrder(1)
DbSeek( xFilial("SAE") + cCodAdm )
                       
If (SAE->AE_USAFATO == "S" .AND. SAE->AE_TIPO == "FI") .AND. aPgtos[1,3] <> "FI"
   lContinua:= .F.
EndIf

If lContinua

	lFinPro := ( Upper( AllTrim( SAE->AE_FINPRO)) == "S" )
	nDiasVenc := SAE->AE_VENCFIN
	
	If (nEntrada > 0) .AND. (aPgtos[1][3] <> "FI")
		nTotFat:= nTotFat - nEntrada
		lEntFin:= .F.
	Else
		lEntFin:= .T.
	EndIf
	
	If lLjAdmFin
		nTaxaJur := ExecBlock("FTVD7034",.F.,.F.,{cCodAdm})
		nTotFat += nTaxaJur
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao para calculo das parcelas, e tira o frete e a NCC Usada   ³
	//³ para nao entrar no calculo de juros                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If cPaisLoc == "BRA"
		dDataAnt := aPgtos[1][1]
		
		nSobraNCC 	:= If(nNCCUsada-(FTVDT_Subtotal(2)-(FTVDPCCRet()+ If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 )))>0, (FTVDT_Subtotal(2)-(FTVDPCCRet()+ If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ))), nNCCUsada)
		If MaFisFound("NF")
			nValICMSSol := MAFisRet(, "NF_VALSOL")
		Else                                                                   
			nValICMSSol :=  0
		EndIf
		
		nVlrBase	:= ( FTVDT_Subtotal( 2 ) - (FTVDPCCRet()+ If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ))) - FTVDT_DscV( 2 ) - nVlrFSD - nSobraNCC
		aValores    := FTVD7CalcPgt(nVlrBase		,cCondPag	,NIL	,nVlrFSD,;
								  NIL			,NIL		,NIL	,nValICMSSol)

		//Calculo antigo (V.Balcao)
		//aValores := Condicao( nLiq, cCondPag,,, nRetICMS )
		
		If nEntrada > 0
			aValores[1][1] := dDataAnt
		EndIf
	Else
	
		aValores := FTVD7CalcPgt( FTVDT_Total(2)	,cCondPag	,NIL	,nVlrFSD,;
								NIL				,NIL		,nMoedaCor)

	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o campo da Administr. Financeira  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAdmFator 		:= cCodAdm
	M->LQ_ADMFIN	:= cAdmFator
	
	nNumParc:= 0
	For nI:= 1 To Len(aPgtos)
		If (AllTrim(aPgtos[nI][3]) == "FI")
			nNumParc++
		Else
			nNaoFinanc += aPgtos[nI][2]
		EndIf
	Next nI
	
	If nEntrada > 0
		nNaoFinanc -= nEntrada
		
		If nNaoFinanc < 0
			nNaoFinanc := 0
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna array com as parcelas calculadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLbxFat := FTVDCalcFatWin(aValores	,nEntrada	,(nTotFat-nNaoFinanc)	,nNumParc,;
							cCondPag	,cCodAdm	,nFator)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recalcula o valor total ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotFatTel := 0
	Aeval( aLbxFat, { |x| nTotFatTel += x[2] } )
	
	DEFINE FONT oFnt1 NAME "Arial" SIZE 8.5,14 BOLD // Largura x Altura
	
	// Financiamento
	DEFINE MSDIALOG oDlgShow FROM  34,155 TO 326,567 ;
	TITLE STR0124 PIXEL OF oDlgFator
	
	@ 4, 5 TO 56, 200 LABEL "" OF oDlgShow  PIXEL
	
	// Detalhes
	@ 61,5 TO 92, 102 LABEL STR0125 OF oDlgShow  PIXEL
	
	// Condicao de pagamento:
	@ 69, 9 SAY STR0126 SIZE 65, 7 OF oDlgShow PIXEL
	@ 67, 77 MSGET oCondPag Var cCondPag SIZE 15, 08 WHEN .F. ;
	OF oDlgShow PIXEL
	
	// Financiamento Pr¢prio ?
	// Sim / N„o
	@ 80, 9 SAY STR0127 +;
	If(lFinPro,STR0061,STR0128) SIZE 85,7 OF oDlgShow PIXEL
	
	// Administradora
	@ 98,5 TO 126, 102 LABEL STR0120 OF oDlgShow  PIXEL
	
	@ 109, 9 SAY cAdmin SIZE 80,15 OF oDlgShow PIXEL COLOR CLR_BLUE FONT oFnt1
	
	// Data / Valor a pagar
	@ 63,105 LISTBOX oLbxFat FIELDS HEADER STR0129,STR0130 ;
	SIZE 95,64 OF oDlgShow PIXEL
	oLbxFat:SetArray( aLbxFat )
	oLbxFat:bline := {|| {aLbxFat[oLbxFat:nAt,1],;
	TransForm(aLbxFat[oLbxFat:nAt,2], PesqPict("SL1","L1_VLRTOT",,nMoedaCor))} }
	//Datas e Valores a Pagar
	oLbxFat:cToolTip := STR0131
	//oLbxFat:aJustify := { .T.,.T. } protheus
	
	@ 12, 64 SAY oTotFat   VAR nTotFatTel SIZE 73, 10 OF oDlgShow PIXEL RIGHT;
	PICTURE PesqPict("SL1","L1_VLRTOT",,nMoedaCor) COLOR CLR_HRED FONT oFnt1
	@ 22, 64 SAY oNumParc  VAR nNumParc  SIZE 73, 10 OF oDlgShow PIXEL RIGHT FONT oFnt1 COLOR CLR_BLUE
	@ 32, 64 SAY oFator	  VAR nFator	 SIZE 73, 10 OF oDlgShow PIXEL RIGHT FONT oFnt1 COLOR CLR_BLUE PICTURE "@E 9.999999999"
	@ 42, 64 SAY oCondicao VAR cCondicao SIZE 73, 10 OF oDlgShow PIXEL RIGHT FONT oFnt1 COLOR CLR_BLUE
	
	@ 12, 9 SAY STR0132 SIZE 18, 7 OF oDlgShow PIXEL  // Total:
	@ 22, 9 SAY STR0133 SIZE 28, 7 OF oDlgShow PIXEL  // Parcelas:
	@ 32, 9 SAY STR0134 SIZE 18, 7 OF oDlgShow PIXEL  // Fator:
	@ 42, 9 SAY STR0135 SIZE 30, 7 OF oDlgShow PIXEL  // Condi‡Æo:
	
	DEFINE SBUTTON oBtn1 FROM 132,136 TYPE 1 ENABLE ACTION ;
	(lRet := .T.,FTVDAtuVend(@aLbxFat,		@nEntrada,  @nFinanciado,  @cTipoJuros,;
						  	nTotFatTel, 	@lFinPro,   nNumParc,      nFator,;
						  	@lUsouFator,	@nLiq,		cCondPag,		nDiasVenc,;
						  	@nNumParcelas,	aValores,	nSobraNCC),;
	oDlgShow:End( )) OF oDlgShow PIXEL
	
	DEFINE SBUTTON oBtn2 FROM 132,168 TYPE 2 ENABLE ACTION ;
	(lRet := .F.,nTotFat -= nTaxaJur,If(!lEntFin,nTotFat += nEntrada,),oDlgShow:End( )) OF oDlgShow PIXEL
	
	ACTIVATE MSDIALOG oDlgShow CENTER
	
	RestArea( aArea )

Else
	//A Condicao de Pagamento não condiz com o Tipo de Administradora selecionada. A condicao de pagamento tem que ser do tipo FI,Atencao
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		MsgInfo(STR0136+;
				STR0137,STR0001)
	Else
		ConOut(STR0136+STR0137)
	EndIf			
EndIf


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDAtuVend³ Autor ³ Vendas Clientes       ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza dados na tela c/ os valores calculados pelo fator ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³   FTVDAtuVend(ExpA1, ExpN1, ExpN2, ExpC1, ExpN3, ExpL1,;    ³±±
±±³          ³              ExpN4, ExpN5, ExpL2, ExpN6, ExpC2, ExpN7,;    ³±±
±±³          ³              ExpN8, ExpA2, ExpN9)		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Array das administradoras  			              ³±±
±±³          ³ ExpN1 := Valor de entrada                                  ³±±
±±³          ³ ExpN2 := Valor financiado              			          ³±±
±±³          ³ ExpC1 := Tipo de Juros                 			          ³±±
±±³          ³ ExpN3 := Total com fator               			          ³±±
±±³          ³ ExpL1 := Financiamento proprio (.T. ou .F.)			      ³±±
±±³          ³ ExpN4 := Nr. de parcelas financiadas   			          ³±±
±±³          ³ ExpN5 := Fator financeiro              			          ³±±
±±³          ³ ExpL2 := Indica se usou fator          			          ³±±
±±³          ³ ExpN6 := Valor liq. da venda           			          ³±±
±±³          ³ ExpC2 := Cond. de pagto                			          ³±±
±±³          ³ ExpN7 := Dias de vencto                			          ³±±
±±³          ³ ExpN8 := Nr. de parcelas               			          ³±±
±±³          ³ ExpA2 := array com as parcelas recalculadas		          ³±±
±±³          ³ ExpN9 := Valor restante de NCC          			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FATA701                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAtuVend(aLbxFat		,	nEntrada,	nFinanciado	,	cTipoJuros	,;
					nTotFatTel	,	lFinPro	,	nNumParc	,	nFator		,;
					lUsouFator	,	nLiq	,	cCondPag	,	nDiasVenc	,;
					nNumParcelas,	aValores,	nSobraNCC)

Local nAuxFor		:= 0						// Variavel para auxiliar o For...Next
Local aLbxFatBk		:= aClone( aLbxFat )		// Clone do array aLbxFat
Local nPosFat		:= 0						// Contador de quantas vezes entrou como <> de "FI"
Local nNaoFinanc	:= 0						// Acumulador do valor nao financiado
Local nVlrAux		:= 0                       	// Variavel auxiliar de totalizador
Local nValFrete		:= 0						// Valor do Frete
Local nVlrSub		:= 0						// Sub Total da Venda
Local nDifNCCTot	:= 0						// Diferença entre NCCs e Total da Venda
Local nValAbISS		:= 0						// Valor do ISS

lUsouFator	:= .T.
M->LQ_FATOR	:= nFator

aLbxFat		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao para calculo das parcelas, e tira o frete e a NCC Usada   ³
//³ para nao entrar no calculo de juros                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LJ220AbISS()
   nValAbISS := MaFisRet(,'NF_VALISS')
EndIf

For nAuxFor := 1 to Len( aPgtos )

	If AllTrim(aPgtos[nAuxFor][3]) <> "FI"
		AAdd( aLbxFat,{ aPgtos[nAuxFor][1], aPgtos[nAuxFor][2], aPgtos[nAuxFor][3] } )
		nNaoFinanc += aPgtos[nAuxFor][2]
		nPosFat    += 1		
	Else
		AAdd( aLbxFat,{ aLbxFatBk[nAuxFor-nPosFat][1], aLbxFatBk[nAuxFor-nPosFat][2], "FI" } )
	EndIf

Next nAuxFor

If lFinPro
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o valor financiado ³                       	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nFinanciado := 0
	nEntrada	:= 0

	For nAuxFor :=1 To Len( aLbxFat )

		If aLbxFat[nAuxFor][1] > dDataBase
			nFinanciado += aLbxFat[nAuxFor][2]

		ElseIf aLbxFat[nAuxFor][1] == dDataBase
			nEntrada += aLbxFat[nAuxFor][2]
		EndIf

	Next nAuxFor
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula a taxa de juros  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTxJuros  	:= NoRound( ( ( (  nFinanciado + nEntrada ) - ( nLiq ) ) * 100 ) / ( nLiq ),2 )
	M->LQ_JUROS	:= nTxJuros
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Zera o array aPgtos para gravar o novo calculo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPgtos := {} 
	nVlrAux := 0 
			
	For nAuxFor := 1 To Len( aLbxFat )       
		AAdd(aPgtos , { aLbxFat[nAuxFor][1], aLbxFat[nAuxFor][2], aLbxFat[nAuxFor][3], {}			,;
						NIL					, If(cPaisLoc<>"BRA",aValores[nAuxFor][_MOEDA],NIL)	,;
						If(cPaisLoc<>"BRA",aValores[nAuxFor][_EMISSAO],NIL),;
						If(AllTrim(aLbxFat[nAuxFor][3])$_FORMATEF,"1",Space(01)) } )

		nVlrAux += aLbxFat[nAuxFor][2]
	Next nAuxFor
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Total	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    nValFrete   := FTVDCalcFrete()
	nVlrSub		:= FTVDT_Subtotal(2) - ( FTVDPCCRet() + nValAbISS )
	nDifNCCTot	:= nSobraNCC
    If nNCCUsada >= (nVlrSub + nValFrete) 
		nDifNCCTot := nVlrSub + nValFrete
    EndIf
	
	FTVDT_Total( 2, ( nVlrAux + nDifNCCTot + FTVDPCCRet() + If( LJ220AbISS(), MaFisRet(,'NF_VALISS'), 0 ) ))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Parcelas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDT_TotPar( 2, nVlrAux )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o array de acrescimo. Avalia se o desconto foi concedido antes³
	//³ou depois do acrescimo.                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->LQ_JUROS > 0
		aAcrescimo[1] := nNCCUsada + nVlrAux - FTVDT_Subtotal(2) + If(aDesconto[1]==1,aDesconto[3],0) 	// Valor do acrescimo
		aAcrescimo[2] := M->LQ_JUROS		// Percentual do acrescimo
	Else
		aAcrescimo[1] := 0					// Valor do acrescimo
		aAcrescimo[2] := 0					// Percentual do acrescimo
	EndIf
Else
	nTxJuros	:= 0
	//nVlrAcrs	:= 0
	nNumParcelas:= 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aLbxFat[1][1] == dDataBase .AND. !lEntFin
		nEntrada	:= aLbxFat[1][2]
		nNumParcelas+= 1
		nFinanciado	:= nLiq - nEntrada
	Else
		nFinanciado	:= nLiq
		nEntrada	:= 0
	EndIf
EndIf

oPgtos:SetArray( aPgtos )

oPgtos:bLine := {||{aPgtos[oPgtos:nAt,1],;
					Transform(aPgtos[oPgtos:nAt,2],PesqPict("SL1","L1_VLRTOT",,aPgtos[oPgtos:nAt,4])),;
					aPgtos[oPgtos:nAt,3],aPgtos[oPgtos:nAt,4]}}

oPgtos:Refresh()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se estiver usando visualiz. sintetica atualiza o array/browse sintetico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisuSint
	aPgtosSint := FTVDMoPgt(aPgtos)
	oPgtosSint:SetArray( aPgtosSint )
	oPgtosSint:Refresh()
EndIf

aParcTef := aClone( aPgtos )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FTVDImpFatWin³ Autor ³ Vendas Clientes    ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Imprime os dados do finaciamento (fator)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDImpFatWin(ExpC1, ExpN1)							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Condicao de pagto          			              ³±±
±±³          ³ ExpN1 := Valor Total da venda                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FATA701                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpFatWin( cCondicao, nValorBase )
Local aArea 		:= GetArea()			//guarda a area atual			
Local lScrImp	 	:= If(ExistBlock("FTVD7035"), .T., .F.)	//indica se existe o PE de impressao 
Local nI 		 	:= 0					//variav. auxiliar em lacos For..next
Local aFatorTmp 	:= {}					//array das parcelas com fator
Local nFator	 	:= SL1->L1_FATOR		//Fator financ.
Local cCodAdm	 	:= SL1->L1_ADMFIN		//Adm. financ.
Local cCondPag  	:= SL1->L1_CONDPG		//Cond. de pagto
Local nTotFat	 	:= nValorBase			//Valor da venda
Local nNumParc  	:= SL1->L1_PARCELAS		//Nr. de parcelas
Local nEntrada 		:= SL1->L1_ENTRADA		//Valor da entrada
Local aValores 		:= {}					//array das parcelas recalculadas
Local nSobraNCC 	:= 0					//Valor restante da NCC
Local nValICMSSol	:= 0					//Valor do ICMS solid.
Local nVlrFSD		:= FTVDCalcFrete()		//Valor de Frete/Seguro/Despesa
Local nVlrBase		:= 0					//Valor base para uso na FTVD7CalcPgt
Local aParFator 	:= {} 					//Array usado dentro do ExecBlock FTVD7035

// Deseja imprimir o comprovante de
// Financiamento ?
// Impress„o

If (Type("lAutoExec") <> "L" .OR. !lAutoExec) .And. MsgYesNo( STR0138 + STR0139 , STR0140 ) .AND. Lj010InitPrint("O")	
	If cPaisLoc == "BRA"                              
	
		nSobraNCC 	:= If(nNCCUsada-(FTVDT_Subtotal(2)-(FTVDPCCRet()+ If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 )))>0, (FTVDT_Subtotal(2)-(FTVDPCCRet()+ If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ))), nNCCUsada)
		nValICMSSol := If( MaFisFound("NF"), MAFisRet(, "NF_VALSOL"), 0 )
                    
		nVlrBase	:= ( FTVDT_Subtotal( 2 ) - (FTVDPCCRet()+ If( FTVDAbISS(), MaFisRet(,'NF_VALISS'), 0 ))) - FTVDT_DscV( 2 ) - nVlrFSD - nSobraNCC
		aValores    := FTVD7CalcPgt( nVlrBase		,cCondicao	,NIL	,nVlrFSD,;
									NIL			,NIL		,NIL	,nValICMSSol)

	Else

		aValores := FTVD7CalcPgt( FTVDT_Total(2)	,cCondicao	,NIL	,nVlrFSD,;
								NIL				,NIL		,nMoedaCor)
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna array com as parcelas calculadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aFatorTmp := FTVDCalcFatWin( aValores	,nEntrada	,nTotFat	,nNumParc,;
								cCondPag	,cCodAdm	,nFator)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega array para impressao no Execblock ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len( aFatorTmp )
		Aadd( aParFator,{Dtoc(aFatorTmp[nI,1]) + " - " + Transform(aFatorTmp[nI,2], "@E 99,999,999.99")})
	Next nI
	
	If lScrImp
		ExecBlock("FTVD7035",.F.,.F.,{aParFator})
	Else
		// Script de impress„o para o comprovante
		// de financiamento n„o exite - Verifique se o arquivo
		// IMPFATOR.PRX e IMPFATOR._IW est„o no diret¢rio das
		// Tabelas de configuracao do Sistema. Normalmente \SIGAADV\.
		MsgStop(STR0141 + STR0142 + STR0143 + STR0144)
	EndIf
	FTVD010EndPrint("O")
EndIf

RestArea( aArea )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³FTVDCalcFatWin³Autor³ Vendas Clientes      ³ Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Calcula as parcelas com fator multiplicador.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDCalcFatWin(ExpA1,ExpN1,ExpN2,ExpN3,ExpC1,ExpC2,ExpN4)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 := Array com as parcelas      			              ³±±
±±³          ³ ExpN1 := Valor da Entrada                                  ³±±
±±³          ³ ExpN2 := Valor Total com fator                             ³±±
±±³          ³ ExpN3 := Nr. de parcelas                                   ³±±
±±³          ³ ExpC1 := Condicao de pagto                                 ³±±
±±³          ³ ExpC2 := Cod. da adm. financeira                           ³±±
±±³          ³ ExpN4 := Fator financeiro                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpA1 - Parcelas em um array multidimencional (Data - Valor)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³SigaLoja													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCalcFatWin( aValores	,nEntrada	,nTotFat	,nNumParc,;
						cCondPag	,cCodAdm	,nFator)

Local aParcFat   := {}						//Array das parcelas com fator mult.
Local aArea 	 := GetArea()				//Guarda a area anterior
Local nTotalRes  := 0						//Valor total auxiliar 
Local nDif		 := 0						//Valor de diferenca das parcelas
Local cIncideEnt := 0						//Indica se incide na entrada
Local cTipoFin   := SuperGetMV("MV_TPFATOR")//Tipo de Fator no Total ou por Parcelas
Local lLjAdmTax  := ExistBlock("FTVD7034")	//PE que retorna a taxa administrativa
Local nAdmTax    := 0						//Taxa administrativa
Local lArreFin   := SuperGetMV("MV_ARREFIN")//Tipo de arredondamento financeiro
Local nI         := 0						//variav. usada em lacos for...next

If lLjAdmTax
	nAdmTax:= ExecBlock("FTVD7034",.F.,.F.,{cCodAdm})
EndIf

DbSelectArea("SAF")
DbSetOrder(1)
DbSeek( xFilial("SAF") + cCodAdm + cCondPag )

cIncideEnt := SAF->AF_ENTRADA
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver entrada e nao incidir na entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nEntrada > 0 .AND. lEntFin) .AND. (cIncideEnt <> "S")
	nNumParcRes := nNumParc - 1
	
	nUnitFat	 	:= nTotFat
	
	If (cTipoFin == "T")                   //Fator de multiplicacao no total
		nUnitFat	 	:= (nTotFat * nFator)
		nUnitFat		:= ((nUnitFat - nEntrada) / nNumParcRes)
		
		If lArreFin
			nTotFat	:= Round(( nTotFat * nFator ),2 )
		Else
			nTotFat	:= NoRound(( nTotFat * nFator),2 )
		EndIf
		
	Else //fator de multiplicacao por parcelas
		nUnitFat		:= ((nUnitFat - nEntrada) / nNumParcRes)
		
		If lArreFin
			nTotFat	:= Round( (nUnitFat * nNumParcRes * nFator) + nEntrada, 2)
		Else
			nTotFat	:= NoRound( (nUnitFat * nNumParcRes * nFator) + nEntrada, 2)
		EndIf
		
	EndIf
	
	If lArreFin
		Aadd( aParcFat , { aValores[1][1],Round(nEntrada + nAdmTax,2) } )
	Else
		Aadd( aParcFat , { aValores[1][1],NoRound(nEntrada + nAdmTax,2) } )
	EndIf
	
	nTotalRes   := nEntrada
	For nI := 2 to Len(aValores)
		If lArreFin
			If cTipoFin == "T"					//Fator de multiplicacao no total
				Aadd( aParcFat , { aValores[nI][1],Round(nUnitFat + nAdmTax,2) } )
				nTotalRes += Round(nUnitFat,2)
			Else								//Fator de multiplicacao nas parcelas
				Aadd( aParcFat , { aValores[nI][1],Round((nUnitFat + nAdmTax) * nFator ,2) } )
				nTotalRes += Round(nUnitFat * nFator ,2)
			EndIf
		Else
			If cTipoFin == "T"					//Fator de multiplicacao no total
				Aadd( aParcFat , { aValores[nI][1],NoRound(nUnitFat + nAdmTax,2) } )
				nTotalRes += NoRound(nUnitFat,2)
			Else								//Fator de multiplicacao nas parcelas
				Aadd( aParcFat , { aValores[nI][1],NoRound((nUnitFat + nAdmTax) * nFator ,2) } )
				nTotalRes += NoRound(nUnitFat * nFator ,2)
			EndIf
		EndIf
	Next nI
	
	nNumParcRes := nNumParc
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se houver entrada e incidir na entrada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nEntrada > 0 .AND. lEntFin) .AND. (cIncideEnt == "S")
		nNumParcRes := nNumParc
		
		nUnitFat 	:= nTotFat + nAdmTax
		
		If (cTipoFin == "T")                 //Fator de multiplicacao no total
			nUnitFat 	:= (nTotFat + nAdmTax) * nFator
			nUnitFat 	:= nUnitFat / nNumParcRes
			
			If lArreFin
				nTotFat	:= Round(nTotFat * nFator,2)
			Else
				nTotFat	:= NoRound(nTotFat * nFator,2)
			EndIf
		Else                               //Fator de multiplicacao por parcelas
			nUnitFat		:= nUnitFat  / nNumParcRes
			If lArreFin
				nTotFat	:= Round(nUnitFat * nNumParcRes * nFator ,2)
			Else
				nTotFat	:= NoRound(nUnitFat * nNumParcRes * nFator ,2)
			EndIf
		EndIf
		nTotalRes	:= 0
		
		If lEntFin
			For nI := 1 to Len(aValores)
				If lArreFin
					If cTipoFin == "T"						//Fator de multiplicacao no total
						Aadd( aParcFat , { aValores[nI][1],Round(nUnitFat + nAdmTax,2)} )
						nTotalRes += Round(nUnitFat,2)
					Else									//Fator de multiplicacao nas parcelas
						Aadd( aParcFat , { aValores[nI][1],Round((nUnitFat + nAdmTax) * nFator ,2)} )
						nTotalRes += Round(nUnitFat * nFator ,2)
					EndIf
				Else
					If cTipoFin == "T"						//Fator de multiplicacao no total
						Aadd( aParcFat , { aValores[nI][1],NoRound(nUnitFat + nAdmTax,2)} )
						nTotalRes += NoRound(nUnitFat,2)
					Else									//Fator de multiplicacao nas parcelas
						Aadd( aParcFat , { aValores[nI][1],NoRound((nUnitFat + nAdmTax) * nFator ,2)} )
						nTotalRes += NoRound(nUnitFat * nFator ,2)
					EndIf
				EndIf
			Next nI
		Else
			If lArreFin
				If cTipoFin == "T"							//Fator de multiplicacao no total
					Aadd( aParcFat , { aValores[1][1],Round(nEntrada + nAdmTax,2) } )
				Else										//Fator de multiplicacao nas parcelas
					Aadd( aParcFat , { aValores[1][1],Round((nEntrada + nAdmTax) * nFator ,2) } )
				EndIf
			Else
				If cTipoFin == "T"							//Fator de multiplicacao no total
					Aadd( aParcFat , { aValores[1][1],NoRound(nEntrada + nAdmTax,2) } )
				Else										//Fator de multiplicacao nas parcelas
					Aadd( aParcFat , { aValores[1][1],NoRound((nEntrada + nAdmTax) * nFator ,2) } )
				EndIf
			EndIf
			
			For nI := 2 to Len(aValores)
				Aadd( aParcFat , { aValores[nI][1],Round(nUnitFat + nAdmTax,2)} )
				
				If lArreFin
					nTotalRes += Round(nUnitFat,2)
				Else
					nTotalRes += NoRound(nUnitFat,2)
				EndIf
			Next nI
			
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se nao houver entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		
		nTotFat := nTotFat + nAdmTax
		
		nNumParcRes := nNumParc
		
		If lArreFin
			nUnitFat 	:= Round(nTotFat * nFator ,2)	 // Vlr de Cada parc
		Else
			nUnitFat 	:= NoRound(nTotFat * nFator ,2)	 // Vlr de Cada parc
		EndIf
		
		If (cTipoFin == "T")               //Fator de multiplicacao no total
			nUnitFat := NoRound(nUnitFat / nNumParc,2)
			
			If lArreFin
				nTotFat  := Round(nTotFat * nFator,2)
			Else
				nTotFat  := NoRound(nTotFat * nFator,2)
			EndIf
		Else                               //Fator de multiplicacao por parcelas
			nTotFat		:= nUnitFat
			If lArreFin
				nUnitFat	:= Round(nUnitFat / nNumParc,2)
			Else
				nUnitFat	:= NoRound(nUnitFat / nNumParc,2)
			EndIf
		EndIf
		
		nTotalRes	:= 0
		If lEntFin
			
			For nI := 1 to Len(aValores)
				If Trim(aPgtos[nI][3]) == "FI"
					Aadd( aParcFat , { aValores[nI][1],Round(nUnitFat + nAdmTax,2)} )
					             
					If lArreFin
						nTotalRes += Round(nUnitFat,2)
					Else
						nTotalRes += NoRound(nUnitFat,2)
					EndIf
				EndIf
			Next nI
			
		Else              
			If AllTrim(aPgtos[1][3]) == "FI"
				If lArreFin
					Aadd( aParcFat , { aValores[1][1],Round(nEntrada + If(lEntFin,nAdmTax,0),2) } )
				Else
					Aadd( aParcFat , { aValores[1][1],NoRound(nEntrada + If(lEntFin,nAdmTax,0),2) } )
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso exista entrada, realizo o calculo a partir da 2 parcela³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 2 to Len(aValores)
				If Trim(aPgtos[nI][3]) == "FI"
					Aadd( aParcFat , { aValores[nI][1],Round(nUnitFat + nAdmTax,2)} )
					
					If lArreFin
						nTotalRes += Round(nUnitFat,2)
					Else
						nTotalRes += NoRound(nUnitFat,2)
					EndIf
				EndIf
			Next nI
			
		EndIf
	EndIf
EndIf

If lArreFin
	If Round(nTotFat,2) <> Round(nTotalRes,2)
		nDif := Abs(nTotalRes - nTotFat)
	EndIf
Else
	If Round(NoRound(nTotFat,2),2) <> Round(NoRound(nTotalRes,2),2)
		nDif := Abs(nTotalRes - nTotFat)
	EndIf
EndIf

If (Abs( nDif ) > 0)
	If lArreFin
		aParcFat[Len(aParcFat)][2] := Round(nUnitFat + nDif + nAdmTax,2)
	Else
		aParcFat[Len(aParcFat)][2] := NoRound(nUnitFat + nDif + nAdmTax,2)
	EndIf
	
	nTotFat += nDif
EndIf

RestArea(aArea)

Return aParcFat


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTelaFinºAutor  ³ Vendas Clientes    º Data ³  18/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela com os dados das administradoras de cartoes           º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDTelaFin( lControlaVale	, oDlgAdm	 , aDadosAdm	, aFontes	,;
							lUsaTef			, nTamAE_COD , oGetDad		, bActionBt1,;
							bActionBt2		, aHeaderMAV , aColsMAV 	, lBotaoOK	,;
							oBt1			, oBt2 		 , aAdminist 	, lCancela		,;
							aVales	   )

Local nUsado  	:= 0 	// Variavel que varre a aColsMAV
Local nX 		:= 0	// Variavel do For
Local cTipoAdm	:= Posicione("SAE", 1, xFilial("SAE")+Subs(aAdminist[1],1,TamSX3("AE_COD")[1]),"AE_TIPO")
Local aHeaderMDD	:= {}
Local aColsMDD		:= {}
Local aVP			:= {}  
Local lUsaVP		:= SuperGetMV("MV_LJVALEP",,.F.) .AND. cTipoAdm == "VP" 	// Utiliza Fidelizacao de cliente ??

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita as teclas F4, F5, F6, F7³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT	aVales	:= {}	// Info do vale compra	

FTVDTeclas( .F., .F., .F., .F. )
DEFINE MSDIALOG oDlgAdm FROM 12, 20 TO If( lControlaVale .OR. lUsaVP , 33, 27 ), 60 TITLE STR0065 OF oDlgVA 	//"Financiadora"

@ 00.3 , 01 TO 6,18.9 OF oDlgAdm
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valor do t¡tulo:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 01.0, 02.0 SAY STR0066  SIZE 10,1 FONT aFontes[1] OF oDlgAdm  		//"Valor do título:"
@ 01.0, 06.0 SAY aDadosAdm[2][1] VAR aDadosAdm[1][1] SIZE 10,1 RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
//ÚÄÄÄÄÄÄ¿
//³ Data:³
//ÀÄÄÄÄÄÄÙ
@ 02.0, 02.0 SAY STR0106  SIZE 4,1 FONT aFontes[1] OF oDlgAdm 			//"Data:"
@ 02.0, 04.0 SAY aDadosAdm[2][2] VAR aDadosAdm[1][2] SIZE 8,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
//ÚÄÄÄÄÄÄÄ¿
//³ Parc.:³
//ÀÄÄÄÄÄÄÄÙ
@ 02.0, 08.0 SAY STR0107 SIZE 5,1 FONT aFontes[1] OF oDlgAdm 		//"Parcelas:"
@ 02.0, 11.4 SAY aDadosAdm[2][3] VAR aDadosAdm[1][3] SIZE 1,1 RIGHT COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
//ÚÄÄÄÄÄ¿
//³Seq.:³
//ÀÄÄÄÄÄÙ
If cPaisLoc == "BRA"
	If lUsaTef .AND. SuperGetMV("MV_TEFMULT") .AND. !Empty(aDadosAdm[1][7])
		@ 02.0, 14.2 SAY STR0108 SIZE 3,1 FONT aFontes[1] OF oDlgAdm 		//"Seq.:"
		@ 02.0, 16.2 SAY aDadosAdm[2][7] VAR aDadosAdm[1][7] SIZE 1,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
	EndIf
Else
	If SuperGetMV("MV_TEFMULT") .AND. !Empty(aDadosAdm[1][7])
		@ 02.0, 14.2 SAY STR0108 SIZE 3,1 FONT aFontes[1] OF oDlgAdm 		//"Seq.:"
		@ 02.0, 16.2 SAY aDadosAdm[2][7] VAR aDadosAdm[1][7] SIZE 1,1 COLOR CLR_HRED FONT aFontes[1] OF oDlgAdm
	EndIf
EndIf

If (Len(aDadosAdm[1]) > 7) .AND. (aDadosAdm[1][8] == "VP")  .AND. lUsaVP
	//ÚÄÄÄÄÄÄÄ¿
	//³Número:³
	//ÀÄÄÄÄÄÄÄÙ
	If AliasIndic("MDD") .AND. SL2->(FieldPos("L2_VALEPRE")) > 0
		aDadosAdm[1][4] := PadR( aDadosAdm[1][4], TamSX3("L2_VALEPRE")[1] )
	
		@ 03.0, 02.0 SAY STR0069 OF oDlgAdm 								//"Número:"
		@ 37.0, 60.5 MSGET aDadosAdm[2][4] VAR aDadosAdm[1][4] RIGHT F3 "MDD001" VALID FTVDVldVlPre( NIL, aDadosAdm[1][4], Val( aDadosAdm[1][1] ), 2 ) SIZE 62,10 PIXEL OF oDlgAdm
		aDadosAdm[2][4]:cSx1Hlp:="L4_NUMCART"
	EndIf	
ElseIf !lUsaTef
	//ÚÄÄÄÄÄÄÄ¿
	//³Número:³
	//ÀÄÄÄÄÄÄÄÙ
	@ 03.0, 02.0 SAY STR0069 OF oDlgAdm 								//"Número:"
	@ 37.0, 60.5 MSGET aDadosAdm[2][4] VAR aDadosAdm[1][4] RIGHT SIZE 62,10 PIXEL OF oDlgAdm
	aDadosAdm[2][4]:cSx1Hlp:="L4_NUMCART"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Administradora:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 04.0, 02.0 SAY STR0070 OF oDlgAdm 									//"Administradora:"
@ 04.0, 07.5 MSCOMBOBOX aDadosAdm[2][5] VAR aDadosAdm[1][5] ITEMS aAdminist SIZE 80,40 OF oDlgAdm
aDadosAdm[2][5]:cSx1Hlp := "L4_ADMINIS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Controle do bChange da administradora financeira. Valida se existe controle de   ³
//³ vale-compras para habilitar ou desabilitar os controles ou o action do botao Ok  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDadosAdm[2][5]:bChange := { || If( FTVD_VldAdm( Substr( aDadosAdm[1][5], 1, nTamAE_COD ) ), ;
								(oBt1:bAction:=bActionBt1, If(oGetDad <> NIL,(oGetDad:oBrowse:lVisibleControl := .T., ;
								oGetDad:Refresh()),.F.) ), ( oBt1:bAction:=bActionBt2, If(oGetDad <> NIL,(oGetDad:oBrowse:lVisibleControl := .F., ;
																							oGetDad:Refresh()), .F.) )) }



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Utiliza nas próximas parcelas   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 67.0, 15.0 CHECKBOX aDadosAdm[2][6] VAR aDadosAdm[1][6] PROMPT STR0046 SIZE 90,7 WHEN !lUsaVP PIXEL OF oDlgAdm

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vale Compra - Se o cliente utiliza campanha de fidelizacao e a                   ³
//³forma de pagamento for VA, o Sistem assume que o pagamento                        ³
//³e vale compra e solicita o numero do vale compra                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lControlaVale
	aHeaderMAV := {}
	aColsMAV   := {}
	
	Aadd(aHeaderMAV,{RTrim(RetTitle("MAV_CODIGO")),"MAV_CODIGO","@!",;   //"Codigo"
	15,0,"FTVDPesqVale()",Nil,"C","",,,,,".F.",,,,})
	
	Aadd(aHeaderMAV,{RTrim(RetTitle("MAV_VALOR")),"MAV_VALOR","@E 9,999,999.99",;   //"VALOR"
	15,0,"",Nil,"N","",,,,,".F.",,,,})
	
	If MAV->(FieldPos( "MAV_DTVALI" )) > 0
		Aadd(aHeaderMAV,{RTrim(RetTitle("MAV_DTVALI")),"MAV_DTVALI","@!",;   //"VALIDADE"
						 15,0,"",Nil,"D","","V",,,,".F.",,,,})  
	EndIf					 			



	nUsado := Len(aHeaderMAV)
	aColsMAV := Array( 1 , (nUsado+1) )
	aColsMAV[1,nUsado+1] := .F.
	For nX := 1 To nUsado
		aColsMAV[1, nX] := CriaVar(aHeaderMAV[nX,2],.T.)
	Next nX
	
	oGetDad := MsNewGetDados():New(	87, 08, 140, 150, ;
									GD_INSERT + GD_DELETE + GD_UPDATE,;
									"AllwaysTrue"	,	;
									"AllwaysTrue"	, 	;
									Nil				, 	;
									{"MAV_CODIGO"} 	, 	;
									NIL				, 	;
									999				, 	;
									NIL				,	;
									NIL				,	;
									NIL				,	;
									oDlgAdm			,	;
									aHeaderMAV		,	;
									aColsMAV 			)
	oGetDad:oBrowse:lVisibleControl:= FTVD_VldAdm( Substr( aDadosAdm[1][5], 1, nTamAE_COD ) )
	oGetDad:Refresh()
ElseIf lUsaVP
	If AliasInDic("MDD")
		SX3->( dbSetOrder(2) )
		SX3->( dbSeek( "MDD_CODIGO" ) )
		aHeaderMDD := {}
		SX3->( aAdd( aHeaderMDD,{	X3TITULO()		,;	//01 Titulo
									X3_CAMPO		,;	//02 Campo	
									X3_PICTURE		,;	//03 Picture
									X3_TAMANHO		,;	//04 Tamanho
									X3_DECIMAL		,;	//05 Decimal
									"FTVD01BGRVP()"	,;	//06 Valid
									Nil				,;	//07 Usado
									X3_TIPO			,;	//08 Tipo
									X3_ARQUIVO		,;	//09 Arquivo
									X3_CONTEXT		,;	//10 Contexto
									X3_CBOX			,;	//11 CBOX
									""				,;	//12 Relaxao
									".T."			,;	//
									" "				,;	//14 Visual
									" "				,;	//15 VldUser
									X3_PICTVAR		}))	//16 PictVar
		
		SX3->( dbSeek( "MDD_VALOR" ) )
		SX3->( aAdd( aHeaderMDD,{	X3TITULO()		,;	//01 Titulo
									X3_CAMPO		,;	//02 Campo	
									X3_PICTURE		,;	//03 Picture
									X3_TAMANHO		,;	//04 Tamanho
									X3_DECIMAL		,;	//05 Decimal
									" "				,;	//06 Valid
									Nil				,;	//07 Usado
									X3_TIPO			,;	//08 Tipo
									X3_ARQUIVO		,;	//09 Arquivo
									X3_CONTEXT		,;	//10 Contexto
									X3_CBOX			,;	//11 CBOX
									"0"				,;	//12 Relaxao
									".T."			,;	//
									"V"				,;	//14 Visual
									" "				,;	//15 VldUser
									X3_PICTVAR		}))//16 PictVar
		
		aColsMDD := {}
		aAdd( aColsMDD, { Space(TamSX3("MDD_CODIGO")[1]), 0, .F. } )
		
		oValePre := MsNewGetDados():New(	87, 08, 140, 150, ;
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
											oDlgAdm			,;
											aHeaderMDD		,;
											aColsMDD		)
	EndIf											
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o bloco de codigo da acao do botao OK quando houver controle  ³
//³ de vale-compras                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bActionBt1 := { || ( lBotaoOk := FTVDCtrVale(oGetDad:aCols), If( lBotaoOk, aVale:=oGetDad:aCols, Nil), If( lBotaoOk, oDlgAdm:End(), Nil) ) }
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o bloco de codigo da acao do botao OK quando nao houver       ³
//³ controle de vale-compras                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bActionBt2 := { || ( lBotaoOk := .T., oDlgAdm:End() ) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o bloco de codigo da acao do botao OK quando houver controle  ³
//³ de vale-presente                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bActionBt3 := {|| If( FTVDVldOkVP( oValePre:aCols, Val(aDadosAdm[1][1]) ), ( lBotaoOk := .T., aVP := aClone( oValePre:aCols ), oDlgAdm:End() ), nil ) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o botao Ok dependendo do controle de vale-compras             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lControlaVale
	DEFINE SBUTTON oBt1 FROM 145, 088 TYPE 1 ENABLE OF oDlgAdm
	oBt1:bAction := bActionBt1
ElseIf lUsaVP
	DEFINE SBUTTON oBt1 FROM 145, 088 TYPE 1 ENABLE OF oDlgAdm
	oBt1:bAction := bActionBt3
Else
	DEFINE SBUTTON oBt1 FROM 100, 088 TYPE 1 ENABLE OF oDlgAdm
	oBt1:bAction := bActionBt2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o botao de cancelamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE SBUTTON oBt2 FROM If( lControlaVale .OR. lUsaVP , 145, 100 ),121.1 TYPE 2 ACTION (lCancela := .T.,oDlgAdm:End()) ENABLE OF oDlgAdm

ACTIVATE MSDIALOG oDlgAdm CENTERED
If lUsaVP
	aDadosAdm[1][4] := {}
	aEval( aVP, {|x| If( !x[Len(x)], aAdd( aDadosAdm, { x[1], x[2] } ), nil ) } )
EndIf
FTVDTeclas( .T., .T., .T., .T. )

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDEmitTerºAutor ³ Vendas Clientes    º Data ³  04/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra ou esconde os Nome do emitente nos dados do Cheque  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ void FTVDEmitTer( ExpA1, ExpO1 )                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpL1 -	Array com os dados do cheque                      º±±
±±º			 ³ ExpO1 -  Objeto de dialogo para informar os dados do Chequeº±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDEmitTer(aDadosChq, oDlgChq)   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cheque de terceiros esta desabilitado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadosChq[1][12]       
	aDadosChq[2][14]:Enable()	
Else
	aDadosChq[2][14]:Disable()       
EndIf	

aDadosChq[2][14]:Refresh()
oDlgChq:Refresh() 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDTELAALTPGºAutor  ³ Vendas Clientes    º Data ³  10/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de alteracao da forma de pagamento                     º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Objeto pagamento                                     º±±
±±º          ³    2 - Objeto de Tela                                       º±±
±±º          ³    3 - Objeto da data                                       º±±
±±º          ³    4 - Objeto do valor                                      º±±
±±º          ³    5 - Objeto da forma de forma de pagamento                º±±
±±º          ³    6 - Objeto do check de pagamento                         º±±
±±º          ³    7 - Objeto do parcelamento                               º±±
±±º          ³    8 - Objeto do cartao                                     º±±
±±º          ³    9 - Objeto da emissao                                    º±±
±±º          ³   10 - Objeto do pagamento                                  º±±
±±º          ³ExpC1 - Codigo da forma de pagamento                         º±±
±±º          ³ExpL1 - Visualizacao sintetizada                             º±±
±±º          ³ExpC2 - Identificacao do ID do cartao                        º±±
±±º          ³ExpC3 - Forma de pagamento                                   º±±
±±º          ³ExpN1 - Numero de parcelos                                   º±±
±±º          ³ExpA1 - Array das formas de pagamento                        º±±
±±º          ³ExpA2 - Array DO aPgtos				                       º±±
±±º          ³ExpL2 - Aplica para as proximas parcelas                     º±±
±±º          ³ExpD1 - Aplica para as proximas parcelas                     º±±
±±º          ³ExpN1 - Define qual tela utilizar                            º±±
±±º          ³ExpO11- Objeto da moeda                                      º±±
±±º          ³ExpC4 - Variavel de moeda                                    º±±
±±º          ³ExpA3 - Array com as moedas                                  º±±
±±º          ³ExpA4 - Array com as moedas                                  º±±
±±º          ³ExpN2 - Moeda corrente                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³NIL                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701B                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDTELAALTPG(oDlgPgto	, oDlgVA	, oData		, oValor	, ;
						    oForma		, oCheckPag	, oParc		, oCart		, ;
						    oEmissao    , oPgtos	, dData		, nValor	, ;
						    aFormas		, aPgtos	, nLinha	, cCodForma	, ;
						    lVisuSint	, cFormaId	, cForma	, nParc		, ;
						    aFormPgtos	, lCheckPag , lConfirma	, dEmissao	, ;
						    nTela		, oMoeda    , cMoeda 	, aMoeda 	, ; 
						    aValores 	, nMoedaParc, lSenha	, lTefPendCS, ;
						    oCheque		, cChequeId	)


Local 	lRet	:= .T.
Local oIDCart

DEFAULT lSenha	:= .T.		//Variavel utilizada para pedir senha de liberacao para alterar parcelas
DEFAULT oCheque		:= nil
DEFAULT cChequeId	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario pode utilizar condicoes negociadas     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lSenha
	lRet := FTVDProfile( 9 )
EndIf

If lRet
	If nTela == 1
		DEFINE MSDIALOG oDlgPgto TITLE STR0045 FROM 0,0 TO 15,41 OF oDlgVA  //"Pagamento"
		@ 0.3,1 TO 7,18.9 OF oDlgPgto
		
		@ 1,2    SAY STR0004 SIZE 10,1  			//"Data"
		@ 1,7.5  MSGET oData VAR dData RIGHT SIZE 45,08 VALID (dData >= dDatabase)
		oData:cSx1Hlp:="L4_DATA"
		
		@ 2,2    Say STR0005 SIZE 10,1 			//"Valor"
		@ 2,7.5  MSGET oValor VAR nValor	RIGHT SIZE 55,08 PICTURE PesqPict("SL1","L1_VLRTOT") VALID(If (nValor < 0,(MsgStop(STR0096), .F.),.T.)) // Valor nao permitido para esse campo.
		oValor:cSx1Hlp:="L4_VALOR"
		
		
		@ 3,2    Say STR0006 SIZE 10,1 			//"Forma Pgto"
		@ 3,7.5  MSCOMBOBOX oForma VAR cForma ITEMS aFormas OF oDlgPgto SIZE 75,55 ;
		   			WHEN  (nLinha > 0)
		  	   		oForma:cSx1Hlp:="L4_FORMA"
		
		If SuperGetMV("MV_TEFMULT") .AND. lVisuSint .AND. ((nLinha == 0 .And. !(cCodForma $ "CH")) .Or. (nLinha > 0))
		   @ 4,2    Say oIDCart VAR STR0104 SIZE 10,1 	//"ID Cartão"
		  		   @ 4,7.5  MSGET oCart VAR cFormaId RIGHT SIZE 15,08 PICTURE PesqPict("SL4","L4_FORMAID") ;
		  		   		    WHEN  FTVDWhenID(nLinha,cForma,@cFormaId,oCart,oIDCart) VALID FTVDValidID(cForma,@cFormaId, lTefPendCS)
		    			oCart:cSx1Hlp:="L4_FORMAID"
		EndIf
		
		If cPaisLoc == "ARG" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0) .AND. (cCodForma $ "CH")
		   @ 4,2    Say STR0171 SIZE 10,1 	//"ID Cheque"
		  		   @ 4,7.5  MSGET oCheque VAR cChequeId RIGHT SIZE 15,08 PICTURE PesqPict("SL4","L4_CHEQID") ;
		  		   		    WHEN  FTVDWhenChID(nLinha,cForma,@cChequeId) VALID FTVDValChID(cForma,@cChequeId)
		    			oCheque:cSx1Hlp:="L4_CHEQID"
		EndIf
		
		If lVisuSint .AND. (nLinha == 0 .AND. cCodForma $ _FORMATEF )
			@ 5,2    Say STR0040 SIZE 10,1 		//"Parcelas"
			@ 5,7.5  MSGET oParc VAR nParc	RIGHT SIZE 15,08 PICTURE "99" VALID(If (nParc < 1 ,(MsgStop(STR0096), .F.),.T.)) // Valor nao permitido para esse campo
		 	  	            oParc:cSx1Hlp:=""
		EndIf
		   
		If nLinha > 0 .AND. ;
			nLinha < Len(aPgtos) .AND. ;
			!IsMoney(aFormPgtos[Ascan(aFormPgtos,{|x| AllTrim(Upper(x[2]))==AllTrim(Upper(cForma))})][1])
			@ 80,16  CHECKBOX oCheckPag VAR lCheckPag PROMPT STR0046 SIZE 90,8 OF oDlgPgto //"Utiliza nas próximas parcelas"
		   	  	            oCheckPag:cSx1Hlp:=""
		EndIf
		
		DEFINE SBUTTON FROM 100,095 	TYPE 1 ACTION (lConfirma := .T., oDlgPgto:End()) ENABLE
		DEFINE SBUTTON FROM 100,124.1 	TYPE 2 ACTION (oDlgPgto:End()) ENABLE
		
		ACTIVATE MSDIALOG oDlgPgto CENTERED
		
	Else
		DEFINE MSDIALOG oDlgPgto TITLE STR0045 FROM 0,0 TO 17,41 OF oDlgVA  //"Pagamento"
	   	@ 0.3,1 TO 9,18.9 OF oDlgPgto
		
	   	@ 1,2    SAY STR0079 SIZE 10,1   //"Emissao"
	   	@ 1,7.5  MSGET oEmissao VAR dEmissao RIGHT SIZE 45,08 VALID FTVDDtEmis(dEmissao, dData, cForma, oPgtos, @aPgtos)
	                
	   	@ 2,2    SAY STR0080 SIZE 10,1   //"Vencimento"
	   	@ 2,7.5  MSGET oData VAR dData RIGHT SIZE 45,08 VALID (IIf(cPaisLoc == "ARG", (dData >= dEmissao), (dData >= dDatabase)))
			
	   	@ 3,2    Say STR0005 SIZE 10,1 //"Valor"
	   	@ 3,7.5  MSGET oValor VAR nValor RIGHT SIZE 55,08 PICTURE PesqPict("SL1","L1_VLRTOT")
			
	   	@ 4,2    Say STR0006 SIZE 10,1 //"Forma Pgto"
	   	@ 4,7.5  MSCOMBOBOX oForma VAR cForma ITEMS aFormas OF oDlgPgto SIZE 75,55
	
	   	@ 5,2    Say STR0078 SIZE 10,1  //"Moeda"
	   	@ 5,7.5  MSCOMBOBOX oMoeda VAR cMoeda ITEMS aMoeda OF oDlgPgto SIZE 75,55 WHEN .F.
	
	   	If SuperGetMV("MV_TEFMULT") .AND. lVisuSint .AND. !(cCodForma $ "CH")
			@ 6,2    Say oIDCart SIZE 10,1 	//"ID Cartão"
		   	@ 6,7.5	MSGET oCart VAR cFormaId RIGHT SIZE 15,08 PICTURE PesqPict("SL4","L4_FORMAID") ;
		   			WHEN  FTVDWhenID(nLinha,cForma,@cFormaId,oCart,oIDCart) VALID FTVDValidID(cForma, @cFormaId)
	  				oCart:cSx1Hlp:="L4_FORMAID"
	   	EndIf
	   	
	   	If cPaisLoc == "ARG" .AND. (cCodForma $ "CH") .AND. (SL4->(FieldPos("L4_CHEQID")) > 0)
			@ 6,2    Say STR0171 SIZE 10,1 	//"ID Cheque"
		   	@ 6,7.5	MSGET oCheque VAR cChequeId RIGHT SIZE 15,08 PICTURE PesqPict("SL4","L4_CHEQID") ;
		   			WHEN  FTVDWhenChID(nLinha,cForma,@cChequeId) VALID FTVDValChID(cForma, @cChequeId)
	  				oCheque:cSx1Hlp:="L4_CHEQID"
	   	EndIf
	
	   	//"Conversao"
	   	If Len(aMoeda) > 1
			@ 37,118 BUTTON STR0081 SIZE 30,13 ACTION (FTVDConvMoeda(	@cMoeda	, @oMoeda	, @nValor, @oValor, ;			//"Conversao"
																		aMoeda	, @aValores , @nMoedaParc)) OF oDlgPgto PIXEL
	   	EndIf            
	   	@ 90,16  CHECKBOX oCheckPag VAR lCheckPag PROMPT STR0046 SIZE 95,8 OF oDlgPgto //"Utiliza nas próximas parcelas"
		
	   	DEFINE SBUTTON FROM 110,095 	  TYPE 1 ACTION (If(lLayAway,oDlgPgto:End(),(lConfirma := .T., oDlgPgto:End()))) ENABLE
	   	DEFINE SBUTTON FROM 110,124.1  TYPE 2 ACTION (oDlgPgto:End()) ENABLE
		
	   	ACTIVATE MSDIALOG oDlgPgto CENTERED
	
	EndIf

EndIf
   	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDCalcFrete	 ³ Autor ³ Vendas Clientes  ³ Data ³ 25/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula o Frete da venda                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FTVDCalcFrete()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna o valor do frete                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Sigaloja - Venda Assistida                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDCalcFrete(lJob,lICMSSolid,nIcmSolDif)

Local nValFrete := 0       // Valor do frete
Local nIcmSolOri:= 0		// valor do ICMS Solidario SEM frete
Local nIcmSolAtu:= 0		// valor do ICMS Solidario COM frete

DEFAULT lJob 		:= .F.
DEFAULT lICMSSolid	:= .F.	// Possui calculo de ICMS Solidario
DEFAULT nIcmSolDif	:= 0	// diferenca entre ICMS Solidario com e sem frete

If lJob
	If !(SL1->L1_TPFRET == "0" .OR. SL1->L1_TPFRET == "S" ) // Apenas quando CIF ou FOB
		nValFrete := SL1->L1_FRETE + SL1->L1_DESPESA + SL1->L1_SEGURO
	EndIf
Else
	If !(M->LQ_TPFRET == "0" .OR. M->LQ_TPFRET == "S") // Apenas quando CIF ou FOB
		nValFrete := M->LQ_FRETE + M->LQ_DESPESA + M->LQ_SEGURO
	EndIf
EndIf

//Trata item com Substituicao Tributaria e calculo de despesas
If lICMSSolid  .AND. !lJob .AND. nValFrete <> 0 .AND. MaFisFound("NF")   

	//Obtem o valor do ICMS solidario retido, sem o valor do Frete na BC	
	nIcmSolOri := FTVDVlrIcmsSol()
	//Aplica o valor da frete
	MafisAlt("NF_DESPESA", nValFrete)		
	//Obtem o valor do ICMS Solidario com o valor do frete na BC
	nIcmSolAtu := FTVDVlrIcmsSol()
	//se os valores forem iguais, mantemos o valor, caso contrario, obtemos a diferenca
	nIcmSolDif := IIf( nIcmSolAtu == nIcmSolOri, nIcmSolAtu, nIcmSolAtu - nIcmSolOri ) 
	  
    //impede a alteração do total qdo o ICMS_Solidario = 0 pois se na finalização de orçamento tiver 
    //frete e acrescimo na condição ele retorna ao valor bruto e depois acaba dando um troco
	If nIcmSolAtu > 0 .OR. nIcmSolOri > 0
		FTVDT_Total( 2, MafisRet(,"NF_TOTAL"))
	EndIf

EndIf

Return nValFrete                                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FTVDlAtuCond	 ³ Autor ³ Vendas Clientes  ³ Data ³ 15/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza a variavel lAtuCond (tipo STATIC) para o usuario  ³±±
±±³          ³ possa adicionar/alterar itens no mesmo orcamento mesmo que ³±±
±±³          ³ a opcao "Alterar Parcelas" (no perfil do caixa) esteja     ³±±
±±³          ³ bloqueada. (BOPS 129656)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - Conteudo que ira' atualizar a variavel lAtuCond    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum					                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Sigaloja - Venda Assistida                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Chamada   ³ FATA701C.prw - funcao FTVDGravacao()                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FTVDlAtuCond(lConteudo)  

If ValType(lConteudo) == "L"
	lAtuCond := lConteudo
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSaldoBFºAutor  ³ Vendas Clientes    º Data ³  10/10/2007 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que faz a validacao do lote digitado nos detalhes   º±±
±±º          ³ da venda Assistida.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Armazem do produto(opcional)                       º±±
±±º          ³ ExpC2 - Lote do produto(opcional)                          º±±
±±º          ³ ExpC3 - Sublote do produto(opcional)                       º±±
±±º          ³ ExpN4 - Quantidade solicitada para o produto(opcional)     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDSaldoBF()

Local aArea		:= GetArea()														//Salva área atual
Local lRet		:= .T.																//Retorno da funcao, liberando ou nao o campo para edicao
Local nPosProd	:= Ascan(aHeaderDet,{|x| Alltrim(Upper(x[2])) == "LR_PRODUTO"}) 	//Guarda posicao do campo LR_PRODUTO para procura no aColsDet
Local nPosQtde	:= Ascan(aHeader,   {|x| Alltrim(Upper(x[2])) == "LR_QUANT"})   	//Guarda posicao do campo LR_QUANT para procura no aCols
Local nPorLoc	:= Ascan(aHeaderDet,{|x| Alltrim(Upper(x[2])) == "LR_LOCALIZ"}) 	//Guarda posicao do campo LR_LOCALIZ para procura no aColsDet
Local nPosSer		:= Ascan(aHeaderDet,{|x| Alltrim(Upper(x[2])) == "LR_NSERIE"}) 	//Guarda posicao do campo LR_NSERIE para procura no aColsDet
Local nCount		:= 0																//Variável de controle For Next	
Local nQuant		:= 0																//Quantidade do Produto
Local nTamNumSerie	:= TamSX3("BF_NUMSERI")[1]											//Tamanho do campo Serie do endereco
Local cLocal		:= M->LR_LOCAL														//Armazem (Local) em que o produto foi vendido
Local cLocaEnd		:= M->LR_LOCALIZ													//Endereço selecionado
Local cProduto		:= aColsDet[n][nPosProd]											//Produto selecionado 
Local cSerSBF		:= Space(nTamNumSerie)												//Serie do endereco
 
M->LR_NSERIE		:= FTVDVerSeri(@cSerSBF,cLocal,cLocaEnd,cProduto)
cSerSBF				:= PADR(M->LR_NSERIE, nTamNumSerie)

If Localiza(cProduto) // Valida se o produto possui as configurações para trabalhar com Localização Física
	For nCount := 1 to Len(aCols)
		If !aCols[nCount][(len(aHeader)+1)] .AND. (cProduto == aCols[nCount][nPosProd]) 
			If (nCount == n)// Se for a mesma linha, não tenho gravado o Endereço no AcolsDet
				nQuant += aCols[nCount][nPosQtde] 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Não é a linha atual, só trato os endereços iguais e se sao das mesmas series ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf (aColsDet[nCount][nPorLoc] ==  cLocaEnd)  .AND. ( aColsDet[nCount][nPosSer] == cSerSBF )  
				nQuant += aCols[nCount][nPosQtde]
			EndIf	 		
			IF nQuant > SaldoSBF(cLocal,cLocaEnd,cProduto,cSerSBF,NIL,NIL,.F.,NIL) // Função SaldoSBF retorna a quantidade disponível no endereço
				lRet := .F.
				Exit			
		    EndIf
		EndIf 
    Next nCount
EndIf
            
If !lRet
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		Aviso(STR0148,STR0157,{STR0003},2)	// "A quantidade disponível neste Endereço não é suficiente para suprir a quantidade informada."
	Else
		ConOut(STR0157)
	EndIf	
EndIf

RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVerSeri ºAutor  ³Venda Clientes      º Data ³  03/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se no determinado endereco possui diversas se'ries º±±
±±º          ³para montar uma tela de escolha, existindo apenas um        º±±
±±º          ³faz o preenchimento do campo se'rie automata'co.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 - Serie do produto                                   º±±
±±º          ³ ExpC2 - Armazem (Local) em que o produto foi vendido       º±±
±±º          ³ ExpC3 - Endereço selecionado		                          º±±
±±º          ³ ExpN4 - Produto Selecionado                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±  
±±ºRetorno   ³ Nulo                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDVerSeri(cSerSBF,cLocal,cLocaEnd,cProduto) 

Local aSerSBF   := {}			 //Array com as Series
Local oDlgSerie                  //Objeto Tela para selecionar a serie caso tenha mais de uma
Local oQualSer                   //Objeto List para listar as series
Local nVarQ     := 0             //Variavel que armazena o item do listbox

DEFAULT cSerSBF :=""
DEFAULT cLocal  :=""
DEFAULT cLocaEnd:=""
DEFAULT cProduto:=""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop que carrega as series existentes para o determinado endereco³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SBF")
DbSetOrder(1)      //BF_LOCALIZ + BF_PRODUTO + BF_NUMSERIE + BF_LOTECIL + BF_NUMLOTE
If DbSeek(xFilial("SBF") + cLocal + cLocaEnd + cProduto)
	While !EOF() .AND. ( xFilial("SBF") + cLocal + cLocaEnd + cProduto == ;
		SBF->BF_FILIAL + SBF->BF_LOCAL + SBF->BF_LOCALIZ + SBF->BF_PRODUTO )
		Aadd(aSerSBF,{Alltrim(SBF->BF_NUMSERI),Alltrim(SBF->BF_LOCALIZ)})
		DbSkip()
		Loop
	End	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso a quantidade de series para esse endereco ³ 
	//³seja maior que 1 monta a tela com os mesmos    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aSerSBF) > 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Series/Endereço     ³          	
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlgSerie TITLE STR0159 From 10,30 To 19.7,68;		// "Séries do Endereço"
	   	OF GetWndDefault()
		
	 	@ .5,.80 LISTBOX oQualSer VAR nVarQ Fields HEADER STR0160,STR0161 SIZE 130,42; // "Serie"  / "Endereço"
	 	ON DBLCLICK (oQualSer:Refresh(),cSerSBF :=aSerSBF[oQualSer:nAT,1],oDlgSerie:End()) NOSCROLL
		
		oQualSer:SetArray(aSerSBF)
	 	oQualSer:bLine := { || {aSerSBF[oQualSer:nAT,1],aSerSBF[oQualSer:nAT,2]}}
		
	 	DEFINE SBUTTON FROM 51,078 TYPE 1 ACTION (cSerSBF :=aSerSBF[oQualSer:nAT,1],oDlgSerie:End())ENABLE OF oDlgSerie
		
		DEFINE SBUTTON FROM 51,107 TYPE 2 ACTION (oDlgSerie:End()) ENABLE OF oDlgSerie
		
		ACTIVATE MSDIALOG oDlgSerie CENTERED
	Else    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso tenha  apenas uma serie para o endereco  ³ 
		//³faz o preenchimento automatico do campo serie ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aSerSBF) == 1   
			cSerSBF := aSerSBF[1][1] 
		EndIf	
	EndIf	  
EndIf

Return (cSerSBF)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDZeracCondSE4  ºAutor  ³Venda Clientes      º Data ³  12/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que zera a variavel statica cCondSE4						º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ 																	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±  
±±ºRetorno   ³ Nulo                                                      		º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºUso       ³ SIGALOJA                                                  		º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDZeracCondSE4()

If ValType(cCondSE4) <> "U"
	cCondSE4 := ""
EndIf	

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldOkVPºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o valor dos vales informados                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FRTA271G                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDVldOkVP( aCols, nValor )
Local lRet	:= .T.
Local nSoma := 0

aEval( aCols, {|x| nSoma += If( !x[Len(x)], x[2], 0 ) } )

If nSoma <> nValor
	lRet := .F.
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		Aviso(STR0001, STR0165+Alltrim(Transform(nSoma, "@E 999,999.99"))+STR0166+;//"Atenção"#"O valor dos vales presentes informados ("#") é diferente "
					   STR0167+Alltrim(Transform(nValor,"@E 999,999.99"))+")."+Chr(13)+;//"do valor informado na forma de pagamento ("
					   STR0168, {STR0003} )  //"Corrija as informações antes de prosseguir." # "Ok"
	Else
		ConOut(	STR0165+Alltrim(Transform(nSoma, "@E 999,999.99"))+STR0166+;//"Atenção"#"O valor dos vales presentes informados ("#") é diferente "
				STR0167+Alltrim(Transform(nValor,"@E 999,999.99"))+")."+Chr(13)+;//"do valor informado na forma de pagamento ("
				STR0168)
	EndIf				   
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVD01BGRVPºAutor  ³ Vendas Clientes    º Data ³  29/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida o codigo do vale presente digitado                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVD01BGRVP()
Local oSvc					// WebService
Local lRet		:= .T.		// Variavel de retorno
Local cMsg		:= ""		// Mensagem de erro
Local nFor		:= 0		// Variavel de laco

// Verifica duplicidade de codigos
For nFor := 1 to Len( aCols )
	If nFor <> n .AND. aCols[nFor][1] == &(ReadVar())
		cMsg := STR0169 //"Vale presente já informado."
		lRet := .F.
	EndIf
Next nFor

If lRet
	cMsg := FTVDVldVP( "", &(ReadVar()), 0, 2 )
	
	If Empty( cMsg )
		GDFieldPut( "MDD_VALOR", Posicione("MDD",1,xFilial("MDD")+&(ReadVar()), "MDD_VALOR") )
	EndIf
EndIf

If !Empty( cMsg )
	If Type("lAutoExec") <> "L" .OR. !lAutoExec     
		Aviso( STR0001, cMsg, {STR0003} )  //"Atenção"#"Ok"
	Else
		ConOut(cMsg)
	EndIf	
EndIf

Return Empty( cMsg )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAltCF  ºAutor  ³Vendas Clientes     º Data ³  15/04/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera a TES e o CFOP no ListBox de acordo com TES informadaº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAltCF()
Local lRet 			:= .F.		// Retorno da funcao
Local nPosTES		:= 0       // Posicao da TES
Local nPosCF		:= 0       // Posicao do Cod. Fiscal
Local aAreaAnt 		:= GetArea()
Local aDadosCfo     := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPosTES		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TES"})
nPosCF		:= Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_CF"})

dbSelectArea('SF4')
dbSetOrder(1)
dbSeek(xFilial('SF4')+M->LR_TES)
If nPosTES > 0 .AND. nPosCf > 0
	aColsDet[n][nPosTes]	:= SF4->F4_CODIGO
	
	If cPaisLoc=="BRA"		
	 	Aadd(aDadosCfo,{"OPERNF","S"})
	 	Aadd(aDadosCfo,{"TPCLIFOR",SA1->A1_TIPO})
	 	Aadd(aDadosCfo,{"UFDEST",SA1->A1_EST})
	 	Aadd(aDadosCfo,{"INSCR", SA1->A1_INSCR})
		If SA1->(FieldPos("A1_CONTRIB")) > 0 		 	
			Aadd(aDadosCfo,{"CONTR", SA1->A1_CONTRIB})
		EndIf	
		aColsDet[n][nPosCF]	 := MaFisCfo(,SF4->F4_CF,aDadosCfo)
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza CFO de devido a nao correspondencia do CFO estadual  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Left(aColsDet[n][nPosCF],4) == "6405"
			aColsDet[n][nPosCF] := "6404"+SubStr(aColsDet[n][nPosCF],5,Len(aColsDet[n][nPosCF])-4)
		Endif	
			
	Else
		aColsDet[n][nPosCF]	:=SF4->F4_CF
	EndIf
	
	aDadList[1][3] 			:= aColsDet[n][nPosTes]
	aDadList[1][4] 			:= aColsDet[n][nPosCF]
	oListDetIt:Refresh()
	lRet	:= .T.
EndIf

RestArea(aAreaAnt)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDAltTes ºAutor  ³Vendas CRM          º Data ³  07/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera a TES do produto na linha atual                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - TES atribuida ao produto                            º±±
±±º          ³ExpL2 - Controla se existe TEF Pendente da CLISITEF         º±±
±±º          ³ExpA3 - Guarda a transacao TEF Pendente da CLISITEF         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDAltTes(cNovaTes, lTefPendCS, aTefBKPCS)

Local aArea			:= GetArea()																	// Salva o posicionamento atual
Local nVlrItem		:= 0 																			// Variavel utilizada para recalculo do valor da venda no caso de alteracao do TES
Local nVlrTotal		:= 0 																			// Variavel utilizada para recalculo do valor da venda no caso de alteracao do TES
Local nPosVlItem    := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]   	// Posicao do Valor Total do Item
Local nPosProd  	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]   	// Posicao do Produto

Local nPQuant  	    := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]   		// Posicao da Quantidade
Local nPDesc     	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]   		// Posicao do  Desconto
Local nPValDesc  	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]   		// Posicao do  Desconto
Local nPPrcTab  	:= aPosCpoDet[Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_PRCTAB"})][2] // Posicao do Preço de Tabela
Local nPValFrete  	:= aPosCpoDet[Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALFRE"})][2] // Posicao do Valor do Frete
Local nPValSeg  	:= aPosCpoDet[Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_SEGURO"})][2] // Posicao do Valor do Seguro 
Local nPValDes  	:= aPosCpoDet[Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_DESPESA"})][2]// Posicao do Valor da Despesa
Local nAliq	   		:= 0
Local nValIPI 		:= 0
Local nBasIpiUni    := 0 
Local nQuant 
Local nPrcTab 
Local nDesc 
Local nValDesc
Local nValFrete
Local nValSeg  
Local nValDes  
Local cTipoCalc   	:= SuperGetMv( "MV_IPIBRUT" )													//Captura o parametro MV_IPIBRUT
Local nTamL2_PRC    := TamSX3( "L2_PRCTAB" )[2]														// Tamanho do campo L2_PRCTAB
Local nTamL2_VAL  	:= TamSX3( "L2_VALIPI" )[2] 													// Tamanho do campo L2_VALIPI

If Type("nDecimais")=="U"
   nDecimais  := 2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o valor do item antes de alterar o TES              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrItem := If( MaFisFound("IT",n), MaFisRet( n, "IT_TOTAL" ), aCols[n][nPosVlItem] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao fiscal para alterar o TES e altera o CFOP     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisAlt("IT_TES", cNovaTes, n)
aColsDet[n][aScan(aHeaderDet,{ |ExpA1| AllTrim( ExpA1[2] ) == "LR_CF" })] := MaFisRet(n, "IT_CF")

DbSelectArea( "SF4" )
DbSetOrder( 1 )
IF DbSeek( xFilial("SF4")+cNovaTes)
	
	nQuant := aCols[n][nPQuant]
	nPrcTab := aColsDet[n][nPPrcTab] 
	nDesc := aCols[n][nPDesc]
	nValFrete := aColsDet[n][nPValFrete] 
	nValSeg   := aColsDet[n][nPValSeg]
	nValDes   := aColsDet[n][nPValDes]
	
	If  SF4->F4_IPI == "S" 
		If !Empty(SF4->F4_TPIPI)
			cTipoCalc := SF4->F4_TPIPI
		EndIf
				
		SB1->( DbSetOrder( 1 ) )
		SB1->( DbSeek( xFilial( "SB1" ) + aCols[n][nPosProd] ) )
		nAliq	:= SB1->B1_IPI 
		nValIPI	:= SB1->B1_VLR_IPI * nQuant 
	
	  	If nAliq <> 0 .OR. nValIPI > 0
			nBasIpiUni := Round( ( nPrcTab * nQuant ) * IIF( SF4->F4_BASEIPI > 0, SF4->F4_BASEIPI / 100, 1 ), nTamL2_PRC )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O Frete, o seguro e o desconto deve ser somado ao valor da base do IPI, e não ao preço de venda e ³
			//³depois multiplicado a qtde.                                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_IPIFRET == "S"
				nBasIPIUni += ( nValFrete + nValSeg + nValDes )
			Endif
			
			If !( cTipoCalc $ "SB" )
				If nDesc > 0 .AND. nDesc < 100
					nBasIpiUni *= ( 1 - ( nDesc / 100 ) )
				Endif
				nBasIpiUni := NoRound( nBasIpiUni, nDecimais )
			Endif

			nValDesc := aCols[n][nPValDesc]
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se nao for IPI de Pauta, faz o calculo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nValIPI == 0	
				nValIPI := NoRound( ( nBasIpiUni * nAliq ) / 100, nTamL2_VAL )
			Endif
        Endif
		MaFisAlt("IT_BASEIPI", aCols[n][nPosVlItem], n )
	Else 	
		nAliq	:= 0
		nValIPI := 0
		MaFisAlt("IT_BASEIPI", 0, n )
	Endif		

	MaFisAlt("IT_ALIQIPI", nAliq, n )
	MaFisAlt("IT_VALIPI", nValIPI, n )
 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o valor do IPI do produto no aCols se o mesmo estiver diferente do valor atual calculado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aColsDet[n][aScan(aHeaderDet,{ |ExpA1| AllTrim( ExpA1[2] ) == "LR_VALIPI" })] := nValIPI
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recalcula o valor dos itens                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nVlrTotal := FTVDT_Subtotal(2) - nVlrItem + If( MaFisFound("IT",n), MaFisRet( n, "IT_TOTAL" ), aCols[n][nPosVlItem] )
FTVDT_Subtotal	( 2, nVlrTotal )
FTVDT_Total		( 2, FTVDT_Subtotal(2) - FTVDT_DscV(2) )
FTVDZeraPgtos( @lTefPendCS, @aTefBKPCS )

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDCORRIPIºAutor ³Microsiga           º Data ³  10/26/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Indica se pegara valor da mercadoria da MATXFIS ou         º±±
±±º          ³ do atotais                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDCORRIPI()
Local nX			:= 0
Local lRet			:= .F.
Local nPosValIpi	:= 0
Local lVassConc		:= FTVDVassConc()				//Indica se o cliente utiliza a Vda Assistida Concomitante

If !lVassConc .AND. ((FTVDT_DscV(2) > 0) .OR. (aAcrescimo[1] > 0))
	nPosValIpi	:=	Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_VALIPI" })
	For nX := 1 To Len(aColsDet)
		If ( (aColsDet[nX][nPosValIpi] > 0) .AND. (!aColsDet[nX][Len(aColsDet[nX])]) ) 
			lRet	:= .T.
			Exit
		EndIf                                          
	Next nX
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FTVDIcmsSol ºAutor  ³ Vendas/CRM	        º Data ³ 18/Abr/2016º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o valor de ICMS Solidario da venda.                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVlrIcmsSol(aItens,lVerDel)
Local aArea 	:= {}
Local aAreaSF4 	:= {}
Local nInd		:= 0
Local nTotItens := 0
Local nPosDel	:= 0
Local nTotICMSol:= 0 //Acumula o total de ICMS Solidario da venda
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]

Default aItens 	:= If( Type("aCols")<>"U", aCols, {} )
Default lVerDel := Type("aCols")<>"U"

nTotItens 	:= Len(aItens)
nPosDel		:= If(nTotItens>0, Len(aItens[1]), 0)

If MaFisFound("NF") .And. (!lVerDel .Or. nPosDel > 0)
	aArea 		:= GetArea()
	aAreaSF4 	:= SF4->(GetArea())
	
	DbSelectArea("SF4")
	SF4->( DbSetOrder(1) )
		
	For nInd:=1 To nTotItens
		If (lVerDel .And. aItens[nInd][nPosDel]) .Or. (Empty( aItens[nInd][nPosProd] )) .Or. !(MaFisFound("IT",nInd))//Ignora itens deletados e Ignora Linhas em Branco 
			Loop
		EndIf
		
		If SF4->( DbSeek(xFilial("SF4")+MaFisRet(nInd, "IT_TES")) ) .And. SF4->F4_INCSOL != "N"
			nTotICMSol += MaFisRet(nInd, "IT_VALSOL")
		EndIf
	
	Next nInd
	
	RestArea(aAreaSF4)
	RestArea(aArea)
EndIf

Return nTotICMSol
