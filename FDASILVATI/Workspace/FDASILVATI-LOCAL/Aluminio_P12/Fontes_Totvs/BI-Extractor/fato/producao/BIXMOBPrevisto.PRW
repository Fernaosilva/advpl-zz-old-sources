#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBPrevisto
Extrator para a tabela fato Mão de Obra Prevista Extrator TOTVS B.I.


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
function BIXMOBPrevisto(aParam)
		
	// processa a tabela 
	BIXMOBPrevisto():BIXMOBPrevisto(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBPrevisto
Classe do extrator para a tabela fato Mão de Obra Prevista Extrator TOTVS B.I.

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
Class BIXMOBPrevisto from BIXProcess
	
	method BIXMOBPrevisto() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMOBPrevisto
Construtor do extrator para a tabela fato Mão de Obra Prevista Extrator TOTVS B.I.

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
method BIXMOBPrevisto(aParam) class BIXMOBPrevisto  
	Local aFKs := {}
	
	aAdd( aFKs, {"HLX_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HLX_ITEM"		, "SB1"})
	aAdd( aFKs, {"HLX_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HLX_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HLX_CCUSTO"	, "CTT"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLX_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HLX_PLCCST"	, LK_EMPTY})
	aAdd( aFKs, {"HLX_GRPMAQ"	, LK_EMPTY})
	aAdd( aFKs, {"HLX_MOBDIR"	, LK_EMPTY})
	aAdd( aFKs, {"HLX_PLANEJ"	, LK_EMPTY})  
	aAdd( aFKs, {"HLX_REFER"	, LK_EMPTY})
	aAdd( aFKs, {"HLX_LINHAP"	, LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HLX")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   18/11/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXMOBPrevisto
	Local aVldHLX   := {}
	Local aVldACV   := {}
	Local aVldSC5   := {}
	Local aVldSB1   := {}
	Local aVldReg	 := {}
	Local aMoedas	:= BIXGetMoeFato(::cTabStage)
	Local prevAlias := GetArea()
	Local cMoeda	:= ""
	Local cMsg      := ""
	Local cFilter	:= ""                    
	Local nMoeda    := 1 
	Local cNumOP	:= ""
	Local cGRPCLI   := LK_EMPTY

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldHLX, { "CTT" , 1 , {"SC2->C2_CC"}                        , ID_MSGCEDCU , {"CTT_CUSTO"}        , .T. } ) // Dimensão Centro de Custo	

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial			
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SC2->C2_PRODUTO"}                   , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}               , ID_MSGFAMMA , {"HLX_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque		

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HLX_REGIAO"}, .T. } ) // Dimensão Região			

	DbSelectArea("SD4")	
	SD4->( dbSetOrder(2) ) // Filial + OP...

	DbSelectArea("SB1")
	SB1->( dbSetOrder(1) ) // Filial + B1_COD

	DbSelectArea("SC2")	
	SC2->( dbSetOrder(1) ) // Filial + C2_NUM + C2_ITEM + C2_SEQUEN + C2_ITEMGRD

	// Filtrar periodo
	cFilter := " C2_FILIAL == '" + xFilial("SC2") + "' "	
	cFilter += " .AND. DTOS(C2_EMISSAO) >= '" + cDataDe + "' "
	cFilter += " .AND. DTOS(C2_EMISSAO) <= '" + cDataAte + "' "
	cFilter += " .AND. C2_QUANT > 0"
	cFilter += " .AND. C2_QUJE = 0"
	
	SC2->( DBSetFilter ( {|| &cFilter}, cFilter) )
	SC2->( dbGoTop() )

	DbSelectArea("SC5")
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM
    
	DbSelectArea("ACV")	
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SB2")
	SB2->( dbSetOrder(1) )

	DbSelectArea("SG1")	
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT
  	
    BIXLogMsgRej("BIXMOBPrevisto", GetMsg(ID_MSGINIEXTR) + " SC2." + CRLF)
     
	While SC2->(! Eof() ) 
		If SB1->( MsSeek( xFilial("SB1") + SC2->C2_PRODUTO ) )
			cNumOp := (SC2->C2_NUM + SC2->C2_ITEM + SC2->C2_SEQUEN + SC2->C2_ITEMGRD)
			
			cMsg   := GetMsg(ID_MSGANREE) + cNumOp + " Recno: " + AllTrim(Str(SC2->(Recno())))       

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
					aVldReg := BIXVldRegiao( 'SA1', 'HLX', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
					BIXVldIntegridade( cAlias, @aVldReg )
				Else
					aVldReg[1][6] := .F.
				EndIf
			Else
				aVldReg[1][6] := .F.
			EndIf
			 
			BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + SC2->C2_PRODUTO )
			BIXVldIntegridade(cAlias, @aVldSB1)
			BIXVldIntegridade(cAlias, @aVldHLX)

			BIXCriaLog({aVldACV, aVldSC5, aVldSB1, aVldReg, aVldHLX}, cMsg) // Cria/gera as informações no arquivo de Log				
			
			For nMoeda := 1 To Len(aMoedas)
				cMoeda := aMoedas[nMoeda]
		
				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
				BIXGravaLookUp(cAlias, aVldHLX) // Grava Lookup da dependência					
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
				(cAlias)->HLX_MOEDA  := cMoeda  // Dimensão Moeda
				(cAlias)->HLX_GRPCLI := cGRPCLI

				// Dimensão Tipo Item
				If SG1->( MsSeek( xFilial("SG1") + SB1->B1_COD) )
					If SB1->B1_TIPO == "MP"
						(cAlias)->HLX_TIPITM := "3" // Matéria Prima
					Else
						(cAlias)->HLX_TIPITM := "2" // Fabricado
					EndIf
				Else
					(cAlias)->HLX_TIPITM := "1" // Comprado
				EndIf					
					
				(cAlias)->HLX_PEDIDO := SC2->C2_PEDIDO  // Número do Pedido
				(cAlias)->HLX_SEQCIA := SC2->C2_SEQUEN  // Sequência da Ordem         
				(cAlias)->HLX_ORDEM  := cNumOP          // Ordem de Produção
				
				// Indicadores
				(cAlias)->HLX_DATA   := SC2->C2_EMISSAO // Data de Término da Ordem 
                
                // Determina o roteiro para o cálculo
				If !Empty(SC2->C2_ROTEIRO)
					cOperPad := SC2->C2_ROTEIRO
				Else
					cOperPad := Posicione("SB1", 1, xFilial("SB1") + SC2->C2_PRODUTO, "B1_OPERPAD")
				EndIf 	 
				                                     
				// Posiciona nos itens empenhados				                
				SD4->( MsSeek(xFilial("SD4") + cNumOP ))
				While SD4->(! EoF() ) .And. SD4->D4_FILIAL == xFilial("SD4") .And. SD4->D4_OP == cNumOp
					If !IsProdMod(SD4->D4_COD)   
						SD4->( dbSkip() )
						Loop
					EndIf 
					
					If SB1->( MsSeek( xFilial("SB1") + SD4->D4_COD ) ) .And. SB2->(MsSeek( xFilial("SB2") +  SD4->D4_COD + SB1->B1_LOCPAD ))
						(cAlias)->HLX_QHRMOP += SD4->D4_QUANT                              // Qtde Horas MOB Padrão						
						(cAlias)->HLX_VCSMOP += SD4->D4_QUANT * & ("SB2->B2_CM" + cMoeda ) // Vl Custo MOB Padrão						
					EndIf
					SD4->( dbSkip() )
				EndDo			   

				(cAlias)->HLX_VCSMOP += RetCostRoteiro(1, SC2->C2_PRODUTO, If(Empty(cOperPad), "01", cOperPad), cMoeda)[1]
				(cAlias)->HLX_QHRMOP += RetCostRoteiro(1, SC2->C2_PRODUTO, If(Empty(cOperPad), "01", cOperPad), cMoeda)[2]				
			Next nMoeda
		EndIf			
		SC2->( dbSkip() )
	EndDo

	BIXLogMsgRej("BIXMOBPrevisto", GetMsg(ID_MSGFINET))
	SC2->( DBClearFilter() ) // Remove filtro
	RestArea(prevAlias)

Return
