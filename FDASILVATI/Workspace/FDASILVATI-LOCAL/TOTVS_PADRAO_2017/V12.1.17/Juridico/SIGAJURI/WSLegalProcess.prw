#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "WSLEGALPROCESS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} WSLegalProcess
Métodos WS do Jurídico para integração com o LegalProcess.   

@author SIGAJURI
@since 11/03/17
@version 1.0

/*/
//-------------------------------------------------------------------

WSRESTFUL JURLEGALPROCESS DESCRIPTION STR0001 //"WS de Integração com LegalProcess"

	WSDATA page       AS INTEGER
	WSDATA pageSize   AS INTEGER
	WSDATA codProc    AS STRING
	WSDATA searchKey  AS STRING
	
	// Métodos GET
	WSMETHOD GET  ListProcess    DESCRIPTION STR0002  PATH "process"                  PRODUCES APPLICATION_JSON //"Listagem de Processos"
	WSMETHOD GET  DetailProcess  DESCRIPTION STR0003  PATH "process/{codProc}"        PRODUCES APPLICATION_JSON //"Detalhe do Processo"
	WSMETHOD GET  ListAreas      DESCRIPTION STR0004  PATH "area"                     PRODUCES APPLICATION_JSON //"Listagem de áreas"
	WSMETHOD GET  ListFup        DESCRIPTION STR0013	 PATH "process/{codProc}/fups"   PRODUCES APPLICATION_JSON //"Listagem de Followups"
	
	
END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} _JURFWREST

@author SIGAJURI
@since 11/03/17
@version 1.0
/*/
//-------------------------------------------------------------------

Function _JURLEGALPROCESS

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JGetNqnDes(nCodNqn)
Retorna a descrição do status do tipo de resultado

@param nCodNqn - Código da NQN

@Return cDesNqn - Descritivo da Nqn

@author Willian Kazahaya
@since 08/12/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JGetNqnDes(nCodNqn)
	Local cDesNqn := ""
	//1=Pendente;2=Concluído;3=Cancelado;4=Em Aprovação;5=Em aprovação                                                                               
	Do Case 
		Case nCodNqn == "1"
			cDesNqn := STR0014
		Case nCodNqn == "2"
			cDesNqn := STR0015
		Case nCodNqn == "3"
			cDesNqn := STR0016
		Case nCodNqn == "4"
			cDesNqn := STR0017
		Case nCodNqn == "5"
			cDesNqn := STR0018			
	End Case
	
Return cDesNqn

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetInsDes(nInsta)
Retorna a descrição da Instância

@param nInsta - Numero da Instância

@Return cDesInsta - Descrição da instância

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JGetInsDes(nInsta)
	Local cDesInsta := ""
	
	// 1=1ª Instância;2=2ª Instância;3=Tribunal Superior
	Do Case 
		Case nInsta == "1"
			cDesInsta := STR0010
		Case nInsta == "2"
			cDesInsta := STR0011
		Case nInsta == "3"
			cDesInsta := STR0012
	End Case
Return cDesInsta

//-------------------------------------------------------------------
/*/{Protheus.doc} JConvUTF8(cValue)
Formata o valor em UTF8 e retira os espaços

@param nInsta - Numero da Instância

@Return cDesInsta - Descrição da instância

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JConvUTF8(cValue)
Local cReturn := ""
	cReturn := JurEncUTF8(Alltrim(cValue))
Return cReturn


//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListProcess
Listagem de Processos

@author Willian Yoshiaki Kazahaya
@since 17/10/17
@version 1.0

@param page - Numero da página
@param pageSize - Quantidade de itens na página

@example [Sem Opcional] GET -> http://127.0.0.1:9090/rest/JURLEGALPROCESS/process
 
/*/
//-------------------------------------------------------------------
WSMETHOD GET ListProcess WSRECEIVE page, pageSize, searchKey WSREST JURLEGALPROCESS
Local oResponse  := Nil
Local nPage      := Self:page
Local nPageSize  := Self:pageSize
Local cSearchKey := Self:searchKey

	Self:SetContentType("application/json")

	oResponse := JWsLpGtNsz(,nPage,nPageSize,cSearchKey)
	
	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))
Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListProcess
Listagem de Processos

@author Willian Yoshiaki Kazahaya
@since 17/10/17
@version 1.0

@param page - Numero da página
@param pageSize - Quantidade de itens na página

@example [Sem Opcional] GET -> http://127.0.0.1:9090/rest/JURLEGALPROCESS/process/{codProc}
 
/*/
//-------------------------------------------------------------------
WSMETHOD GET DetailProcess PATHPARAM codProc WSREST JURLEGALPROCESS
Local oResponse := Nil
Local cCodPro   := Self:codProc

	Self:SetContentType("application/json")

	oResponse := JWsLpGtNsz(cCodPro,,,)

	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))

Return .T. 



//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListArea
Listagem de Area Jurídica

@author Willian Yoshiaki Kazahaya
@since 17/10/17
@version 1.0

@example [Sem Opcional] GET -> http://127.0.0.1:9090/rest/JURLEGALPROCESS/area
 
/*/
//-------------------------------------------------------------------
WSMETHOD GET ListAreas WSREST JURLEGALPROCESS
Local oResponse := Nil

	Self:SetContentType("application/json")

	oResponse := JWsLpArea()

	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))

Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} GET ListFup
Listagem de Follow-ups

@author Marcelo Araujo Dente
@since 16/11/17
@version 1.0

@param page - Numero da página
@param pageSize - Quantidade de itens na página

@example [Sem Opcional] GET -> http://127.0.0.1:9090/rest/JURLEGALPROCESS/process/{codProc}/fups
 
/*/
//-------------------------------------------------------------------
WSMETHOD GET ListFup PATHPARAM codProc WSREST JURLEGALPROCESS
Local oResponse := JSonObject():New()
Local cCodPro   := Self:codProc

	Self:SetContentType("application/json")
	oResponse['fup'] := {}
	oResponse['fup'] := JWsListFup(cCodPro,,,.F.)

	Self:SetResponse(FWJsonSerialize(oResponse, .F., .F., .T.))

Return .T. 
//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNsz
Listagem de Processos

@author Willian Yoshiaki Kazahaya
@since 17/10/17
@version 1.0

@param cCodProc - Código do processo a ser pesquisado
@param nPage - Numero da página
@param nPageSize - Quantidade de itens na página

/*/
//-------------------------------------------------------------------
Function JWsLpGtNsz(cCodProc, nPage, nPageSize, cSearchKey)
	Local cQrySelect, cQryFrom, cQryWhere, cQryOrder := ""
	Local cQuery    
	Local cCajuri, cFollowup, cResp, cInstan
	Local nCount,nCountAux := 0 
	Local oResponse        := JsonObject():New()
	Local lHasNext         := .F.
	Local aSQLRest         := Ja162RstUs()
	Local cTpAJ            := JWsLpGtNyb()
	Local cAlias		   	  := GetNextAlias()
	Local nIndexJSon       := 0
	Local aNta,aNte,aNuq   := {}
	Local aNt9,aNsy,aNt3   := {}
	Local aNt2,aNszEnc     := {}
	Local aNT4Dec,aNT4Inj  := {}
	Local aNT4             := {}
	Local cNszSituac, cNuqInstan
	Local cExists, cWhere  := ''
	
	Default cCodProc   := ""
	Default nPage      := 1
	Default nPageSize  := 10
	Default cSearchKey := ""
	
	cQrySelect := " SELECT NSZ.NSZ_COD    NSZ_COD "
	cQrySelect +=       " ,NSZ.NSZ_CCLIEN NSZ_CCLIEN "
	cQrySelect +=       " ,NSZ.NSZ_LCLIEN NSZ_LCLIEN "
	cQrySelect +=       " ,SA1.A1_NOME    SA1_NOME "
	cQrySelect +=       " ,NSZ.NSZ_NUMCAS NSZ_NUMCAS "
	cQrySelect +=       " ,NVE.NVE_TITULO NVE_TITULO "
	cQrySelect +=       " ,NSZ.NSZ_TIPOAS NSZ_TIPOAS "
	cQrySelect +=       " ,NYB.NYB_DESC   NYB_DESC "
	cQrySelect +=       " ,NSZ.NSZ_DTENTR NSZ_DTENTR "
	cQrySelect +=       " ,NSZ.NSZ_VLPROV VPROV "
	cQrySelect +=       " ,NSZ.NSZ_SITUAC NSZ_SITUAC "
	cQrySelect +=       " ,NYB.NYB_CORIG  NYB_CORIG "
	
	if (Upper(TcGetDb())) == "ORACLE"
		cQrySelect +=       " ,TO_CHAR(SUBSTR((NSZ.NSZ_DETALH,1,4000))  NSZ_DETALH "
		cQrySelect +=       " ,TO_CHAR(SUBSTR((NSZ.NSZ_OBSERV,1,4000))  NSZ_OBSERV "
	Else
		cQrySelect +=       " ,CAST(NSZ.NSZ_DETALH AS VARCHAR(4000))  NSZ_DETALH "
		cQrySelect +=       " ,CAST(NSZ.NSZ_OBSERV AS VARCHAR(4000))  NSZ_OBSERV "
	Endif
	
	cQrySelect +=       " ,NSZ.NSZ_CSTATL NSZ_CSTATL "
	cQrySelect +=       " ,NSZ.NSZ_DTINLI NSZ_DTINLI "
	cQrySelect +=       " ,NSZ.NSZ_DTFILI NSZ_DTFILI "
	
	if (Upper(TcGetDb())) == "ORACLE"
		cQrySelect +=       " ,TO_CHAR(SUBSTR((NSZ.NSZ_OBSLIV,1,4000)) NSZ_OBSLIV "
		cQrySelect +=       " ,TO_CHAR(SUBSTR((NSZ.NSZ_OBSLIR,1,4000)) NSZ_OBSLIR "
	Else
		cQrySelect +=       " ,CAST(NSZ.NSZ_OBSLIV AS VARCHAR(4000)) NSZ_OBSLIV "
		cQrySelect +=       " ,CAST(NSZ.NSZ_OBSLIR AS VARCHAR(4000)) NSZ_OBSLIR "
	Endif
	
	cQrySelect +=       " ,RD01.RD0_NOME  RD0_NOMERESP  "
	cQrySelect +=       " ,RD01.RD0_SIGLA RD0_SIGLARESP "
	cQrySelect +=       " ,RD02.RD0_NOME  RD0_NOMEADVO  "
	cQrySelect +=       " ,RD02.RD0_SIGLA RD0_SIGLAADVO "
	cQrySelect +=       " ,RD03.RD0_NOME  RD0_NOMEESTA  "
	cQrySelect +=       " ,RD03.RD0_SIGLA RD0_SIGLAESTA "
	cQrySelect +=       " ,NSZ.NSZ_CAREAJ NSZ_CAREAJ "
	cQrySelect +=       " ,NRB.NRB_DESC   NRB_DESC "
	cQrySelect +=       " ,NSZ.NSZ_CSUBAR NSZ_CSUBAR "
	cQrySelect +=       " ,NRL.NRL_DESC   NRL_DESC "
	cQrySelect +=       " ,NT9.NT9_NOME   PARTCON "
	cQrySelect +=       ", NUQ.NUQ_NUMPRO NUMPRO"
		
	cQryFrom   := " FROM " + RetSqlName('NSZ') + " NSZ INNER JOIN " + RetSqlName('SA1') + " SA1 ON (SA1.A1_COD = NSZ.NSZ_CCLIEN) "
	cQryFrom   +=                                                                           " AND (SA1.A1_LOJA = NSZ.NSZ_LCLIEN) "
	cQryFrom   +=                                                                           " AND (SA1.A1_FILIAL = '" + xFilial("SA1") + "') "
	cQryFrom   +=                                                                           " AND (SA1.D_E_L_E_T_ = ' ') " 
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('NVE') + " NVE  ON (NVE.NVE_NUMCAS = NSZ.NSZ_NUMCAS) "
	cQryFrom   +=                                                                           " AND (NVE.NVE_CCLIEN = NSZ.NSZ_CCLIEN) "
	cQryFrom   +=                                                                           " AND (NVE.NVE_LCLIEN = NSZ.NSZ_LCLIEN) "
	cQryFrom   +=                                                                           " AND (NVE.NVE_FILIAL = '" + xFilial("NVE") + "') "
	cQryFrom   +=                                                                           " AND (NVE.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('NYB') + " NYB  ON (NYB.NYB_COD = NSZ.NSZ_TIPOAS) "
	cQryFrom   +=                                                                           " AND (NYB.NYB_FILIAL = '" + xFilial("NYB") + "') "
	cQryFrom   +=                                                                           " AND (NYB.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('NYB') + " NYB2 ON (NYB2.NYB_COD = NYB.NYB_CORIG) "
	cQryFrom   +=                                                                           " AND (NYB2.NYB_FILIAL = '" + xFilial("NYB") + "') "
	cQryFrom   +=                                                                           " AND (NYB2.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('RD0') + " RD01 ON (RD01.RD0_CODIGO = NSZ.NSZ_CPART1) "
	cQryFrom   +=                                                                           " AND (RD01.RD0_FILIAL = '" + xFilial("RD0") + "') "
	cQryFrom   +=                                                                           " AND (RD01.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('RD0') + " RD02 ON (RD02.RD0_CODIGO = NSZ.NSZ_CPART2) "
	cQryFrom   +=                                                                           " AND (RD02.RD0_FILIAL = '" + xFilial("RD0") + "') "
	cQryFrom   +=                                                                           " AND (RD02.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('RD0') + " RD03 ON (RD03.RD0_CODIGO = NSZ.NSZ_CPART3) "
	cQryFrom   +=                                                                           " AND (RD03.RD0_FILIAL = '" + xFilial("RD0") + "') "
	cQryFrom   +=                                                                           " AND (RD03.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('NRB') + " NRB  ON (NRB.NRB_COD = NSZ.NSZ_CAREAJ) "
	cQryFrom   +=                                                                           " AND (NRB.NRB_FILIAL = '" + xFilial("NRB") + "') "
	cQryFrom   +=                                                                           " AND (NRB.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT  JOIN " + RetSqlName('NRL') + " NRL  ON (NRL.NRL_COD = NSZ.NSZ_CSUBAR) "
	cQryFrom   +=                                                                           " AND (NRL.NRL_CAREA = NRB.NRB_COD) "
	cQryFrom   +=                                                                           " AND (NRL.NRL_FILIAL = '" + xFilial("NRL") + "') "
	cQryFrom   +=                                                                           " AND (NRL.D_E_L_E_T_ = ' ') "
	cQryFrom   +=                                   " LEFT JOIN " + RetSqlName('NT9') + " NT9 ON (NT9.NT9_CAJURI = NSZ.NSZ_COD "
	cQryFrom   +=                                                                           " AND NT9.NT9_FILIAL  = '" + xFilial("NT9") + "' "
	cQryFrom   +=                                                                           " AND NT9.NT9_PRINCI = '1' "
	cQryFrom   +=                                                                           " AND NT9.NT9_TIPOCL = '2' "
	cQryFrom   +=                                                                           " AND (NT9.NT9_TIPOEN = '1' "
	cQryFrom   +=                                                                           " OR   NT9.NT9_TIPOEN = '2') "
	cQryFrom   +=                                                                           " AND NT9.D_E_L_E_T_ = ' ')  "
	cQryFrom   +=                                   "LEFT JOIN " + RetSqlName('NUQ') + " NUQ ON (NUQ.NUQ_CAJURI = NSZ.NSZ_COD "
	cQryFrom   +=                                                                           "AND NUQ.NUQ_INSATU  = '1' "	
	cQryFrom   +=                                                                           "AND NUQ.NUQ_FILIAL  = '" + xFilial("NUQ") + "' "
	cQryFrom   +=                                                                           "AND NUQ.D_E_L_E_T_ = ' ' ) "
	
	
	cQryWhere  := " WHERE NSZ.NSZ_FILIAL = '" + xFilial('NSZ')+ "'"
	cQryWhere  += "   AND NSZ.D_E_L_E_T_ = ' ' "
	cQryWhere  += "   AND NSZ.NSZ_TIPOAS IN (" + cTpAJ + ") "
	
	If !Empty(cSearchKey)
		cSearchKey := Lower(StrTran(JurLmpCpo( cSearchKey,.F. ),'#',''))
       
		cWhere    := " AND " + JurFormat("NT9_NOME", .T.,.T.) + " Like '%" + cSearchKey + "%'"
		cExists   := " AND (" + SUBSTR(JurGtExist(RetSqlName("NT9"), cWhere),5)
		cQryWhere += cExists
			
		cWhere    := " AND " + JurFormat("NUQ_NUMPRO", .F.,.T.) + " Like '%" + cSearchKey + "%'"
		cExists   := " OR " + SUBSTR(JurGtExist(RetSqlName("NUQ"), cWhere),5)
		cQryWhere += cExists
		
		cWhere    := " AND " + JurFormat("NSZ_DETALH", .T.,.T.) + " Like '%" + cSearchKey + "%')"
		cExists   := " OR " + SUBSTR(JurGtExist(RetSqlName("NSZ"), cWhere),5)
		cQryWhere += cExists
	
	EndIf
	 
	cQryWhere  += VerRestricao()
	
	If !Empty(aSQLRest)
		cQryWhere += " AND ("+Ja162SQLRt(aSQLRest, , , , , , , , , cTpAJ)+")"
	EndIf
	
	If !Empty(cCodProc) 	
		cQryWhere += " AND NSZ.NSZ_COD = '" + cCodProc + "'"
	EndIf
	
	cQuery := cQrySelect + cQryFrom + cQryWhere + cQryOrder
	
	cQuery := ChangeQuery(cQuery)
	
	cQuery := StrTran(cQuery,",' '",",''")
	
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	oResponse['processes'] := {}
	
	nQtdRegIni := ((nPage-1) * nPageSize)
	// Define o range para inclusão no JSON
	nQtdRegFim := (nPage * nPageSize)
	nQtdReg    := 0
	
	If !Empty(cCodProc)
		oResponse['operation'] := "DetailProcess"
	Else
		oResponse['operation'] := "ListProcess"
	EndIf
	
	oResponse['userName'] := cUserName
	
	//oResponse['query'] := cQuery
	
	While (cAlias)->(!Eof())
		
		nQtdReg++
		// Verifica se o registro está no range da pagina
		if (nQtdReg > nQtdRegIni .AND. nQtdReg <= nQtdRegFim) 
			nIndexJSon++
			
			// Assunto Juridico
			cCajuri := (cAlias)->NSZ_COD
			Aadd(oResponse['processes'], JsonObject():New())
			
			oResponse['processes'][nIndexJSon]['processId']         := cCajuri

			oResponse['processes'][nIndexJSon]['assJur']            := JConvUTF8((cAlias)->NSZ_TIPOAS)
			oResponse['processes'][nIndexJSon]['assJurDesc']        := JConvUTF8((cAlias)->NYB_DESC)
			oResponse['processes'][nIndexJSon]['entryDate']         := JConvUTF8((cAlias)->NSZ_DTENTR)
			oResponse['processes'][nIndexJSon]['provisionValue']    := (cAlias)->VPROV
			
			// Area
			oResponse['processes'][nIndexJSon]['area'] := {}
			Aadd(oResponse['processes'][nIndexJSon]['area'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['area'])['code']        := JConvUTF8((cAlias)->NSZ_CAREAJ) 
			aTail(oResponse['processes'][nIndexJSon]['area'])['description'] := JConvUTF8((cAlias)->NRB_DESC)
			
			// Subarea
			oResponse['processes'][nIndexJSon]['subarea'] := {}
			Aadd(oResponse['processes'][nIndexJSon]['subarea'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['subarea'])['code']        := JConvUTF8((cAlias)->NSZ_CSUBAR) 
			aTail(oResponse['processes'][nIndexJSon]['subarea'])['description'] := JConvUTF8((cAlias)->NRL_DESC)
			
			// Caso
			oResponse['processes'][nIndexJSon]['matter'] := {}
			Aadd(oResponse['processes'][nIndexJSon]['matter'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['matter'])['code']        := JConvUTF8((cAlias)->NSZ_NUMCAS) 
			aTail(oResponse['processes'][nIndexJSon]['matter'])['description'] := JConvUTF8((cAlias)->NVE_TITULO)
			
			// Cliente
			oResponse['processes'][nIndexJSon]['company'] := {}
			Aadd(oResponse['processes'][nIndexJSon]['company'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['company'])['code'] := JConvUTF8((cAlias)->NSZ_CCLIEN) + '-' +; 
																	               JConvUTF8((cAlias)->NSZ_LCLIEN)
			aTail(oResponse['processes'][nIndexJSon]['company'])['name'] := JConvUTF8((cAlias)->SA1_NOME)
			
			// Status do Processo
			cNszSituac := JConvUTF8((cAlias)->NSZ_SITUAC)
			oResponse['processes'][nIndexJSon]['status'] := {}
			Aadd(oResponse['processes'][nIndexJSon]['status'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['status'])['code'] := cNszSituac
			
			If (cNszSituac == '1')
				aTail(oResponse['processes'][nIndexJSon]['status'])['description'] := JConvUTF8(STR0005) // Em andamento
			Else
				aTail(oResponse['processes'][nIndexJSon]['status'])['description'] := JConvUTF8(STR0006) // Encerrado
			EndIf
			
			// Participantes do Processo
			// Responsável
			oResponse['processes'][nIndexJSon]['staff'] := {}
			Aadd(oResponse['processes'][nIndexJSon]['staff'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['staff'])['position'] := JConvUTF8(STR0007)  // Responsável
			aTail(oResponse['processes'][nIndexJSon]['staff'])['name']     := JConvUTF8((cAlias)->RD0_NOMERESP)
			aTail(oResponse['processes'][nIndexJSon]['staff'])['initials'] := JConvUTF8((cAlias)->RD0_SIGLARESP)

			// Advogado
			Aadd(oResponse['processes'][nIndexJSon]['staff'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['staff'])['position'] := JConvUTF8(STR0008)  // Advogado
			aTail(oResponse['processes'][nIndexJSon]['staff'])['name']     := JConvUTF8((cAlias)->RD0_NOMEADVO)
			aTail(oResponse['processes'][nIndexJSon]['staff'])['initials'] := JConvUTF8((cAlias)->RD0_SIGLAADVO)

			// Estagiário
			Aadd(oResponse['processes'][nIndexJSon]['staff'], JsonObject():New())
			aTail(oResponse['processes'][nIndexJSon]['staff'])['position'] := JConvUTF8(STR0009) // Estagiário
			aTail(oResponse['processes'][nIndexJSon]['staff'])['name']     := JConvUTF8((cAlias)->RD0_NOMEESTA)
			aTail(oResponse['processes'][nIndexJSon]['staff'])['initials'] := JConvUTF8((cAlias)->RD0_SIGLAESTA)
			
			// Envolvidos - Parte contraria
			oResponse['processes'][nIndexJSon]['oppositeParty'] := JConvUTF8((cAlias)->PARTCON)
			
			// Para o ListProcess
			If Empty(cCodProc)
				// Instância
				aNuq := JWsLpGtNuq(cCajuri,.T.) // Somente a instância atual
				
				oResponse['processes'][nIndexJSon]['instance'] := {}
				
				if !Empty(aNuq)
					nCount := 0
					
					For nCount := 1 to Len(aNuq)
						Aadd(oResponse['processes'][nIndexJSon]['instance'], JsonObject():New())
						cInstan    := JConvUTF8(aNuq[nCount][1])
						cNuqInstan := JConvUTF8(aNuq[nCount][3])
						
						aTail(oResponse['processes'][nIndexJSon]['instance'])['id']             := cInstan 
						aTail(oResponse['processes'][nIndexJSon]['instance'])['instaAtual']     := JConvUTF8(aNuq[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['numInstance']    := JConvUTF8(aNuq[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['displayName']    := JGetInsDes(cNuqInstan)
						aTail(oResponse['processes'][nIndexJSon]['instance'])['processNumber']  := JConvUTF8(aNuq[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['natureCode']     := JConvUTF8(aNuq[nCount][5])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['nature']         := JConvUTF8(aNuq[nCount][6])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['cityCode']       := JConvUTF8(aNuq[nCount][7])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['city']           := JConvUTF8(aNuq[nCount][8])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['distribution']   := JConvUTF8(aNuq[nCount][9])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['local']          := JConvUTF8(aNuq[nCount][10])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['districtCourt']  := JConvUTF8(aNuq[nCount][11])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['branch']         := JConvUTF8(aNuq[nCount][12])
					Next
				EndIf
				
			// Para o DetailProcess
			Else

				// Follow-up
				oResponse['processes'][nIndexJSon]['fup'] := {}
				oResponse['processes'][nIndexJSon]['fup'] :=  JWsListFup(cCajuri,oResponse,nIndexJSon)
				
				// Instância
				aNuq := JWsLpGtNuq(cCajuri,.F.) // Todas as instâncias
				
				oResponse['processes'][nIndexJSon]['instance'] := {}
				
				if !Empty(aNuq)
					nCount := 0
					
					For nCount := 1 to Len(aNuq)
						Aadd(oResponse['processes'][nIndexJSon]['instance'], JsonObject():New())
						cInstan    := JConvUTF8(aNuq[nCount][1])
						cNuqInstan := JConvUTF8(aNuq[nCount][3])
						
						aTail(oResponse['processes'][nIndexJSon]['instance'])['id']             := cInstan 
						aTail(oResponse['processes'][nIndexJSon]['instance'])['instaAtual']     := JConvUTF8(aNuq[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['numInstance']    := JConvUTF8(aNuq[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['displayName']    := JGetInsDes(cNuqInstan)
						aTail(oResponse['processes'][nIndexJSon]['instance'])['processNumber']  := JConvUTF8(aNuq[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['natureCode']     := JConvUTF8(aNuq[nCount][5])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['nature']         := JConvUTF8(aNuq[nCount][6])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['cityCode']       := JConvUTF8(aNuq[nCount][7])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['city']           := JConvUTF8(aNuq[nCount][8])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['distribution']   := JConvUTF8(aNuq[nCount][9])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['local']          := JConvUTF8(aNuq[nCount][10])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['districtCourt']  := JConvUTF8(aNuq[nCount][11])
						aTail(oResponse['processes'][nIndexJSon]['instance'])['branch']         := JConvUTF8(aNuq[nCount][12])
					Next
				EndIf
				
				// Envolvidos
				aNt9 := JWsLpGtNt9(cCajuri,0)
				oResponse['processes'][nIndexJSon]['party'] := {}
				
				If !Empty(aNt9)
					nCount := 0
					For nCount := 1 to Len(aNt9)
						Aadd(oResponse['processes'][nIndexJSon]['party'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['party'])['id']           := JConvUTF8(aNt9[nCount][1])
						aTail(oResponse['processes'][nIndexJSon]['party'])['entity']       := JConvUTF8(aNt9[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['party'])['sourceEntity'] := JConvUTF8(aNt9[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['party'])['main']         := JConvUTF8(aNt9[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['party'])['name']         := JConvUTF8(aNt9[nCount][5])
						aTail(oResponse['processes'][nIndexJSon]['party'])['code']         := JConvUTF8(aNt9[nCount][6])
						aTail(oResponse['processes'][nIndexJSon]['party'])['relationCode'] := JConvUTF8(aNt9[nCount][7])
						aTail(oResponse['processes'][nIndexJSon]['party'])['relationName'] := JConvUTF8(aNt9[nCount][8])
						aTail(oResponse['processes'][nIndexJSon]['party'])['positionCode'] := JConvUTF8(aNt9[nCount][9])
						aTail(oResponse['processes'][nIndexJSon]['party'])['position']     := JConvUTF8(aNt9[nCount][10])
					Next
				EndIf
						
				// Objetos 
				aNsy := JWsLpGtNsy(cCajuri)
				oResponse['processes'][nIndexJSon]['values_and_contingency'] := {}
				
				If !Empty(aNsy)
					For nCount := 1 to Len(aNsy)
						Aadd(oResponse['processes'][nIndexJSon]['values_and_contingency'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['probability_of_winning'] := JConvUTF8(aNsy[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['description'] := JConvUTF8(aNsy[nCount][3])
	
						aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['values'] := {}
						Aadd(aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['values'], JsonObject():New())
	
						aTail(aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['values'])['description'] := JConvUTF8(aNsy[nCount][5])
						aTail(aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['values'])['value']       := aNsy[nCount][7]
						aTail(aTail(oResponse['processes'][nIndexJSon]['values_and_contingency'])['values'])['currency']    := JConvUTF8(aNsy[nCount][10])
					Next
				EndIf
				
				// Andamento - Decisão
				aNT4Dec := JWsLpGtNt4(cCajuri, 1)
				oResponse['processes'][nIndexJSon]['decisions'] := {}
				If !Empty(aNT4Dec)
					For nCount := 1 to Len(aNT4Dec)
						Aadd(oResponse['processes'][nIndexJSon]['decisions'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['decisions'])['id']       := JConvUTF8(aNT4Dec[nCount][1])
						aTail(oResponse['processes'][nIndexJSon]['decisions'])['title']    := JConvUTF8(aNT4Dec[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['decisions'])['date']     := JConvUTF8(aNT4Dec[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['decisions'])['sentence'] := JConvUTF8(aNT4Dec[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['decisions'])['instance'] := JConvUTF8(aNT4Dec[nCount][5])
					Next
				EndIf			
				
				// Andamento - Liminar
				aNT4Inj := JWsLpGtNt4(cCajuri, 2)
				oResponse['processes'][nIndexJSon]['injuctions'] := {} 
				If !Empty(aNT4Inj)
					For nCount := 1 to Len(aNT4Inj)
						Aadd(oResponse['processes'][nIndexJSon]['injuctions'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['injuctions'])['id']       := JConvUTF8(aNT4Inj[nCount][1])
						aTail(oResponse['processes'][nIndexJSon]['injuctions'])['title']    := JConvUTF8(aNT4Inj[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['injuctions'])['date']     := JConvUTF8(aNT4Inj[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['injuctions'])['sentence'] := JConvUTF8(aNT4Inj[nCount][4])
					Next
				EndIf			
				
				// Andamento
				aNT4 := JWsLpGtNt4(cCajuri)
				oResponse['processes'][nIndexJSon]['history'] := {} 
				If !Empty(aNT4)
					For nCount := 1 to Len(aNT4)
						Aadd(oResponse['processes'][nIndexJSon]['history'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['history'])['id']       := JConvUTF8(aNT4[nCount][1])
						aTail(oResponse['processes'][nIndexJSon]['history'])['title']    := JConvUTF8(aNT4[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['history'])['date']     := JConvUTF8(aNT4[nCount][3])
					Next
				EndIf
				
				// Garantia
				aNt2 := JWsLpGtNt2(cCajuri)
				oResponse['processes'][nIndexJSon]['guarantees'] := {}
				If !Empty(aNt2)
					For nCount := 1 to Len(aNt2)
						Aadd(oResponse['processes'][nIndexJSon]['guarantees'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['guarantees'])['identifier'] := JConvUTF8(aNt2[nCount][2])
						aTail(oResponse['processes'][nIndexJSon]['guarantees'])['description'] := JConvUTF8(aNt2[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['guarantees'])['date'] := JConvUTF8(aNt2[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['guarantees'])['value'] := JConvUTF8(aNt2[nCount][5])
					Next
				EndIf			
				
				// Despesas
				aNt3 := JWsLpGtNt3(cCajuri)
				oResponse['processes'][nIndexJSon]['expenses'] := {} 
				If !Empty(aNt3)
					For nCount := 1 to Len(aNt3)
						Aadd(oResponse['processes'][nIndexJSon]['expenses'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['expenses'])['identifier']  := JConvUTF8(aNt3[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['expenses'])['description'] := JConvUTF8(aNt3[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['expenses'])['date'] 	      := JConvUTF8(aNt3[nCount][5])
						aTail(oResponse['processes'][nIndexJSon]['expenses'])['value']       := JConvUTF8(aNt3[nCount][6])
					Next
				EndIf			
				
				// Encerramento
				aNszEnc := JWsLpGtEnc(cCajuri)
				oResponse['processes'][nIndexJSon]['closure'] := {} 
				If !Empty(aNszEnc)
					For nCount := 1 to Len(aNszEnc)
						Aadd(oResponse['processes'][nIndexJSon]['closure'], JsonObject():New())
						aTail(oResponse['processes'][nIndexJSon]['closure'])['type'] 	     := JConvUTF8(aNszEnc[nCount][3])
						aTail(oResponse['processes'][nIndexJSon]['closure'])['description'] := JConvUTF8(aNszEnc[nCount][4])
						aTail(oResponse['processes'][nIndexJSon]['closure'])['date']        := JConvUTF8(aNszEnc[nCount][5])
						aTail(oResponse['processes'][nIndexJSon]['closure'])['finalValue']  := JConvUTF8(aNszEnc[nCount][6])
						aTail(oResponse['processes'][nIndexJSon]['closure'])['veredict']    := JConvUTF8(aNszEnc[nCount][7])
					Next
				EndIf	
			EndIF
		Elseif (nQtdReg == nQtdRegFim + 1)
			lHasNext := .T.
		Endif
		
		(cAlias)->(DbSkip())
	End	
	
	// Verifica se há uma proxima pagina 
	If (lHasNext)
		oResponse['hasNext'] := "true"
	Else
		oResponse['hasNext'] := "false"
	EndIf
	
	oResponse['length'] := nQtdReg
	
Return oResponse

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNta(cFollowup)
Retorna um array com os Follow-ups do Assunto Jurídico

@param cCajuri - Cajuri para consulta
@param lMax - Irá retornar somente o Ultimo Follow-up com base na Data/Hora

@Return	aFollowup Array de Follow-ups

@author Willian Yoshiaki Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNta(cCajuri, lMax)
Local aFollowup := {}
Local cSQL    := ''
Local cSqlSelect, cSqlFrom, cSqlWhere
Local aArea   := GetArea()
Local cAlias  := GetNextAlias()
Local cSqlMax := ""

Default lMax := .T.
	
	cSqlSelect := " SELECT NTA.NTA_COD    NTA_COD "
	cSqlSelect += 		 ",NTA.NTA_DTFLWP NTA_DTFLWP "
	cSqlSelect += 		 ",NTA.NTA_HORA   NTA_HORA "
	cSqlSelect += 		 ",NTA.NTA_CRESUL NTA_CRESUL "
	cSqlSelect += 		 ",NQS.NQS_DESC   NQS_DESC "
	cSqlSelect += 		 ",NQN.NQN_TIPO   NQN_TIPO "
    
	cSqlFrom := " FROM " + RetSqlName("NTA") + " NTA INNER JOIN " + RetSqlName("NQN") + " NQN ON (NQN.NQN_COD = NTA.NTA_CRESUL) "
	cSqlFrom +=                 					                 	     " AND (NQN.NQN_FILIAL = '" + xFilial("NQN") + "') "
	cSqlFrom +=                 					                 	     " AND (NQN.D_E_L_E_T_ = ' ') "
	cSqlFrom +=                 " INNER JOIN " + RetSqlName("NTE") + " NTE ON (NTE.NTE_CFLWP = NTA.NTA_COD) "  
	cSqlFrom +=                 					                 	     " AND (NTE.NTE_CAJURI = NTA.NTA_CAJURI) "
	cSqlFrom +=                 					                 	     " AND (NTE.NTE_FILIAL = '" + xFilial("NTE") + "') "
	cSqlFrom +=                 					                 	     " AND (NTE.D_E_L_E_T_ = ' ') "
	cSqlFrom +=                 " INNER JOIN " + RetSqlName("RD0") + " RD0 ON (RD0.RD0_CODIGO = NTE.NTE_CPART) "
	cSqlFrom +=                 					                 	     " AND (RD0.RD0_FILIAL = '" + xFilial("RD0") + "')"
	cSqlFrom +=                 					                 	     " AND (RD0.D_E_L_E_T_ = ' ') "		
	cSqlFrom +=                 " INNER JOIN " + RetSqlName("NQS") + " NQS ON (NQS.NQS_COD = NTA.NTA_CTIPO) "
	cSqlFrom +=                 					                 	     " AND (NQS.NQS_FILIAL = '" + xFilial("NQS") + "')"
	cSqlFrom +=                 					                 	     " AND (NQS.D_E_L_E_T_ = ' ') "		
	
	cSqlWhere := " WHERE NTA.NTA_FILIAL = '" + xFilial("NTA") + "'"
	cSqlWhere +=   " AND NTA.NTA_CAJURI = '" + cCajuri + "'"
	
	If lMax
		cSqlMax := " SELECT MAX(NTA2.NTA_DTFLWP + NTA2.NTA_HORA) NTA_DTFLWP"
		cSqlMax += " FROM " + RetSqlName("NTA") + " NTA2 "
		cSqlMax += " WHERE NTA2.NTA_CAJURI = '" + cCajuri +"'"
       cSqlMax +=   " AND NTA2.NTA_FILIAL = '" + xFilial("NTA") + "'"
        
       cSqlWhere += " AND NTA.NTA_DTFLWP + NTA.NTA_HORA = (" + cSqlMax + ")" 	
	EndIf
	
	cSql := cSqlSelect + cSqlFrom + cSqlWhere
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSql ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
		aAdd( aFollowup, { (cAlias)->NTA_COD, (cAlias)->NTA_DTFLWP, (cAlias)->NTA_HORA, (cAlias)->NTA_CRESUL, (cAlias)->NQS_DESC, (cAlias)->NQN_TIPO} )
		(cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)

Return aFollowup


//-------------------------------------------------------------------
/*/{Protheus.doc} getPar(cFollowup)
Retorna um array com os participantes responsáveis pelo Fup

@param cFollowup

@Return	aSigla  array de participantes responsáveis pelo FUP.

@author Beatriz Gomes
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNte(cFollowup) 
Local aSigla := {}
Local cSQL   := ''
Local aArea  := GetArea()
Local cAlias := GetNextAlias()

	cSQL  := "SELECT RD0.RD0_CODIGO RD0_COD "
	cSQL  +=      " ,RD0.RD0_SIGLA  RD0_SIGLA "
	cSQL  +=      " ,RD0.RD0_NOME   RD0_NOME "
	cSQL  +=      " ,RD0.RD0_EMAIL  RD0_EMAIL "
	cSQL  +=      " ,RD0.RD0_FONE   RD0_FONE "
	cSQL  += " FROM "+ RetSqlname('NTE') +" NTE INNER JOIN " + RetSqlname('RD0') + " RD0 ON (NTE.NTE_CPART = RD0.RD0_CODIGO) "
	cSQL  +=                 					                 	         	            " AND (RD0.D_E_L_E_T_ = ' ') "
	cSQL  += " WHERE NTE.D_E_L_E_T_ = ' ' " 
	cSQL  +=   " AND NTE.NTE_FILIAL = '" + xFilial('NTA') + "' "
	cSQL  +=   " AND NTE.NTE_CFLWP  = '" + cFollowup + "' " 
	cSQL  +=   " AND RD0.RD0_FILIAL = '" + xFilial('RD0') + "' "
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
	  	aAdd( aSigla, { (cAlias)->RD0_COD,(cAlias)->RD0_SIGLA,(cAlias)->RD0_NOME, (cAlias)->RD0_EMAIL,(cAlias)->RD0_FONE} )
		(cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aArea)
Return aSigla


//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNyb()
Retorna a lista de Nyb

@Return cListNyb - Lista dos tipos de assunto juridicos concatenados

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNyb()
Local cListNyb := ""
Local cSql     := ""
Local aArea    := GetArea()
Local cAliasNyb:= GetNextAlias()

	cSql := "SELECT NYB_COD FROM " + RetSqlname("NYB") + " WHERE D_E_L_E_T_ = ' ' "
	
	cSQL := ChangeQuery(cSQL)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNyb, .T., .F.)
	
	While !(cAliasNyb)->(Eof())
		cListNyb += AllTrim((cAliasNyb)->NYB_COD) + ","
		(cAliasNyb)->( dbSkip() )
	End
	
	If !Empty(cListNyb)
		cListNyb := Left(cListNyb,Len(cListNyb)-1)
	EndIf
	
	RestArea(aArea)
Return cListNyb

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNuq(cCajuri, lOrigem)
Retorna a lista de Nuq

@param cCajuri - Código do assunto jurídico

@Return cListNuq - Lista da instância do assunto juridico

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNuq(cCajuri, lOrigem)
Local aNuq      := {}
Local cSql      := ""
Local aArea     := GetArea()
Local cAliasNuq := GetNextAlias()
Default lOrigem := .F. 

	cSQL  := " SELECT NUQ.NUQ_COD    NUQ_COD "
	cSQL  +=        ",NUQ.NUQ_INSATU NUQ_INSATU "
	cSQL  +=        ",NUQ.NUQ_INSTAN NUQ_INSTAN "
	cSQL  +=        ",NUQ.NUQ_NUMPRO NUQ_NUMPRO "
	cSQL  +=        ",NUQ.NUQ_CNATUR NUQ_CNATUR "
	cSQL  +=        ",NQ1.NQ1_DESC   NQ1_DESC "
	cSQL  +=        ",NUQ.NUQ_CMUNIC NUQ_CMUNIC "
	cSQL  +=        ",CC2.CC2_MUN    CC2_MUN "
	cSQL  +=        ",NUQ.NUQ_DTDIST NUQ_DTDIST "
	cSQL  +=        ",NQ6.NQ6_DESC   NQ6_DESC "
	cSQL  +=        ",NQC.NQC_DESC   NQC_DESC "
	cSQL  +=        ",NQE.NQE_DESC   NQE_DESC "
	cSQL  +=        ",NUQ.NUQ_CDECIS NUQ_CDECIS "
	cSQL  +=        ",NQQ.NQQ_DESC   NQQ_DESC "
	cSQL  +=        ",NUQ.NUQ_DTDECI NUQ_DTDECI "
	
	cSQL  += "FROM "+ RetSqlname('NUQ') +" NUQ INNER JOIN "+ RetSqlname('NQ1') +" NQ1 ON (NQ1.NQ1_COD    = NUQ.NUQ_CNATUR) AND (NQ1.NQ1_FILIAL = '" + xFilial("NQ1") + "') "
	cSQL  +=                                                                       " AND (NQ1.D_E_L_E_T_ = ' ' ) " 
	cSQL  +=                                  "LEFT  JOIN "+ RetSqlname('CC2') +" CC2 ON (CC2.CC2_CODMUN = NUQ.NUQ_CMUNIC) AND (CC2.CC2_FILIAL = '" + xFilial("CC2") + "') "
	cSQL  +=                                                                       " AND (CC2.D_E_L_E_T_ = ' ' ) " 
	cSQL  +=                                  "LEFT  JOIN "+ RetSqlname('NQ6') +" NQ6 ON (NQ6.NQ6_COD    = NUQ.NUQ_CCOMAR) AND (NQ6.NQ6_FILIAL = '" + xFilial("NQ6") + "') "
	cSQL  +=                                                                       " AND (NQ6.D_E_L_E_T_ = ' ' ) "
	cSQL  +=                                  "LEFT  JOIN "+ RetSqlname('NQC') +" NQC ON (NQC.NQC_COD    = NUQ.NUQ_CLOC2N) AND (NQC.NQC_CCOMAR = NQ6.NQ6_COD) AND (NQC.NQC_FILIAL = '" + xFilial("NQC") + "') "
	cSQL  +=                                                                       " AND (NQC.D_E_L_E_T_ = ' ' ) "
	cSQL  +=                                  "LEFT  JOIN "+ RetSqlname('NQE') +" NQE ON (NQE.NQE_COD    = NUQ.NUQ_CLOC3N) AND (NQE.NQE_CLOC2N = NQC.NQC_COD) AND (NQE.NQE_FILIAL = '" + xFilial("NQE") + "') "
	cSQL  +=                                                                       " AND (NQE.D_E_L_E_T_ = ' ' ) "
	cSQL  +=                                  "LEFT  JOIN "+ RetSqlname('NQQ') +" NQQ ON (NQQ.NQQ_COD    = NUQ.NUQ_CDECIS) AND (NQQ.NQQ_FILIAL = '" + xFilial("NUQ") + "') "
	cSQL  +=                                                                       " AND (NQQ.D_E_L_E_T_ = ' ' ) "
	cSQL  += "WHERE NUQ.NUQ_FILIAL = '" + xFilial("NUQ") + "' "
	cSQL  +=  " AND NUQ.NUQ_CAJURI = '" + cCajuri + "' "
	cSQL  +=  " AND NUQ.D_E_L_E_T_  = ' ' "
	
	If lOrigem
		cSQL += " AND NUQ.NUQ_INSATU = '1' "
	EndIf
	
	cSQL := ChangeQuery(cSQL)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNuq, .T., .F.)
	
	While !(cAliasNuq)->(Eof())
		aAdd( aNuq, { (cAliasNuq)->NUQ_COD,(cAliasNuq)->NUQ_INSATU,(cAliasNuq)->NUQ_INSTAN, (cAliasNuq)->NUQ_NUMPRO,(cAliasNuq)->NUQ_CNATUR,;
				       (cAliasNuq)->NQ1_DESC, (cAliasNuq)->NUQ_CMUNIC, (cAliasNuq)->CC2_MUN, (cAliasNuq)->NUQ_DTDIST,(cAliasNuq)->NQ6_DESC,;
				       (cAliasNuq)->NQC_DESC, (cAliasNuq)->NQE_DESC, (cAliasNuq)->NUQ_CDECIS, (cAliasNuq)->NQQ_DESC, (cAliasNuq)->NUQ_DTDECI} )
		
		(cAliasNuq)->( dbSkip() )
	End
	
	RestArea(aArea)
Return aNuq

//-------------------------------------------------------------------
/*/{Protheus.doc} JwsLpGtNt9(cCajuri, cTipoEnt)
Retorna a lista de NT9

@param cCajuri - Código do assunto jurídico
@param cTipoEnt - Numero do Polo

@Return aNt9 - Lista do Envolvido

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNt9(cCajuri, cTipoEnt)
Local aNt9 		 := {}
Local cSql 		 := ""
Local aArea 	 := GetArea()
Local cAliasNt9  := GetNextAlias()
Local cNT9Codigo := ""
Local cNT9Loja   := ""
Local cNT9Nome   := ""
Local cNT9Entida := ""

Default cTipoEnt := 0

	cSQL  := " SELECT NT9.NT9_COD    NT9_COD "
	cSQL  +=        ",NT9.NT9_CODENT NT9_CODENT "
	cSQL  +=        ",NT9.NT9_ENTIDA NT9_ENTIDA "
	cSQL  +=        ",NT9.NT9_PRINCI NT9_PRINCI "
	cSQL  +=        ",NT9.NT9_NOME   NT9_NOME "
	cSQL  +=        ",NT9.NT9_CEMPCL NT9_CEMPCL "
	cSQL  +=        ",NT9.NT9_LOJACL NT9_LOJACL "
	cSQL  +=        ",NT9.NT9_CFORNE NT9_CFORNE "
	cSQL  +=        ",NT9.NT9_LFORNE NT9_LFORNE "
	cSQL  +=        ",NT9.NT9_CTPENV NT9_CTPENV "
	cSQL  +=        ",NQA.NQA_DESC   NQA_DESC "
	cSQL  +=        ",NT9.NT9_ENDECL NT9_ENDECL "
	cSQL  +=        ",NT9.NT9_CCRGDP NT9_CCRGDP "
	cSQL  +=        ",SQ3.Q3_DESCSUM Q3_DESCSUM "
	cSQL  += " FROM "+ RetSqlname('NT9') +" NT9 INNER JOIN "+ RetSqlname('NQA') +" NQA ON (NQA.NQA_COD = NT9.NT9_CTPENV) "
	cSQL  +=                                                                        " AND (NQA.NQA_FILIAL = '" + xFilial("NQA") + "') "
	cSQL  +=                                                                        " AND (NQA.D_E_L_E_T_ = ' ') "
	cSQL  +=                                  " LEFT  JOIN "+ RetSqlName('SQ3') +" SQ3 ON (SQ3.Q3_CARGO = NT9.NT9_CCRGDP) "
	cSQL  +=                                                                        " AND (SQ3.Q3_FILIAL = '" + xFilial("SQ3") + "') "
	cSQL  +=                                                                        " AND (SQ3.D_E_L_E_T_ = ' ') "
	cSQL  += " WHERE NT9.NT9_CAJURI = '" + cCajuri + "'"
	cSQL  +=   " AND NT9.NT9_FILIAL = '" + xFilial("NT9") + "' "
	cSQL  +=   " AND NT9.D_E_L_E_T_ = ' ' "

	
	Do Case
		Case cTipoEnt == 1 // Polo Ativo
			cSQL += "AND NQA.NQA_POLOAT =  1 " 
		Case cTipoEnt == 2 // Polo Passivo
			cSQL += "AND NQA.NQA_POLOPA =  1 " 
		Case cTipoEnt == 3 // Terceiro Interessado
			cSQL += "AND NQA.NQA_TERCIN =  1 " 
		Case cTipoEnt == 4 // Sociedade Envolvida
			cSQL += "AND NQA.NQA_SOCIED =  1 " 
		Case cTipoEnt == 5 // Participação Societária
			cSQL += "AND NQA.NQA_PARTIC =  1 " 
		Case cTipoEnt == 6 // Administração
			cSQL += "AND NQA.NQA_ADMINI =  1 " 
	End Case
	
	cSQL := ChangeQuery(cSQL)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNt9, .T., .F.)
	
	While !(cAliasNt9)->(Eof())
		cNT9Entida := (cAliasNt9)->NT9_ENTIDA
		
		Do Case
		 	Case cNT9Entida == "SA1"
		 		cNT9Codigo := (cAliasNt9)->NT9_CEMPCL
		 		cNT9Loja   := (cAliasNt9)->NT9_LOJACL
		 		
		 	Case cNT9Entida == "SA2"
		 		cNT9Codigo := (cAliasNt9)->NT9_CFORNE                                                                                                                                                                                                                                     
		 		cNT9Loja   := (cAliasNt9)->NT9_LFORNE
		End Case 	
		
		
		aAdd( aNt9, {(cAliasNt9)->NT9_COD,;
		 			 (cAliasNt9)->NT9_CODENT,;
		 			 (cAliasNt9)->NT9_ENTIDA,;
					 (cAliasNt9)->NT9_PRINCI,;
					 (cAliasNt9)->NT9_NOME,;
					 cNT9Codigo + '-' + cNT9Loja,;
					 (cAliasNt9)->NT9_CTPENV,;
					 (cAliasNt9)->NQA_DESC,;
					 (cAliasNt9)->NT9_CCRGDP,;
					 (cAliasNt9)->Q3_DESCSUM } )
					 
		(cAliasNt9)->( dbSkip() )
	End
	
	RestArea(aArea)	

Return aNt9


//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNsy(cCajuri)
Retorna a lista de NSY

@param cCajuri - Código do assunto jurídico

@Return aNsy - Lista do Objetos

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNsy(cCajuri)
Local aNsy 		 := {}
Local cSql 		 := ""
Local aArea 	   	 := GetArea()
Local cAliasNsy  	 := GetNextAlias()
	
	cSQL  := " SELECT NSY.NSY_COD	     NSY_COD "
	cSQL  +=  	      ",NSY.NSY_CAJURI    NSY_CAJURI "
	cSQL  +=  	      ",CAST(NSY.NSY_DESC AS VARCHAR(4000)) NSY_DESC "
	cSQL  +=  	      ",NSY.NSY_CPROG     NSY_CPROG "
	cSQL  +=  	      ",NQ7.NQ7_DESC      NQ7_DESC "
	cSQL  +=  	      ",NQ7.NQ7_PORCEN    NQ7_PORCEN "
	cSQL  +=  	      ",NSY.NSY_PEVLR     NSY_PEVLR "
	cSQL  +=  	      ",NSY.NSY_CMOPED    NSY_CMOPED "
	cSQL  += 	      ",CTO.CTO_DESC      CTO_DESC "
	cSQL  += 	      ",CTO.CTO_SIMB      CTO_SIMB "
	cSQL  += " FROM "+ RetSqlname('NSY') +" NSY LEFT JOIN "+ RetSqlname('NQ7') +" NQ7 ON (NQ7.NQ7_COD = NSY.NSY_CPROG) "
	cSQL  +=                                                                       " AND (NQ7.NQ7_FILIAL = '" + xFilial("NQ7") + "') "
	cSQL  +=                                                                       " AND (NQ7.D_E_L_E_T_ = ' ') "
	cSQL  +=                                  " LEFT JOIN "+ RetSqlname('CTO') +" CTO ON (CTO.CTO_MOEDA  = NSY.NSY_CMOPED) "
	cSQL  +=                                                                       " AND (CTO.CTO_FILIAL = '" + xFilial("CTO") + "') "
	cSQL  +=                                                                       " AND (CTO.D_E_L_E_T_ = ' ') "
	cSQL  += " WHERE NSY.NSY_CAJURI = '" + cCajuri + "' "
	cSQL  +=   " AND NSY.NSY_FILIAL = '" +xFilial("NSY")+ "' "
	cSQL  +=   " AND NSY.D_E_L_E_T_ = ' ' "	
	cSQL  := ChangeQuery(cSQL)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNsy, .T., .F.)
	
	While !(cAliasNsy)->(Eof())
		aAdd( aNsy, {(cAliasNsy)->NSY_COD;
			   	    , (cAliasNsy)->NSY_CAJURI;
			   	    , (cAliasNsy)->NSY_DESC;
			   	    , (cAliasNsy)->NSY_CPROG;
			   	    , (cAliasNsy)->NQ7_DESC;
			   	    , (cAliasNsy)->NQ7_PORCEN;
			   	    , (cAliasNsy)->NSY_PEVLR;
			   	    , (cAliasNsy)->NSY_CMOPED;
			   	    , (cAliasNsy)->CTO_DESC;
			   	    , (cAliasNsy)->CTO_SIMB})
		
		(cAliasNsy)->( dbSkip() )
	End
	
	RestArea(aArea)	
Return aNsy

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNt3(cCajuri)
Retorna a lista de NT3

@param cCajuri - Código do assunto jurídico

@Return aNt3 - Lista de Despesas

@author Leandro Silva
@since 26/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNt3(cCajuri)
Local aNt3         := {}
Local cSql         := ""
Local aArea        := GetArea()
Local cAliasNt3    := GetNextAlias()
      
      cSQL  := " SELECT NT3.NT3_COD      NT3_COD    "
      cSQL  +=        ",NT3.NT3_CTPDES   NT3_CTPDES "
      cSQL  +=        ",NSR.NSR_DESC     NSR_DESC   "
      cSQL  +=        ",CAST(NT3.NT3_DESC AS VARCHAR(4000)) NT3_DESC   "
      cSQL  +=        ",NT3.NT3_DATA     NT3_DATA   "
      cSQL  +=        ",NT3.NT3_VALOR    NT3_VALOR  "
      cSQL  +=        ",NT3.NT3_CMOEDA   NT3_CMOEDA "
      cSQL  +=        ",CTO.CTO_DESC     CTO_DESC   "
      cSQL  +=        ",CTO.CTO_SIMB     CTO_SIMB   "
      cSQL  += " FROM "+ RetSqlname('NT3') +" NT3 LEFT JOIN "+ RetSqlname('NSR') +" NSR ON (NSR.NSR_COD = NT3.NT3_CTPDES) "
      cSQL  +=                                                                       " AND (NSR.NSR_FILIAL = '" + xFilial("NSR") + "') "
      cSQL  +=                                  " LEFT JOIN "+ RetSqlname('CTO') +" CTO ON (CTO.CTO_MOEDA  = NT3.NT3_CMOEDA) "
      cSQL  +=                                                                       " AND (CTO.CTO_FILIAL = '" + xFilial("CTO") + "') "
      cSQL  += " WHERE NT3.NT3_CAJURI = '" + cCajuri + "' "
      cSQL  +=   " AND NT3.NT3_FILIAL = '" +xFilial("NT3")+ "' "
      cSQL  +=   " AND NT3.D_E_L_E_T_ = ' ' "

      cSQL := ChangeQuery(cSQL)
      
      dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNt3, .T., .F.)
      
      While !(cAliasNt3)->(Eof())
            aAdd( aNt3, {(cAliasNt3)->NT3_COD;
				 			,(cAliasNt3)->NT3_CTPDES;
							,(cAliasNt3)->NSR_DESC;
							,(cAliasNt3)->NT3_DESC;
							,(cAliasNt3)->NT3_DATA;
							,(cAliasNt3)->NT3_VALOR;
							,(cAliasNt3)->NT3_CMOEDA;
							,(cAliasNt3)->CTO_DESC;
							,(cAliasNt3)->CTO_SIMB})

            (cAliasNt3)->( dbSkip() )
      End
      
      RestArea(aArea)   
Return aNt3


//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNt2(cCajuri)
Retorna a lista de NT2

@param cCajuri - Código do assunto jurídico

@author Marcelo Araujo Dente
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNt2(cCajuri)
Local aNt2      := {}
Local cSql      := ""
Local aArea     := GetArea()
Local cAliasNt2 := GetNextAlias()

	cSQL  := "SELECT NT2.NT2_COD   NT2_COD "	
	cSQL  += 		 ",NQW.NQW_DESC  NQW_DESC " 	                     //identifier: Identificador do tipo de garantia (G, A, etc).
	cSQL  +=		 ",CAST(NT2.NT2_DESC AS VARCHAR(4000)) NT2_DESC " 	//description: Descrição da garantia.
	cSQL  +=		 ",NT2.NT2_DATA  NT2_DATA "  						 	//date: Data da garantia.
	cSQL  +=		 ",NT2.NT2_VALOR NT2_VALOR " 							//value: Valor da garantia. 
	cSQL  += "FROM " + RetSqlname("NT2") + " NT2 LEFT JOIN "+ RetSqlname('NQW') +" NQW ON (NQW.NQW_COD = NT2.NT2_CTPGAR) " 
	cSQL  +=                                                                        " AND (NQW.NQW_FILIAL = '" + xFilial("NQW") + "') "
	cSQL  +=                                                                        " AND (NQW.D_E_L_E_T_ = ' ') "
	cSQL  += "WHERE NT2.NT2_FILIAL = '" + xFilial("NT2") + "' "
	cSQL  +=  		"AND NT2.NT2_CAJURI = '" + cCajuri + "' "
	cSQL  +=  		"AND NT2.D_E_L_E_T_ = ' ' "
		
	cSQL := ChangeQuery(cSQL)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNt2, .T., .F.)
	
	While !(cAliasNt2)->(Eof())
		aAdd( aNt2, { (cAliasNt2)->NT2_COD;
				      ,(cAliasNt2)->NQW_DESC;
				      ,(cAliasNt2)->NT2_DESC;
				      ,(cAliasNt2)->NT2_DATA;
				      ,(cAliasNt2)->NT2_VALOR} )
		(cAliasNt2)->( dbSkip() )
	End
	
	RestArea(aArea)
Return aNt2

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNt4(cCajuri, nNroTipo)
Retorna a lista de NT4 ( Tipo Decisão)

@param cCajuri - Código do assunto jurídico


@author Marcelo Araujo Dente
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNt4(cCajuri, nNroTipo)
Local aNt4      := {}
Local cSql      := ""
Local aArea     := GetArea()
Local cAliasNt4 := GetNextAlias()
Local cBanco    := (Upper(TcGetDb()))

Default nNroTipo := 0

	cSql  := "SELECT NT4.NT4_COD "
	cSql  +=       ",NRO.NRO_DESC NRO_DESC "
	cSql  +=       ",NT4.NT4_DTANDA NT4_DTANDA "
	cSql  +=       ",CAST(NT4.NT4_DESC AS VARCHAR(4000)) NT4_DESC "
	cSQL  +=       ",NUQ.NUQ_INSTAN NUQ_INSTAN "
	cSQL  += " FROM " + RetSqlName('NT4') + " NT4 LEFT JOIN " + RetSqlName('NRO') + " NRO ON (NRO.NRO_COD = NT4.NT4_CATO) "
	cSQL  +=                                                                           " AND (NRO.NRO_FILIAL = '"  + xFilial('NRO') + "') "
	cSQL  +=                                                                           " AND (NRO.D_E_L_E_T_ = ' ') "
	cSQL  +=                                    " LEFT JOIN " + RetSqlName('NQQ') + " NQQ ON (NQQ.NQQ_COD = NRO.NRO_COD) "
	cSQL  +=                                                                           " AND (NQQ.NQQ_FILIAL = '"  + xFilial('NQQ') + "') "
	cSQL  +=                                                                           " AND (NQQ.D_E_L_E_T_ = ' ') "
	cSQL  +=                                    " LEFT JOIN " + RetSqlName('NUQ') + " NUQ ON (NUQ.NUQ_COD = NT4.NT4_CINSTA) "
	cSQL  +=                                                                           " AND (NUQ.NUQ_CAJURI = NT4.NT4_CAJURI) "
	cSQL  +=                                                                           " AND (NUQ.NUQ_FILIAL = '"+ xFilial('NUQ') + "') "
	cSQL  +=                                                                           " AND (NUQ.D_E_L_E_T_ = ' ') "
	cSQL  += "WHERE NT4.NT4_FILIAL = '" + xFilial("NT4") + "' "
	cSQL  +=  " AND NT4.NT4_CAJURI = '" + cCajuri + "' "
	cSQL  +=  " AND NT4.D_E_L_E_T_ = ' ' "
		
	If nNroTipo > 0 
		cSQL += " AND NRO.NRO_TIPO = " + cValToChar(nNroTipo) 	
	EndIf
		
	cSQL := ChangeQuery(cSQL)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasNt4, .T., .F.)
	
	While !(cAliasNt4)->(Eof())
		aAdd( aNt4, { (cAliasNt4)->NT4_COD;
                    ,(cAliasNt4)->NRO_DESC;
                    ,(cAliasNt4)->NT4_DTANDA;
                    ,(cAliasNt4)->NT4_DESC;
                    ,(cAliasNt4)->NUQ_INSTAN} )
		(cAliasNt4)->( dbSkip() )
	End
	
	RestArea(aArea)
Return aNt4

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtEnc(cCajuri)
Retorna a lista de Encerramento

@param cCajuri - Código do assunto jurídico

@Return aEnc - lista de Encerramento

@author Leandro Silva
@since 26/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtEnc(cCajuri)
Local aNszEnc   := {}
Local cSql      := ""
Local aArea     := GetArea()
Local cAliasEnc := GetNextAlias()
      
      cSQL  := " SELECT NSZ.NSZ_COD      NSZ_COD    "
      cSQL  +=         ",NSZ.NSZ_SITUAC  NSZ_SITUAC "
      cSQL  +=         ",NSZ.NSZ_CMOENC  NSZ_CMOENC "
      cSQL  +=         ",CAST(NQI.NQI_DESC AS VARCHAR(4000))     NQI_DESC "
      cSQL  +=         ",NSZ.NSZ_DTENCE  NSZ_DTENCE "
      cSQL  +=         ",NSZ.NSZ_VLFINA  NSZ_VLFINA "
      cSQL  +=         ",CAST(NSZ.NSZ_DETENC AS VARCHAR(4000))   NSZ_DETENC "
      
      cSQL  += " FROM "+ RetSqlname('NSZ') +" NSZ LEFT JOIN "+ RetSqlname('NQI') +" NQI ON (NQI.NQI_COD = NSZ.NSZ_CMOENC) "
      cSQL  +=                                                                       " AND (NQI.NQI_FILIAL = '" + xFilial("NQI") + "') "
      cSQL  +=                                                                       " AND (NQI.D_E_L_E_T_ = ' ') "
      cSQL  += " WHERE NSZ.NSZ_COD = '" + cCajuri + "' "
      cSQL  +=   " AND NSZ.NSZ_FILIAL = '" +xFilial("NSZ")+ "' "
      cSQL +=    " AND NSZ.D_E_L_E_T_ = ' ' "

      cSQL := ChangeQuery(cSQL)
      
      dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAliasEnc, .T., .F.)
      
      While !(cAliasEnc)->(Eof())
            aAdd( aNszEnc, {(cAliasEnc)->NSZ_COD;
            			     , (cAliasEnc)->NSZ_SITUAC;
            			     , (cAliasEnc)->NSZ_CMOENC;
            			     , (cAliasEnc)->NQI_DESC;
            			     , (cAliasEnc)->NSZ_DTENCE;
            			     , (cAliasEnc)->NSZ_VLFINA;
            			     , (cAliasEnc)->NSZ_DETENC})
            (cAliasEnc)->( dbSkip() )
      End
      
      RestArea(aArea)   
Return aNszEnc

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetInsDes(nInsta)
Retorna a descrição da Instância

@param nInsta - Numero da Instância

@Return cDesInsta - Descrição da instância

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpArea()
Local cSqlSelect, cSqlFrom, cSqlWhere, cSqlQuery := ""
Local oResponse  := JSonObject():New()
Local cAliasNrb  := GetNextAlias()
Local aArea 	   := GetArea()
Local nIndexJSon := 0
Local aNrb       := {}
Local nCount     := 0

	cSqlSelect := " SELECT NRB.NRB_COD   NRB_COD "  
	cSqlSelect +=       " ,NRB.NRB_DESC  NRB_DESC "
	cSqlSelect +=       " ,NRB.NRB_ATIVO NRB_ATIVO "
	
	cSqlFrom   := " FROM " + RetSqlname('NRB') + " NRB "
	
	cSqlWhere  := " WHERE NRB.NRB_ATIVO = 1 "
	
	cSqlQuery  := "" + cSqlSelect + cSqlFrom + cSqlWhere 
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSqlQuery ) , cAliasNrb, .T., .F.)
	
	oResponse['areas'] := {}
	
	While !(cAliasNrb)->(Eof())
		nIndexJSon++
		Aadd(oResponse['areas'], JsonObject():New())
		
		oResponse['areas'][nIndexJSon]['id'] := JConvUTF8((cAliasNrb)->NRB_COD)
		oResponse['areas'][nIndexJSon]['description'] := JConvUTF8((cAliasNrb)->NRB_DESC)
		
		aNrb := JWsLpGtNrl((cAliasNrb)->NRB_COD)
		oResponse['areas'][nIndexJSon]['subarea'] := {} 
		
		If !Empty(aNrb)
			For nCount := 1 to Len(aNrb)
				Aadd(oResponse['areas'][nIndexJSon]['subarea'], JsonObject():New())
				aTail(oResponse['areas'][nIndexJSon]['subarea'])['idSub']          := JConvUTF8(aNrb[nCount][1])
				aTail(oResponse['areas'][nIndexJSon]['subarea'])['descriptionSub'] := JConvUTF8(aNrb[nCount][2])
			Next
		EndIf
		
		(cAliasNrb)->( dbSkip())
	End
	RestArea(aArea)	
Return oResponse

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsLpGtNrl(codArea)
Retorna array com as informações da subarea

@param codArea - Código da Área

@Return cDesInsta - Descrição da instância

@author Willian Kazahaya
@since 23/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsLpGtNrl(codArea)
Local aNrl     := {}
Local cSql     := ""
Local aArea    := GetArea()
Local cAliasNrl:= GetNextAlias()

	cSql := " SELECT NRL_COD "
	cSql +=       " ,NRL_DESC "
	 
	cSql += " FROM " + RetSqlname("NRL") + " NRL " 
	cSql += " WHERE NRL.D_E_L_E_T_ = ' ' "
	cSql +=   " AND NRL.NRL_CAREA = '" + AllTrim(codArea) + "'"
	cSql +=   " AND NRL.NRL_ATIVO = 1 "
	
	cSql := ChangeQuery(cSql)
	
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSql ) , cAliasNrl, .T., .F.)
	
	While !(cAliasNrl)->(Eof())
		aAdd( aNrl, {(cAliasNrl)->NRL_COD;
			 	     ,(cAliasNrl)->NRL_DESC})
		
		(cAliasNrl)->( dbSkip() )
	End

	RestArea(aArea)
Return aNrl

//-------------------------------------------------------------------
/*/{Protheus.doc} JWsListFup(codProc)
Retorna Follow-ups de um Assunto Jurídico ( Processo )

@param codProc - Código do Processo

@Return oFups - Follow-ups 

@author Marcelo Araujo Dente
@since 16/11/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWsListFup(cCodProc,oResponse,nIndexJSon,lFupMax)
Local aNta := JWsLpGtNta(cCodProc,lFupMax)
Local nCount
Local cFollowup
Local aNte
Local nCountAux
Local cResp
Local oRespFup  := JsonObject():New()

	oRespFup := {}
	If !Empty(aNta)
		For nCount := 1 to Len(aNta)
			Aadd(oRespFup, JsonObject():New())
			cFollowup := aNta[nCount][1]
			
			oRespFup[nCount]['id']          := cFollowup
			oRespFup[nCount]['date']        := JConvUTF8(aNta[nCount][2])
			oRespFup[nCount]['hour']        := SubStr(AllTrim(aNta[nCount][3]),1,2) + ":" + SubStr(AllTrim(aNta[nCount][3]), 3, 2)
			oRespFup[nCount]['status']      := JConvUTF8(aNta[nCount][4])
			oRespFup[nCount]['title']       := JConvUTF8(aNta[nCount][5])
			oRespFup[nCount]['tipFup']      := JConvUTF8(aNta[nCount][6])
			oRespFup[nCount]['tipFupDesc']  := JGetNqnDes(aNta[nCount][6])
			
			aNte := JWsLpGtNte(cFollowup)
			
			oRespFup[nCount]['responsable'] := {}
			
			If !Empty(aNte)
				nCountAux := 0
				for nCountAux := 1 to Len(aNte)
					cResp := aNte[nCountAux][1]
					Aadd(oRespFup[nCount]['responsable'], JsonObject():New())
					aTail(oRespFup[nCount]['responsable'])['id']      := cResp
					aTail(oRespFup[nCount]['responsable'])['acronym'] := JConvUTF8(aNte[nCountAux][2])
					aTail(oRespFup[nCount]['responsable'])['name']    := JConvUTF8(aNte[nCountAux][3])
					aTail(oRespFup[nCount]['responsable'])['email']   := JConvUTF8(aNte[nCountAux][4])
					aTail(oRespFup[nCount]['responsable'])['fone']    := JConvUTF8(aNte[nCountAux][5])
				Next
			EndIf
		Next
	EndIf
Return oRespFup 