#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConsMatPrma
Extrator para a tabela fato Matéria-Prima - Consumida Extrator TOTVS B.I. 


@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------
function BIXConsMatPrma(aParam)
		
	// processa a tabela de Custo por Item
	BIXConsMatPrma():BIXConsMatPrma(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConsMatPrma
Classe do extrator para a tabela fato Matéria-Prima - Consumida Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXConsMatPrma from BIXProcess
	
	method BIXConsMatPrma() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXConsMatPrma
Construtor do extrator para a tabela fato Matéria-Prima - Consumida Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   23/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXConsMatPrma(aParam) class BIXConsMatPrma   
	Local aFKs := {}
	
	aAdd( aFKs, {"HLR_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HLR_ITEM"		, "SB1"})
	aAdd( aFKs, {"HLR_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HLR_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HLR_UNITEM"	, "SAH"})
	aAdd( aFKs, {"HLR_FAMMAT"	, "SX5"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLR_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HLR_REGIAO", "SX5"} )	
	EndIf
	aAdd( aFKs, {"HLR_PLANEJ"	, LK_EMPTY})
	aAdd( aFKs, {"HLR_LINHAP"	, LK_EMPTY})
	aAdd( aFKs, {"HLR_REFER"	, LK_EMPTY})	  
  
	::BIXProcess(aParam, aFKs, "HLR")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   23/09/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXConsMatPrma
	Local aVldSB1    := {}
	Local aVldSC5    := {}
	Local aVldSC2    := {}
	Local aVldACV    := {}
	Local aVldReg	 := {}
	Local aMoedas    := BIXGetMxF(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda     := ""
	Local cMsg       := ""	
	Local cSC2Filter := ""                    
	Local cSD3Filter := ""
	Local nInd       := 1
	Local cGRPCLI    := LK_EMPTY 

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldSC2, { "SB2" , 2 , {"SC2->C2_LOCAL"}, "HJD" , {"HLR_DEPOSI"}, .T. } ) // Dimensão Depósito

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial			
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SD3->D3_COD"}			, "HJ8" , {"B1_COD"}    , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"} , "HG2" , {"HLR_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}       , "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque	
	aAdd(aVldSB1, { "SAH" , 1 , {"SD3->D3_UM"}          , "HHW" , {"AH_UNIMED"} , .T. } ) // Dimensão Unid. Medida Item	

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HLR_REGIAO"}, .T. } ) // Dimensão Região			
	      
	DbSelectArea("SD3")
	SD3->( dbSetOrder(1) ) // Filial + ...
	
	cSD3Filter := " D3_FILIAL == '" + xFilial("SD3") + "' " 
	cSD3Filter += " .AND. D3_ESTORNO <> 'S' "
	cSD3Filter += " .AND. SUBSTRING(D3_CF,1,2) = 'RE' "
	cSD3Filter += " .AND. D3_OP <> ' ' "

	SD3->( DBSetFilter ( {|| &cSD3Filter}, cSD3Filter) )
	SD3->( dbGoTop() )

	DbSelectArea("SC2")
	SC2->( dbSetOrder(1) ) // Filial + C2_NUM + C2_ITEM + C2_SEQUEN + C2_ITEMGRD
	
	// Filtrar periodo
	cSC2Filter := " C2_FILIAL == '" + xFilial("SC2") + "' "	
	cSC2Filter += " .AND. DTOS(C2_EMISSAO) >= '" + cDataDe + "' "
	cSC2Filter += " .AND. DTOS(C2_EMISSAO) <= '" + cDataAte + "' "
	
	SC2->( DBSetFilter ( {|| &cSC2Filter}, cSC2Filter) )
	SC2->( dbGoTop() )
	
	DbSelectArea("SC5")	
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM

	DbSelectArea("ACV")     
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT

	While SD3->(! Eof() )
		// Considera apenas produtos que não são Mão de Obra	
		If IsProdMod(SD3->D3_COD)
			SD3->( dbSkip() )
			Loop
		EndIf	   
		
		If SB1->( MsSeek( xFilial("SB1") + SD3->D3_COD ) ) .And. SC2->( MsSeek( xFilial("SC2") + SD3->D3_OP ) )
			cGRPCLI := LK_EMPTY
			aVldReg[1][6] := .T.	
			
			//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//------------------------------------------------------------------- 	
			If SC5->( MsSeek(xFilial("SC5") + SC2->C2_PEDIDO ))	 
				If ( BIXVldIntegridade( cAlias, @aVldSC5, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )
					cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )

					//-------------------------------------------------------------------
					// Valida o relacionamento com a região geográfica.  
					//-------------------------------------------------------------------
					aVldReg := BIXVldRegGeo( 'SA1', 'HLR', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
					BIXVldIntegridade(cAlias, aVldReg)
				Else
					aVldReg[1][6] := .F.
				EndIf
			Else
				aVldReg[1][6] := .F.
			EndIf 

			BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + SC2->C2_PRODUTO )           
			BIXVldIntegridade(cAlias, aVldSB1)

			If aVldSB1[1][6] .AND. !Empty(SC2->C2_LOCAL)
				BIXVldIntegridade(cAlias, aVldSC2)
			Else
				AEval(aVldSC2, {|x,i| aVldSC2[i][6] := .F. })
			EndIf  			
			
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd][1]
		
				(cAlias)->( dbAppend() )
					
				BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
				(cAlias)->HLR_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
				(cAlias)->HLR_ITMPAI := BIXBEPkOrigem({{"B1_COD", SC2->C2_PRODUTO}}, "SB1") // Dimensão Item Pai
				(cAlias)->HLR_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

				//Dimensão Tipo Item
				If SG1->( dbSeek( xFilial("SG1") + SB1->B1_COD) )
					If SB1->B1_TIPO == "MP"
						(cAlias)->HLR_TIPITM := "3" // Matéria Prima
					Else
						(cAlias)->HLR_TIPITM := "2" // Fabricado
					EndIf
				Else
					(cAlias)->HLR_TIPITM := "1" // Comprado
				EndIf 

				// Dimensão Depósito
				If aVldSC2[1][6]
					(cAlias)->HLR_DEPOSI := BIXBEPkOrigem({{"B2_COD", ''},{"B2_LOCAL", SC2->C2_LOCAL}}, "SB2") 
				Else
					(cAlias)->HLR_DEPOSI := BIXBEPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
				EndIf
								
				(cAlias)->HLR_PEDIDO := SC2->C2_PEDIDO // Dimensão Numero do Pedido
				(cAlias)->HLR_SEQCIA := SC2->C2_SEQUEN // Sequência da Ordem 
				(cAlias)->HLR_ORDEM  := SD3->D3_OP     // Ordem de Produção
	                          
				// Indicadores
				(cAlias)->HLR_DATA   := SD3->D3_EMISSAO               // Data de Movimento do Item da Ordem
				(cAlias)->HLR_QCONSU := SD3->D3_QUANT                 // Qtde Consumida
				(cAlias)->HLR_QCSFMT := NUM_EMPTY                     // Qtde Consumida UN FM
				(cAlias)->HLR_QCSFCM := NUM_EMPTY                     // Qtde Consumida UN FC
				(cAlias)->HLR_VCONMP := &("SD3->D3_CUSTO" + cMoeda )  // Vl Consumido Matéria Prima
			Next nInd
		Endif	
		SD3->( dbSkip() )
	EndDo
	
	SD3->( DBClearFilter() ) // Remove filtro
	SC2->( DBClearFilter() ) // Remove filtro
	RestArea(prevAlias)
Return
