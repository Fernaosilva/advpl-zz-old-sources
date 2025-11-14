#Include 'Protheus.ch'
#Include 'UPDMNTA1.ch'
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*{Protheus.doc} UPDMNTA1
Update que atualiza os campos TQN->TQN_NUMSEQ e TQN->TQN_DTCON.

@author Pablo Servin
@since  29/08/14
@use	 SIGAMNT
@return NIL
//---------------------------------------------------------------------
*/
User Function UPDMNTA1()

	Local cModulo := "MNT" 
	Local bPrepar := { || }
	Local nVersao := UPDVERSAO
	Local bFinish := { || fMNTA1FIM() }

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*{Protheus.doc} fMNTA1FIM
Executa o Update

@author Pablo Servin
@since  29/08/14
@use	 SIGAMNT
@return NIL
//---------------------------------------------------------------------
*/
Static Function fMNTA1FIM()

	Local aArea := getArea()
	Local nG
	
	Local aUpdate := {}, aProblem := {}

	cAliasTQI := getNextAlias()
	cAliasSD3 := getNextAlias()
	cAliasPro := getNextAlias()

	// Esta query retorna os abastecimentos os quais não tiveram o NUMSEQ e DTCON 
	// preenchidos corretamente. 
	cQuery := "SELECT TQN1.TQN_FILIAL FILIAL, TQN1.TQN_NABAST NABAST, TQN1.TQN_DTABAS DTABAST,"
	cQuery += " TQI1.TQI_PRODUT PRODUT, TQN1.TQN_QUANT QUANT, TQN1.TQN_CCUSTO CCUSTO," 
 	cQuery += " TQN1.TQN_DTCON, TQN1.TQN_NUMSEQ"
	cQuery += " FROM " + retSQLName( "TQN" ) + " TQN1"
	cQuery += " INNER JOIN " + retSQLName( "TQI" ) + " TQI1"	
	cQuery += " ON (TQN1.TQN_FILIAL||TQN1.TQN_POSTO||TQN1.TQN_LOJA||TQN1.TQN_TANQUE = TQI1.TQI_FILIAL||TQI1.TQI_CODPOS||TQI1.TQI_LOJA||TQI1.TQI_TANQUE)"
	cQuery += " WHERE TQN1.D_E_L_E_T_=' '"
	cQuery += " AND TQI1.D_E_L_E_T_=' '"
	cQuery += " AND TQI1.TQI_PRODUT IN ("
	cQuery += " SELECT D3_COD FROM " + retSQLName( "SD3" ) +" SD31 WHERE SD31.D_E_L_E_T_=' ' AND SD31.D3_TM='999' AND SD31.D3_COD = TQI1.TQI_PRODUT "
	cQuery += " AND SD31.D3_QUANT = TQN1.TQN_QUANT AND SD31.D3_CF='RE0' AND SD31.D3_CC = TQN1.TQN_CCUSTO )"
	cQuery := changeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTQI, .T., .T. )
	
	dbSelectArea( cAliasTQI )
	dbGoTop()
	While !EoF()
		// Adiciona todos os registros a serem atualizados no array
		// (Foi a solução mais rápida que pensei, pois tinha urgência)
		aAdd( aUpdate, {( cAliasTQI )->FILIAL, ( cAliasTQI )->NABAST, ( cAliasTQI )->DTABAST, ( cAliasTQI )->PRODUT,;
						  ( cAliasTQI )->QUANT, ( cAliasTQI )->CCUSTO} ) 
				
		NGDBSELSKIP( cAliasTQI )
	EndDo

	For nG := 1 To Len( aUpdate )
		
		// Nessa query seleciono o NUMSEQ e EMISSAO(DTCON) dos registros com relação na SD3
		cQuery := "SELECT D3_NUMSEQ NUMSEQ, D3_EMISSAO EMISSAO FROM " + retSQLName( "SD3" ) + " WHERE"
		cQuery += " D3_CC = '" + aUpdate[nG, 6] + "' AND D3_QUANT = CAST(" + cValToChar(aUpdate[nG, 5]) + " AS FLOAT) AND"
		cQuery += " D3_COD = '" + aUpdate[nG, 4] + "' AND D3_EMISSAO = '" + aUpdate[nG, 3] + "' AND"
		cQuery += " D3_FILIAL = '" + aUpdate[nG, 1] + "' AND D_E_L_E_T_ <> '*'"
		cQuery += " ORDER BY D3_FILIAL, D3_EMISSAO"		
		cQuery := changeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasSD3, .T., .T. )

		dbSelectArea( cAliasSD3 )
		dbGoTop()
		
		If !EoF()
			// Atualiza a TQN com o NUMSEQ e EMISSÃO que resultou da query anterior.
			cQuery := "UPDATE " + retSQLName( "TQN" ) + " SET TQN_NUMSEQ = '" + ( cAliasSD3 )->NUMSEQ + "',"
			cQuery += " TQN_DTCON = '" + ( cAliasSD3 )->EMISSAO + "' WHERE"
			cQuery += " TQN_NABAST = '" + aUpdate[nG, 2] + "' AND TQN_QUANT = '" + cValToChar(aUpdate[nG, 5]) + "' AND"
			cQuery += " TQN_FILIAL = '" + aUpdate[nG, 1] + "' AND TQN_CCUSTO = '" + aUpdate[nG, 6] + "' AND"
			cQuery += " TQN_DTABAS = '" + aUpdate[nG, 3] + "' AND D_E_L_E_T_ <> '*'"
			TCSQLExec( cQuery )
		Else
			// Se houver mais de um registro, adiciono no array que armazenará os abastecimentos 
			// que precisam ser verificados.
			aAdd(aProblem, { aUpdate[nG, 1], aUpdate[nG, 2], aUpdate[nG, 3],;
			                 aUpdate[nG, 5], aUpdate[nG, 6]} ) 
		EndIf

		// Fecho a área
		(cAliasSD3)->(dbCloseArea())
		
	Next nG
	
	// Essa query seleciona todos os registros que precisam ser passadas pela rotina de 
	// conciliação.
	cQuery := "SELECT TQN1.TQN_FILIAL FILIAL, TQN1.TQN_NABAST NABAST, TQN1.TQN_DTABAS DTABAST,"
	cQuery += " TQI1.TQI_PRODUT PRODUT, TQN1.TQN_QUANT QUANT, TQN1.TQN_CCUSTO CCUSTO," 
 	cQuery += " TQN1.TQN_DTCON, TQN1.TQN_NUMSEQ"
	cQuery += " FROM " + retSQLName( "TQN" ) + " TQN1"
	cQuery += " INNER JOIN " + retSQLName( "TQI" ) + " TQI1"	
	cQuery += " ON (TQN1.TQN_FILIAL||TQN1.TQN_POSTO||TQN1.TQN_LOJA||TQN1.TQN_TANQUE = TQI1.TQI_FILIAL"
	cQuery += " ||TQI1.TQI_CODPOS||TQI1.TQI_LOJA||TQI1.TQI_TANQUE)"
	cQuery += " WHERE TQN1.D_E_L_E_T_=' '"
	cQuery += " AND TQI1.D_E_L_E_T_=' '"
	cQuery += " AND TQI1.TQI_PRODUT NOT IN ("
	cQuery += " SELECT D3_COD FROM " + retSQLName( "SD3" ) +" SD31 WHERE SD31.D_E_L_E_T_=' ' AND"
	cQuery += " SD31.D3_TM='999' AND SD31.D3_COD = TQI1.TQI_PRODUT "
	cQuery += " AND SD31.D3_QUANT = TQN1.TQN_QUANT AND SD31.D3_CF='RE0' AND SD31.D3_CC = TQN1.TQN_CCUSTO )"
	cQuery += " ORDER BY TQN1.TQN_FILIAL,TQN1.TQN_DTABAS"
	cQuery := changeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasPro, .T., .T. )
	
	dbSelectArea(cAliasPro)
	dbGoTop()
	
	// Adiciona no aProblem os abastecimentos que precisam ser conciliados.
	While !EoF()
		aAdd(aProblem, {( cAliasPro )->FILIAL, ( cAliasPro )->NABAST, ( cAliasPro )->DTABAST,;
			             ( cAliasPro )->QUANT,  ( cAliasPro )->CCUSTO} )
		NGDBSELSKIP( cAliasPro )
	EndDo
		
	If Len( aProblem ) > 0
		NGUpdObserv( STR0001 + STR0002 + STR0003 ) // ""Os seguintes abastecimentos" # "devem ser ajustados na rotina de" # " Conciliação: "    
		NGUpdObserv( STR0004 + STR0005 + STR0006 ) // "Filial - Nº Abastecimento " # "- Data do Abastecimento - " # "Quantidade - C. Custo"   
		For nG := 1 To Len( aProblem )
			NGUpdObserv( aProblem[ nG ][ 1 ] + " - " + aProblem[ nG ][ 2 ];
			   + " - " + DtoC(StoD(aProblem[ nG ][ 3 ])) + " - " + cValToChar(aProblem[ nG ][ 4 ]);
			   + " - " + aProblem[ nG ][ 5 ] )
		Next nG
	Else
		NGUpdObserv( STR0007 ) // "Não foi detectado nenhum registro que precise ser conciliado"
	EndIf
	
	RestArea( aArea )

Return Nil
