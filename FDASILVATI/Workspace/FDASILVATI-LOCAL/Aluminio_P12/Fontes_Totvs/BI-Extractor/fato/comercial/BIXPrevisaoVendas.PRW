#include "BIXDefs.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevisaoVendas
Extrator para a tabela fato Previsão de Vendas do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXPrevisaoVendas(aParam)
	
	// processa a tabela de Previsão de Vendas
	BIXPrevisaoVendas():BIXPrevisaoVendas(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevisaoVendas
Classe do extrator para a tabela fato Previsão de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXPrevisaoVendas from BIXProcess
	
	method BIXPrevisaoVendas() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrevisaoVendas
Construtor do extrator para a tabela fato Previsão de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   01/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXPrevisaoVendas(aParam) class BIXPrevisaoVendas
	Local aFKs := {}
   
	aAdd( aFKs, {"HL1_FAMCOM"	, "ACU"    } )
	aAdd( aFKs, {"HL1_ITEM"		, "SB1"    } )
	aAdd( aFKs, {"HL1_GRPEST"	, "SBM"    } )
	aAdd( aFKs, {"HL1_MICREG"	, LK_EMPTY } )
	aAdd( aFKs, {"HL1_GRPCLI"	, LK_EMPTY } )
	aAdd( aFKs, {"HL1_REPRES"	, LK_EMPTY } )
	aAdd( aFKs, {"HL1_PRDUTO"	, LK_EMPTY } )
	aAdd( aFKs, {"HL1_REFER"	, LK_EMPTY } )
	aAdd( aFKs, {"HL1_REGCOM"	, LK_EMPTY } )
	
	::BIXProcess(aParam, aFKs, "HL1")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPrevisaoVendas
	Local aPrevAlias := GetArea()  
	Local aVldACV    := {}
	Local aVldSB1    := {}
	Local aMoedas    := BIXGetMoeFato(::cTabStage)
	Local cMoeda     := ""
	Local cMsg       := "" 
	Local nInd       := 1   
	
	Private cRetAlias := getNextAlias()  
		
	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}     , ID_MSGFAMCO , {"ACU_COD"   } 	, .T. } ) // Dimensão Familia Comercial 
	                          
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->C4_PRODUTO"}     , ID_MSGITEM  , {"B1_COD"    }	, .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"} , ID_MSGFAMMA , {"HL1_FAMMAT"}	, .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}       , ID_MSGGRUES , {"BM_GRUPO"  }	, .T. } ) // Dimensão Grupo de Estoque      

	ChkFile("SC4")
	SC4->( dbSetOrder(1) ) // Filial + ...   

	ChkFile("ACV") // Categoria x Grupo ou Produto
	ACV->( dbSetOrder(5) ) // ACV_FILIAL+ACV_CODPRO+ACV_CATEGO    
	
	ChkFile("SB1") // Produtos
	SB1->( dbSetOrder(1) ) // B1_FILIAL+B1_COD
	
	BIXLogMsgRej("BIXPrevisaoVendas", GetMsg(ID_MSGINIEXTR) + " SC4." + CRLF) 
	
	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	While ! ( cRetAlias )->( Eof() )   	  
		cMsg := GetMsg(ID_MSGANPRV) + (cRetAlias)->C4_DOC + " Recno: " + AllTrim(Str((cRetAlias)->ID)) 
		
  		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//------------------------------------------------------------------		    
		BIXVldIntegridade( cAlias, @aVldACV, "ACV",  xFilial("ACV") + (cRetAlias)->C4_PRODUTO ) 
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1",  xFilial("SB1") + (cRetAlias)->C4_PRODUTO ) 

		BIXCriaLog({aVldACV, aVldSB1} , cMsg)
		
		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd]
			
			(cAlias)->( dbAppend() )
		
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			
			(cAlias)->HL1_MOEDA	:= cMoeda     // Dimensão Moeda 			 

			// Indicadores   			
			(cAlias)->HL1_QPREVI  := (cRetAlias)->C4_QUANT 	                                   // Qtde Prevista
			(cAlias)->HL1_DATA    := IIf(!Empty((cRetAlias)->C4_DATA),(cRetAlias)->C4_DATA,DATE_EMPTY) // Data de Previsão da Venda
			(cAlias)->HL1_QPREFM  := NUM_EMPTY                                         // Qtde Prevista Família Material
			(cAlias)->HL1_QPREFC  := NUM_EMPTY                                         // Qtde Prevista Família Comercial   
			(cAlias)->HL1_NUMPRV  := DESC_EMPTY                                        // Número da Previsão 
			(cAlias)->HL1_VPREVI  := BIXConvMoeda((cRetAlias)->C4_VALOR,1,cMoeda,(cRetAlias)->C4_DATA) // Vl Previsão 
		Next nInd
			
		(cRetAlias)->( dbSkip() )     
	EndDo 
	
	BIXLogMsgRej("BIXPrevisaoVendas",GetMsg(ID_MSGFINET) + " SC4.")
	RestArea(aPrevAlias)  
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
	
	cQuery := "SELECT C4_PRODUTO, C4_DOC, C4_QUANT, C4_DATA, C4_VALOR, R_E_C_N_O_ ID " 
	cQuery += "FROM " + RetSQLName("SC4") + " SC4 "
	cQuery += "WHERE C4_FILIAL = '" + xFilial("SC4") + "' "
	cQuery += "   AND C4_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "

	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
	
	TcSetField( cRetAlias, "C4_DATA", "D", 8, 0 )   
Return NIL