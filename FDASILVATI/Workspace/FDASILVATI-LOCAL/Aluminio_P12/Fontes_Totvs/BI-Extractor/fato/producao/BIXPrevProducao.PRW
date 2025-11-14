#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevProducao
Extrator para a tabela fato Produção - Prevista Extrator TOTVS B.I.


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
function BIXPrevProducao(aParam)
		
	// processa a tabela de Custo por Item
	BIXPrevProducao():BIXPrevProducao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevProducao
Classe do extrator para a tabela fato Produção - Prevista Extrator TOTVS B.I.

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
Class BIXPrevProducao from BIXProcess
	
	method BIXPrevProducao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevProducao
Construtor do extrator para a tabela fato Produção - Prevista Extrator TOTVS B.I.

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
method BIXPrevProducao(aParam) class BIXPrevProducao
	Local aFKs := {}
	
	aAdd( aFKs, {"HLU_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HLU_ITEM"		, "SB1"})
	aAdd( aFKs, {"HLU_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HLU_FAMCOM"	, "ACU"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLU_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HLU_LINHAP"	, LK_EMPTY})  
	aAdd( aFKs, {"HLU_PLANEJ"	, LK_EMPTY})  
	aAdd( aFKs, {"HLU_REFER"	, LK_EMPTY})

	::BIXProcess(aParam, aFKs, "HLU")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPrevProducao
	Local   aVldHLU  := {}
	Local   aVldSB1  := {}
	Local   aVldSA1  := {}
	Local   aVldACV  := {}
	Local 	aVldReg	 := {}
	Local   aMoedas  := BIXGetMoeFato(::cTabStage)
	Local   aAreaSB1 := {}
	Local   cLocPad  := ""
	Local   cOperPad := ""
	Local   cMoeda   := ""
	Local   cFilter  := ""                    
	Local   cCodOrd  := ""
	Local   cMsg     := ""
	Local   cEstrut  := ""	
	Local   nMoeda   := 1
	
	Local   cGRPCLI  := LK_EMPTY
	
	Private nEstru   := 0
	
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHLU, { "SB2" , 2 , {"SC2->C2_LOCAL"}                     , ID_MSGDEPOS , {"HLU_DEPOSI"}       , .T. } ) // Dimensão Dimensão Depósito
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial	

	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"SC2->C2_PRODUTO"}                   , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}               , ID_MSGFAMMA , {"HLU_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HLU_REGIAO"}, .T. } ) // Dimensão Região

	DbSelectArea("SC2")
	SC2->( dbSetOrder(1) )

	cFilter := " C2_FILIAL == '" + xFilial("SC2") + "' "
	cFilter += " .AND. DTOS(C2_EMISSAO) >= '" + cDataDe + "' "
	cFilter += " .AND. DTOS(C2_EMISSAO) <= '" + cDataAte + "' "
	cFilter += " .AND. C2_QUANT > 0"
	cFilter += " .AND. C2_QUJE = 0"
	
	SC2->( DBSetFilter ( {|| &cFilter}, cFilter) )
	SC2->( dbGoTop() )
	
	DbSelectArea("SC5")
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM
    
	DbSelectArea("SB1")
	SB1->( dbSetOrder(1) ) // Filial + B1_COD

	DbSelectArea("ACV")
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SG1")
	SG1->( dbSetOrder(1) ) // Filial + G1_COD + G1_COMP + G1_TRT
	
	DbSelectArea("SD4")
	SD4->( dbSetOrder(2) )

	BIXLogMsgRej("BIXPrevProducao", GetMsg(ID_MSGINIEXTR) + " SC2." + CRLF)
		
	While SC2->(! Eof() )         

		If SB1->( MsSeek( xFilial("SB1") + SC2->C2_PRODUTO ) )
			cCodOrd := SC2->( C2_NUM + C2_ITEM + C2_SEQUEN + C2_ITEMGRD )  

			cMsg    := GetMsg(ID_MSGAORPR) + cCodOrd + " Recno: " + AllTrim(Str(SC2->(Recno())))  // Mensagem para LOG inicial de registro rejeitado

			cGRPCLI	:= LK_EMPTY
			aVldReg[1][6] := .T.
					
	  		//-------------------------------------------------------------------
			// Verifica a integridade referencial das dimensões.  
			//------------------------------------------------------------------
			BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + SC2->C2_PRODUTO )
			
			If SC5->( MsSeek(xFilial("SC5") + SC2->C2_PEDIDO ))	 
				If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )			 
					cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

					//-------------------------------------------------------------------
					// Valida o relacionamento com a região geográfica.  
					//-------------------------------------------------------------------
					aVldReg := BIXVldRegiao( 'SA1', 'HLU', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
					BIXVldIntegridade( cAlias, aVldReg )
				Else
					aVldReg[1][6] := .F.
				EndIf
			Else
				aVldReg[1][6] := .F.
			EndIf 

			BIXVldIntegridade(cAlias, aVldSB1)
			
			If aVldSB1[1][6] .AND. !Empty(SC2->C2_LOCAL)
				BIXVldIntegridade(cAlias, aVldHLU)
			Else
				AEval(aVldHLU, {|x,i| aVldHLU[i][6] := .F. })
			EndIf
			  	
			BIXCriaLog({aVldHLU, aVldACV, aVldSA1, aVldReg, aVldSB1}, cMsg) // Cria/gera as informações no arquivo de Log

			For nMoeda := 1 To Len(aMoedas)
				cMoeda := aMoedas[nMoeda]

				(cAlias)->( dbAppend() )
				
				BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
				BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
				BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

				(cAlias)->HLU_MOEDA  := cMoeda         // Dimensão Moeda
				(cAlias)->HLU_DATA   := SC2->C2_DATPRF // Dimensão Período (Data de Termino da Ordem)
				(cAlias)->HLU_PRIORI := SC2->C2_PRIOR  // Dimensão Prioridade da Ordem
				(cAlias)->HLU_SEQCIA := SC2->C2_SEQUEN // Dimensão Sequência da Ordem
				(cAlias)->HLU_PEDIDO := SC2->C2_PEDIDO // Dimensão Número do Pedido 
				(cAlias)->HLU_GRPCLI := cGRPCLI        // Dimensão Grupo de Cliente
				
				If SD4->( MsSeek(xFilial("SD4") + cCodOrd) )
					While SD4->( !Eof() ) .And. SD4->D4_OP == cCodOrd
						cLocPad  := Posicione("SB1", 1, xFilial("SB1") + SD4->D4_COD, "B1_LOCPAD")
					
						SB2->( dbSetOrder(1) )
						If SB2->( MsSeek( xFilial("SB2") + SD4->D4_COD + cLocPad))
							If IsProdMod(SD4->D4_COD)
								(cAlias)->HLU_VMOBPG += (SD4->D4_QUANT * &("SB2->B2_CM" + cMoeda))
							Else
								(cAlias)->HLU_VMATPG += (SD4->D4_QUANT * &("SB2->B2_CM" + cMoeda))
							EndIf
						EndIf
						SD4->(dbSkip())
					EndDo
				EndIf
                
				//Mão de Obra do Roteiro
				If !Empty(SC2->C2_ROTEIRO)
					cOperPad := SC2->C2_ROTEIRO
				Else
					cOperPad := SB1->B1_OPERPAD
				EndIf

				(cAlias)->HLU_VMOBPG += RetCostRoteiro(1, SC2->C2_PRODUTO, If(Empty(cOperPad), "01", cOperPad), cMoeda)[1]

				// Dimensão Tipo Item
				If SG1->( MsSeek( xFilial("SG1") + SB1->B1_COD) )
					If SB1->B1_TIPO == "MP"
						(cAlias)->HLU_TIPITM := "3" // Matéria Prima
					Else
						(cAlias)->HLU_TIPITM := "2" // Fabricado
					EndIf
				Else
					(cAlias)->HLU_TIPITM := "1" // Comprado
				EndIf								

				// Dimensão Depósito
				If aVldHLU[1][6]
					(cAlias)->HLU_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", SC2->C2_LOCAL}}, "SB2") 
				Else
					(cAlias)->HLU_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
				EndIf
				
				// Dimensão Tipo Produção
				If SC2->C2_TPOP == "F" .Or. SC2->C2_TPOP == "P"
					(cAlias)->HLU_TIPPRD := SC2->C2_TPOP
				Else
					(cAlias)->HLU_TIPPRD := LK_EMPTY
				EndIf

				// Indicadores
				(cAlias)->HLU_QPGFMT := NUM_EMPTY     // Qtde Programada Familia Material
				(cAlias)->HLU_QPGFCM := NUM_EMPTY     // Qtde Programada Familia Comercial
				(cAlias)->HLU_VGGFPG := NUM_EMPTY     // Vl GGF Programado
				(cAlias)->HLU_QORDPG := NUM_EMPTY     // Qtde Ordem Programada
				(cAlias)->HLU_ORDEM  := cCodOrd       // Numero da Ordem
				(cAlias)->HLU_QORDPG := 1             // Qtde Ordem Programada
				(cAlias)->HLU_QPROGR := SC2->C2_QUANT // Qtde Programada
				
				(cAlias)->HLU_VPROGR := (cAlias)->HLU_VMOBPG + (cAlias)->HLU_VMATPG
			Next nMoeda
		EndIf
		SC2->( dbSkip() )
	EndDo 
	
	BIXLogMsgRej("BIXPrevProducao", GetMsg(ID_MSGFINET))
	SC2->( DBClearFilter() ) // Remove filtro

Return
