#include "BIXDefs.ch" 
#include "bixfatos.ch"

Static cAliasSC2 	:= RetSqlName("SC2")
Static cAliasSD3 	:= RetSqlName("SD3")
Static cAliasSB1 	:= RetSqlName("SB1")
Static cAliasSH6 	:= RetSqlName("SH6")
Static cFilSC2		:= xFilial("SC2")
Static cFilSD3		:= xFilial("SD3")
Static cFilSB1		:= xFilial("SB1")
Static cFilSH6		:= xFilial("SH6")

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstOper
Extrator para a tabela fato Custo por Operação - Consumida Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   14/03/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------
function BIXCstOper(aParam)
		
	// processa a tabela de Custo por Operação
	BIXCstOper():BIXCstOper(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstOper
Extrator para a tabela fato Custo por Operação - Consumida Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   14/03/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCstOper from BIXProcess
	
	method BIXCstOper() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCstOper
Extrator para a tabela fato Custo por Operação - Consumida Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   14/03/2012
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCstOper(aParam) class BIXCstOper  
	Local aParms := {}
	Local aFKs   := {}
	
	aAdd( aFKs, {"HQB_CCUSTO"	, "CTT"})
	aAdd( aFKs, {"HQB_ITEM"		, "SB1"})
	aAdd( aFKs, {"HQB_FAMCOM"	, "ACU"})
	aAdd( aFKs, {"HQB_GRPEST"	, "SBM"})
	aAdd( aFKs, {"HQB_OPERA"	, "SG2"})
	aAdd( aFKs, {"HQB_LINHAP"	, LK_EMPTY})
	aAdd( aFKs, {"HQB_PLCCST"	, LK_EMPTY})

	//Permitir somente periodos mensais
	aParms := ::BIXVldMonth(aParam, STR0004 + "(HQB)") // "Custo por Operação "

	::BIXProcess(aParms, aFKs, "HQB")
	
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCstOper
	Local aVldACV    := {}
	Local aVldSB1    := {}
	Local aVldSH6    := {}
	Local aVldHQB    := {}
	Local aMoedas    := BIXGetMoeFato(::cTabStage)
	Local prevAlias  := GetArea()
	Local cMoeda     := ""
	Local cMsg       := ""
	Local nInd       := 1  
	
	Private cRetAlias := GetNextAlias()	

	// Array contendo as informações de validação dos Lookups
	aAdd(aVldHQB, { "CTT" , 1 , {"(cRetAlias)->D3_CC"}                        , ID_MSGCEDCU , {"CTT_CUSTO"}        , .T. } ) // Dimensão Centro de Custo

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                   , ID_MSGFAMCO , {"ACU_COD"}          , .T. } ) // Dimensão Familia Comercial			
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)
	aAdd(aVldSB1, { "SB1" , 1 , {"(cRetAlias)->D3_COD"}                       , ID_MSGITEM  , {"B1_COD"}           , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","(cRetAlias)->B1_TIPO"}               , ID_MSGFAMMA , {"HQB_FAMMAT"}       , .T. } ) // Dimensão Família Material
	aAdd(aVldSB1, { "SBM" , 1 , {"(cRetAlias)->B1_GRUPO"}                     , ID_MSGGRUES , {"BM_GRUPO"}         , .T. } ) // Dimensão Grupo de Estoque		

	// Array contendo as informações de validação dos Lookups (Dependência do SH6)
	aAdd(aVldSH6, { "SG2" , 3 , {"SH6->H6_PRODUTO", "SH6->H6_OPERAC"} , ID_MSGOPERA , {"G2_PRODUTO", "G2_OPERAC"} , .T. } ) // Dimensão Operação	

	DbSelectArea("ACV")	
	ACV->( dbSetOrder(5) ) // Filial + ACV_CODPRO + ACV_CATEGO

	DbSelectArea("SH6")
	SH6->( dbSetOrder(1) ) // Filial + H6_OP + H6_PRODUTO + H6_OPERAC + H6_SEQ + DTOS(H6_DATAINI) + H6_HORAINI + DTOS(H6_DATAFIN) + H6_HORAFIN

	BIXMainFlow( cRetAlias, cDataDe, cDataAte )         

	BIXLogMsgRej("BIXCstOper", GetMsg(ID_MSGINIEXTR) + " SD3." + CRLF) 	
	
	While (cRetAlias)->(! Eof() )   

		cMsg := GetMsg(ID_MSGAMOVI) + (cRetAlias)->D3_OP + " Recno: " + AllTrim(Str((cRetAlias)->ID))
			
	 	//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------		
		BIXVldIntegridade(cAlias, @aVldACV, "ACV", xFilial("ACV") + (cRetAlias)->C2_PRODUTO )
		BIXVldIntegridade(cAlias, @aVldSH6, "SH6", xFilial("SH6") + (cRetAlias)->D3_OP + (cRetAlias)->D3_COD )
		BIXVldIntegridade(cAlias, @aVldSB1)
		BIXVldIntegridade(cAlias, @aVldHQB)

		BIXCriaLog({aVldACV, aVldSB1, aVldSH6, aVldHQB}, cMsg) // Cria/gera as informações no arquivo de Log							
			
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
		
			(cAlias)->( dbAppend() )
				
			BIXGravaLookUp(cAlias, aVldSH6) // Grava Lookup da dependência				
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldHQB) // Grava Lookup 				
				
			(cAlias)->HQB_MOEDA  := cMoeda  // Dimensão Moeda

			// Indicadores
			(cAlias)->HQB_DATA   := (cRetAlias)->D3_EMISSAO              // Data do Custo do Item
			(cAlias)->HQB_VCUSTP := &("(cRetAlias)->D3_CUSTO" + cMoeda ) // Valor Custo das Operações
					
		Next nInd

		(cRetAlias)->( dbSkip() )
		
	EndDo

	BIXLogMsgRej("BIXCstOper", GetMsg(ID_MSGFINET))
	RestArea(prevAlias)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
Responsável pelo retorno dos registros da tabela SD3 (movimentações 
internas) baseadas nas operações

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Tamara Clemente
@version P11 
@since   03/10/2014   
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cRetAlias, cDataDe, cDataAte )
	Local nInterval	:= BIXGetParam( PARM_CUSTOPER, "N", 2 ) 
	Local cBeginDate	:= ""    
	Local cFlow 	 	:= ""
	Local cAuxFlow	:= ""
	Local cSubFlow 	:= ""
	Local cConcat		:= If ( "MSSQL" $ TCGetDB(), "+", "||" ) 
	local lHist		:= ( Month(SToD(cDataDe)) <> Month(SToD(cDataAte)) )	
	 		
	//-------------------------------------------------------------------
	// Define o período em que as operações não finalizadas serão consideradas.  
	//-------------------------------------------------------------------	
	cBeginDate	:= DToS( SToD( cDataDe ) - ( nBIVal( nInterval ) * ( 30 ) ) )  	
		                  
	//-------------------------------------------------------------------
	// Adiciona comandos para verificação da condição de operações não 
	// finalizadas em caso de carga não histórica.  
	//-------------------------------------------------------------------		
	if !lHist
		cAuxFlow := "SELECT DISTINCT H6.H6_OP " + ;
					"FROM "+ cAliasSH6 + " H6, " + cAliasSC2 + " C2 " + ;
					"WHERE H6.H6_FILIAL = '" + cFilSH6 + "' AND " + ;
						"C2.C2_FILIAL = '" + cFilSC2 + "' AND " + ;
						"C2.C2_NUM " + cConcat + " C2.C2_ITEM " + cConcat + " C2.C2_SEQUEN " + cConcat + " C2.C2_ITEMGRD = H6.H6_OP AND " + ;
						"C2.C2_EMISSAO BETWEEN '" + cBeginDate + "' AND '" + cDataDe + "' AND " + ;
						"H6.H6_PT = 'T' AND " + ;	
						"C2.D_E_L_E_T_ = ' ' AND " + ;
						"H6.D_E_L_E_T_ = ' ' "
                      
		cSubFlow := "OR (D3_OP in ( SELECT DISTINCT SH6.H6_OP " + ;
					"FROM "+ cAliasSH6 + " SH6, " + cAliasSC2 + " SC2 "  + ;
					"WHERE SH6.H6_FILIAL = '" + cFilSH6 + "' AND " + ;
						"SC2.C2_FILIAL = '" + cFilSC2 + "' AND " + ; 
						"SC2.C2_NUM " + cConcat + " SC2.C2_ITEM " + cConcat + " SC2.C2_SEQUEN " + cConcat + " SC2.C2_ITEMGRD = SH6.H6_OP AND " + ;
						"SC2.C2_EMISSAO BETWEEN '" + cBeginDate + "' AND '" + cDataDe + "' AND " + ;
						"SH6.H6_PT = 'P' AND " + ;
						"SH6.H6_OP NOT IN ( " + cAuxFlow + " ) AND " +;
						"SC2.D_E_L_E_T_ = ' ' AND " + ;
						"SH6.D_E_L_E_T_ = ' ' ) )"						
	EndIf	

	cFlow := "SELECT D3_EMISSAO, D3_COD, D3_CUSTO1, D3_CUSTO2, D3_CUSTO3, D3_CUSTO4,"  + ;
				"D3_CUSTO5, D3_CC, SD3.R_E_C_N_O_ ID, B1_COD, B1_TIPO, B1_GRUPO, D3_OP, SC.C2_PRODUTO " + ;
			 "FROM " + cAliasSD3 + " SD3 " + ; 
			 "INNER JOIN " + cAliasSB1 + " SB1 " + ;
			 "ON (B1_FILIAL = '" + cFilSB1 + "' AND " + ; 
			 	"B1_COD = D3_COD AND "  + ;
				"SB1.D_E_L_E_T_ = ' ') "  + ;
			 "INNER JOIN " + cAliasSC2 + " SC "  + ;
			 "ON (SC.C2_FILIAL = '" + cFilSC2 + "' AND "  + ;
				"SC.C2_NUM " + cConcat + " SC.C2_ITEM " + cConcat + " SC.C2_SEQUEN " + cConcat + " SC.C2_ITEMGRD = D3_OP AND "  + ;
				"SC.D_E_L_E_T_ = ' ') " + ;     
			 "WHERE D3_FILIAL = '" + cFilSD3 + "' AND "  + ;
				"D3_OP <> '' AND " + ;
				"D3_ESTORNO <> 'S' AND " + ;
				"SUBSTRING(D3_CF, 1, 2) = 'RE' AND " + ;
				"SD3.D_E_L_E_T_ = ' ' AND " + ;
				"((SC.C2_EMISSAO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "') " + cSubFlow + " )"
	  
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  		
	cFlow := ChangeQuery( cFlow )
       
	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//------------------------------------------------------------------- 	
	DBUseArea(.T., "TOPCONN", TcGenQry( , , cFlow), cRetAlias, .T., .T.)       	

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TCSetField( cRetAlias, "D3_EMISSAO", "D", 8, 0 )
Return NIL
