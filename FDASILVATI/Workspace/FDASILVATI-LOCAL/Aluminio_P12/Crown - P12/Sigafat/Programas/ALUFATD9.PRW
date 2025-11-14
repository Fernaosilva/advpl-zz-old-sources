#include "protheus.ch"
#include "apwebsrv.ch"
#include "topconn.ch"
// ########################################################################################################
// Projeto: A027/17 - Integracao dom sistema O2P - Processware
// Modulo : SIGAFAT
// Fonte  : ALUFATC6
// ---------+-------------------+----------------------------------------------------------+---------------
// Data     | Autor             | Descricao                                                | Chamado
// ---------+-------------------+----------------------------------------------------------+---------------
// 27/11/17 | Eduardo Souza     | Cliente de Integracao com o Webservice da O2P - DT       | 369903
// ---------+-------------------+----------------------------------------------------------+---------------
// ########################################################################################################

User Function ALUFATD9(cOE,cFilOE)

	Local oWsdl := WSIntegrationEngine():New()
	Local oCadastro
	Local oLista
	Local o2pUsuario   := Alltrim( Upper(GetMv("CE_URSCRWO")) )
	Local o2pSenha     := Alltrim( Upper(GetMv("CE_PSWCRWO")) )
	Local o2pOpc       := "TransportDocument"
	Local o2pEventData := ""
	Local cQuery       := ""

	Local aHeadOut := {}
	Local cHeadRet := ""
	Local cPostRet := ""
	Local aDT_IT   := {}

	//#MM20171218.bn - Tratativa para ativar a integracao com o O2P
	If !GetMv("CE_O2PERP",,.T.)
		Return
	EndIf	
	//#MM20171218.en
	
	AAdd( aHeadOut, 'User-Agent: Mozilla/4.0 (compatible; Protheus ' + GetBuild() + ')' )
	AAdd( aHeadOut, 'Content-Type: application/x-www-form-urlencoded')

	// Conecta no WS
	HTTPSetPass( o2pUsuario, o2pSenha )
	WSDLDbgLevel( 3 )

	oWsdl:csUserId := o2pUsuario
	oWsdl:csEventId := o2pOpc

	// #20171210.bo - William Rodrigues
	/*
	If SELECT("WSDT") > 0
	DBSELECTAREA("WSDT")
	DBCLOSEAREA("WSDT")
	Endif

	cQuery := "SELECT DISTINCT  zzc.zzc_a_oe, zzj.zzj_a_ped, zzc.zzc_a_tran, zzc.zzc_a_plcv, zzc.zzc_a_dtca, zzc.zzc_a_dten,             "
	cQuery += "                 zzj.zzj_a_itpe, zzj.zzj_a_prpe, zzj.zzj_a_qtd, sb1.b1_um, zzc_a_stca, zzj_a_ser, zzj_a_nf, f2_chvnfe     "
	cQuery += "FROM                                                                                                                      "
	cQuery += "    "+RetSQLName("ZZC")+" zzc, "+RetSQLName("ZZJ")+" zzj, "+RetSQLName("SB1")+" sb1, "+RetSQLName("SB1")+" sf2          "
	cQuery += "WHERE                                                                                                                     "
	cQuery += "        zzc.d_e_l_e_t_ = ' '   AND     zzj.d_e_l_e_t_ = ' '    AND    sb1.d_e_l_e_t_ = ' '    AND    sf2.d_e_l_e_t_ = ' ' "
	cQuery += "    AND                                                                                                                   "
	cQuery += "        zzc.zzc_a_oe = zzj.zzj_a_oe   AND     zzj.zzj_a_prpe = sb1.b1_cod    AND    zzc.zzc_a_stca = '2'                  "
	cQuery += "    AND                                                                                                                   "
	cQuery += "        f2_doc = zzj.zzj_a_nf    AND     f2_serie = zzj.zzj_a_ser AND F2_TIPO='N'  AND  F2_FILIAL=ZZC.ZZC_FILORI          "
	If !Empty(cOE)
	cQuery += "AND zzc_a_oe = '"+Alltrim(cOE)+"' AND zzc_filial='"+Alltrim(cFilOE)+"' "
	EndIf
	cQuery += "ORDER BY                                                                                                                  "
	cQuery += "    zzj.zzj_a_ped, zzj.zzj_a_itpe;
	*/
	// #20171210.eo - William Rodrigues

	// #20171210.bn - William Rodrigues
	cQuery := " SELECT DISTINCT  ZC.ZZC_A_OE, ZJ.ZZJ_A_PED, ZC.ZZC_A_TRAN, ZC.ZZC_A_PLCV,       " + CRLF
	cQuery += "    ZC.ZZC_A_DTCA, ZC.ZZC_A_DTEN, ZJ.ZZJ_A_ITPE, ZJ.ZZJ_A_PRPE, ZJ.ZZJ_A_QTD,    " + CRLF
	cQuery += "    B1.B1_UM, ZC.ZZC_A_STCA, ZJ.ZZJ_A_NF, ZJ.ZZJ_A_SER, F2.F2_CHVNFE             " + CRLF
	cQuery += " FROM " + RetSQLName("ZZJ") + " ZJ                                               " + CRLF
	cQuery += " INNER JOIN  " + RetSQLName("ZZC") + " ZC                                        " + CRLF
	cQuery += "  ON ( ZC.D_E_L_E_T_ <> '*'                                                      " + CRLF
	cQuery += "    AND ZC.ZZC_A_OE = ZJ.ZZJ_A_OE                                                " + CRLF
	cQuery += "    AND ZC.ZZC_FILORI = ZJ.ZZJ_FILIAL                                            " + CRLF
	cQuery += "    AND ZC.ZZC_A_STCA = '2'                                                      " + CRLF
	cQuery += "    AND ZC.ZZC_A_OE = '" + Alltrim(cOE) + "'                                    	" + CRLF
	cQuery += "    AND ZC.ZZC_FILORI ='" + Alltrim(cFilOE) + "'                                	" + CRLF
	cQuery += "    )                                                                            " + CRLF
	cQuery += "  INNER JOIN " + RetSQLName("SB1") + " B1                                        " + CRLF
	cQuery += "  ON ( B1.D_E_L_E_T_ <> '*'                                                      " + CRLF
	cQuery += "    AND B1.B1_COD = ZJ.ZZJ_A_PRPE                                                " + CRLF
	cQuery += "    )                                                                            " + CRLF
	cQuery += "  INNER JOIN " + RetSQLName("SF2") + " F2                                        " + CRLF
	cQuery += "  ON ( F2.D_E_L_E_T_ <> '*'                                                      " + CRLF
	cQuery += "    AND F2.F2_TIPO ='N'                                                          " + CRLF
	cQuery += "    AND F2.F2_FILIAL = ZC.ZZC_FILORI                                             " + CRLF
	cQuery += "    AND F2.F2_SERIE  = ZJ.ZZJ_A_SER                                              " + CRLF
	cQuery += "    AND F2.F2_DOC = ZJ.ZZJ_A_NF                                                  " + CRLF
	cQuery += "    )                                                                            " + CRLF
	cQuery += " WHERE ZJ.D_E_L_E_T_ <> '*'                                                      " + CRLF
	cQuery += "  ORDER BY ZJ.ZZJ_A_PED, ZJ.ZZJ_A_ITPE                                           " + CRLF

	MemoWrite("\SYSTEM\QUERY\ALUFATD9_A.SQL",cQuery)
	
	If Select("WSDT") > 0
		WSDT->(dbCloseArea())
	EndIf
	
	TcQuery cQuery New Alias "WSDT"

	o2pEventData := '{' +; 
	'"Action":"I",'+;
	'"TransportDocument":"' + ALLTRIM(STR(WSDT->ZZC_A_OE))  + '",' +;
	'"SalesOrder":"' + WSDT->ZZJ_A_PED  + '",' +;
	'"ScheduledLoadingDate":"' + Substr(WSDT->ZZC_A_DTCA,1,4) + "-" + Substr(WSDT->ZZC_A_DTCA,5,2) + "-" + Substr(WSDT->ZZC_A_DTCA,7,2) +" 00:00:00 " +'",'+;
	'"ScheduledDeliveryDate":"' + Substr(WSDT->ZZC_A_DTEN,1,4) + "-" + Substr(WSDT->ZZC_A_DTEN,5,2) + "-" + Substr(WSDT->ZZC_A_DTEN,7,2) +" 00:00:00 " + '",'+;
	'"Vehicle1":"' + Alltrim(WSDT->ZZC_A_PLCV)  + '",'+;
	'"Vehicle2":"' + "" + '",'+;
	'"Carrier":"' + Alltrim(WSDT->ZZC_A_TRAN)  + '",'+;
	'"FiscalDoc":"' + Alltrim(WSDT->F2_CHVNFE) + '",'+;
	'"Materials":['

	aDT_IT := {}

	// #20171209.en - William Rodrigues

	Do While !WSDT->(EOF())

		// #20171210.bo - William Rodrigues
		/*
		If SELECT("WSDT_IT") > 0
		DBSELECTAREA("WSDT_IT")
		DBCLOSEAREA("WSDT_IT")
		Endif

		// Faz a query para pegar os itens
		cQryItem := "SELECT distinct zzj.zzj_a_ped, zzj.zzj_a_itpe, zzj.zzj_a_prpe, zzj.zzj_a_qtd, sb1.b1_um, zzj_a_ser, zzj_a_nf, f2_chvnfe "
		cQryItem += "FROM zzj"+RetSqlName("ZZJ")+" zzj, sb1"+RetSqlName("SB1")+" sb1, sf2"+RetSqlName("SF2")+" sf2 "
		cQryItem += "WHERE  zzj.d_e_l_e_t_ = ' ' AND  sb1.d_e_l_e_t_ = ' '   AND  sf2.d_e_l_e_t_ = ' '   AND   zzj.zzj_a_oe = '111089' "
		cQryItem += "AND  zj.zzj_a_prpe = sb1.b1_cod  AND   f2_doc = zzj.zzj_a_nf  AND  f2_serie = zzj.zzj_a_ser AND F2_TIPO='N' "
		cQryItem += "ORDER BY zzj.zzj_a_ped,zzj.zzj_a_itpe "
		TcQuery cQuery New Alias "WSDT_IT"

		o2pEventData := '{'
		o2pEventData += '"TransportDocument":"' + WSDT->zzc_a_oe  + '",'
		o2pEventData +='"SalesOrder":"' + WSDT->zzj_a_ped  + '",'   // <string35>
		o2pEventData +='"ScheduleLandingDate":"' + Substr(Dtos(WSDT->zzc_a_dtca),7,2) + "-" + Substr(Dtos(WSSA1->zzc_a_dtca),5,2) + "-" + Substr(Dtos(WSSA1->zzc_a_dtca),1,4) + '",'
		o2pEventData +='"ScheduleDeliveryDate:"' + Substr(Dtos(WSDT->zzc_a_dten),7,2) + "-" + Substr(Dtos(WSSA1->zzc_a_dten),5,2) + "-" + Substr(Dtos(WSSA1->zzc_a_dten),1,4) + '",'
		o2pEventData +='"Vehicle1":"' + Alltrim(WSDT->zzc_a_plcv)  + '",'
		o2pEventData +='"Vehicle2":"' + "" + '",'
		o2pEventData +='"Carrier":"' + Alltrim(WSDT->zzc_a_tran)  + '",'
		o2pEventData +='"FiscalDoc":"' + Alltrim(WSDT->f2_chvnfe) + '",'
		o2pEventData +='"Material":['

		aDT_IT := {}

		If SELECT("WSDT_IT") > 0
		DBSELECTAREA("WSDT_IT")
		DBCLOSEAREA("WSDT_IT")
		Endif
		*/
		// #21071210.eo - William Rodrigues

		// #20171210.bn - William Rodrigues
		aadd(aDT_IT,{	 ;
		WSDT->ZZJ_A_PED, ;
		WSDT->ZZJ_A_ITPE,;
		WSDT->ZZJ_A_PRPE,;
		WSDT->ZZJ_A_QTD, ;
		WSDT->B1_UM, 	 ;
		WSDT->ZZJ_A_SER, ;
		WSDT->ZZJ_A_NF,  ;
		WSDT->F2_CHVNFE} )
		// #20171210.en - William Rodrigues

		WSDT->(dbSkip())

	END DO

	For nX := 1 to Len(aDT_IT)
		o2pEventData += '{"SalesOrderItem":"' + Alltrim(aDT_IT[nX][2]) + '",'
		o2pEventData += '"Sku":"' + Alltrim(aDT_IT[nX][3]) + '",'
		o2pEventData += '"Quantity":"' + STRTRAN(Alltrim(TRANSFORM( aDT_IT[nX][4], "999999999.9999") ),",",".") + '",'
		o2pEventData += '"UoM":"' + Alltrim(aDT_IT[nX][5]) + '"'
		If nX = Len(aDT_IT)
			o2pEventData += '}]'
		Else
			o2pEventData += '},'
		EndIf
	Next nX
	o2pEventData += '}'

	o2pEventData := "<![CDATA[ [ "+ o2pEventData +" ] ]]>"
	oWsdl:csEventData := o2pEventData
    Conout(o2pEventData)
	Memowrite("\O2P\"+ Alltrim(cOE) +"_DT.json" , o2pEventData )

	oWsdl:TriggerEvent()

	if !oWsdl:lTriggerEventResult
		If oWsdl:csResultData <> nil
			conout( "Erro no processamento: " + oWsdl:csResultData )
			conout( "Erro no processamento: " + oWsdl:csResultCode )
			conout( "Erro no processamento: " + oWsdl:csResultMessage )
		EndIf
		conout( "Erro no processamento: " + cOE  )
	else
		DbSelectArea("ZZC")
		DbSetOrder(1)
		if DbSeek( xFilial("ZZC") + cOE )
			RecLock("ZZC")
			ZZC->ZZC_O2PIN := '1'
			MsUnlock()
		endif
		conout( "Registro Integrado ao WS O2P, Cliente: " + cOE )
	endif
	// WSDT->(dbSkip()) // #20171210.o - William Rodrigues
	// EndDo // #20171210.o - William Rodrigues
return