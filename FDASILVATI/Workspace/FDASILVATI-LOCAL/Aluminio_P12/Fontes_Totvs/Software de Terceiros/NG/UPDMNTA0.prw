#INCLUDE 'Protheus.ch'
#DEFINE UPDVERSAO 3

User Function UPDMNTA0()

	Local cModulo := "MNT" 
	Local bPrepar := { || }
	Local nVersao := UPDVERSAO
	Local bFinish := { || fUPDMNTA0() }

	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return

//---------------------------------------------------------------------
/*{Protheus.doc} fUPDMNTA0
The magic begins here!

Função que corrige a tabela TAF, consistindo os dados deletados

@author Pablo Servin
@since  01/08/2014
@use	 SIGAMNT
@return NIL
//---------------------------------------------------------------------
*/
Static Function fUPDMNTA0( lRecurs )

	Local cQuery, cQuery1
	Local nG
	Local aArea := getArea()
	Local aCodNis := {}
	
	Private nTotalReg := 0

	aLvlCod := {}
	cAliasTAF := getNextAlias()

	// Seleciona o Cód. do Nível e o Nível superior dos registros
	// deletados.
	
	cQuery := " SELECT TAF1.TAF_CODNIV,TAF1.TAF_FILIAL FROM "+ retSQLName("TAF") +" TAF1 " 
	cQuery += " 	WHERE TAF1.D_E_L_E_T_ = '*' AND "
	cQuery += " 		(SELECT Count(*) FROM "+ retSQLName("TAF") +" TAF2 "
	cQuery += " 			WHERE TAF1.TAF_CODNIV = TAF2.TAF_CODNIV AND TAF2.D_E_L_E_T_ = '' AND TAF1.TAF_FILIAL = TAF2.TAF_FILIAL ) = 0 "
		

	cQuery := changeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTAF,.T.,.T.)
	
	dbSelectArea(cAliasTAF)
	dbGoTop()
	While !EoF()
	
		Aadd(aCodNis,{(cAliasTAF)->TAF_CODNIV,(cAliasTAF)->TAF_FILIAL}) 
		NGDBSELSKIP( cAliasTAF )
		
	End
	
	For nG := 1 to Len(aCodNis)
		// Atualiza os registros, deletando-os para consistir a base.	
		cQuery1 := "UPDATE " + retSQLName("TAF") + " SET"
		cQuery1 += " D_E_L_E_T_ = '*' WHERE TAF_NIVSUP = '" 
		cQuery1 += aCodNis[nG][1] + "' AND TAF_FILIAL = '"+ aCodNis[nG][2] +"'"
		cQuery1 += " And D_E_L_E_T_ = '' " 
		TCSQLEXEC(cQuery1)
		// Adiciona o nível verificado no array para controle da query.
		aAdd(aLvlCod, aCodNis[nG][1])
	Next nG
	
	If Len( aLvlCod ) > 0
		If nG == Len( aLvlCod )
			NGUpdObserv( "Foram consistidos " +;
		 					cValToChar( Len( aLvlCod ) ) +;
		 				   " Níveis da Árvore Lógica." )
		 	NGUpdObserv( "Níveis que foram corrigidos : " )
			For nG := 1 To Len( aLvlCod )
				NGUpdObserv( "Nível: " +;
								aLvlCod[ nG ] +;
							   "." )
			Next nG
		EndIf
	EndIf

	RestArea( aArea )

Return Nil