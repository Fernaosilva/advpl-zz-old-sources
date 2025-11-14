#include "BIXDefs.ch"  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompras
Extrator para a Fato Compras do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------             
function BIXCompras(aParam)
	
	// processa a tabela de Compras
	BIXCompras():BIXCompras(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Classe do extrator para a fato Compras do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCompras from BIXProcess
	
	method BIXCompras() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompras
Construtor do extrator para a fato Compras do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   31/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCompras(aParam) class BIXCompras
	Local aFKs := {}
	
	aAdd( aFKs, {"HKO_FORNEC"	, "SA2"})
	aAdd( aFKs, {"HKO_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HKO_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HKO_ITEM"		, "SB1"})
	aAdd( aFKs, {"HKO_CONDPG"	, "SE4"})
	aAdd( aFKs, {"HKO_CCUSTO"	, "CTT"}) 
	aAdd( aFKs, {"HKO_CMPRDR"	, "SY1"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKO_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HKO_PLCCST"	, LK_EMPTY})
	aAdd( aFKs, {"HKO_NATCMP"	, LK_EMPTY})
	aAdd( aFKs, {"HKO_REFER"	, LK_EMPTY})
	aAdd( aFKs, {"HKO_TRANSP"	, LK_EMPTY})
	
	::BIXProcess(aParam, aFKs, "HKO")

return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   22/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCompras
	Local aVldSA2 := {}
	Local aVldACV := {}
	Local aVldSB1 := {}
	Local aVldHKO := {}
	Local aVldReg	 := {}
	Local aMoedas := BIXGetMoeFato(::cTabStage)
	Local cFilter := ""
	Local cMoeda  := ""   
	Local cMsg    := ""            
	Local nInd    := 1
	Local lBra		 := cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	Local aImpInf 	 := {}					// Vetor com as informações dos impostos
	Local nI		 := 0
	Local nTotVIPINC := 0					// Valor Total dos Impostos Incidentes
	Local nTotVIPNIN := 0					// Valor Total dos Impostos Não Incidentes
	Local cCampo	 := ""
	Local lImpInc    := BIXFindSX3("HKO_VIPINC")
	Local nTxMoeda	 := 0
	Local lTxMoeda 	:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.

	Private cRetAlias := getNextAlias() 
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"(cRetAlias)->C7_FORNECE", "(cRetAlias)->C7_LOJA"} , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"}, ID_MSGGRUFR , {"HKO_GRPFOR"}, .T. } ) // Dimensão Grupo Fornecedor
	
	// Array contendo as informações de validação dos LooSkups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, ID_MSGFAMCO , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C7_PRODUTO"}	, ID_MSGITEM  , {"B1_COD"}		, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}		, ID_MSGFAMMA , {"HKO_FAMMAT"}  , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}			, ID_MSGGRUES , {"BM_GRUPO"}    , .T. } ) // Dimensão Grupo de Estoque
	
	aAdd(aVldHKO, { "SE4" , 1 , {"(cRetAlias)->C7_COND"}    , ID_MSGCONPG , {"E4_CODIGO"}   , .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHKO, { "CTT" , 1 , {"(cRetAlias)->C7_CC"}      , ID_MSGCEDCU , {"CTT_CUSTO"}   , .T. } ) // Dimensao Centro de Custo
	aAdd(aVldHKO, { "SY1" , 1 , {"(cRetAlias)->C7_COMPRA"}  , ID_MSGCMPRD , {"Y1_COD"}      , .T. } ) // Dimensao Comprador

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, ID_MSGREGEO, {"HKO_REGIAO"}, .T. } ) // Dimensão Regiao
		
	ChkFile("SA2")         // Fornecedor	
	SA2->( dbSetOrder(1) )

	ChkFile("ACV") 
	ACV->( dbSetOrder(5) )
		
	ChkFile("SB1")         // Produto (Item)
	SB1->( dbSetOrder(1) )

	ChkFile("SC1") 
	SC1->( dbSetOrder(6) )
	
	BIXLogMsgRej("BIXCompras",GetMsg(ID_MSGINIEXTR) + " SC7." + CRLF)
	
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
   	While (cRetAlias)->(! EoF() )
		cMsg := GetMsg(ID_MSGANAPC) + (cRetAlias)->C7_NUM + " Recno: " + AllTrim(Str((cRetAlias)->ID)) // Mensagem para LOG inicial de registro
		
		aVldReg[1][6] := .T.
		nTxMoeda := 0

		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------				
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := (cRetAlias)->C7_TXMOEDA				
		EndIf
	       
	 	//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------
		If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + (cRetAlias)->C7_FORNECE + (cRetAlias)->C7_LOJA )
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA2', 'HKO', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
		Else
			aVldReg[1][6] := .F.
		EndIf
		
   		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C7_PRODUTO )
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cRetAlias)->C7_PRODUTO )
		BIXVldIntegridade( cAlias, @aVldHKO) 
		 
		BIXCriaLog({aVldHKO, aVldSB1, aVldACV, aVldSA2, aVldReg} , cMsg)

		// Calcula o Valor Total dos Impostos
		nTotVIPINC := 0
		nTotVIPNIN := 0
		If !lBra
			aImpInf := TesImpInf((cRetAlias)->C7_TES)

			For nI := 1 to Len (aImpInf)
				cCampo := aImpInf[nI][02]
				
				//Renomeia os campos, para pegar a referência da tabela SC7
				cCampo := StrTran(cCampo, 'D1_', 'C7_')
				cCampo := StrTran(cCampo, 'D2_', 'C7_')
				
				If aImpInf[nI][3] == "1" //Incidentes
					nTotVIPINC += (cRetAlias)->(FieldGet(FieldPos(cCampo)))
				Else // Nao Incidentes
					nTotVIPNIN += (cRetAlias)->(FieldGet(FieldPos(cCampo)))
				EndIf
			Next
		EndIf

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )   
			
			BIXGravaLookUp(cAlias, aVldHKO) // Realiza gravação dos campos Empty e LookUp.				
			BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSA2) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			(cAlias)->HKO_SITCMP := (cRetAlias)->C7_TPOP  // Dimensao Situação de Compra
			If (cRetAlias)->C7_QUJE > 0 .And. (cRetAlias)->C7_QUJE < (cRetAlias)->C7_QUANT
				(cAlias)->HKO_SITCMP := "R"       // Dimensao Situação de Compra
			ElseIf (cRetAlias)->C7_QUJE >= (cRetAlias)->C7_QUANT                           
				(cAlias)->HKO_SITCMP := "I"       // Dimensao Situação de Compra
			EndIf
			                      
			(cAlias)->HKO_MOEDA  := cMoeda        // Dimensao Moeda 
			(cAlias)->HKO_ORDEM	 := (cRetAlias)->C7_NUMSC // Ordem de compra
			(cAlias)->HKO_PEDIDO := (cRetAlias)->C7_NUM   // Num Ped
			(cAlias)->HKO_NUMPRG := NUM_EMPTY     // Numero Programacao
			(cAlias)->HKO_EMERG  := DESC_EMPTY
										
			// Indicadores 
			(cAlias)->HKO_DATA	 := IIf(!Empty((cRetAlias)->C7_EMISSAO),(cRetAlias)->C7_EMISSAO,DATE_EMPTY)  
			(cAlias)->HKO_DTENTR := IIf(!Empty((cRetAlias)->C7_DATPRF),(cRetAlias)->C7_DATPRF,DATE_EMPTY)
			(cAlias)->HKO_QORDCP := 1
			(cAlias)->HKO_QCPMAT := NUM_EMPTY    
			
			If lBra
				(cAlias)->HKO_VIPICP := BIXConvMoeda((cRetAlias)->C7_VALIPI , (cRetAlias)->C7_MOEDA, cMoeda, (cRetAlias)->C7_EMISSAO, nTxMoeda)
				(cAlias)->HKO_VICMCP := BIXConvMoeda((cRetAlias)->C7_VALICM , (cRetAlias)->C7_MOEDA, cMoeda, (cRetAlias)->C7_EMISSAO, nTxMoeda)
				If lImpInc
					(cAlias)->HKO_VIPINC := NUM_EMPTY	// Vl Impostos Incidentes
					(cAlias)->HKO_VIPNIN := NUM_EMPTY	// Vl Impostos não incidentes
				EndIf
			Else
				(cAlias)->HKO_VIPICP := NUM_EMPTY
				(cAlias)->HKO_VICMCP := NUM_EMPTY
				If lImpInc
					(cAlias)->HKO_VIPINC := BIXConvMoeda(nTotVIPINC, (cRetAlias)->C7_MOEDA, cMoeda, (cRetAlias)->C7_EMISSAO, nTxMoeda)	// Vl Impostos Incidentes
					(cAlias)->HKO_VIPNIN := BIXConvMoeda(nTotVIPNIN, (cRetAlias)->C7_MOEDA, cMoeda, (cRetAlias)->C7_EMISSAO, nTxMoeda)	// Vl Impostos não incidentes
				EndIf
			EndIf
								
			If (cRetAlias)->C7_RESIDUO == 'S'
				(cAlias)->HKO_QCOMPR := (cRetAlias)->C7_QUJE
				(cAlias)->HKO_VCOMPR := BIXConvMoeda((cRetAlias)->(C7_QUJE * C7_PRECO), (cRetAlias)->C7_MOEDA, cMoeda, (cRetAlias)->C7_EMISSAO, nTxMoeda)
			Else
				(cAlias)->HKO_QCOMPR := (cRetAlias)->C7_QUANT
				(cAlias)->HKO_VCOMPR := BIXConvMoeda((cRetAlias)->C7_TOTAL, (cRetAlias)->C7_MOEDA, cMoeda, (cRetAlias)->C7_EMISSAO, nTxMoeda)
			EndIf 	  
			(cAlias)->HKO_DTEORD := DATE_EMPTY

			// Data de Emissao da Ordem				
			If SC1->(dbSeek(xFilial("SC1") + (cRetAlias)->C7_NUMSC + (cRetAlias)->C7_ITEMSC))
				(cAlias)->HKO_DTEORD := IIf(!Empty(SC1->C1_EMISSAO), SC1->C1_EMISSAO, DATE_EMPTY)
			EndIf			
		Next nInd

		(cRetAlias)->( dbSkip() )
	EndDo
	BIXLogMsgRej("BIXCompras",GetMsg(ID_MSGFINET))	
	(cRetAlias)->( DBCloseArea() )		

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os pedidos de compra 
existentes no período.

@param cRetAlias Alias utilizado pela query
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   11/05/2015  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	Local lBra		:= cPaisLoc == "BRA"	// Define se a instalação do Protheus é "Brasil"
	
	If lBra
		cQuery := "SELECT C7_NUM, C7_ITEM, C7_TXMOEDA, C7_FORNECE, C7_LOJA, C7_PRODUTO, C7_TES, C7_TPOP, C7_QUJE, " + ;
			"C7_QUANT, C7_NUMSC, C7_EMISSAO, C7_DATPRF, C7_VALIPI, C7_MOEDA, C7_EMISSAO, C7_VALICM, " + ;
			"C7_PRECO, C7_TOTAL, C7_ITEMSC, C7_COND, C7_CC, C7_COMPRA, C7_RESIDUO, SC7.R_E_C_N_O_ ID "
	Else
		cQuery := "SELECT SC7.R_E_C_N_O_ ID, SC7.* " 
	EndIf
	
	cQuery += "FROM " + RetSqlName("SC7") + " SC7 " + ;
		"WHERE " + ; 
			"C7_FILIAL = '" + xFilial("SC7") + "' " + ;
			"AND C7_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ;
			"AND (C7_RESIDUO <> 'S' OR C7_QUJE > 0 ) " + ;
			"AND SC7.D_E_L_E_T_ = ' '"
			
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "C7_EMISSAO", "D", 8, 0 ) 		
	TcSetField( cRetAlias, "C7_DATPRF",  "D", 8, 0 )
	TcSetField( cRetAlias, "C7_EMISSAO", "D", 8, 0 )
	
Return NIL