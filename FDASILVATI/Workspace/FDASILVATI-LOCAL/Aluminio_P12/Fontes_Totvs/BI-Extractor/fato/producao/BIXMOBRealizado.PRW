#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBRealizado
Extrator para a tabela fato Mão de Obra Realizada  Extrator TOTVS B.I.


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
function BIXMOBRealizado(aParam)
		
	// processa a tabela de Custo por Item
	BIXMOBRealizado():BIXMOBRealizado(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBRealizado
Classe do extrator para a tabela fato Mão de Obra Realizada  Extrator TOTVS B.I.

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
Class BIXMOBRealizado from BIXProcess
	
	method BIXMOBRealizado() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBRealizado
Construtor do extrator para a tabela fato Mão de Obra Realizada  Extrator TOTVS B.I.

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
method BIXMOBRealizado(aParam) class BIXMOBRealizado   
	Local aFKs := {}
	
	aAdd( aFKs, {"HKX_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HKX_ITEM"		, "SB1"})
	aAdd( aFKs, {"HKX_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HKX_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HKX_CCUSTO"	, "CTT"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKX_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HKX_GRPMAQ"	, LK_EMPTY})
	aAdd( aFKs, {"HKX_MOBDIR"	, LK_EMPTY})
	aAdd( aFKs, {"HKX_PLCCST"	, LK_EMPTY})	
	aAdd( aFKs, {"HKX_PLANEJ"	, LK_EMPTY})
	aAdd( aFKs, {"HKX_LINHAP"	, LK_EMPTY})
	aAdd( aFKs, {"HKX_REFER"	, LK_EMPTY})	  
  
	::BIXProcess(aParam, aFKs, "HKX")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMOBRealizado
	Local aVldSB1    := {}
	Local aVldSC5    := {}
	Local aVldSC2    := {}
	Local aVldACV    := {}
	Local aVldReg	 := {}
	Local aMoedas    := BIXGetMoeFato(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda     := ""
	Local cMsg       := ""	
	Local cSC2Filter := ""                    
	Local cSD3Filter := ""
	Local nInd       := 1 
	Local cGRPCLI    := LK_EMPTY

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldSC2, { "CTT" , 1 , {"SC2->C2_CC"}                        , ID_MSGCEDCU , {"CTT_CUSTO"}        , .T. } ) // Dimensão Centro de Custo	

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial			
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SC2->C2_PRODUTO"}                   , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}               , ID_MSGFAMMA , {"HKX_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque	

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HKX_REGIAO"}, .T. } ) // Dimensão Região			
      
	DbSelectArea("SD3")
	SD3->( dbSetOrder(1) ) // Filial + ...
	
	cSD3Filter := " D3_FILIAL == '" + xFilial("SD3") + "' "
	cSD3Filter += ".AND. D3_ESTORNO <> 'S' "
	cSD3Filter += ".AND. SUBSTRING(D3_CF,1,2) = 'RE' "
	cSD3Filter += ".AND. D3_OP <> ' ' "
	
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

	BIXLogMsgRej("BIXMOBRealizado", GetMsg(ID_MSGINIEXTR) + " SC2." + CRLF) 	

	While SC2->(! Eof() ) 
		If SB1->( MsSeek( xFilial("SB1") + SC2->C2_PRODUTO ) ) 
			cNumOp := (SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN + SC2->C2_ITEMGRD)	
			
			cMsg   := GetMsg(ID_MSGAMOVI) + cNumOp + " Recno: " + AllTrim(Str(SC2->(Recno())))// Mensagem para LOG inicial de registro rejeitado

			cGRPCLI	:= LK_EMPTY
			aVldReg[1][6] := .T.
			  		
  			//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//-------------------------------------------------------------------			   
			If SC5->( MsSeek(xFilial("SC5") + SC2->C2_PEDIDO ))	 
				If ( BIXVldIntegridade( cAlias, @aVldSC5, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )			 
					cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

					//-------------------------------------------------------------------
					// Valida o relacionamento com a região geográfica.  
					//-------------------------------------------------------------------
					aVldReg := BIXVldRegiao( 'SA1', 'HKX', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
					BIXVldIntegridade( cAlias, aVldReg )
				Else
					aVldReg[1][6] := .F.
				EndIf
			Else
				aVldReg[1][6] := .F.
			EndIf

			BIXVldIntegridade(cAlias, aVldACV, "ACV", xFilial("ACV") + SC2->C2_PRODUTO )
			BIXVldIntegridade(cAlias, aVldSB1)
			BIXVldIntegridade(cAlias, aVldSC2)
			
			BIXCriaLog({aVldACV, aVldSC5, aVldReg, aVldSB1, aVldSC2}, cMsg) 
			
			For nInd := 1 To Len(aMoedas)
				cMoeda := aMoedas[nInd]
		
				(cAlias)->( dbAppend() )
					
				BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
				BIXGravaLookUp(cAlias, aVldSC2) // Grava Lookup da dependência					
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
				(cAlias)->HKX_MOEDA  := cMoeda  // Dimensão Moeda
				(cAlias)->HKX_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

				//Dimensão Tipo Item
				If SG1->( MsSeek( xFilial("SG1") + SB1->B1_COD) )
					If SB1->B1_TIPO == "MP"
						(cAlias)->HKX_TIPITM := "3" // Matéria Prima
					Else
						(cAlias)->HKX_TIPITM := "2" // Fabricado
					EndIf
				Else
					(cAlias)->HKX_TIPITM := "1" // Comprado
				EndIf 
				
				(cAlias)->HKX_PEDIDO := SC2->C2_PEDIDO // Dimensão Numero do Pedido
				(cAlias)->HKX_SEQCIA := SC2->C2_SEQUEN // Sequência da Ordem 
				(cAlias)->HKX_ORDEM  := cNumOp         // Ordem de Produção
	                          
				// Indicadores
				(cAlias)->HKX_DATA   := SC2->C2_EMISSAO // Data do Movimento do Item de Produção
				
				SD3->(MsSeek(xFilial("SD3") + cNumOp))
				While SD3->(!Eof()) .And. SD3->D3_FILIAL == SC2->C2_FILIAL .And. SD3->D3_OP == cNumOp
					// Considera apenas produtos que são Mão de Obra	
					If !IsProdMod(SD3->D3_COD)
						SD3->( dbSkip() )
						Loop
					EndIf					

					(cAlias)->HKX_QHRMOB += SD3->D3_QUANT                // Qtde Horas MOB
					(cAlias)->HKX_VCSMOB += &("SD3->D3_CUSTO" + cMoeda ) // Vl Custo Hora MOB
					
					SD3->( dbSkip() )
				EndDo
			Next nInd
		Endif	
		SC2->( dbSkip() )
	EndDo
	
	BIXLogMsgRej("BIXMOBRealizado", GetMsg(ID_MSGFINET))
	SD3->( DBClearFilter() ) // Remove filtro
	SC2->( DBClearFilter() ) // Remove filtro
	RestArea(prevAlias)

Return
