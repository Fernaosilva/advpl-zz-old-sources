#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpFatur
Extrator para a tabela fato Exportação - Faturamento do Projeto Extrator TOTVS B.I.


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
function BIXExpFatur(aParam)
	
	// processa a tabela de Exportação - Faturamento
	BIXExpFatur():BIXExpFatur(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpFatur
Extrator para a tabela fato Exportação - Faturamento do Projeto Extrator TOTVS B.I.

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
Class BIXExpFatur from BIXProcess
	
	method BIXExpFatur() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExpFatur
Extrator para a tabela fato Exportação - Faturamento do Projeto Extrator TOTVS B.I.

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
method BIXExpFatur(aParam) class BIXExpFatur
	Local aFKs := {}
		
	aAdd( aFKs, {"HQ2_FAMCOM"	, "ACU"} )
	aAdd( aFKs, {"HQ2_TRANSP"	, "SA4"} )
	aAdd( aFKs, {"HQ2_REPRES"	, "SA3"} )
	aAdd( aFKs, {"HQ2_ITEM"		, "SB1"} )
	aAdd( aFKs, {"HQ2_GRPEST"	, "SBM"} )
	aAdd( aFKs, {"HQ2_CONDPG"	, "SE4"} )
	aAdd( aFKs, {"HQ2_CLIENT"	, "SA1"} )
	aAdd( aFKs, {"HQ2_INCOTR"	, "SYJ"} )
	aAdd( aFKs, {"HQ2_REGCOM"	, "ACY"} )
	aAdd( aFKs, {"HQ2_NATOPR"   , "SF4"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HQ2_REGIAO", "CC2"} )
	EndIf
	aAdd( aFKs, {"HQ2_PRDUTO"	, LK_EMPTY})
	aAdd( aFKs, {"HQ2_CANALV"	, LK_EMPTY})
	aAdd( aFKs, {"HQ2_REFER"    , LK_EMPTY})
	aAdd( aFKs, {"HQ2_ITINER"   , LK_EMPTY})
	
	::BIXProcess(aParam, aFKs, "HQ2")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXExpFatur    
	Local aVldACV    := {}
	Local aVldSA1    := {}
	Local aVldSB1    := {} 
	Local aVldEEC    := {}
	Local aVldHQ2    := {}    
	Local aVldSYQ    := {}
	Local aVldReg	 := {}
	Local aExcessao  := {}
	Local aMoedas    := BIXGetMoeFato(::cTabStage)
	Local cMoeda     := ""      
	Local cMsg       := ""
	Local nInd       := 1          
	Local nVlrTmp    := 0
	Local cGRPCLI    := LK_EMPTY
	Local nTxMoeda	 := 0
	Local cQuery	 := ""
	Local lTxMoeda 	:= LoadTxMoeda() //Define a utilização da taxa negociada na conversão de moeda.
	Local lRepres	:= LoadRepres() //Define a utilização do representante pelo cadastro do cliente.
	
	Private cRetAlias := getNextAlias()  
	
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                 , ID_MSGFAMCO , {"ACU_COD"}            , .T. } ) // Dimensão Familia Comercial   	
	
	// Array contendo as informações de validação dos Lookups (Dependência do SYQ)
	aAdd(aVldSYQ, { "SX5" , 1 , {"'Y3'", "" }                       , ID_MSGVIATR , {"HQ2_VIATRA"} 	     , .T. } ) // Dimensão Via Transporte
	
	// Array contendo as informações de validação dos Lookups (Dependência do SA1)        
	aAdd(aVldSA1, { "SA1" , 1 , {"(cRetAlias)->D2_CLIENTE","(cRetAlias)->D2_LOJA"}  , ID_MSGCLIEN , {"A1_COD","A1_LOJA"}   , .T. } ) // Dimensão Cliente
	aAdd(aVldSA1, { "ACY" , 1 , {"SA1->A1_GRPVEN"}                  , ID_MSGREGCO , {"ACY_GRPVEN"}         , .T. } ) // Dimensão Região Comercial
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)  
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D2_COD"}                     , ID_MSGITEM  , {"B1_COD"}             , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->B1_GRUPO"}                   , ID_MSGGRUES , {"BM_GRUPO"}           , .T. } ) // Dimensão Grupo de Estoque  
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cRetAlias)->B1_TIPO"}             , ID_MSGFAMMA , {"HQ2_FAMMAT"}         , .T. } ) // Dimensão Família Material
	
	// Array contendo as informações de validação dos Lookups (Dependência do EEC)   
	aAdd(aVldEEC, { "SYJ" , 1 , {"EEC->EEC_INCOTE"}                 , ID_MSGINCOT , {"YJ_COD"}             , .T. } ) // Dimensão Incoterm   	
	aAdd(aVldEEC, { "SX5" , 1 , {"'YC'","EEC->EEC_STATUS"}          , ID_MSGSTEXP , {"HQ2_SITEXP"}         , .T. } ) // Dimensão Situação Exportação  
	
	// Array contendo as informações de validação dos Lookups (Fato)	              
	aAdd(aVldHQ2, { "SA4" , 1 , {"(cRetAlias)->F2_TRANSP"}					, ID_MSGTRANS , {"A4_COD"}             , .T. } ) // Dimensão Transportadora    
	aAdd(aVldHQ2, { "SE4" , 1 , {"(cRetAlias)->F2_COND"}                    , ID_MSGCONPG , {"E4_CODIGO"}          , .T. } ) // Dimensão Condição de Pagamento
	aAdd(aVldHQ2, { "SF4" , 1 , {"(cRetAlias)->D2_TES"}	            		, ID_MSGNATOPR, {"F4_CODIGO"}   	   , .T. } ) // Dimensão Natureza da Operação	
	If !lRepres
		aAdd(aVldHQ2, { "SA3" , 1 , {"(cRetAlias)->F2_VEND1"}, ID_MSGREPRE , {"A3_COD"}, .T. } ) // Dimensão Representante
	Else
		aAdd(aVldHQ2, { "SA3" , 1 , {"SA1->A1_VEND"}, ID_MSGREPRE , {"A3_COD"}, .T. } ) // Dimensão Representante
	EndIF 
	aAdd(aVldHQ2, { "SX5" , 1 , {"'13'","(cRetAlias)->D2_CF"}               , ID_MSGCFOP  , {"HQ2_CFOP"}           , .T. } ) // Dimensão CFOP
                
	// Array contendo excessões
	aAdd(aExcessao, { "SA1" , 1 , {"SA1->A1_REGIAO"}                , ID_MSGMICRE , {"HQ2_MICREG"}         , .T. } ) // Dimensão Microrregião

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SYA", 1, {"SA1->A1_PAIS"}, ID_MSGREGEO , {"YA_CODGI"}, .T. } ) // Dimensão Região 
	
	chkfile("SD2") // Itens de Venda da NF
	SD2->( dbSetOrder(5) ) // D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ

	chkfile("SF2")         // Cabeþalho das NF de Saida    
	SF2->( dbSetOrder(1) ) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
	
	chkfile("SB1")         // Produto (Item)
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD 
	
	chkfile("SA1")         // Cliente
	SA1->( dbSetOrder(1) ) // A1_FILIAL+A1_COD+A1_LOJA
	
	chkfile("ACV")         // Categoria x Grupo ou Produto
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO	

	chkfile("SC5") 
	SC5->( dbSetOrder(1) ) 
	
	chkfile("SC6") 
	SC6->( dbSetOrder(1) ) 
	
	chkfile("EEC") 
	EEC->( dbSetOrder(1) )
	
	BIXLogMsgRej("BIXExpFatur", GetMsg(ID_MSGINIEXTR) + " SD2." + CRLF)  

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While (cRetAlias)->(! EoF() ) 
	    cMsg := GetMsg(ID_MSGANEXF) + (cRetAlias)->D2_DOC + " Recno: " + AllTrim(Str((cRetAlias)->ID))
		
		aExcessao[1][6] := .T.
		aVldReg[1][6] := .T.
		cGRPCLI	:= LK_EMPTY
		nTxMoeda := 0

		//-------------------------------------------------------------------
		// No Mercado internacional, as tabelas SC5, SC7, SF1, SF2, SE1, 
		// SE5 e SE2 utilizam o campo ??_TXMOEDA (TAXA NEGOCIADA) que define
		// a taxa usada para a operação, caso seja ZERO deve ser considerada 
		// a cotação da moeda para o dia.
		//-------------------------------------------------------------------				
		If cPaisLoc != "BRA" .Or. lTxMoeda
			nTxMoeda := (cRetAlias)->F2_TXMOEDA
		EndIf  
	    
	 	//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------- 		      
	    If ( BIXVldIntegridade( cAlias, @aVldSA1, "SA1", xFilial("SA1") + (cRetAlias)->D2_CLIENTE + (cRetAlias)->D2_LOJA ) )
	   		cGRPCLI := BIXVldCbx( SA1->A1_TIPO, "A1_TIPO" )

	   		If Empty( SA1->A1_REGIAO ) // Validação da dimensão Microrregião.
				aExcessao[1][6] := .F. 
			EndIf

			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA1', 'HQ2', SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS )   
	   		BIXVldIntegridade(cAlias, aVldReg)
	   	Else
	   		aExcessao[1][6] := .F.
	   		aVldReg[1][6]	:= .F.
	    EndIf  
	    
	    BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->D2_COD ) 
		
		// Valida as depen+dencias caso encontre o registro principal, senão seta False
	 	If EEC->( MsSeek( xFilial("EEC") + (cRetAlias)->D2_PREEMB ))
	 		BIXVldIntegridade(cAlias, aVldEEC) 
	 		                   
	 		If SYQ->( MsSeek( xFilial("SYQ") + EEC->EEC_VIA ))                
	 		    // Validação de Via de Transporte necessita ser feita desta forma pois a função SubStr() seria
	 		    // macroexecutada e retornaria um valor numerico que não poderia ser adicionado na String de chave
	 		    // senão, geraria um erro de Type Mismatch.
	 			aVldSYQ[1][3][2] := "'"+ SubStr( SYQ->YQ_COD_DI , 1 , 1 ) +"'"
				BIXVldIntegridade(cAlias, @aVldSYQ) 
			Else
				AEval(aVldSYQ,{|x,i| aVldSYQ[i][6] := .F. })
			EndIf
		Else          
			AEval(aVldEEC,{|x,i| aVldEEC[i][6] := .F. })
		Endif        

		// Realiza validação de integridade referencial, das dimensões informadas no array aVldInt
		BIXVldIntegridade(cAlias, aVldHQ2)        

		BIXCriaLog({aVldHQ2, aVldSB1, aVldACV, aVldSA1, aVldReg, aVldEEC, aExcessao} , cMsg)
	
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSA1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldEEC) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSYQ) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldHQ2) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
					
			(cAlias)->HQ2_MOEDA	 := cMoeda  // Dimensão Moeda                   
			(cAlias)->HQ2_GRPCLI := cGRPCLI // Dimensão Grupo de Clientes
			
			// Dimensão Microrregião
			If aExcessao[1][6]
				(cAlias)->HQ2_MICREG := BIXDoPkOrigem({{"A1_COD", SA1->A1_REGIAO},{"A1_LOJA", ''}}, "SA1") 
			Else
				(cAlias)->HQ2_MICREG := BIXDoPkOrigem({{"A1_COD", LK_EMPTY},{"A1_LOJA", ''}}, "SA1")
			Endif	
			
			// Dimensão Natureza Exportação
			If Empty(EEC->EEC_TIPO)                                                   
				(cAlias)->HQ2_NATEXP := '1' 
			Else
				(cAlias)->HQ2_NATEXP := EEC->EEC_TIPO 
			EndIf     
			                              
			(cAlias)->HQ2_FORNTI := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"B","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"B","Y5_LOJAF")}}, "SA2") // Transportadora Internacional
			(cAlias)->HQ2_FORNAC := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"1","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"1","Y5_LOJAF")}}, "SA2") // Agente Carga
			(cAlias)->HQ2_FORNDP := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"6","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"6","Y5_LOJAF")}}, "SA2") // Despachante 
			(cAlias)->HQ2_FORNSG := BIXDoPkOrigem({{"A2_COD", AE100GetEmpr((cRetAlias)->D2_PREEMB,"A","Y5_FORNECE")},{"A2_LOJA", AE100GetEmpr((cRetAlias)->D2_PREEMB,"A","Y5_LOJAF")}}, "SA2") // Seguradora 
			
			// Indicadores				                                        	
			(cAlias)->HQ2_SEQINF := (cRetAlias)->D2_ITEM                                                       // Sequência do Item na Nota 
			(cAlias)->HQ2_SERNF  := (cRetAlias)->F2_SERIE                                                      // Série da Nota Fiscal 
			(cAlias)->HQ2_NUMNF  := (cRetAlias)->F2_DOC                                                        // Número da Nota Fiscal
			(cAlias)->HQ2_NPREXP := (cRetAlias)->D2_PREEMB                                                     // Número Processo Exportação 
			(cAlias)->HQ2_PEDIDO := (cRetAlias)->D2_PEDIDO                                                     // Número do Pedido de Venda 
			(cAlias)->HQ2_SEQIPE := (cRetAlias)->D2_ITEMPV                                                     // Sequência do Item no Pedido 
			(cAlias)->HQ2_DATA   := IIf(!Empty((cRetAlias)->F2_EMISSAO),(cRetAlias)->F2_EMISSAO,DATE_EMPTY)            // Data de Emissão da Nota 
			(cAlias)->HQ2_DTEXPP := IIf(!Empty(EEC->EEC_DTPROC),EEC->EEC_DTPROC,DATE_EMPTY)            // Data de Implantação da Exportação 
			(cAlias)->HQ2_DTEMBA := IIf(!Empty(EEC->EEC_DTEMBA),EEC->EEC_DTEMBA,DATE_EMPTY)            // Data de Embarque 
			(cAlias)->HQ2_QFATIT := (cRetAlias)->D2_QUANT                                                      // Qtde Faturada Item
			(cAlias)->HQ2_VLULIQ := BIXConvMoeda((cRetAlias)->D2_PRCVEN ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Unitário Líquido  
			(cAlias)->HQ2_VLUORI := BIXConvMoeda((cRetAlias)->D2_PRUNIT ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Unitário Original
			(cAlias)->HQ2_VLTOTP := BIXConvMoeda((cRetAlias)->D2_VALBRUT,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Total do Processo  
			(cAlias)->HQ2_VDESEX := BIXConvMoeda((cRetAlias)->D2_DESCON ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Desconto Exportação 
			(cAlias)->HQ2_VLLIQP := BIXConvMoeda((cRetAlias)->D2_TOTAL  ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda) // Vl Líquido do Processo  

			nVlrTmp := ( (cRetAlias)->D2_DESPESA + (cRetAlias)->D2_VALFRE + (cRetAlias)->D2_SEGURO )
			(cAlias)->HQ2_VDESPD := BIXConvMoeda(nVlrTmp ,(cRetAlias)->F2_MOEDA,cMoeda,(cRetAlias)->F2_EMISSAO, nTxMoeda)        // Vl Despesa Direta 
			
			If SC5->( dbSeek( xFilial("SC5") + (cRetAlias)->D2_PEDIDO ))
				(cAlias)->HQ2_QTPESL := CalcPeso( SC5->C5_PEDEXP , (cRetAlias)->D2_ITEMPV , (cRetAlias)->D2_QUANT)[1]  // Peso Líquido  
				(cAlias)->HQ2_QTPESB := CalcPeso( SC5->C5_PEDEXP , (cRetAlias)->D2_ITEMPV , (cRetAlias)->D2_QUANT)[2]  // Peso Bruto  
			Else                                                                                      
				(cAlias)->HQ2_QTPESL := NUM_EMPTY // Peso Líquido 
				(cAlias)->HQ2_QTPESB := NUM_EMPTY // Peso Bruto 
			EndIf
			
			(cAlias)->HQ2_VDESPI := NUM_EMPTY // Vl Despesa Indireta 
			(cAlias)->HQ2_VDSEXT := NUM_EMPTY // Vl Despesa Extra
		Next nInd	
		(cRetAlias)->( DbSkip() )   
	EndDo
	
	BIXLogMsgRej("BIXExpFatur",GetMsg(ID_MSGFINET) + " SD2.")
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
	
	cQuery := "SELECT D2_CLIENTE, D2_LOJA, D2_COD, D2_CF, D2_TES, D2_DOC, "
	cQuery += "   D2_SERIE, D2_PREEMB, D2_ITEM, D2_PEDIDO, D2_ITEMPV, "
	cQuery += "   D2_QUANT, D2_PRCVEN, D2_PRUNIT, D2_VALBRUT, D2_DESCON, "
	cQuery += "   D2_TOTAL, D2_DESPESA, D2_VALFRE, D2_SEGURO, SD2.R_E_C_N_O_ ID, "
	cQuery += "   F2_SERIE, F2_DOC, F2_EMISSAO, F2_MOEDA, F2_TRANSP, "
	cQuery += "   F2_COND, F2_VEND1, F2_TXMOEDA, "
	cQuery += "   B1_GRUPO, B1_TIPO " 
	cQuery += "FROM " + RetSQLName("SD2") + " SD2 "
	cQuery += "INNER JOIN " + RetSqlName("SF2") + " SF2 "
	cQuery += "ON F2_FILIAL = '" + xFilial("SF2") + "' "
	cQuery += "   AND F2_DOC = D2_DOC " 
	cQuery += "   AND F2_SERIE = D2_SERIE "
	cQuery += "   AND F2_CLIENTE = D2_CLIENTE "
	cQuery += "   AND F2_LOJA = D2_LOJA "
	cQuery += "   AND SF2.D_E_L_E_T_ = ' ' "
	cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 "
	cQuery += "ON B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery += "   AND B1_COD = D2_COD "
	cQuery += "   AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += "WHERE D2_FILIAL = '" + xFilial("SD2") + "' "
	cQuery += "   AND D2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " 
	cQuery += "   AND D2_PREEMB <> ' ' " 
	cQuery += "   AND SD2.D_E_L_E_T_ = ' ' " 
	cQuery += "ORDER BY D2_EMISSAO"  
	
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
	
	TcSetField( cRetAlias, "F2_EMISSAO", "D", 8, 0 )
Return NIL