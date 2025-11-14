#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRealProducao
Extrator para a tabela fato Produção - Realizada Extrator TOTVS B.I. 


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
function BIXRealProducao(aParam)
		
	// processa a tabela de Custo por Item
	BIXRealProducao():BIXRealProducao(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRealProducao
Classe do extrator para a tabela fato Produção - Realizada Extrator TOTVS B.I.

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
Class BIXRealProducao from BIXProcess
	
	method BIXRealProducao() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRealProducao
Construtor do extrator para a tabela fato Produção - Realizada Extrator TOTVS B.I.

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
method BIXRealProducao(aParam) class BIXRealProducao
	Local aFKs := {}
	
	aAdd( aFKs, {"HKW_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HKW_ITEM"		, "SB1"})
	aAdd( aFKs, {"HKW_CLIENT"	, "SA1"})
	aAdd( aFKs, {"HKW_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HKW_UNITEM"	, "SAH"})
	aAdd( aFKs, {"HKW_FAMMAT"	, "SX5"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKW_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HKW_REGIAO", "SX5"} )	
	EndIf
	aAdd( aFKs, {"HKW_PLANEJ"	, LK_EMPTY})
	aAdd( aFKs, {"HKW_LINHAP"	, LK_EMPTY})
	aAdd( aFKs, {"HKW_REFER"	, LK_EMPTY})	  

	::BIXProcess(aParam, aFKs, "HKW")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRealProducao
	Local aVldSC2    := {}
	Local aVldACV    := {}
	Local aVldSA1    := {}
	Local aVldSB1    := {}
	Local aVldReg	 := {}
	Local aMoedas    := BIXGetMxF(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda     := ""
	Local cMsg       := ""
	Local nMoeda     := 1
	Local cGRPCLI    := LK_EMPTY

	Private cRetAlias := getNextAlias()  
	Private cAuxAlias := getNextAlias()  

	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldSC2, { "SB2" , 2 , {"(cRetAlias)->C2_LOCAL"}, "HJD" , {"HKW_DEPOSI"}, .T. } ) // Dimensão Depósito
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}, "HG1" , {"ACU_COD"}, .T. } ) // Dimensão Familia Comercial		
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)
	aAdd(aVldSA1, { "SA1" , 1 , {"SC5->C5_CLIENTE","SC5->C5_LOJACLI"} , "HJ7" , {"A1_COD","A1_LOJA"} , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D3_COD"}     , "HJ8" , {"B1_COD"}	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cRetAlias)->B1_TIPO"}	, "HG2" , {"HKW_FAMMAT"}, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->B1_GRUPO"}	, "HG3" , {"BM_GRUPO"}  , .T. } ) // Dimensão Grupo de Estoque	
	aAdd(aVldSB1, { "SAH" , 1 , {"(cRetAlias)->D3_UM"}      , "HHW" , {"AH_UNIMED"} , .T. } ) // Dimensão Unid. Medida Item	

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "SA1->A1_EST"}, "HJB", {"HKW_REGIAO"}, .T. } ) // Dimensão Região		

	dbSelectArea("SA1")
	SA1->( dbSetOrder(1) ) // A1_FILIAL + A1_COD + A1_LOJA

	dbSelectArea("SC5")
	SC5->( dbSetOrder(1) ) // Filial + C5_NUM

 	BIXMainFlow( cRetAlias, cDataDe, cDataAte )	
     
	While (cRetAlias)->(! Eof() )
		cGRPCLI := LK_EMPTY
		aVldReg[1][6] := .T.	
					
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------
		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C2_PRODUTO)

		If SC5->( MsSeek(xFilial("SC5") + (cRetAlias)->C2_PEDIDO ))	 
			If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1",xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ) )			 

				cGRPCLI := BIXVldCombo( SA1->A1_TIPO, "A1_TIPO" )
	
				//-------------------------------------------------------------------
				// Valida o relacionamento com a região geográfica.  
				//-------------------------------------------------------------------
				aVldReg := BIXVldRegGeo( 'SA1', 'HKW', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
				BIXVldIntegridade( cAlias, @aVldReg )
			Else
				aVldReg[1][6] := .F.
			EndIf
		Else
			aVldReg[1][6] := .F.
		EndIf 	
		
		BIXVldIntegridade( cAlias, @aVldSB1 )
		
		If aVldSB1[1][6] .AND. !Empty((cRetAlias)->C2_LOCAL)
			BIXVldIntegridade(cAlias, aVldSC2)
		Else
			AEval(aVldSC2, {|x,i| aVldSC2[i][6] := .F. })
		EndIf 
		
		For nMoeda := 1 To Len(aMoedas)
			cMoeda := aMoedas[nMoeda][1]

			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

			(cAlias)->HKW_MOEDA  := aMoedas[nMoeda][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado
			(cAlias)->HKW_GRPCLI := cGRPCLI // Dimensão Grupo de Cliente

			//Dimensão Tipo Produção
			If (cRetAlias)->C2_TPOP == "F" .Or. (cRetAlias)->C2_TPOP == "P"
				(cAlias)->HKW_TIPPRD := (cRetAlias)->C2_TPOP
			Else
				(cAlias)->HKW_TIPPRD := LK_EMPTY
			EndIf
				
			//Dimensão Tipo Item
			If !Empty((cRetAlias)->G1_COD)
				If (cRetAlias)->B1_TIPO == "MP"
					(cAlias)->HKW_TIPITM := "3" // Matéria Prima
				Else
					(cAlias)->HKW_TIPITM := "2" // Fabricado
				EndIf
			Else
				(cAlias)->HKW_TIPITM := "1" // Comprado
			EndIf

			// Dimensão Depósito
			If aVldSC2[1][6]
				(cAlias)->HKW_DEPOSI := BIXBEPkOrigem({{"B2_COD", ''},{"B2_LOCAL", (cRetAlias)->C2_LOCAL}}, "SB2") 
			Else
				(cAlias)->HKW_DEPOSI := BIXBEPkOrigem({{"B2_COD", ''},{"B2_LOCAL", LK_EMPTY}}, "SB2")
			EndIf

			(cAlias)->HKW_PRIORI := (cRetAlias)->C2_PRIOR                                 // Prioridade da Ordem
			(cAlias)->HKW_SEQCIA := (cRetAlias)->C2_SEQUEN                                // Sequência da Ordem
			(cAlias)->HKW_PEDIDO := (cRetAlias)->C2_PEDIDO                                // Número do Pedido
			(cAlias)->HKW_ORDEM  := (cRetAlias)->( C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD )  // Numero da Ordem
			
			// Indicadores
			(cAlias)->HKW_QRELET := BIXVldValor((cRetAlias)->C2_DATRF, (cRetAlias)->C2_EMISSAO, 3) // Real Lead Time
			(cAlias)->HKW_DATA   := (cRetAlias)->D3_EMISSAO                                // Data de Movimento do Item da Ordem
			(cAlias)->HKW_QPRODU := (cRetAlias)->D3_QUANT                                  // Qtde Produzida
			(cAlias)->HKW_QREFUG := (cRetAlias)->D3_PERDA                                  // Qtde Refugada
			(cAlias)->HKW_QORDPD := 1                                              // Qtde Ordem Produzida
			(cAlias)->HKW_QPRFMT := NUM_EMPTY                                      // Qtde Produzida UN FM
			(cAlias)->HKW_QREFMT := NUM_EMPTY                                      // Qtde Refugada UN FM      
			(cAlias)->HKW_QPRFCM := NUM_EMPTY                                      // Qtde Produzida UN FC     
			(cAlias)->HKW_QREFCM := NUM_EMPTY                                      // Qtde Refugada UN FC
			(cAlias)->HKW_VCSGGF := NUM_EMPTY                                      // Vl Custo GGF Produção
			(cAlias)->HKW_VCSPRD := &("(cRetAlias)->D3_CUSTO" + cMoeda)                    // Vl Custo Produção

		 	BIXSubFlow( cAuxAlias, (cRetAlias)->D3_OP )	
			
			While (cAuxAlias)->( !Eof() ) 
				If IsProdMod((cAuxAlias)->D3_COD)
					(cAlias)->HKW_VCSMOB += &("(cAuxAlias)->D3_CUSTO" + cMoeda) // Vl Custo MOB Produção
				Else                     
					(cAlias)->HKW_VCSMAT += &("(cAuxAlias)->D3_CUSTO" + cMoeda) // Vl Custo Material Produção
				EndIf
				(cAuxAlias)->( dbSkip() )
			EndDo
			(cAuxAlias)->(DbCloseArea())

			
            	// Vl Custo Produção Refugada
			If ((cRetAlias)->D3_QUANT + (cRetAlias)->D3_PERDA) > 0
				(cAlias)->HKW_VCSRFG :=  (&("(cRetAlias)->D3_CUSTO" + cMoeda) / ((cRetAlias)->D3_QUANT+(cRetAlias)->D3_PERDA)) * (cRetAlias)->D3_PERDA 
			Else
				(cAlias)->HKW_VCSRFG := 0
			EndIf
		Next nMoeda
		(cRetAlias)->( dbSkip() )
	EndDo     
	
	(cRetAlias)->(DbCloseArea())

	//-------------------------------------------------------------------
	// Mata as variáveis do tipo array para diminuir o consumo de memória 
	//-------------------------------------------------------------------  		  
	aSize(aVldSC2, 0)
	aSize(aVldACV, 0)
	aSize(aVldSA1, 0)
	aSize(aVldSB1, 0)
	aSize(aVldReg, 0)
	aSize(aMoedas, 0)
	aVldSC2  := Nil
	aVldACV  := Nil
	aVldSA1  := Nil
	aVldSB1  := Nil
	aVldReg	 := Nil
	aMoedas  := Nil
	
	RestArea(prevAlias)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Criação da query do fluxo principal

@param cRetAlias Alias utilizado pela query
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P12 
@since   04/08/2015
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""

	cQuery := "SELECT D3_OP, D3_COD, D3_EMISSAO, D3_QUANT, D3_PERDA, D3_CUSTO1, D3_CUSTO2, " + ;
			"D3_CUSTO3, D3_CUSTO4, D3_CUSTO5, D3_CF, D3_UM, SD3.R_E_C_N_O_ ID, " + ;
			"C2_NUM, C2_ITEM, C2_SEQUEN, C2_ITEMGRD, C2_DATRF, C2_EMISSAO, C2_LOCAL, " + ;
			"C2_PRODUTO, C2_PEDIDO, C2_TPOP, C2_PRIOR, C2_SEQUEN, " + ;  
			"B1_COD, B1_TIPO, B1_GRUPO, " + ;
			"(SELECT MAX(G1_COD) " + ;
				"FROM " + RetSqlName("SG1")+ " SG1 " + ;			
				"WHERE G1_FILIAL = '" + xFilial("SG1") + "' " + ; 
				"AND G1_COD = D3_COD " + ;
				"AND SG1.D_E_L_E_T_ = ' ') G1_COD " + ;
			"FROM " + RetSqlName("SD3")+ " SD3 " + ;
			"INNER JOIN " + RetSqlName("SC2") + " SC2 " + ;
			"ON C2_FILIAL = '" + xFilial("SC2") + "' " + ;
				"AND C2_NUM || C2_ITEM || C2_SEQUEN || C2_ITEMGRD = D3_OP " + ;
				"AND C2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ;
				"AND SC2.D_E_L_E_T_= ' ' " + ;
			"INNER JOIN " + RetSqlName("SB1") + " SB1 " + ;
			"ON B1_FILIAL = '" + xFilial("SB1") + "' " + ;
				"AND B1_COD = D3_COD " + ;
				"AND SB1.D_E_L_E_T_ = ' ' " + ;
			"WHERE D3_FILIAL = '" + xFilial("SD3") + "' " + ;
				"AND D3_ESTORNO <> 'S' " + ;
				"AND D3_CF IN ('PR0', 'PR1') " + ;
				"AND SD3.D_E_L_E_T_ = ' ' " + ;
			"ORDER BY D3_FILIAL, D3_OP, D3_COD, D3_LOCAL"
		
	cQuery := ChangeQuery(cQuery)
			
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "D3_EMISSAO", "D", 8, 0 )
	TcSetField( cRetAlias, "C2_EMISSAO", "D", 8, 0 ) 	 		
	TcSetField( cRetAlias, "C2_DATRF", "D", 8, 0 )
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSubFlow
Criação da query do fluxo auxiliar

@param cAuxAlias 	Alias utilizado pela query
@param cNumOP 		Número da OP a ser pesquisada 

@author  Marcia Junko
@version P12
@since   04/08/2015
/*/
//-------------------------------------------------------------------
Static Function BIXSubFlow( cAuxAlias, cNumOP )
	Local cQuery 	:= ""
	Local cSubstr   := If("SQL" $ TCGetDB(),"SUBSTRING","SUBSTR")	

	cQuery := "SELECT D3_COD, SUM(D3_CUSTO1) D3_CUSTO1, SUM(D3_CUSTO2) D3_CUSTO2, SUM(D3_CUSTO3) D3_CUSTO3, " + ;
				"SUM(D3_CUSTO4) D3_CUSTO4, SUM(D3_CUSTO5) D3_CUSTO5 " + ;
			"FROM " + RetSqlName("SD3")+ " SD3 " + ;
			"WHERE D3_FILIAL = '" + xFilial("SD3") + "' " + ;
				"AND D3_OP = '" + cNumOP + "' " + ;
				"AND " + cSubstr + "(D3_CF, 1,2) = 'RE' " + ;
				"AND SD3.D_E_L_E_T_ = ' ' " + ;
			"GROUP BY D3_COD"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAuxAlias, .T., .T.)       	

Return NIL

