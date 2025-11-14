#INCLUDE "WSTMS030.ch"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSTMS030  ³ Autor ³Gustavo Almeida        ³ Data ³28.02.2011  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service das funcionalidades de Tracking do Portal TMS -  ³±±
±±³          ³ Gestão de Transportes.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal TMS                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
/*/
WSSTRUCT TrackingView
	WSDATA TvDate      AS Date    //-- Data
	WSDATA TvTime      AS String  //-- Hora
	WSDATA TvOperOccur AS String  //-- Operações/Ocorrências
	WSDATA TvBranch    AS String  //-- Filial
	WSDATA TvTrip      AS String  //-- Viagem
	WSDATA TvTransServ AS String  //-- Serviço de Transporte
ENDWSSTRUCT

WSSTRUCT TrackingDoc
	WSDATA TdDate      		AS Date   Optional  //-- Data de Emissão do Documento/Nota
	WSDATA TdTime      		AS String Optional  //-- Hora da Emissão do Documento/Nota
	WSDATA TdDocNumber 		AS String           //-- Numero do Documento/Nota          
	WSDATA TdDocSeries 		AS String           //-- Serie do Documento/Nota
	WSDATA TdBranch    		AS String           //-- Filial do Documento/Nota
	WSDATA TdStatus    		AS String Optional  //-- Status do Documento/Nota
	WSDATA TdRecNo     		AS String Optional  //-- RecNo do Documento
	WSDATA TdNomeRemet 		AS String Optional  //-- Nome do Remetente
	WSDATA TdCNPJRemet 		AS String Optional  //-- CNPJ do Remetente
	WSDATA TdNomeDest  		AS String Optional  //-- Nome do Destinatario
	WSDATA TdCNPJDest 		AS String Optional  //-- CNPJ do Destinatario
	WSDATA TdNumCte       	AS String Optional  //-- Número do CTE
	WSDATA TdStatusCTE    	AS String Optional  //-- Status do CTE
	WSDATA TdPrevEntr    	AS Date   Optional  //-- Status do CTE
ENDWSSTRUCT

WSSERVICE TMSTRACKING DESCRIPTION STR0001 //"Serviço de Tracking"

	WSDATA UserCode        AS String
	WSDATA DocType         AS String
	WSDATA DocNumber       AS String Optional
	WSDATA DateFrom        AS String Optional
	WSDATA DateTo          AS String Optional
	WSDATA RecNumber       AS String Optional
	WSDATA Tracking        AS Array Of TrackingView 
	WSDATA DocBrowser      AS Array Of TrackingDoc
	WSDATA DocInformation  AS TrackingDoc
	
	WSMETHOD GetTrackingView
	WSMETHOD GetBrwTracking 
	
ENDWSSERVICE
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Método    ³ GetTrackingView ³ Autor ³Gustavo Almeida  ³ Data ³28.03.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Método que retorna os valores de tracking de uma viagem.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal TMS                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/  
WSMETHOD GetTrackingView WSRECEIVE UserCode,DocType,DocInformation WSSEND Tracking WSSERVICE TMSTRACKING 

Local aArea   := GetArea()

Local aItens    := {}
Local nI        := 0 
Local cFilDoc   := ""
Local cDoc      := ""
Local cSerieDoc := ""
Local cCliRem   := ""
Local cLojRem   := ""
Local cNumNfc   := ""
Local cSerNfc   := ""
Local lR5       := GetRpoRelease() >= "R5" // Indica se o release e 11.5
Local nVersao   := VAL(GetVersao(.F.))     // Indica a versao do Protheus  
Local lRet      := .T.
Local lPosDT6	:= .T.
Local cQuery	:= ""
Local cAliasQry := GetNextAlias()

//--Compatibilidade com o fonte TMSA500
Private aSetKey := {}
//-- Mudança para do nModulo para o SIGATMS (43)
Private nModulo := 43  //-- Modulo do TMS

If nVersao < 11 .OR. (nVersao == 11 .And. !lR5)
	lRet:= .F.
EndIf

If lRet
	If ::DocType == "1" //-- Nota Fiscal
		DTC->(dbGoTo(Val(::DocInformation:TdRecNo)))
		cFilDoc   := DTC->DTC_FILDOC
		cDoc      := DTC->DTC_DOC
		cSerieDoc := DTC->DTC_SERIE
		
		cQuery := "SELECT DT6.R_E_C_N_O_ DT6_RECNO "
		cQuery += "  FROM " + RetSqlName("DT6") + " DT6 "
		cQuery += " WHERE DT6_FILIAL = '" + xFilial("DT6") + "' "
		cQuery += "   AND DT6.DT6_FILDOC = '" + cFilDoc + " ' "
		cQuery += "   AND DT6.DT6_DOC = '" + cDoc + " ' "
		cQuery += "   AND DT6.DT6_SERIE = '" + cSerieDoc + " ' "
		cQuery += "   AND DT6.DT6_LOTNFC = '" + DTC->DTC_LOTNFC + " ' "
		cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)		
		
		If (cAliasQry)->(!Eof())
			DT6->(dbGoTo((cAliasQry)->DT6_RECNO))
		Else
			lPosDT6 := .F.
		EndIf
	Else
		cFilDoc   := PadR(::DocInformation:TdBranch   , TamSX3("DT6_FILDOC")[1])
		cDoc      := PadR(::DocInformation:TdDocNumber, TamSX3("DT6_DOC")[1])
		cSerieDoc := PadR(::DocInformation:TdDocSeries, TamSX3("DT6_SERIE")[1])
		
		DT6->(dbSetOrder(1))
		lPosDT6 := DT6->(dbSeek(xFilial("DT6") + cFilDoc + cDoc + cSerieDoc))
	EndIf
	
	If lPosDT6		
		aItens := aClone(Tmsa500Tr3(.T.))
		If ValType(aItens) == 'A'
			For nI := 1 To Len(aItens)
				aAdd(::Tracking, WSClassNew("TrackingView"))
				::Tracking[nI]:TvDate      := aItens[nI][1] //-- Data
				::Tracking[nI]:TvTime      := aItens[nI][2] //-- Hora
				::Tracking[nI]:TvOperOccur := aItens[nI][3] //-- Operações/Ocorrências
				::Tracking[nI]:TvBranch    := aItens[nI][4] //-- Filial
				::Tracking[nI]:TvTrip      := aItens[nI][5] //-- Viagem
				::Tracking[nI]:TvTransServ := aItens[nI][6] //-- Serviço de Transporte
			Next nI
		Else
			aAdd(::Tracking,WSClassNew("TrackingView"))
				::Tracking[Len(::Tracking)]:TvDate      := CToD("  /  /    ")//-- Data
				::Tracking[Len(::Tracking)]:TvTime      := "--:--" 		//-- Hora
				::Tracking[Len(::Tracking)]:TvOperOccur := "<i>Nenhuma movimentação de transporte realizada até o momento</i>" //-- Operações/Ocorrências
				::Tracking[Len(::Tracking)]:TvBranch    := "-" //-- Filial
				::Tracking[Len(::Tracking)]:TvTrip      := "-" //-- Viagem
				::Tracking[Len(::Tracking)]:TvTransServ := "-" //-- Serviço de Transporte		
		EndIf
	Else
		aAdd(::Tracking,WSClassNew("TrackingView"))
			::Tracking[Len(::Tracking)]:TvDate      := CToD("  /  /    ")//-- Data
			::Tracking[Len(::Tracking)]:TvTime      := "--:--" 		//-- Hora
			::Tracking[Len(::Tracking)]:TvOperOccur := "<i>Nota fiscal ainda não foi calculada.</i>" //-- Operações/Ocorrências
			::Tracking[Len(::Tracking)]:TvBranch    := "-" //-- Filial
			::Tracking[Len(::Tracking)]:TvTrip      := "-" //-- Viagem
			::Tracking[Len(::Tracking)]:TvTransServ := "-" //-- Serviço de Transporte		
	EndIf
	
	RestArea(aArea)
EndIf
		 
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Método    ³ GetBrwTracking  ³ Autor ³Gustavo Almeida  ³ Data ³28.03.2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Método que retorna os valores de tracking em listagem para   ³±±
±±³Descri‡…o ³ seleção.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Portal TMS                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/  
WSMETHOD GetBrwTracking WSRECEIVE UserCode,DocType,DocNumber,DateFrom,DateTo,RecNumber WSSEND DocBrowser WSSERVICE TMSTRACKING 

Local aArea     := GetArea()
Local nX        := 0 
Local cAliasQry := GetNextAlias()
Local cQuery    := "" 
Local cUserDDD  := ""
Local cUserTel  := ""
Local cCodCli   := ""
Local cLojCli   := ""
Local lR5       := GetRpoRelease() >= "R5" // Indica se o release e 11.5
Local nVersao   := VAL(GetVersao(.F.))     // Indica a versao do Protheus  
Local lRet      := .T.
Local cAliasDUE := GetNextAlias()
Local cQryDUE   := ""
Default RecNumber := ""

If nVersao < 11 .OR. (nVersao == 11 .And. !lR5)
	lRet:= .F.
EndIf

If lRet
	If ::DocType == '1' //-- Nota Fiscal  
		DUE->(dbSetOrder(4))

		If DUE->(dbSeek(xFiliaL('DUE')+::UserCode))
			
			cQryDUE := "SELECT DISTINCT DUE_USEPOR, DUE_CODCLI, DUE_LOJCLI " 
			cQryDUE += "FROM "
			cQryDUE +=  RetSqlName("DUE")+" DUE "
			cQryDUE += " WHERE DUE_FILIAL = '"+xFilial('DUE')+"' AND DUE_USEPOR = '"+UserCode+"' AND D_E_L_E_T_ = ' '"
			cQryDUE := ChangeQuery(cQryDUE)
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryDUE),cAliasDUE,.T.,.T.)
			
			While (cAliasDUE)->(!Eof())
			
				cCodCli := (cAliasDUE)->DUE_CODCLI
				cLojCli := (cAliasDUE)->DUE_LOJCLI
					
				cQuery  := "SELECT DISTINCT DTC_FILORI, DTC_NUMNFC, DTC_SERNFC, DTC_DATENT, DTC_HORENT, DT6_FILDOC, DT6_DOC, DT6_STATUS, DTC_LOTNFC, DT6_PRZENT, "
				cQuery  += "REM.A1_NOME AS NOMREM, REM.A1_CGC AS CGCREM, DEST.A1_NOME AS NOMDEST, DEST.A1_CGC AS CGCDEST, DTC.R_E_C_N_O_ AS DTC_RECNO"
				cQuery  += "  FROM "
				cQuery  += RetSqlName("DTC")+" DTC "
				cQuery  += "  LEFT JOIN "
				cQuery  += RetSqlName("DT6")+" DT6 "
				cQuery  += "    ON DT6_FILIAL = '"+xFilial('DT6')+"'"
				cQuery  += "   AND DT6_FILDOC = DTC_FILDOC"
				cQuery  += "   AND DT6_DOC    = DTC_DOC   "
				cQuery  += "   AND DT6_SERIE  = DTC_SERIE "
				cQuery  += "   AND DT6.D_E_L_E_T_ = ' '"
				cQuery  += "  LEFT JOIN " + RetSqlName("SA1") +" REM "
				cQuery  += "   ON REM.A1_FILIAL = '" + xFilial('SA1') + "'"
				cQuery  += "  AND REM.A1_COD = DTC.DTC_CLIREM "
				cQuery  += "  AND REM.A1_LOJA = DTC.DTC_LOJREM "
				cQuery  += "  AND REM.D_E_L_E_T_ = ' '"
				cQuery  += "  LEFT JOIN " + RetSqlName("SA1") +" DEST "
				cQuery  += "   ON DEST.A1_FILIAL = '" + xFilial('SA1') + "'"
				cQuery  += "  AND DEST.A1_COD = DTC.DTC_CLIDES "
				cQuery  += "  AND DEST.A1_LOJA = DTC.DTC_LOJDES "
				cQuery  += "  AND DEST.D_E_L_E_T_ = ' '"
				cQuery  += " WHERE DTC.DTC_FILIAL = '"+xFilial("DTC")+"'"
				cQuery  += "   AND (DTC.DTC_CLIREM = '"+cCodCli+"' OR DTC.DTC_CLIDES = '"+cCodCli+"') "  
				cQuery  += "   AND (DTC.DTC_LOJREM = '"+cLojCli+"' OR DTC.DTC_LOJDES = '"+cLojCli+"') " 
				If !Empty(::RecNumber)
					cQuery += " AND DTC.R_E_C_N_O_ = " + ::RecNumber
				ElseIf !Empty(::DocNumber)
					cQuery += " AND DTC.DTC_NUMNFC = '" + ::DocNumber + "'"
				ElseIf !Empty(::DateFrom) .And. !Empty(::DateTo)
					cQuery += " AND DTC.DTC_DATENT BETWEEN '" + ::DateFrom + "' AND '" + ::DateTo + "' "
				EndIf
				cQuery   += "  AND DTC.D_E_L_E_T_ = ' '"
				cQuery += "ORDER BY DTC_DATENT, DTC_HORENT DESC"
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
				
				While (cAliasQry)->(!Eof())
					aAdd(::DocBrowser,WSClassNew("TrackingDoc"))
					nX++
					::DocBrowser[nX]:TdDate      	:= Stod((cAliasQry)->DTC_DATENT)
					::DocBrowser[nX]:TdTime      	:= (cAliasQry)->DTC_HORENT
					::DocBrowser[nX]:TdBranch    	:= (cAliasQry)->DTC_FILORI
					::DocBrowser[nX]:TdDocNumber 	:= (cAliasQry)->DTC_NUMNFC
					::DocBrowser[nX]:TdDocSeries 	:= (cAliasQry)->DTC_SERNFC
					::DocBrowser[nX]:TdStatus    	:= TMS050STLT((cAliasQry)->DTC_FILORI, (cAliasQry)->DTC_LOTNFC)
					::DocBrowser[nX]:TdRecNo     	:= cValToChar((cAliasQry)->DTC_RECNO)
					::DocBrowser[nX]:TdNomeRemet  	:= (cAliasQry)->NOMREM
					::DocBrowser[nX]:TdCNPJRemet  	:= Transform((cAliasQry)->CGCREM, "@R 99.999.999/9999-99")
					::DocBrowser[nX]:TdNomeDest  	:= (cAliasQry)->NOMDEST
					::DocBrowser[nX]:TdCNPJDest  	:= Transform((cAliasQry)->CGCDEST, "@R 99.999.999/9999-99")
					::DocBrowser[nX]:TdPrevEntr		:= SToD((cAliasQry)->DT6_PRZENT)
					
					If !Empty((cAliasQry)->DT6_DOC)
						::DocBrowser[nX]:TdNumCTE  	 	:= (cAliasQry)->DT6_DOC
						::DocBrowser[nX]:TdStatusCTE  	:= (cAliasQry)->DT6_STATUS
					EndIf
				  
					(cAliasQry)->(dbSkip())
						
				EndDo
				(cAliasQry)->(dbCloseArea())
			
				(cAliasDUE)->(dbSkip())
			EndDo
			(cAliasDUE)->(dbCloseArea())
		EndIf	
			
	Else  //-- Docto. Transporte   
		DUE->(dbSetOrder(4))
		If DUE->(dbSeek(xFiliaL('DUE')+::UserCode))
			cUserDDD := DUE->DUE_DDD
			cUserTel := DUE->DUE_TEL
			cCodCli  := DUE->DUE_CODCLI
			cLojCli  := DUE->DUE_LOJCLI
			
			cQuery   := ""
			cQuery   += "SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_DATEMI, DT6_HOREMI, DT6_STATUS, DT5_STATUS, DT6_PRZENT, DT6.R_E_C_N_O_ AS DT6_RECNO, "
			cQuery  += "REM.A1_NOME AS NOMREM, REM.A1_CGC AS CGCREM, DEST.A1_NOME AS NOMDEST, DEST.A1_CGC AS CGCDEST"
			cQuery   += " FROM  "
			cQuery   += RetSqlName("DT5")+" DT5, "
			cQuery   += RetSqlName("DT6")+" DT6  "
			cQuery  += "  LEFT JOIN " + RetSqlName("SA1") +" REM "
			cQuery  += "   ON REM.A1_FILIAL = '" + xFilial('SA1') + "'"
			cQuery  += "  AND REM.A1_COD = DT6.DT6_CLIREM "
			cQuery  += "  AND REM.A1_LOJA = DT6.DT6_LOJREM "
			cQuery  += "  AND REM.D_E_L_E_T_ = ' '"
			cQuery  += "  LEFT JOIN " + RetSqlName("SA1") +" DEST "
			cQuery  += "   ON DEST.A1_FILIAL = '" + xFilial('SA1') + "'"
			cQuery  += "  AND DEST.A1_COD = DT6.DT6_CLIDES "
			cQuery  += "  AND DEST.A1_LOJA = DT6.DT6_LOJDES "
			cQuery  += "  AND DEST.D_E_L_E_T_ = ' '"
			cQuery   += " WHERE DT5.DT5_FILIAL = '"+xFilial("DT5")+"'"
			cQuery   += "   AND DT5.DT5_DDD    = '"+cUserDDD+"'" 
			cQuery   += "   AND DT5.DT5_TEL    = '"+cUserTel+"'"
			If !Empty(::RecNumber)
				cQuery += "  AND DT6.R_E_C_N_O_ = " + ::RecNumber
			ElseIf !Empty(::DocNumber)
				cQuery += "  AND DT5.DT5_DOC    = '" + ::DocNumber + "'"
			ElseIf !Empty(::DateFrom) .And. !Empty(::DateTo)
				cQuery += "  AND DT5.DT5_DATSOL BETWEEN '" + ::DateFrom + "' AND '" + ::DateTo + "' "
			EndIf
			cQuery   += "   AND DT5.D_E_L_E_T_ = ' '"
			cQuery   += "   AND DT6.DT6_FILDOC = DT5_FILDOC"
			cQuery   += "   AND DT6.DT6_DOC    = DT5_DOC   "
			cQuery   += "   AND DT6.DT6_SERIE  = DT5_SERIE "
			cQuery   += "   AND DT6.D_E_L_E_T_ = ' '"
			If !Empty(cCodCli)
				cQuery += " UNION ALL "
				cQuery += "SELECT DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_DATEMI, DT6_HOREMI, DT6_STATUS, '0' AS DT5_STATUS, DT6_PRZENT, DT6.R_E_C_N_O_ AS DT6_RECNO, "
				cQuery  += "REM.A1_NOME AS NOMREM, REM.A1_CGC AS CGCREM, DEST.A1_NOME AS NOMDEST, DEST.A1_CGC AS CGCDEST"
				cQuery += " FROM  "
				cQuery += RetSqlName("DT6")+" DT6"
				cQuery  += "  LEFT JOIN " + RetSqlName("SA1") +" REM "
				cQuery  += "   ON REM.A1_FILIAL = '" + xFilial('SA1') + "'"
				cQuery  += "  AND REM.A1_COD = DT6.DT6_CLIREM "
				cQuery  += "  AND REM.A1_LOJA = DT6.DT6_LOJREM "
				cQuery  += "  AND REM.D_E_L_E_T_ = ' '"
				cQuery  += "  LEFT JOIN " + RetSqlName("SA1") +" DEST "
				cQuery  += "   ON DEST.A1_FILIAL = '" + xFilial('SA1') + "'"
				cQuery  += "  AND DEST.A1_COD = DT6.DT6_CLIDES "
				cQuery  += "  AND DEST.A1_LOJA = DT6.DT6_LOJDES "
				cQuery  += "  AND DEST.D_E_L_E_T_ = ' '"
				cQuery += " WHERE DT6.DT6_FILIAL = '"+xFilial("DT6")+"'"
				cQuery += "   AND (DT6.DT6_CLIREM = '"+cCodCli+"' OR DT6.DT6_CLIDES = '"+cCodCli+"')"
				cQuery += "   AND (DT6.DT6_LOJREM = '"+cLojCli+"' OR DT6.DT6_LOJREM = '"+cLojCli+"')" 
				If !Empty(::RecNumber)
					cQuery += "  AND DT6.R_E_C_N_O_ = " + ::RecNumber
				ElseIf !Empty(::DocNumber)
					cQuery += "  AND DT6.DT6_DOC = '"+::DocNumber+"'"
				ElseIf !Empty(::DateFrom) .And. !Empty(::DateTo)
					cQuery += "  AND DT6.DT6_DATEMI BETWEEN '" + ::DateFrom + "' AND '" + ::DateTo + "' "
				EndIf
				cQuery += "   AND DT6.DT6_DOCTMS <> '1'"
				cQuery += "   AND DT6.D_E_L_E_T_  = ' '"
			EndIf		
			cQuery += "ORDER BY DT6_DATEMI, DT6_HOREMI DESC"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
			
			While (cAliasQry)->(!Eof())
				aAdd(::DocBrowser,WSClassNew("TrackingDoc"))
				nX++
				
				::DocBrowser[nX]:TdDate      := Stod((cAliasQry)->DT6_DATEMI)
				::DocBrowser[nX]:TdTime      := (cAliasQry)->DT6_HOREMI
				::DocBrowser[nX]:TdBranch    := (cAliasQry)->DT6_FILDOC
				::DocBrowser[nX]:TdDocNumber := (cAliasQry)->DT6_DOC
				::DocBrowser[nX]:TdDocSeries := (cAliasQry)->DT6_SERIE
				::DocBrowser[nX]:TdStatus    := Iif(!Empty((cAliasQry)->DT6_STATUS),(cAliasQry)->DT6_STATUS,(cAliasQry)->DT5_STATUS)
				::DocBrowser[nX]:TdRecNo     := cValToChar((cAliasQry)->DT6_RECNO)
				::DocBrowser[nX]:TdNomeRemet := (cAliasQry)->NOMREM
				::DocBrowser[nX]:TdCNPJRemet := Transform((cAliasQry)->CGCREM, "@R 99.999.999/9999-99")
				::DocBrowser[nX]:TdNomeDest  := (cAliasQry)->NOMDEST
				::DocBrowser[nX]:TdCNPJDest  := Transform((cAliasQry)->CGCDEST, "@R 99.999.999/9999-99")
				::DocBrowser[nX]:TdPrevEntr	 := SToD((cAliasQry)->DT6_PRZENT)
				
				(cAliasQry)->(dbSkip())
					
			EndDo
			(cAliasQry)->(dbCloseArea())
		EndIf		
	EndIf
	
	RestArea(aArea)
EndIf

Return .T.
