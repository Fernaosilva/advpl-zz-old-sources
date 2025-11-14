#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQualidade
Extrator para a tabela fato Qualidade do Projeto Extrator TOTVS B.I.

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
function BIXQualidade(aParam)
	// processa a tabela de Qualidade
	BIXQualidade():BIXQualidade(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQualidade
Classe do extrator para a tabela fato Qualidade do Projeto Extrator TOTVS B.I.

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
Class BIXQualidade from BIXProcess
	
	method BIXQualidade() constructor
	method BIXAdvPL()
	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXQualidade
Construtor do extrator para a tabela fato Qualidade do Projeto Extrator TOTVS B.I.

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
method BIXQualidade(aParam) class BIXQualidade
	
	Local aFKs := {}
	
	aAdd(aFKs, {"HKN_FAMCOM", "ACU"})
	aAdd(aFKs, {"HKN_GRPEST", "SBM"})
	aAdd(aFKs, {"HKN_ITEM"	, "SB1"})
	aAdd(aFKs, {"HKN_FORNEC", "SA2"})
	aAdd(aFKs, {"HKN_UNITEM", "SAH"})
	aAdd(aFKs, {"HKN_FAMMAT", "SX5"})
	aAdd(aFKs, {"HKN_GRPFOR", "SX5"})
	If AliasInDic("CC2")
		aAdd( aFKs, {"HKN_REGIAO", "CC2"} )
	Else
		aAdd( aFKs, {"HKN_REGIAO", "SX5"} )	
	EndIf
	aAdd(aFKs, {"HKN_REFER" , LK_EMPTY}) 
	aAdd(aFKs, {"HKN_MOTREJ", LK_EMPTY}) 
	aAdd(aFKs, {"HKN_CRITIC", LK_EMPTY}) 
	                                
	::BIXProcess(aParam, aFKs, "HKN")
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
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXQualidade
	Local aVldFORN1 := {}
	Local aVldFORN2 := {}
	Local aVldHKN   := {}
	Local aVldReg	:= {}
	Local nInd      := 1
	Local aMoedas   := BIXGetMxF(::cTabStage)
	Local cMoeda    := ""
	Local cMsg      := ""

	Private cLKEmpFil := (FWCompany() + FWFilial())	       
	Private cAliasTRB := ""
	
	// Array contendo as informações de validação dos Lookups
	aAdd(aVldHKN   , { "SX5" , 1 , {"'02'","(cAliasTRB)->TIPO"} , "HG2" , {"HKN_FAMMAT"}, .T. } ) // Dimensão Familia Material
	aAdd(aVldHKN   , { "SX5" , 1 , {"'Y7'","(cAliasTRB)->GRUPO"}, "HGE" , {"HKN_GRPFOR"}, .T. } ) // Dimensão Grupo de Fornecedor
	aAdd(aVldHKN   , { "SB1" , 1 , {"(cAliasTRB)->PRODUTO"}	, "HJ8"  , {"B1_COD"} , .T. } ) // Dimensão Item
	aAdd(aVldHKN   , { "SBM" , 1 , {"(cAliasTRB)->PRODGRP"} , "HG3" , {"BM_GRUPO"}, .T. } ) // Dimensão Grupo de Estoque	
	aAdd(aVldHKN   , { "ACU" , 1 , {"(cAliasTRB)->CATEGO"}  , "HG1" , {"ACU_COD"} , .T. } ) // Dimensão Familia Comercial
  	aAdd(aVldHKN   , { "SAH" , 1 , {"(cAliasTRB)->UM"}      , "HHW", {"AH_UNIMED"}, .T. } ) // Dimensão Unid. Medida Item 
	aAdd(aVldFORN1 , { "SA2" , 1 , {"(cAliasTRB)->FORN", "(cAliasTRB)->LOJA"} , "HKJ" , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor
	aAdd(aVldFORN2 , { "SA2" , 1 , {"Padl(cLKEmpFil,6,'#')", "'00'"}, "HKJ" , {"A2_COD", "A2_LOJA"} , .T. } ) // Dimensão Fornecedor (Inexistente)	

	//------------------------------------------------------------------------------
	// Array padrão para validação da região geográfica, o conteúdo do array 
	// poderá ser alterado pela função BIXVldRegGeo, conforme os dados informados 
	// em cada registro
	//------------------------------------------------------------------------------ 
	aAdd(aVldReg, { "SX5", 1, {"'12'", "(cAliasTRB)->A2_EST"}, "HJB", {"YA_CODGI"}, .T. } ) // Dimensão Regiao	
		
	cAliasTRB := BIXFunQualidade(cDataDe, cDataAte)

	dbSelectArea(cAliasTRB)
	(cAliasTRB)->(dbGoTop())
	
	While (cAliasTRB)->( !Eof() )
		aVldReg[1][6] := .T.
		
		//-------------------------------------------------------------------
		// Verifica a integridade referencial das dimensões.  
		//-------------------------------------------------------------------		
		If BIXVldIntegridade( cAlias, @aVldFORN1, "SA2", xFilial("SA2") + (cAliasTRB)->FORN + (cAliasTRB)->LOJA )
			//-------------------------------------------------------------------
			// Valida o relacionamento com a região geográfica.  
			//-------------------------------------------------------------------
			aVldReg := BIXVldRegGeo( 'SA2', 'HKN', (cAliasTRB)->A2_EST, (cAliasTRB)->A2_COD_MUN, (cAliasTRB)->A2_PAIS, cAliasTRB )
			BIXVldIntegridade(cAlias, @aVldReg)	
		Else
			aVldReg[1][6] := .F.
		Endif  

		BIXVldIntegridade( cAlias, @aVldHKN)
	   
		For nInd := 1 to Len(aMoedas)
			cMoeda := aMoedas[nInd][1]
			
			(cAlias)->( dbAppend() )
					
			BIXGravaLookUp(cAlias, aVldHKN)  // Grava Lookup da fato     
			BIXGravaLookUp(cAlias, aVldReg) // Grava Lookup da região geográfica
			
			If Empty((cAliasTRB)->FORN) .And. Empty((cAliasTRB)->LOJA)
				BIXGravaLookUp(cAlias, aVldFORN2) // Grava Lookup da fato (Fornecedor Inexistente)
			Else 
				BIXGravaLookUp(cAlias, aVldFORN1) // Grava Lookup da fato
			EndIf			

			(cAlias)->HKN_MOEDA  := aMoedas[nInd][2] // Dimensão Moeda Utilizando a Funcao que Verifica se Existe De / Para de Moeda Cadastrado

			// Indicadores
			(cAlias)->HKN_DATA   := IIf(!Empty(SToD((cAliasTRB)->DATAINS)),SToD((cAliasTRB)->DATAINS),DATE_EMPTY) // Data da Inspeção 
			(cAlias)->HKN_FICHA  := (cAliasTRB)->NUMERO                                                           // Numero da Ficha
			(cAlias)->HKN_QORIGI := (cAliasTRB)->TIPO0                                                            // Qtde Original 
			(cAlias)->HKN_QAPROV := (cAliasTRB)->TIPO1                                                            // Qtde Aprovada 
			(cAlias)->HKN_QREJEI := (cAliasTRB)->TIPO2                                                            // Qtde Rejeitada 		
			(cAlias)->HKN_VAPROV := &("(cAliasTRB)->VAPROV" + cMoeda)                                             // Vl Aprovado 
			(cAlias)->HKN_VREJEI := &("(cAliasTRB)->VREJEI" + cMoeda)                                             // Vl Rejeitado 
			(cAlias)->HKN_VORIGI := &("(cAliasTRB)->VORIG"  + cMoeda)                                             // Vl Original 

			(cAlias)->HKN_QROTEI := NUM_EMPTY // Qtde Roteiros 
			(cAlias)->HKN_QAPRCD := NUM_EMPTY // Qtde Aprovada Condicionalmente 
			(cAlias)->HKN_QCONSU := NUM_EMPTY // Qtde Consumida 
			(cAlias)->HKN_QACFMT := NUM_EMPTY // Qtde Aprovada Condicionalmente Família Material 
			(cAlias)->HKN_QACFMC := NUM_EMPTY // Qtde Aprovada Condicionalmente Família Comercial 			
			(cAlias)->HKN_QCSFMT := NUM_EMPTY // Qtde Consumida Familia Material 
			(cAlias)->HKN_QORFMT := NUM_EMPTY // Qtde Original Familia Material 
			(cAlias)->HKN_QRJFMT := NUM_EMPTY // Qtde Rejeitada Familia Material 
			(cAlias)->HKN_QAPFMT := NUM_EMPTY // Qtde Aprovada Familia Material 
			(cAlias)->HKN_QCSFMC := NUM_EMPTY // Qtde Consumida Familia Comercial 
			(cAlias)->HKN_QORFMC := NUM_EMPTY // Qtde Original Familia Comercial 
			(cAlias)->HKN_QRJFMC := NUM_EMPTY // Qtde Rejeitada Familia Comercial 
			(cAlias)->HKN_QAPFMC := NUM_EMPTY // Qtde Aprovada Familia Comercial 
			(cAlias)->HKN_VAPRCD := NUM_EMPTY // Vl Aprovado Condicionalmente 
			(calias)->HKN_VCONSU := NUM_EMPTY // Vl Consumido 
			(cAlias)->HKN_QLEADT := NUM_EMPTY // Lead Time 
			(cAlias)->HKN_SEQCIA := DESC_EMPTY // Sequencia		
		Next nInd
		(cAliasTRB)->( dbSkip() )                                                                                                 
	EndDo      
	
	//-------------------------------------------------------------------
	// Fecha a área de trabalho temporária. 
	//-------------------------------------------------------------------  		  
 	If ! ( Select( cAliasTRB ) == 0 )
 		( cAliasTRB )->( DBCloseArea() ) 
 	EndIf 
Return        

Static Function BIXFunQualidade( cDataDe , cDataAte )
	Local cQuery    := ""
	Local cRetAlias := GetNextAlias()
	
	cQuery += "SELECT DISTINCT D7_NUMERO AS NUMERO , " 
	cQuery += "       D7_PRODUTO     AS PRODUTO, "
	cQuery += "       D7_LOCAL       AS LOCAL  , "
	cQuery += "       D7_FORNECE     AS FORN   , "
	cQuery += "       D7_LOJA        AS LOJA   , "  
	cQuery += "       B1.B1_TIPO     AS TIPO   , "
	cQuery += "       B1.B1_GRUPO    AS PRODGRP, "
	cQuery += "       B1.B1_UM       AS UM     , "
	cQuery += "       A2.A2_GRUPO    AS GRUPO  , "
	cQuery += "       A2.A2_EST      AS A2_EST , "
	cQuery += "		  A2.A2_COD_MUN  AS A2_COD_MUN , "
	cQuery += "		  A2.A2_PAIS	 AS A2_PAIS   , "
	cQuery += "       ACV.ACV_CATEGO AS CATEGO , "
	
	cQuery += "(SELECT MAX(X.D7_DATA) AS DATA "
	cQuery += "   FROM " + RetSqlName("SD7") + " X "
	cQuery += "   WHERE X.D_E_L_E_T_ <> '*'  "
	cQuery += "     AND X.D7_FILIAL = '" + xFilial("SD7") + "' "
	cQuery += "     AND (X.D7_ESTORNO <> 'S' OR (X.D7_ESTORNO = 'S' AND X.D7_SEQ = '001')) AND X.D7_TIPO = '0'"
	cQuery += "     AND X.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X.D7_NUMERO, X.D7_TIPO) AS DATAINS, "  
	
	cQuery += "(SELECT SUM(X1.D7_QTDE) AS QUANT "
	cQuery += "   FROM " + RetSqlName("SD7") + " X1 "
	cQuery += "   WHERE X1.D_E_L_E_T_ <> '*' "
	cQuery += "     AND X1.D7_FILIAL = '" + xFilial("SD7") + "' "
	cQuery += "     AND (X1.D7_ESTORNO <> 'S' OR (X1.D7_ESTORNO = 'S' AND X1.D7_SEQ = '001')) AND X1.D7_TIPO = '0' "
	cQuery += "     AND X1.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X1.D7_NUMERO, X1.D7_TIPO) AS TIPO0, "   
	
	cQuery += "(SELECT SUM(X2.D7_QTDE) AS QUANT "
	cQuery += "   FROM " + RetSqlName("SD7") + " X2 "
	cQuery += "   WHERE X2.D_E_L_E_T_ <> '*' "
	cQuery += "     AND X2.D7_FILIAL = '" + xFilial("SD7") + "' "
	cQuery += "     AND (X2.D7_ESTORNO <> 'S' OR (X2.D7_ESTORNO = 'S' AND X2.D7_SEQ = '001')) AND X2.D7_TIPO = '1' "
	cQuery += "     AND X2.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X2.D7_NUMERO, X2.D7_TIPO) AS  TIPO1, "     
	
	cQuery += "(SELECT SUM(X3.D7_QTDE) AS QUANT "
	cQuery += "   FROM " + RetSqlName("SD7") + " X3 "
	cQuery += "   WHERE X3.D_E_L_E_T_ <> '*' "                                   
	cQuery += "     AND X3.D7_FILIAL = '" + xFilial("SD7") + "' "
	cQuery += "     AND (X3.D7_ESTORNO <> 'S' OR (X3.D7_ESTORNO = 'S' AND X3.D7_SEQ = '001')) AND X3.D7_TIPO = '2' "
	cQuery += "     AND X3.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X3.D7_NUMERO, X3.D7_TIPO) AS TIPO2, "     

	cQuery += "(SELECT SUM(X4.D7_SALDO * B2.B2_CM1) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X4 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X4.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X4.D7_LOCAL "
	cQuery += "   WHERE X4.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_ <> '*' AND X4.D7_FILIAL = '" + xFilial("SD7") + "' "    
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X4.D7_ESTORNO <> 'S' OR (X4.D7_ESTORNO = 'S' AND X4.D7_SEQ = '001')) AND X4.D7_SEQ = '001' "
	cQuery += "     AND X4.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X4.D7_NUMERO, X4.D7_TIPO) AS VORIG1, "
	
	cQuery += "(SELECT SUM(X5.D7_SALDO * B2.B2_CM2) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X5 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X5.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X5.D7_LOCAL "
	cQuery += "   WHERE X5.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_ <> '*' AND X5.D7_FILIAL = '" + xFilial("SD7") + "' "           
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X5.D7_ESTORNO <> 'S' OR (X5.D7_ESTORNO = 'S' AND X5.D7_SEQ = '001')) AND X5.D7_SEQ = '001' "
	cQuery += "     AND X5.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X5.D7_NUMERO, X5.D7_TIPO) AS VORIG2, "
	
	cQuery += "(SELECT SUM(D7_SALDO * B2.B2_CM3) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X6 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X6.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X6.D7_LOCAL "
	cQuery += "   WHERE X6.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_ <> '*' AND X6.D7_FILIAL = '" + xFilial("SD7") + "' "   
	cQuery += "     AND B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X6.D7_ESTORNO <> 'S' OR (X6.D7_ESTORNO = 'S' AND X6.D7_SEQ = '001')) AND X6.D7_SEQ = '001' "
	cQuery += "     AND X6.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X6.D7_NUMERO, X6.D7_TIPO) AS VORIG3, "
	
	cQuery += "(SELECT SUM(X7.D7_SALDO * B2.B2_CM4) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X7 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X7.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X7.D7_LOCAL "
	cQuery += "   WHERE X7.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_ <> '*' AND X7.D7_FILIAL = '" + xFilial("SD7") + "' "    
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X7.D7_ESTORNO <> 'S' OR (X7.D7_ESTORNO = 'S' AND X7.D7_SEQ = '001')) AND X7.D7_SEQ = '001' "
	cQuery += "     AND X7.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X7.D7_NUMERO, X7.D7_TIPO) AS VORIG4, "
	
	cQuery += "(SELECT SUM(X8.D7_SALDO * B2.B2_CM5) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X8 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X8.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X8.D7_LOCAL "
	cQuery += "   WHERE X8.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_ <> '*' AND X8.D7_FILIAL = '" + xFilial("SD7") + "' "     
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X8.D7_ESTORNO <> 'S' OR (X8.D7_ESTORNO = 'S' AND X8.D7_SEQ = '001')) AND X8.D7_SEQ = '001' "
	cQuery += "     AND X8.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X8.D7_NUMERO, X8.D7_TIPO) AS VORIG5, "   
	
	cQuery += "(SELECT SUM(X9.D7_QTDE * B2_CM1) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X9 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X9.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X9.D7_LOCAL "
	cQuery += "   WHERE X9.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X9.D7_FILIAL = '" + xFilial("SD7") + "'  "  
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X9.D7_ESTORNO <> 'S' OR (X9.D7_ESTORNO = 'S' AND X9.D7_SEQ = '001')) AND X9.D7_TIPO = '2' "
	cQuery += "     AND X9.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X9.D7_NUMERO, X9.D7_TIPO) AS VREJEI1, "

	cQuery += "(SELECT SUM(X10.D7_QTDE * B2.B2_CM2) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X10 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X10.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X10.D7_LOCAL "
	cQuery += "   WHERE X10.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X10.D7_FILIAL = '" + xFilial("SD7") + "' "   
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X10.D7_ESTORNO <> 'S' OR (X10.D7_ESTORNO = 'S' AND X10.D7_SEQ = '001')) AND X10.D7_TIPO = '2' "
	cQuery += "     AND X10.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X10.D7_NUMERO, X10.D7_TIPO) AS VREJEI2, "

	cQuery += "(SELECT SUM(X11.D7_QTDE * B2.B2_CM3) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X11 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X11.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X11.D7_LOCAL "
	cQuery += "   WHERE X11.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X11.D7_FILIAL = '" + xFilial("SD7") + "' "   
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X11.D7_ESTORNO <> 'S' OR (X11.D7_ESTORNO = 'S' AND X11.D7_SEQ = '001')) AND X11.D7_TIPO = '2' "
	cQuery += "     AND X11.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X11.D7_NUMERO, X11.D7_TIPO) AS VREJEI3, "

	cQuery += "(SELECT SUM(X12.D7_QTDE * B2_CM4) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X12 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X12.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X12.D7_LOCAL "
	cQuery += "   WHERE X12.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X12.D7_FILIAL = '" + xFilial("SD7") + "' "       
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X12.D7_ESTORNO <> 'S' OR (X12.D7_ESTORNO = 'S' AND X12.D7_SEQ = '001')) AND X12.D7_TIPO = '2' "
	cQuery += "     AND X12.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X12.D7_NUMERO, X12.D7_TIPO) AS VREJEI4, "

	cQuery += "(SELECT SUM(X13.D7_QTDE * B2.B2_CM5) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X13 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X13.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X13.D7_LOCAL "
	cQuery += "   WHERE X13.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X13.D7_FILIAL = '" + xFilial("SD7") + "' "     
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X13.D7_ESTORNO <> 'S' OR (X13.D7_ESTORNO = 'S' AND X13.D7_SEQ = '001')) AND X13.D7_TIPO = '2' "
	cQuery += "     AND X13.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X13.D7_NUMERO, X13.D7_TIPO) AS VREJEI5, " 
	
	cQuery += "(SELECT SUM(X14.D7_QTDE * B2.B2_CM1) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X14 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X14.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X14.D7_LOCAL "
	cQuery += "   WHERE X14.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X14.D7_FILIAL = '" + xFilial("SD7") + "'  "  
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X14.D7_ESTORNO <> 'S' OR (X14.D7_ESTORNO = 'S' AND X14.D7_SEQ = '001')) AND X14.D7_TIPO = '1' "
	cQuery += "     AND X14.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X14.D7_NUMERO, X14.D7_TIPO) AS VAPROV1, "

	cQuery += "(SELECT SUM(X15.D7_QTDE * B2.B2_CM2) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X15 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X15.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X15.D7_LOCAL "
	cQuery += "   WHERE X15.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X15.D7_FILIAL = '" + xFilial("SD7") + "' "   
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X15.D7_ESTORNO <> 'S' OR (X15.D7_ESTORNO = 'S' AND X15.D7_SEQ = '001')) AND X15.D7_TIPO = '1' "
	cQuery += "     AND X15.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X15.D7_NUMERO, X15.D7_TIPO) AS VAPROV2, "

	cQuery += "(SELECT SUM(X16.D7_QTDE * B2.B2_CM3) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X16 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X16.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X16.D7_LOCAL "
	cQuery += "   WHERE X16.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X16.D7_FILIAL = '" + xFilial("SD7") + "' "   
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X16.D7_ESTORNO <> 'S' OR (X16.D7_ESTORNO = 'S' AND X16.D7_SEQ = '001')) AND X16.D7_TIPO = '1' "
	cQuery += "     AND X16.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X16.D7_NUMERO, X16.D7_TIPO) AS VAPROV3, "

	cQuery += "(SELECT SUM(X17.D7_QTDE * B2.B2_CM4) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X17 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X17.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X17.D7_LOCAL "
	cQuery += "   WHERE X17.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X17.D7_FILIAL = '" + xFilial("SD7") + "' "       
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X17.D7_ESTORNO <> 'S' OR (X17.D7_ESTORNO = 'S' AND X17.D7_SEQ = '001')) AND X17.D7_TIPO = '1' "
	cQuery += "     AND X17.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X17.D7_NUMERO, X17.D7_TIPO) AS VAPROV4, "

	cQuery += "(SELECT SUM(X18.D7_QTDE * B2.B2_CM5) "
	cQuery += "   FROM " + RetSqlName("SD7") + " X18 "
	cQuery += "   INNER JOIN " + RetSqlName("SB2") + " B2 "
	cQuery += "      ON B2.B2_COD   = X18.D7_PRODUTO "
	cQuery += "     AND B2.B2_LOCAL = X18.D7_LOCAL "
	cQuery += "   WHERE X18.D_E_L_E_T_ <> '*' AND B2.D_E_L_E_T_<> '*' AND X18.D7_FILIAL = '" + xFilial("SD7") + "' "     
	cQuery += "     AND B2.B2_FILIAL = '" + xFilial("SB2") + "' " 
	cQuery += "     AND (X18.D7_ESTORNO <> 'S' OR (X18.D7_ESTORNO = 'S' AND X18.D7_SEQ = '001')) AND X18.D7_TIPO = '1' "
	cQuery += "     AND X18.D7_NUMERO = C.D7_NUMERO "
	cQuery += "GROUP BY X18.D7_NUMERO, X18.D7_TIPO) AS VAPROV5 "

	cQuery += " FROM " + RetSqlName("SD7") + " C "   
	cQuery += " LEFT JOIN " + RetSqlName("SB1") + " B1 "
	cQuery += "   ON B1.B1_COD = C.D7_PRODUTO "
	cQuery += " LEFT JOIN " + RetSqlName("SA2") + " A2 "
	cQuery += "   ON A2.A2_COD  = C.D7_FORNECE "
	cQuery += "  AND A2.A2_LOJA = C.D7_LOJA "   
	cQuery += "	LEFT JOIN " + RetSqlName("ACV") + " ACV "
	cQuery += "   ON ACV.ACV_CODPRO = C.D7_PRODUTO "
	cQuery += " WHERE C.D_E_L_E_T_ <> '*' "
	cQuery += "   AND C.D7_FILIAL = '" + xFilial("SD7") + "' "                          
	cQuery += "	  AND C.D7_DATA BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' "	
	cQuery += "   AND (C.D7_ESTORNO <> 'S' OR (C.D7_ESTORNO = 'S' AND C.D7_SEQ = '001')) "
	cQuery += "ORDER BY C.D7_NUMERO,    "
	cQuery += "         C.D7_PRODUTO,   "
	cQuery += "         C.D7_LOCAL,     "
	cQuery += "         C.D7_FORNECE,   "
	cQuery += "         C.D7_LOJA,      "  
	cQuery += "         B1.B1_TIPO,   "
	cQuery += "         B1.B1_GRUPO,  "
	cQuery += "       	B1.B1_UM, "
	cQuery += "         A2.A2_GRUPO,  "
	cQuery += "         A2.A2_EST,    "
	cQuery += "		  	A2.A2_COD_MUN,"
	cQuery += "		  	A2.A2_PAIS,   "
	cQuery += "         ACV.ACV_CATEGO"

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)
	dbSelectArea(cRetAlias)	
	
Return cRetAlias