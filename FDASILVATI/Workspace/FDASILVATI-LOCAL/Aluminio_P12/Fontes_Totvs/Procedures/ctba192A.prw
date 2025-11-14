#INCLUDE "PROTHEUS.CH"

Static _AliasQry	:= {}
Static __nThread	:= Nil

/*-------------------------------------------------------------------------
Funcao		  : CTBA192A
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a excução da atualização de saldos de lote via multi-thread
-------------------------------------------------------------------------*/
Function CTBA192A(lAuto,cFilDe,cFilAte,dDataIni,dDataFim,nMoedaIni,nMoedaFim,cMoeda,cTpSald)
				  				                       
Local aSaveArea		:= GetArea()
Local lRet 			:= .T.

Default lAuto		:=	.F.

SaveInter()

// Efetua a exclusão das procedures antes da execução
lRet := CT192ASPCls()

// efetua a criação das procedures
If lRet
	lRet := CT192ASPCria()
Endif

If lRet
	// Atualizando o lote
	cAliasTRB := CTB192Qry(lAuto,cFilDe,cFilAte,dDataIni,dDataFim,nMoedaIni,nMoedaFim,cMoeda,cTpSald)
	
	If !Empty(cAliasTRB)

		// efetua a atualização via multi-thread		
		If !CTBA192THR(cAliasTrb)
			MsgAlert( "Erro na atualização de saldos via multi-thread" )
		Endif
		
		If Select(cAliasTrb) > 0
			DbSelectArea(cAliasTrb)
			DbCloseArea()
		Endif
	EndIf
Else
	Conout("Processo Interrompido na CTBA192A_ - Criacao de Procedures.")
Endif

RestInter()
RestArea(aSaveArea)

Return lRet


/*-------------------------------------------------------------------------
Funcao		  : CTB192Qry
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a motnagem da query para o processamento dos dados
-------------------------------------------------------------------------*/
Function CTB192Qry(lAuto,cFilDe,cFilAte,dDataIni,dDataFim,nMoedaIni,nMoedaFim,cMoeda,cTpSald)

Local cQuery	:= ""
Local cAliasQry	:= CriaTrab(,.F.)
Local lOk
Local nMvSoma		:= Getmv("MV_SOMA") //Determina se o lancam. tipo 3 ira ser somado 1 ou 2 vezes

cQuery += "	 SELECT FILIAL, DATA, LOTE, SBLOTE, TPSALD, VALORDEB, VALORCRD, VALORDIG, DOC, MOEDA" 
cQuery += "	 FROM ("

cQuery += "	 SELECT CT2_FILIAL FILIAL, CT2_DATA DATA, CT2_LOTE LOTE, CT2_SBLOTE SBLOTE"
cQuery += "	 		, CT2_TPSALD TPSALD"
cQuery += "		, SUM(CT2_VALOR * CASE WHEN CT2_DC = '1' OR CT2_DC = '3' THEN 1 ELSE 0 END) VALORDEB"
cQuery += "		, SUM(CT2_VALOR * CASE WHEN CT2_DC = '2' OR CT2_DC = '3' THEN 1 ELSE 0 END) VALORCRD"
cQuery += "		, SUM(	( CASE WHEN CT2_DC =  '3' AND "+ Str(nMvSoma) +" =  1  THEN CT2_VALOR     ELSE 0 END ) +" 
cQuery += "				( CASE WHEN CT2_DC =  '3' AND "+ Str(nMvSoma) +" <> 1  THEN CT2_VALOR * 2 ELSE 0 END ) +"
cQuery += "				( CASE WHEN CT2_DC <> '3'                			THEN CT2_VALOR     ELSE 0 END ) ) VALORDIG"
cQuery += "	 		, '      ' DOC, CT2_MOEDLC MOEDA"
cQuery += "	 	  FROM " + RetSQLName("CT2") 
cQuery += "	 	 WHERE  "
cQuery += "	 	  CT2_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' "

If dDataIni == dDataFim
	cQuery += " AND CT2_DATA = '" + DTOS(dDataIni) + "' "
Else
	cQuery += " AND CT2_DATA >= '" + DTOS(dDataIni) + "' "
	cQuery += " AND CT2_DATA <= '" + DTOS(dDataFim) + "' "
Endif
cQuery += " AND CT2_TPSALD = '" + cTpSald + "'"
cQuery += " AND D_E_L_E_T_ = ' ' "
cQuery += "	 GROUP BY CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_MOEDLC, CT2_TPSALD "

cQuery += "	 UNION ALL "

cQuery += "	 SELECT CT2_FILIAL FILIAL, CT2_DATA DATA, CT2_LOTE LOTE, CT2_SBLOTE SBLOTE " 
cQuery += "	 		, CT2_TPSALD TPSALD "
cQuery += "		, SUM(CT2_VALOR * CASE WHEN CT2_DC = '1' OR CT2_DC = '3' THEN 1 ELSE 0 END) VALORDEB"
cQuery += "		, SUM(CT2_VALOR * CASE WHEN CT2_DC = '2' OR CT2_DC = '3' THEN 1 ELSE 0 END) VALORCRD"
cQuery += "		, SUM(	( CASE WHEN CT2_DC =  '3' AND "+ Str(nMvSoma) +" =  1  THEN CT2_VALOR     ELSE 0 END ) +" 
cQuery += "				( CASE WHEN CT2_DC =  '3' AND "+ Str(nMvSoma) +" <> 1  THEN CT2_VALOR * 2 ELSE 0 END ) +"
cQuery += "				( CASE WHEN CT2_DC <> '3'                			THEN CT2_VALOR     ELSE 0 END ) ) VALORDIG"
cQuery += "	 		, CT2_DOC DOC, CT2_MOEDLC MOEDA"
cQuery += "	 	  FROM " + RetSQLName("CT2") 
cQuery += "	 	 WHERE  "
cQuery += "	 	  CT2_FILIAL BETWEEN '" + cFilDe + "' AND '" + cFilAte + "' "
If dDataIni == dDataFim
	cQuery += " AND CT2_DATA = '" + DTOS(dDataIni) + "' "
Else
	cQuery += " AND CT2_DATA >= '" + DTOS(dDataIni) + "' "
	cQuery += " AND CT2_DATA <= '" + DTOS(dDataFim) + "' "
Endif
cQuery += " AND CT2_TPSALD = '" + cTpSald + "'"
cQuery += " AND D_E_L_E_T_ = ' ' "

cQuery += "	 GROUP BY CT2_FILIAL, CT2_DATA, CT2_LOTE, CT2_SBLOTE, CT2_MOEDLC, CT2_TPSALD, CT2_DOC "
cQuery += "	 ) A "		

cQuery += "	 GROUP BY FILIAL, DATA, LOTE, SBLOTE, TPSALD, VALORDEB, VALORCRD, VALORDIG, DOC, MOEDA "
cQuery += "	 ORDER BY FILIAL, DATA, LOTE, SBLOTE, TPSALD, VALORDEB, VALORCRD, VALORDIG, DOC, MOEDA "

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0
	dbSelectArea(cAliasQry)
	dbCloseArea()
Endif

lOk := CtbSqlExec(cQuery)
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.F.)

If Select(cAliasQry) <= 0
	cAliasQry := ""
Else
	TcSetField(cAliasQry,"DATA","D",8,0)
	TcSetField(cAliasQry,"VALORDEB","N",17,2)
	TcSetField(cAliasQry,"VALORCRD","N",17,2)
	TcSetField(cAliasQry,"VALORDIG","N",17,2)	
Endif

Return cAliasQry


/*-------------------------------------------------------------------------
Funcao		  : CTBA192THR
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a chamada das threads
-------------------------------------------------------------------------*/
Static Function CTBA192THR(cAliasTrb)
Local lRet	:= .T.
Local oGrid	:= Nil
Local __nThread   := GetNewPar( "MV_CT350TH", 1 )

//Objeto do Controlador de Threads (Instancia para Execução das Threads)
oGrid := FWIPCWait():New("CTBA192THR"+cEmpAnt,10000)

//Inicia as Threads
oGrid:SetThreads(__nThread)

//Informa o Ambiente Para Execução da Thread
oGrid:SetEnvironment( cEmpAnt , cFilAnt )

//Função para ser executada na Thread
oGrid:Start("CTBA192PROC")

//Se der erro em alguma Thread sai imediatamente.	
oGrid:SetNoErrorStop(.T.)

If Select(cAliasTrb) > 0
	
	DbSelectArea(cAliasTrb)
	DbGoTop()

	While (cAliasTrb)->(!Eof())
		oGrid:Go( (cAliasTrb)->FILIAL, (cAliasTrb)->DATA, (cAliasTrb)->LOTE, (cAliasTrb)->SBLOTE, (cAliasTrb)->DOC, (cAliasTrb)->MOEDA, (cAliasTrb)->TPSALD, (cAliasTrb)->VALORDEB, (cAliasTrb)->VALORCRD, (cAliasTrb)->VALORDIG)

		(cAliasTrb)->(DbSkip())
	EndDo
Endif

If Select(cAliasTrb) > 0
	DbSelectArea(cAliasTrb)
	DbCloseArea()
Endif

//Fechamento das Threads Iniciadas (O método aguarda o encerramentos de todas as Threads antes de retornar ao controle.
oGrid:Stop()

cError := oGrid:GetError()
FreeObj(oGrid)
oGrid := Nil

If !Empty(cError)
	Help(,,"Error",,cError,1,0)
	lRet := .F.
Endif
			
Return lRet

/*-------------------------------------------------------------------------
Funcao		  : CTBA192PROC
Autor         : Renato Campos / Alexandre TOSTA
Data          : 12/09/2016
Uso           : Efetua a chamada da procedure de atualização dos saldos
-------------------------------------------------------------------------*/
Function CTBA192PROC( cFilProc, dData, cLote, cSbLote, cDoc, cMoeda, cTpSald, nValorDeb, nValorCred, nValorDig )
Local aRet := {}

//Default lDoc 		:= .F.
Default cFilProc	:= ""
Default dData		:= dDataBase
Default cLote 		:= ""
Default cSbLote		:= ""
Default cDoc		:= ""
Default cMoeda		:= ""
Default cTpSald		:= ""
Default nValorDeb	:= 0
Default nValorCred	:= 0
Default nValorDig  := 0 

// verifica se os parametros de chave foram informados
If Empty(dData) .Or. Empty(cLote) .Or. Empty(cSbLote) .Or. Empty(cMoeda) .Or. Empty(cTpSald)
	//If lDoc = .T. .And. Empty(Alltrim(cDoc)) 
		Conout( "Não foram informados os dados necessarios para a atualização dos saldos" )
		Return .F.
	//Endif	
Endif

//If !lDoc //CT6
If Empty(cDoc)
	cTabName := "CT6"
	aRet := TCSPEXEC( "CTBA192A_DEL"+cEmpAnt, cFilProc, dData, cLote, cSbLote, cDoc, cMoeda, cTpSald, cTabName )
	If Empty(aRet)				
		conout("Falha no Delete CT6 - CTBA192A_DEL"+cEmpAnt+" - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald )
		Return()
	Else
		conout("OK - Delete CT6 - CTBA192A_DEL"+cEmpAnt+" - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald ) 				 				
	Endif
	
	aRet := TCSPEXEC( "CTBA192A_CT6"+cEmpAnt, cFilProc, dData, cLote, cSbLote, cMoeda, cTpSald, nValorDeb, nValorCred, nValorDig )			
	If Empty(aRet)
		conout("Falha na chamada do processo - CTBA192A_CT6"+cEmpAnt+" - Procedure - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald )
		Return()
	 Else
	    conout("OK - chamada do processo - CTBA192A_CT6"+cEmpAnt+" - Procedure - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald )			     							
	Endif
Else //CTC
	cTabName := "CTC"
	aRet := TCSPEXEC( "CTBA192A_DEL"+cEmpAnt, cFilProc, dData, cLote, cSbLote, cDoc, cMoeda, cTpSald, cTabName )
	If Empty(aRet)				
		conout("Falha no Delete CTC - CTBA192A_DEL"+cEmpAnt+" - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald )
		Return()
	Else
		conout("OK - Delete CTC - CTBA192A_DEL"+cEmpAnt+" - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald ) 				 				
	Endif
	
	aRet := TCSPEXEC( "CTBA192A_CTC"+cEmpAnt, cFilProc, dData, cLote, cSbLote, cDoc, cMoeda, cTpSald, nValorDeb, nValorCred, nValorDig )
	If Empty(aRet)
		conout("Falha na chamada do processo - CTBA192A_CTC"+cEmpAnt+" - Procedure - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald )
		Return()
	 Else
	    conout("OK - chamada do processo - CTBA192A_CTC"+cEmpAnt+" - Procedure - Lote/SbLote/Doc/Moeda/TpSaldo: " + cLote +"/"+ cSbLote +"/"+ cDoc +"/"+ cMoeda +"/"+ cTpSald )			     							
	Endif
Endif

Return

/*-------------------------------------------------------------------------
Funcao		  : CtbSqlExec
Autor         : Renato Campos
Data          : 12/09/2016
Uso           : Executa a instrução de banco via TCSQLExec
-------------------------------------------------------------------------*/
Static Function CtbSqlExec( cStatement )
Local bBlock	:= ErrorBlock( { |e| ChecErro(e) } )
Local lRetorno := .T.

BEGIN SEQUENCE
	IF TcSqlExec(cStatement) <> 0
		UserException( "Erro na instrução de execução do SQL" + CRLF + TCSqlError()  + CRLF + ProcName(1) + CRLF + cStatement )
		lRetorno := .F.
	Endif
RECOVER
	lRetorno := .F.
END SEQUENCE
ErrorBlock(bBlock)

Return lRetorno


/*-------------------------------------------------------------------------
Funcao		  : CriaProcDEL
Autor         : Alexandre Tosta Ribeiro 
Data          : 26/09/2016
Uso           : Deleta Registros Tabela CTC / CT6 
-------------------------------------------------------------------------*/
Static Function CriaProcDEL(lAuto)

Local cQueryProc := ""
Local cRet 		 := ""
Local lRet		 := .T.

Default lAuto 	 := .F.

cQueryProc := " Create procedure CTBA192A_DEL"+cEmpAnt+CRLF
cQueryProc += " (  "+CRLF
cQueryProc += "    @IN_FILIAL     Char(08),"+CRLF 
cQueryProc += "    @IN_DATA       Char(08),"+CRLF 
cQueryProc += "    @IN_LOTE		  Char(06),"+CRLF 
cQueryProc += "    @IN_SBLOTE	  Char(03),"+CRLF 
cQueryProc += "    @IN_DOC		  Char(06),"+CRLF    
cQueryProc += "    @IN_MOEDA	  Char(02),"+CRLF 
cQueryProc += "    @IN_TPSALD     Char(01),"+CRLF
cQueryProc += "    @IN_CTABNAME   Char(03),"+CRLF   
cQueryProc += "    @OUT_RESULTADO Char(01) OutPut "
cQueryProc += "  )"+CRLF 
cQueryProc += " as"+CRLF 
cQueryProc += " -- Declaration of variables"+CRLF
cQueryProc += " DECLARE @iMinRecno	 Integer"+CRLF
cQueryProc += " DECLARE @iMaxRecno	 Integer"+CRLF
//cQueryProc += " DECLARE @cAux		 Char( 3 )"+CRLF

cQueryProc += " BEGIN"+CRLF
    
cQueryProc += "  IF  @IN_CTABNAME  = 'CTC' "+CRLF 
cQueryProc += "  BEGIN "+CRLF
cQueryProc += "       SELECT @iMinRecno  = ISNULL ( MIN ( R_E_C_N_O_ ), 0 ), @iMaxRecno  = ISNULL ( MAX ( R_E_C_N_O_ ), 0 )"+CRLF
cQueryProc += "    	    FROM " + RetSQLName("CTC")+CRLF 
cQueryProc += "         WHERE   CTC_FILIAL	= @IN_FILIAL"+CRLF 
cQueryProc += " 			and CTC_DATA	= @IN_DATA"+CRLF 
cQueryProc += " 			and CTC_LOTE	= @IN_LOTE"+CRLF
cQueryProc += " 			and CTC_SBLOTE	= @IN_SBLOTE"+CRLF
cQueryProc += " 			and CTC_DOC		= @IN_DOC"+CRLF			   		
cQueryProc += " 			and CTC_MOEDA	= @IN_MOEDA"+CRLF	
cQueryProc += " 			and CTC_TPSALD  = @IN_TPSALD"+CRLF
cQueryProc += " 			and D_E_L_E_T_  = ' '"+CRLF
cQueryProc += "       IF @iMinRecno  != 0"+CRLF 
cQueryProc += "       BEGIN"+CRLF 
cQueryProc += "          WHILE ( (@iMinRecno  <= @iMaxRecno ) )"+CRLF
cQueryProc += "          BEGIN"+CRLF
cQueryProc += "             begin tran"+CRLF 
cQueryProc += "                   BEGIN"+CRLF 
cQueryProc += "    	    			 DELETE FROM " + RetSQLName("CTC")+CRLF  
cQueryProc += "                       WHERE R_E_C_N_O_  between @iMinRecno and @iMinRecno  + 1024"+CRLF  
cQueryProc += " 						and CTC_FILIAL	= @IN_FILIAL"+CRLF 
cQueryProc += " 						and CTC_DATA	= @IN_DATA"+CRLF 
cQueryProc += " 						and CTC_LOTE	= @IN_LOTE"+CRLF
cQueryProc += " 						and CTC_SBLOTE	= @IN_SBLOTE"+CRLF
cQueryProc += " 						and CTC_DOC		= @IN_DOC"+CRLF			   		
cQueryProc += " 						and CTC_MOEDA	= @IN_MOEDA"+CRLF	
cQueryProc += " 						and CTC_TPSALD  = @IN_TPSALD"+CRLF 
cQueryProc += " 						and D_E_L_E_T_  = ' '"+CRLF
cQueryProc += "                   END"+CRLF 
cQueryProc += "             commit tran"+CRLF 
cQueryProc += "             Select @iMinRecno  = @iMinRecno  + 1024"+CRLF 
cQueryProc += "          END"+CRLF 
cQueryProc += "       END"+CRLF 
cQueryProc += "    END"+CRLF    
cQueryProc += " IF  (@IN_CTABNAME  = 'CT6' )"+CRLF 
cQueryProc += "  BEGIN"+CRLF 
//cQueryProc += "     Select @cAux  = 'CT6'"+CRLF 
cQueryProc += "       SELECT @iMinRecno  = ISNULL ( MIN ( R_E_C_N_O_ ), 0 ), @iMaxRecno  = ISNULL ( MAX ( R_E_C_N_O_ ), 0 )"+CRLF
cQueryProc += "    	   FROM " + RetSQLName("CT6")+CRLF 
cQueryProc += "         WHERE   CT6_FILIAL	= @IN_FILIAL"+CRLF 
cQueryProc += " 			and CT6_DATA	= @IN_DATA"+CRLF 
cQueryProc += " 			and CT6_LOTE	= @IN_LOTE"+CRLF
cQueryProc += " 			and CT6_SBLOTE	= @IN_SBLOTE"+CRLF
cQueryProc += " 			and CT6_MOEDA	= @IN_MOEDA"+CRLF	
cQueryProc += " 			and CT6_TPSALD  = @IN_TPSALD"+CRLF 
cQueryProc += " 			and D_E_L_E_T_  = ' '"+CRLF
cQueryProc += "       IF @iMinRecno  != 0"+CRLF 
cQueryProc += "       BEGIN"+CRLF 
cQueryProc += "          WHILE ( (@iMinRecno  <= @iMaxRecno ) )"+CRLF
cQueryProc += "          BEGIN"+CRLF
cQueryProc += "             begin tran"+CRLF 
cQueryProc += "                   BEGIN"+CRLF 
cQueryProc += "    	                DELETE FROM " + RetSQLName("CT6")+CRLF  
cQueryProc += "                       WHERE R_E_C_N_O_  between @iMinRecno and @iMinRecno  + 1024"+CRLF  
cQueryProc += " 						and CT6_FILIAL	= @IN_FILIAL"+CRLF 
cQueryProc += " 						and CT6_DATA	= @IN_DATA"+CRLF 
cQueryProc += " 						and CT6_LOTE	= @IN_LOTE"+CRLF
cQueryProc += " 						and CT6_SBLOTE	= @IN_SBLOTE"+CRLF
cQueryProc += " 						and CT6_MOEDA	= @IN_MOEDA"+CRLF	
cQueryProc += " 						and CT6_TPSALD  = @IN_TPSALD"+CRLF
cQueryProc += " 						and D_E_L_E_T_  = ' '"+CRLF
cQueryProc += "                   END"+CRLF 
cQueryProc += "             commit tran"+CRLF 
cQueryProc += "             Select @iMinRecno  = @iMinRecno  + 1024"+CRLF 
cQueryProc += "          END"+CRLF 
cQueryProc += "       END"+CRLF 
cQueryProc += "    END"+CRLF    

cQueryProc += " Select @OUT_RESULTADO  = '1'"+CRLF 

cQueryProc += " END"+CRLF 

cQueryProc := MsParse(cQueryProc,Alltrim(TcGetDB()))

If Empty( cQueryProc )
	If !lAuto
		MsgAlert("Procedure [ Processamento de Lançamento ] nao passou pelo Parse. CTBA192A_CT6"+cEmpAnt+CRLF+MsParseError(),"Erro")
		lRet := .F.
	Else
		Conout("Procedure [ Processamento de Lançamento ] nao passou pelo Parse. CTBA192A_CT6"+cEmpAnt+CRLF+MsParseError(),"Erro")
		lRet:= .F.
	Endif
Else
	If !TCSPExist( "CTBA192A_DEL"+cEmpAnt )
		cRet := TcSqlExec(cQueryProc)
		If cRet <> 0
			If !lAuto
				MsgAlert("Erro na criacao da procedure [ Processamento de Lançamento ] : CTBA192A_CT6"+cEmpAnt,"Erro")
				lRet:= .F.
			Else
				Conout("Erro na criacao da procedure [ Processamento de Lançamento ] : CTBA192A_CT6"+cEmpAnt,"Erro")
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

Return(lRet)

/*-------------------------------------------------------------------------
Funcao		  : CriaProcCT6
Autor         : Renato Campos / Alexandre Tosta 
Data          : 28/09/2016
Uso           : Executa a criação da procedure no banco - CT6
-------------------------------------------------------------------------*/

Static Function CriaPcCT6(lAuto)

Local cQueryProc := ""
Local cRet 		 := ""
Local lRet		 := .T.
Local nPTratRec  := 0

Default lAuto	:=	.F.

//Cria a Procedure xFilial_
If !TCSPExist( "XFILIAL_"+cEmpAnt )
	lRet := Filial192()
Endif

If lRet 
	cQueryProc := " Create procedure CTBA192A_CT6"+cEmpAnt+CRLF
	cQueryProc += " (  "+CRLF
	cQueryProc += "    @IN_FILIAL   Char(08),"+CRLF 
	cQueryProc += "    @IN_DATA     Char(08),"+CRLF
	cQueryProc += "    @IN_LOTE		Char(06),"+CRLF
	cQueryProc += "    @IN_SBLOTE	Char(03),"+CRLF
	cQueryProc += "    @IN_MOEDA	Char(02),"+CRLF 
	cQueryProc += "    @IN_TPSALD   Char(01),"+CRLF 
	cQueryProc += "    @IN_VALORDEB Float,"+CRLF 
	cQueryProc += "    @IN_VALORCRD Float,"+CRLF 
	cQueryProc += "    @IN_VALORDIG Float,"+CRLF
	cQueryProc += "    @OUT_RESULTADO Char(01) OutPut "+CRLF   
	cQueryProc += "  )"+CRLF 
	cQueryProc += " as"+CRLF 
	    
	cQueryProc += " DECLARE @iRecno			Integer"+CRLF 
	cQueryProc += " DECLARE @cFilial_CT6	Char( 8)"+CRLF
	cQueryProc += " DECLARE @cAux			VarChar( 03 )"+CRLF
	  
	cQueryProc += " begin "+CRLF
	    
	cQueryProc += " Select @cAux  = 'CT6'"+CRLF
	cQueryProc += " Select @iRecno = 0"+CRLF 
	cQueryProc += " EXEC XFILIAL_"+cEmpAnt+" @cAux, @IN_FILIAL, @cFilial_CT6 output"+CRLF
		    
	cQueryProc += " SELECT @iRecno = ISNULL(R_E_C_N_O_ ,0) "+CRLF
	cQueryProc += " FROM " + RetSQLName("CT6")+CRLF 
	cQueryProc += " WHERE CT6_FILIAL	= @cFilial_CT6"+CRLF 
	cQueryProc += " AND CT6_DATA	= @IN_DATA"+CRLF 
	cQueryProc += " AND CT6_LOTE	= @IN_LOTE"+CRLF 
	cQueryProc += " AND CT6_SBLOTE	= @IN_SBLOTE"+CRLF    
	cQueryProc += " AND CT6_MOEDA	= @IN_MOEDA"+CRLF 
	cQueryProc += " AND CT6_TPSALD	= @IN_TPSALD"+CRLF 
	cQueryProc += " AND D_E_L_E_T_	= ' '"+CRLF
	
	cQueryProc += "  	IF (@iRecno <> 0)"+CRLF
	cQueryProc += " 	 BEGIN"+CRLF
	cQueryProc += " 		begin tran"+CRLF
	cQueryProc += "    	    UPDATE " + RetSQLName("CT6")+" SET CT6_DEBITO = CT6_DEBITO + @IN_VALORDEB"+CRLF
	cQueryProc += " 		                , CT6_CREDIT = CT6_CREDIT + @IN_VALORCRD"+CRLF
	cQueryProc += " 		                , CT6_DIG	 = @IN_VALORDIG"+CRLF
	cQueryProc += " 		 WHERE R_E_C_N_O_ = @iRecno"+CRLF
	cQueryProc += " 		commit tran"+CRLF
	cQueryProc += " 	 END"+CRLF
	cQueryProc += " 	ELSE"+CRLF
	cQueryProc += " 	 BEGIN"+CRLF
	cQueryProc += "             select @iRecno = @iRecno + 1 "+ CRLF
	cQueryProc += " 			##TRATARECNO @iRecno\"+CRLF
	cQueryProc += " 			begin tran"+CRLF
	cQueryProc += "             Insert into " + RetSQLName("CT6")+CRLF 
	cQueryProc += " 				 ( 	CT6_FILIAL, CT6_DATA,   CT6_LOTE,   CT6_SBLOTE,"+CRLF
	cQueryProc += " 					CT6_MOEDA,  CT6_TPSALD, CT6_DEBITO, CT6_CREDIT,"+CRLF
	cQueryProc += " 					CT6_STATUS, CT6_DIG,    R_E_C_N_O_ )"+CRLF
	cQueryProc += " 			values(  @cFilial_CT6, @IN_DATA,   @IN_LOTE,   @IN_SBLOTE,"+CRLF
	cQueryProc += " 			 		 @IN_MOEDA,  @IN_TPSALD, @IN_VALORDEB, @IN_VALORCRD,"+CRLF
	cQueryProc += " 					 '1', @IN_VALORDIG,    @iRecno  )"+CRLF
	cQueryProc += " 			commit tran"+CRLF
	cQueryProc += "			    ##FIMTRATARECNO"+CRLF		 
	cQueryProc += " 	 END"+CRLF
	
	cQueryProc += " 	Select @OUT_RESULTADO  = '1' "+CRLF
	
	cQueryProc += " End"+CRLF
	
	cQueryProc := CtbAjustaP(.T., cQueryProc, @nPTratRec)
	cQueryProc := MsParse( cQueryProc, If( Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB()) ) )
	cQueryProc := CtbAjustaP(.F., cQueryProc, nPTratRec)
	
	If Empty( cQueryProc )
		If !lAuto
			MsgAlert("Procedure [ Processamento de Lançamento ] nao passou pelo Parse. CTBA192A_CT6"+cEmpAnt+CRLF+MsParseError(),"Erro")
			lRet := .F.
		Else
			Conout("Procedure [ Processamento de Lançamento ] nao passou pelo Parse. CTBA192A_CT6"+cEmpAnt+CRLF+MsParseError(),"Erro")
			lRet := .F.
		Endif
	Else
		If !TCSPExist( "CTBA192A_CT6"+cEmpAnt )
			cRet := TcSqlExec(cQueryProc)
			If cRet <> 0
				If !lAuto
					MsgAlert("Erro na criacao da procedure [ Processamento de Lançamento ] : CTBA192A_CT6"+cEmpAnt,"Erro")
					lRet:= .F.
				Else
					Conout("Erro na criacao da procedure [ Processamento de Lançamento ] : CTBA192A_CT6"+cEmpAnt,"Erro")
					lRet:= .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
Return(lRet)


/*-------------------------------------------------------------------------
Funcao		  : CriaPcCTC
Autor         : Renato Campos / Alexandre Tosta 
Data          : 28/09/2016
Uso           : Executa a criação da procedure no banco - CTC
-------------------------------------------------------------------------*/
Static Function CriaPcCTC(lAuto)

Local cQueryProc := ""
Local cRet 		 := ""
Local lRet		 := .T.
Local nPTratRec  := 0

Default lAuto	:=	.F.

//Cria a Procedure xFilial_
If !TCSPExist( "XFILIAL_"+cEmpAnt )
	lRet := Filial192()
Endif

If lRet
	cQueryProc := " Create procedure CTBA192A_CTC"+cEmpAnt+CRLF
	cQueryProc += " (  "+CRLF
	cQueryProc += "    @IN_FILIAL   Char(08),"+CRLF 
	cQueryProc += "    @IN_DATA     Char(08), "+CRLF
	cQueryProc += "    @IN_LOTE		Char(06), "+CRLF
	cQueryProc += "    @IN_SBLOTE	Char(03), "+CRLF
	cQueryProc += "    @IN_DOC		Char(06),    "+CRLF
	cQueryProc += "    @IN_MOEDA	Char(02), "+CRLF
	cQueryProc += "    @IN_TPSALD   Char(01),"+CRLF 
	cQueryProc += "    @IN_VALORDEB Float,"+CRLF 
	cQueryProc += "    @IN_VALORCRD Float,"+CRLF
	cQueryProc += "    @IN_VALORDIG Float,"+CRLF
	cQueryProc += "    @OUT_RESULTADO Char(01) OutPut"+CRLF   
	cQueryProc += "  ) "+CRLF
	cQueryProc += " as "+CRLF
	    
	cQueryProc += " DECLARE @iRecno			Integer"+CRLF 
	cQueryProc += " DECLARE @cFilial_CTC	Char( 8 )"+CRLF
	cQueryProc += " DECLARE @cAux			VarChar( 03 )"+CRLF
	 
	cQueryProc += " begin "+CRLF
	    
	cQueryProc += "  Select @cAux  = 'CTC'"+CRLF 
	cQueryProc += "  Select @iRecno = 0"+CRLF
	cQueryProc += " EXEC XFILIAL_"+cEmpAnt+" @cAux, @IN_FILIAL, @cFilial_CTC output"+CRLF	    
	//cQueryProc += "   SELECT ISNULL(R_E_C_N_O_ ,0) RECNO"+CRLF
	cQueryProc += "   SELECT @iRecno = ISNULL(R_E_C_N_O_ ,0) "+CRLF
	cQueryProc += "     FROM " + RetSQLName("CTC")+CRLF
	cQueryProc += "    WHERE CTC_FILIAL	= @cFilial_CTC"+CRLF
	cQueryProc += "     AND CTC_DATA	= @IN_DATA"+CRLF 
	cQueryProc += "     AND CTC_LOTE	= @IN_LOTE "+CRLF
	cQueryProc += "     AND CTC_SBLOTE	= @IN_SBLOTE "+CRLF
	cQueryProc += "     AND CTC_DOC		= @IN_DOC"+CRLF
	cQueryProc += "     AND CTC_MOEDA	= @IN_MOEDA "+CRLF
	cQueryProc += "     AND CTC_TPSALD	= @IN_TPSALD "+CRLF
	cQueryProc += "     AND D_E_L_E_T_	= ' '"+CRLF
	 
	cQueryProc += "   IF (@iRecno <> 0)"+CRLF
	cQueryProc += " 	BEGIN"+CRLF
	cQueryProc += " 		begin tran"+CRLF
	cQueryProc += "               UPDATE " + RetSQLName("CTC")+" SET CTC_DEBITO = CTC_DEBITO + @IN_VALORDEB"+CRLF
	cQueryProc += " 								, CTC_CREDIT = CTC_CREDIT + @IN_VALORCRD"+CRLF
	cQueryProc += " 								, CTC_DIG	 = @IN_VALORDIG"+CRLF
	cQueryProc += " 				 WHERE R_E_C_N_O_ = @iRecno"+CRLF
	cQueryProc += " 		commit tran"+CRLF
				
	cQueryProc += " 	END"+CRLF
	cQueryProc += "  ELSE"+CRLF
	cQueryProc += " 	BEGIN"+CRLF
	cQueryProc += "             select @iRecno = @iRecno + 1 "+ CRLF
	cQueryProc += " 		##TRATARECNO @iRecno\"+CRLF
	cQueryProc += " 			begin tran"+CRLF
	cQueryProc += "          Insert into " + RetSQLName("CTC")+CRLF
	cQueryProc += " 				 ( 	CTC_FILIAL, CTC_DATA,   CTC_LOTE,   CTC_SBLOTE, CTC_DOC,"+CRLF
	cQueryProc += " 					CTC_MOEDA,  CTC_TPSALD, CTC_DEBITO, CTC_CREDIT,"+CRLF
	cQueryProc += " 					CTC_STATUS, CTC_DIG,    R_E_C_N_O_ )"+CRLF
	cQueryProc += " 				values(  @cFilial_CTC, @IN_DATA, @IN_LOTE,   @IN_SBLOTE, @IN_DOC,"+CRLF
	cQueryProc += " 			 		 @IN_MOEDA,  @IN_TPSALD, @IN_VALORDEB, @IN_VALORCRD,"+CRLF
	cQueryProc += " 					 '1', @IN_VALORDIG,    @iRecno  ) "+CRLF
	cQueryProc += " 			commit tran		"+CRLF
	cQueryProc += " 			##FIMTRATARECNO "+CRLF
	cQueryProc += " 	END "+CRLF
	
	cQueryProc += " 	Select @OUT_RESULTADO  = '1'"+CRLF 
	
	cQueryProc += " End"+CRLF
	
	cQueryProc := CtbAjustaP(.T., cQueryProc, @nPTratRec)
	cQueryProc := MsParse( cQueryProc, If( Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB()) ) )
	cQueryProc := CtbAjustaP(.F., cQueryProc, nPTratRec)
	
	If Empty( cQueryProc )
		If !lAuto
			MsgAlert("Procedure [ Processamento de Lançamento ] nao passou pelo Parse. CTBA192A_CTC"+cEmpAnt+CRLF+MsParseError(),"Erro")
			lRet := .F.
		Else
			Conout("Procedure [ Processamento de Lançamento ] nao passou pelo Parse. CTBA192A_CTC"+cEmpAnt+CRLF+MsParseError(),"Erro")
			lRet := .F.
		Endif
	Else
		If !TCSPExist( "CTBA192A_CTC"+cEmpAnt )
			cRet := TcSqlExec(cQueryProc)
			If cRet <> 0
				If !lAuto
					MsgAlert("Erro na criacao da procedure [ Processamento de Lançamento ] : CTBA192A_CTC"+cEmpAnt,"Erro")
					lRet:= .F.
				Else
					Conout("Erro na criacao da procedure [ Processamento de Lançamento ] : CTBA192A_CTC"+cEmpAnt,"Erro")
					lRet:= .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
Return(lRet)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Filial()  ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a filial da tabela                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Filial()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SE5811Proc                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Filial192()
Local cQuery :=""
Local lRet   := .T.
Local nRet   := 0

cQuery :="Create procedure XFILIAL_"+cEmpAnt+CRLF
cQuery +=" ( "+CRLF
cQuery +="   @IN_ALIAS        Char(03),"+CRLF
cQuery +="   @IN_FILIALCOR    Char( " + StrZero(TamSX3("CT2_FILIAL")[1], 2) + " ),"+CRLF
cQuery +="   @OUT_FILIAL      Char( " + StrZero(TamSX3("CT2_FILIAL")[1], 2) + " ) OutPut"+CRLF
cQuery +=" )"+CRLF
cQuery +=" as"+CRLF

/* -------------------------------------------------------------------
    Versão      -  <v> Genérica </v>
    Assinatura  -  <a> 010 </a>
    Descricao   -  <d> Retorno o modo de acesso da tabela em questao </d>

    Entrada     -  <ri> @IN_ALIAS        - Tabela a ser verificada
                        @IN_FILIALCOR    - Filial corrente </ri>

    Saida       -  <ro> @OUT_FILIAL      - retorna a filial a ser utilizada </ro>
                   <o> brancos para modo compartilhado @IN_FILIALCOR para modo exclusivo </o>

    Responsavel :  <r> Alice Yaeko </r>
    Data        :  <dt> 14/12/10 </dt>
   
   X2_CHAVE X2_MODO X2_MODOUN X2_MODOEMP X2_TAMFIL X2_TAMUN X2_TAMEMP
   -------- ------- --------- ---------- --------- -------- ---------
   CT2      E       E         E          3.0       3.0        2.0       
      X2_CHAVE   - Tabela
      X2_MODO    - Comparti/o da Filial, 'E' exclusivo e 'C' compartilhado
      X2_MODOUN  - Comparti/o da Unidade de Negócio, 'E' exclusivo e 'C' compartilhado
      X2_MODOEMP - Comparti/o da Empresa, 'E' exclusivo e 'C' compartilhado
      X2_TAMFIL  - Tamanho da Filial
      X2_TAMUN   - Tamanho da Unidade de Negocio
      X2_TAMEMP  - tamanho da Empresa
   
   Existe hierarquia no compartilhamento das entidades filial, uni// de negocio e empresa.
   Se a Empresa for compartilhada as demais entidades DEVEM ser compartilhadas
   Compartilhamentos e tamanhos possíveis
   compartilhaemnto         tamanho ( zero ou nao zero)
   EMP UNI FIL             EMP UNI FIL
   --- --- ---             --- --- ---
    C   C   C               0   0   X   -- 1 - somente filial
    E   C   C               0   X   X   -- 2 - filial e unidade de negocio
    E   E   C               X   0   X   -- 3 - empresa e filial
    E   E   E               X   X   X   -- 4 - empresa, unidade de negocio e filial
------------------------------------------------------------------- */
cQuery +="Declare @cModo    Char( 01 )"+CRLF
cQuery +="Declare @cModoUn  Char( 01 )"+CRLF
cQuery +="Declare @cModoEmp Char( 01 )"+CRLF
cQuery +="Declare @iTamFil  Integer"+CRLF
cQuery +="Declare @iTamUn   Integer"+CRLF
cQuery +="Declare @iTamEmp  Integer"+CRLF

cQuery +="begin"+CRLF
  
cQuery +="  Select @OUT_FILIAL = ' '"+CRLF
cQuery +="  Select @cModo = ' ', @cModoUn = ' ', @cModoEmp = ' '"+CRLF
cQuery +="  Select @iTamFil = 0, @iTamUn = 0, @iTamEmp = 0"+CRLF
  
cQuery +="  Select @cModo = X2_MODO,   @cModoUn = X2_MODOUN, @cModoEmp = X2_MODOEMP,"+CRLF
cQuery +="         @iTamFil = X2_TAMFIL, @iTamUn = X2_TAMUN, @iTamEmp = X2_TAMEMP"+CRLF
cQuery +="    From SX2"+cEmpAnt+"0"+CRLF
cQuery +="   Where X2_CHAVE = @IN_ALIAS"+CRLF
cQuery +="     and D_E_L_E_T_ = ' '"+CRLF
  
  /* --------------------------------------------------------------
      1 - somente FILIAL e de tamanho >= 2
     -------------------------------------------------------------- */
cQuery +="  If ( @iTamEmp = 0 and @iTamUn = 0 and @iTamFil >= 2) begin"+CRLF
cQuery +="    If @cModo = 'C' select @OUT_FILIAL = '  '"+CRLF
cQuery +="    else select @OUT_FILIAL = @IN_FILIALCOR"+CRLF
cQuery +="  end else begin"+CRLF
    /* -------------------------------------------------------------- 
       SITUACAO -> 2 UNIDADE DE NEGOCIO e FILIAL
       -------------------------------------------------------------- */
cQuery +="    If @iTamEmp = 0 begin"+CRLF
cQuery +="      If @cModoUn = 'E' begin"+CRLF
cQuery +="        If @cModo = 'E' select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamUn)||Substring( @IN_FILIALCOR, @iTamUn + 1, @iTamFil )"+CRLF
cQuery +="        else select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamUn)"+CRLF
cQuery +="      end"+CRLF
cQuery +="    end else begin"+CRLF
      /* -------------------------------------------------------------- 
         SITUACAO -> 4 EMPRESA, UNIDADE DE NEGOCIO e FILIAL
         -------------------------------------------------------------- */
cQuery +="      If @iTamUn > 0 begin"+CRLF
cQuery +="        If @cModoEmp = 'E' begin"+CRLF
cQuery +="          If @cModoUn = 'E' begin"+CRLF
cQuery +="            If @cModo = 'E' select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)||Substring(@IN_FILIALCOR, @iTamEmp+1, @iTamUn)||Substring( @IN_FILIALCOR, @iTamEmp+@iTamUn + 1, @iTamFil )"+CRLF
cQuery +="            else select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)||Substring(@IN_FILIALCOR, @iTamEmp+1, @iTamUn)"+CRLF
cQuery +="          end else begin"+CRLF
cQuery +="            select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)"+CRLF
cQuery +="          end"+CRLF
cQuery +="        end"+CRLF
cQuery +="      end else begin"+CRLF
        /* -------------------------------------------------------------- 
            SITUACAO -> 3 EMPRESA e FILIAL
           -------------------------------------------------------------- */
cQuery +="        If @cModoEmp = 'E' begin"+CRLF
cQuery +="          If @cModo = 'E' select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)||Substring( @IN_FILIALCOR, @iTamEmp+1, @iTamFil )"+CRLF
cQuery +="          else select @OUT_FILIAL = Substring(@IN_FILIALCOR, 1, @iTamEmp)"+CRLF
cQuery +="        end"+CRLF
cQuery +="      end"+CRLF
cQuery +="    end"+CRLF
cQuery +="  end"+CRLF
cQuery +="end"+CRLF

cQuery := MsParse(cQuery,Alltrim(TcGetDB()))

If ExistProc( "XFILIAL" )
	nRet := TcSqlExec("DROP PROCEDURE XFILIAL_"+cEmpAnt)
	If nRet <> 0
		lRet := .F.
	EndIf
EndIf

If lRet
	nRet := TcSqlExec(cQuery)
	If nRet < 0
		lRet := .F.
	EndIf
Endif

Return(lRet)


Static Function CT192ASPCls() 
Local lRet	:= .T.

If lRet .And. TCSPExist( "CTBA192A_DEL"+cEmpAnt )
	lRet := ( TCSqlExec("DROP PROCEDURE CTBA192A_DEL"+cEmpAnt ) == 0 )
	If !lRet
		MsgAlert("Erro na exclusao da Procedure: CTBA192A_DEL - "+TcSqlError())
	EndIf			
Endif

If lRet .And. TCSPExist( "CTBA192A_CT6"+cEmpAnt )
	lRet := ( TCSqlExec("DROP PROCEDURE CTBA192A_CT6"+cEmpAnt ) == 0 )
	If !lRet
		MsgAlert("Erro na exclusao da Procedure: CTBA192A_CT6 - "+TcSqlError())
	EndIf
Endif

If lRet .And. TCSPExist( "CTBA192A_CTC"+cEmpAnt )
	lRet := ( TCSqlExec("DROP PROCEDURE CTBA192A_CTC"+cEmpAnt ) == 0 )
	If !lRet 
		MsgAlert("Erro na exclusao da Procedure: CTBA192A_CTC - "+TcSqlError())
	EndIf
Endif				

Return lRet


Static Function CT192ASPCria() 
Local lRet := .T.

lRet := lRet .And. CriaPcCTC(lAuto)
lRet := lRet .And. CriaPcCT6(lAuto)
lRet := lRet .And. CriaProcDEL(lAuto)

If !lRet
	MsgAlert("Erro na criação das Procedures de reprocessamento")
EndIf

Return lRet
