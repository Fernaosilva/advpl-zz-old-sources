#include "BIXDefs.ch"  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompCart
Extrator para a Fato Carteira de Compras do Projeto Extrator TOTVS B.I.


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
function BIXCompCart(aParam)
	
	// processa a tabela de Compras Carteira
	BIXCompCart():BIXCompCart(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXFaturamento
Classe do extrator para a dimensão Compras Carteira do Projeto Extrator TOTVS B.I.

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
Class BIXCompCart from BIXProcess
	
	method BIXCompCart() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompCart
Construtor do extrator para a dimensão Compras Carteira do Projeto Extrator TOTVS B.I.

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
method BIXCompCart(aParam) class BIXCompCart
	Local aFKs := {}
	
	aAdd( aFKs, {"HKQ_FORNEC"	, "SA2"})
	aAdd( aFKs, {"HKQ_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HKQ_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HKQ_ITEM"		, "SB1"})
	aAdd( aFKs, {"HKQ_CMPRDR"	, "SY1"})  
	aAdd( aFKs, {"HKQ_CONDPG"	, "SE4"})
	aAdd( aFKs, {"HKQ_CCUSTO"	, "CTT"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKQ_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HKQ_PLCCST"	, LK_EMPTY})
	aAdd( aFKs, {"HKQ_TRANSP"	, LK_EMPTY})
	aAdd( aFKs, {"HKQ_NATCMP"	, LK_EMPTY})
	aAdd( aFKs, {"HKQ_REFER"	, LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HKQ")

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCompCart
	Local aVldSB1      	:= {}
	Local aVldACV      	:= {}
	Local aVldSA2      	:= {}
	Local aVldHKQ      	:= {}
	Local aVldReg	   		:= {}
	Local aArea        	:= {}
	Local aMoedas	   		:= BIXGetMoeFato(::cTabStage) 
	Local cMoeda	   		:= ""        
	Local cMsg         	:= ""
	Local dStartDate   	:= BIXStartRunning() 
	Local dDataDigit   	:= SToD("")
	Local nInd         	:= 1
	Local nVlrTmp      	:= 0  
	Local nDiasAtCart		:= 0   
	Local nDiasAntCart	:= 0
	Local nTxMoeda	   	:= 0
	Local lTxMoeda		:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	
	Private cAliasTRB := GetNextAlias()   	         
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cAliasTRB)->C7_PRODUTO"}, ID_MSGITEM, {"B1_COD"}, .T. } ) 	// Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}, ID_MSGFAMMA, {"HKQ_FAMMAT"}, .T. } ) 	// Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}, ID_MSGGRUES, {"BM_GRUPO"}, .T. } ) 			// Dimensão Grupo de Estoque
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, ID_MSGFAMCO, {"ACU_COD"}, .T. } ) 			// Dimensão Familia Comercial    	
	                                                                              
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"(cAliasTRB)->C7_FORNECE", "(cAliasTRB)->C7_LOJA"}, ID_MSGFORNE, {"A2_COD", "A2_LOJA"}, .T. } ) // Dimensão Fornecedor     
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"}, ID_MSGGRUFR, {"HKQ_GRPFOR"}, .T. } ) // Dimensão Grupo Fornecedor
	
	aAdd(aVldHKQ, { "SE4" , 1 , {"(cAliasTRB)->C7_COND"}, ID_MSGCONPG, {"E4_CODIGO"}, .T. } ) 	// Dimensao Condicao de Pagamento
	aAdd(aVldHKQ, { "CTT" , 1 , {"(cAliasTRB)->C7_CC"}, ID_MSGCEDCU, {"CTT_CUSTO"}, .T. } ) 	// Dimensao Centro de Custo
	aAdd(aVldHKQ, { "SY1" , 1 , {"(cAliasTRB)->C7_COMPRA"}, ID_MSGCMPRD, {"Y1_COD"}, .T. } ) 	// Dimensao Comprador

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, ID_MSGREGEO, {"HKQ_REGIAO"}, .T. } ) // Dimensão Regiao  

	chkfile("SB1") 
	SB1->( dbSetOrder(1) )
	
	chkfile("ACV") 
	ACV->( dbSetOrder(5) ) 
                   
	chkfile("SA2") 
	SA2->( dbSetOrder(1) )          
	
	ChkFile("SD1")
	SD1->( dbSetOrder(1) )

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária.
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cAliasTRB, cDataDe, cDataAte )

	BIXLogMsgRej("BIXCompCart",GetMsg(ID_MSGINIEXTR) + " SC7." + CRLF)     

	While (cAliasTRB)->(! EoF() )
		cMsg := GetMsg(ID_MSGANAPC) + (cAliasTRB)->C7_NUM + " Recno: " + AllTrim(Str( (cAliasTRB)->R_E_C_N_O_ )) // Mensagem para LOG inicial de registro rejeitado
		
		aVldReg[1][6] := .T.
		nTxMoeda := 0

		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------				
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := (cAliasTRB)->C7_TXMOEDA				
		EndIf
		
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------		    
	   	BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cAliasTRB)->C7_PRODUTO )
	 	BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cAliasTRB)->C7_PRODUTO ) 
		
		If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + (cAliasTRB)->C7_FORNECE + (cAliasTRB)->C7_LOJA )
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA2', 'HKQ', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg)
		Else
			aVldReg[1][6] := .F.
		EndIf             

		BIXVldIntegridade( cAlias, @aVldHKQ) 
		 
		BIXCriaLog({aVldHKQ, aVldSA2, aVldReg, aVldACV, aVldSB1} , cMsg)	
		
            dDataDigit := BIXRetDtDgt( (cAliasTRB)->C7_NUM , (cAliasTRB)->C7_ITEM )

		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )   
			
			BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.				
			BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldSA2) // Realiza gravação dos campos Empty e LookUp.
			BIXGravaLookUp(cAlias, aVldHKQ) // Realiza gravação dos campos Empty e LookUp.        
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

			(cAlias)->HKQ_MOEDA  := cMoeda		  // Dimensao Moeda 
			(cAlias)->HKQ_SITCMP := (cAliasTRB)->C7_TPOP  // Dimensao Situacao Compra
			
			(cAlias)->HKQ_ORDEM	 := (cAliasTRB)->C7_NUMSC // Ordem de compra
			(cAlias)->HKQ_PEDIDO := (cAliasTRB)->C7_NUM	  // Num Ped  	
			(cAlias)->HKQ_EMERG  := DESC_EMPTY    // Pedido Emergencial			
			(cAlias)->HKQ_DTEORD := DATE_EMPTY	  // Data de Emissao da Ordem
			(cAlias)->HKQ_NUMPRG := NUM_EMPTY	  // Numero Programacao
			
			// Indicadores
			(cAlias)->HKQ_DTENTR := IIf(!Empty((cAliasTRB)->C7_DATPRF),(cAliasTRB)->C7_DATPRF,DATE_EMPTY)  
			(cAlias)->HKQ_DTPEDC := IIf(!Empty((cAliasTRB)->C7_EMISSAO),(cAliasTRB)->C7_EMISSAO,DATE_EMPTY)  
			(cAlias)->HKQ_QCARTE := (cAliasTRB)->(C7_QUANT-C7_QUJE )
			(cAlias)->HKQ_QCTFMT := 0

			nVlrTmp := (cAliasTRB)->((C7_QUANT-C7_QUJE) * C7_PRECO )
			(cAlias)->HKQ_VCARTE := BIXConvMoeda(nVlrTmp,(cAliasTRB)->C7_MOEDA,cMoeda,(cAliasTRB)->C7_EMISSAO, nTxMoeda)

			If !Empty ((cAliasTRB)->C7_DATPRF) .And. !Empty(dStartDate)
				If (cAliasTRB)->C7_DATPRF > dStartDate
					(cAlias)->HKQ_QDSATR := 0
					nDiasAtCart := (cAlias)->HKQ_QDSATR
				Else                                  
					(cAlias)->HKQ_QDSATR := (dStartDate - (cAliasTRB)->C7_DATPRF)
					nDiasAtCart := (cAlias)->HKQ_QDSATR
				EndIf															
			Else
				nDiasAtCart := 0														
			EndIf
			
			If nDiasAtCart > 0
				(cAlias)->HKQ_QENTAT := 1
			Else
				(cAlias)->HKQ_QENTAT := 0
			EndIf    
					
			If dDataDigit < (cAliasTRB)->C7_DATPRF 
				(cAlias)->HKQ_QDSANT :=  BIXVldValor((cAliasTRB)->C7_DATPRF , dDataDigit , 3)
				nDiasAntCart := (cAlias)->HKQ_QDSANT 
			Else				
				(cAlias)->HKQ_QDSANT := 0
				nDiasAntCart := (cAlias)->HKQ_QDSANT 
			EndIf						
					         
			If nDiasAntCart > 0
				(cAlias)->HKQ_QENTAN := 1
			Else
				(cAlias)->HKQ_QENTAN := 0
			EndIf				
		Next nInd
			
		(cAliasTRB)->( dbSkip() )
	EndDo
	BIXLogMsgRej("BIXCompCart",GetMsg(ID_MSGFINET))
	(cAliasTRB)->( DBCloseArea() )	
Return      

// Retornar a data de digitação do pedido de compras
Function BIXRetDtDgt( cPedido , cItemPC )
   Local cFilter    := ""
   Local dDataDigit := SToD("")  
   Local aArea      := {}
   
	aArea := GetArea()      
	
	  	SD1->( dbSetOrder(6) ) // D1_FILIAL+DTOS(D1_DTDIGIT)+D1_NUMSEQ
	  	
	 	cFilter := " D1_PEDIDO = '" + cPedido + "' "
	 	cFilter += " .AND. D1_ITEMPC = '" + cItemPC + "' "
	 	cFilter += " .AND. D1_FILIAL == '" + xFilial("SD1") + "' "
		 			
		SD1->( DBSetFilter ( {|| &cFilter}, cFilter) )
		SD1->( dbGoTop() )         
		
		dDataDigit := SD1->D1_DTDIGIT   
	
	RestArea(aArea)   
	SD1->( DBClearFilter() )	

Return dDataDigit

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela HKQ 
(Carteira de compras) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Helio Leal
@version P11
@since   01/10/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cAliasTRB, cDataDe, cDataAte )
	Local nInterval	:= BIXGetParam( PARM_CARTCOMPR, "N", 2 )
	Local cQuery		:= ""	
	Local cBeginDate	:= ""  

	//-------------------------------------------------------------------
	// Define o período em que a carteira de qualidade será considerada.  
	//-------------------------------------------------------------------	
	cBeginDate	:= DToS( SToD( cDataDe ) - ( nBIVal( nInterval ) * ( 30 ) ) )
      
	cQuery := " SELECT "
	cQuery += "	  	C7_FILIAL, "
	cQuery += "		C7_EMISSAO, "
	cQuery += "		C7_QUANT, "
	cQuery += "		C7_QUJE, " 
	cQuery += "		C7_RESIDUO, "
	cQuery += "		C7_NUM, "
	cQuery += "		C7_TXMOEDA, "
	cQuery += "		C7_PRODUTO, "
	cQuery += "		C7_FORNECE, "
	cQuery += "		C7_LOJA, "
	cQuery += "		C7_ITEM, "
	cQuery += "		C7_TPOP, "
	cQuery += "		C7_NUMSC, "
	cQuery += "		C7_DATPRF, "
	cQuery += "		C7_PRECO, "
	cQuery += "		C7_MOEDA, "
	cQuery += "		C7_COND, "
	cQuery += "		C7_CC, "
	cQuery += "		C7_COMPRA, "
	cQuery += "		R_E_C_N_O_ "
	cQuery += " FROM " + RetSQLName("SC7") + " A "
	cQuery += " WHERE "
	cQuery += " 		C7_EMISSAO >= '" + cBeginDate + "' " 
	cQuery += " 		AND "
	cQuery += " 		C7_EMISSAO <= '" + cDataAte + "' " 
	cQuery += " 		AND "
	cQuery += "		C7_FILIAL = '" + xFilial("SC7") + "' "
	cQuery += "		AND "
	cQuery += "		C7_RESIDUO <> 'S' "
	cQuery += "		AND "
	cQuery += "		D_E_L_E_T_ = ' ' "
	cQuery += "		AND "
	cQuery += "		(C7_QUANT - C7_QUJE > 0) "

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  
	cQuery := ChangeQuery(cQuery)

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//------------------------------------------------------------------- 
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTRB, .T., .F.)
	dbSelectArea(cAliasTRB)	

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cAliasTRB, "C7_DATPRF"		, "D", 8, 0 )  
	TcSetField( cAliasTRB, "C7_EMISSAO"	, "D", 8, 0 )
Return Nil