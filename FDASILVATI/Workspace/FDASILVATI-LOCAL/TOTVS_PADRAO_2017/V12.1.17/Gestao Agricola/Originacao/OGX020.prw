//#INCLUDE "OGX020.CH"
#INCLUDE "protheus.CH"
#INCLUDE "fwmvcdef.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#DEFINE _CRLF CHR(13)+CHR(10)

Static __aDados := {}

/** {Protheus.doc} OGX020
  Executa simulação de um pedido para obter o valor dos impostos
@param:	cTpDoc 	-> Tipo de Movimento ('E')->Entrada / S saída
		cCliFor	-> Fornecedor
		cLoja		-> Loja do fornecedor
		cProd		-> Proudto
		cTES		-> TES
		nQtd		-> Qtidade
		nVrUni		-> Valor Unitario
        cTipoPed    -> Tipo de Documento
        cTipocli    -> Tipo de Cliente
        cNaturez    -> Natureza Financeira
        nMoedaD     -> Moeda
        cNumPed     -> Num pedido
        lExibe      -> Exibe resultado
        cItem       -> Item

@Return	nVrLiqTot	-> Valor Liquido a Receber com Impostos deduzidos;
@author: 	Emerson Coelho/Marcelo Ferrari
@since: 	21/09/2017
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGX020(cTpDoc, cCliFor, cLoja, cProd, cTES, aItens /*{{nQtd, nVrUni}}*/, cTipoPed, cTipocli, cNaturez, nMoedaD, cNumPed, lExibe, cItem )
	Local nVrLiqTot	 := 0
	Local aAreaAtu	 := getarea()
	Local nValMerc	 := 0
	Local nValAux	 := 0
	Local nSenar     := 0
	Local nValFet    := 0
	Local nValFac    := 0
	Local nFundersul := 0
	Local nI         := 0
	Local nJ         := 0
	Local lIndIt     := 7
	Local aImpostos  := {}
	Local nTaxa      := 0
	Local cMsg       := ""
	Local nB         := ""
	Local nQtdTotal  := 0
	Local nVlrTotal  := 0
	Local nValMercT  := 0
	Local nQtd       := 0
	Local nVrUni	 := 0

	Default cTpDoc 	:= "E"
	Default cCliFor	:= ""
	Default cLoja	:= ""
	Default cProd	:= ""
	Default cTES	:= ""
	Default aItens  := {{"", 1000 , 1000}}
	Default cTipoPed := ""
	Default cTipocli := 'R'
	Default cNaturez := ""
    Default nMoedaD  := 1
	Default lExibe  := .T.
	Default cItem   := ""

	If cTpDoc == "E" // Docto de Entrada

		//-- Salva situação atual --//
		MaFisSave()
		MaFisEnd()

		//-- Executa regras a respeito da inicialização das regras fiscais caso não estejam inicializadas --/
		If !MaFisFound("NF")	
			dbSelectArea("SA2")
			SA2->(dbSetOrder(1))
			SA2->(dbGoTop())
			SA2->(dbSeek(xFilial("SA2") + cCliFor + cLoja))

			//-- Efetua inicialização das regras fiscais para o calculo --//
			// Inicializa a função fiscal
			// 		Parâmetros da função MaFisIni():
			// 			1-Codigo Cliente/Fornecedor
			// 			2-Loja do Cliente/Fornecedor
			// 			3-C:Cliente , F:Fornecedor
			// 			4-Tipo da NF
			// 			5-Tipo do Cliente/Fornecedor

			MaFisIni(SA2->A2_COD,                          ;
			         SA2->A2_LOJA,                         ;
			         "F",                                  ;
			         "N",                                  ;
			         Nil,                                  ;
			         MaFisRelImp("MT100",{"SF1","SD1"}),   ;
			         ,                                     ;
			         .F.,                                  ;
			         NIL,                                  ;
			         NIL,                                  ;
			         NIL)

			MaFisAlt("NF_UFORIGEM"	, SA2->A2_EST)
			MaFisAlt("NF_ESPECIE"	, "SPED")

            If !Empty(cNaturez)
		    	MaFisAlt("NF_NATUREZA"	, cNaturez) // colocar a natureza correta?????;;;
		    EndIf
		    
		    If !Empty(nMoedaD) .AND. (nMoedaD != 1)
		    	// Para contratos em outra moeda tenho q ajustar a modea ??? --
		    	MaFisAlt("NF_MOEDA"	, nMoedaD) // colocar a natureza correta?????;;;  //
		    EndIf
		    
		    If !Empty(nTaxa)
		    	MaFisAlt("NF_TXMOEDA"	, nTaxa) // 
		    EndIf

			//-- Posiciona no Codigo do item --//
			dbSelectArea("SB1")
			SB1->(dbSetOrder(1))
			SB1->(dbGoTop())
			SB1->(dbSeek(xFilial("SB1") + cProd ))
			//--Buscando a TES --//
			dbSelectArea("SF4")
			SF4->(dbSetOrder(1))
			SF4->(dbSeek(xFilial("SF4") + cTES ))
			//-- Adiionando os dados do Item ao processamento Fiscal --

			// Agrega os itens para a função fiscal

			// 		Parâmetros da função MaFisAdd():
			// 			1-Codigo do Produto ( Obrigatorio )
			// 			2-Codigo do TES ( Opcional )
			// 			3-Quantidade ( Obrigatorio )
			// 			4-Preco Unitario ( Obrigatorio )
			// 			5-Valor do Desconto ( Opcional )
			// 			6-Numero da NF Original ( Devolucao/Benef )
			// 			7-Serie da NF Original ( Devolucao/Benef )
			// 			8-RecNo da NF Original no arq SD1/SD2
			// 			9-Valor do Frete do Item ( Opcional )
			// 			10-Valor da Despesa do item ( Opcional )
			// 			11-Valor do Seguro do item ( Opcional )
			// 			12-Valor do Frete Autonomo ( Opcional )
			// 			13-Valor da Mercadoria ( Obrigatorio )
			// 			14-Valor da Embalagem ( Opiconal )

			//MaFisAdd(SB1->B1_COD, SF4->F4_CODIGO, nQtd, nVrUni, 0, "", "", , 0, 0, 0, 0, nValMerc, 0, SB1->(RecNo()))
			MaFisAdd(SB1->B1_COD, SF4->F4_CODIGO, nQtd, nVrUni, 0, "", "", , 0, 0, 0, 0, nValMerc, 0, SB1->(RecNo()))

			aImpostos := MaFisRet(,"NF_IMPOSTOS")  // -- Armazena os Impostos aqui terá todos os impostos -- //

			/*/
			!---------------------------------------------------------------------------------------------	!
			!	Atençaõ: 	Não levamos em consideração que na natureza financeira tbem tem varios impostos	! 
			!				a serem deduzidos ou não. Alinhado c. vitor q decidiu nesse momento não tratar 	!
			!				esta questão. ( Para nos basearmos em como fazer isso verificar a rotina 		!
			!				A103ATUSE2 do MATA103)															!	
			!---------------------------------------------------------------------------------------------	!
			/*/

			MaFisEnd() //-- Finaliza as Funções fiscais --//
		EndIf
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Executa regras em torno da simulação de impostos através do documento fiscal de saída³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄADÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Executa regras a respeito da inicialização das regras fiscais caso não estejam inicializadas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

		//-- Salva situação atual --//
		MaFisSave()
		MaFisEnd()

		If !MaFisFound("NF")
			dbSelectArea("SA1")
			SA1->(dbSetOrder(1))
			SA1->(dbGoTop())
			SA1->(dbSeek(xFilial("SA1") + cCliFor + cLoja))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³Efetua inicialização das regras fiscais para o calculo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			                                                 //Ordem Parâmetro Tipo Descrição
			MaFisIni(SA1->A1_COD,                         ;   //01 cCodCliFor      Caracter Código Cliente/Fornecedor
			         SA1->A1_LOJA,                        ;   //02 cLoja           Caracter Loja do Cliente/Fornecedor
			         IIf(cTpDoc $ 'DB',"F","C"),          ;   //03 cCliFor         Caracter C:Cliente , F:Fornecedor
			         "N",                                 ;   //04 cTipoNF         Caracter Tipo da NF( "N","D","B","C","P","I" )
			         IIf(cTpDoc $ 'DB', Nil ,cTipoCli ) , ;   //05 cTpCliFor       Caracter Tipo do Cliente/Fornecedor
			         MaFisRelImp("MT100",{"SF2","SD2"}),  ;   //06 aRelImp         Array Relação de Impostos que suportados no arquivo
			         ,                                    ;   //07 cTpComp         Caracter Tipo de complemento
			         .F.,                                ;   //08 lInsere         Lógico Permite Incluir Impostos no Rodapé .T./.F.
			         NIL,                                 ;   //09 cAliasP         Caracter Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
			         NIL,                                 ;   //10 cRotina         Caracter Nome da rotina que esta utilizando a função
			         NIL)                                    //11 cTipoDoc         Caracter Tipo de documento
                                                             //12 cEspecie         Caracter Espécie do documento
                                                             //13 cCodProsp        Caracter Código e Loja do Prospect
                                                             //14 cGrpCliFor       Caracter Grupo Cliente
                                                             //15 cRecolheISS      Caracter Recolhe ISS
                                                             //16 cCliEnt          Caracter Código do cliente de entrega na nota fiscal de saída
                                                             //17 cLojEnt          Caracter Loja do cliente de entrega na nota fiscal de saída
                                                             //18 aTransp          Array Informações do transportador [01]-UF,[02]-TPTRANS
                                                             //19 lEmiteNF         Lógico Se esta emitindo nota fiscal ou cupom fiscal (Sigaloja)
                                                             //20 lCalcIPI         Lógico Define se calcula IPI (SIGALOJA)
                                                             //21 cPedido          Caracter Pedido de Venda
                                                             //22 cCliFat          Caracter Cliente do Faturamento
                                                             //23 cLojcFat         Caracter Loja do Cliente do Faturamento

		
            If !Empty(cNaturez)
		    	MaFisAlt("NF_NATUREZA"	, cNaturez) // colocar a natureza correta?????;;;
		    EndIf
		    
		    If !Empty(nMoedaD) .AND. (nMoedaD != 1)
		    	// Para contratos em outra moeda tenho q ajustar a modea ??? --
		    	MaFisAlt("NF_MOEDA"	, nMoedaD) // colocar a natureza correta?????;;;  //
		    EndIf
		    
		    If !Empty(nTaxa)
		    	MaFisAlt("NF_TXMOEDA"	, nTaxa) // 
		    EndIf
	
			//-- Posiciona no Codigo do item --//
			dbSelectArea("SB1")
			SB1->(dbSetOrder(1))
			SB1->(dbGoTop())
			SB1->(dbSeek(xFilial("SB1") + cProd ))
			//--Buscando a TES --//
			dbSelectArea("SF4")
			SF4->(dbSetOrder(1))
			SF4->(dbSeek(xFilial("SF4") + cTES ))
			//-- Adiionando os dados do Item ao processamento Fiscal --
			// Agrega os itens para a função fiscal
			//       Ordem Parâmetro Tipo Descrição
			//       01 cProduto Caracter Código do Produto ( Obrigatório )
			//       02 cTes Caracter Código do TES ( Opcional )
			//       03 nQtd Numérico Quantidade ( Obrigatório )
			//       04 nPrcUnit Numérico Preço Unitário ( Obrigatório )
			//       05 nDesconto Numérico Valor do Desconto ( Opcional )
			//       06 cNFOri Caracter Numero da NF Original ( Devolução/Benef )
			//       07 cSEROri Caracter Serie da NF Original ( Devolução/Benef )
			//       08 nRecOri Numérico RecNo da NF Original no arq SD1/SD2
			//       09 nFrete Numérico Valor do Frete do Item ( Opcional )
			//       10 nDespesa Numérico Valor da Despesa do item ( Opcional )
			//       11 nSeguro Numérico Valor do Seguro do item ( Opcional )
			//       12 nFretAut Numérico Valor do Frete Autônomo ( Opcional )
			//       13 nValMerc Numérico Valor da Mercadoria ( Obrigatório )
			//       14 nValEmb Numérico Valor da Embalagem ( Opcional )
			//       15 nRecSB1 Numérico RecNo do SB1
			//       16 nRecSF4 Numérico RecNo do SF4
			//       17 cNItem Caracter Numero do item – Exemplo “01”
			//       18 nDesNTrb Numérico Despesas não tributadas (Portugal)
			//       19 nTara Numérico Tara (Portugal)
			
			For nI := 1 to len(aItens)
			   nQtd     := aItens[nI][2]
			   nVrUni   := aItens[nI][3]

			   If !Empty(nMoedaD) .AND. (nMoedaD != 1 ) 
			      nVrUni   :=  xMoeda(nVrUni, 1, nMoedaD, Date())
			   EndIf

	           nValmerc := (nVrUni * nQtd)
	           nValmerc :=	A410ARRED(nQtd * nVrUni, 'D1_TOTAL')
	           aAdd(aItens[nI], nValmerc )
			   
			   nQtdTotal := nQtdTotal + nQtd
			   nVlrTotal := nVlrTotal + nVrUni
			   nValMercT := nValMercT + nValMerc 

			   MaFisAdd(SB1->B1_COD, SF4->F4_CODIGO, nQtd, nVrUni, 0, "", "", , 0, 0, 0, 0, nValMerc, 0, SB1->(RecNo()))
			Next nI			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³Compõe array de retorno com as informações³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			aImpostos := MaFisRet(,"NF_IMPOSTOS")

			MaFisEnd()		// Finaliza as Funcoes Fiscais de Calculo
		EndIf
	EndIF

    OGX020SIM(aImpostos, cTpDoc, cCliFor, cLoja, cProd, cTES, cTipoPed, cTipocli, cNaturez, nMoedaD, nQtdTotal, nVlrTotal, lExibe  )
 
    RestArea( aAreaAtu )

Return aImpostos

Function OGX020SIM(aImpostos, cTpDoc, cCliFor, cLoja, cProd, cTES, cTipoPed, cTipocli, cNaturez, nMoedaD, nQtdTotal, nVlrTotal, lExibe )
   Local cMsg := ""
   Local nJ   := 0
   
   Default lExibe  := .F.	

	cMsg := "RESUMO DO PROCESSAMENTO" + CRLF
	cMsg += "Cliente/Fornecedor: " + cCliFor + CRLF
	cMsg += "Loja: "               + cLoja + CRLF
	cMsg += "Entrada/Saída:      " + cTpDoc + CRLF
	cMsg += "Tipo Pedido: "        + cTipoPed + CRLF
	cMsg += "Tipo Cliente: "       + cTipocli + CRLF
	cMsg += "Natureza: "           + cNaturez + CRLF
	cMsg += "Moeda: "               + ALLTRIM(STR(nMoedaD)) + CRLF
	
	//If !Empty(cNumPed)
	//   cMsg += "Pedido: "          + cNumPed + CRLF
	//EndIf

    //If !Empty(cItem)
    //  cMsg += "Item      : " + cItem + CRLF
    //EndIf	   
    
    cMsg += "Produto   : " + cProd + CRLF
    cMsg += "TES       : " + cTES + CRLF
    cMsg += "Qtde      : " + ALLTRIM(STR(nQtdTotal)) + CRLF
    cMsg += "Vlr. Unit : " + ALLTRIM(STR(nVlrTotal)) + CRLF
    cMsg += "Total     : " + STR(A410ARRED((nQtdTotal * nVlrTotal), 'D1_TOTAL') ) + CRLF
    cMsg += "COD.......IMPOSTO...BASE...........ALIQUOTA.......VALOR.........." + CRLF
    cMsg += "-----------------------------------------------------------------" + CRLF
    For nJ := 1 to len(aImpostos)
       cMsg += aImpostos[nJ][1] + Replicate(' ', 10 - Len(aImpostos[nJ][1]) ) + ;
               aImpostos[nJ][2] + Replicate(' ', 10 - Len(aImpostos[nJ][2]) ) + ;
               Replicate(' ', 15 - Len(ALLTRIM(STR(aImpostos[nJ][3]) ) )) + ALLTRIM(STR(aImpostos[nJ][3])) + ;
               Replicate(' ', 15 - Len(ALLTRIM(STR(aImpostos[nJ][4]) ) )) + ALLTRIM(STR(aImpostos[nJ][4])) + ;
               Replicate(' ', 15 - Len(ALLTRIM(STR(aImpostos[nJ][5]) ) )) + ALLTRIM(STR(aImpostos[nJ][5])) + CRLF
    Next nJ  

	If lExibe
	   AutoGrLog(cMsg)
	   MostraErro()
	Else
	   Return cMsg
	EndIf

Return ( .t. )


/** {Protheus.doc} OGX020TST
  Funcao para teste a partir da tela do pedido. pode ser chamada a partir de um acao relacionada ou valid de um campo
@param:	cTpDoc 	-> Tipo de Movimento ('E')->Entrada / S saída
@Return	Boolean	-> Retorna T para o valid
@author: 	Marcelo Ferrari
@since: 	21/09/2017
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGX020TST(cTpDoc)
	Local nI      := 0
	Local cNumPed := ""
	Local cCliFor  := ""
	Local cLoja    := ""
	Local cTipoPed := ""
	Local cTipocli := ""
	Local cNaturez := ""
	Local nMoedaD  := 1
	Local cProd    := ""
	Local cTES     := ""
	Local nQtd     := 0
	Local nVrUni   := 0
	Local nVrOrig  := 0
	Local cItem    := "" 

    __aDados := {}
	If cTpDoc == "S"
		//Pega o numero do pedido que está na memória
		cNumPed := M->C5_NUM
		If Empty(cNumPed)
			cNumPed := SC5->C5_NUM
		EndIf
	
		If Empty(cNumPed)
			cNumPed := INPUTVAL("Número do Pedido", "N. Pedido")
		EndIf
	
		If Select("SC5") = 0
			DbSelectArea("SC5")
		EndIf
	
		If Select("SC6") = 0
			DbSelectArea("SC6")
		EndIf
	  
		SC5->(DbGoTop())
		SC6->(DbGoTop())
	
		IF SC5->(DbSeek(fwxFilial("SC5")+cNumPed))
			// Para novos atributos, adicionar antes do ultimo item do array
			aAdd(__aDados, {SC5->C5_CLIENTE, SC5->C5_LOJACLI, SC5->C5_TIPO, SC5->C5_TIPOCLI, SC5->C5_NATUREZ, SC5->C5_MOEDA, /* novos parametro aqui, */ {}} ) 
			lIndIt := Len(__aDados[1])  //Guarda a posição do array que serão gravados os parametros por item
			IF SC6->(DbSeek(fwxFilial("SC6")+cNumPed))
				While !SC6->(Eof()) .AND. (SC6->C6_FILIAL+SC6->C6_NUM == fwxFilial("SC6")+cNumPed )
					aAdd(__aDados[1][lIndIt], { SC6->C6_ITEM, SC6->C6_PRODUTO, SC6->C6_TES, SC6->C6_QTDVEN, SC6->C6_PRCVEN } )
					SC6->(DbSkip())
				EndDo
			EndIf
		Else
			Alert("Pedido não localizado: " + fwxFilial("SC5")+SC5->C5_NUM)
		EndIf
		
		cMsg := ""
		For nI := 1 to len(__aDados[1][lIndIt])
			cCliFor  := __aDados[1][1]
			cLoja    := __aDados[1][2]
			cTipoPed := __aDados[1][3]
		    cTipocli := __aDados[1][4]
		    cNaturez := __aDados[1][5]
	        nMoedaD  := __aDados[1][6]
			cProd    := __aDados[1][lIndIt][nI][2]
			cTES     := __aDados[1][lIndIt][nI][3]
			nQtd     := __aDados[1][lIndIt][nI][4]
			nVrUni   := __aDados[1][lIndIt][nI][5]
			nVrOrig  := nVrUni
			cItem    := __aDados[1][lIndIt][nI][1]
	        
	        cMsg += OGX020(cTpDoc, cCliFor, cLoja, cProd, cTES, nQtd, nVrUni, cTipoPed, cTipocli, cNaturez, nMoedaD, cNumPed, .F., cItem )
	        cMsg += CRLF
	   Next nI
   Else
   
   EndIf

   AutoGrLog(cMsg)
   MostraErro()
    
Return .T.

/** {Protheus.doc} INPUTVAL
  Funcao para teste a partir da tela do pedido. pode ser chamada a partir de um acao relacionada ou valid de um campo
@param:	cTpDoc 	-> Tipo de Movimento ('E')->Entrada / S saída
@Return	Boolean	-> Retorna T para o valid
@author: 	Marcelo Ferrari
@since: 	21/09/2017
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function INPUTVAL(cTitulo, cCampo)
    Default cTitulo := "INPUTBOX"
    Default cCampo  := "VALOR"


	cValor := SPACE(100)
	cPARAME := SPACE(200)
	nOpca   := 1
	
	DEFINE MSDIALOG oDlg4 TITLE OemToAnsi( cTitulo ) From 15,15 To 45,90 OF oMainWnd //"Chamada Funcao Generica"
	@ 5,2 say OemtoAnsi( cCampo ) //"Nome Funcao"
	@ 6,2 MSget cValor Picture "@!" SIZE 150,12 VALID NAOVAZIO()
	
	ACTIVATE MSDIALOG oDlg4 ON INIT EnchoiceBar(oDlg4,{||nOpca:=2,oDlg4:End()},{||nOpca:=1,oDlg4:End()})
	
	If nOpca == 2
	   vvVALOR := ALLTRIM(cValor)
	Else
	   vvVALOR := ""
	Endif

Return vvVALOR

/*{Protheus.doc} OGX020FAT
//Função responsável para o cálculo de impostos sobre commodities, afim de
obter o preço faturado dos itens a calcular.
@author roney.maia
@since 27/11/2017
@version 1.0

@param aItensFat, array, Array de Itens a serem calculados que devem compor a estrutura

   aItensFat := { 	{  cFilialItem, nQuantidadeItem, nValor Fixado + ÁgioDeságio },
					{  cFilialItem, nQuantidadeItem, nValor Fixado + ÁgioDeságio },
					{  cFilialItem, nQuantidadeItem, nValor Fixado + ÁgioDeságio }		}

@param cCodCtr, characters, Código do Contrato (OBRIGATÓRIO)
@param cCodNgc, characters, Código do Negócio (OBRIGATÓRIO)
@param cVersao, characters, Versão do Negócio (OBRIGATÓRIO)
@param cCodCad, characters, Código da Cadência (OBRIGATÓRIO)
@param cCliFor, characters, Código do Cliente 
@param cLoja, characters, Loja do Cliente		
@param cTES, characters, TES

@return ${return}, ${Retorna o Array com o preço faturado dos itens e composição de impostos por item}

	aItensFat := { {cFilialItem,							[1] Filial do Item 
					nQuantidadeItem, 						[2] Quantidade do Item 
					nValor Fixado + ÁgioDeságio,			[3] Valor Fixado + ÁgioDeságio
					nValorCovertidoContrato					[4] Valor Fixado + ÁgioDeságio convertido para Um preço e moeda do contrato
					nValorSemImposto						[5] Valor Total Sem Impostos
					aImpostosBase							[6] Array de impostos usados para o calculo
					cComponenteResultado					[7] Código do componente de resultado
					nValorFaturado							[8] Valor unitario do item faturado, ou seja, acrescido os impostos
					aItemImpostos	}						[9] Array de impostos calculados com os devidos valores 
					
												}
@type function
*/
Function OGX020FAT(aItensFat, cCodCtr, cCodNgc, cVersao, cCodCad, cCliFor, cLoja, cTES)
	
	Local cArea := GetArea()

	Local nB        	:= 0
	Local nI        	:= 0
	Local nIB       	:= 0
    Local cProd     	:= ""
    Local cTipoPed  	:= ""
    Local cTipocli  	:= "C"
    Local cNaturez  	:= ""
    Local nMoedaD   	:= ""
	Local aItens    	:= Nil
	Local aImpostos 	:= Array(2)
	Local cAliasTmp 	:= ""
	Local cAliasCF  	:= ""
	Local nPctBase  	:= 0
	Local nVrUni    	:= 0
    Local nVlrMerc  	:= 0
    Local nValorBase  	:= 0 
    Local nVlrImposto 	:= 0
    Local cCodComp    	:= ""
    Local aImpItens 	:= {}
    Local cQuery    	:= ""
	Local nVlrTot_Imp 	:= 0
	Local nVlrUnit_Imp 	:= 0
	Local nSomaImp  	:= 0
	Local nItensFat		:= Len(aItensFat)
	Local nItem			:= 0
	Local aFiliais		:= {}
	Local nFilial		:= 0
	Local cFilAtu		:= cFilAnt // Filial corrente
										
    // Monta o Array de Filiais por Item para o calculo de Impostos
	For nItem := 1 To Len(aItensFat)
		If Len(aFiliais) == 0
			aAdd(aFiliais, aItensFat[nItem][1]) // Adiciona a filial do primeiro item ao array de filiais
		ElseIf aScan(aFiliais, {|x| x == aItensFat[nItem][1] } ) == 0
			aAdd(aFiliais, aItensFat[nItem][1]) // Adiciona a filial ainda não presente no array de filiais
		EndIf
	Next nItem
						
	cAliasTmp := GetSqlAll("SELECT NNY_ENTDES, NNY_LOJDES, NJR.NJR_TESEST, NJR_CODPRO, NJR_OPEFIS, NJR_MOEDA, NJR_UM1PRO, NJR_UMPRC " + ;
                           " FROM " + RetSqlName("NJR")+" NJR " + ;
                           " INNER JOIN " + RetSqlName("NNY") + " NNY ON NNY.NNY_FILIAL = '" + FwXFilial("NNY") + "' " + ;
                                                                " AND NNY_CODCTR = NJR_CODCTR " + ; 
                                                                " AND NNY.D_E_L_E_T_ <> '*' " + ;    
                           "WHERE NJR_FILIAL = '" + FwXFilial("NJR") + "' " + ;
                           " AND NJR.NJR_CODCTR = '" + cCodCtr + "' " + ;
                           " AND NJR.D_E_L_E_T_ <> '*'" )

    cAliasCF := GetSqlAll("SELECT NJ0_CODCLI, NJ0_LOJCLI FROM " + RetSqlName("NJ0")+ " NJ0 " + ;
                           "WHERE NJ0_FILIAL = '" + FwXFilial("NJ0")+ "' " + ;  
                           "AND NJ0_CODENT = '" + (cAliasTmp)->NNY_ENTDES + "' " + ;
                           "AND NJ0_LOJENT = '" + (cAliasTmp)->NNY_LOJDES + "'" )
    
	Default cCliFor	:= (cAliasCF)->NJ0_CODCLI
    Default cLoja	:= (cAliasCF)->NJ0_LOJCLI
    Default cTES	:= (cAliasTmp)->NJR_TESEST 
    
    cTipoPed  	:= ""
    cTipocli  	:= "C"
    cProd     	:= (cAliasTmp)->NJR_CODPRO  
    nMoedaD   	:= (cAliasTmp)->NJR_MOEDA
    unMedida 	:= (cAliasTmp)->NJR_UM1PRO
    unPreco  	:= (cAliasTmp)->NJR_UMPRC
    aItens  	:= {{"", 1000, 1000}}
    cNaturez  	:= GetDataSql("SELECT NN7_NATURE FROM " + RetSqlName("NN7") + " NN7 WHERE NN7_FILIAL = '"+ FwXFilial("NN7") + "' AND NN7_CODCTR = '" + cCodCtr + "' AND D_E_L_E_T_ <> '*'" )
      	
	DbCloseArea( (cAliasTmp) )
	DbCloseArea((cAliasCF))
	
	//***** Buscar os impostos que estão relacionados ao componente da fixação ******
    //Encontrar qual o componente de Resultado está sendo utilizado na FIXAÇÃO selecionada
    cCodComp := GetDataSql("SELECT N7C_CODCOM " + ; 
                           " FROM " + RetSqlName("N7C") + " N7C " + ;
                           " WHERE N7C_FILIAL = '" + FwXFilial("N7C") + "' " + ; 
                           " AND N7C_CODNGC = '" + cCodNgc + "' " + ;
                           " AND N7C_VERSAO = " + cVersao + " " + ;
                           " AND N7C_CODCAD = '" + cCodCad + "' " + ;
                           " AND N7C_TPCALC = 'R'" )
            
    //Busca os dados dos componentes de tributos relacionados ao componente de resultado da FIXAÇÃO
    cQuery := "SELECT NK7_DESCRI, NK7_TRIBUT, N88_IMPREL, N7C_APLICA " + ;
                     ",N7C_CODNGC,N7C_VERSAO,N7C_CODCAD " + ;
                     ",N7C_TPCALC ,N7C_CODCOM,N7C_MOEDA,N7C_MOEDCO,N7C_UMCOM,N7C_PAUTA " + ;
                     ",N7C_UMPRC,N7C_VLRUN1,N7C_UMPROD,N7C_VLRUN2,N7C_ORDEM,N7C_REGRA " + ;
                     ",N7C_ITEMCO,N7C_APLICA " + ;
              "FROM " + RetSqlName("N7C") + " N7C " + ; 
              " LEFT JOIN " + RetSqlName("NK7") + " NK7 ON NK7_FILIAL = '" + FwXFilial("NK7") + "' " + ;
                                                   "AND NK7_CODCOM = N7C_CODCOM " + ;
              							           "AND NK7.D_E_L_E_T_ <> '*' " + ;
                              "LEFT JOIN " + RetSqlName("N88") + " N88 ON N88_FILIAL = '" + FwXFilial("N88") + "' " + ;
              				                       "AND N88_CODIGO = NK7_TRIBUT " + ;
              									   "AND NK7.D_E_L_E_T_ <> '*' " + ;
              "WHERE N7C_FILIAL = '" + FwXFilial("N7C") + "' " + ;
              " AND N7C_CODNGC = '" + cCodNgc + "' " + ;
              " AND N7C_VERSAO = " + cVersao + " " + ;
              " AND N7C_CODCAD = '" + cCodCad + "' " + ;
              " AND N7C_TPCALC = 'T' " + ; //componente de tributo
              " AND N7C_APLICA = 0 " + ;
              " AND N7C.D_E_L_E_T_ <> '*' " + ;
              " ORDER BY N7C_ORDEM "
              
    If Select((cAliasTmp)) > 0
       DbCloseArea((cAliasTmp))
    EndIf
    
    cAliasTmp := GetSqlAll(cQuery)
	
    // ##################### CALCULA OS IMPOSTOS COM BASE NAS FILIAIS OBTIDAS ATRAVÉS DOS ITENS ##################################
  	For nFilial := 1 To Len(aFiliais)
  	
       aImpostos := { {}, 0 }
       cFilAnt := aFiliais[nFilial]
       aImpostos[1] := OGX020( "S", cCliFor, cLoja, cProd, cTES, @aItens /*{{"",nQtd, nVrUni}}*/, cTipoPed, cTipocli, cNaturez, nMoedaD, "", .F., "" )
       cFilAnt := cFilAtu
       
       //Calcula o percentual base/redução para os impostos
       nSomaImp  := 0
       
       For nB := 1 to len(aImpostos[1])
          nPctBase := aImpostos[1][nB][3] * 100 / aItens[1][4]
          aAdd(aImpostos[1][nB], aItens[1][4])   //[7] Valor da Mercadoria em moeda corrente - Adicionado em OGX020
          aAdd(aImpostos[1][nB], nPctBase )      //[8] Percentual da base - Redução
          nSomaImp := nSomaImp + ( (aImpostos[1][nB][8]/100)*(aImpostos[1][nB][4]/100) )
       Next nB
       
       aImpostos[2] := nSomaImp
       
       (cAliasTmp)->(dbGoTop()) // Posiciona no primeiro tributo a cada loop
          
  	    // ############################# ATRIBUIÇÃO DE IMPOSTOS POR ITENS ####################################################
  	    For nItem := 1 To nItensFat
  	    	
  	    	// Se o Item possue a mesma filial do calculo de imposto e ainda não foram adicionado os impostos então
  	    	If aItensFat[nItem][1] ==  aFiliais[nFilial] .AND. Len(aItensFat[nItem]) < 4
	  	    	aImpItens 		:= {{},0}  //Array que vai guardar dados do item calculado
		        nIB          	:= 0
		        nVlrUnit_Imp 	:= 0
		        nVlrTot_Imp 	:= 0
		  
		        //Coloca o valor unitário na moeda corrente
		        nVrUni :=  aItensFat[nItem][3] // Valor Fix + AD
		        If !Empty(nMoedaD) .AND. (nMoedaD != 1 ) 
				   nVrUni :=  xMoeda(nVrUni, 1, nMoedaD, Date())
				EndIf
		        
		        //trazer para unidade de medida de preço
		        If unMedida <> unPreco
			       nVrUni := A410Arred(nVrUni * AGRX001(unMedida, unPreco,1), 'C6_PRUNIT')
			    Else
			       nVrUni := A410Arred(nVrUni, 'C6_PRUNIT')
		        EndIf
		
		        //Calcula o valor da Mercadoria (Dados do Item)
		        nVlrMerc := nVrUni * aItensFat[nItem][2] 
		        aADD(aItensFat[nItem], nVrUni)    //[4] Valor unitário na moeda corrente 
		        aADD(aItensFat[nItem], nVlrMerc)  //[5] Valor total da mercadoria (Item)
		        aADD(aItensFat[nItem], aImpostos) //[6] Array Impostos do cálculo pelo qtde 1000 e valor 1000
		        aADD(aItensFat[nItem], cCodComp)  //[7] Componente
		        
		        While !(cAliasTmp)->(Eof())
		           For nI := 1 to Len(aImpostos[1])
		              If aImpostos[1][nI][1] $ (cAliasTmp)->N88_IMPREL  //Se o Imposto retornado estiver contido na lista de impostos                   
		                 aAdd(aImpItens[1],  aClone(aImpostos[1][nI]))
		                 nIB := Len(aImpItens[1])
		                 //Percentual de redução da base
		                 //                               
		                 nValorTotal := aItensFat[nItem][5] / (1 - aImpostos[2] )
		                 nValorBase  := nValorTotal * aImpostos[1][nI][8] / 100 
		                 aImpItens[1][nIB][3] := nValorBase
		                 
		                 nVlrImposto := nValorBase * aImpostos[1][nI][4] / 100 // Valor do imposto
		                 aImpItens[1][nIB][5] := nVlrImposto
		
		                 aImpItens[1][nIB][7] := aItensFat[nItem][5]         //Valor da Mercadoria sem redução
		                 
		                 //Valor Unitário do imposto. Ex: Vlr do ICMS / Quantidade
		                 nVlrUnit_Imp := nVlrImposto / aItensFat[nItem][2]
		                 aAdd(aImpItens[1][nIB], nVlrUnit_Imp)
		                 nVlrTot_Imp  := nVlrTot_Imp + nVlrUnit_Imp 
		              EndIf  
		           Next nI
		           (cAliasTmp)->( dbSkip() )
		        EndDo
		        aImpItens[2] := aImpostos[2]
		        
		        // [8]Valor unitário da Fixação + A/D na moeda corrente acrescido dos impostos conforme o componente de resultado
		        aAdd(aItensFat[nItem], A410Arred(aItensFat[nItem][4] + nVlrTot_Imp ), "C6_PRUNIT") 
		        // [9]Guarda o array aImpItens com os cálculos específicos do Item
		        aAdd(aItensFat[nItem], aImpItens )
		              
		    EndIf 
		           
  	    Next nItem
  	       
     Next nFilial
     
     RestArea(cArea)

return aItensFat