#include "BIXDefs.ch"

Static cAliasSC9 := RetSqlName("SC9")
Static cAliasSC5 := RetSqlName("SC5")
Static cAliasSC6 := RetSqlName("SC6")
Static cFilSC9 := xFilial("SC9")
Static cFilSC5 := xFilial("SC5")
Static cFilSC6 := xFilial("SC6")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCotasVendas
Extrator para a tabela fato Cotas de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   02/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXCotasVendas(aParam)
	
	// processa a tabela de Cotas de Vendas
	BIXCotasVendas():BIXCotasVendas(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCotasVendas
Classe do extrator para a tabela fato Cotas de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   02/09/2010
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCotasVendas from BIXProcess
	
	method BIXCotasVendas() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCotasVendas
Construtor do extrator para a tabela fato Cotas de Vendas do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   02/09/2010                                                               
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada                   
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCotasVendas(aParam) class BIXCotasVendas
	Local aFKs := {}
	
	aAdd( aFKs, {"HL5_REPRES", "SA3"    } )
	aAdd( aFKs, {"HL5_FAMCOM", "ACU"    } )
	aAdd( aFKs, {"HL5_GRPEST", "SBM"    } )
	aAdd( aFKs, {"HL5_ITEM"  , "SB1"    } )
	aAdd( aFKs, {"HL5_REGIAO", LK_EMPTY } )
	aAdd( aFKs, {"HL5_PRDUTO", LK_EMPTY } )
	aAdd( aFKs, {"HL5_GRPCLI", LK_EMPTY } )
	aAdd( aFKs, {"HL5_CLIENT", LK_EMPTY } )
	aAdd( aFKs, {"HL5_REFER" , LK_EMPTY } )
	aAdd( aFKs, {"HL5_CANALV", LK_EMPTY } )
	aAdd( aFKs, {"HL5_REGCOM", LK_EMPTY } )
	aAdd( aFKs, {"HL5_MICREG", LK_EMPTY } )
		
	::BIXProcess(aParam, aFKs, "HL5")

return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11                                               
@since   02/09/2010
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCotasVendas
	Local aVldHL5    := {}
	Local aMoedas    := BIXGetMoeFato(::cTabStage)
	Local cMoeda     := "" 
	Local cMsg       := ""
	Local nInd       := 1  
	Local nVCotRp    := 0
	Local nVCotRf    := 0    
	
	Private cRetAlias := GetNextAlias()
	                                                                                                                      
	// Array contendo as informações de validação dos Lookups (Fato)
	aAdd(aVldHL5, { "SA3" , 1 , {"(cRetAlias)->CT_VEND"}        , ID_MSGREPRE , {"A3_COD"}     	, .T. } ) // Dimensão Representante
	aAdd(aVldHL5, { "SB1" , 1 , {"(cRetAlias)->CT_PRODUTO"}	    , ID_MSGITEM  , {"B1_COD"}      , .T. } ) // Dimensão Item
	aAdd(aVldHL5, { "ACU" , 1 , {"(cRetAlias)->CT_CATEGO"}      , ID_MSGFAMCO , {"ACU_COD"}     , .T. } ) // Dimensão Familia Comercial
	aAdd(aVldHL5, { "SX5" , 1 , {"'02'","(cRetAlias)->CT_TIPO"} , ID_MSGFAMMA , {"HL5_FAMMAT"}	, .T. } ) // Dimensão Família Material
	aAdd(aVldHL5, { "SBM" , 1 , {"(cRetAlias)->CT_GRUPO"}       , ID_MSGGRUES , {"BM_GRUPO"  }	, .T. } ) // Dimensão Grupo de Estoque  
	
	ChkFile("SCT")
	SCT->( DbSetOrder(2) ) // CT_FILIAL+DTOS(CT_DATA)

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	
	BIXLogMsgRej("BIXCotasVendas",GetMsg(ID_MSGINIEXTR) + "SCT." + CRLF)
	
	While (cRetAlias)->(! EoF() )
		cMsg := GetMsg(ID_MSGANCTV) + (cRetAlias)->CT_DOC                                                                      	
			
		// Realiza validação de integridade referencial, das dimensões informadas no array aVldInt
		BIXVldIntegridade(cAlias, @aVldHL5)
		BIXCriaLog({aVldHL5} , cMsg)	
			
		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd]

			(cAlias)->( dbAppend() )
			
			BIXGravaLookUp(cAlias, aVldHL5) // Grava Lookup da fato				

			(cAlias)->HL5_MOEDA  := cMoeda  // Dimensão Moeda
							
			// Indicadores
			(cAlias)->HL5_QUOTID := (cRetAlias)->CT_DOC + (cRetAlias)->CT_SEQUEN                      // Identificador da Quota
			(cAlias)->HL5_DATA   := IIf(!Empty((cRetAlias)->CT_DATA),(cRetAlias)->CT_DATA,DATE_EMPTY) // Data da Cota de Venda
			(cAlias)->HL5_VCOTAP := (cRetAlias)->CT_QUANT                                     // Cotas Previstas    
			(cAlias)->HL5_VCOTCP := NUM_EMPTY                                         // Cotas Canceladas Pedidas 
			(cAlias)->HL5_VCOTCF := NUM_EMPTY                                         // Cotas Canceladas Faturadas
			(cAlias)->HL5_VCOREP := NUM_EMPTY                                         // Cotas Reprovadas
			
			nVCotRp := FtPdVendas(2, (cRetAlias)->CT_VEND, (cRetAlias)->CT_DATA, (cRetAlias)->CT_DATA, (cRetAlias)->CT_TIPO, ;
							(cRetAlias)->CT_GRUPO, (cRetAlias)->CT_PRODUTO, 1, "", "", "") 
			
			nVCotRf := FtNfVendas(2, (cRetAlias)->CT_VEND, (cRetAlias)->CT_DATA, (cRetAlias)->CT_DATA, "", (cRetAlias)->CT_TIPO, ;
							(cRetAlias)->CT_GRUPO, (cRetAlias)->CT_PRODUTO, 1, "", "", "", "")
			
			nVlrTmp := (cRetAlias)->CT_VALOR / (cRetAlias)->CT_QUANT
			
			(cAlias)->HL5_VCOTRP := BIXConvMoeda(nVCotRp , 1             , cMoeda , (cRetAlias)->CT_DATA ) 	// Cotas Realizadas Pedidas 
			(cAlias)->HL5_VCOTRF := BIXConvMoeda(nVCotRf , 1             , cMoeda , (cRetAlias)->CT_DATA ) 	// Cotas Realizadas Faturadas 
			(cAlias)->HL5_VPRCMP := BIXConvMoeda(nVlrTmp , (cRetAlias)->CT_MOEDA , cMoeda , (cRetAlias)->CT_DATA )  // Vl Preço Médio Previsto
			(cAlias)->HL5_VCOSUS := BIXCotSusp( (cRetAlias)->CT_PRODUTO , (cRetAlias)->CT_DATA , (cRetAlias)->CT_VEND )     // Cotas Suspensas
		Next nInd	
		(cRetAlias)->( DbSkip() )		   			
	EndDo

	BIXLogMsgRej("BIXCotasVendas", GetMsg(ID_MSGFICTV))
	(cRetAlias)->(DbCloseArea())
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
	Local cQuery := ""

	cQuery := "SELECT CT_DOC, CT_SEQUEN, CT_DATA, CT_QUANT, CT_VEND, "
	cQuery += "   CT_TIPO, CT_GRUPO, CT_PRODUTO, CT_CATEGO, CT_VALOR, CT_MOEDA "
	cQuery += "FROM " + RetSqlName("SCT") + " SCT "
	cQuery += "WHERE CT_FILIAL = '" + xFilial("SCT") + "'
	cQuery += "   AND CT_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'
	cQuery += "   AND D_E_L_E_T_ = ' '"
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cQuery := ChangeQuery( cQuery )
	
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cQuery ), cRetAlias, .T., .F. )

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cRetAlias, "CT_DATA", "D", 8, 0 )
Return Nil

Function BIXCotSusp( cProduto , dDataLib , cVendedor )
	Local cQuery    := ""       
	Local aArea     := GetArea()
	Local cAliasTMP := "BIXCOTSUSPAUX"
	Local nValor    := 0

	cQuery := "SELECT SUM(C6_QTDVEN - C6_QTDEMP - C6_QTDENT) VAL_TOT "
	cQuery += "FROM " + cAliasSC9 + " SC9 "
	cQuery += "INNER JOIN " + cAliasSC5 + " SC5 "
	cQuery += "ON (SC5.C5_FILIAL = '" + cFilSC5 + "' AND "
	cQuery += "   SC5.C5_NUM = SC9.C9_PEDIDO AND "
	cQuery += "   SC5.C5_VEND1 = '" + cVendedor + "' AND "
	cQuery += "   SC5.D_E_L_E_T_ = ' ' ) "
	cQuery += "INNER JOIN " + cAliasSC6 + " SC6 
	cQuery += "ON (SC6.C6_FILIAL = '" + cFilSC6 + "' AND "
	cQuery += "   SC6.C6_NUM = SC9.C9_PEDIDO AND "
	cQuery += "   SC6.C6_ITEM = SC9.C9_ITEM AND "
	cQuery += "   SC6.C6_PRODUTO = '" + cProduto + "' AND "
	cQuery += "   SC6.D_E_L_E_T_ = ' ') "
	cQuery += "WHERE SC9.C9_FILIAL = '" + cFilSC9 + "' AND "
	cQuery += "   SC9.C9_DATALIB = '" + DtoS(dDataLib) + "' AND "
	cQuery += "   ( (SC9.C9_BLCRED IS NOT NULL AND SC9.C9_BLCRED NOT IN ('09','10','ZZ')) OR "
	cQuery += "   (SC9.C9_BLEST  IS NOT NULL AND SC9.C9_BLEST  NOT IN ('09','10','ZZ')) OR "
	cQuery += "   (SC9.C9_BLWMS  IS NOT NULL AND SC9.C9_BLWMS  IN ('05','04','03', '02', '01')) "

	If SC9->(FieldPos("C9_BLTMS")) > 0
		cQuery += " OR SC9.C9_BLTMS <> '' " 
	EndIf
	
	cQuery += " ) AND SC9.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cAliasTMP, .T., .T.)      

	nValor := (cAliasTMP)->VAL_TOT
	
	(cAliasTMP)->(dbCloseArea())
	RestArea(aArea)
Return nValor