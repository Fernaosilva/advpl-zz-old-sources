#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartQualidade
Extrator para a tabela fato Qualidade Carteira do Projeto Extrator TOTVS B.I.


@author  BI TEAM
@version P11 
@since   26/01/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate

/*/
//-------------------------------------------------------------------             
function BIXCartQualidade(aParam)
	
	// processa a tabela de Qualidade Carteira
	BIXCartQualidade():BIXCartQualidade(aParam)
	
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartQualidade
Classe do extrator para a tabela fato Qualidade Carteira do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/01/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
Class BIXCartQualidade from BIXProcess
	
	method BIXCartQualidade() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCartQualidade
Construtor do extrator para a tabela fato Qualidade Carteira do Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   26/01/2011
@param aParam, parâmetros necessário à execução deste extrator
	aParam[1] -> empresa a ser utilizada
	aParam[2] -> filial a ser utilizada
	aParam[3] -> Pesquisa De
	aParam[4] -> Pesquisa Ate
/*/
//-------------------------------------------------------------------
method BIXCartQualidade(aParam) class BIXCartQualidade
	
	Local aFKs := {}
	
	aAdd(aFKs, {"HKP_FAMCOM", "ACU"})
	aAdd(aFKs, {"HKP_GRPEST", "SBM"})
	aAdd(aFKs, {"HKP_ITEM"	, "SB1"})
	aAdd(aFKs, {"HKP_FORNEC", "SA2"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKP_REGIAO", "CC2"} )
	EndIf
	aAdd(aFKs, {"HKP_CRITIC", LK_EMPTY})
	aAdd(aFKs, {"HKP_REFER" , LK_EMPTY})	
	
	::BIXProcess(aParam, aFKs, "HKP")
	
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Função responsável pela recuperação de dados do Protheus em ambientes que não sejam Top Connect

@protected
@author  BI TEAM
@version P11 
@since   26/01/2011
@param cAlias, Alias usado para abrir o cursor
@param cDataDe, data de pesquisa no Protheus
@param cDataAte, data de pesquisa no Protheus
@param aStruct, estrutura da tabela corrente do extrator
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCartQualidade
	Local aVldSB1   	:= {}
	Local aVldACV   	:= {}
	Local aVldSA2   	:= {}
	Local aVldFORN1 	:= {}
	Local aVldFORN2 	:= {}	
	Local aVldReg	 	:= {}
	Local prevAlias 	:= GetArea()
	Local cQuery    	:= ""
	Local cMsg      	:= ""
	Local cMoeda    	:= ""
	Local nInd      	:= 1
	Local aMoedas   	:= BIXGetMoeFato(::cTabStage)
	Local cAliasSD7	:= RetSqlName("SD7")	
	Local nInterval	:= BIXGetParam( PARM_CARTQUALI, "N", 2 ) 
	Local cBeginDate	:= ""  
	
	Private cAliasTRB := GetNextAlias()
	Private cLKEmpFil := (FWCompany() + FWFilial()) 
	 		
	//-------------------------------------------------------------------
	// Define o período em que a carteira de qualidade será considerada.  
	//-------------------------------------------------------------------	
	cBeginDate	:= DToS( SToD( cDataDe ) - ( nBIVal( nInterval ) * ( 30 ) ) )  
	
	// Array contendo as informações de validação dos Lookups (Dependência do SB1)	
	aAdd(aVldSB1, { "SB1" , 1 , {"(cAliasTRB)->D7_PRODUTO"}                           , ID_MSGITEM  , {"B1_COD"}            , .T. } ) // Dimensão Item
	aAdd(aVldSB1, { "SX5" , 1 , {"'02'","SB1->B1_TIPO"}                               , ID_MSGFAMMA , {"HKP_FAMMAT"}        , .T. } ) // Dimensão Familia Material
	aAdd(aVldSB1, { "SBM" , 1 , {"SB1->B1_GRUPO"}                                     , ID_MSGGRUES , {"BM_GRUPO"}          , .T. } ) // Dimensão Grupo de Estoque	

	// Array contendo as informações de validação dos Lookups (Dependência do ACV)
	aAdd(aVldACV, { "ACU" , 1 , {"ACV->ACV_CATEGO"}                                   , ID_MSGFAMCO , {"ACU_COD"}           , .T. } ) // Dimensão Familia Comercial

	// Array contendo as informações de validação dos Lookups (Dependência do SA2)
	aAdd(aVldSA2, { "SX5" , 1 , {"'Y7'","SA2->A2_GRUPO"}                              , ID_MSGGRUFR , {"HKP_GRPFOR"}        , .T. } ) // Dimensão Grupo de Fornecedor

	// Tratamento especifico conforme regra da especificação - Materiais
	aAdd(aVldFORN1, { "SA2" , 1 , {"(cAliasTRB)->D7_FORNECE", "(cAliasTRB)->D7_LOJA"} , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldFORN2, { "SA2" , 1 , {"Padl(cLKEmpFil,6,'#')", "'00'"}                   , ID_MSGFORNE , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor (Inexistente)

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegiao, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'","SA2->A2_EST"}, ID_MSGREGEO, {"YA_CODGI"}, .T. } ) // Dimensão Regiao	
	
	chkfile("ACV")
	ACV->( dbSetOrder(5) )
	
	chkfile("SB1")
	SB1->( dbSetOrder(1) )
	
	chkfile("SA2")
	SA2->( dbSetOrder(1) )

	chkfile("SD7")
		
	cQuery := " SELECT "
	cQuery += "	  	D7_PRODUTO, "
	cQuery += "		D7_LOCAL, "
	cQuery += "		D7_FORNECE, "
	cQuery += "		D7_LOJA, " 
	cQuery += "		D7_SALDO, "
	cQuery += "		D7_NUMERO, "
	cQuery += "		D7_SEQ, "
	cQuery += "		R_E_C_N_O_ "
	cQuery += " FROM " + cAliasSD7 + " A "
	cQuery += " WHERE "
	cQuery += " 		D7_SEQ = (SELECT MAX(D7_SEQ) FROM " + cAliasSD7 + " B WHERE A.D7_NUMERO = B.D7_NUMERO) "
	cQuery += "		AND"
	cQuery += " 		D7_DATA BETWEEN '" + cBeginDate + "' AND '" + cDataDe + "' " 
	cQuery += " 		AND"
	cQuery += "		D7_SALDO > 0"
	cQuery += "		AND"
	cQuery += "		D7_FILIAL = '" + xFilial("SD7") + "' "
	cQuery += "		AND"
	cQuery += "		D_E_L_E_T_ = ' '"
	
	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  
	cQuery := ChangeQuery(cQuery)

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//------------------------------------------------------------------- 
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTRB, .T., .F.)
	dbSelectArea(cAliasTRB)

	BIXLogMsgRej("BIXCartQualidade",GetMsg(ID_MSGINIEXTR) + " SD7." + CRLF)
	 
	While (cAliasTRB)->(! EoF() ) 		
		cMsg := GetMsg(ID_MSGANAEN) + (cAliasTRB)->D7_NUMERO  + " Recno: " + AllTrim(Str( (cAliasTRB)->R_E_C_N_O_ )) // Mensagem para LOG inicial de registro

		aVldReg[1][6] := .T.
				
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------	  
		BIXVldIntegridade( cAlias, @aVldSB1, "SB1", xFilial("SB1") + (cAliasTRB)->D7_PRODUTO ) 
		BIXVldIntegridade( cAlias, @aVldACV, "ACV", xFilial("ACV") + (cAliasTRB)->D7_PRODUTO )          
        
        If BIXVldIntegridade( cAlias, @aVldSA2, "SA2", xFilial("SA2") + (cAliasTRB)->D7_FORNECE + (cAliasTRB)->D7_LOJA )
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegiao( 'SA2', 'HKP', SA2->A2_EST, SA2->A2_COD_MUN, SA2->A2_PAIS )
			BIXVldIntegridade( cAlias, @aVldReg )
		Else
			aVldReg[1][6] := .F.
       	EndIf
       	              
		BIXVldIntegridade( cAlias, @aVldFORN1, "SA2", xFilial("SA2") + (cAliasTRB)->D7_FORNECE + (cAliasTRB)->D7_LOJA )

		BIXCriaLog({aVldSB1, aVldACV, aVldSA2, aVldReg, aVldFORN1}, cMsg) // Cria/gera as informações no arquivo de Log				
		
		For nInd := 1 To Len(aMoedas)
			cMoeda := aMoedas[nInd]
		
			(cAlias)->( dbAppend() )

			BIXGravaLookUp(cAlias, aVldSB1) // Grava Lookup da dependência
			BIXGravaLookUp(cAlias, aVldACV) // Grava Lookup da dependência						
			BIXGravaLookUp(cAlias, aVldSA2) // Grava Lookup da fato
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica

			If Empty((cAliasTRB)->D7_FORNECE) .And. Empty((cAliasTRB)->D7_LOJA)
				BIXGravaLookUp(cAlias, aVldFORN2) // Grava Lookup da fato (Fornecedor Inexistente)
			Else 
				BIXGravaLookUp(cAlias, aVldFORN1) // Grava Lookup da fato
			EndIf

			(cAlias)->HKP_MOEDA := cMoeda   // Dimensão Moeda
			
			// Indicadores
			SB2->( dbSetOrder(1) )
			If SB2->( dbSeek( xFilial("SB2") + (cAliasTRB)->D7_PRODUTO + (cAliasTRB)->D7_LOCAL))
				(cAlias)->HKP_VPENDT := ((cAliasTRB)->D7_SALDO  * &("SB2->B2_CM" + cMoeda))
			EndIf

			(cAlias)->HKP_FICHA  := (cAliasTRB)->D7_NUMERO  // Numero da Ficha
			(cAlias)->HKP_SEQCIA := (cAliasTRB)->D7_SEQ     // Sequencia
			(cAlias)->HKP_QPENDT := (cAliasTRB)->D7_SALDO   // Qtde Pendente			
			(cAlias)->HKP_QPDFMT := NUM_EMPTY               // Qtde Pendente Familia Material 
			(cAlias)->HKP_QPDFMC := NUM_EMPTY               // Qtde Pendente Familia Comercial 
		Next nInd
		(cAliasTRB)->( dbSkip() )
	EndDo
 	
 	BIXLogMsgRej("BIXCartQualidade",GetMsg(ID_MSGFINET))              
	RestArea(prevAlias)
	
return