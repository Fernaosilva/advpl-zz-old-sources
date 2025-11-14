#include "totvs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCtCnt
Devolve os saldos e movimentos das entidades contábeis (conta, centro de custo, item contábil e classe de valor)

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custos
	ITEM		Código do item contábil
	CLVL		Código da classe de valor
	ANTSLD		Saldo anterior
	CRD			Crédito no período
	DEB			Débito no período
	MOV			Movimento no período
	ATUSLD		Saldo no fim do período


@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração

@return cRetAlias	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------   
Static aTables := {}

Function BIXCtCnt( dDataIni, dDataFim )
	Local cTabCTI		:= ""
	Local cTabCT4		:= ""
	Local cTabCT3		:= ""
	Local cTabCT7		:= ""
	Local cQuery		:= ""
	Local cRetAlias	:= getNextAlias()
                      
	cTabCTI := BIXCTI( dDataIni, dDataFim )
	cTabCT4 := BIXCT4( dDataIni, dDataFim, cTabCTI)
	cTabCT3 := BIXCT3( dDataIni, dDataFim, cTabCTI, cTabCT4)
	cTabCT7 := BIXCT7( dDataIni, dDataFim, cTabCTI, cTabCT4, cTabCT3)   
	 
	BIXPutGC( cTabCTI )
	BIXPutGC( cTabCT4 )	
	BIXPutGC( cTabCT3 )	
	BIXPutGC( cTabCT7 )

	cQuery := " SELECT CTI.CONTA, CTI.CUSTO, CTI.ITEM, CTI.CLVL, CTI.ANTSLD, CTI.CRD, CTI.DEB, CTI.MOV, CTI.ATUSLD FROM " + cTabCTI + " CTI "
	cQuery += " UNION "
	cQuery += " SELECT CT4.CONTA, CT4.CUSTO, CT4.ITEM, CT4.CLVL, CT4.ANTSLD, CT4.CRD, CT4.DEB, CT4.MOV, CT4.ATUSLD FROM " + cTabCT4 + " CT4 "
	cQuery += " UNION "
	cQuery += " SELECT CT3.CONTA, CT3.CUSTO, CT3.ITEM, CT3.CLVL, CT3.ANTSLD, CT3.CRD, CT3.DEB, CT3.MOV, CT3.ATUSLD FROM " + cTabCT3 + " CT3 "
	cQuery += " UNION "
	cQuery += " SELECT CT7.CONTA, CT7.CUSTO, CT7.ITEM, CT7.CLVL, CT7.ANTSLD, CT7.CRD, CT7.DEB, CT7.MOV, CT7.ATUSLD FROM " + cTabCT7 + " CT7 "

	cQuery := ChangeQuery(cQuery)
	
	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)
	DBSelectArea(cRetAlias)
Return cRetAlias


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCtCntO
Devolve os movimentos real, orçado, empenhado e previsto das entidades contábeis (conta, centro de custo, item contábil e classe de valor)

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custos
	ITEM		Código do item contábil
	CLVL		Código da classe de valor
	MOVORC		Movimento orçado no período
	MOVEMP		Movimento empenhado no período
	MOVREAL		Movimento real no período

@protected
@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração

@return cRetAlias	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Function BIXCtCntO( dDataIni, dDataFim )
	Local cTabCTI		:= ""
	Local cTabCT4		:= ""
	Local cTabCT3		:= ""
	Local cTabCT7		:= ""
	Local cQuery		:= ""
	Local cRetAlias	:= getNextAlias()

	cTabCTI := BIXCTIO( dDataIni, dDataFim )
	cTabCT4 := BIXCT4O( dDataIni, dDataFim, cTabCTI )
	cTabCT3 := BIXCT3O( dDataIni, dDataFim, cTabCTI, cTabCT4 )
	cTabCT7 := BIXCT7O( dDataIni, dDataFim, cTabCTI, cTabCT4, cTabCT3 )
     
 	BIXPutGC( cTabCTI )
	BIXPutGC( cTabCT4 )	
	BIXPutGC( cTabCT3 )	
	BIXPutGC( cTabCT7 ) 

	cQuery := "SELECT CONTA, CUSTO, ITEM, CLVL, "
	cQuery += "   SUM(CASE WHEN TPSALD = '0' THEN MOV ELSE 0 END) as MOVORC, "
	cQuery += "   SUM(CASE WHEN TPSALD = '4' THEN MOV ELSE 0 END) as MOVEMP, "
	cQuery += "   SUM(CASE WHEN TPSALD = '1' THEN MOV ELSE 0 END) as MOVREAL, "
	cQuery += "	SUM(CASE WHEN TPSALD = '2' THEN MOV ELSE 0 END) as MOVPREV	"
	cQuery += "FROM ("
	cQuery += "   SELECT CTI.CONTA, CTI.CUSTO, CTI.ITEM, CTI.CLVL, CTI.TPSALD, CTI.MOV FROM " + cTabCTI + " CTI "
	cQuery += "UNION "
	cQuery += "   SELECT CT4.CONTA, CT4.CUSTO, CT4.ITEM, CT4.CLVL, CT4.TPSALD, CT4.MOV FROM " + cTabCT4 + " CT4 "
	cQuery += "UNION "
	cQuery += "   SELECT CT3.CONTA, CT3.CUSTO, CT3.ITEM, CT3.CLVL, CT3.TPSALD, CT3.MOV FROM " + cTabCT3 + " CT3 "
	cQuery += "UNION "
	cQuery += "   SELECT CT7.CONTA, CT7.CUSTO, CT7.ITEM, CT7.CLVL, CT7.TPSALD, CT7.MOV FROM " + cTabCT7 + " CT7 "
	cQuery += ") tAux "
	cQuery += "GROUP BY CONTA, CUSTO, ITEM, CLVL"

	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)
	DBSelectArea(cRetAlias)
Return cRetAlias


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCtGerInd
Devolve os saldos e movimentos das contas gerenciais no mês de referência informado

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	MOVIMENTO	Movimento do período (CRÉDITOS - DÉBITOS)
	SALDOATU	Saldo no fim do período
	TIPOCONTA	'1' = Sintética, '2' = Analítica

@param cBook		Código do livro contábil
@param dDataIni	Data de início da consulta
@param dDataFim	Data de final da consulta

@return cArqTmp	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Function BIXCtGerInd( cBook, dDataIni, dDataFim )
	CTGerPlan(	  /*01*/,;
				  /*02*/,;
			      /*03*/,;
		          /*04*/.F.,;
		          /*05*/,;
		          /*06*/dDataIni,;
		          /*07*/dDataFim,;
		          /*08*/"CT7",;
		          /*09*/"",;
		          /*10*/"",;
		          /*11*/Repl("Z",Len(CT1->CT1_CONTA)),;
		          /*12*/"",;
		          /*13*/Repl("Z", Len(CTT->CTT_CUSTO)),;
		          /*14*/"",;
		          /*15*/Repl("Z", Len(CTD->CTD_ITEM)),;
		          /*16*/"",;
		          /*17*/Repl("Z", Len(CTH->CTH_CLVL)),;
		          /*18*/'01',;
		          /*19*/'1',;
		          /*20*/CTBSetOf(cBook),;
		          /*21*/,;
		          /*22*/"",;
		          /*23*/Repl("Z",20),;
		          /*24*/,;
		          /*25*/.T.,;
		          /*26*/,;
		          /*27*/,;
		          /*28*/'',;
		          /*29*/.F.,;
		          /*30*/,;
		          /*31*/1,;
		          /*32*/.T.,;
		          /*33*/,;
		          /*34*/,;
		          /*35*/,;
		          /*36*/,;
		          /*37*/,;
		          /*38*/,;
		          /*39*/,;
		          /*40*/,;
		          /*41*/,;
		          /*42*/,;
		          /*43*/,;
		          /*44*/,;
		          /*45*/,;
		          /*46*/.T.,;
		          /*47*/,;
		          /*48*/,;
		          /*49*/,;
		          /*50*/,;
		          /*51*/,;
		          /*52*/,;
		          /*53*/,;
		          /*54*/,;
		          /*55*/,;
		          /*56*/,;
		          /*57*/'01',;
		          /*58*/.F.,;
		          /*59*/,;
		          /*60*/,;
		          /*61*/.T.,;
		          /*62*/.T.,;
		          /*63*/,;
				  /*64*/,;
				  /*65*/,;
				  /*66*/,;
				  /*67*/.F.,;
				  /*68*/,;
				  /*69*/,;
			  	  /*70*/ )

	DBSelectArea("cArqTmp")
Return "cArqTmp"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCTI
Devolve os saldos e movimentos das classes de valor

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custo
	ITEM		Código do item contábil
	CLVL		Código da classe de valor
	ANTSLD		Saldo anterior
	CRD			Crédito no período
	DEB			Débito no período
	MOV			Movimento no período
	ATUSLD		Saldo no fim do período

@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração

@return cTabCTI	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCTI( dDataIni, dDataFim )
	Local cQuery		:= ""
	Local cTabCTI		:= BIXTblTmpAlias( )
	Local cAliasCTI	:= RetSqlName("CTI")
	Local cFilCTI		:= xFilial("CTI")
	Local lSQL			:= "SQL" $ TcGetDB()

	cQuery := " SELECT CTI.CTI_CONTA as CONTA, CTI.CTI_CUSTO as CUSTO,"
	cQuery += "   CTI.CTI_ITEM as ITEM, CTI.CTI_CLVL as CLVL,"
	cQuery += "   coalesce(t1.ANTCRD - t1.ANTDEB, 0) as ANTSLD,"
	cQuery += "	  CTI.CTI_ATUCRD - coalesce(t1.ANTCRD, 0) as CRD,"
	cQuery += "	  CTI.CTI_ATUDEB - coalesce(t1.ANTDEB, 0) as DEB,"
	cQuery += "	  CTI.CTI_ATUCRD - CTI.CTI_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) as MOV,"
	cQuery += "	  CTI.CTI_ATUCRD - CTI.CTI_ATUDEB as ATUSLD"     

	If lSQL	
		cQuery += " INTO " + cTabCTI
	EndIf
	
	cQuery += " FROM " + cAliasCTI + " CTI"
	cQuery += " LEFT JOIN ("
	cQuery += " SELECT CTI.CTI_CONTA as CONTA, CTI.CTI_CUSTO as CUSTO,"
	cQuery += "	  CTI.CTI_ITEM as ITEM, CTI.CTI_CLVL as CLVL,"
	cQuery += "	  CTI.CTI_ATUDEB as ANTDEB, CTI.CTI_ATUCRD as ANTCRD"
	cQuery += "	FROM " + cAliasCTI + " CTI"
	cQuery += "	WHERE CTI.CTI_TPSALD = '1' and"
	cQuery += "   CTI.CTI_MOEDA = '01' and"
	cQuery += "   CTI.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "   CTI.D_E_L_E_T_ = ' ' and"
	cQuery += "   CTI.R_E_C_N_O_ = ("
	cQuery += "      SELECT	MAX(CTI2.R_E_C_N_O_)"
	cQuery += "      FROM " + cAliasCTI + " CTI2"
	cQuery += "      WHERE CTI2.CTI_CONTA = CTI.CTI_CONTA and"
	cQuery += "         CTI2.CTI_CUSTO = CTI.CTI_CUSTO and"
	cQuery += "         CTI2.CTI_ITEM = CTI.CTI_ITEM and"
	cQuery += "         CTI2.CTI_CLVL = CTI.CTI_CLVL and"
	cQuery += "         CTI2.CTI_TPSALD = '1' and"
	cQuery += "         CTI2.CTI_MOEDA = '01' and"
	cQuery += "         CTI2.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "         CTI2.D_E_L_E_T_ = ' ' and"
	cQuery += "			CTI2.CTI_DATA = ( "
	cQuery += "      		SELECT	MAX(CTI2.CTI_DATA)"
	cQuery += "      		FROM " + cAliasCTI + " CTI2"
	cQuery += "      		WHERE CTI2.CTI_CONTA = CTI.CTI_CONTA and"
	cQuery += "         		CTI2.CTI_CUSTO = CTI.CTI_CUSTO and"
	cQuery += "         		CTI2.CTI_ITEM = CTI.CTI_ITEM and"
	cQuery += "         		CTI2.CTI_CLVL = CTI.CTI_CLVL and"
	cQuery += "         		CTI2.CTI_TPSALD = '1' and"
	cQuery += "         		CTI2.CTI_MOEDA = '01' and"
	cQuery += "         		CTI2.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "         		CTI2.D_E_L_E_T_ = ' ' and"
	cQuery += "         		CTI2.CTI_DATA < '" + dTos(dDataIni) + "'))"
	cQuery += " ) t1 on	t1.CONTA = CTI.CTI_CONTA and"
	cQuery += "   t1.CUSTO = CTI.CTI_CUSTO and"
	cQuery += "	  t1.ITEM = CTI.CTI_ITEM and"
	cQuery += "	  t1.CLVL = CTI.CTI_CLVL"
	cQuery += " WHERE CTI.CTI_TPSALD = '1' and"
	cQuery += "	  CTI.CTI_MOEDA = '01' and"
	cQuery += "	  CTI.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "	  CTI.D_E_L_E_T_ = ' ' and"
	cQuery += "   CTI.R_E_C_N_O_ = ("
	cQuery += "      SELECT	MAX(CTI2.R_E_C_N_O_)"
	cQuery += "      FROM " + cAliasCTI + " CTI2"
	cQuery += "      WHERE CTI2.CTI_CONTA = CTI.CTI_CONTA and"
	cQuery += "         CTI2.CTI_CUSTO = CTI.CTI_CUSTO and"
	cQuery += "         CTI2.CTI_ITEM = CTI.CTI_ITEM and"
	cQuery += "         CTI2.CTI_CLVL = CTI.CTI_CLVL and"
	cQuery += "         CTI2.CTI_TPSALD = '1' and"
	cQuery += "         CTI2.CTI_MOEDA = '01' and"
	cQuery += "         CTI2.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "         CTI2.D_E_L_E_T_ = ' ' and"
	cQuery += "			CTI2.CTI_DATA = ("
	cQuery += "      		SELECT	MAX(CTI2.CTI_DATA)"
	cQuery += "      		FROM " + cAliasCTI + " CTI2"
	cQuery += "      		WHERE CTI2.CTI_CONTA = CTI.CTI_CONTA and"
	cQuery += "         		CTI2.CTI_CUSTO = CTI.CTI_CUSTO and"
	cQuery += "         		CTI2.CTI_ITEM = CTI.CTI_ITEM and"
	cQuery += "         		CTI2.CTI_CLVL = CTI.CTI_CLVL and"
	cQuery += "         		CTI2.CTI_TPSALD = '1' and"
	cQuery += "         		CTI2.CTI_MOEDA = '01' and"
	cQuery += "         		CTI2.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "         		CTI2.D_E_L_E_T_ = ' ' and"
	cQuery += "         		CTI2.CTI_DATA <= '" + dTos(dDataFim) + "'))"	

	If !( lSQL )     
		cQuery := BIXCtbTable( cQuery, @cTabCTI, 1 ) 
	Else
		cQuery := ChangeQuery(cQuery)
		
		If ( TCSQLExec ( cQuery ) < 0 )
	 	 	Conout( TCSQLError() )
	 	 	MemoWrite( "BIXCTI.log", cQuery ) 	 	
	 	EndIf
	Endif
Return cTabCTI


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCT4
Devolve os saldos e movimentos dos itens contábeis

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custo
	ITEM		Código do item contábil
	CLVL		Em branco
	ANTSLD		Saldo anterior
	CRD			Crédito no período
	DEB			Débito no período
	MOV			Movimento no período
	ATUSLD		Saldo no fim do período

@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração
@param cTabCTI			Arquivo temporário (gerado com BIXCTI) com os saldos das entidades contábeis até o nível de classe de valor

@return cTabCT4	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCT4( dDataIni, dDataFim, cTabCTI)
	Local cQuery		:= ""
	Local cTabCT4		:= BIXTblTmpAlias( )
	Local cAliasCT4	:= retSqlName("CT4")
	Local cFilCT4		:= xFilial("CT4")
	Local lSQL			:= "SQL" $ TcGetDB()

	cQuery += " SELECT CT4.CT4_CONTA as CONTA, CT4.CT4_CUSTO as CUSTO,"
	cQuery += "   CT4.CT4_ITEM as ITEM, '" + space( TamSX3("CTI_CLVL")[1] ) + "' as CLVL,"
	cQuery += "   coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCTI.ANTSLD,0) as ANTSLD,"
	cQuery += "   CT4.CT4_ATUCRD - coalesce(t1.ANTCRD, 0) - coalesce(tCTI.CRD,0) as CRD,"
	cQuery += "   CT4.CT4_ATUDEB - coalesce(t1.ANTDEB, 0) - coalesce(tCTI.DEB,0) as DEB,"
	cQuery += "   CT4.CT4_ATUCRD - CT4.CT4_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCTI.MOV,0) as MOV,"
	cQuery += "   CT4.CT4_ATUCRD - CT4.CT4_ATUDEB - coalesce(tCTI.ATUSLD,0) as ATUSLD"    
	
	If lSQL
		cQuery += " INTO " + cTabCT4
	EndIf
		
	cQuery += " FROM " + cAliasCT4 + " CT4"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA, TMPAUX.CUSTO, TMPAUX.ITEM,"
	cQuery += "       SUM(TMPAUX.ANTSLD) as ANTSLD,"
	cQuery += "       SUM(TMPAUX.CRD) as CRD,"
	cQuery += "       SUM(TMPAUX.DEB) as DEB,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV,"
	cQuery += "       SUM(TMPAUX.ATUSLD) as ATUSLD"
	cQuery += "    FROM " + cTabCTI + " TMPAUX "
	cQuery += "    GROUP BY TMPAUX.CONTA, TMPAUX.CUSTO, TMPAUX.ITEM"
	cQuery += " ) tCTI on tCTI.CONTA = CT4.CT4_CONTA and"
	cQuery += "    tCTI.CUSTO = CT4.CT4_CUSTO and"
	cQuery += "    tCTI.ITEM = CT4.CT4_ITEM"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT CT4.CT4_CONTA as CONTA,"
	cQuery += "       CT4.CT4_CUSTO as CUSTO,"
	cQuery += "       CT4.CT4_ITEM as ITEM,"
	cQuery += "       CT4.CT4_ATUCRD as ANTCRD,"
	cQuery += "       CT4.CT4_ATUDEB as ANTDEB"
	cQuery += "    FROM " + cAliasCT4 + " CT4 "
	cQuery += "    WHERE CT4.CT4_TPSALD = '1' and"
	cQuery += "       CT4.CT4_MOEDA = '01' and"
	cQuery += "       CT4.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "       CT4.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT4.R_E_C_N_O_ = ("
	cQuery += "          SELECT	MAX(CT42.R_E_C_N_O_)"
	cQuery += "          FROM " + cAliasCT4 + " CT42"
	cQuery += "          WHERE CT42.CT4_CONTA = CT4.CT4_CONTA and"
	cQuery += "             CT42.CT4_CUSTO = CT4.CT4_CUSTO and"
	cQuery += "             CT42.CT4_ITEM = CT4.CT4_ITEM and"
	cQuery += "             CT42.CT4_TPSALD = '1' and"
	cQuery += "             CT42.CT4_MOEDA = '01' and"
	cQuery += "             CT42.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "             CT42.D_E_L_E_T_ = ' ' and"
	cQuery += "				CT42.CT4_DATA = ("
	cQuery += "          		SELECT	MAX(CT42.CT4_DATA)"
	cQuery += "          		FROM " + cAliasCT4 + " CT42"
	cQuery += "          		WHERE CT42.CT4_CONTA = CT4.CT4_CONTA and"
	cQuery += "             		CT42.CT4_CUSTO = CT4.CT4_CUSTO and"
	cQuery += "             		CT42.CT4_ITEM = CT4.CT4_ITEM and"
	cQuery += "             		CT42.CT4_TPSALD = '1' and"
	cQuery += "             		CT42.CT4_MOEDA = '01' and"
	cQuery += "             		CT42.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "             		CT42.D_E_L_E_T_ = ' ' and"
	cQuery += "             		CT42.CT4_DATA < '" + dTos(dDataIni) + "'))"	
	cQuery += " ) t1 on	t1.CONTA = CT4.CT4_CONTA and"
	cQuery += "    t1.CUSTO = CT4.CT4_CUSTO and"
	cQuery += "    t1.ITEM = CT4.CT4_ITEM"
	cQuery += " WHERE CT4.CT4_TPSALD = '1' and"
	cQuery += "    CT4.CT4_MOEDA = '01' and"
	cQuery += "    CT4.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "    CT4.D_E_L_E_T_ = ' ' and"
	cQuery += "    CT4.R_E_C_N_O_ = ("
	cQuery += "    	SELECT	MAX(CT42.R_E_C_N_O_)"
	cQuery += "     FROM " + cAliasCT4 + " CT42"
	cQuery += "     WHERE CT42.CT4_CONTA = CT4.CT4_CONTA and"
	cQuery += "     	CT42.CT4_CUSTO = CT4.CT4_CUSTO and"
	cQuery += "         CT42.CT4_ITEM = CT4.CT4_ITEM and"
	cQuery += "         CT42.CT4_TPSALD = '1' and"
	cQuery += "         CT42.CT4_MOEDA = '01' and"
	cQuery += "         CT42.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "         CT42.D_E_L_E_T_ = ' ' and"
	cQuery += "			CT42.CT4_DATA = ("
	cQuery += "       		SELECT MAX(CT42.CT4_DATA)"
	cQuery += "       		FROM " + cAliasCT4 + " CT42"
	cQuery += "       		WHERE	CT42.CT4_CONTA = CT4.CT4_CONTA and"
	cQuery += "          		CT42.CT4_CUSTO = CT4.CT4_CUSTO and"
	cQuery += "          		CT42.CT4_ITEM = CT4.CT4_ITEM and"
	cQuery += "          		CT42.CT4_TPSALD = '1' and"
	cQuery += "          		CT42.CT4_MOEDA = '01' and"
	cQuery += "          		CT42.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "          		CT42.D_E_L_E_T_ = ' ' and"
	cQuery += "          		CT42.CT4_DATA <= '" + dTos(dDataFim) + "'))"

	If !( lSQL )     
		cQuery := BIXCtbTable( cQuery, @cTabCT4, 1 ) 
	Else
		cQuery := ChangeQuery(cQuery)
	
		If ( TCSQLExec ( cQuery ) < 0 )
	 	 	Conout( TCSQLError() )
	 	 	MemoWrite( "BIXCT4.log", cQuery ) 	
	 	EndIf
	 Endif
Return cTabCT4


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCT3
Devolve os saldos e movimentos dos centros de custos

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custo
	ITEM		Em branco
	CLVL		Em branco
	ANTSLD		Saldo anterior
	CRD			Crédito no período
	DEB			Débito no período
	MOV			Movimento no período
	ATUSLD		Saldo no fim do período

@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração
@param cTabCTI			Arquivo temporário (gerado com BIXCTI) com os saldos das entidades contábeis até o nível de classe de valor
@param cTabCT4			Arquivo temporário (gerado com BIXCT4) com os saldos das entidades contábeis até o nível de item cotábil

@return cTabCT3	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCT3( dDataIni, dDataFim, cTabCTI, cTabCT4 )
	Local cQuery		:= ""
	Local cTabCT3		:= BIXTblTmpAlias( )
	Local cAliasCT3	:= retSqlName("CT3")
	Local cFilCT3		:= xFilial("CT3")
	Local lSQL			:= "SQL" $ TcGetDB()


	cQuery += " SELECT	CT3.CT3_CONTA as CONTA,"
	cQuery += "    CT3.CT3_CUSTO as CUSTO,"
	cQuery += "    '" + space( TamSX3("CTI_ITEM")[1] ) + "' as ITEM,"
	cQuery += "    '" + space( TamSX3("CTI_CLVL")[1] ) + "' as CLVL,"
	cQuery += "    coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT4.ANTSLD,0) - coalesce(tCTI.ANTSLD,0) as ANTSLD,"
	cQuery += "    CT3.CT3_ATUCRD - coalesce(t1.ANTCRD, 0) - coalesce(tCT4.CRD,0) - coalesce(tCTI.CRD,0) as CRD,"
	cQuery += "    CT3.CT3_ATUDEB - coalesce(t1.ANTDEB, 0) - coalesce(tCT4.DEB,0) - coalesce(tCTI.DEB,0) as DEB,"
	cQuery += "    CT3.CT3_ATUCRD - CT3.CT3_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT4.MOV,0) - coalesce(tCTI.MOV,0) as MOV,"
	cQuery += "    CT3.CT3_ATUCRD - CT3.CT3_ATUDEB - coalesce(tCT4.ATUSLD,0) - coalesce(tCTI.ATUSLD,0) as ATUSLD"
	
	If lSQL
		cQuery += " INTO " + cTabCT3
	EndIf
	
	cQuery += " FROM " + cAliasCT3 + " CT3"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       SUM(TMPAUX.ANTSLD) as ANTSLD,"
	cQuery += "       SUM(TMPAUX.CRD) as CRD,"
	cQuery += "       SUM(TMPAUX.DEB) as DEB,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV,"
	cQuery += "       SUM(TMPAUX.ATUSLD) as ATUSLD"
	cQuery += "    FROM " + cTabCTI + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO"
	cQuery += " ) tCTI on tCTI.CONTA = CT3.CT3_CONTA and"
	cQuery += "    tCTI.CUSTO = CT3.CT3_CUSTO"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       SUM(TMPAUX.ANTSLD) as ANTSLD,"
	cQuery += "       SUM(TMPAUX.CRD) as CRD,"
	cQuery += "       SUM(TMPAUX.DEB) as DEB,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV,"
	cQuery += "       SUM(TMPAUX.ATUSLD) as ATUSLD"
	cQuery += "   FROM " + cTabCT4 + " TMPAUX "
	cQuery += "   GROUP BY TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO"
	cQuery += " ) tCT4 on tCT4.CONTA = CT3.CT3_CONTA and"
	cQuery += "    tCT4.CUSTO = CT3.CT3_CUSTO"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT CT3.CT3_CONTA as CONTA,"
	cQuery += "       CT3.CT3_CUSTO as CUSTO,"
	cQuery += "       CT3.CT3_ATUDEB as ANTDEB,"
	cQuery += "       CT3.CT3_ATUCRD as ANTCRD"
	cQuery += "    FROM " + cAliasCT3 + " CT3"
	cQuery += "    WHERE CT3.CT3_TPSALD = '1' and"
	cQuery += "       CT3.CT3_MOEDA = '01' and"
	cQuery += "       CT3.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "       CT3.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT3.R_E_C_N_O_ = ("
	cQuery += "          SELECT	MAX(CT32.R_E_C_N_O_)"
	cQuery += "          FROM " + cAliasCT3 + " CT32"
	cQuery += "          WHERE CT32.CT3_CONTA = CT3.CT3_CONTA and"
	cQuery += "             CT32.CT3_CUSTO = CT3.CT3_CUSTO and"
	cQuery += "             CT32.CT3_TPSALD = '1' and"
	cQuery += "             CT32.CT3_MOEDA = '01' and"
	cQuery += "             CT32.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "             CT32.D_E_L_E_T_ = ' ' and"
	cQuery += "				CT32.CT3_DATA = ("
	cQuery += "          		SELECT	MAX(CT32.CT3_DATA)"
	cQuery += "          		FROM " + cAliasCT3 + " CT32"
	cQuery += "          		WHERE CT32.CT3_CONTA = CT3.CT3_CONTA and"
	cQuery += "             		CT32.CT3_CUSTO = CT3.CT3_CUSTO and"
	cQuery += "             		CT32.CT3_TPSALD = '1' and"
	cQuery += "             		CT32.CT3_MOEDA = '01' and"
	cQuery += "             		CT32.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "             		CT32.D_E_L_E_T_ = ' ' and"
	cQuery += "             		CT32.CT3_DATA < '" + dTos(dDataIni) + "'))"	
	cQuery += " ) t1 on	t1.CONTA = CT3.CT3_CONTA and"
	cQuery += "    t1.CUSTO = CT3.CT3_CUSTO"
	cQuery += " WHERE CT3.CT3_TPSALD = '1' and"
	cQuery += "    CT3.CT3_MOEDA = '01' and"
	cQuery += "    CT3.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "    CT3.R_E_C_N_O_ = ("
	cQuery += "			SELECT	MAX(CT32.R_E_C_N_O_)"
	cQuery += "         FROM " + cAliasCT3 + " CT32"
	cQuery += "         WHERE CT32.CT3_CONTA = CT3.CT3_CONTA and"
	cQuery += "         	CT32.CT3_CUSTO = CT3.CT3_CUSTO and"
	cQuery += "             CT32.CT3_TPSALD = '1' and"
	cQuery += "             CT32.CT3_MOEDA = '01' and"
	cQuery += "             CT32.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "             CT32.D_E_L_E_T_ = ' ' and"
	cQuery += "				CT32.CT3_DATA = ("
	cQuery += "       			SELECT MAX(CT32.CT3_DATA)"
	cQuery += "       			FROM " + cAliasCT3 + " CT32"
	cQuery += "       			WHERE	CT32.CT3_CONTA = CT3.CT3_CONTA and"
	cQuery += "          			CT32.CT3_CUSTO = CT3.CT3_CUSTO and"
	cQuery += "          			CT32.CT3_TPSALD = '1' and"
	cQuery += "          			CT32.CT3_MOEDA = '01' and"
	cQuery += "          			CT32.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "          			CT32.D_E_L_E_T_ = ' ' and"
	cQuery += "          			CT32.CT3_DATA <= '" + dTos(dDataFim) + "')) and"	
	cQuery += "    CT3.D_E_L_E_T_ = ' '"

	If !( lSQL )     
		cQuery := BIXCtbTable( cQuery, @cTabCT3, 1 ) 
	Else
		cQuery := ChangeQuery(cQuery)
	
		If ( TCSQLExec ( cQuery ) < 0 )
	 	 	Conout( TCSQLError() )
	 	 	MemoWrite( "BIXCT3.log", cQuery ) 	 	
	 	EndIf
	Endif   
Return cTabCT3


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCT7
Devolve os saldos e movimentos das contas contábeis

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Em branco
	ITEM		Em branco
	CLVL		Em branco
	ANTSLD		Saldo anterior
	CRD			Crédito no período
	DEB			Débito no período
	MOV			Movimento no período
	ATUSLD		Saldo no fim do período

@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração
@param cTabCTI			Arquivo temporário (gerado com BIXCTI) com os saldos das entidades contábeis até o nível de classe de valor
@param cTabCT4			Arquivo temporário (gerado com BIXCT4) com os saldos das entidades contábeis até o nível de item cotábil
@param cTabCT3			Arquivo temporário (gerado com BIXCT3) com os saldos das entidades contábeis até o nível de centro de custo

@return cTabCT7	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCT7( dDataIni, dDataFim, cTabCTI, cTabCT4, cTabCT3 )
	Local cQuery		:= ""
	Local cTabCT7		:= BIXTblTmpAlias( )
	Local cAliasCT7	:= retSqlName("CT7")
	Local cFilCT7		:= xFilial("CT7")
	Local lSQL			:= "SQL" $ TcGetDB()
	
	cQuery += " SELECT	CT7.CT7_CONTA as CONTA,"
	cQuery += "    '" + space( TamSX3("CTI_CUSTO")[1] ) + "' as CUSTO,"
	cQuery += "    '" + space( TamSX3("CTI_ITEM")[1] ) + "' as ITEM,"
	cQuery += "    '" + space( TamSX3("CTI_CLVL")[1] ) + "' as CLVL,"
	cQuery += "    coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT3.ANTSLD,0) - coalesce(tCT4.ANTSLD,0) - coalesce(tCTI.ANTSLD,0) as ANTSLD,"
	cQuery += "    CT7.CT7_ATUCRD - coalesce(t1.ANTCRD, 0) - coalesce(tCT3.CRD,0) - coalesce(tCT4.CRD,0) - coalesce(tCTI.CRD,0) as CRD,"
	cQuery += "    CT7.CT7_ATUDEB - coalesce(t1.ANTDEB, 0) - coalesce(tCT3.DEB,0) - coalesce(tCT4.DEB,0) - coalesce(tCTI.DEB,0) as DEB,"
	cQuery += "    CT7.CT7_ATUCRD - CT7.CT7_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT3.MOV,0) - coalesce(tCT4.MOV,0) - coalesce(tCTI.MOV,0) as MOV,"
	cQuery += "    CT7.CT7_ATUCRD - CT7.CT7_ATUDEB - coalesce(tCT3.ATUSLD,0) - coalesce(tCT4.ATUSLD,0) - coalesce(tCTI.ATUSLD,0) as ATUSLD"
	
	If lSQL
		cQuery += " INTO " + cTabCT7
	EndIf
	
	cQuery += " FROM " + cAliasCT7 + " CT7"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       SUM(TMPAUX.ANTSLD) as ANTSLD,"
	cQuery += "       SUM(TMPAUX.CRD) as CRD,"
	cQuery += "       SUM(TMPAUX.DEB) as DEB,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV,"
	cQuery += "       SUM(TMPAUX.ATUSLD) as ATUSLD"
	cQuery += "    FROM " + cTabCTI + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA"
	cQuery += " ) tCTI on tCTI.CONTA = CT7.CT7_CONTA"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       SUM(TMPAUX.ANTSLD) as ANTSLD,"
	cQuery += "       SUM(TMPAUX.CRD) as CRD,"
	cQuery += "       SUM(TMPAUX.DEB) as DEB,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV,"
	cQuery += "       SUM(TMPAUX.ATUSLD) as ATUSLD"
	cQuery += "    FROM " + cTabCT4 + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA"
	cQuery += " ) tCT4 on tCT4.CONTA = CT7.CT7_CONTA"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       SUM(TMPAUX.ANTSLD) as ANTSLD,"
	cQuery += "       SUM(TMPAUX.CRD) as CRD,"
	cQuery += "       SUM(TMPAUX.DEB) as DEB,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV,"
	cQuery += "       SUM(TMPAUX.ATUSLD) as ATUSLD"
	cQuery += "    FROM " + cTabCT3 + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA"
	cQuery += " ) tCT3 on tCT3.CONTA = CT7.CT7_CONTA"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT CT7.CT7_CONTA as CONTA,"
	cQuery += "       CT7.CT7_ATUDEB as ANTDEB,"
	cQuery += "       CT7.CT7_ATUCRD as ANTCRD"
	cQuery += "    FROM " + cAliasCT7 + " CT7"
	cQuery += "    WHERE CT7.CT7_TPSALD = '1' and"
	cQuery += "       CT7.CT7_MOEDA = '01' and"
	cQuery += "       CT7.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "       CT7.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT7.R_E_C_N_O_ = ("
	cQuery += "          SELECT MAX(CT72.R_E_C_N_O_)"
	cQuery += "          FROM " + cAliasCT7 + " CT72"
	cQuery += "          WHERE CT72.CT7_CONTA = CT7.CT7_CONTA and"
	cQuery += "             CT72.CT7_TPSALD = '1' and"
	cQuery += "             CT72.CT7_MOEDA = '01' and"
	cQuery += "             CT72.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "             CT72.D_E_L_E_T_ = ' ' and"
	cQuery += "				CT72.CT7_DATA = ( "
	cQuery += "          		SELECT MAX(CT72.CT7_DATA)"
	cQuery += "          		FROM " + cAliasCT7 + " CT72"
	cQuery += "          		WHERE CT72.CT7_CONTA = CT7.CT7_CONTA and"
	cQuery += "             		CT72.CT7_TPSALD = '1' and"
	cQuery += "             		CT72.CT7_MOEDA = '01' and"
	cQuery += "             		CT72.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "             		CT72.D_E_L_E_T_ = ' ' and"
	cQuery += "             		CT72.CT7_DATA < '" + dTos(dDataIni) + "'))"	
	cQuery += " ) t1 on	t1.CONTA = CT7.CT7_CONTA"
	cQuery += " WHERE CT7.CT7_TPSALD = '1' and"
	cQuery += "    CT7.CT7_MOEDA = '01' and"
	cQuery += "    CT7.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "    CT7.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT7.R_E_C_N_O_ = ("
	cQuery += "          SELECT MAX(CT72.R_E_C_N_O_)"
	cQuery += "          FROM " + cAliasCT7 + " CT72"
	cQuery += "          WHERE CT72.CT7_CONTA = CT7.CT7_CONTA and"
	cQuery += "             CT72.CT7_TPSALD = '1' and"
	cQuery += "             CT72.CT7_MOEDA = '01' and"
	cQuery += "             CT72.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "             CT72.D_E_L_E_T_ = ' ' and"
	cQuery += "				CT72.CT7_DATA = ("
	cQuery += "       			SELECT MAX(CT72.CT7_DATA)"
	cQuery += "       			FROM " + cAliasCT7 + " CT72"
	cQuery += "       			WHERE	CT72.CT7_CONTA = CT7.CT7_CONTA and"
	cQuery += "          			CT72.CT7_TPSALD = '1' and"
	cQuery += "          			CT72.CT7_MOEDA = '01' and"
	cQuery += "          			CT72.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "          			CT72.D_E_L_E_T_ = ' ' and"
	cQuery += "          			CT72.CT7_DATA <= '" + dTos(dDataFim) + "'))"
	
	If !( lSQL )     
		cQuery := BIXCtbTable( cQuery, @cTabCT7, 1 ) 
	Else
		cQuery := ChangeQuery(cQuery)

	 	If ( TCSQLExec ( cQuery ) < 0 )
	 	 	Conout( TCSQLError() )
	 	 	MemoWrite( "BIXCT7.log", cQuery ) 	 	
	 	EndIf
	Endif   
Return cTabCT7

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCTIO
Devolve os movimentos das classes de valor

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custo
	ITEM		Código do item contábil
	CLVL		Código da classe de valor
	MOVORC		Movimento orçado no período
	MOVEMP		Movimento empenhado no período
	MOVREAL	Movimento real no período
	MOVPREV	Movimento previsto no período

@protected
@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração

@return cTabCTI	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCTIO( dDataIni, dDataFim )
	Local cQuery		:= ""
	Local cTabCTI		:= BIXTblTmpAlias( )
	Local cAliasCTI	:= retSqlName("CTI")
	Local cFilCTI		:= xFilial("CTI")
	Local lSQL			:= "SQL" $ TcGetDB()
	
	cQuery += "	SELECT CTI.CTI_CONTA as CONTA,"
	cQuery += "    CTI.CTI_CUSTO as CUSTO,"
	cQuery += "    CTI.CTI_ITEM as ITEM,"
	cQuery += "    CTI.CTI_CLVL as CLVL,"
	cQuery += "    CTI.CTI_TPSALD AS TPSALD,"
	cQuery += "    CTI.CTI_ATUCRD - CTI.CTI_ATUDEB - coalesce(t1.MOV, 0) as MOV"  
	
	If lSQL
		cQuery += " INTO " + cTabCTI
	EndIf
	
	cQuery += "	FROM " + cAliasCTI + " CTI"
	cQuery += "	LEFT JOIN ("
	cQuery += "	SELECT CTI.CTI_CONTA as CONTA,"
	cQuery += "    CTI.CTI_CUSTO as CUSTO,"
	cQuery += "    CTI.CTI_ITEM as ITEM,"
	cQuery += "    CTI.CTI_CLVL as CLVL,"
	cQuery += "    CTI.CTI_TPSALD AS TPSALD,"
	cQuery += "    CTI.CTI_ATUCRD - CTI.CTI_ATUDEB as MOV"
	cQuery += "	FROM " + cAliasCTI + " CTI"
	cQuery += "	WHERE CTI.CTI_TPSALD  in ('0','1','2','4') and"
	cQuery += "    CTI.CTI_MOEDA = '01' and"
	cQuery += "    CTI.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "    CTI.D_E_L_E_T_ = ' ' and"
	cQuery += "    CTI.CTI_DATA = ("
	cQuery += "       SELECT MAX(CTI2.CTI_DATA)"
	cQuery += "       FROM " + cAliasCTI + " CTI2"
	cQuery += "       WHERE	CTI2.CTI_CONTA = CTI.CTI_CONTA and"
	cQuery += "          CTI2.CTI_CUSTO = CTI.CTI_CUSTO and"
	cQuery += "          CTI2.CTI_ITEM = CTI.CTI_ITEM and"
	cQuery += "          CTI2.CTI_CLVL = CTI.CTI_CLVL and"
	cQuery += "          CTI2.CTI_TPSALD = CTI.CTI_TPSALD and"
	cQuery += "          CTI2.CTI_MOEDA = '01' and"
	cQuery += "          CTI2.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "          CTI2.D_E_L_E_T_ = ' ' and"
	cQuery += "          CTI2.CTI_DATA < '" + dTos(dDataIni) + "')"
	cQuery += "	) t1 on	t1.CONTA = CTI.CTI_CONTA and"
	cQuery += "    t1.CUSTO = CTI.CTI_CUSTO and"
	cQuery += "    t1.ITEM = CTI.CTI_ITEM and"
	cQuery += "    t1.CLVL = CTI.CTI_CLVL and"
	cQuery += "    t1.TPSALD = CTI.CTI_TPSALD"
	cQuery += "	WHERE CTI.CTI_TPSALD  in ('0','1','2','4') and"
	cQuery += "    CTI.CTI_MOEDA = '01' and"
	cQuery += "    CTI.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "    CTI.D_E_L_E_T_ = ' ' and"
	cQuery += "    CTI.CTI_DATA = ("
	cQuery += "       SELECT MAX(CTI2.CTI_DATA)"
	cQuery += "       FROM " + cAliasCTI + " CTI2"
	cQuery += "       WHERE	CTI2.CTI_CONTA = CTI.CTI_CONTA and"
	cQuery += "          CTI2.CTI_CUSTO = CTI.CTI_CUSTO and"
	cQuery += "          CTI2.CTI_ITEM = CTI.CTI_ITEM and"
	cQuery += "          CTI2.CTI_CLVL = CTI.CTI_CLVL and"
	cQuery += "          CTI2.CTI_TPSALD = CTI.CTI_TPSALD and"
	cQuery += "          CTI2.CTI_MOEDA = '01' and"
	cQuery += "          CTI2.CTI_FILIAL = '" + cFilCTI + "' and"
	cQuery += "          CTI2.D_E_L_E_T_ = ' ' and"
	cQuery += "          CTI2.CTI_DATA <= '" + dTos(dDataFim) + "')"
	
	If !( lSQL )     
		cQuery := BIXCtbTable( cQuery, @cTabCTI, 2 ) 
	Else
		cQuery := ChangeQuery(cQuery)
	
	 	If ( TCSQLExec ( cQuery ) < 0 )
	 	 	Conout( TCSQLError() )
	 	 	MemoWrite( "BIXCTIO.log", cQuery ) 	 	
	 	EndIf
	EndIf 
Return cTabCTI


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCT4O
Devolve os movimentos dos itens contábeis

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custo
	ITEM		Código do item contábil
	CLVL		Em branco
	MOVORC		Movimento orçado no período
	MOVEMP		Movimento empenhado no período
	MOVREAL	Movimento real no período
	MOVPREV	Movimento previsto no período

@protected
@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração
@param cTabCTI	Arquivo temporário (gerado com BIXCTIO) com os movimentos das entidades contábeis até o nível de classe de valor

@return cTabCT4	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCT4O( dDataIni, dDataFim, cTabCTI )
	Local cQuery		:= ""
	Local cTabCT4		:= BIXTblTmpAlias( )
	Local cAliasCT4	:= retSqlName("CT4")
	Local cFilCT4		:= xFilial("CT4")
	Local lSQL			:= "SQL" $ TcGetDB()


	cQuery += " SELECT CT4.CT4_CONTA as CONTA,"
	cQuery += "    CT4.CT4_CUSTO as CUSTO,"
	cQuery += "    CT4.CT4_ITEM as ITEM,"
	cQuery += "    '" + space( TamSX3("CTI_CLVL")[1] ) + "' as CLVL,"
	cQuery += "    CT4.CT4_TPSALD AS TPSALD,"
	cQuery += "    CT4.CT4_ATUCRD - CT4.CT4_ATUDEB - coalesce(t1.MOV, 0) - coalesce(tCTI.MOV,0) as MOV" 
	
	If lSQL
		cQuery += " INTO " + cTabCT4
	EndIf
	
	cQuery += " FROM " + cAliasCT4 + " CT4"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       TMPAUX.ITEM,"
	cQuery += "       TMPAUX.TPSALD,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV"
	cQuery += "    FROM " + cTabCTI + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       TMPAUX.ITEM,"
	cQuery += "       TMPAUX.TPSALD"
	cQuery += " ) tCTI on tCTI.CONTA = CT4.CT4_CONTA and"
	cQuery += "    tCTI.CUSTO = CT4.CT4_CUSTO and"
	cQuery += "    tCTI.ITEM = CT4.CT4_ITEM and"
	cQuery += "    tCTI.TPSALD = CT4.CT4_TPSALD"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT CT4.CT4_CONTA as CONTA,"
	cQuery += "       CT4.CT4_CUSTO as CUSTO,"
	cQuery += "       CT4.CT4_ITEM as ITEM,"
	cQuery += "       CT4.CT4_TPSALD as TPSALD,"
	cQuery += "       CT4.CT4_ATUCRD - CT4.CT4_ATUDEB as MOV"
	cQuery += "    FROM " + cAliasCT4 + " CT4"
	cQuery += "    WHERE CT4.CT4_TPSALD in ('0','1','2','4') and"
	cQuery += "       CT4.CT4_MOEDA = '01' and"
	cQuery += "       CT4.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "       CT4.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT4.CT4_DATA = ("
	cQuery += "          SELECT	MAX(CT42.CT4_DATA)"
	cQuery += "          FROM " + cAliasCT4 + " CT42"
	cQuery += "          WHERE CT42.CT4_CONTA = CT4.CT4_CONTA and"
	cQuery += "             CT42.CT4_CUSTO = CT4.CT4_CUSTO and"
	cQuery += "             CT42.CT4_ITEM = CT4.CT4_ITEM and"
	cQuery += "             CT42.CT4_TPSALD = CT4.CT4_TPSALD and"
	cQuery += "             CT42.CT4_MOEDA = '01' and"
	cQuery += "             CT42.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "             CT42.D_E_L_E_T_ = ' ' and"
	cQuery += "             CT42.CT4_DATA < '" + dTos(dDataIni) + "')"
	cQuery += " ) t1 on	t1.CONTA = CT4.CT4_CONTA and"
	cQuery += "    t1.CUSTO = CT4.CT4_CUSTO and"
	cQuery += "    t1.ITEM = CT4.CT4_ITEM and"
	cQuery += "    t1.TPSALD = CT4.CT4_TPSALD"
	cQuery += " WHERE CT4.CT4_TPSALD in ('0','1','2','4') and"
	cQuery += "    CT4.CT4_MOEDA = '01' and"
	cQuery += "    CT4.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "    CT4.D_E_L_E_T_ = ' ' and"
	cQuery += "    CT4.CT4_DATA = ("
	cQuery += "       SELECT MAX(CT42.CT4_DATA)"
	cQuery += "       FROM " + cAliasCT4 + " CT42"
	cQuery += "       WHERE	CT42.CT4_CONTA = CT4.CT4_CONTA and"
	cQuery += "          CT42.CT4_CUSTO = CT4.CT4_CUSTO and"
	cQuery += "          CT42.CT4_ITEM = CT4.CT4_ITEM and"
	cQuery += "          CT42.CT4_TPSALD = CT4.CT4_TPSALD and"
	cQuery += "          CT42.CT4_MOEDA = '01' and"
	cQuery += "          CT42.CT4_FILIAL = '" + cFilCT4 + "' and"
	cQuery += "          CT42.D_E_L_E_T_ = ' ' and"
	cQuery += "          CT42.CT4_DATA <= '" + dTos(dDataFim) + "')"

	If !( lSQL )
		cQuery := BIXCtbTable( cQuery, @cTabCT4, 2 )
	Else
		cQuery := ChangeQuery(cQuery)
	
		If ( TCSQLExec ( cQuery ) < 0 )
			Conout( TCSQLError() )
			MemoWrite( "BIXCT4O.log", cQuery ) 
		EndIf
	EndIf
Return cTabCT4


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCT3O
Devolve os movimentos dos centros de custos

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Código do centro de custo
	ITEM		Em branco
	CLVL		Em branco
	MOVORC		Movimento orçado no período
	MOVEMP		Movimento empenhado no período
	MOVREAL	Movimento real no período
	MOVPREV	Movimento previsto no período

@protected
@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração
@param cTabCTI	Arquivo temporário (gerado com BIXCTIO) com os movimentos das entidades contábeis até o nível de classe de valor
@param cTabCT4	Arquivo temporário (gerado com BIXCT4O) com os movimentos das entidades contábeis até o nível de item cotábil

@return cTabCT3	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCT3O( dDataIni, dDataFim, cTabCTI, cTabCT4 )
	Local cQuery		:= ""
	Local cTabCT3		:= BIXTblTmpAlias( )
	Local cAliasCT3	:= retSqlName("CT3")
	Local cFilCT3		:= xFilial("CT3")	
	Local lSQL			:= "SQL" $ TcGetDB()
	
	cQuery += " SELECT	CT3.CT3_CONTA as CONTA,"
	cQuery += "    CT3.CT3_CUSTO as CUSTO,"
	cQuery += "    '" + space( TamSX3("CTI_ITEM")[1] ) + "' as ITEM,"
	cQuery += "    '" + space( TamSX3("CTI_CLVL")[1] ) + "' as CLVL,"
	cQuery += "    CT3.CT3_TPSALD AS TPSALD,"
	cQuery += "    CT3.CT3_ATUCRD - CT3.CT3_ATUDEB - coalesce(t1.MOV, 0) - coalesce(tCT4.MOV,0) - coalesce(tCTI.MOV,0) as MOV"  
	
	If lSQL
		cQuery += " INTO " + cTabCT3
	EndIf
	
	cQuery += " FROM " + cAliasCT3 + " CT3"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       TMPAUX.TPSALD,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV"
	cQuery += "    FROM " + cTabCTI + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       TMPAUX.TPSALD"
	cQuery += " ) tCTI on tCTI.CONTA = CT3.CT3_CONTA and"
	cQuery += "    tCTI.CUSTO = CT3.CT3_CUSTO and"
	cQuery += "    tCTI.TPSALD = CT3.CT3_TPSALD"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       TMPAUX.TPSALD,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV"
	cQuery += "    FROM " + cTabCT4 + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.CUSTO,"
	cQuery += "       TMPAUX.TPSALD"
	cQuery += " ) tCT4 on tCT4.CONTA = CT3.CT3_CONTA and"
	cQuery += "    tCT4.CUSTO = CT3.CT3_CUSTO and"
	cQuery += "    tCT4.TPSALD = CT3.CT3_TPSALD"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT CT3.CT3_CONTA as CONTA,"
	cQuery += "       CT3.CT3_CUSTO as CUSTO,"
	cQuery += "       CT3.CT3_TPSALD as TPSALD,"
	cQuery += "       CT3.CT3_ATUCRD - CT3.CT3_ATUDEB as MOV"
	cQuery += "    FROM " + cAliasCT3 + " CT3"
	cQuery += "    WHERE CT3.CT3_TPSALD in ('0','1','2','4') and"
	cQuery += "       CT3.CT3_MOEDA = '01' and"
	cQuery += "       CT3.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "       CT3.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT3.CT3_DATA = ("
	cQuery += "          SELECT MAX(CT32.CT3_DATA)"
	cQuery += "          FROM " + cAliasCT3 + " CT32"
	cQuery += "          WHERE CT32.CT3_CONTA = CT3.CT3_CONTA and"
	cQuery += "             CT32.CT3_CUSTO = CT3.CT3_CUSTO and"
	cQuery += "             CT32.CT3_TPSALD = CT3.CT3_TPSALD and"
	cQuery += "             CT32.CT3_MOEDA = '01' and"
	cQuery += "             CT32.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "             CT32.D_E_L_E_T_ = ' ' and"
	cQuery += "             CT32.CT3_DATA < '" + dTos(dDataIni) + "')"
	cQuery += " ) t1 on	t1.CONTA = CT3.CT3_CONTA and"
	cQuery += "    t1.CUSTO = CT3.CT3_CUSTO and"
	cQuery += "    t1.TPSALD = CT3.CT3_TPSALD"
	cQuery += " WHERE CT3.CT3_TPSALD in ('0','1','2','4') and"
	cQuery += "    CT3.CT3_MOEDA = '01' and"
	cQuery += "    CT3.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "    CT3.D_E_L_E_T_ = ' ' and"
	cQuery += "    CT3.CT3_DATA = ("
	cQuery += "       SELECT MAX(CT32.CT3_DATA)"
	cQuery += "       FROM " + cAliasCT3 + " CT32"
	cQuery += "       WHERE CT32.CT3_CONTA = CT3.CT3_CONTA and"
	cQuery += "          CT32.CT3_CUSTO = CT3.CT3_CUSTO and"
	cQuery += "          CT32.CT3_TPSALD = CT3.CT3_TPSALD and"
	cQuery += "          CT32.CT3_MOEDA = '01' and"
	cQuery += "          CT32.CT3_FILIAL = '" + cFilCT3 + "' and"
	cQuery += "          CT32.D_E_L_E_T_ = ' ' and"
	cQuery += "          CT32.CT3_DATA <= '" + dTos(dDataFim) + "')"

	If !( lSQL )
		cQuery := BIXCtbTable( cQuery, @cTabCT3, 2 )
	Else
		cQuery := ChangeQuery(cQuery)

		If ( TCSQLExec ( cQuery ) < 0 )
			Conout( TCSQLError() )
			MemoWrite( "BIXCT3O.log", cQuery ) 
		EndIf
	EndIf
	
Return cTabCT3


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCT7O
Devolve os movimentos das contas contábeis

É devolvido um arquivo temporário com os campos:
	CONTA		Código da conta
	CUSTO		Em branco
	ITEM		Em branco
	CLVL		Em branco
	MOVORC		Movimento orçado no período
	MOVEMP		Movimento empenhado no período
	MOVREAL	Movimento real no período
	MOVPREV	Movimento previsto no período

@protected
@param dDataIni		Data inicial da extração
@param dDataFim		Data final da extração
@param cTabCTI	Arquivo temporário (gerado com BIXCTIO) com os movimentos das entidades contábeis até o nível de classe de valor
@param cTabCT4	Arquivo temporário (gerado com BIXCT4O) com os movimentos das entidades contábeis até o nível de item cotábil
@param cTabCT3	Arquivo temporário (gerado com BIXCT3O) com os movimentos das entidades contábeis até o nível de centro de custo

@return cTabCT7	Nome do arquivo temporário
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCT7O( dDataIni, dDataFim, cTabCTI, cTabCT4, cTabCT3 )
	Local cQuery		:= ""
	Local cTabCT7		:= BIXTblTmpAlias( )
	Local cAliasCT7	:= retSqlName("CT7")
	Local cFilCT7		:= xFilial("CT7")
	Local lSQL			:= "SQL" $ TcGetDB()

	cQuery += " SELECT CT7.CT7_CONTA as CONTA,"
	cQuery += "    '" + space( TamSX3("CTI_CUSTO")[1] ) + "' as CUSTO,"
	cQuery += "    '" + space( TamSX3("CTI_ITEM")[1] ) + "' as ITEM,"
	cQuery += "    '" + space( TamSX3("CTI_CLVL")[1] ) + "' as CLVL,"
	cQuery += "    CT7.CT7_TPSALD AS TPSALD,"
	cQuery += "    CT7.CT7_ATUCRD - CT7.CT7_ATUDEB - coalesce(t1.MOV, 0) - coalesce(tCT3.MOV,0) - coalesce(tCT4.MOV,0) - coalesce(tCTI.MOV,0) as MOV"
	
	If lSQL	
		cQuery += " INTO " + cTabCT7
	EndIf
	
	cQuery += " FROM " + cAliasCT7 + " CT7"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.TPSALD,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV"
	cQuery += "    FROM " + cTabCTI + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.TPSALD"
	cQuery += " ) tCTI on tCTI.CONTA = CT7.CT7_CONTA and"
	cQuery += "    tCTI.TPSALD = CT7.CT7_TPSALD"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.TPSALD,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV"
	cQuery += "    FROM " + cTabCT4 + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.TPSALD"
	cQuery += " ) tCT4 on tCT4.CONTA = CT7.CT7_CONTA and"
	cQuery += "    tCT4.TPSALD = CT7.CT7_TPSALD"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT TMPAUX.CONTA,"
	cQuery += "       TMPAUX.TPSALD,"
	cQuery += "       SUM(TMPAUX.MOV) as MOV"
	cQuery += "    FROM " + cTabCT3 + " TMPAUX "
	cQuery += "    GROUP BY	TMPAUX.CONTA,"
	cQuery += "       TMPAUX.TPSALD"
	cQuery += " ) tCT3 on tCT3.CONTA = CT7.CT7_CONTA and"
	cQuery += "    tCT3.TPSALD = CT7.CT7_TPSALD"
	cQuery += " LEFT JOIN ("
	cQuery += "    SELECT CT7.CT7_CONTA as CONTA,"
	cQuery += "       CT7.CT7_TPSALD as TPSALD,"
	cQuery += "       CT7.CT7_ATUCRD - CT7.CT7_ATUDEB as MOV"
	cQuery += "    FROM " + cAliasCT7 + " CT7"
	cQuery += "    WHERE CT7.CT7_TPSALD in ('0','1','2','4') and"
	cQuery += "       CT7.CT7_MOEDA = '01' and"
	cQuery += "       CT7.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "       CT7.D_E_L_E_T_ = ' ' and"
	cQuery += "       CT7.CT7_DATA = ("
	cQuery += "          SELECT	MAX(CT72.CT7_DATA)"
	cQuery += "          FROM " + cAliasCT7 + " CT72"
	cQuery += "          WHERE CT72.CT7_CONTA = CT7.CT7_CONTA and"
	cQuery += "             CT72.CT7_TPSALD = CT7.CT7_TPSALD and"
	cQuery += "             CT72.CT7_MOEDA = '01' and"
	cQuery += "             CT72.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "             CT72.D_E_L_E_T_ = ' ' and"
	cQuery += "             CT72.CT7_DATA < '" + dTos(dDataIni) + "')"
	cQuery += " ) t1 on	t1.CONTA = CT7.CT7_CONTA and"
	cQuery += "    t1.TPSALD = CT7.CT7_TPSALD"
	cQuery += " WHERE	CT7.CT7_TPSALD in ('0','1','2','4') and"
	cQuery += "    CT7.CT7_MOEDA = '01' and"
	cQuery += "    CT7.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "    CT7.D_E_L_E_T_ = ' ' and"
	cQuery += "    CT7.CT7_DATA = ("
	cQuery += "       SELECT MAX(CT72.CT7_DATA)"
	cQuery += "       FROM " + cAliasCT7 + " CT72"
	cQuery += "       WHERE CT72.CT7_CONTA = CT7.CT7_CONTA and"
	cQuery += "          CT72.CT7_TPSALD = CT7.CT7_TPSALD and"
	cQuery += "          CT72.CT7_MOEDA = '01' and"
	cQuery += "          CT72.CT7_FILIAL = '" + cFilCT7 + "' and"
	cQuery += "          CT72.D_E_L_E_T_ = ' ' and"
	cQuery += "          CT72.CT7_DATA <= '" + dTos(dDataFim) + "')"
	
	If !( lSQL )
		cQuery := BIXCtbTable( cQuery, @cTabCT7, 2 )
	Else
		cQuery := ChangeQuery(cQuery)
		
		If ( TCSQLExec ( cQuery ) < 0 )
			Conout( TCSQLError() )
			MemoWrite( "BIXCT7O.log", cQuery ) 
		EndIf
	EndIf
Return cTabCT7
 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXCtbTable
Cria tabela temporária para bancos. No SQLServer isso não é necessário

@param cQuery 			Tabela que deverá ser removida. 
@param cTemporary  	Tabela temporária que será criada e populada. 
 
@author  Valdiney V GOMES
@version P11
@since   17/12/2013
/*/
//-------------------------------------------------------------------------------------
Static Function BIXCtbTable( cQuery, cTemporary, nTipo ) 
	Local aStruct 		:= {}
	Local aFieldSize	:= TamSX3("CT2_VALOR")
	
	If ( TCGetDB() $ "INFORMIX*ORACLE" )
		cQuery := StrTran( cQuery, "coalesce", "NVL" )
		cQuery := StrTran( cQuery, "COALESCE", "NVL" )
	EndIf
		
	If ( nTipo == 1 )
		AADD(aStruct,{"CONTA"		,"C",TAMSX3("CT1_CONTA")[1]		,00})
		AADD(aStruct,{"CUSTO" 		,"C",TAMSX3("CTT_CUSTO")[1]		,00})
		AADD(aStruct,{"ITEM"		,"C",TAMSX3("CTD_ITEM")[1]		,00})
		AADD(aStruct,{"CLVL"		,"C",TAMSX3("CTH_CLVL")[1]		,00})
		AADD(aStruct,{"ANTSLD"		,"N",aFieldSize[1]				,aFieldSize[2]})
		AADD(aStruct,{"CRD"			,"N",aFieldSize[1]				,aFieldSize[2]})
		AADD(aStruct,{"DEB"			,"N",aFieldSize[1]				,aFieldSize[2]})
		AADD(aStruct,{"MOV"			,"N",aFieldSize[1]				,aFieldSize[2]})
		AADD(aStruct,{"ATUSLD"		,"N",aFieldSize[1]				,aFieldSize[2]})
	Else
		AADD(aStruct,{"CONTA"		,"C",TAMSX3("CT1_CONTA")[1]		,00})
		AADD(aStruct,{"CUSTO" 		,"C",TAMSX3("CTT_CUSTO")[1]		,00})
		AADD(aStruct,{"ITEM"		,"C",TAMSX3("CTD_ITEM")[1]		,00})
		AADD(aStruct,{"CLVL"		,"C",TAMSX3("CTH_CLVL")[1]		,00})
		AADD(aStruct,{"TPSALD"		,"C",TAMSX3("CT2_TPSALD")[1]	,00})
		AADD(aStruct,{"MOV"			,"N",aFieldSize[1]				,aFieldSize[2]})
	EndIf

	BIXSQLToTable( cQuery, aStruct, @cTemporary )
Return  

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXSQLToTable
Cria uma tabela no banco de dados a partir do resultset de uma instrução SQL

@param cQuery 	Instrução SQL		
@param aStruct  Estrutura da tabela. 
@param cTable  	Nome da tabela. 
 
@author  Valdiney V GOMES
@version P11
@since   06/04/2014
/*/
//-------------------------------------------------------------------------------------
Static Function BIXSQLToTable( cQuery, aStruct, cTable )
	Local nField    := 0
	Local cAlias	:= GetNextAlias()
	
	Default aStruct	:= {}
	Default cQuery	:= ""
	Default cTable	:= ""
	
	//-------------------------------------------------------------------
	// Monta o alias temporário com o resultado da query. 
	//-------------------------------------------------------------------
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,ChangeQuery( cQuery ) ), cAlias, .F., .T. )
	
	//------------------------------------------------------------------
	// Valida se a tabela existe no banco, e caso exista, pesquisa uma 
	// nova tabela que pode ser utilizada 
	//-------------------------------------------------------------------
	BIXTblTmpAlias( @cTable )
	
	//-------------------------------------------------------------------
	// Cria a estrutura da tabela no banco de dados. 
	//-------------------------------------------------------------------
	MSCreate( cTable, aStruct, "TOPCONN" ) 
	DBUseArea( .T., "TOPCONN", cTable, cTable, .T., .F. ) 
	DBSelectArea( cTable ) 

	//-------------------------------------------------------------------
	// Transfere os dados do alias temporário para a tabela. 
	//-------------------------------------------------------------------
	While ! ( (cAlias)->( Eof() ) )
		If ( (cTable)->( RecLock( cTable , .T. ) ) )
			For nField := 1 To Len( aStruct )
				If ( aStruct[nField][2] == "N" )
					(cTable)->&( aStruct[nField][1] ) := Round( (cAlias)->&( aStruct[nField][1] ), aStruct[nField][4] )
				Else
					(cTable)->&( aStruct[nField][1] ) := (cAlias)->&( aStruct[nField][1] )
				EndIf 
			Next nField
			
			(cTable)->( MsUnlock() )
		EndIf

		(cAlias)->( DBSkip() )
	EndDo
	
	(cAlias)->( DBCloseArea() )
Return Nil
 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXPutGC
Indica que uma tabela deve ser removida após seu uso. 

@param cFile Tabela que deverá ser removida. 

@author  Valdiney V GOMES
@version P11
@since   17/12/2013
/*/
//-------------------------------------------------------------------------------------
Static Function BIXPutGC( cFile ) 
	Local aTemporary	:= {}
	Local nTable 		:= 1   

	For nTable := 1 To Len( aTables )
		If ! ( aTables[nTable] == Nil )
			aAdd( aTemporary, aTables[nTable] )
		EndIf      
	Next nTable 
	
	aTables := aClone( aTemporary )

	If ! ( aScan( aTables, cFile ) > 0 )
   		aAdd( aTables, cFile )  
   	EndIf
Return 


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXRunGC
Remove as tabelas temporárias da rotina

@author  Valdiney V GOMES
@version P11
@since   17/12/2013
/*/
//-------------------------------------------------------------------------------------
Function BIXRunGC() 
	Local nTable 	:= 1  
	    
	For nTable := 1 To Len( aTables )
		If ! ( aTables[nTable] == Nil ) 
			If ( Select( aTables[nTable] ) > 0 )
		 		( aTables[nTable] )->( DBCloseArea() )	
			EndIf 
			
			If( TcDelFile( aTables[nTable] ) )
			 	aTables[nTable] := Nil 
			EndIf   
		EndIf
	Next nTable	  
Return   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXExistMoedaCtb()
Verifica se a moeda contábil utilizada para processamento da fato Indicadores 
Gerenciais foi cadastrada para que não ocorram erros durante o processo de extração.

@author  Marcia Junko
@version P11
@since   30/12/2015
/*/
//-------------------------------------------------------------------------------------
Function BIXExistMoedaCtb()
	Local lRet := .F.
	Local aArea := GetArea() 

	DbSelectArea("CTO")
	DbGotop()
	//*=============================================================================
	// O conteúdo "01" é o mesmo passado como 18º posição na função BIXCtGerInd()
	//*=============================================================================
	If DbSeek( xFilial("CTO") + "01" )
		lRet := .T.    
	EndIf	
	RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIXGetCTBValue
Retorna o conteúdo da função ValorCTB em número com os tratamentos necessário para a 
gravação na Fluig Smart Data a fim de obter o mesmo resultado da CTBR040 
(Balancete Modelo 1)

@author  Marcia Junko
@version P11
@since   11/10/2016
/*/
//-------------------------------------------------------------------------------------
Function BIXGetCTBValue( xValue )
	Local nValue := 0
	Local nAux	 := 0
	
	//------------------------------------------------------
	// Faz o tratamento ajustando os separadores 
	//------------------------------------------------------
	If UPPER(AllTrim(GetSrvProfString("PictFormat", ""))) == "AMERICAN"
		nAux := strtran(xValue, ",","")
	Else
		nAux := strtran(xValue, ".","")
		nAux := strtran(nAux, ",",".")	
	EndIf
	
	//------------------------------------------------------
	// Transforma o caracter em número para gravar na FSD 
	//------------------------------------------------------
	nValue := Val( nAux )
Return nValue