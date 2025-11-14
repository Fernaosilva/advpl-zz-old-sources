#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpDespesa
Extrator para a tabela fato Exportação - Despesas do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXExpDespesa(aParam)
	
	// processa a tabela de Exportação - Despesas
	BIXExpDespesa():BIXExpDespesa(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpDespesa
Extrator para a tabela fato Exportação - Despesas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXExpDespesa from BIXProcess
	
	method BIXExpDespesa() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpDespesa
Extrator para a tabela fato Exportação - Despesas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   17/08/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXExpDespesa(aParam) class BIXExpDespesa
	Local aFKs := {}

	aAdd( aFKs, {"HQ3_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HQ3_INCOTR"	, "SYJ"} )
	aAdd( aFKs, {"HQ3_DESPES"	, "SYB"} )
	If AliasInDic("CC2")
		aAdd( aFKs, {"HQ3_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HQ3_PTOCTR"	, LK_EMPTY} )
	aAdd( aFKs, {"HQ3_ITINER"	, LK_EMPTY} )
	aAdd( aFKs, {"HQ3_CLDESP"	, LK_EMPTY} )
	aAdd( aFKs, {"HQ3_CONDPG"	, LK_EMPTY} )
	
	::BIXProcess(aParam, aFKs, "HQ3")
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   17/08/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXExpDespesa    
	Local aVldSA1  := {}
	Local aVldHQ3  := {}  
	Local aVldSYQ  := {}
	Local aVldReg  := {}
	Local aMoedas  := BIXGetMoeFato(::cTabStage)
	Local cMoeda   := ""      
	Local cMsg     := ""    
	Local nInd     := 1 
	Local cGRPCLI  := LK_EMPTY
	Local cQuery	 := ""
	
	Private cRetAlias := getNextAlias()  
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->EEC_IMPORT","(cRetAlias)->EEC_IMLOJA"} , ID_MSGCLIEN , {"A1_COD","A1_LOJA"}  , .T. } ) // Dimensão Cliente
	
	// Array contendo as informações de validação dos Lookups (Dependência do SYQ)
	aAdd(aVldSYQ, { "SX5" , 1 , {"'Y3'", "" }                         , ID_MSGVIATR , {"HQ3_VIATRA"} 	      , .T. } ) // Dimensão Via Transporte
	
	// Array contendo as informações de validação dos Lookups (Dependência do EEC)   
	aAdd(aVldHQ3, { "SYJ" , 1 , {"(cRetAlias)->EEC_INCOTE"}                   , ID_MSGINCOT , {"YJ_COD"}            , .T. } ) // Dimensão Incoterm   	
	aAdd(aVldHQ3, { "SX5" , 1 , {"'YC'","(cRetAlias)->EEC_STATUS"}            , ID_MSGSTEXP , {"HQ3_SITEXP"}        , .T. } ) // Dimensão Situação Exportação  
	aAdd(aVldHQ3, { "SYB" , 1 , {"(cRetAlias)->EET_DESPES"}                   , ID_MSGDESPE , {"YB_DESP"}           , .T. } ) // Dimensão Despesa

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SYA", 1, {"SA1->A1_PAIS"}, ID_MSGREGEO, {"YA_CODGI"}, .T. } ) // Dimensão Região  
	
	chkfile("EET") // Itens de Venda da NF
	EET->( dbSetOrder(1) ) // EET_FILIAL+EET_PEDIDO+EET_OCORRE
	
	chkfile("SA1") // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA
	
	chkfile("EEC") 
	EEC->( dbSetOrder(1) )
	
	BIXLogMsgRej("BIXExpDespesa", GetMsg(ID_MSGINIEXTR) + " EET." + CRLF)  

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While (cRetAlias)->(! EoF() ) 
	    cMsg := GetMsg(ID_MSGANEXD) + (cRetAlias)->EET_PEDIDO + " Recno: " + AllTrim(Str((cRetAlias)->ID))
		
		cGRPCLI	:= LK_EMPTY
		aVldReg[1][6] := .T.
				       
	 	//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 	
		If( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->EEC_IMPORT + (cRetAlias)->EEC_IMLOJA ) )
			cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )
			
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HQ3', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg)	
		Else
			aVldReg[1][6] := .F.
		EndIf 
		
		If SYQ->( dbSeek( xFilial("SYQ") + (cRetAlias)->EEC_VIA ))                
 		    // Validação de Via de Transporte necessita ser feita desta forma pois a função SubStr() seria
 		    // macroexecutada e retornaria um valor numerico que não poderia ser adicionado na String de chave
 		    // senão, geraria um erro de Type Mismatch.
 			aVldSYQ[1][3][2] := "'"+ SubStr( SYQ->YQ_COD_DI , 1 , 1 ) +"'"
			BIXVldIntegridade(cAlias, aVldSYQ) 
		Else
			AEval(aVldSYQ,{|x,i| aVldSYQ[i][6] := .F. })
		EndIf                        

		BIXVldIntegridade( cAlias, @aVldHQ3)   
		     
		BIXCriaLog({aVldSA1, aVldReg, aVldHQ3} , cMsg)
	
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSYQ) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHQ3) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
			(cAlias)->HQ3_MOEDA := cMoeda // Dimensão Moeda 
			
			// Dimensão Natureza Exportação
			If Empty((cRetAlias)->EEC_TIPO)                                                   
				(cAlias)->HQ3_NATEXP := '1' 
			Else
				(cAlias)->HQ3_NATEXP := (cRetAlias)->EEC_TIPO 
			EndIf   
			
			(cAlias)->HQ3_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
			(cAlias)->HQ3_FORNTI := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"B","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"B","Y5_LOJAF")}}, "SA2") // Transportadora Internacional
			(cAlias)->HQ3_FORNAC := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"1","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"1","Y5_LOJAF")}}, "SA2") // Agente Carga
			(cAlias)->HQ3_FORNDP := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"6","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"6","Y5_LOJAF")}}, "SA2") // Despachante 
			(cAlias)->HQ3_FORNSG := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"A","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->EET_PEDIDO,"A","Y5_LOJAF")}}, "SA2") // Seguradora 
			(cAlias)->HQ3_FORNDS := BIXDoPkOrigem({{"A2_COD", (cRetAlias)->EET_FORNEC},{"A2_LOJA", (cRetAlias)->EET_LOJAF}}, "SA2") // Fornecedor Despesa
			
			// Indicadores				
			(cAlias)->HQ3_NPREXP := (cRetAlias)->EET_PEDIDO                                                      // Número Processo Exportação  
			(cAlias)->HQ3_DATA   := IIf(!Empty((cRetAlias)->EEC_DTPROC),(cRetAlias)->EEC_DTPROC,DATE_EMPTY)              // Data de Implantação da Exportação
			(cAlias)->HQ3_DTEMBA := IIf(!Empty((cRetAlias)->EEC_DTEMBA),(cRetAlias)->EEC_DTEMBA,DATE_EMPTY)              // Data de Embarque 
			(cAlias)->HQ3_DTCBDP := IIf(!Empty((cRetAlias)->EET_DESADI),(cRetAlias)->EET_DESADI,DATE_EMPTY)              // Data de Cobrança da Despesa   
			(cAlias)->HQ3_VDESPD := BIXConvMoeda((cRetAlias)->EET_VALORR ,(cRetAlias)->EEC_MOEDA,cMoeda,(cRetAlias)->EEC_DTPROC) // Vl Despesa Direta 
			(cAlias)->HQ3_SEQPTO := NUM_EMPTY                                                            // Sequencia Ponto Controle
			(cAlias)->HQ3_VDESPI := NUM_EMPTY                                                            // Vl Despesa Indireta
			(cAlias)->HQ3_VTXFIN := NUM_EMPTY                                                            // Vl Taxa Financeira
			(cAlias)->HQ3_VDESDX := NUM_EMPTY                                                            // Vl Desconto Despesa
			(cAlias)->HQ3_DTPPTC := DATE_EMPTY                                                           // Data de Previsão Pto. Controle
			(cAlias)->HQ3_DTULPV := DATE_EMPTY                                                           // Data da Última Previsão
			(cAlias)->HQ3_DTEPTC := DATE_EMPTY                                                           // Data de Efetivação Pto. Controle
		Next nInd	
		(cRetAlias)->( DbSkip() )   
	EndDo
	
	BIXLogMsgRej("BIXExpDespesa",GetMsg(ID_MSGFINET) + " EET.")
	(cRetAlias)->( DBCloseArea() )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P11 
@since   03/06/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local cQuery 	:= ""
	
	cQuery := "SELECT EET_PEDIDO, EET_FORNEC, EET_LOJAF, "
	cQuery += "   EET_DESADI, EET_DESPES, EET_VALORR, EET.R_E_C_N_O_ ID, "
	cQuery += "   EEC_IMPORT, EEC_IMLOJA, EEC_VIA, EEC_TIPO, "
	cQuery += "   EEC_DTPROC, EEC_DTEMBA, EEC_MOEDA, "
	cQuery += "   EEC_INCOTE, EEC_STATUS "
	cQuery += "FROM " + RetSqlName("EET") + " EET "
	cQuery += "INNER JOIN " + RetSqlName("EEC") + " EEC "
	cQuery += "ON EEC_FILIAL = EET_FILIAL "
	cQuery += "   AND EEC_PREEMB = EET_PEDIDO "
	cQuery += "   AND EEC_DTPROC BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "   AND EEC.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE EET_FILIAL = '" + xFilial("EET") + "' "
	cQuery += "   AND EET_OCORRE = 'Q' 
	cQuery += "   AND EET.D_E_L_E_T_ = ' '"  
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)       	
	
	TcSetField( cRetAlias, "EET_DESADI", "D", 8, 0 )
	TcSetField( cRetAlias, "EEC_DTPROC", "D", 8, 0 )
	TcSetField( cRetAlias, "EEC_DTEMBA", "D", 8, 0 )
Return NIL	