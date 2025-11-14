#INCLUDE "LOJA701D.CH"
#INCLUDE "PROTHEUS.CH"
#DEFINE TEF_SEMCLIENT_DEDICADO	"2"         //Utiliza TEF Dedicado Troca de Arquivos                      
#DEFINE TEF_COMCLIENT_DEDICADO	"3"			//Utiliza TEF Dedicado com o Client
#DEFINE TEF_DISCADO           	"4"			//Utiliza TEF Discado 
#DEFINE TEF_LOTE               	"5"			//Utiliza TEF em Lote
#DEFINE TEF_CLISITEF			"6"			//Utiliza a DLL CLISITEF
#DEFINE _FORMATEF				"CC;CD"     //Formas de pagamento que utilizam operação TEF para validação
Static cGetCliDir      // Guarda o caminho do rootPath
Static cProfStr1       // Armazena a informacao da Condicao de Pagamento do SIGALOJA.INI
Static lImpCpfNpj	:= .F.
Static lHomTef		 := FindFunction("FTVDHOMTEF") .AND. FTVDMSSM0(SM0->M0_CGC) 	// Indica se eh homologacao TEF

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDImpCF ºAutor  ³Vendas Clientes     º Data ³  18/08/02    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a impressao do cupom fiscal                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1 := FTVDImpCF()                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³lTefOk:=Resultada da transacao TEF                           º±±
±±º          ³ExpC2 :=Numero do cupom fiscal(utilizado para concomitancia) º±±
±±º          ³ExpC3 :=Numero do PDV(utilizado para concomitancia)		   º±±  
±±º          ³ExpA2 :=Array com os valores de acrescimos dos ítens, o sis- º±±  
±±º          ³        tema não grava o valor do acrescimo por item e a fun-º±±
±±º          ³        cao nao tem de onde buscar na hora da impressao.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpA1 - Array contendo:                                      º±±
±±º          ³        [1] - .T. / .F. Se conseguiu completar a impressao   º±±
±±º          ³        ou teve algum erro                                   º±±
±±º          ³        [2] - Array contendo:                                º±±
±±º          ³              Se a 1a posicao for .T.:                       º±±
±±º          ³              [2][1] - Numero do cupom                       º±±
±±º          ³              [2][2] - Numero do PDV                         º±±
±±º          ³              Se a 1a posicao for .F.:                       º±±
±±º          ³              [2][1] - Codigo do Erro                        º±±
±±º          ³              [2][2] - Descricao do Erro                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÑÍÏÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpCF( lTefOk    , cNumeroCup  ,cNumeroPDV	,cMsgResg  ,;
                    aVlrAcres , cLQFrete    ,nVlrAcrsFi	,lCartao   ,;
                    cNfRPS 	  , cSerRPS	)
                     
Local aArea			 := FTVDGetArea( {"SL1","SL2","SL4","SA1","SA3"} )	//Get Area nos alias
Local aRet			 := {.F.,'',''}									//Retorno da funcao
Local aFormaAux		 := { }												//Array para TEF
Local lRet			 := .T.												//Retorno da Funcao
Local nRet 			 := 0												//Retorno de verificao em ECF
Local nX			 := 0												//Controle de Loop
Local nItem 		 := 0												//Item
Local nAliquota		 := 0												//Aliquota
Local nAcrescimo	 := 0												//Acrescimo
Local nDesconto 	 := 0												//Desconto
Local cNumCupom 	 := Space(TamSX3("L1_NUM")[1])						//Numero do Cupom
Local cNumPdv 		 := Space(TamSX3("L1_PDV")[1])						//Numero do PDV
Local cSitTrib		 := ""												//Situacao Tributaria
Local cCodProd 		 := ""												//Codigo do Produto
Local cDescriProd	 := ""												//Descricao do Produto
Local cQuant 		 := ""												//Quantidade
Local cVrUnit		 := ""												//Valor Unitadorio
Local cDesconto		 := ""												//Desconto
Local cVlrItem		 := ""												//Valor do item
Local cFormaPgtos	 := ""												//Forma de Pagamento
Local cMensagem 	 := ""												//Mensagem
Local cMvLjFisMs	 := SuperGetMv("MV_LJFISMS")						//Conteudo da variavel MV_LJFISMS
Local cRetorno		 := Space(10)										//Retorno
Local lAcrs          := .T.												//Se tem acrescimo
Local nVlrIcmsRet	 := 0 												//Valor do icms retido (substituicao tributaria) - Item
Local nVlrTotIcmsRet := 0												//Valor do icms retido (substituicao tributaria) - Total
Local cTpSolCf       := SuperGetMv("MV_TPSOLCF")                  		//Parametro para validacao do tipo de cliente para o calculo do solidario
Local cVinculado	 := "0"												//Indica se eh cupom vinculado
Local nAliqRed		 := 0											    //Aliquota de reducao da base de calculo do produto
Local lFTVD7013		 := ExistBlock("FTVD7013")							//Indica se existe o ponto de entrada
Local aRetFTVD7013	 := {}												//Array do ponto de entrada
Local cUnidMed       := " "												//Unidade de medida
Local cDinheiro		 := ""												// Descricao da forma de pagamento R$ (sera alimentada com o conteudo da tabela 24 do SX5) 
Local cCodProdTmp	 := ""												// Codigo de produto temporario
Local lVAssConc	     := FTVDVassConc()									//Indica se o cliente utiliza a Vda Assistida Concomitante
Local aTamL2_VRUNIT  := TamSX3("L2_VRUNIT")                 			// Tamanho do campo L2_VRUNIT
Local aTamL2_VALDESC := TamSX3("L2_VALDESC")                			// Tamanho do campo L2_VALDESC
Local aTamL2_VLRITEM := TamSX3("L2_VLRITEM")                			// Tamanho do campo L2_VLRITEM
Local lFunImp		 := .F.												// Se a funcao da impressora eh 01 no LojxEcf
Local lVerHora		 := .T.												// Se a hora eh para verificar a hora, dependendo do retorno do LojxEcf
Local nVlrItem       := 0												// Valor do Item somado aos impostos para impressao no ECF em Localizacoes
Local nI             := 0												// Contador Impostos Variaveis
Local nValImp        := 0												// Valor total dos Impostos Variaveis
Local aImps          := {}												// Array com os Impostos Variaveis 
Local cIndImp															// Indice dos Impostos Variaveis
Local cCampoVal															// Valor do Imposto Variavel
Local cCampoAlq															// Aliquota do Imposto Variavel
Local nValorItem     := 0												// Valor total da venda por item
Local aContCols		 := {}												// Contador Auxiliar
Local nDescPro		 := 0												// Acumula o Desconto Proporcional
Local lLjSimpNac 	 := SuperGetMV("MV_LJSIMPN",,.F.)					//Verifica se a empresa e optante do Simples Nacional
Local lUsafd      	 := SuperGetMV("MV_LJUSAFD",,.F.) 					// Utiliza Fidelizacao de cliente ??
Local aLjExcecao	 := {}
Local lCalcFin		 := (SuperGetMv("MV_CALCFIN",,"M")== "F")  		//variavel para controle do parametro MV_CALCFIN = [F]inanciado
Local nTPCompNCC     := SuperGetMV("MV_LJCPNCC",,1)						//Tratamento para compensacao de NCC
Local lNfe			 := .F.												// Define se chama ou nao a tela de CNPJ/CPF
Local lMVLJPRDSV   	 := SuperGetMv("MV_LJPRDSV",.F.,.F.) 				// Verifica se esta ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas
Local nVlrServic	 := 0 												// Valor dos itens de "Servico"
Local lTemItProd	 := .T.												// Indica se tem ou nao itens de "Produto" na venda para imprimir no Cupom Fiscal
Local aNotaRPS 		 := {}												// Array com informacoes do Numero e Serie da NF de "Servico" (RPS)
Local lVendDireta    := .T.                                             // Indica que foi chamada pela Venda Direta.

Private lFuturoTef   := .F.												//Verifica se esta utilizando Furuto TEF ou Recepcao TEF
Private lEntrega     := .F.                                				//Verifica se o orçamento eh de Entrega
Private lUsaCartao   := .F.												//Verifica se utiliza Cartao de Credito/Debito na Venda
Private lUsaRegime   := .F.												//Verifica se esta sendo utilizado o Regime Especial

DEFAULT cMsgResg	 := ""					                			//Imprime o nro do vale compra resgatado
DEFAULT	cLQFrete	 := ""												// Recebe conteudo do campo LQ_TPFRET 1- CIF 2- FOB
DEFAULT nVlrAcrsFi	 := 0												// Valor default zero para juros sobre valor financiado
DEFAULT lCartao		 := .F.												//Indica se teve cartao na venda
DEFAULT cNfRPS		 := "" 												// Numero da NF de Servico "RPS"
DEFAULT cSerRPS		 := "" 												// Serie da NF de Servico "RPS"

//Somente considera ativa a implementacao de venda com itens de "produto" e itens de "servico" em Notas Separadas, se a venda nao for com "Reserva" e nao for concomitante
lMVLJPRDSV := lMVLJPRDSV .And. Empty(SL1->L1_ORCRES) .And. Empty(SL1->L1_DOCPED) .And. !lVAssConc
lTemItProd := If(lMVLJPRDSV,.F.,.T.)

If lMVLJPRDSV .And. FindFunction("LjCheckRPS")    
	LjCheckRPS(SL1->L1_NUM, @lTemItProd, Nil)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Documentacao das variaveis:                                         ³
//³                                                                    ³
//³lUsaRegime:                                                         ³
//³     .F. -> Indica que a venda via TEF nao utiliza o Regime Especial³
//³     .T. -> Indica que a venda via TEF utiliza Regime Especial      ³
//³                                                                    ³
//³lFuturoTef                                                          ³
//³     .F. -> Caso utilize o Regime, sera impresso como forma         ³
//³            de pagamento a frase "FUTURO TEF"                       ³
//³     .T. -> Caso utilize o Regime, sera impresso como forma         ³
//³            de pagamento a frase "RECEPCAO TEF"                     ³
//³                                                                    ³
//³lEntrega                                                            ³
//³     .T. -> Orcamento "Entrega"                                     ³
//³     .F. -> Orcamento "Retira"                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se esta com venda Assistida concomitante ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lVAssConc

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta a variavel com a descricao da forma de pagto        ³
	//³ dinheiro                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX5")
	DbSeek(xFilial("SX5")+"24R$")
	cDinheiro := AllTrim(X5Descri())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a data da impressora, nao permite a impressao se a  ³
	//³ data do ECF for diferente da data do sistema                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjEcfIFData( @lFunImp, @lVerHora )
		If !lFunImp 	    
			If !FTVDVerifHora()
			    aRet[3]:=STR0001 //"Data do ECF diferente da data do Sistema"
				Return( aRet )
			EndIf
		Else
			If !lVerHora
			    aRet[3]:=STR0001 //"Data do ECF diferente da data do Sistema"
				Return( aRet )				
			EndIf		
		EndIf
	EndIf
    If cGetCliDir == NIL
    	cGetCliDir := GetClientDir()
    EndIf 	
	If !File( cGetCliDir+"SIGALOJA.INI" )
		WritePProString("Condicao de Pagamento", "Retencoes", "RETENCOES", cGetCliDir+"SIGALOJA.INI")
	EndIf
	If !lHomTef
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ha um cupom em aberto. Caso afirmativo, faz o    ³
		//³ cancelamento antes da abertura de outro                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRet := IFStatus( nHdlECF, '5', @cRetorno )
		If nRet == 7
			nRet := IFCancCup( nHdlECF )
			If FTVDVerCmd( nRet )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ dá um tempo para a impressora fazer a impressao do cancelamento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Inkey(8)   
			Else
		        aRet[3]:=STR0002 //"Falha no cancelamento do cupom"
				Return ( aRet )
			EndIf
		EndIf
	EndIf
	If ! SuperGetMV("MV_LJREST",,.F.)	//Variavel utilizada no sistema de restaurante
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento que verifica se os itens da venda  ³
		//³sao do tipo servico e o municipio e Joinville ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Lj950CheckRPS(SL1->L1_NUM,SA1->A1_RECISS)
			lNfe	:= .T.
		EndIf	

		If lTemItProd
			If !lHomTef
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Abre o cupom fiscal                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nRet := IFAbreCup(nHdlECF, Nil , Nil , Nil , @lImpCpfNpj,;
		 						  Nil 	 , lNfe)
	 		EndIf					
	
			If !FTVDVerCmd( nRet )
		    	aRet[3]:=STR0003 //"Falha na abertura do cupom"
				Return( aRet )
			EndIf
		 	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pega o numero do cupom fiscal                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nRet := IFPegCupom( nHdlECF, @cNumCupom )
			If !FTVDVerCmd( nRet )
		    	aRet[3]:=STR0004 //"Falha em pegar o numero do cupom fiscal"
				Return( aRet )
			EndIf
		Else
			//Quando nao existir itens de "produto", ou seja, existir apenas itens de "servico" na venda,
			//deve pegar o numero da NF de Servico RPS
			If lMVLJPRDSV .And. FindFunction("LjSerNfRPS")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busca a Serie e Numero da Nota de Servico (RPS) a ser gerada. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aNotaRPS := LjSerNfRPS(lVendDireta)
				If aNotaRPS[1]
					cNumCupom := aNotaRPS[2][1]
					cNfRPS	  := aNotaRPS[2][1]
					cSerRPS	  := aNotaRPS[2][2]
				Else
				    aRet[3]:= STR0073 //"Falha em pegar o numero da Nota Fiscal de Servico (RPS)."
					Return( aRet )
				EndIf
			EndIf
		EndIf
		                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pega o numero do PDV                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRet := IFPegPDV( nHdlECF, @cNumPdv )
		If !FTVDVerCmd( nRet )
		    aRet[3]:=STR0005 //"Falha em pegar o numero do PDV"
			Return( aRet )
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordena arquivos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea( "SB1" )
		DbSetOrder(1)
		
		DbSelectArea( "SB0" )
		DbSetOrder(1)
		
		DbSelectArea( "SF4" )
		DbSetOrder(1)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizado tratamento para verificar qual item do aCols        ³
		//³correspondente deve ser passado para a MaFisRet (Localizacoes)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aCols) > 0
			For nX := 1 To Len(aCols) 
				If !aCols[nX][Len(aHeader) + 1]
					Aadd(aContCols,nX) 
				EndIf
			Next nX
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime os itens                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nItem := 0
		DbSelectArea("SL2")
		DbSetOrder(1)
		DbSeek(xFilial("SL2")+SL1->L1_NUM)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de controle para gerar arquivo de Log, para monitorar a impressao de cupons fiscais indevidos³
		//³FTVDLogcf('B',cNumPdv,cNumCupom,xFilial("SL2")+SL1->L1_NUM,SL2->(RECNO()))                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SL2->(!Eof()) .AND. SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM
			nItem ++   
			
			//Desconsidera item de "servico" na impressao do Cupom Fiscal, caso esteja ativa a implementacao de venda com itens de "produto" e itens de "servico"
			If lMVLJPRDSV .And. SL2->L2_VALISS > 0 //Item de "servico"
				nVlrServic += SL2->L2_VLRITEM //Acumula o valor dos itens de "servico"
				SL2->(DbSkip())
				Loop
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializa a variavel de Icms Solid   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			nVlrIcmsRet	:= 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega o array aVlrAcres com valor igual a zero             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Len( aVlrAcres ) < nItem
 				aAdd(aVlrAcres,0)			
			EndIf

			SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona o SB0   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB0->(DbSeek(xFilial("SB0")+SB1->B1_COD))
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona o SF4   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF4->(DbSeek(xFilial("SF4")+SL2->L2_TES))
			
			aLjExcecao := MaFisRet(nItem,"IT_EXCECAO")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a situacao tributaria do item                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc <> "BRA"
				aImps    := TesImpInf(SF4->F4_CODIGO)
				nValImp  := 0
				If nItem <= Len(aContCols)
					For nI := 1 to Len(aImps)
						cIndImp     := Substr(aImps[nI][2],10,1)
						cCampoVal   := "IT_VALIV" + cIndImp
						cCampoAlq   := "IT_ALIQIV" + cIndImp
						If aImps[nI][3] == "1"
					  		nValImp += Round(MaFisRet(aContCols[nItem],cCampoVal),nDecimais)
						EndIf
					Next nI
				EndIf
				If Len(aImps) > 0 .AND. nItem <= Len(aContCols)
					cSitTrib := " " + Str(MaFisRet(aContCols[nItem],cCampoAlq),5,2)
				Else
					cSitTrib := " "
				EndIf
			Else
				If SF4->F4_ISS == "S" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. SuperGetMv("MV_DESCISS",,.F.) ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
					If SB1->B1_ALIQISS > 0
						cSitTrib := "S" + AllTrim (Str( SB1->B1_ALIQISS,5,2 ))
					Else                                                                                                        
						cSitTrib := "S" + AllTrim (Str( SuperGetMv("MV_ALIQISS"),5,2 ))
					EndIf
					
				ElseIf ((SB1->B1_PICMRET > 0 .OR. SB1->B1_PICMENT > 0) .OR. (Len(aLjExcecao) > 0 .AND. (aLjExcecao[3] > 0 .OR. aLjExcecao[16] > 0 )) );
						 .AND. SA1->A1_TIPO $ cTpSolCf .AND. SF4->F4_BSICMST <> 100
					cSitTrib := "F"										// Substituicao tributaria (Icms Solidario)
					
				ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100
					nAliqRed := SB0->B0_ALIQRED							// Considero a alíquota de redução do cadastro de produtos
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Foi aberto um ponto de entrada para que o cliente possa utilizar ³
					//³a aliquota de redução que cadastrou na tabela SL4 ao invés de    ³
					//³utilizar a do SB0					                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ExistBlock("FTVD7017")
						nAliqRed := ExecBlock("FTVD7017",.F.,.F.)
						If Valtype(nAliqRed) <> "N" .OR. nAliqRed >= 100
					 	   nAliqRed := SB0->B0_ALIQRED
						EndIf
					EndIf
					cSitTrib := "T" + AllTrim(Str(nAliqRed,5,2))		// Com redução de Icms na Base de Cálculo do Imposto
					
				ElseIf SF4->F4_LFICM == "I"								// Isento
					cSitTrib := "I"
					
				ElseIf SF4->F4_LFICM == "N" .OR. SF4->F4_LFICM == "O"	// N„o sujeito a ICMS
					cSitTrib := "N"
					
				Else													// Com ICMS
			
					nAliquota := AliqIcms(	"N"	,"S",SA1->A1_TIPO,"I",;
											NIL	,.T.)
					cSitTrib := "T" + AllTrim(Str(nAliquota,5,2))
					
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Faz o tratamento do valor do ICMS ret.                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SF4->F4_INCSOL <> "N"
					nVlrIcmsRet		:= SL2->L2_ICMSRET
					nVlrTotIcmsRet	+= SL2->L2_ICMSRET
				EndIf				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Trata as variaveis para o registro do item validando         ³ 
			//| a impressao do codigo de barras para venda nao concomitante  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SuperGetMv("MV_CODBAR",,"N") == "S" .AND. !Empty(SB1->B1_CODBAR)
				cCodProd	:= SB1->B1_CODBAR
			Else
				cCodProd	:= SL2->L2_PRODUTO
			EndIf
			cDescriProd	:= SL2->L2_DESCRI
			cQuant		:= StrZero(SL2->L2_QUANT,8,3)
			cUnidMed	:= SB1->B1_UM
			
			If cPaisLoc == "BRA"
				cDesconto	:= Str(SL2->L2_VALDESC,aTamL2_VALDESC[1],aTamL2_VALDESC[2])																		  
				cVrUnit 	:= Str(((((SL2->L2_VRUNIT * SL2->L2_QUANT) + SL2->L2_VALDESC + SL2->L2_DESCPRO + SL2->L2_VALIPI + nVlrIcmsRet - aVlrAcres[nItem])) / SL2->L2_QUANT),aTamL2_VRUNIT[1],nDecimais)
				nAcrescimo  += aVlrAcres[nItem]
				cVlrItem	:= Str((Val(cVrUnit) * SL2->L2_QUANT), aTamL2_VLRITEM[1],nDecimais)
			Else
				cDesconto	:= Str(SL2->L2_VALDESC,aTamL2_VALDESC[1],aTamL2_VALDESC[2])
				cVrUnit		:= Str((((SL2->L2_VRUNIT * SL2->L2_QUANT)) / SL2->L2_QUANT),aTamL2_VRUNIT[1],nDecimais)
				cVlrItem	:= Str((Val(cVrUnit) * SL2->L2_QUANT) + nValImp,aTamL2_VLRITEM[1],nDecimais)
			EndIf


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acumula valor do Desconto Proporcional,³
			//³pois pode haver Desconto Financeiro.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nDescPro	+= SL2->L2_DESCPRO
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada para tratamento das informacoes a serem     ³
			//³ enviadas para o ECF                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFTVD7013
				aRetFTVD7013 := ExecBlock("FTVD7013",.F.,.F.,{cCodProd, cDescriProd, cQuant, cVrUnit, cDesconto, cSitTrib, cVlrItem })
				If ValType( aRetFTVD7013 ) == "A" .AND. Len( aRetFTVD7013 ) >= 7
					cCodProd 		:= aRetFTVD7013[1]
					cDescriProd		:= aRetFTVD7013[2]
					cQuant 			:= aRetFTVD7013[3]
					cVrUnit			:= aRetFTVD7013[4]
					cDesconto		:= aRetFTVD7013[5]
					cSitTrib		:= aRetFTVD7013[6]
					cVlrItem		:= aRetFTVD7013[7]
				EndIf
			EndIf
                   
			If lTemItProd
				nValorItem	+=	(Val(cVlrItem)-Val(cDesconto))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime o item                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If LJAnalisaLeg(39)[1]
	    			dbSelectArea("SB1")
	   			 	dbSetOrder(1)
	
	 			   	If dbSeek(xFilial("SB1") + cCodProd)
	    	  			If !Empty(SB1->B1_CODBAR)
	    	  				cCodProd := SB1->B1_CODBAR
	    	  			EndIf	
	    			EndIf
				EndIf
				nRet := IFRegItem( 	nHdlECF	, cCodProd	, cDescriProd	, cQuant	, ;
									cVrUnit	, cDesconto	, cSitTrib		, cVlrItem	, ;
									cUnidMed )
				If !FTVDVerCmd( nRet )
				    aRet[3]:=STR0006 //"Falha em Registrar item"
					Return( aRet )
				EndIf             
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Identifico se o Orcamento eh de Entrega³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lEntrega := ( SL2->L2_ENTREGA == "1" ) 
		
			DbSelectArea("SL2")
			DbSkip()
		End
	EndIf         
Else
	nValorItem := FTVDSomaItem()
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-----¿
   	//³ Chama rotina que ira carregar brindes no aCols , aColsDet e imprimi-los	³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-----Ù
	If CrdxInt() .AND. lUsaFd
		FTVDImpBrd()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Alimenta as variaveis cNumCupom e cNumPDV quando venda concomitante ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cNumCupom	:= cNumeroCup
   cNumPdv		:= cNumeroPDV   
   nDescPro		:= SL1->L1_DESCONT		
EndIf

If ! SuperGetMv("MV_LJREST",,.F.)	//Variavel utilizada no sistema de restaurante
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifico se utiliza Regime Especial.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(SL1->L1_ORCRES)
	
		lUsaRegime := .T.
		
		If SL1->L1_FILRES == cFilAnt
			lFuturoTef := .T.
		Else
			lFuturoTef := .F.
		EndIf
	
	Else
		lUsaRegime := .F.
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha acrescimo e/ou desconto.                      ³
	//³ O valor do acrescimo para Brasil, foi acumulado durante a im-³
	//³ pressao dos itens do Cupom.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If cPaisLoc == "BRA"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Soma dos Descontos Proporcionais dos itens pois pode haver desconto Financeiro³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se é venda concomitante³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVAssConc
	        For nI := 1 to Len(aVlrAcres)
				nAcrescimo	+=  aVlrAcres[nI]
		   	Next nI
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acrescimo sobre valor financiado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCalcFin
			nAcrescimo := nVlrAcrsFi
		EndIf
		nAcrescimo	+= FTVDCalcFrete()		
		nDesconto 	:= nDescPro		
	Else
		nDesconto	:= SL1->L1_DESCONT
		nAcrescimo  := ( FTVDT_Subtotal(2) - FTVDT_Total(2) )
	EndIf

	lAcrs       := (nAcrescimo > nDesconto)
	
	If lAcrs
		If nDesconto > 0
			nAcrescimo -= nDesconto
		EndIf   
		If nAcrescimo > 0
			If Alltrim(Upper(SL1->L1_CONDPG)) == "CN" .AND. !FTVDCORRIPI()
				nAcrescimo := ( FTVDT_Total( 2 ) - FTVDT_Subtotal(2) ) - nDesconto
			EndIf
			If lTemItProd
				nRet := IFAcresTot( nHdlECF, AllTrim(Str(nAcrescimo,10,2)) )
				If !FTVDVerCmd( nRet )
				   	aRet[3]:=STR0007 //"Falha no Acrescimo do Total"
					Return ( aRet )
				EndIf
			EndIf
		EndIf
	Else     
		If nAcrescimo > 0
			nDesconto -= nAcrescimo
		EndIf
		If (nDesconto > 0 .AND. !LjAnalisaLeg(22)[1]) .OR. (nDesconto > 0 .AND. LjAnalisaLeg(22)[1] .AND. !lVAssConc)
			If lTemItProd
				nRet := IFDescTot( nHdlECF, AllTrim(Str(nDesconto,10,2)) )
				If !FTVDVerCmd( nRet )
				    aRet[3]:=STR0008 //"Falha no Desconto do Total"
					Return ( aRet )
				EndIf
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define as formas de pagamentos                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTPCompNCC == 4 .AND. nNCCUsada > (  nValorItem + nAcrescimo - nDesconto)
		cFormaPgtos := FTVDDefForm( nNCCUsada )	
	Else
		cFormaPgtos := FTVDDefForm( nValorItem , nAcrescimo, nDesconto )
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia as formas de pagamento para o ECF                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se emite cupom vinculado ou nao.   ³
	//³ Especifico para impressora Urano versao 3.00³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lUsaTef .AND. lTefOk .AND. aScan(aFormaAux,{ |x| AllTrim(x[1]) $ _FORMATEF + "CH;MH" }) <> 0 .AND. ;
		cTipTEF $ TEF_SEMCLIENT_DEDICADO + ";" + TEF_COMCLIENT_DEDICADO + ";" + TEF_DISCADO + ";" + TEF_CLISITEF
		cVinculado := '1'
	EndIf
	
	If lTemItProd
		nRet := IFPagto( nHdlECF, cFormaPgtos, cVinculado )
		If !FTVDVerCmd( nRet )       
			aRet[3]:=STR0010 //"Falha no registro de pagamento"
			Return ( aRet )
		EndIf                          
	EndIf                          
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se ha mensagem promocional e fecha o cupom              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Substr(cMvLjFisMs,1,1)=="&"
		cMvLjFisMs := &(Substr(cMvLjFisMs,2,Len(cMvLjFisMs)))
	EndIf
	
	If lUsaTef .AND. cTipTef == TEF_CLISITEF .AND. lCartao
		If oTef:CupomReduz()
			If !Empty(oTef:cCupomRedu)
				cMensagem := oTef:cCupomRedu + CHR(10)
			EndIf
		EndIf
	EndIf
	
	If SuperGetMV("MV_LJVACC",,.F.)
		If !LJAnalisaLeg(40)[1]
			cMensagem += STR0011 + SL1->L1_NUM + " "  //"Orcamento: " 
		EndIf
	Else
		If LJAnalisaLeg(35)[1]
			If SL1->( FieldPos( "SL1->L1_NUMORC"  ) ) > 0  			
				If SuperGetMV("MV_LJPRVEN",,.F.)
					cMensagem += STR0060 + SL1->L1_NUMORC + " "  //"PreVenda: "
				Else
					cMensagem += STR0011 + SL1->L1_NUMORC + " "  //"Orcamento: "
				EndIf		
			EndIf
		Else
			cMensagem += STR0011 + SL1->L1_NUM + " "  //"Orcamento: " 
		EndIf
	EndIf

	If LJAnalisaLeg(32)[1] .OR. LJAnalisaLeg(40)[1]
		cMensagem +=  " PROTHEUS 10 "
	EndIf 

	cMensagem += AllTrim(cMvLjFisMs) 
	If Empty(cMvLJFisMs)
		cMensagem += Rtrim(SLG->LG_MSGCUP)
	EndIf 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha o cupom e imprime a mensagem promocional  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( cMsgResg )
		cMensagem := cMensagem + cMsgResg
	EndIf      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a empresa pertece ao regime de arrecadacao do Simples Nacional ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLjSimpNac
		cMensagem := STR0059 + CHR(13) + CHR(10) + cMensagem   //"ICMS a ser recolhido conforme LC 123/2006 - Simples Nacional"
	EndIf	
		
	If lTemItProd
		nRet := IFFechaCup( nHdlECF, cMensagem,lImpCpfNpj )
	
		If !FTVDVerCmd( nRet )
			aRet[3]:=STR0012 //"Falha no fechamento do cupom"
			Return ( aRet )
		EndIf
	EndIf
Else
	If FindFunction("FTVDRestImp")    
		aRet := FTVDRestImp(	aRet,			@nRet,			@nHdlECF,		@cNumCupom, 		;
							@cNumPdv,		@cSitTrib, 		@cTpSolCf,		@nAliqRed,			; 
							@nVlrIcmsRet,	@nVlrTotIcmsRet,@cCodProd,		@cDescriProd,		;	
							@cQuant,		@cVrUnit,		@cDesconto,		@cVlrItem,			;
	        				@cUnidMed, 		@nAcrescimo, 	@lAcrs,			@cMensagem,			;
	        				@cFormaPgtos,	@aFormaAux,		@cMvLjFisMs,	@aPgtos,			;		
	        				@lUsaRegime,	@lUsaCartao,	@cVinculado,	@lUsaTef,			;
	        				@lTefOk,		@cTipTEF,		@aTamL2_VRUNIT,	@aTamL2_VALDESC,	;		
							@aTamL2_VLRITEM,@cDinheiro      )
	    
		If nRet <> 0
			Return aRet	
		EndIf
    EndIf
EndIf	

FTVDRestArea( aArea )
aRet := { lRet , {cNumCupom,cNumPdv},'' }

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDImpCNFºAutor  ³Vendas Clientes     º Data ³  24/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a impressao do "pedido" (orcamento com reserva)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1 := FTVDImpCNF()                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpA1 - Array contendo:                                     º±±
±±º          ³        [1] - .T. / .F. Se conseguiu completar a impressao  º±±
±±º          ³        ou teve algum erro                                  º±±
±±º          ³        [2] - Array contendo:                               º±±
±±º          ³              Se a 1a posicao for .T.:                      º±±
±±º          ³              [2][1] - Numero do cupom                      º±±
±±º          ³              [2][2] - Numero do PDV                        º±±
±±º          ³              Se a 1a posicao for .F.:                      º±±
±±º          ³              [2][1] - Codigo do Erro                       º±±
±±º          ³              [2][2] - Descricao do Erro                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÑÍÏÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpCNF( lTefOk  , nFatorRes , lAbrecup , cOrcam ,;
		             nOpcao  )

Local aRet			:= 	{ .F., {"",""} }				// Retorno da funcao
Local sTef			:= "N"								// Indica ser depois da impressao do cupom do "Pedido" ira imprimir o TEF
Local cRetorno		:= Space(10)						// Variavel para pegar o status do ECF na funcao IFStatus()
Local cCondPgTEF	:= ""								// Define a forma de pagamento que sera utilizada para abrir o recebimento para fazer o cupom vinculado do TEF
Local lFunImp		:= .F.								// Se a funcao da impressora eh 01 no LojxEcf
Local lVerHora		:= .T.								// Se a hora eh para verificar a hora, dependendo do retorno do LojxEcf
Local nValSemTef	:= 0								// Valor Total - Valor pago em TEF
Local lNfAltDoc     := LjNfAltDoc(SM0->M0_CGC)
Local lMacroPed		:= .F.                              // Verifica se existe macro execução para o número do pedido
Local cMV_LOJAPED	:= AllTrim(SuperGetMv("MV_LOJAPED",,"PED")) // Serie do Pedido
Local lContinua 	:= .T.								// Variavel para controlar se continua ou aborta a execucao desta funcao
Local lVendDireta   := .T.                              // Indica que foi acionada pela rotina Venda Direta. 
Local lAutoExD		:= IsBlind()						// Verifica se a rotina sera executada via execauto ou nao. 

DEFAULT nOpcao 		:= 1 								// Opcao de operacao [1=Pedido; 2=RPS (Recibo Provisorio de Servico)]
DEFAULT nFatorRes 	:= 0
DEFAULT lAbrecup	:= .T.
DEFAULT cOrcam		:= ""

lMacroPed	:=	IIf(Substr(cMV_LOJAPED, 1 , 1) == "&",.T.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ve se a venda foi em TEF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL1")
DbSetOrder(1)

If SL1->L1_VENDTEF == "S" .OR. lTefOK
	sTef := "S"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a forma de pagamento do comprovante TEF             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFormaPgtos := FTVDDefForm(NIL,NIL,NIL,@nValSemTef)
	cCondPgTEF 	:= StrToKArr( cFormaPgtos, "|" )[1]
EndIf
           

If lNfAltDoc .AND. !LjNFFimVd()  // Verifica se pode alterar Nota Fiscal ao Finalizar(lNfAltDoc) e Se pode emitir NotaFiscal (LjNFFimVd() == .T.)
	lNfAltDoc	:=	.F.
EndIf      
           
If nModulo != 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a data da impressora, nao permite a impressao se a  ³
	//³ data do ECF for diferente da data do sistema                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjEcfIFData( @lFunImp, @lVerHora )
		If !lFunImp 	    
			If !VerifHora()
			    Return( aRet )
			EndIf
		Else
			If !lVerHora
				Return( aRet )
			EndIf		
		EndIf
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha um cupom em aberto. Caso afirmativo, faz o    ³
	//³ cancelamento antes da abertura de outro                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If cPaisLoc == "BRA" .OR. (cPaisLoc <> "BRA" .AND. lFiscal)
		nRet := IFStatus( nHdlECF, '5', @cRetorno )
		If nRet == 7
			nRet := IFCancCup( nHdlECF )
			If FTVDVerCmd( nRet )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ dá um tempo para a impressora fazer a impressao do cancelamento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Inkey(8)  
			Else
				Return ( aRet )
			EndIf
		EndIf
	EndIf
EndIf

If nOpcao == 1 //1=Pedido
	If !ExistBlock("SCRPED")
		If !lAutoExD
			MsgStop(STR0016) //"O rdmake SCRPED.PRW não está compilado e não será possível imprimir o comprovante de venda. Informe essa mensagem ao administrador do sistema."
		Else
			Conout(STR0016) //"O rdmake SCRPED.PRW não está compilado e não será possível imprimir o comprovante de venda. Informe essa mensagem ao administrador do sistema."
		EndIf
		lContinua := .F.
	EndIf
ElseIf nOpcao == 2 //2=RPS (Recibo Provisorio de Servico)
	If !ExistBlock("SCRRPS")
		If !lAutoExD
			MsgStop(STR0074) //"O rdmake SCRRPS.PRW não está compilado e não será possível imprimir o comprovante de venda. Informe essa mensagem ao administrador do sistema."
		Else
			ConOut(STR0074) //"O rdmake SCRRPS.PRW não está compilado e não será possível imprimir o comprovante de venda. Informe essa mensagem ao administrador do sistema."
		EndIf
		lContinua := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o tipo de impressão para diferentes tipos de chamada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua
	If (cPaisLoc == "BRA" .AND. nModulo <> 5 .AND. !lNfAltDoc) .OR. (cPaisLoc <> "BRA" .AND. lFiscal)
		//Utilizar impressora fiscal.
	 	aRet:= LjPrtFis( nFatorRes	, nValSemTef , sTef 	, lAbrecup,;
	 					 cCondPgTEF	, @cRetorno  , nOpcao	, lVendDireta )
	Else
		//Utilizar impressora nao fiscal.
	    aRet:= LjPrtNFis( nOpcao , lVendDireta )
	EndIf		
EndIf

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVerCmd ºAutor  ³Vendas Clientes     º Data ³  18/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ouve erro no ECF                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpL1 := FTVDVerCmd( ExpN1 )                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpN1 - Codigo de retorno do ECF                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL1 - Se houve erro (.F. - para parar a rotina)           º±±
±±º          ³        ou nao (.T. - para continuar a rotina)              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVerCmd( nRet )
Local lRet := .T.

If nRet <> 0
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDLogcf ºAutor  ³Vendas Clientes     º Data ³  24/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Log atraves de arquivo TXT, para avaliar os pontos de con   º±±
±±º          ³controle de geracao do cupom fiscal indevido                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³Function FTVDLogcf(cTipo,cNumPdv,cNumCupom,cChave,nRec,aLoja)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cTipo - Ponto de gravacao, sendo 'A': Ponto do sistema, aposº±± 
±±º          ³        gravacao dos dados da loja FATA701C.PRW             º±±
±±º          ³                                 'B': Ponto do sistema, aposº±± 
±±º          ³        Impressao do cupom de pedido FATA701C.PRW           º±±
±±º          ³cNumPdv   - Numero do PDV                                   º±±
±±º          ³cNumCupom - Numero do cupom fiscal                          º±±
±±º          ³cChave    - Chave da tabela utilizada                       º±±
±±º          ³nRec      - Numero do registo                               º±±
±±º          ³aLoja     - Array com os dados das lojas a serem gerado os  º±±
±±º          ³            orcamentos                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ .T.                           							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDLogcf( cTipo, cNumPdv, cNumCupom, cChave,;
				   nRec , aLoja )
				   
Local cExt    := xNumCaixa()			// Caixa atual
Local nHandle := -1						// nHandle
Local cImpArq := Space(10)				// Tamanho do arquivo
Local nI      := 0       				// Contador de For

DEFAULT cTipo := ''

If !GetNewPar("MV_LOGCF",.T.)
   Return .T.
EndIf
cImpArq := Repli("-",80) + chr(13) + chr(10)
cImpArq += STR0017 + DToC(Date()) + chr(13) + chr(10) //"Data        :"
cImpArq += STR0018 + Time() + chr(13) + chr(10)       //"Hora        :"
If ctipo="A"
	cImpArq += STR0019 + aLoja[1] +chr(13) + chr(10) //"Filial do orcamento original (pedido)          :"
	cImpArq += STR0020 + aLoja[2] +chr(13) + chr(10) //"Numero do orcamento original (pedido)          :"
	cImpArq += STR0021 + aLoja[3] +chr(13) + chr(10) //"Codigo da loja da reserva (SLJ)                :"
	cImpArq += STR0022 + aLoja[4] +chr(13) + chr(10) //"Codigo da filial da reserva                    :"
	cImpArq += STR0023 + chr(13)  +chr(10)          //"Array com os itens do SL2 de cada loja (filial):"
    For nI := 1 to Len(aLoja[5])
		cImpArq += STR0024 + aLoja[5][nI] + chr(13)+chr(10) //"Item :"
	Next nI		
	cImpArq += STR0025 + aLoja[6] + chr(13) + chr(10) //"Quebra para entrega                            :"
Else
	cImpArq := Repli(".",80) 							+ chr(13) + chr(10)
	cImpArq += STR0026 + cNumPdv 						+ chr(13) + chr(10) 	//"PDV         :"
	cImpArq += STR0027 + cNumCupom 						+ chr(13) + chr(10)    //"Cupom Fiscal:"
	cImpArq += STR0028 + xFilial("SL1") + SL1->L1_NUM 	+ chr(13) + chr(10)  	//"Chave    SL1:"
	cImpArq += STR0029 + Str(SL1->(RECNO()),9) 		+ chr(13) + chr(10)    	//"Registro SL1:"
	cImpArq += STR0030 + cChave 						+ chr(13) + chr(10)    	//"Chave    SL2:"
	cImpArq += STR0031 + Str(nRec,9) 					+ chr(13) + chr(10)    	//"Registro SL2:"
EndIf       
For nI := 1 To 20
	cImpArq += STR0032 + StrZero(nI,2)+") :"+ProcName(nI)+STR0033+Str(ProcLine(nI))+chr(13)+chr(10) //"Chamada("###" Linha :"
Next nI
If File("LOGCF."+cExt)            
    nI := 0
	While nHandle < 0 .AND. nI <=5
	    nI++
		nHandle	:= FOpen("LOGCF."+cExt,2)
		Inkey(1)
	End
	FSeek(nHandle,0,2)
Else
	nHandle := FCreate("LOGCF."+cExt)
EndIf
FWrite( nHandle, cImpArq )
FClose( nHandle )
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDImpCFArºAutor ³Vendas Clientes     º Data ³  26/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a impressao do cupom fiscal (Localizaçoes Argentina)    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ExpA1 := FTVDImpCFArg()                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA701                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÑÍÏÍÍÍÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpCFArg( nHandle ) 
Local cA1TIPO	    :=	""
Local cProduto	    :=	""
Local cVend			:= SL1->L1_VEND
Local cCond			:= SL1->L1_CONDPG
Local cCgc          := ""
Local cTipoID       := ""
Local cImps1
Local cImps2
Local cUnit         := ""
Local cValDescIt    := ""
Local cQuant        := ""
Local cTmpHas       := ""
Local cRetorno	    := ""
Local cLinVend      := ""
Local cLinCond      := ""
Local cLinCliente   := ""
Local cDescProd     := ""
Local cMensagem     := ""  
Local cTotAcrs      := ""
Local cDescTotal    := ""
LOCAL cIncluiIVA    := "B"  //Se T indica que o preco contem IVA incluido. Se B, o IVA eh discriminado
Local nQuant	    :=	0
Local nAliq
Local nAliqIVA
Local nX
Local nPosHas
Local nVlrUnit
Local nImp
Local nVlrTot		:= SL1->L1_VLRTOT
Local nVlrSAcr      := 0 
Local nTamL1DOC     := TamSX3("L1_DOC")[1]
Local nRet          := 1
Local nItem         := 0
Local aFormPgto     := {{SuperGetMv("MV_SIMB1")},{"CC"},{"CD"},{"CH"}}
Local cNumPdv       := ""
Local cNumCup       := ""
Local nI            := 0
Local aRet			:= {.F.,'',''}
Local aAreaSL2      := {}
Local lVAssConc	    := FTVDVassConc()																//Indica se o cliente utiliza a Venda Assistida Concomitante
Local lFunImp		:= .F.								   										// Se a funcao da impressora eh 01 no LojxEcf
Local lVerHora		:= .T.																		// Se a hora eh para verificar a hora, dependendo do retorno do LojxEcf
Local lLJ7050       := FindFunction("U_FTVD7050")            										// Verifica se Existe o Ponto de Entrada
Local xRet
Local lImpTick		:= .T.																		// Se a impressao sera ticket ou factura
Local xImpTick																					// Retorno do PE Lj7050
Local aBkpImpsSl2	:= {}																		// Remonta o array com os impostos
Local nImpSegVia	:= SuperGetMV("MV_LJQTTK", ,0)												// Indica se imprime segunda via.
Local nY			:= 0																		// Variavel de controle de LOOP
Local xOpt			:= 2																		// Controle de reimpressao Hasar (Argentina).
Local lLog1       	:= SubStr(FTVDGetProfile("LOGERRO"),1,1) == "S" 								// Tem Log de Erro
Local lLog4         := SubStr(FTVDGetProfile("LOGERRO"),4,1) == "S" 								// Log de Recuperacao, grava as parcelas
Local nSize         := 0 
Local cRBuffer      := ""
Local cMvLjFisMs	:= SuperGetMv("MV_LJFISMS", , "")											// Conteudo da variavel MV_LJFISMS
Local nPosVlrItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao da Valor total do item
Local nTotImp		:= 0																		// Valor Total do impostos que somam no item

DEFAULT nHandle := -1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data do sistema eh a mesma data da impressora fiscal. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If LjEcfIFData( @lFunImp, @lVerHora )
	If !lFunImp 	    
		If !FTVDVerifHora()
			Return ({.F.,'',''})
		EndIf
	Else
		If !lVerHora
			Return ({.F.,'',''})
		EndIf		
	EndIf
EndIf

cTmpHas     :=  AllTrim(SuperGetMv("MV_IMPSIVA",,"IVA|"))  //Codigo dos impostos que somam no IVA antes do " | " depois no " | " codigo do impostos internos
nPosHas	    :=	AT("|",cTmpHas)

If nPosHas==0
	nPosHas	:=	Len(cTmpHas)
EndIf

cImps1	    :=	Substr(cTmpHas,1,nPosHas-1)          //Codigo dos impostos que somam no IVA 
cImps2	    :=	Substr(cTmpHas,nPosHas+1)            //Codigo dos impostos internos

cRetorno := Space(40)
nRet     := IFStatus(nHdlECF, '5', @cRetorno)
If nRet == 1
	Return( {.F.,'',''} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³se exitir cupom aberto, faz o cancelamento e abre um novo.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRet = 7
	nRet := IFCancCup( nHdlECF )
	If L010AskImp(.F.,nRet)
		Return( {.F.,'',''} )
	EndIf
	Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
EndIf

nRet := IFPegPDV(nHdlECF, @cNumPdv)
aRet := LjStr2Array(cNumPDV)
If nRet == 1
	Return( {.F.,'',''} )
EndIf
cNumPDV  := aRet[1]

SA3->(DbSetOrder(1))
SA3->(DbSeek( xFilial("SA3") + cVend ))

If SA3->(Found())
	cLinVend  := STR0058 + AllTrim(cVend) + " " + Capital( SA3->(A3_NOME) ) // "Vendedor: "
Else
	cLinVend  := " "
End

SE4->(DbSetOrder(1))
SE4->(DbSeek( xFilial("SE4") + cCond ))
If SE4->(Found())
	cLinCond   := "Cond. de Pago: " + Capital( SE4->(E4_DESCRI) )
Else
	cLinCond   := " "
EndIf

SA1->(DbSetOrder(1))
SA1->(DbSeek( xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA ))
Do Case
	Case SA1->A1_TIPO = "X"
		cA1Tipo := "E"    //Isento
	Case SA1->A1_TIPO = "F" .OR. Empty( SA1->A1_TIPO )
		cA1Tipo := "C"   //Consumidor Final
	Case SA1->A1_TIPO = "S"
		cA1Tipo := "A"   //Nao responsavel
	Case SA1->A1_TIPO = "Z"
		cA1Tipo := "I"   //Responsavel Inscrito
	OtherWise
		cA1Tipo := SA1->A1_TIPO
EndCase

If SA1->A1_TIPO == "F"
	cCgc     := SA1->A1_RG
	cTipoID  := "2"   //DNI - Documento Nacional de Identidad
Else
	cCgc     := AllTrim( SA1->A1_CGC )
	cTipoID  := "C"  //CUIT
	If Empty(cCGC)
		If Type("lAutoExec") <> "L" .OR. !lAutoExec		
			MsgAlert(STR0034)    //"O cliente nao tem CUIT cadastrado. Nao sera gerada a nota fiscal. Atualize os dados do cliente!"
		Else
			Conout(STR0034)    //"O cliente nao tem CUIT cadastrado. Nao sera gerada a nota fiscal. Atualize os dados do cliente!"
		EndIf		
		GrabLogHsr(STR0035 + SL1->L1_NUM )   //"O cliente nao tem CUIT cadastrado "
		Return( {.F.,'',''} )
	EndIf
	If !Cuit(cCGC,"A1_CGC")
		If Type("lAutoExec") <> "L" .OR. !lAutoExec		
			MsgAlert(STR0036)    //"O cliente nao tem CUIT valido cadastrado. Nao sera gerada a nota fiscal. Atualize os dados do cliente!"
		Else
			Conout(STR0036)    //"O cliente nao tem CUIT valido cadastrado. Nao sera gerada a nota fiscal. Atualize os dados do cliente!"
		EndIf				
		GrabLogHsr(STR0037 + SL1->L1_NUM  )   //"O CUIT e invalido "
		Return( {.F.,'',''} )
	EndIf
EndIf

cLinCliente  := Padr(Substr(SA1->A1_NOME,1,30),30) + ;
				"|" + StrTran( AllTrim(cCGC), "-", "" ) + ;
				"|" + cA1Tipo + ;
				"|" + cTipoID

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o Cupom Fiscal                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cA1Tipo $ "INZ"
	cSerie  :=  "A"
Else
	cSerie  :=  "B"
EndIf

cRetorno:= cSerie+"|"+cLinCliente+"|"+cLinVend+"|"+cLinCond+"|N|"+Padr(Substr(SA1->A1_END,1,50),50)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada que permite personalizar  ³
//³os parametros no envio para a impressão .  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLJ7050
   xRet  := U_FTVD7050(cRetorno,@xImpTick)   
   If ValType(xRet) == "C"
      cRetorno  := xRet
   EndIf
   If ValType(xImpTick) == "L"
      If !xImpTick
       	 lImpTick := .F.
      EndIf
   EndIf
EndIf

If lLog1 .AND. lLog4 .AND. nHandle >= 0 
	nSize    := FSeek( nHandle, 0, 2 )
	cRBuffer := Space( nSize )

	FSeek( nHandle, 0, 0 )
	FRead( nHandle, @cRBuffer, nSize )

	cRBuffer := Encript( cRBuffer, 1 )
	If !("#SERIE" $ cRBuffer)
		cRBuffer := cRBuffer + "#SERIE" + cSerie + "#"
	EndIf

	FSeek( nHandle, 0, 0 )
	FWrite( nHandle, Encript( cRBuffer, 0 ) )
EndIf            

cRetorno := Replace( cRetorno, ",", "_" )

nRet    := IFAbreCup(nHdlECF, cRetorno)
If nRet == 1
	Return( {.F.,'',''} )
EndIf

cRetorno   := Space(nTamL1DOC)
nRet       := IFPegCupom( nHdlECF, @cRetorno, "D|"+AllTrim(cSerie))
If nRet == 1
	Return( {.F.,'',''} )
EndIf

cNumCup := StrZero(Val(cRetorno),nTamL1DOC,0)
cNumCup := cNumPdv + Substr( cNumCup,1+Len(cNumPdv),Len(cNumCup)-Len(cNumPdv) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Remonta o array de impostos, caso haja algum itens ³
//³deletado no aCols                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aImpsSL2) > 0
	aBkpImpsSl2 := aClone(aImpsSL2)
	aImpsSL2 := {}
EndIf

For nX := 1 To Len(aCols) 
	If !aCols[nX][Len(aHeader) + 1]
		Aadd(aImpsSL2, aBkpImpsSl2[nX]) 
	EndIf
Next nX

DbSelectArea("SL2")
aAreaSL2 := GetArea()
DbSetOrder(1)
DbSeek(xFilial("SL2")+SL1->L1_NUM)
While !Eof() .AND. SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM
	nAliqIVA	:= 0
	nAliq		:= 0
	nTotImp		:= 0
	cUnit		:= ""
	cValDescIt	:= ""
	nItem++

	// Posiciona produto para pegar a descricao.
	SB1->( DbSetOrder( 1 ) )
	SB1->( DbSeek( xFilial( "SB1" ) + SL2->L2_PRODUTO ) )

	cProduto	:=	SL2->L2_PRODUTO
	cDescrip    :=	SB1->B1_DESC
	nQuant      :=	SL2->L2_QUANT
	nVlrUnit	:=	SL2->L2_PRCTAB

	cQuant     := Str(nQuant,12,3)
	cUnit      := Str(nVlrUnit,12,4)
	cValDescIt := Str(SL2->L2_VALDESC,9,2)	
	
	For nImp := 1 To Len(aImpsSL2[nItem][3])
		If aImpsSL2[nItem][3][nImp][4] > 0
			If Upper(AllTrim(aImpsSL2[nItem][3][nImp][1])) $ cImps1     //Os impostos que soman no IVA
				nAliqIVA	:= nAliqIVA + aImpsSL2[nItem][3][nImp][2]
				nTotImp		:= nTotImp + aImpsSL2[nItem][3][nImp][4]
			ElseIf Upper(AllTrim(aImpsSL2[nItem][3][nImp][1])) $ cImps2 //Os impostos internos
				nAliq		:= nAliq + aImpsSL2[nItem][3][nImp][2]
				nTotImp		:= nTotImp + aImpsSL2[nItem][3][nImp][4]
			Else
				nTotImp		:= nTotImp + aImpsSL2[nItem][3][nImp][4]
			EndIf
		EndIf
	Next nImp
	
	cProduto  := IIF(!lImpTick,Padr(cProduto,20),Alltrim(cProduto))
	cDescProd := AllTrim(cDescrip)
	cRetorno  := " "                                                
	                                             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Venda Assistida Sem a concomitancia ativada (MV_LJVACC=F) 				     ³
	//³ Nao imprime pq se estiver com venda concomitante jah foi impresso o item     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    If !lVAssConc            

		If LJAnalisaLeg(39)[1]
	    	dbSelectArea("SB1")
	    	dbSetOrder(1)
	
	    	If dbSeek(xFilial("SB1") + cProduto)
	    		If !Empty(SB1->B1_CODBAR)
	    	   		cProduto := SB1->B1_CODBAR
	    	 	EndIf
	    	EndIf
	    
	    EndIf
		nRet	:=	IFRegItem(		nHdlECF			, cProduto	, cDescProd		, AllTrim(cQuant)	, ;
									AllTrim(cUnit)	, cValDescIt, AllTrim(Str(nAliqIVA,5,2))   ;   
									+ "|" +  AllTrim(Str(nAliq,5,2)) + " |" + cIncluiIVA )         
    EndIf 
	If nRet  == 1
		Return( {.F.,'',''} )
	EndIf
	DbSkip()
End
RestArea(aAreaSL2)

SE4->(DbSetOrder(1))
SE4->(DbSeek( xFilial("SE4") + cCond ))
If SL1->L1_DESCONT > 0 .OR. SE4->E4_DESCFIN <> 0  
	If cSerie == "B" .AND. ( FTVDGetStation("LG_IMPFISC") == AllTrim( "EPSON TM-U220AF" ) .OR. FTVDGetStation("LG_IMPFISC") == AllTrim( "EPSON TM-300AF+" ) .OR. FTVDGetStation("LG_IMPFISC") == AllTrim( "EPSON TM-2000AF+" ) )

		// Posiciona no primeiro item.
		aAreaSL2 := GetArea()
		SL2->( DbSetOrder( 1 ) )
		SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )
		
		nX := 1
		While !Eof() .AND. SL2->L2_FILIAL + SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM
			If !aCols[nX][Len(aCols[nX])]
				For nY := 1 To 9
					If SL2->(FieldPos("L2_VALIMP" + cValToChar(nY))) > 0 
						If &("SL2->L2_VALIMP" + cValToChar(nY)) > 0
							nDesconto += Round( ((aCols[nX][nPosVlrItem]+nTotImp)/(1 + (&("SL2->L2_ALQIMP" + cValToChar(nY))/100))) * (1 + (&("SL2->L2_ALQIMP" + cValToChar(nY))/100)), 2)
						EndIf
					EndIf
				Next nY
				DbSkip()
			EndIf
			nX++
		End
		nX:= 1
	   	While nX < 6 .AND. nQtdAliq < 2
			If &("SL1->L1_VALIMP" + cValToChar(nX)) > 0
			    nQtdAliq++
			    nAliquota := Round((&("SL1->L1_VALIMP" + cValToChar(nX)) * 100) / &("SL1->L1_BASIMP" + cValToChar(nX)), 2)
			EndIf
			nX++
		End
		If nQtdAliq == 1
			nDesconto := Round( FTVDT_DscV(2) * ( 1 + (nAliquota / 100) ), 2)
		Else
			nDesconto := Round( nDesconto * ( SL1->L1_DESCNF / 100 ), 2)
		EndIf
		cDescTotal := " |"+Strzero( nDesconto, 12, 2)+"|0|"
		RestArea(aAreaSL2)
	Else
	   cDescTotal := " |"+Strzero(SL1->L1_DESCONT,12,2)+"|0|"
	EndIf
    IFDescTot(nHdlECF,cDescTotal)
    cDescTotal := " |"+Strzero(SL1->L1_DESCONT,12,2)+"|0|"
	cDescTotal := Replace( cDescTotal, "|", "")
    cDescTotal := SubStr( cDescTotal, 1, Len( cDescTotal ) - 1 )
EndIf

If Len(aAcrescimo) > 0 .AND. (aAcrescimo[1] > 0 .OR. aAcrescimo[2] > 0)
	// Acrescimo em valor no total
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acrescimo para fatura A deve ser calculado sobre o valor liquido.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cSerie == "A"
		cTotAcrs   := " |" + StrZero( ( FTVDT_Subtotal(2) - (FTVDT_ImpsV("1",2) + FTVDT_ImpsV("3",2)) ) * ( aAcrescimo[2] / 100 ), 12, 2) + "|0|"
	Else
		cTotAcrs   := " |" + StrZero( FTVDT_Total(2) - FTVDT_Subtotal(2),12,2) + "|0|"
	EndIf
	IFAcresTot(nHdlECF,cTotAcrs)
    cTotAcrs   := " |" + StrZero( FTVDT_Total(2) - FTVDT_Subtotal(2),12,2) + "|0|"
    cTotAcrs := Replace( cTotAcrs, "|", "")
    cTotAcrs := SubStr( cTotAcrs, 1, Len( cTotAcrs ) - 1 )
EndIf

If !FTVDImprTot( Val(cTotAcrs), Val(cDescTotal), IIf(aAcrescimo[1] > 0, aAcrescimo[2], 0 ) )
	Return( {.F.,'',''} )
EndIf
nLineRod :=	11

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ha mensagem promocional e fecha o cupom.³
//³Caracter para quebra delinha '_'                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Substr(cMvLjFisMs,1,1)=="&"
	cMvLjFisMs := &(Substr(cMvLjFisMs,2,Len(cMvLjFisMs)))
EndIf

cMensagem := AllTrim(cMvLjFisMs)
If cMensagem <> ""
	cMensagem += "_"
EndIf

cMensagem += AllTrim(FTVDGetStation("LG_MSGCUP"))

If AllTrim(SM0->M0_ESTCOB) == "BA"
	cMensagem := STR0061 + CHR(13) + CHR(10) + cMensagem   //"Orientação ao Consumidor Província de Buenos Aires 0800 222 9042"
EndIf
nRet := IFFechaCup( nHdlECF,cMensagem )
If nRet == 1
	nRet := IFCancCup( nHdlECF )
	Return( {.F.,'',''} )
EndIf

aRet := { .T. , {cNumCup,cNumPdv},'' }

If ( nImpSegVia > 0 ) .AND. lFiscal .AND. lImpTick
	For nY := 1 to nImpSegVia
		If xOpt == 2
			nRet :=	IFReimprime(nHdlECF)	   		//Efetua a Reimpressao do cupom em impressoras Hasar
		EndIf
		While nRet <> 0 .AND. xOpt == 2
			L010AskImp( @xOpt , nRet, .F.)
			If xOpt == 2
				nRet :=	IFReimprime(nHdlECF)		//Efetua a Reimpressao do cupom em impressoras Hasar								
			EndIf
		End
	Next nY
EndIf    

Return(  aRet  )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funci¢n   ³ GrabLogHsr³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³ Grabacion de Log                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HASAR SMH/PL-8F y SMHP-PR4F                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrabLogHsr( cText )

Local cFile	:= '\LOGHASAR\'

xNumCaixa()

cFile += SA6->A6_COD + SubStr(  Dtos( dDataBase ), 5 ) + '.LOG'

If !File(cFile)
	nHnd	:= FCreate( cFile )
Else
	nHnd	:= FOpen( cFile, 2 )
EndIf

FSeek( nHnd, 0, 2 )
FWrite( nHnd, Time() + '  ' + cText + Chr(13) + Chr(10) )

FClose( nHnd )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FTVDImprTotºAutor ³Vendas Clientes     º Data ³  26/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Hace la impresion del total tender en la factura           º±±
±±º          ³ (localizações Argentina).                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ExpN1 :=Valor de acrescimo da venda                         º±±  
±±º          ³ExpN2 :=Valor de desconto  da venda                   	  º±±  
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaLoja - Venda Assistida                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDImprTot( nAcresTotal, nDescTotal, nAcresPerc )

Local nImp			:= 0
Local nItem			:= 0
Local nTotPag		:= 0
Local _nIVA			:= 0
Local _nTotal		:= 0
Local nIBP			:= 0
Local nIB2			:= 0
Local nIB4			:= 0
Local nIVP			:= 0
Local nTotPecep		:= 0
Local nRet			:= 1
Local cAliqIVA		:= ""
Local cTexto		:= ""
Local cValor		:= ""
Local cRetorno		:= ""
Local cPercepcion	:= ""
Local aRet			:= {}

DEFAULT nAcresPerc := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perceptions - Impresion de Percepciones  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nIB2 := 0
nIBP := 0
For nItem := 1 To Len(aImpsSL2)
	For nImp := 1 To Len(aImpsSL2[nItem][3])
		If aImpsSL2[nItem][3][nImp][4] > 0
			If Upper(AllTrim(aImpsSL2[nItem][3][nImp][1])) $ "IB2"
				nIB2	+=	aImpsSL2[nItem][3][nImp][4] * (1+(nAcresPerc/100))
			ElseIf Upper(AllTrim(aImpsSL2[nItem][3][nImp][1])) $ "IBP"
				nIBP	+=	aImpsSL2[nItem][3][nImp][4] * (1+(nAcresPerc/100))
			ElseIf Upper(AllTrim(aImpsSL2[nItem][3][nImp][1])) $ "IB4"
				nIB4	+=	aImpsSL2[nItem][3][nImp][4] * (1+(nAcresPerc/100))
			ElseIf Upper(AllTrim(aImpsSL2[nItem][3][nImp][1])) $ "IVP"
				nIVP	+=	aImpsSL2[nItem][3][nImp][4] * (1+(nAcresPerc/100))
			EndIf
		EndIf
	Next nImp
Next nItem

nTotPecep := (nIB2 + nIBP + nIB4 + nIVP)

If nIB2 > 0
	cAliqIVA  := "**.**"
	cTexto    := "Perc. Bs.As."
	cValor    := AllTrim(Str(nIB2,14,2))
	cPercepcion += cAliqIVA+"|"+cTexto+"|"+cValor+"|"
EndIf

If nIB4 > 0
	cAliqIVA  := "**.**"
	cTexto    := "Perc. Tucuman"
	cValor    := AllTrim(Str(nIB4,14,2))
	cPercepcion += cAliqIVA+"|"+cTexto+"|"+cValor+"|"
EndIf

If nIVP > 0
	cAliqIVA  := "**.**"
	cTexto    := "Perc. IVA"
	cValor    := AllTrim(Str(nIVP,14,2))
	cPercepcion += cAliqIVA+"|"+cTexto+"|"+cValor+"|"
EndIf

If nIBP > 0
	cAliqIVA  := "**.**"
	cTexto    := "Perc. Cap.Fed"
	cValor    := AllTrim(Str(nIBP,14,2))
	cPercepcion += cAliqIVA+"|"+cTexto+"|"+cValor+"|"
EndIf

xNumCaixa()

cRetorno  := " |c|0" + Space(50) 
nRet      := IFSubTotal(nHdlECF,@cRetorno)
If nRet == 1
	Return(.F.)
EndIf

aRet := LjStr2Array(cRetorno)
If Len( aRet ) < 3
	If Type("lAutoExec") <> "L" .OR. !lAutoExec		
		MsgAlert(STR0038)    //"Erro no Sub-Total do documento. Erro da Impressora Fiscal"
	Else
		Conout(STR0038)    //"Erro no Sub-Total do documento. Erro da Impressora Fiscal"
	EndIf	
	GrabLogHsr( STR0039 + SL1->L1_NUM )   //"Erro no Sub-Total, nao retorna os dados do documento"

	nRet  := IFCancCup(nHdlECF)
	If nRet == 1
		Return( .F. )
	EndIf
	
	Return( .F. )
EndIf

_nIVA    := If(aRet[5] == NIL, 0, Val( aRet[5] )) //Total de IVA
_nTotal  := If(aRet[4] == NIL, 0, Val( aRet[4] )) //Total da venda
nTotPag	 :=	_nTotal + nTotPecep						//Soma as Percepciones

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TotalTender - Total pagado en letras   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNCCUsada > 0 
    nTotPag := IIF( (nTotPag + 0.01 == FTVDT_Total(2)) .OR. (nTotPag - 0.01 == FTVDT_Total(2)), FTVDT_Total(2), nTotPag)                                             
	cRetorno := FTVDDefForm( nTotPag )  //rafael arg 
Else
	cRetorno := FTVDDefForm( nTotPag, nAcresTotal, nDescTotal)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inserido Total do Sistema para tratamento de arredondamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
cRetorno += "," + cValToChar( FTVDT_Total(2)) //rafael arg - 

If Len(cPercepcion)>0
	cPercepcion := SubStr(cPercepcion, 1, Len(cPercepcion)-1)
EndIf

nRet := IFPagto(nHdlECF,cRetorno+","+cPercepcion)
If nRet == 1
	Return(.F.)
EndIf

Return ( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FTVDImpItCC   ³ Autor ³ Vendas Clientes      ³ Data ³ 27/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime o item quando for venda Assistida concomitante          ³±±
±±³          ³ MV_LJVACC =  T												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpItCC( nItem, aTmpCols, aTmpHeader, aIcms , lEndVendCC)

Local lRet 			 := .T.										// Retorno da funcao 
Local nRet           := 0          								// Retorno do status da impressao
Local cNumCupom 	 := Space(TamSX3("LR_NUM")[1])      		// Numero do proximo cupom
Local cNumPdv 		 := Space(TamSX3("LR_PDV")[1])				// Numero do PDV que ira imprimir o cupom 
Local cRetorno		 := Space(10)								// Variavel de retorno
Local cCodProd       := ""										// Codigo do Produto na linha de digitacao atual
Local nPosDescr      := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESCRI"})][2]		// Posicao da Descricao do produto
Local cDescriProd    := ""										// Descricao do produto
Local cQuant         := ""                                      // Quantidade do Produto na linha de digitação
Local cVrUnit        := ""                                      // Valor unitario                                                		
Local cDesconto      := "" 										// Desconto do item
Local nPosValIpi	 := aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))=="LR_VALIPI" })
Local cVlrItem	     := ""										// Valor do item
Local cSitTrib       := ""										// Situacao tributaria
Local cUnidMed       := SB1->B1_UM								// Unidade de medida
Local cUnit          := ""										// Unidade
Local nVlrIcmsRet	 := 0										// Icms retido
Local nVlrTotIcmsRet := 0										// Valor do ICMS retido
Local lImpOk		 := .F.										// Impresso OK
Local cValDescIt     := ""										// Desconto do Item
Local nAliqIVA       := 0										// Aliquota do Imposto IVA
Local nAliq          := 0										// Aliquota
Local cIncluiIVA     := ""										// Inclui IVA
Local nAliquota		 := 0										// Aliquota
Local nAliqRed       := 0										// Aliquota de Reducao
Local cTpSolCf       := SuperGetMv("MV_TPSOLCF")                //Parametro para validacao do tipo de cliente para o calculo do solidario
Local lFTVD7013		 := ExistBlock("FTVD7013")					// Ponto de entrada
Local lChaFinalVD	 := .F.									    // Verifica se estah sendo chamada da finalizacao da venda
Local nPosTes		 := aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))=="LR_TES" }) // Tes
Local nPosProd		 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDesc		 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESC"})][2]		// Posicao do percentual de desconto
Local nPosValDesc	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VALDESC"})][2]	// Posicao do valor de desconto
Local nPosQuant		 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_QUANT"})][2]		// Posicao da Quantidade
Local nPosVlItem	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VLRITEM"})][2]	// Posicao do Valor do item
Local nPosVlUnit	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_VRUNIT"})][2]		// Posicao do Valor unitario do item
Local lVAssConc	     := FTVDVassConc()						//Indica se o cliente utiliza a Vda Assistida Concomitante
Local aTamL2_VALDESC := TamSX3("L2_VALDESC")                // Tamanho do campo L2_VALDESC
Local aTamL2_VRUNIT  := TamSX3("L2_VRUNIT")                 // Tamanho do campo L2_VRUNIT
Local aTamL2_VLRITEM := TamSX3("L2_VLRITEM")                // Tamanho do campo L2_VLRITEM
Local lFunImp		 := .F.									// Se a funcao da impressora eh 01 no LojxEcf
Local lVerHora		 := .T.									// Se a hora eh para verificar a hora, dependendo do retorno do LojxEcf

DEFAULT lEndVendCC	 := .F.									// Finaliza Venda Concomitante
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz um tratamento para saber se esta funcao estah sendo cha- ³
//³ mada da validacao do produto na digitacao ou na finalizacao  ³
//³ da venda. Caso afirmativo forca a criacao da aCols e aHader  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Valtype(aTmpCols) == "A"
	lChaFinalVD := .T.
	aCols := aTmpCols
EndIf	

If Valtype(aTmpHeader) == "A"
	aHeader := aClone( aTmpHeader )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for chamada da finalizacao, forca a inicializacao da variavel n   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lChaFinalVD
	n := nItem
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodProd      := aCols[nItem][nPosProd]
cDescriProd   := aCols[nItem][nPosDescr]                                                 
cDesconto     := Str(aCols[nItem][nPosValDesc],aTamL2_VALDESC[1],aTamL2_VALDESC[2]) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o produto nao tiver preco nao envia para o ECF            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. ( aCols[nItem][nPosVlItem] <= 0 .OR. aCols[nItem][nPosVlUnit] <= 0 )
	If Type("lAutoExec") <> "L" .OR. !lAutoExec		
		MsgAlert( STR0046 + AllTrim(aCols[nItem][nPosDescr]) + STR0047 ) // "O produto " - " está sem preço de venda e não será registrado!"
	Else
		Conout( STR0046 + AllTrim(aCols[nItem][nPosDescr]) + STR0047 ) // "O produto " - " está sem preço de venda e não será registrado!"
	EndIf	
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a data da impressora, nao permite a impressao se a  ³
//³ data do ECF for diferente da data do sistema                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. LjEcfIFData( @lFunImp, @lVerHora )
	If !lFunImp 	    
		If !FTVDVerifHora()
		    lRet := .F.
		EndIf
	Else
		If !lVerHora
			lRet := .F.
		EndIf		
	EndIf
EndIf
If cGetCliDir == NIL
   cGetCliDir := GetClientDir()
EndIf 
If !File( cGetCliDir+"SIGALOJA.INI" )
	WritePProString("Condicao de Pagamento", "Retencoes", "RETENCOES", cGetCliDir+"SIGALOJA.INI")
EndIf

If lRet .AND. nItem == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha um cupom em aberto. Caso afirmativo, faz o    ³
	//³ cancelamento antes da abertura de outro                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := IFStatus( nHdlECF, '5', @cRetorno )
	If nRet == 7
		nRet := IFCancCup( nHdlECF )
		If FTVDVerCmd( nRet )
			Inkey(8)   // dá um tempo para a impressora fazer a impressao do cancelamento
		Else
			lRet := .F.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o cupom fiscal                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If LjAnalisaLeg(42)[1]
		If !FTVDCxAberto(.T.,xNumCaixa())
			nRet := 1
		Else
			nRet := IFAbreCup(nHdlECF ,Nil ,Nil ,Nil ,@lImpCpfNpj )
		EndIf
	
	Else
		nRet := IFAbreCup(nHdlECF,Nil ,Nil, Nil ,@lImpCpfNpj)
	EndIf
	If !FTVDVerCmd( nRet )
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega o numero do cupom fiscal                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := IFPegCupom( nHdlECF, @cNumCupom )
	If !FTVDVerCmd( nRet )
		lRet := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega o numero do PDV                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet := IFPegPDV( nHdlECF, @cNumPdv )
	If !FTVDVerCmd( nRet )
		lRet := .F.
	EndIf
EndIf

If lRet 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "SB1" )
	DbSetOrder(1)
	SB1->(DbSeek(xFilial("SB1")+ cCodProd ))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB0   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "SB0" )
	DbSetOrder(1)
	SB0->(DbSeek(xFilial("SB0")+SB1->B1_COD))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SF4   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "SF4" )
	DbSetOrder(1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for chamada da finalizacao, pesquisa como TES gravado             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lChaFinalVD
	   SF4->(DbSeek(xFilial("SF4")+SL2->L2_TES ))
	Else                                          
	   SF4->( DbSeek( xFilial("SF4") + aColsDet[n][nPosTes] ) )
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a situacao tributaria do item                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDStrib( @cSitTrib, @nAliquota, @nAliqRed, cTpSolCf, nItem )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica na venda concomitante se a aliquota esta permitida  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVAssConc
	   lRet := FTVDChkIcm( nAliquota, aIcms )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata as variaveis para o registro do item                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    cVrUnit	 := Str(((( ( aCols[nItem][nPosVlUnit] + (( aCols[nItem][nPosValDesc] + aColsDet[n][nPosValIPI] ) / aCols[nItem][nPosQuant] )) * aCols[nItem][nPosQuant]) + nVlrIcmsRet ) / aCols[nItem][nPosQuant]),aTamL2_VRUNIT[1],aTamL2_VRUNIT[2])
	cQuant 	 := StrZero(aCols[nItem][nPosQuant],8,3)
	cVlrItem := Str(Val(cVrUnit) * aCols[nItem][nPosQuant],aTamL2_VLRITEM[1],aTamL2_VLRITEM[2])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para tratamento das informacoes a serem     ³
	//³ enviadas para o ECF. Utiliza o mesmo ponto de entrada usado  ³
	//³ nas vendas nao concomitantes                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFTVD7013
		aRetFTVD7013 := ExecBlock("FTVD7013",.F.,.F.,{cCodProd, cDescriProd, cQuant, cVrUnit, cDesconto, cSitTrib, cVlrItem })
		If ValType( aRetFTVD7013 ) == "A" .AND. Len( aRetFTVD7013 ) >= 7
			cCodProd 	:= aRetFTVD7013[1]
			cDescriProd	:= aRetFTVD7013[2]
			cQuant 		:= aRetFTVD7013[3]
			cVrUnit		:= aRetFTVD7013[4]
			cDesconto	:= aRetFTVD7013[5]
			cSitTrib	:= aRetFTVD7013[6]
			cVlrItem	:= aRetFTVD7013[7]
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime os itens validando                                   ³
//| a impressao do codigo de barras para venda nao concomitante  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
   	If SuperGetMv("MV_CODBAR",,"N") == "S" .AND. !Empty(SB1->B1_CODBAR)
		cCodProd	:= SB1->B1_CODBAR
	EndIf
    If LJAnalisaLeg(39)[1]
    	dbSelectArea("SB1")
    	dbSetOrder(1)

    	If dbSeek(xFilial("SB1") + cCodProd)
    		If !Empty(SB1->B1_CODBAR)
    	   		cCodProd := SB1->B1_CODBAR
    	 	EndIf
    	EndIf
    
    EndIf
	nRet := IFRegItem( nHdlECF, cCodProd , cDescriProd, cQuant,;
					   cVrUnit, cDesconto, cSitTrib   , cVlrItem,;
					   cUnidMed )
	If !FTVDVerCmd( nRet )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se falhar a impressao do item, faz a delecao na aCols para nao haver ³
		//³ divergencias entre o cupom fiscal e a tela de vendas                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("lAutoExec") <> "L" .OR. !lAutoExec		
			MsgStop( STR0049 + AllTrim(Upper(cDescriProd))+ STR0050 )   //"Não foi possível registrar o item "...+" devido a problemas no ECF. Este produto será excluído!!"
		Else
			Conout( STR0049 + AllTrim(Upper(cDescriProd))+ STR0050 )   //"Não foi possível registrar o item "...+" devido a problemas no ECF. Este produto será excluído!!"
		EndIf		
		lRet := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se houve algum erro com o registro do item no ECF, faz a delecao na  ³
//³ aCols e no aColsDet                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao de validacao da Delecao do padrao da Venda Assistida  ³
	//³ mas nao serah necessario enviar o cancelamento para o ECF            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTVDValDel( .F., .F., .F.,lEndVendCC)
	aCols[n][Len(aCols[n])]		:= .T.
	If Len(aColsDet) >= n
	   aColsDet[n][Len(aColsDet[n])] 	:= .T.
	EndIf   
EndIf

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FTVDStrib    ³ Autor ³ Vendas Clientes      ³ Data ³ 27/07/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a situacao tributaria do item                          ³±±
±±³          ³ 					   						   				       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDStrib( cSitTrib, nAliquota, nAliqRed, cTpSolCf, nItem ) 
Local aLjExcecao	:= {}

If MaFisFound("IT",nItem)
	aLjExcecao := MaFisRet(nItem,"IT_EXCECAO")
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a situacao tributaria do item                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SF4->F4_ISS == "S" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. GetNewPar("MV_DESCISS", .F.) ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
	If SB1->B1_ALIQISS > 0
		cSitTrib := "S" + AllTrim (Str( SB1->B1_ALIQISS,5,2 ))
	Else                                                                                                        
		cSitTrib := "S" + AllTrim (Str( SuperGetMv("MV_ALIQISS"),5,2 ))
	EndIf
	
ElseIf ((SB1->B1_PICMRET > 0 .OR. SB1->B1_PICMENT > 0) .OR. (Len(aLjExcecao) > 0 .AND. (aLjExcecao[3] > 0 .OR. aLjExcecao[16] > 0 )) );
		.AND. SA1->A1_TIPO $ cTpSolCf .AND. SF4->F4_BSICMST <> 100
	cSitTrib := "F"										// Substituicao tributaria (Icms Solidario)
	
ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100
	nAliqRed := SB0->B0_ALIQRED							// Considero a alíquota de redução do cadastro de produtos
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Foi aberto um ponto de entrada para que o cliente possa utilizar ³
	//³a aliquota de redução que cadastrou na tabela SL4 ao invés de    ³
	//³utilizar a do SB0					                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("FTVD7017")
		nAliqRed := ExecBlock("FTVD7017",.F.,.F.)
		If Valtype(nAliqRed) <> "N" .OR. nAliqRed >= 100
			nAliqRed := SB0->B0_ALIQRED
		EndIf
	EndIf
	cSitTrib := "T" + AllTrim(Str(nAliqRed,5,2))		// Com redução de Icms na Base de Cálculo do Imposto
	
ElseIf SF4->F4_LFICM == "I"								// Isento
	cSitTrib := "I"
	
ElseIf SF4->F4_LFICM == "N" .OR. SF4->F4_LFICM == "O"			// N„o sujeito a ICMS
	cSitTrib := "N"
Else													// Com ICMS
	nAliquota := AliqIcms(	"N","S",SA1->A1_TIPO,"I",;
							NIL,.T.)
	cSitTrib := "T" + AllTrim(Str(nAliquota,5,2))
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDDefFormºAutor  ³Vendas Clientes     º Data ³  08/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define a string que sera enviada para o ECF para registrar  º±±
±±º          ³a forma de pagamento                                        º±±
±±º          ³Tem que estar com o SL1 posicionado                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³lTefOk:=Resultada da transacao TEF                          º±±
±±º          ³ExpN1 :=Valor total dos itens                               º±±
±±º          ³ExpN2 :=Valor de acrescimo da venda                    	  º±±  
±±º          ³ExpN3 :=Valor de desconto total da venda                    º±±  
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDefForm( nValorItem , nAcrescimo, nDesconto ,nValSemTef )

Local cFormaPgtos	:= "" 					// Retorno da funcao. Retorna as formas de pagto 
Local cFormaPBKP	:= "" 					// Retorno da funcao. Retorna as formas de pagto 
Local aFormaAux		:= {} 					// Array auxiliar que eh alimentada com as formas de pagto
Local nTipoDescri	:= SuperGetMv("MV_LJPAGTO")	// Determina como sera a descricao da forma de pagto
Local nPos			:= 0 					// Variavel auxiliar para busca em strings
Local nPosDescri    := 0					// Posicao da descricao encontrada no array
Local sAdmPgto		:= ""					// Administradora financeira
Local cDescri		:= ""					// Descricao da forma de pagamento
Local cFormRet      := ""					// Forma de pagamento para retencoes de impostos
Local nX			:= 0 					// Variavel para controle de looping
Local lUsaRegime	:= .F.					// Usa Regime especial (Orcamento com reserva e impressao de pedido no ECF
Local nValorIss		:= 0					// Valor do Iss da Venda
Local cOrigem 		:= If(FunName()=="RPC", "LOJA010", FunName()) 	// Origem
Local nVlrTotal		:= If(Funname()$"FRTA271/FRTA010",SL1->L1_VLRTOT,FTVDT_Total(2))
Local nPosPgto		:= 0

DEFAULT nValorItem  := 0					// Valor total da venda pelos Itens
DEFAULT nAcrescimo	:= 0					// Acrecimo do item
DEFAULT nDesconto   := 0 					// Valor de desconto no total
DEFAULT nValSemTef	:= 0					// Valor da forma de pagamento desconsiderando o TEF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³lUsaRegime:                                                         ³
//³     .F. -> Indica que a venda via TEF nao utiliza o Regime Especial³
//³     .T. -> Indica que a venda via TEF utiliza Regime Especial      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(SL1->L1_ORCRES)
	lUsaRegime := .T.
Else
	lUsaRegime := .F.
EndIf

If Funname()$"FRTA271/FRTA010"
	nNCCUsada := 0
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao das variaveis                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cGetCliDir == NIL
   cGetCliDir := GetClientDir()
EndIf
If cProfStr1 == NIL
   cProfStr1  := GetPvProfString("Condicao de Pagamento", "Retencoes", "RETENCOES", cGetCliDir+"SIGALOJA.INI")
EndIf 
cFormRet := cProfStr1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O sistema vai verificar o parametro MV_LJPAGTO para verificar    ³
//³qual a forma de pagamento sera registrada no ECF. O cliente      ³
//³podera utilizar a descricao da tabela 24 do SX5 ou a descricao   ³
//³cadastrada no arquivo de administradoras (SAE).                  ³
//³Se "1" - Via tabela 24 do SX5, se "2" - Via descricao do SAE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nNCCUsada < nVlrTotal
	DbSelectArea("SL4")
	DbSetOrder(1)
	DbSeek(xFilial("SL4") + SL1->L1_NUM)
	While !Eof() .AND. SL4->L4_FILIAL + SL4->L4_NUM == xFilial("SL4") + SL1->L1_NUM .AND. Empty(SL4->L4_ORIGEM)
		If SL4->L4_VALOR > 0
			nPos := aScan( aFormaAux, { |x| AllTrim(x[1]) == AllTrim(SL4->L4_FORMA) } )
			If (nPos == 0) .OR. (nPos <> 0 .AND. nTipoDescri == 2)
				If !(AllTrim(SL4->L4_FORMA) $ MVCHEQUE + "," + "CR" .OR. IsMoney(SL4->L4_FORMA)) .AND. nTipoDescri == 2
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busca no aPgtos a posicao correspondente ao SL4 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosPgto := Ascan(aPgtos,{|x| DTOS(x[1])		 + Str(x[2]) 		 + AllTrim(x[3])		  + AllTrim(x[8]) == ;
												  DTOS(SL4->L4_DATA) + Str(SL4->L4_VALOR)+ AllTrim(SL4->L4_FORMA) + AllTrim(SL4->L4_FORMAID)})

					If nPosPgto > 0 
						sAdmPgto := aPgtos[nPosPgto][4][5]
					EndIf	
				EndIf
			
				If !(AllTrim(SL4->L4_FORMA)$MVCHEQUE+","+"CR" .OR. IsMoney(SL4->L4_FORMA)) .AND. nTipoDescri == 2 .AND. Len(sAdmPgto)>0
					cDescri := AllTrim(Subst(sAdmPgto,7,Len(sAdmPgto)-6)) 	// Descricao do SAE
				Else
					cDescri := AllTrim(Tabela("24",AllTrim(SL4->L4_FORMA),.F.))			// Tabela 24
				EndIf
				nPosDescri := aScan( aFormaAux, { |x| AllTrim(x[1]) == AllTrim(SL4->L4_FORMA) .AND. ;
				                                       AllTrim(x[2]) == AllTrim(cDescri) } )
				If nPosDescri == 0 
					If nNCCUsada > 0
						If nValorItem == nVlrTotal .AND. cOrigem == "FATA701" .AND. SL1->L1_TIPO == "P"
							aAdd( aFormaAux, { AllTrim(SL4->L4_FORMA), cDescri, Round( Abs(((SL4->L4_VALOR / nVlrTotal) * nValorItem) - nNCCUsada ), 2 ) } )												
						Else
							aAdd( aFormaAux, { AllTrim(SL4->L4_FORMA), cDescri, Round( (SL4->L4_VALOR / nVlrTotal) * (nValorItem + nAcrescimo - nDesconto), 2 ) } )
						EndIf				 	
				 	Else
	                	aAdd( aFormaAux, { AllTrim(SL4->L4_FORMA), cDescri, SL4->L4_VALOR } )
				 	EndIf
				Else
				   aFormaAux[nPosDescri][3] += SL4->L4_VALOR			
				EndIf
			Else
				aFormaAux[nPos][3] += SL4->L4_VALOR
			EndIf
			sAdmPgto := ""
		EndIf
		SL4->(DbSkip())
	End     
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi pago com creditos (NCC)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SL1->L1_CREDITO > 0 .AND. nNCCUsada > 0
	cDescri := AllTrim(Tabela("24","CR",.F.))			// Tabela 24
	aAdd( aFormaAux, { "CR", cDescri, Round( (SL1->L1_CREDITO / nVlrTotal) * (nValorItem + nAcrescimo - nDesconto), 2 ) } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a string cFormaPgtos para enviar para o ECF                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSort(aFormaAux,,,{|x,y| x[3]<y[3]})
For nX := 1 to Len(aFormaAux)
	If Trim( aFormaAux[nX][1] ) $ _FORMATEF .AND. lUsaRegime
		lUsaCartao := .T. 
		If lFuturoTef
			cFormaPgtos += (GetPvProfString(STR0009, "FUTURO_TEF", "FUTURO TEF", cGetCliDir+"SigaLoja.ini")) + "|" + AllTrim(Str(aFormaAux[nX][3],14,2)) + "|" //"FORMAS DE PAGAMENTO"
		Else
			cFormaPgtos += (GetPvProfString(STR0009, "RECEPCAO_TEF", "RECEPCAO TEF", cGetCliDir+"SigaLoja.ini")) + "|" + AllTrim(Str(aFormaAux[nX][3],14,2)) + "|" //"FORMAS DE PAGAMENTO"
		EndIf		
	Else
		If Trim( aFormaAux[nX][1] ) $ _FORMATEF	.AND. lHomTef
			cFormaPBKP +=  Trim(aFormaAux[nX][2])  + "|" + AllTrim(Str(aFormaAux[nX][3],14,2)) + "|"
		Else	
			cFormaPgtos += Trim(aFormaAux[nX][2]) + "|" + AllTrim(Str(aFormaAux[nX][3],14,2)) + "|"
		EndIF
		If !(Trim( aFormaAux[nX][1] ) $ _FORMATEF)
			nValSemTef	+=	aFormaAux[nX][3]		// Totalizador das formas diferentes do TEF
		EndIf	
	EndIf
Next nX

If lHomTef
	cFormaPgtos +=	cFormaPBKP
EndIf

If FTVDAbISS()
	nValorIss := MaFisRet(,'NF_VALISS')
Else           
	nValorIss := 0
EndIf
If ( FTVDPCCRet() + nValorIss ) > 0 .AND. !Empty( cFormaPgtos )
	cFormaPgtos += cFormRet + "|" + AllTrim(Str(( FTVDPCCRet() + nValorIss ),14,2)) + "|"
EndIf
         
Return cFormaPgtos
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDVldAlItºAutor ³Vendas Clientes     º Data ³  08/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Esta funcao valida se o item jah foi impresso. Caso afirma- º±±
±±º          ³tivo nao permite que nenhum campo da aCols seja alterado.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida Concomitante                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDVldAlIt()
Local lRet 			:= .T.		// Retorno da funcao
Local nPosProd 		:= 0		// Posicao do codigo do produto na aCols
Local nPosVlrItem   := 0		// Posicao do valor do item

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosProd    := aScan(aHeader,   {|x| AllTrim(Upper(x[2]))=="LR_PRODUTO" })
nPosVlrItem := aScan(aHeader,   {|x| AllTrim(Upper(x[2]))=="LR_VLRITEM" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida se o produto estah preenchido. Se estiver em branco, significa³
//³ que ainda nao foi enviado para o ECF. Se estiver preenchido, devido  ³
//³ a concomitancia, ele jah foi impresso e nenhuma informacao poderah   ³
//³ ser alterada.                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FTVDVassConc() .AND. !Empty( aCols[n][nPosProd] ) .AND. aCols[n][nPosVlrItem] > 0
	If Type("lAutoExec") <> "L" .OR. !lAutoExec		
	    MsgAlert( STR0048 ) //O item não pode ser alterado pois já foi registrado no Cupom Fiscal. Se necessário deve-se excluí-lo!
	Else
	    Conout( STR0048 ) //O item não pode ser alterado pois já foi registrado no Cupom Fiscal. Se necessário deve-se excluí-lo!
	EndIf    
	lRet := .F.	
EndIf	

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDChkIcmºAutor  ³ Vendas Clientes    º Data ³  08/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a aliquota esta permitida para a impressora     º±±
±±º          ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida Concomitante                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDChkIcm( nPerRet, aIcms ) 
Local lRet :=.F.						// Retorno da funcao
Local nElemFiscal						// Posicao da aliquota de ICMS
Local nI   :=1							// Variavel do FOR

DEFAULT aIcms := FTVDSetAliq()

If lFiscal 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Verifica se a aliquota esta no array aIcms previamente carregado     |
	//| com as aliquotas de Icms                                             |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to Len(aIcms)
		If nPerRet = aIcms[nI][1]
			nElemFiscal := 1
			Exit
		EndIf
	Next nI

	If nElemFiscal == 0 .AND. SF4->F4_ICM == "S"
		
		// A al¡quota de Icms utilizada neste produto n„o est 
		// cadastrada na Impressora fiscal. utilize a op‡„o adiciona Aliquota
		// no menu Miscelƒnea, M¢dulo fiscal, para cadastr -la na Impressora.
		// a al¡quota n„o cadastrada ‚ :
		// Aten‡„o		
		If Type("lAutoExec") <> "L" .OR. !lAutoExec		
			MsgStop(	STR0041	+ STR0042 +	STR0043 +	;
						STR0044 + Transform(If(SB0->B0_ALIQRED>0,SB0->B0_ALIQRED,nPerRet),"@E 99.99") + "%",;
						STR0045	)
		Else
			Conout(		STR0041	+ STR0042 +	STR0043 +	;
						STR0044 + Transform(If(SB0->B0_ALIQRED>0,SB0->B0_ALIQRED,nPerRet),"@E 99.99") + "%",;
						STR0045	)
		EndIf					
		nPerRet := 0
	Else
	    // Aliquota valida no ECF
	    lRet:=.T.
	   	
	EndIf
	
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LjRWriteLoºAutor  ³Vendas Clientes     º Data ³  27/12/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função criada para a gravação dos Logs do restaurante      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDRWriteLog( cArq, cTexto )
Local nHandle 	:= 0										// Handle do resultado da abertura do arquivo
Local cPath 	:= "\AUTOCOM\RES"+cEmpAnt+cFilAnt+"\"		// Caminho para o LOG

cArq := cPath + cArq

If !File(cArq)
	MakeDir("\AUTOCOM")
	MakeDir("\AUTOCOM\RES"+cEmpAnt+cFilAnt)
	nHandle := FCreate( cArq )
	FClose(nHandle)
EndIf
If File(cArq)
	nHandle := FOpen( cArq, 2 )
	FSeek ( nHandle, 0, 2 )											// Posiciona no final do arquivo
	FWrite( nHandle, cTexto + Chr(13) + Chr(10), Len(cTexto)+2 )
	FClose( nHandle) 
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FTVDSomaItemºAutor  ³Vendas CLientes     º Data ³  04/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Soma o valor total dos itens                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Retorna o valor total dos itens                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701D                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FTVDSomaItem()

Local nI 		:= 0												// Variavel do FOR
Local nSomaIt	:= 0												// Guarda o valor dos Itens			
Local nPos		:= Ascan(aHeader, { |X| X[2] ="LR_VLRITEM" }  )	// Posicao do valor do item

For nI := 1	To Len(aCols)
	If !aCols[nI, Len(aCols[nI])]
		nSomaIt += aCols[nI, nPos]
	EndIf
Next nI
Return(nSomaIT)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FTVDImpBrd ºAutor  ³Vendas              º Data ³  11/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alimenta aCols e aColsDet com dados dos Brindes e          º±±
±±º          ³ efetua impressao dos mesmos                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA701D                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDImpBrd()
Local nNumItem		:= 0									    //Numero do Item
Local aNImp         := {}										//Array que contem o número dos itens que serão impressos.
Local nX			:= 1										// Variavel de controle de LOOP
Local aColsBrd		:= Array(Len(aPosCpo)	+ 1)								//Array com os dados dos brindes
Local aColsBDet   	:= Array(Len(aPosCpoDet)	+ 1)								//Array com os dados Detalhes dos brindes

Local nPosItem 		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_ITEM"})][2]			// Posicao da coluna Item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_PRODUTO"})][2]		// Posicao da codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_DESCRI"})][2]		// Posicao da Descricao do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_QUANT"})][2]			// Posicao da Quantidade
Local nPosVlUnit	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_VRUNIT"})][2]		// Posicao do Valor unitario do
Local nPosVlItem	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_VLRITEM"})][2]		// Posicao do Valor do item
Local nPosUM		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_UM"})][2]			// Posicao da UM
Local nPosDesc		:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_DESC"})][2]	 		// Posicao do percentual de desconto
Local nPosValDsc	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_VALDESC"})][2]		// Posicao do valor de desconto
Local nPosEntreg	:= aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1]))	== "LR_ENTREGA"})][2]		// Posicao da Entrega

Local nPosDtItem	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_ITEM" })
Local nPosProdDt	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_PRODUTO" })
Local nPosTes		:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_TES" })
Local nPosCF		:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_CF" })
Local nPosBIcm		:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_BASEICM" })
Local nPosValIcm	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_VALICM" })
Local nPosValIpi	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_VALIPI" })			// Posisacao do campo IPI
Local nPosValIss	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_VALISS" })
Local nPosTabela	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_TABELA" })
Local nPosDescPr	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_DESCPRO" })
Local nPosPrctab	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_PRCTAB" })
Local nPosFrete		:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_VALFRE" })
Local nPosSeguro	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_SEGURO" })
Local nPosDespes	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_DESPESA" })
Local nPosReserv	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_RESERVA" })
Local nPosLojaRe	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_LOJARES" })
Local nPosOrcRes	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_ORCRES" })
Local nPosEmpres	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_EMPRES" })
Local nPosFilRes	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_FILRES" })
Local nPosLocal		:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_LOCAL" })  
Local nPosNSerie	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_NSERIE" })   
Local nPosLotCtl	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_LOTECTL" })
Local nPosNLote		:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_NLOTE" })  
Local nPosLocali	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_LOCALIZ" })  
Local nPosDtVali	:= aScan(aposCpoDet,{|x| AllTrim(Upper(x[1]))		== "LR_DTVALID" })  

DbSelectArea("SL2")
DbSetOrder(1)
DbSeek(xFilial("SL2")+SL1->L1_NUM)
While !Eof() .AND. SL2->L2_FILIAL+SL2->L2_NUM == xFilial("SL2")+SL1->L1_NUM
	nNumItem ++
	If SL2->(FieldPos("L2_PREMIO")) > 0 .AND. SL2->L2_PREMIO == "1"
		
		If nPosItem > 0
			aColsBrd[nPosItem]			:=	SL2->L2_ITEM
		EndIF
		
		If nPosProd > 0
			aColsBrd[nPosProd]			:=	SL2->L2_PRODUTO
		EndIf
		
		If nPosDescri > 0
			aColsBrd[nPosDescri]		:= 	SL2->L2_DESCRI
		EndIf
		
		If nPosQuant > 0
			aColsBrd[nPosQuant]			:= 	SL2->L2_QUANT
		EndIf
		
		If nPosVlUnit > 0
			aColsBrd[nPosVlUnit]		:= 	SL2->L2_VRUNIT
		EndIf
		
		If nPosVlItem > 0
			aColsBrd[nPosVlItem]		:= 	SL2->L2_VLRITEM
		EndIf
		
		If nPosUM > 0
			aColsBrd[nPosUM]			:= 	SL2->L2_UM
		EndIf
		
		If nPosDesc > 0
			aColsBrd[nPosDesc]			:=	SL2->L2_DESC
		EndIf
		
		If nPosValDsc > 0
			aColsBrd[nPosValDsc]		:=	SL2->L2_VALDESC
		EndIF
		
		If nPosEntreg > 0
			aColsBrd[nPosEntreg]		:= 	SL2->L2_ENTREGA
		EndIf

       	aColsBrd[Len(aColsBrd)]		:= .F.

		AADD( aCols , aColsBrd)
				
		If nPosDtItem > 0
			aColsBDet[nPosDtItem]			:=  SL2->L2_ITEM
		EndIf
		
		If nPosProdDt > 0
			aColsBDet[nPosProdDt]		:=	SL2->L2_PRODUTO
		EndIf
		
		If nPosTes > 0
			aColsBDet[nPosTes]			:=	SL2->L2_TES
		EndIf
		
		If nPosCF > 0
			aColsBDet[nPosCF]			:=	SL2->L2_CF
		EndIf
		
		If nPosBIcm > 0
			aColsBDet[nPosBIcm]			:=	SL2->L2_BASEICM
		EndIF
		
		If nPosValIcm > 0
			aColsBDet[nPosValIcm]		:=	SL2->L2_VALICM
		EndIf
		
		If nPosValIpi > 0
			aColsBDet[nPosValIpi]		:=	SL2->L2_VALIPI
		EndIf
		
		If nPosValIss > 0
			aColsBDet[nPosValIss]		:=	SL2->L2_VALISS
		EndIf
		
		If nPosTabela > 0
			aColsBDet[nPosTabela]		:=	SL2->L2_TABELA
		EndIf
		
		If nPosDescPr > 0
			aColsBDet[nPosDescPr]		:=	SL2->L2_DESCPRO
		EndIF
		
		If nPosPrctab > 0
			aColsBDet[nPosPrctab]		:=	SL2->L2_PRCTAB
		EndIF
		
		If nPosFrete > 0
			aColsBDet[nPosFrete]		:=	SL2->L2_VALFRE
		EndIF
		
		If nPosSeguro > 0
			aColsBDet[nPosSeguro]		:=	SL2->L2_SEGURO
		EndIf
		
		If nPosDespes > 0
			aColsBDet[nPosDespes]		:=	SL2->L2_DESPESA		
		EndIf
		
		If nPosReserv > 0
			aColsBDet[nPosReserv]		:=	SL2->L2_RESERVA
		EndIf
		
		If nPosLojaRe > 0
			aColsBDet[nPosLojaRe]		:=	SL2->L2_LOJARES
		EndIf
		
		If nPosOrcRes > 0
			aColsBDet[nPosOrcRes]		:=	SL2->L2_ORCRES
		EndIf
		
		If nPosEmpres > 0
			aColsBDet[nPosEmpres]		:=	SL2->L2_EMPRES
		EndIf
		
		If nPosFilRes > 0
			aColsBDet[nPosFilRes]		:=	SL2->L2_FILRES
		EndIf
		
		If nPosLocal > 0
			aColsBDet[nPosLocal] 		:=	SL2->L2_LOCAL
		EndIF
		
		If nPosNSerie > 0
			aColsBDet[nPosNSerie]		:=	SL2->L2_NSERIE
		EndIf
		
		If nPosLotCtl > 0
			aColsBDet[nPosLotCtl]		:=	SL2->L2_LOTECTL
		EndIf
		
		If nPosNLote > 0
			aColsBDet[nPosNLote] 		:=	SL2->L2_NLOTE
		EndIf
		
		If nPosLocali > 0
			aColsBDet[nPosLocali]		:=	SL2->L2_LOCALIZ
		EndIF
		
		If nPosDtVali > 0
			aColsBDet[nPosDtVali]		:=	SL2->L2_DTVALID
		EndIf
		
       	aColsBDet[Len(aColsBDet)]	:= .F.																										

		AADD( aColsDet , aColsBDet)
    	
    	AADD(aNImp , nNumItem )    
	
	EndIf
DbSkip()
End

For nX := 1 to Len( aNImp )
	FTVDImpItCC( aNImp[nX] , aCols )
Next nX

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FTVDDImpCpfºAutor ³Microsiga           º Data ³  08/20/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna se foi impresso CPF/CNPj no Cupom                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGALOJA                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTVDDImpCpf()
Local lRet	:= lImpCpfNpj

lImpCpfNpj	:= .F.

Return lRet


