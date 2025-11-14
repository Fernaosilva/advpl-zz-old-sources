#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ UpdFinSinief  º Autor ³ Gustavo Henrique ºData ³ 30/01/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza base de dados SE5 e SE2 para compatibilizar os    º±±
±±º          ³ seguintes campos de acordo com o disposto na SINIEF:       º±±
±±º          ³ E5_DOCUMEN, E2_TITADT, E2_TITORIG e E2_TITPAI              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atualizador de versao                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdFinSinief()

Local cFiltro		:= ""
Local cAlias		:= ""   
Local cTitAdt		:= ""
Local cTitPai		:= ""
Local cTitOrig		:= ""       
Local cChvTit  		:= ""       
Local cFile			:= "NFEFIN"+cEmpAnt+"UPD.log"
Local cFilSE1     	:= xFilial("SE1")
Local cFilSE2		:= xFilial("SE2")

Local nHdlFile		:= 0
Local nTamPref		:= TamSX3("E2_PREFIXO")[1]							
Local nTamParc		:= TamSX3("E2_PARCELA")[1]							
Local nTamTipo		:= TamSX3("E2_TIPO")[1]								
Local nTamNumAtu	:= TamSX3("E2_NUM")[1]								// Tamanho do titulo atual
Local nTamNumAnt	:= 6												// Tamanho do titulo anterior jah gravado
Local nTamTitAnt	:= nTamPref+nTamNumAnt+nTamParc+nTamTipo			// Tamanho da chave do titulo anterior jah gravado
Local nTamTitAtu	:= nTamPref+nTamNumAtu+nTamParc+nTamTipo			// Tamanho da chave do titulo atual

Local nTamTitAdt	:= TamSX3("E2_TITADT")[1]
Local nTamTitOrig	:= TamSX3("E2_TITORIG")[1]
Local nTamTitPai	:= TamSX3("E2_TITPAI")[1]
Local nTamTitDoc	:= TamSX3("E5_DOCUMEN")[1]
    
Local nRecOri		:= 0

Local lE2TitPai		:= SE2->( FieldPos("E2_TITPAI") > 0 )				// Se existe campo E2_TITPAI (gerado por U_UPDFIN) na base processada 
Local lE2TitAdt		:= SE2->( FieldPos("E2_TITADT") > 0 )				// Se existe campo E2_TITADT (gerado por U_UPDFIN) na base processada
Local lSE1Excl		:= !Empty(cFilSE1)									// Indica se SE1 excluiva ou compartilhada
Local lSE2Excl		:= !Empty(cFilSE2)									// Indica se SE2 excluiva ou compartilhada

Local aSaveArea		:= GetArea()
Local aStru := {}
Local cNomArq     

#IFDEF TOP
	Local cSE5SQLName := RetSqlName("SE5")
	Local cSE2SQLName := RetSqlName("SE2")
#ELSE
	Local cIndex := ""
	Local nIndex := 0
#ENDIF

DbSelectArea("SE5")   
DbSetOrder(1)
If	Empty( xFilial("SE5") ) .And. File( cFile ) .Or.;	// Se o arquivo eh compartilhado e o arquivo de log existe (jah rodou) cancela.
	nTamNumAtu == nTamNumAnt	// Se o tamanho for o mesmo que o antigo, abandona pois nao houve alteracao
	Return .T.				
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho com o indice.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aStru,{"DTPROCES","D",8,0})
AADD(aStru,{"RecnoSE5","N",12,0}) 
AADD(aStru,{"RecnoSE2","N",12,0})
cNomArq := "PROCSINI"
If ! File(cNomArq+GetDBExtension())
	dbCreate(cNomArq,aStru)	
	dbUseArea( .T., , cNomArq, "TRB", .F. , .F. )
	RecLock("TRB",.T.)	
Else	
	dbUseArea( .T., , cNomArq, "TRB", .F. , .F. )			
Endif	

#IFDEF TOP
	cFiltro := "SELECT E5_FILIAL, E5_DOCUMEN, E5_RECPAG, E5_TIPODOC, E5_FILORIG, R_E_C_N_O_ RECNO"
    cFiltro += "FROM " + RetSQLName("SE5") + " "
	cFiltro += "WHERE "
	cFiltro += "E5_FILIAL = '" + xFilial("SE5") + "' AND "
	cFiltro += "E5_DOCUMEN != ' ' AND E5_MOTBX = 'CMP' AND E5_SITUACA != 'C' AND "
	cFiltro += "D_E_L_E_T_ = ' ' AND "	
	cFiltro += "R_E_C_N_O_ >= "	+ Alltrim(STR(TRB->RecnoSE5))	
	cFiltro += " ORDER BY R_E_C_N_O_ "
	cFiltro := ChangeQuery(cFiltro)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSE5", .F., .T.)
	cAlias	:= "TRBSE5"
#ELSE
	cIndex	:= CriaTrab(nil,.f.)
	cFiltro := 'E5_FILIAL == "' + xFilial("SE5") + '" .And. '
	cFiltro += 'E5_DOCUMEN != "' + Space(nTamTitDoc) + '" .And. E5_MOTBX == "CMP" .And. E5_SITUACA != "C" .And.'
	cFiltro += "R_E_C_N_O_ >= "	+ Alltrim(STR(TRB->RecnoSE5))
	
	IndRegua("SE5",cIndex,SE5->(IndexKey(1)),,cFiltro,"Selecionando Registros...")
	nIndex	:= RetIndex("SE5")
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndex+1)
	cAlias := "SE5"
#ENDIF	

SE1->( DbSetOrder(1) )
SE2->( DbSetOrder(1) )

// Reposiciona o registro no ultimo processado se a rotina já foi processada antes
dbSelectArea(cAlias)
DbGoTop()
	
UpdSet01(SE5->(LastRec())/2)

Do While (cAlias)->( !EoF() )

	UpdInc01("Updating SE5",.T.)

	If !PesqChvTit( .F., cAlias, (cAlias)->E5_DOCUMEN, cFilSE1, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu,;
					nTamParc, nTamTipo, nTamTitAtu,, lSE1Excl, lSE2Excl )
				  
		If PesqChvTit(	.T., cAlias, (cAlias)->E5_DOCUMEN, cFilSE1, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu,;
						nTamParc, nTamTipo, nTamTitAtu, @cChvTit, lSE1Excl, lSE2Excl )
			#IFDEF TOP        
				cQuery := "UPDATE " + cSE5SQLName
				cQuery += "   SET E5_DOCUMEN = '" + cChvTit + SubStr( (cAlias)->E5_DOCUMEN, nTamTitAnt+1, nTamTitDoc ) + "' "
				cQuery += "   WHERE R_E_C_N_O_ = " + LTrim(Str((cAlias)->RECNO))
				TcSqlExec(cQuery)
			#ELSE
				If Reclock( "SE5", .F. )
					SE5->E5_DOCUMEN := cChvTit + SubStr( SE5->E5_DOCUMEN, nTamTitAnt+1, nTamTitDoc )
					SE5->( MsUnLock() )
				EndIf 
			#ENDIF
		EndIf
		
	EndIf
	
	RecLock("TRB")
	TRB->RecnoSE5  := (cAlias)->Recno
	TRB->DTPROCES := Date()
	
	(cAlias)->( dbSkip() )

EndDo                       

#IFDEF TOP
	cFiltro := "SELECT E2_FILIAL, E2_TITORIG, E2_TITADT, E2_TITPAI, R_E_C_N_O_ RECNO "
	cFiltro += "FROM " + RetSQLName("SE2") + " "
	cFiltro += "WHERE "
	cFiltro += "E2_FILIAL = '" + cFilSE2 + "' AND "
	cFiltro += "( E2_TITORIG != ' ' "
	If lE2TitPai
	 	cFiltro += " OR E2_TITPAI != ' ' "
	EndIf
	If lE2TitAdt	
	 	cFiltro += " OR E2_TITADT != ' ' "
	EndIf
	cFiltro += ") AND "
	cFiltro += "D_E_L_E_T_ = ' ' AND "
	
	cFiltro += "R_E_C_N_O_ >= "	+ Alltrim(STR(TRB->RecnoSE2))	
	cFiltro += " ORDER BY R_E_C_N_O_ "
	
	cFiltro := ChangeQuery(cFiltro)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSE2", .F., .T.)
	cAlias := "TRBSE2"
#ELSE
	ChkFile("SE2",.F.,"TRBSE2")
	cIndex	:= CriaTrab(nil,.F.)
	cFiltro := 'E2_FILIAL == "' + cFilSE2 + '" .And. '
	cFiltro += "( E2_TITORIG != '"+Space(nTamTitOrig)+"'"
	If lE2TitPai
		cFiltro += " .Or. "
		cFiltro += "E2_TITPAI != '"+Space(nTamTitPai)+"'"
	EndIf
	If lE2TitAdt	
		cFiltro += " .Or. "
		cFiltro += "E2_TITADT != '"+Space(nTamTitAdt)+"'"
	EndIf
	cFiltro += " ) .And. " 
	cFiltro += "R_E_C_N_O_ >= "	+ Alltrim(STR(TRB->RecnoSE2))	
	
	IndRegua("TRBSE2",cIndex,SE2->(IndexKey(1)),,cFiltro,"Selecionando Registros...")
	nIndex	:= RetIndex("SE2","TRBSE2")
	dbSelectArea("TRBSE2")
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndex+1)
	cAlias := "TRBSE2"
#ENDIF

SE2->( dbSetOrder(1) )
dbGoTop()

// Reposiciona o registro no ultimo processado se a rotina já foi processada antes
dbSelectArea(cAlias)
DbGoTop()

UpdSet01( SE2->(LastRec()) / 2 )

Do While (cAlias)->( !EoF() )

	UpdInc01("Updating SE2",.T.)
       
    #IFDEF TOP               
		nRecOri := (cAlias)->RECNO	//Posiciono no SE2 a partir da Query
	#ELSE	
		nRecOri := (cAlias)->(Recno())	//Posiciono no SE2 a partir do TRB
		SE2->( dbGoTo( nRecOri ) )
	#ENDIF	
	
	If !Empty( (cAlias)->E2_TITORIG )
	
    	cTitOrig := (cAlias)->E2_TITORIG	

		If !PesqChvTit(	.F., "SE2", cTitOrig,,	cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu )
                      
			If PesqChvTit( .T., "SE2", cTitOrig,, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu, @cChvTit )
				#IFDEF TOP
					cQuery := "UPDATE " + cSE2SQLName 
					cQuery += "   SET E2_TITORIG = '" + cChvTit + SubStr( (cAlias)->E2_TITORIG, nTamTitAnt+1, nTamTitOrig ) + "' "
					cQuery += "   WHERE R_E_C_N_O_ = " + LTrim(Str(nRecOri))
					TcSqlExec(cQuery)
				#ELSE
					SE2->( dbGoTo( nRecOri ) )	// Posiciono no SE2 origem
					If Reclock( "SE2",.F. )
						SE2->E2_TITORIG := cChvTit + SubStr( SE2->E2_TITORIG, nTamTitAnt+1, nTamTitOrig )
						SE2->( MsUnLock() )
					EndIf				
				#ENDIF
			EndIf	
		EndIf
		
	EndIf

	If lE2TitPai .And. !Empty( (cAlias)->E2_TITPAI )

    	cTitPai := (cAlias)->E2_TITPAI

		If !PesqChvTit(	.F., "SE2", cTitPai,, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu )
                      
			If PesqChvTit( .T., "SE2", cTitPai,, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu, @cChvTit )
				#IFDEF TOP
					cQuery := "UPDATE " + cSE2SQLName 
					cQuery += "   SET E2_TITPAI = '" + cChvTit + SubStr( (cAlias)->E2_TITPAI, nTamTitAnt+1, nTamTitPai ) + "' "
					cQuery += "   WHERE R_E_C_N_O_ = " + LTrim(Str(nRecOri))
					TcSqlExec(cQuery)
				#ELSE
					SE2->( dbGoTo( nRecOri ) )	// Posiciono no SE2 origem
					If Reclock( "SE2", .F. )
						SE2->E2_TITPAI := cChvTit + SubStr( SE2->E2_TITPAI, nTamTitAnt+1, nTamTitPai )
						SE2->( MsUnLock() )
					EndIf
				#ENDIF
			EndIf

		EndIf
		
	EndIf
	
	If lE2TitAdt .And. !Empty( (cAlias)->E2_TITADT )

		cTitAdt := (cAlias)->E2_TITADT

		If !PesqChvTit(	.F., "SE2", cTitAdt,, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu )
               
			If PesqChvTit( .T., "SE2", cTitAdt,, cFilSE2, nTamPref, nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu, @cChvTit )
				#IFDEF TOP
					cQuery := "UPDATE " + cSE2SQLName 
					cQuery += "   SET E2_TITADT = '" + cChvTit + SubStr( (cAlias)->E2_TITADT, nTamTitAnt+1, nTamTitAdt ) + "'"
					cQuery += "   WHERE R_E_C_N_O_ = " + LTrim(Str(nRecOri))
					TcSqlExec(cQuery)
				#ELSE
					SE2->( dbGoTo( nRecOri ) )	// Posiciono no SE2 origem
					If Reclock( "SE2",.F. )
						SE2->E2_TITADT := cChvTit + SubStr( SE2->E2_TITADT, nTamTitAnt+1, nTamTitAdt )
						SE2->( MsUnLock() )
					EndIf                  
				#ENDIF
			EndIf

		EndIf
			
	EndIf
    
	RecLock("TRB")
	TRB->RecnoSE2 := (cAlias)->Recno
	TRB->DTPROCES := Date()

	(cAlias)->( dbSkip() )

EndDo                       
       
#IFNDEF TOP
	dbSelectArea("SE5")
	dbClearFil()
	RetIndex("SE5")
	If !Empty(cIndex)
		FErase(cIndex+OrdBagExt())
	Endif
	dbSetOrder(1)
	dbSelectArea("TRBSE2")
	dbCloseArea()
	If !Empty(cIndex)
		FErase(cIndex+OrdBagExt())
	Endif            
	dbSelectArea("SE2")
	dbClearFil()
	RetIndex("SE2")
	dbSetOrder(1)
#ELSE
	dbSelectArea("TRBSE2")
	dbCloseArea()
	dbSelectArea("TRBSE5")
	dbCloseArea()
	dbSelectArea("SE2")
	dbSetOrder(1)
#ENDIF

dbSelectArea("TRB")
dbCloseArea()

RestArea(aSaveArea)  

If Empty(xFilial("SE5")) .and. !File(cFile)		/// SE O SE1 ESTIVER COMPARTILHADO E NAO EXISTIR O ARQUIVO DE LOG EM DISCO
	nHdlFile := MsFCreate(cFile,0)				/// CRIA O ARQUIVO DE LOG (FLAG) PARA INDICAR QUE NAO DEVE PROCESSAR NOVAMENTE.
	If nHdlFile > 0
		FWrite(nHdlFile,"Este arquivo pode ser excluido apos a atualizacao de versao."+CHR(13)+CHR(10)+;
						"This file can be erased after the version update."+CHR(13)+CHR(10)+CHR(13)+CHR(10)+;
						"Arquivo SE5 - Empresa "+cEmpAnt +" - compartilhado - concluido."+CHR(13)+CHR(10)+;
						"SE5 File - Company "+cEmpAnt +" - shared - finished."+CHR(13)+CHR(10),312)
		FClose(nHdlFile)
	EndIf
EndIf

Return .T.                         




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PesqChvTit ºAutor ³ Gustavo Henrique   º Data ³  01/02/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Pesquisa chave atual ou chave anterior na base de dados    º±±
±±º          ³ de titulos a pagar/receber                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ EXPL1 - .T. : Encontrou a chave do titulo na base          º±±
±±º          ³         .F. : Nao encontrou a chave do titulo na base      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1  - Indicar se deve montar a chave com novo tamanho   º±±
±±º          ³          para o numero do titulo;                          º±±
±±º          ³ EXPC2  - Alias da tabela que contem a chave origem         º±±
±±º          ³ EXPC3  - Campo com a chave de origem                       º±±
±±º          ³ EXPC4  - Filial tabela SE1                                 º±±
±±º          ³ EXPC5  - Filial tabela SE2                                 º±±
±±º          ³ EXPN6  - Tamanho campo E2_PREFIXO                          º±±
±±º          ³ EXPN7  - Tamanho antigo do campo E2_NUM                    º±±
±±º          ³ EXPN8  - Tamanho atual do campo E2_NUM                     º±±
±±º          ³ EXPN9  - Tamanho campo E2_PARCELA                          º±±
±±º          ³ EXPN10 - Tamanho campo E2_TIPO                             º±±
±±º          ³ EXPN11 - Tamanho da chave para pesquisa na SE1/SE2         º±±
±±º          ³ EXPN12 - Chave alterada para gravacao no registro origem   º±±
±±º          ³ EXPN13 - Indicar se SE1 estah exclusiva                    º±±
±±º          ³ EXPN14 - Indicar se SE2 estah compartilhada                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Atualizador de Versao                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PesqChvTit( lMontaChv, cAlias, cCampo, cFilSE1, cFilSE2, nTamPref,;
							nTamNumAnt, nTamNumAtu, nTamParc, nTamTipo, nTamTitAtu,;
							cChvTit, lSE1Excl, lSE2Excl )
                         
Local lAchou := .F.

Default cChvTit := Left( cCampo, nTamTitAtu )

If lMontaChv
	cChvTit :=	SubStr( cCampo, 1, nTamPref ) +;
				PadR( SubStr( cCampo, nTamPref + 1, nTamNumAnt ), nTamNumAtu ) +;
				SubStr( cCampo, nTamPref + nTamNumAnt + 1, nTamParc ) +;
				SubStr( cCampo, nTamPref + nTamNumAnt + nTamParc + 1, nTamTipo )
EndIf
				        
If cAlias != "SE2"
	If (cAlias)->E5_RECPAG == "P"
		If (cAlias)->E5_TIPODOC == "ES"	
			lAchou := SE1->( dbSeek( cFilSE1 + cChvTit ) )
			If !lAchou .And. lSE1Excl
				lAchou := SE1->( dbSeek( (cAlias)->E5_FILORIG + cChvTit ) )
			EndIf
		Else
			lAchou := SE2->( dbSeek( cFilSE2 + cChvTit ) )
			If !lAchou .And. lSE2Excl
				lAchou := SE2->( dbSeek( (cAlias)->E5_FILORIG + cChvTit ) )
			EndIf				
		EndIf
	EndIf	
	If (cAlias)->E5_RECPAG == "R"
		If (cAlias)->E5_TIPODOC == "ES"
			lAchou := SE2->( dbSeek( cFilSE2 + cChvTit ) )
			If !lAchou .And. lSE2Excl
				lAchou := SE2->( dbSeek( (cAlias)->E5_FILORIG + cChvTit ) )
			EndIf
		Else
			lAchou := SE1->( dbSeek( cFilSE1 + cChvTit ) )
			If !lAchou .And. lSE1Excl
				lAchou := SE1->( dbSeek( (cAlias)->E5_FILORIG + cChvTit ) )
			EndIf
		EndIf	
	EndIf
Else
	lAchou := SE2->( dbSeek( cFilSE2 + cChvTit ) )
EndIf
                             
Return( lAchou )        

