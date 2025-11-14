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
	If AliasInDic("CC2")
		aAdd( aFKs, {"HLR_REGIAO", "CC2"} )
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
	Local aMoedas    := BIXGetMoeFato(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda     := ""
	Local cMsg       := ""	
	Local cSC2Filter := ""                    
	Local cSD3Filter := ""
	Local nInd       := 1
	Local cGRPCLI    := LK_EMPTY 
	
	Private cRetAlias := getNextAlias()

	// Array contendo as informações de validação dos Lookups (Dependência do SC2)
	aAdd(aVldSC2, { "SB2" , 2 , {"(cRetAlias)->C2_LOCAL"}				, ID_MSGDEPOS , {"HLR_DEPOSI"}       , .T. } ) // Dimensão Depósito

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   	, ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial			
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSC5, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} 	, ID_MSGCLIEN , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D3_COD"}                 , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cRetAlias)->B1_TIPO"}         , ID_MSGFAMMA , {"HLR_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->B1_GRUPO"}               , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque	

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA1->A1_EST"}, ID_MSGREGEO, {"HLR_REGIAO"}, .T. } ) // Dimensão Região			

	DbSelectArea("SC5")	
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM

	DbSelectArea("ACV")     
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	BIXLogMsgRej("BIXConsMatPrma", GetMsg(ID_MSGINIEXTR) + " SD3." + CRLF) 	

 	BIXMainFlow( cRetAlias, cDataDe, cDataAte )	

	While (cRetAlias)->(! Eof() )
		// Considera apenas produtos que não são Mão de Obra	
		If IsProdMod((cRetAlias)->D3_COD)
			(cRetAlias)->( dbSkip() )
			Loop
		EndIf	   
		
		cMsg := GetMsg(ID_MSGAMOVI) + (cRetAlias)->D3_OP + " Recno: " + AllTrim(Str((cRetAlias)->ID )) // Mensagem para LOG inicial de registro rejeitado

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
				aVldReg := BIXVldRegiao( 'SA1', 'HLR', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade(cAlias, aVldReg)
			Else
				aVldReg[1][6] := .F.
			EndIf
		Else
			aVldReg[1][6] := .F.
		EndIf 

		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C2_PRODUTO )
		BIXVldIntegridade(cAlias, aVldSB1)

		If aVldSB1[1][6] .AND. !Empty((cRetAlias)->C2_LOCAL)
			BIXVldIntegridade(cAlias, aVldSC2)
		Else
			AEval(aVldSC2, {|x,i| aVldSC2[i][6] := .F. })
		EndIf  			
		
		BIXCriaLog({aVldACV, aVldSC5, aVldSB1, aVldReg, aVldSC2}, cMsg) 
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
	
			(cAlias)->( dbAppend() )
				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSC5) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
				
			(cAlias)->HLR_MOEDA  := cMoeda  // Dimensão Moeda
			(cAlias)->HLR_ITMPAI := BIXDoPkOrigem({{"B1_COD", (cRetAlias)->C2_PRODUTO}}, "SB1") // Dimensão Item Pai
			(cAlias)->HLR_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

			//Dimensão Tipo Item
			IF !Empty((cRetAlias)->G1_COD)
				If (cRetAlias)->B1_TIPO == "MP"
					(cAlias)->HLR_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HLR_TIPITM := "2" // Fabricado
				EndIf
			Else
				(cAlias)->HLR_TIPITM := "1" // Comprado
			EndIf 

			// Dimensão Depósito
			If aVldSC2[1][6]
				(cAlias)->HLR_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cRetAlias)->C2_LOCAL}}, "SB2") 
			Else
				(cAlias)->HLR_DEPOSI := BIXDoPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf
							
			(cAlias)->HLR_PEDIDO := (cRetAlias)->C2_PEDIDO // Dimensão Numero do Pedido
			(cAlias)->HLR_SEQCIA := (cRetAlias)->C2_SEQUEN // Sequência da Ordem 
			(cAlias)->HLR_ORDEM  := (cRetAlias)->D3_OP     // Ordem de Produção
                          
			// Indicadores
			(cAlias)->HLR_DATA   := (cRetAlias)->D3_EMISSAO       // Data de Movimento do Item da Ordem
			(cAlias)->HLR_QCONSU := (cRetAlias)->D3_QUANT         // Qtde Consumida
			(cAlias)->HLR_QCSFMT := NUM_EMPTY                     // Qtde Consumida UN FM
			(cAlias)->HLR_QCSFCM := NUM_EMPTY                     // Qtde Consumida UN FC
			(cAlias)->HLR_VCONMP := (cRetAlias)->(FieldGet(FieldPos("D3_CUSTO" + cMoeda )))  // Vl Consumido Matéria Prima
		Next nInd
		(cRetAlias)->( dbSkip() )
	EndDo
	
	BIXLogMsgRej("BIXConsMatPrma", GetMsg(ID_MSGFINET))
	(cRetAlias)->(DbCloseArea())
	RestArea(prevAlias)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Criação da query do fluxo principal

@param cRetAlias Alias utilizado pela query
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   13/10/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	Local cSubstr   := If("SQL" $ TCGetDB(),"SUBSTRING","SUBSTR")	

	cQuery := "SELECT D3_COD, D3_OP, D3_EMISSAO, D3_QUANT, D3_CUSTO1, D3_CUSTO2, D3_CUSTO3, D3_CUSTO4, D3_CUSTO5, SD3.R_E_C_N_O_ ID, " + ; 
		"C2_LOCAL, C2_PEDIDO, C2_PRODUTO, C2_SEQUEN, " + ;
		"B1_COD, B1_TIPO, B1_GRUPO, " + ;
		"( SELECT MAX(G1_COD) FROM " + RetSqlName("SG1")+ " SG1 " + ;
			"WHERE G1_FILIAL = '" + xFilial("SG1") + "' " + ;
			"AND G1_COD = D3_COD  " + ;
			"AND SG1.D_E_L_E_T_ = ' ') G1_COD " + ;
		"FROM " + RetSqlName("SD3")+ " SD3 " + ;
		"INNER JOIN " + RetSqlName("SC2")+ " SC2 " + ;
			"ON C2_FILIAL = '" + xFilial("SC2") + "' " + ;
			"AND C2_NUM || C2_ITEM || C2_SEQUEN || C2_ITEMGRD = D3_OP " + ;
			"AND C2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ;
			"AND SC2.D_E_L_E_T_ = ' ' " + ;
		"INNER JOIN " + RetSqlName("SB1")+ " SB1 " + ;
		"ON B1_FILIAL = '" + xFilial("SB1") + "' " + ;
			"AND B1_COD = D3_COD " + ;
			"AND SB1.D_E_L_E_T_ = ' ' " + ;
		"WHERE D3_FILIAL = '" + xFilial("SD3") + "' " + ;
			"AND D3_ESTORNO <> 'S' " + ;
			"AND " + cSubstr + "(D3_CF, 1, 2) = 'RE' " + ;
			"AND D3_OP <> ' ' " + ;
			"AND SD3.D_E_L_E_T_ = ' ' " 

	cQuery := ChangeQuery(cQuery)
			
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "D3_EMISSAO", "D", 8, 0 )
Return NIL
