#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompRecebimento
Extrator para o cubo Recebimento de Compras do Projeto Extrator TOTVS B.I.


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
function BIXCompRecebimento(aParam)
	
	// processa a tabela de Compras Carteira
	BIXCompRecebimento():BIXCompRecebimento(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompRecebimento
Classe do extrator da fato Recebimento de Compras do Projeto Extrator TOTVS B.I.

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
Class BIXCompRecebimento from BIXProcess
	
	method BIXCompRecebimento() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompRecebimento
Classe do extrator da fato Recebimento de Compras do Projeto Extrator TOTVS B.I.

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
method BIXCompRecebimento(aParam) class BIXCompRecebimento
	Local aFKs := {}
	
	aAdd( aFKs, {"HKM_FORNEC"	, "SA2" })
	aAdd( aFKs, {"HKM_TRANSP"	, "SA4" })
	aAdd( aFKs, {"HKM_FAMCOM"	, "ACU" })
	aAdd( aFKs, {"HKM_GRPEST"	, "SBM" })
	aAdd( aFKs, {"HKM_ITEM"		, "SB1" })
	aAdd( aFKs, {"HKM_CONDPG"	, "SE4" })
	aAdd( aFKS, {"HKM_CCUSTO"	, "CTT" })
	aAdd( aFKS, {"HKM_CMPRDR"	, "SY1" })
	aAdd( aFKS, {"HKM_NATOPR"	, "SF4" })
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKM_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKS, {"HKM_PLCCST"	, LK_EMPTY })
	aAdd( aFKS, {"HKM_NATCMP"	, LK_EMPTY })
	aAdd( aFKS, {"HKM_REFER"	, LK_EMPTY })
                                           
	::BIXProcess(aParam, aFKs, "HKM")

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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCompRecebimento
	Local aVldSA2  := {}   
	Local aVldACV  := {}    
	Local aVldSB1  := {}
	Local aVldSF1  := {}  
	Local aVldSC7  := {}   
	Local aVldHKM  := {}
	Local aVldReg	 := {}
	Local aMoedas  := BIXGetMoeFato(::cTabStage)
	Local cMoeda   := ""     
	Local cMsg     := ""     
	Local nInd     := 1     
	Local nDiasAnt := 0
	Local nDiasAtr := 0     
	Local lPos     := .F.
	Local nTxMoeda := 0
	Local lTxMoeda := LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SA2" , 1 , {"SD1->D1_FORNECE", "SD1->D1_LOJA"} , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'", "SA2->A2_GRUPO"} 		    , ID_MSGGRUFR , {"HKM_GRPFOR"}        , .T. } ) // Dimensão Grupo Fornecedor
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                 , ID_MSGFAMCO , {"ACU_COD"}           , .T. } ) // Dimensão Familia Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SD1->D1_COD"}                     , ID_MSGITEM  , {"B1_COD"}            , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}             , ID_MSGFAMMA , {"HKM_FAMMAT"}        , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}                   , ID_MSGGRUES , {"BM_GRUPO"}          , .T. } ) // Dimensão Grupo de Estoque

	// Array contendo as informações de validação dos Lookups (Dependência do SF1)	
	aAdd(aVldSF1, { "SA4" , 1 , {"SF1->F1_TRANSP"}                  , ID_MSGTRANS , {"A4_COD"}            , .T. } ) // Dimensão Transportadora
	aAdd(aVldSF1, { "SE4" , 1 , {"SF1->F1_COND"}                    , ID_MSGCONPG , {"E4_CODIGO"}         , .T. } ) // Dimensão Condição de Pagamento
	        
	// Array contendo as informações de validação dos Lookups (Dependência do SC7)	
	aAdd(aVldSC7, { "SY1" , 1 , {"SC7->C7_COMPRA"}                  , ID_MSGCMPRD , {"Y1_COD"}            , .T. } ) // Dimensao Comprador
	
	aAdd(aVldHKM, { "CTT" , 1 , {"SD1->D1_CC"}                      , ID_MSGCEDCU , {"CTT_CUSTO"}         , .T. } ) // Dimensao Centro de Custo
	aAdd(aVldHKM, { "SF4" , 1 , {"SD1->D1_TES"}	        			, ID_MSGNATOPR, {"F4_CODIGO"}   	  , .T. } ) // Dimensão Natureza da Operação	

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 	
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA2->A2_EST"}, ID_MSGREGEO, {"HKM_REGIAO"}, .T. } ) // Dimensão Regiao 
	
	chkfile("SD1")         // Itens das NF de Entrada
	SD1->( dbSetOrder(6) ) // D1_FILIAL + DTOS(D1_DTDIGIT) + D1_NUMSEQ 
	
	chkfile("SB1")         // Produto (Item)
	SB1->( dbSetOrder(1) )       
	
	chkfile("SF1")         // Cabecalho das NF de Entrada    
	SF1->( dbSetOrder(1) ) // F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO	
	
	chkfile("SA2")         // Fornecedor    
	SA2->( dbSetOrder(1) ) 	      
	
	chkfile("SC7")         // Pedidos de Compra 
	SC7->( dbSetOrder(1) )   
	
	chkfile("SC1") 
	SC1->( dbSetOrder(1) )    
	
	chkfile("ACV")          
	ACV->( dbSetOrder(5) ) // ACV_FILIAL + ACV_CODPRO + ACV_CATEGO 
    
	chkfile("SF4") 
	SF4->( dbSetOrder(1) )

	BIXLogMsgRej("BIXCompRecebimento",GetMsg(ID_MSGINIEXTR) + " SD1." + CRLF)            
	
	SD1->( dbSeek( xFilial("SD1") + cDataDe, .T.) )	  
	
	While SD1->(! EoF() ) .And. SD1->D1_FILIAL == xFilial("SD1") .And. SD1->D1_DTDIGIT <= StoD(cDataAte)     
		If !(SD1->D1_ORIGLAN == 'LF') .And. !(SD1->D1_TIPO $ 'D*B'  )
			If !SF4->(MsSeek(xFilial("SF4") + SD1->D1_TES)) .Or. SF4->F4_PODER3 == 'D'
				SD1->(DbSkip())
				Loop
			EndIf    		
		  
			cMsg := GetMsg(ID_MSGANNFE) + SD1->D1_DOC + " Recno: " + AllTrim(Str(SD1->(Recno()))) // Mensagem para LOG inicial de registro rejeitado     
			
			aVldReg[1][6] := .T.
			nTxMoeda := 0
			
			//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//-------------------------------------------------------------------		       
        	If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA )
        		//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegiao( 'SA2', 'HKM', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
				BIXVldIntegridade( cAlias, aVldReg )    
			Else
				aVldReg[1][6] := .F.
			Endif
			
			BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + SD1->D1_COD )
			BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + SD1->D1_COD )
			If BIXVldIntegridade( cAlias, @aVldSF1, "SF1", xFilial("SF1") + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA )
				//-------------------------------------------------------------------
				// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
				// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
				// a taxa usada para a operação, caso seja ZERO deve ser considerada 
				// a cotação da moeda para o dia.
				//-------------------------------------------------------------------	
				If cPaisLoc != "BRA" .Or. lTxMoeda
					nTxMoeda := SF1->F1_TXMOEDA				
				EndIf
			Endif
			
			lPos := ( BIXVldIntegridade( cAlias, @aVldSC7, "SC7", xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC ) )
			
			BIXVldIntegridade(cAlias, aVldHKM)  
			
			BIXCriaLog({aVldHKM, aVldSF1, aVldSB1, aVldACV, aVldSA2, aVldReg, aVldSC7} , cMsg)									

			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]
		
				(cAlias)->( dbAppend() )
	
				BIXGravaLookUp(cAlias, aVldHKM) // Realiza gravação dos campos Empty e LookUp.				
				BIXGravaLookUp(cAlias, aVldSF1) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSB1) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldACV) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSC7) // Realiza gravação dos campos Empty e LookUp.
				BIXGravaLookUp(cAlias, aVldSA2) // Realiza gravação dos campos Empty e LookUp.		
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
				
				(cAlias)->HKM_MOEDA  := cMoeda    // Dimensao Moeda 
				(cAlias)->HKM_NUMPRG := NUM_EMPTY // Numero Programacao
					
				// Indicadores
				(cAlias)->HKM_PEDIDO := SD1->D1_PEDIDO    
				(cAlias)->HKM_SEQCIA := SD1->D1_ITEM
				(cAlias)->HKM_DATANF := IIf(!Empty(SD1->D1_EMISSAO),SD1->D1_EMISSAO,DATE_EMPTY) 
				(cAlias)->HKM_DATA   := IIf(!Empty(SD1->D1_DTDIGIT),SD1->D1_DTDIGIT,DATE_EMPTY) 
				(cAlias)->HKM_DTEORD := DATE_EMPTY
					
				If lPos       
					If SC1->( MsSeek(xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC) )
						(cAlias)->HKM_DTEORD := SC1->C1_EMISSAO
					EndIf
					
					(cAlias)->HKM_SITCMP := SC7->C7_TPOP  // Dimensao Situação de Compra
					If SC7->C7_QUJE > 0 .And. SC7->C7_QUJE < SC7->C7_QUANT
						(cAlias)->HKM_SITCMP := "R"       // Dimensao Situação de Compra
					ElseIf SC7->C7_QUJE >= SC7->C7_QUANT                           
						(cAlias)->HKM_SITCMP := "I"       // Dimensao Situação de Compra
					EndIf
							
					(cAlias)->HKM_ORDEM	 := SC7->C7_NUMSC	//Ordem de compra  
					(cAlias)->HKM_DTEPED := IIf(!Empty(SC7->C7_EMISSAO),SC7->C7_EMISSAO,DATE_EMPTY) 
					(cAlias)->HKM_DTPREV := IIf(!Empty(SC7->C7_DATPRF),SC7->C7_DATPRF,DATE_EMPTY) 
						
					If Empty(SC7->C7_DATPRF) .Or. Empty(SD1->D1_DTDIGIT)
						(cAlias)->HKM_QDIAAN := NUM_EMPTY 
						nDiasAnt := NUM_EMPTY 
					ElseIf SD1->D1_DTDIGIT > SC7->C7_DATPRF
						(cAlias)->HKM_QDIAAN := NUM_EMPTY
						nDiasAnt := NUM_EMPTY 
					Else
						(cAlias)->HKM_QDIAAN := ( SC7->C7_DATPRF - SD1->D1_DTDIGIT )
						nDiasAnt := (cAlias)->HKM_QDIAAN
					EndIf   
					
					If Empty(SC7->C7_DATPRF) .Or. Empty(SD1->D1_DTDIGIT)
						(cAlias)->HKM_QDIAAT := NUM_EMPTY 
						nDiasAtr := NUM_EMPTY
					ElseIf SC7->C7_DATPRF > SD1->D1_DTDIGIT 
						(cAlias)->HKM_QDIAAT := NUM_EMPTY
						nDiasAtr := NUM_EMPTY
					Else
						(cAlias)->HKM_QDIAAT := ( SD1->D1_DTDIGIT - SC7->C7_DATPRF )
						nDiasAtr := (cAlias)->HKM_QDIAAT
					EndIf 
					
					If nDiasAnt > 0
						(cAlias)->HKM_QRECAN := 1
					Else
						(cAlias)->HKM_QRECAN := 0
					EndIf            
					
					If nDiasAtr < 0
						(cAlias)->HKM_QRECAT := 1 
					Else
						(cAlias)->HKM_QRECAT := 0
					EndIf 
					
					If nDiasAnt == 0 .And. nDiasAtr == 0
						(cAlias)->HKM_QRECDT := 1
					Else
						(cAlias)->HKM_QRECDT := 0
					EndIf 
					
					If SD1->D1_QUANT >= SC7->C7_QUANT
						(cAlias)->HKM_QRECUN := 1
					Else
						(cAlias)->HKM_QRECUN := 0
					EndIf					
				Else
					(cAlias)->HKM_SITCMP := DESC_EMPTY
					(cAlias)->HKM_ORDEM	 := DESC_EMPTY
					(cAlias)->HKM_DTEPED := DATE_EMPTY 
					(cAlias)->HKM_DTPREV := DATE_EMPTY 
					(cAlias)->HKM_QDIAAN := NUM_EMPTY 
					(cAlias)->HKM_QDIAAT := NUM_EMPTY 
					(cAlias)->HKM_QRECAN := NUM_EMPTY
					(cAlias)->HKM_QRECAT := NUM_EMPTY 
					(cAlias)->HKM_QRECDT := NUM_EMPTY
					(cAlias)->HKM_QRECUN := NUM_EMPTY
				EndIf
				     
				(cAlias)->HKM_NUMNF	 := SD1->D1_DOC	 
				(cAlias)->HKM_SERNF  := SD1->D1_SERIE
				(cAlias)->HKM_CFOP   := SD1->D1_CF  
				(cAlias)->HKM_QRECEB := SD1->D1_QUANT
				(cAlias)->HKM_VRECEB := BIXConvMoeda(SD1->D1_TOTAL, SF1->F1_MOEDA, cMoeda, SD1->D1_DTDIGIT, nTxMoeda)
				(cAlias)->HKM_EMERG  := DESC_EMPTY         
				(cAlias)->HKM_QRECFM := NUM_EMPTY
			Next nInd	
		EndIf   
		SD1->( dbSkip() )
	EndDo
	BIXLogMsgRej("BIXCompRecebimento",GetMsg(ID_MSGFINET))
Return