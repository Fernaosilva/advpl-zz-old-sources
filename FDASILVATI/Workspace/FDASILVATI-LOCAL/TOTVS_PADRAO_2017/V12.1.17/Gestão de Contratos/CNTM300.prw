#INCLUDE "PROTHEUS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "CNTM300.CH"

//------------------------------------------------------------------------------
/*/{Protheus.doc} WSCNTA300

Classe responsavel por retornar os dados do contrato para o app do SIGAGCT

@author	jose.delmondes
@since		08/12/2017
@version	12.1.17
/*/
//------------------------------------------------------------------------------
WSRESTFUL WSCNTA300 DESCRIPTION STR0001
 
	WSDATA page					AS INTEGER	OPTIONAL
	WSDATA pageSize 			AS INTEGER	OPTIONAL
	WSDATA expiring				AS BOOLEAN	OPTIONAL 
	WSDATA searchKey 			AS STRING	OPTIONAL
	WSDATA _type				AS STRING 	OPTIONAL
	WSDATA customer				AS STRING 	OPTIONAL
	WSDATA supplier				AS STRING	OPTIONAL
	WSDATA unit					AS STRING 	OPTIONAL
	WSDATA contractID			AS STRING
	WSDATA rev					AS STRING	
	WSDATA spreadSheetNumber	AS STRING
	
	WSMETHOD GET customers DESCRIPTION STR0002 WSSYNTAX "/customers "  PATH 'customers' PRODUCES APPLICATION_JSON //"Retorna lista de clientes."
	WSMETHOD GET suppliers DESCRIPTION STR0004 WSSYNTAX "/suppliers "  PATH 'suppliers' PRODUCES APPLICATION_JSON //"Retorna lista de fornecedores."
	WSMETHOD GET contracts DESCRIPTION STR0005 WSSYNTAX "/contracts "  PATH 'contracts' PRODUCES APPLICATION_JSON //"Retorna lista de fornecedores."
	WSMETHOD GET detailCtr DESCRIPTION STR0006 WSSYNTAX "/contracts/{contractID}/{rev} "  PATH 'contracts/{contractID}/{rev}' PRODUCES APPLICATION_JSON //"Retorna lista de fornecedores."
	WSMETHOD GET balanceDt DESCRIPTION STR0007 WSSYNTAX "/contracts/{contractID}/{rev}/spreadsheets/{spreadSheetNumber}/balances"  PATH 'contracts/{contractID}/{rev}/spreadsheets/{spreadSheetNumber}/balances' PRODUCES APPLICATION_JSON //"Retorna os valores previstos e realizados da planilha."

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} GET / customers
Retorna a lista de clientes disponíveis para filtrar os contratos exibidos.

@param	SearchKey		, caracter, chave de pesquisa utilizada em diversos campos
		Page			, numerico, numero da pagina 
		PageSize		, numerico, quantidade de registros por pagina

@return cResponse		, caracter, JSON contendo a lista de clientes

@author	jose.delmondes
@since		08/12/2017
@version	12.1.17 
/*/
//-------------------------------------------------------------------
WSMETHOD GET customers WSRECEIVE searchKey, page, pageSize WSREST WSCNTA300
	
	Local aListCli	:= {}
	
	Local cAliasSA1		:= GetNextAlias()
	Local cMessage		:= "Internal Server Error"
	Local cJsonCli		:= ''
	Local cSearchKey	:= ''
	Local cSearch		:= ''
	Local cWhere		:= "AND SA1.A1_FILIAL = '"+xFilial('SA1')+"'"
	
	Local lRet	:= .T.
	
	Local nCount		:= 0
	Local nStatusCode	:= 500
	Local nStart 		:= 1
	Local nReg 			:= 0
	Local nAux			:= 0
	
	Local oJsonCli	:= JsonObject():New() 
		
	Default self:searchKey 	:= ''
	Default self:page		:= 1
	Default self:pageSize	:= 10 
	
	//-------------------------------------------------------------------
	// Tratativas para a chave de busca
	//-------------------------------------------------------------------
	If !Empty(self:searchKey)
		cSearch := AllTrim( Upper( Self:SearchKey )  )
		cWhere += " AND ( SA1.A1_COD LIKE '%"	+ cSearch + "%' OR "
		cWhere	+= " SA1.A1_LOJA LIKE '%" + cSearch + "%' OR "
		cWhere	+= " SA1.A1_NOME LIKE '%" + FwNoAccent( cSearch ) + "%' OR "
		cWhere	+= " SA1.A1_NOME LIKE '%" + cSearch + "%' ) " 
	EndIf
	
	cWhere := '%'+cWhere+'%'
	
	//-------------------------------------------------------------------
	// Query para selecionar clientes
	//-------------------------------------------------------------------
	BEGINSQL Alias cAliasSA1
	
		SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME
		FROM 	%table:SA1% SA1
		WHERE 	SA1.%NotDel%
		%exp:cWhere%
	
	ENDSQL
	
	If ( cAliasSA1 )->( ! Eof() )
		
		//-------------------------------------------------------------------
		// Identifica a quantidade de registro no alias temporário
		//-------------------------------------------------------------------
		COUNT TO nRecord
		
		//-------------------------------------------------------------------
		// nStart -> primeiro registro da pagina
		// nReg -> numero de registros do inicio da pagina ao fim do arquivo
		//-------------------------------------------------------------------
		If self:page > 1
			nStart := ( ( self:page - 1 ) * self:pageSize ) + 1
			nReg := nRecord - nStart + 1
		Else
			nReg := nRecord
		EndIf
		
		//-------------------------------------------------------------------
		// Posiciona no primeiro registro.
		//-------------------------------------------------------------------
		( cAliasSA1 )->( DBGoTop() )
		
		//-------------------------------------------------------------------
		// Valida a exitencia de mais paginas
		//-------------------------------------------------------------------
		If nReg  > self:pageSize
			oJsonCli['hasNext'] := .T.
		Else
			oJsonCli['hasNext'] := .F.
		EndIf
	Else
		//-------------------------------------------------------------------
		// Nao encontrou registros
		//-------------------------------------------------------------------
		oJsonCli['hasNext'] := .F.
	EndIf
		
	//-------------------------------------------------------------------
	// Alimenta array de clientes
	//-------------------------------------------------------------------
	While ( cAliasSA1 )->( ! Eof() ) 
		
		nCount++
		
		If nCount >= nStart
			
			nAux++		
			aAdd( aListCli , JsonObject():New() )
			
			aListCli[nAux]['id']	:= ( cAliasSA1 )->A1_COD
			aListCli[nAux]['name']	:= Alltrim( EncodeUTF8( ( cAliasSA1 )->A1_NOME ) )
			aListCli[nAux]['unit']	:= ( cAliasSA1 )->A1_LOJA
			
			If Len(aListCli) >= self:pageSize
				Exit
			EndIf
			
		EndIf
		
		( cAliasSA1 )->( DBSkip() )
		
	End
	
	( cAliasSA1 )->( DBCloseArea() )
	
	oJsonCli['clients'] := aListCli
	
	//-------------------------------------------------------------------
	// Serializa objeto Json
	//-------------------------------------------------------------------
	cJsonCli:= FwJsonSerialize( oJsonCli )
	
	//-------------------------------------------------------------------
	// Elimina objeto da memoria
	//-------------------------------------------------------------------
	FreeObj(oJsonCli)
	
	Self:SetResponse( cJsonCli ) //-- Seta resposta

Return( lRet ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} GET / suppliers
Retorna a lista de fornecedores disponíveis para filtrar os contratos exibidos.

@param	SearchKey		, caracter, chave de pesquisa utilizada em diversos campos
		Page			, numerico, numero da pagina 
		PageSize		, numerico, quantidade de registros por pagina

@return cResponse		, caracter, JSON contendo a lista de fornecedores

@author	jose.delmondes
@since		08/12/2017
@version	12.1.17 
/*/
//-------------------------------------------------------------------
WSMETHOD GET suppliers WSRECEIVE searchKey, page, pageSize WSREST WSCNTA300
	
	Local aListFor	:= {}
	
	Local cAliasSA2		:= GetNextAlias()
	Local cMessage		:= "Internal Server Error"
	Local cJsonFor		:= ''
	Local cSearchKey	:= ''
	Local cSearch		:= ''
	Local cWhere		:= "AND SA2.A2_FILIAL = '"+xFilial('SA2')+"'"
	
	Local lRet	:= .T.
	
	Local nCount		:= 0
	Local nStatusCode	:= 500
	Local nStart 		:= 1
	Local nReg 			:= 0
	Local nAux			:= 0
	
	Local oJsonFor	:= JsonObject():New() 
		
	Default self:searchKey 	:= ''
	Default self:page		:= 1
	Default self:pageSize	:= 10 
	
	//-------------------------------------------------------------------
	// Tratativas para a chave de busca
	//-------------------------------------------------------------------
	If !Empty(self:searchKey)
		cSearch := AllTrim( Upper( Self:SearchKey  ) )
		cWhere += " AND ( SA2.A2_COD LIKE '%"	+ cSearch + "%' OR "
		cWhere	+= " SA2.A2_LOJA LIKE '%" + cSearch + "%' OR "
		cWhere	+= " SA2.A2_NOME LIKE '%" + FwNoAccent( cSearch ) + "%' OR "
		cWhere	+= " SA2.A2_NOME LIKE '%" + cSearch + "%' ) " 
	EndIf
	
	cWhere := '%'+cWhere+'%'
	
	//-------------------------------------------------------------------
	// Query para selecionar fornecedores
	//-------------------------------------------------------------------
	BEGINSQL Alias cAliasSA2
	
		SELECT SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME
		FROM 	%table:SA2% SA2
		WHERE 	SA2.%NotDel%
		%exp:cWhere%
	
	ENDSQL
	
	If ( cAliasSA2 )->( ! Eof() )
		
		//-------------------------------------------------------------------
		// Identifica a quantidade de registro no alias temporário
		//-------------------------------------------------------------------
		COUNT TO nRecord
		
		//-------------------------------------------------------------------
		// nStart -> primeiro registro da pagina
		// nReg -> numero de registros do inicio da pagina ao fim do arquivo
		//-------------------------------------------------------------------
		If self:page > 1
			nStart := ( ( self:page - 1 ) * self:pageSize ) + 1
			nReg := nRecord - nStart + 1
		Else
			nReg := nRecord
		EndIf
		
		//-------------------------------------------------------------------
		// Posiciona no primeiro registro.
		//-------------------------------------------------------------------
		( cAliasSA2 )->( DBGoTop() )
		
		//-------------------------------------------------------------------
		// Valida a exitencia de mais paginas
		//-------------------------------------------------------------------
		If nReg  > self:pageSize
			oJsonFor['hasNext'] := .T. 
		Else
			oJsonFor['hasNext'] := .F.
		EndIf
	Else
		//-------------------------------------------------------------------
		// Nao encontrou registros
		//-------------------------------------------------------------------
		oJsonFor['hasNext'] := .F.
	EndIf
		
	//-------------------------------------------------------------------
	// Alimenta array de clientes
	//-------------------------------------------------------------------
	While ( cAliasSA2 )->( ! Eof() ) 
		
		nCount++
		
		If nCount >= nStart
			
			nAux++		
			aAdd( aListFor , JsonObject():New() )
			
			aListFor[nAux]['id']	:= ( cAliasSA2 )->A2_COD
			aListFor[nAux]['name']	:= Alltrim( EncodeUTF8( ( cAliasSA2 )->A2_NOME ) )
			aListFor[nAux]['unit']	:= ( cAliasSA2 )->A2_LOJA
			
			If Len(aListFor) >= self:pageSize
				Exit
			EndIf
			
		EndIf
		
		( cAliasSA2 )->( DBSkip() )
		
	End
	
	( cAliasSA2 )->( DBCloseArea() )
	
	oJsonFor['suppliers'] := aListFor
	
	//-------------------------------------------------------------------
	// Serializa objeto Json
	//-------------------------------------------------------------------
	cJsonFor:= FwJsonSerialize( oJsonFor )
	
	//-------------------------------------------------------------------
	// Elimina objeto da memoria
	//-------------------------------------------------------------------
	FreeObj(oJsonFor)
	
	Self:SetResponse( cJsonFor ) //-- Seta resposta
	
Return( lRet ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} GET / contracts
Retorna a lista de contratos disponíveis para consulta.

@param	Page			, numerico, numero da pagina 
		PageSize		, numerico, quantidade de registros por pagina
		SearchKey		, caracter, chave de pesquisa utilizada em diversos campos
		_type			, caracter, tipo do contrato
		customer		, caracter, cliente relacionado ao contrato
		supplier		, caracter, fornecedor relacionado ao contrato
		unit			, caracter, loja do cliente ou fornecedor relacionado ao contrato
		expiring		, logico,   indicador de contratos a vencer

@return cResponse		, caracter, JSON contendo a lista de contratos

@author	jose.delmondes
@since		08/12/2017
@version	12.1.17 
/*/
//-------------------------------------------------------------------
WSMETHOD GET contracts WSRECEIVE page, pageSize, searchKey, _type, customer, supplier, unit, expiring  WSREST WSCNTA300
	
	Local aListCtr	:= {}
	Local aGrupos	:= {}
	
	Local cAliasCN9		:= GetNextAlias()
	Local cMessage		:= "Internal Server Error"
	Local cJsonCtr		:= ''
	Local cSearchKey	:= ''
	Local cSearch		:= ''
	Local cQuery		:= ""
	Local cQuery1		:= ""
	Local cQuery2		:= ""
	Local cQuery3		:= ""
	Local cQuery4		:= ""
	Local cQuery5		:= ""
	Local cQuery6		:= ""
	Local cCodUsr		:= RetCodUsr()
	Local cGrupos		:= ''
	
	Local lRet		:= .T.
	Local lHasNext	:= .F.	
	
	Local nCount		:= 0
	Local nStatusCode	:= 500
	Local nStart		:= 1
	Local nReg			:= 0
	Local nAux			:= 0
	Local nX			:= 0
	Local nDiasVenc		:= 0
	Local nExpire		:= 0
	
	Local oJsonCtr	:= JsonObject():New() 
		
	Default self:page		:= 1
	Default self:pageSize	:= 10 
	Default self:searchKey 	:= ''
	Default self:_type		:= ''
	Default self:customer 	:= ''
	Default self:supplier 	:= ''
	Default self:unit 		:= ''
	Default self:expiring	:= .F.
	
	If !Empty( self:customer )
		self:customer	:= PadR( self:customer , TAMSX3('A1_COD')[1] )
		self:unit	:= PadR( self:unit , TAMSX3('A1_LOJA')[1] )
	ElseIf !Empty( self:supplier )
		self:supplier	:= PadR( self:supplier , TAMSX3('A2_COD')[1] )
		self:unit	:= PadR( self:unit , TAMSX3('A2_LOJA')[1] )
	EndIf
	
	aGrupos := UsrRetGrp( UsrRetName( cCodUsr ) )

	For nX := 1 to len( aGrupos )
		cGrupos += "'" + aGrupos[nX] + "',"
	Next
	
	cGrupos := SubStr( cGrupos , 1 , len( cGrupos ) -1 )
	
	//-------------------------------------------------------------------
	// Query para selecionar contratos
	//-------------------------------------------------------------------
	cQuery1 := "SELECT DISTINCT CN9.CN9_NUMERO, CN9.CN9_REVISA, CN9.CN9_ESPCTR, CN9.CN9_DTINIC, " 
	cQuery1 += "CN9.CN9_DTFIM, CN9.CN9_SALDO, CN9.CN9_MOEDA, CN9.CN9_TPCTO, CN9.CN9_FILIAL , CN1.CN1_DESCRI "
	
	cQuery1	+= "FROM " + RetSQLName("CN9") + " CN9 "
	
	cQuery1 += "INNER JOIN " + RetSQLName("CN1") + " CN1 ON "
	cQuery1 += "CN1.CN1_FILIAL = '" + xFilial("CN1") + "' AND "
	cQuery1 += "CN1.CN1_CODIGO = CN9.CN9_TPCTO AND "
	cQuery1 += "CN1.D_E_L_E_T_ = ' ' "
	
	If !Empty(self:supplier) .And. !Empty(self:unit)	//-- Filtro de fornecedor
		
		cQuery1 += "INNER JOIN " + RetSQLName("CNC") + " CNC ON "
		cQuery1 += "CNC.CNC_FILIAL = '" + xFilial("CNC") + "' AND "
		cQuery1 += "CNC.CNC_NUMERO = CN9.CN9_NUMERO AND "
		cQuery1 += "CNC.CNC_REVISA = CN9.CN9_REVISA AND "
		cQuery1 += "CNC.CNC_CODIGO = '" + self:supplier + "' AND "
		cQuery1 += "CNC.CNC_LOJA = '" + self:unit + "' AND "
		cQuery1 += "CNC.D_E_L_E_T_ = ' ' "
		
	ElseIf !Empty(self:customer) .And. !Empty(self:unit)	//-- Filtro de Contrato
		
		cQuery1 += "INNER JOIN " + RetSQLName("CNC") + " CNC ON "
		cQuery1 += "CNC.CNC_FILIAL = '" + xFilial("CNC") + "' AND "
		cQuery1 += "CNC.CNC_NUMERO = CN9.CN9_NUMERO AND "
		cQuery1 += "CNC.CNC_REVISA = CN9.CN9_REVISA AND "
		cQuery1 += "CNC.CNC_CLIENT = '" + self:customer + "' AND "
		cQuery1 += "CNC.CNC_LOJACL = '" + self:unit + "' AND "
		cQuery1 += "CNC.D_E_L_E_T_ = ' ' "
		
	EndIf
	
	//-- Filtra permissao ( Controle Total ou Visualizacao do Contrato)
	cQuery2 += "INNER JOIN " +RetSQLName("CNN") + " CNN ON "
	cQuery2 += "CNN.CNN_FILIAL = '" + xFilial("CNN") + "' AND "
	cQuery2 += "CNN.CNN_CONTRA = CN9.CN9_NUMERO AND "
	
	If Empty(cGrupos)
		cQuery2 += "CNN.CNN_USRCOD = '" + cCodUsr + "' AND "
	Else	
		cQuery2 += "( CNN.CNN_USRCOD = '" + cCodUsr + "' OR CNN.CNN_GRPCOD IN ("+ cGrupos +") ) AND "
	EndIf
	
	cQuery2 += "CNN.CNN_TRACOD IN ( '001' , '037' )  AND "
	cQuery2 += "CNN.D_E_L_E_T_ = ' ' "
	
	cQuery3 += "WHERE CN9.CN9_FILIAL = '" + xFilial("CN9") + "' AND "
	cQuery3	+= "CN9.CN9_SITUAC = '05' AND "
	cQuery3 += "CN9.D_E_L_E_T_ = ' ' "
	
	If !Empty(self:_type)	//-- Filtro de tipo (compra ou venda)
		cQuery3 += "AND CN9.CN9_ESPCTR = '" + self:_type + "' " 
	EndIf
	
	If !Empty(self:searchKey)	//-- Chave de busca do usuario
		cSearch := AllTrim( Upper( Self:SearchKey ) ) //-- Busca com acentuacao
		cQuery3 += " AND ( CN9.CN9_NUMERO LIKE '%"	+ cSearch + "%' OR "
		cQuery3 += " CN9.CN9_REVISA LIKE '%" + cSearch + "%' OR "
		cQuery3 += " CN1.CN1_DESCRI LIKE '%" + cSearch + "%' OR "
		cQuery3 += " CN1.CN1_DESCRI LIKE '%" + FwNoAccent( cSearch ) + "%' OR "
		cQuery3 += " CN9.CN9_DTINIC LIKE '%" + cSearch + "%' OR "
		cQuery3 += " CN9.CN9_DTFIM LIKE '%" + cSearch + "%' ) " 
	EndIf
	
	cQuery4 += " AND CN9_VLDCTR = '2' "
	
	cQuery5 += " AND CN9_VLDCTR IN( ' ' , '1' ) "
	
	cQuery6 += "ORDER BY CN9.CN9_NUMERO"
	
	
	cQuery := cQuery1 + cQuery2 + cQuery3 + cQuery5	//-- Contratos com controle de permissao 
	cQuery += " UNION "
	cQuery += cQuery1 + cQuery3 + cQuery4 	//-- Contratos sem controle de permissao
	cQuery += cQuery6 //-- Order By

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry( ,, cQuery ),cAliasCN9,.F.,.T.)
	
	//-------------------------------------------------------------------
	// nStart -> primeiro registro da pagina
	//-------------------------------------------------------------------
	If self:page > 1
		nStart := ( ( self:page - 1 ) * self:pageSize ) + 1
	EndIf
		
	//-------------------------------------------------------------------
	// Alimenta array de contratos
	//-------------------------------------------------------------------
	While ( cAliasCN9 )->( ! Eof() ) 
		
		//-------------------------------------------------------------------
		// Dias para o vencimento do contrato
		//-------------------------------------------------------------------
		nDiasVenc := WS300Venc( ( cAliasCN9 )->CN9_TPCTO , ( cAliasCN9 )->CN9_FILIAL , STOD( ( cAliasCN9 )->CN9_DTFIM ) )
		
		//-------------------------------------------------------------------
		// Se filtro de contratos a vencer estiver ativo e o contrato nao possuir controle de vencimento pula para o  proximo registro
		//-------------------------------------------------------------------
		If self:expiring .And. nDiasVenc < -1	
			( cAliasCN9 )->( DBSkip() )
			Loop
		EndIf
		
		nCount++	

		If nCount >= nStart
			
			nAux++		
			aAdd( aListCtr , JsonObject():New() )
			
			aListCtr[nAux]['number']	:= ( cAliasCN9 )->CN9_NUMERO
			aListCtr[nAux]['rev']	:= ( cAliasCN9 )->CN9_REVISA
			aListCtr[nAux]['_type']	:= ( cAliasCN9 )->CN9_ESPCTR 
			aListCtr[nAux]['startDate']	:= ( cAliasCN9 )->CN9_DTINIC
			aListCtr[nAux]['endDate']	:= ( cAliasCN9 )->CN9_DTFIM
			aListCtr[nAux]['description']	:= Alltrim( EncodeUTF8( ( cAliasCN9 )->CN1_DESCRI ) )
			aListCtr[nAux]['balance']	:= JsonObject():New() 
			aListCtr[nAux]['balance']['symbol']	:= SuperGetMv( "MV_SIMB" + cValToChar( (cAliasCN9 )->CN9_MOEDA ) , , "" )
			aListCtr[nAux]['balance']['total']	:= ( cAliasCN9 )->CN9_SALDO 

			If nDiasVenc >= -1 
				aListCtr[nAux]['expiresIn'] := nDiasVenc
			Else
				aListCtr[nAux]['expiresIn'] := Nil
			EndIf
			
		EndIf
		
		( cAliasCN9 )->( DBSkip() )
		
		If Len(aListCtr) >= self:pageSize
			Exit
		EndIf
		
	End
	
	//-------------------------------------------------------------------
	// Valida a exitencia de mais paginas
	//-------------------------------------------------------------------
	If	self:expiring
		
		//-------------------------------------------------------------------
		// Verifica existencia de contratos a vencer
		//-------------------------------------------------------------------
		While ( cAliasCN9 )->( ! Eof() ) 
			
			nDiasVenc := WS300Venc( ( cAliasCN9 )->CN9_TPCTO , ( cAliasCN9 )->CN9_FILIAL , STOD( ( cAliasCN9 )->CN9_DTFIM ) )
			
			If nDiasVenc >= -1		//-- encontrou contrato a vencer 
				oJsonCtr['hasNext'] := .T.	
				lHasNext	:= .T.
				Exit			
			EndIf
			
			( cAliasCN9 )->( DBSkip() )
		End
		
		If !lHasNext 	//-- nao encontrou contratos a vencer
			oJsonCtr['hasNext'] := .F.
		EndIf
		
	Else
		
		If ( cAliasCN9 )->( ! Eof() )
			oJsonCtr['hasNext'] := .T.
		Else
			oJsonCtr['hasNext'] := .F.
		EndIf
		
	EndIf 
	
	//-------------------------------------------------------------------
	// Alimenta objeto Json com a lista de contratos e o numero de contratos a expirar
	//-------------------------------------------------------------------
	oJsonCtr['contracts'] := aListCtr
	oJsonCtr['contractsToExpire'] := WS300QExp( cAliasCN9 )
	
	//-------------------------------------------------------------------
	// Serializa objeto Json
	//-------------------------------------------------------------------
	cJsonCtr:= FwJsonSerialize( oJsonCtr )
	
	//-------------------------------------------------------------------
	// Elimina objeto da memoria
	//-------------------------------------------------------------------
	FreeObj(oJsonCtr)
	
	//-------------------------------------------------------------------
	// Seta resposta
	//-------------------------------------------------------------------
	Self:SetResponse( cJsonCtr ) 
	
Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} GET / contracts / contractID / rev
Retorna  os detalhes de um contrato.

@param	contractID		, caracter, numero do contrato 
		rev				, caracter, numero da revisao

@return cResponse		, caracter, JSON contendo os detalhes do contrato

@author	jose.delmondes
@since		08/12/2017
@version	12.1.17 
/*/
//-------------------------------------------------------------------
WSMETHOD GET detailCtr PATHPARAM contractID, rev WSREST WSCNTA300
	
	Local aListPlan	:= {}
	Local aTotais	:=	{}
	
	Local cAliasCN9	:= GetNextAlias()
	Local cMessage	:= "Internal Server Error"
	Local cJsonCtr	:= ''
	Local cFilCN1	:= xFilial('CN1')
	Local cFilCNL	:= xFilial('CNL')
	Local cFilSA1	:= xFilial('SA1')
	Local cFilSA2	:= xFilial('SA2')
	
	Local oJsonCtr	:= JsonObject():New() 
	
	Local nStatusCode	:= 500
	Local nDiasVenc		:= 0
	Local nAux			:= 0
	
	Local lProjFlex	:= .F.
	Local lRet	:= .T.
	
	//-------------------------------------------------------------------
	// Tratamento para quando o contrato nao possui revisao
	//-------------------------------------------------------------------
	If val(Self:rev) == 0
		Self:rev := space( TamSX3('CN9_REVISA')[1] ) 
	EndIf
	
	//-------------------------------------------------------------------
	// Query para selecionar o contrato e suas planilhas
	//-------------------------------------------------------------------
	BEGINSQL Alias cAliasCN9
	
		SELECT	CN9.CN9_NUMERO, CN9.CN9_REVISA, CN9.CN9_FILCTR, CN9.CN9_FILIAL, CN9.CN9_ESPCTR, 
				CN9.CN9_DTINIC, CN9.CN9_DTFIM, CN9.CN9_TPCTO, CN9.CN9_MOEDA, CN9.CN9_SALDO, 
				CN9.CN9_VLATU, CNA.CNA_NUMERO, CNA.CNA_TIPPLA, CNA.CNA_FORNEC, CNA.CNA_LJFORN,
				CNA.CNA_CLIENT, CNA.CNA_LOJACL, CNA.CNA_SALDO
		
		FROM 	%table:CN9% CN9
		
		INNER JOIN %table:CNA% CNA ON 	CNA.CNA_CONTRA = CN9.CN9_NUMERO AND
											CNA.CNA_REVISA = CN9.CN9_REVISA AND
											CNA.CNA_FILIAL = %xFilial:CNA% AND
											CNA.%NotDel%
		
		WHERE	CN9.CN9_NUMERO = 	%exp:Self:contractID% AND
				CN9.CN9_REVISA = 	%exp:Self:rev% AND
				CN9.CN9_FILIAL = 	%xFilial:CN9% AND
				CN9.%NotDel%
	
	ENDSQL
	
	If ( cAliasCN9 )->( ! Eof() )
		
		//-------------------------------------------------------------------
		// Detalhes do contrato
		//-------------------------------------------------------------------
		
		aTotais := WS300VlTot( ( cAliasCN9 )->CN9_NUMERO , ( cAliasCN9 )->CN9_REVISA , ( cAliasCN9 )->CN9_FILCTR , @lProjFlex )
		
		oJsonCtr['number']	:=	( cAliasCN9 )->CN9_NUMERO
		oJsonCtr['rev']	:=	( cAliasCN9 )->CN9_REVISA
		oJsonCtr['_type']	:=	( cAliasCN9 )->CN9_ESPCTR
		oJsonCtr['startDate']	:=	( cAliasCN9 )->CN9_DTINIC
		oJsonCtr['endDate']	:= ( cAliasCN9 )->CN9_DTFIM
		oJsonCtr['description']	:= Alltrim( EncodeUTF8( Posicione( 'CN1' , 1 , cFilCN1 + ( cAliasCN9 )->CN9_TPCTO , 'CN1_DESCRI' ) ) )
		oJsonCtr['balance']	:= JsonObject():New() 
		oJsonCtr['balance']['symbol']	:= SuperGetMv( "MV_SIMB" + cValToChar( (cAliasCN9 )->CN9_MOEDA ) , , "" )
		oJsonCtr['balance']['total']	:= ( cAliasCN9 )->CN9_SALDO 
		oJsonCtr['current_value']	:= JsonObject():New() 
		oJsonCtr['current_value']['symbol']	:= SuperGetMv( "MV_SIMB" + cValToChar( (cAliasCN9 )->CN9_MOEDA ) , , "" )
		oJsonCtr['current_value']['total_fixed']	:= aTotais[1] 
		oJsonCtr['current_value']['total_flex']	:= aTotais[2]
		oJsonCtr['balanceHistory'] := JsonObject():New() 
		oJsonCtr['balanceHistory']['fixed'] := WS300HFix( ( cAliasCN9 )->CN9_NUMERO , ( cAliasCN9 )->CN9_REVISA , ( cAliasCN9 )->CN9_FILCTR , STOD( ( cAliasCN9 )->CN9_DTINIC ) )
		oJsonCtr['balanceHistory']['flex'] := WS300HFlex( ( cAliasCN9 )->CN9_NUMERO , ( cAliasCN9 )->CN9_REVISA , ( cAliasCN9 )->CN9_FILCTR , STOD( ( cAliasCN9 )->CN9_DTINIC ) )
		oJsonCtr['balanceHistory']['projection_flex']	:= lProjFlex
		
		nDiasVenc := WS300Venc( ( cAliasCN9 )->CN9_TPCTO , ( cAliasCN9 )->CN9_FILIAL , STOD( ( cAliasCN9 )->CN9_DTFIM ) )
		
		If nDiasVenc >= -1
			oJsonCtr['expiresIn']	:= nDiasVenc
		Else
			oJsonCtr['expiresIn'] := Nil
		EndIf
		
		//-------------------------------------------------------------------
		// Alimenta array de planilhas
		//-------------------------------------------------------------------
		While ( cAliasCN9 )->( ! Eof() ) 
			
			nAux++		
			
			aAdd( aListPlan , JsonObject():New() )
			
			aListPlan[nAux]['number']	:= ( cAliasCN9 )->CNA_NUMERO
			aListPlan[nAux]['description']	:= Alltrim( EncodeUTF8( Posicione( 'CNL' , 1 , cFilCNL + ( cAliasCN9 )->CNA_TIPPLA , 'CNL_DESCRI' ) ) )
			
			If ( cAliasCN9 )->CN9_ESPCTR == '1'
				aListPlan[nAux]['related']	:= Alltrim( EncodeUTF8( Posicione( 'SA2' , 1 , cFilSA2 + ( cAliasCN9 )->CNA_FORNEC + ( cAliasCN9 )->CNA_LJFORN , 'A2_NOME' ) ) )
			Else
				aListPlan[nAux]['related']	:= Alltrim( EncodeUTF8( Posicione( 'SA1' , 1 , cFilSA1 + ( cAliasCN9 )->CNA_CLIENT + ( cAliasCN9 )->CNA_LOJACL , 'A1_NOME' ) ) )
			EndIf

			aListPlan[nAux]['balance']	:= JsonObject():New() 
			aListPlan[nAux]['balance']['symbol']	:= SuperGetMv( "MV_SIMB" + cValToChar( (cAliasCN9 )->CN9_MOEDA ) , , "" )
			aListPlan[nAux]['balance']['total']	:= ( cAliasCN9 )->CNA_SALDO 
	
			( cAliasCN9 )->( DBSkip() )
			
		End
		
		oJsonCtr['spreadsheets'] := aListPlan
	EndIf
	
	( cAliasCN9 )->( DBCloseArea() )
	
	//-------------------------------------------------------------------
	// Serializa objeto Json
	//-------------------------------------------------------------------
	cJsonCtr:= FwJsonSerialize( oJsonCtr )
	
	//-------------------------------------------------------------------
	// Elimina objeto da memoria
	//-------------------------------------------------------------------
	FreeObj(oJsonCtr)
	
	Self:SetResponse( cJsonCtr ) //-- Seta resposta

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} GET /contracts/contractID/rev/spreadsheets/spreadSheetNumber/balances
Retorna os valores previstos e realizados da planilha

@param	contractID		, caracter, numero do contrato 
		rev				, caracter, numero da revisao
		spreadSheetNumber	, caracter	, numero da planilha

@return cResponse		, caracter, JSON contendo a previsao financeira da planilha

@author	jose.delmondes
@since		18/01/2017
@version	12.1.17 
/*/
//-------------------------------------------------------------------
WSMETHOD GET balanceDt PATHPARAM contractID, rev, spreadSheetNumber WSREST WSCNTA300
	
	Local aCompet	:= {}
	
	Local cAliasCNF	:= GetNextAlias()
	Local cJsonBal	:= ''
	Local cCompet	:= ''
	
	Local dDataAux	:= CTOD( ' ' )
	
	Local lRet		:= .T.
	Local lMedeve	:= CN300RetSt( 'MEDEVE' , 0 , Self:spreadSheetNumber , Self:contractID , , .F. )
	
	Local nValPrev	:= 0
	Local nValReal	:= 0
	
	Local oJsonBal	:= JsonObject():New() 
	
	
	//-------------------------------------------------------------------
	// Tratamento para quando o contrato nao possui revisao
	//-------------------------------------------------------------------
	If val(Self:rev) == 0
		Self:rev := space( TamSX3('CN9_REVISA')[1] ) 
	EndIf
	
	If lMedeve		//-- Planilha sem cronograma financeiro
		
		DBSelectArea('CNA')
		
		CNA->( DBSetOrder(1) ) 
		
		If CNA->( DBSeek( xFilial('CNA') + Self:contractID + Self:rev + Self:spreadSheetNumber ) )
			
			nValPrev	:= CNA->CNA_VLTOT / ( DateDiffMonth( CNA->CNA_DTINI , CNA->CNA_DTFIM ) + 1 )
			
			dDataAux	:= CNA->CNA_DTINI 
				
			//-------------------------------------------------------------------
			// Preenche array de competencias ate a database
			//-------------------------------------------------------------------
			While ( dDataAux <= LastDate( dDatabase  ) )
				
				cCompet	:= Year2Str( dDataAux ) + Month2Str( dDataAux ) //-- competencia no formato yyyyaa
				nValReal	:= WS300VReal( CNA->CNA_CONTRA , CNA->CNA_REVISA , cFilAnt , cCompet , .F. , CNA->CNA_NUMERO )	//-- valore realizado da competencia
		
				aADD( aCompet , { cCompet , nValPrev , nValReal } )
				
				dDataAux := MonthSum( dDataAux , 1 )
			
			End
			
		EndIf
		
	Else	//-- Planilha com cronograma financeiro
	
		//-------------------------------------------------------------------
		// Query para selecionar as parcelas do cronograma
		//-------------------------------------------------------------------
		BEGINSQL Alias cAliasCNF
			
			SELECT	CNF.CNF_COMPET, CNF.CNF_VLPREV, CNF.CNF_VLREAL
			
			FROM	%table:CNF% CNF
			
			WHERE	CNF.CNF_CONTRA = 	%exp:Self:contractID% AND
					CNF.CNF_REVISA = 	%exp:Self:rev% AND
					CNF.CNF_NUMPLA = 	%exp:Self:spreadSheetNumber% AND
					CNF.CNF_FILIAL = 	%xFilial:CNF% AND
					CNF.%NotDel%
			
		ENDSQL	
	
		//-------------------------------------------------------------------
		// preenche array de competencias ate a database
		//-------------------------------------------------------------------
		While ( cAliasCNF )->( ! Eof() ) 
		
			dDataAux := CTOD( '01/' + ( cAliasCNF )->CNF_COMPET )
			
			If dDataAux <= dDataBase
				
				cCompet	:= Right( Alltrim( ( cAliasCNF )->CNF_COMPET ) , 4 ) + Left( Alltrim( ( cAliasCNF )->CNF_COMPET ) , 2 ) //-- competencia no formato yyyyaa
				nValPrev	:= ( cAliasCNF )->CNF_VLPREV	//-- valor previsto da competencia
				nValReal	:= ( cAliasCNF )->CNF_VLREAL 	//-- valore realizado da competencia
		
				aADD( aCompet , { cCompet , nValPrev , nValReal } )
			
			EndIf
			
			( cAliasCNF )->( DBSkip( ) )
		
		End
		
		( cAliasCNF )->( DBCloseArea( ) )
	EndIf
	
	//-------------------------------------------------------------------
	// alimenta objeto json com array de competencias
	//-------------------------------------------------------------------
	oJsonBal['competences'] := aCompet
	
	//-------------------------------------------------------------------
	// Serializa objeto Json
	//-------------------------------------------------------------------
	cJsonBal:= FwJsonSerialize( oJsonBal )
	
	//-------------------------------------------------------------------
	// Elimina objeto da memoria
	//-------------------------------------------------------------------
	FreeObj( oJsonBal )
	
	//-------------------------------------------------------------------
	// Seta Resposta
	//-------------------------------------------------------------------
	Self:SetResponse( cJsonBal ) 

Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300Venc( cPeriod )
Retorna a quantidade de dias restantes para expiracao do contrato

@param		cTipCto		, caracter	, tipo do contrato
			cFilCtr		, caracter	, filial do contrato
			dDtFim		, data		, data final do contrato

@return 	nDias 		, numerico	, quantidade de dias para o vencimento do contrato

@author	jose.delmondes
@since		11/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300Venc( cTipCto , cFilCtr , dDtFim )

	Local nDias		:= -2
	Local nDiffDay	:= 0
	Local aDatas	:= {}
	
	
	If dDataBase > dDtFim 	
		
		//-------------------------------------------------------------------
		// Contrato Vencido
		//-------------------------------------------------------------------
		nDias := -1
	
	ElseIf dDataBase == dDtFim 	
		
		//-------------------------------------------------------------------
		// Contrato Vence na database
		//-------------------------------------------------------------------
		nDias := 0
	
	Else 
	
		//-------------------------------------------------------------------
		// Verifica a configuracao de alerta de vencimento	
		//-------------------------------------------------------------------
		aDatas	:= ASORT( CtaDtAviso( cTipCto ,cFilCtr ) )	
		
		If !Empty(aDatas)
			
			nDiffDay := DateDiffDay( dDataBase , dDtFim )
			
			If nDiffDay  <= aDatas[len(aDatas)]
				nDias := nDiffDay
			EndIf
			
		EndIf
		
	EndIf

Return nDias

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300HFix( cContra , cRevisa , cFilCtr , dDataIni )
Retorna historico de valores previsto e realizado de cada competencia

@param		cContra		, caracter	, numero do contrato
			cRev		, caracter	, revisao do contrato
			cFilCtr		, caracter	, filial do contrato
			dDataIni	, data		, data inicial do contrato

@return 	aCompet 	, array		, valor previsto e realizado de cada competencia

@author	jose.delmondes
@since		11/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300HFix( cContra , cRev , cFilCtr , dDataIni )
	
	Local aCompet	:= {}
	Local aArea		:= GetArea()
	
	Local cAliasCNF	:= GetNextAlias()
	Local cCompet	:= ''
	Local cCompet2	:= ''	
	
	//-------------------------------------------------------------------
	// Verifica se o contrato possui cronograma financeiro
	//-------------------------------------------------------------------
	BeginSQL Alias cAliasCNF
	
		SELECT	CNF_NUMERO
		
		FROM 	%table:CNF% CNF
		
		WHERE 	CNF.CNF_CONTRA = %exp:cContra% AND
				CNF.CNF_REVISA = %exp:cRev% AND
				CNF.CNF_FILIAL = %xFilial:CNF% AND
				CNF.%NotDel%
	EndSQL
	
	If ( cAliasCNF )->( ! Eof() )
		
		While dDataIni <= LastDate( dDataBase )
			cCompet	:= Month2Str( dDataIni ) + '/' + Year2Str( dDataIni ) 	//-- competencia no formato MM/YYYY
			cCompet2	:= Year2Str( dDataIni ) + Month2Str( dDataIni )			//-- xompetencia no formato YYYYMM
			nValPrev	:= WS300VPFix( cContra, cRev, cCompet )					//-- valor previsto
			nValRel	:= WS300VReal( cContra, cRev, cFilCtr, cCompet2 , .T. )	//-- valor realizado

			AADD( aCompet , { cCompet2, nValPrev, nValRel })	//-- competencia, valor previsto, valor realizado
			
			dDataIni := MonthSum( dDataIni , 1 )	//- vai para o proximo mes
		End
		
	EndIf
	
	( cAliasCNF )->( DBCloseArea() )
	
	RestArea( aArea )
	
	If Empty( aCompet )
		Return Nil
	EndIf

Return aCompet

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300VPFix( cContra, cRev, cCompet)
Retorna a soma dos valores previstos para determinada competencia

@param		cContra		, caracter	, numero do contrato
			cRev		, caracter	, revisao do contrato
			cCompet		, caracter	, competencia do contrato MM/YYYY

@return 	nValPrev 	, numerico	, soma do valor previsto para a competencia

@author	jose.delmondes
@since		11/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300VPFix( cContra, cRev, cCompet)

	Local aArea	:= GetArea()
	
	Local nValPrev := 0
	
	Local cAliasCNF	:= GetNextAlias()
	
	//-------------------------------------------------------------------
	// Soma o valor previsto da competencia
	//-------------------------------------------------------------------
	BeginSQL Alias cAliasCNF
	
		SELECT	SUM( CNF.CNF_VLPREV ) TOTPREV
		
		FROM 	%table:CNF% CNF
		
		WHERE 	CNF.CNF_CONTRA = %exp:cContra% AND
				CNF.CNF_REVISA = %exp:cRev% AND
				CNF.CNF_COMPET = %exp:cCompet% AND
				CNF.CNF_FILIAL = %xFilial:CNF% AND
				CNF.%NotDel%
				
	EndSQL
	
	If ( cAliasCNF )->( ! Eof() )
		nValPrev := ( cAliasCNF )->TOTPREV 
	EndIf
	
	( cAliasCNF )->( DBCloseArea() )
	
	RestArea( aArea )

Return nValPrev

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300VRFix( cContra, cRev, cCompet)
Retorna a soma dos valores realizados para determinada competencia

@param		cContra		, caracter	, numero do contrato
			cRev		, caracter	, revisao do contrato
			cFilCtr		, caracter	, filial do contrato
			cCompet		, caracter	, competencia do contrato YYYYMM
			lCron		, logico	, medicoes de planilhas com ou sem cronograma
				
@return 	nValReal 	, numerico	, soma do valor realizado na competencia

@author	jose.delmondes
@since		11/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300VReal( cContra, cRev, cFilCtr, cCompet, lCron , cNumPla )

	Local aArea	:= GetArea()

	Local nValReal	:= 0
	
	Local cAliasCNE	:= GetNextAlias()
	Local cWhere	:= ''
	
	Default cNumPla := ''
	
	cCompet += '%'
	
	If lCron
		cWhere := " EXISTS "
	Else
		cWhere := " NOT EXISTS "
	EndIf
	
	cWhere += "( SELECT CNF.CNF_NUMERO "
	cWhere += "FROM " + RetSQLName("CNF") + " CNF "
	cWhere += "WHERE CNF.CNF_CONTRA = CNE.CNE_CONTRA AND "
	cWhere += "CNF.CNF_REVISA = CNE.CNE_REVISA AND "
	cWhere += "CNF.CNF_NUMPLA = CNE.CNE_NUMERO AND "
	cWhere += "CNF.CNF_FILIAL = '" + xFilial("CNF",cFilCtr) + "' AND "
	cWhere += "CNF.D_E_L_E_T_ = ' ' )"
	
	If !Empty( cNumPla )
		cWhere += " AND CNE.CNE_NUMERO = '" + cNumPla + "'"
	EndIf	
	
	cWhere := '%'+cWhere+'%'
	
	//-------------------------------------------------------------------
	// Soma o valor realizado na competencia
	//-------------------------------------------------------------------
	BEGINSQL Alias cAliasCNE
		
		SELECT	SUM( CNE.CNE_VLTOT ) TOTREAL
		
		FROM 	%table:CNE% CNE
		
		INNER JOIN %table:CND% CND ON	CND.CND_CONTRA = CNE.CNE_CONTRA AND
											CND.CND_REVISA = CNE.CNE_REVISA AND
											CND.CND_NUMMED = CNE.CNE_NUMMED AND
											CND.CND_FILCTR = %exp:cFilCtr% AND
											CND.CND_DTFIM LIKE %exp:cCompet% AND
											CND.%NotDel%
											
		WHERE	CNE.CNE_CONTRA = %exp:cContra% AND
				CNE.CNE_REVISA = %exp:cRev% AND
				CNE.CNE_FILIAL = CND.CND_FILIAL AND
				CNE.%NotDel% AND 
				%exp:cWhere%
	
	EndSQL
	
	
	If ( cAliasCNE )->( ! Eof() )
		nValReal := ( cAliasCNE )->TOTREAL 
	EndIf
	
	( cAliasCNE )->( DBCloseArea() )
	
	RestArea( aArea )
		
Return nValReal

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300HFlex( cContra , cRevisa , cFilCtr , dDataIni )
Retorna historico de valores previsto e realizado de cada competencia, para planilha flex

@param		cContra		, caracter	, numero do contrato
			cRev		, caracter	, revisao do contrato
			cFilCtr		, caracter	, filial do contrato
			dDataIni	, data		, data inicial do contrato

@return 	aCompet 	, array		, valor previsto e realizado de cada competencia

@author	jose.delmondes
@since		11/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300HFlex( cContra , cRev , cFilCtr , dDataIni )
	
	Local aCompet		:= {}
	Local aCompetPrv	:= WS300VPFlx( cContra, cRev )
	Local aArea			:= GetArea()
	
	Local cCompet	:= ''
	Local cCompet2	:= ''
	
	Local nPAux	:= 0
	
	If !Empty( aCompetPrv ) //-- array contendo competencia e previsao de planilhas sem cronograma e com previsao financeira
		
		//-------------------------------------------------------------------
		// Preenche array de competencias
		//-------------------------------------------------------------------
		While dDataIni <= LastDate( dDataBase )
			
			cCompet	:= Month2Str( dDataIni ) + '/' + Year2Str( dDataIni )	//-- MM/YYYY
			cCompet2	:= Year2Str( dDataIni ) + Month2Str( dDataIni )			//-- YYYYMM
			
			nPAux := aScan( aCompetPrv , { |x| x[1] == cCompet } )
			
			If nPAux >0
				nValPrev	:= aCompetPrv[nPAux][2]	//-- Valor previsto para a competencia
			Else
				nValPrev	:= 0
			EndIf
			
			nValRel	:= WS300VReal( cContra, cRev, cFilCtr, cCompet2 , .F. )	//-- Valore realizado para a competencia
		
			AADD( aCompet , { cCompet2, nValPrev, nValRel })	//-- competencia, valor previsto, valor realizado
			
			dDataIni := MonthSum( dDataIni , 1 )	//-- vai para o proximo mes
		End
		
	EndIf
	
	RestArea( aArea )
	
	If Empty( aCompet )
		Return Nil
	EndIf

Return aCompet

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300VPFlx( cContra, cRev )
Calcula previsão de medicoes para planilhas flexiveis

@param		cContra		, caracter	, numero do contrato
			cRev		, caracter	, revisao do contrato

@return 	aCompet		, array		, competencias e valores previstos

@author	jose.delmondes
@since		11/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300VPFlx( cContra, cRev )

	Local aArea		:= GetArea()
	Local aAreaCNA	:= {}
	Local aCompet	:= {}

	Local cAliasCNF	:= GetNextAlias()
	Local cCompet	:= ''
	
	Local dDataAux	:= CTOD( " " )
	
	Local nValPrev := 0
	Local nPCompet := 0

	
	DBSelectArea('CNA')
	
	aAreaCNA := CNA->( GetArea( ) )
	
	CNA->( DBSetOrder(1) ) 
	
	If CNA->( DBSeek( xFilial('CNA') + cContra + cRev ) )
		
		//-------------------------------------------------------------------
		// Percorre planilhas do contrato
		//-------------------------------------------------------------------
		While( CNA->CNA_FILIAL + CNA->CNA_CONTRA + CNA->CNA_REVISA == xFilial('CNA') + cContra + cRev )	
			
			//--------------------------------------------------------------------------------------------
			// Verifica se a planilha nao possui cronograma financeiro
			//--------------------------------------------------------------------------------------------
			If 	CN300RetSt( 'MEDEVE' , 0 , CNA->CNA_NUMERO , CNA->CNA_CONTRA , , .F. ) 
				
				nValPrev	:= CNA->CNA_VLTOT / ( DateDiffMonth( CNA->CNA_DTINI , CNA->CNA_DTFIM ) + 1 )	//-- Valor previsto mensal
				dDataAux	:= CNA->CNA_DTINI 
				
				//-------------------------------------------------------------------
				// Preenche array de competencias
				//-------------------------------------------------------------------
				While ( dDataAux <= LastDate( CNA->CNA_DTFIM  ) )
					
					cCompet := Month2Str( dDataAux ) + '/' + Year2Str( dDataAux )
					
					If Empty(aCompet)
					
						aAdd( aCompet , { cCompet , nValPrev } )
					
					Else
						
						nPCompet := aScan( aCompet , { |x| x[1] == cCompet } )
						
						If nPCompet > 0
							aCompet[nPCompet][2] += nValPrev
						Else
							aAdd( aCompet , { cCompet , nValPrev } )
						EndIf
						
					EndIf
					
					dDataAux := MonthSum( dDataAux , 1)
					
				End
			EndIf
			
			CNA->( DBSkip( ) )
		End
	EndIf

	RestArea( aAreaCNA )	
	RestArea( aArea )

Return aCompet

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300VlTot( cContra, cRev, cFilCtr )
Retorna a soma dos valores totais de planilhas com e sem cronograma financeiro

@param		cContra		, caracter	, numero do contrato
			cRev		, caracter	, revisao do contrato
			cFilCtr	, caracter , filial do contrato
			lProjFlex	, logico	, indica se planilha flex possui previsao financeira

@return 	aTotais		, array		, total de planilhas com e sem cronograma financeiro

@author	jose.delmondes
@since		30/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300VlTot( cContra, cRev, cFilCtr ,lProjFlex )
	
	Local aArea		:= GetArea()
	Local aAreaCNA	:= {}
	Local aTotais		:= { 0 , 0 }

	DBSelectArea('CNA')
	
	aAreaCNA := CNA->( GetArea( ) )
	
	CNA->( DBSetOrder(1) ) 
	
	If CNA->( DBSeek( xFilial('CNA') + cContra + cRev ) )

		//-------------------------------------------------------------------
		// Percorre planilhas do contrato
		//-------------------------------------------------------------------
		While( CNA->CNA_FILIAL + CNA->CNA_CONTRA + CNA->CNA_REVISA == xFilial('CNA') + cContra + cRev )	
			
			//--------------------------------------------------------------------------------------------
			// Verifica se a planilha nao possui cronograma financeiro, mas possui uma previsao financeira
			//--------------------------------------------------------------------------------------------
			If 	CN300RetSt( 'MEDEVE' , 0 , CNA->CNA_NUMERO , CNA->CNA_CONTRA , , .F. ) 
				If CNA->CNA_VLTOT	> 0 
					lProjFlex	:= .T.
					aTotais[2] += CNA->CNA_VLTOT
				Else
					aTotais[2] += WS300TotMd( cContra, cRev, CNA->CNA_NUMERO, cFilCTR )
				EndIf
			Else
				aTotais[1] += CNA->CNA_VLTOT
			EndIf
			
			CNA->( DBSkip( ) )
		End
	EndIf
		
	RestArea( aAreaCNA )	
	RestArea( aArea )

Return aTotais

//-------------------------------------------------------------------
/*/{Protheus.doc} WS300QExp( cAliasQry )
Retorna a quantidade de contratos a expirar

@param		cAliasQry		, caracter	, alias da query de contratos

@return 	nQuant			, numerico	, quantidade de contratos a expirar

@author	jose.delmondes
@since		30/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300QExp( cAliasQry )
	
	Local aArea	:= ( cAliasQry )->( GetArea() )
	Local nQuant	:= 0
	
	( cAliasQry )->( DBGoTop() )
	
	//-------------------------------------------------------------------
	// Percorre contratos contabilizando o numero de contratos a expirar
	//-------------------------------------------------------------------
	While ( cAliasQry )->( ! Eof() ) 
		
		//-------------------------------------------------------------------
		// Dias para o vencimento do contrato
		//-------------------------------------------------------------------
		nDiasVenc := WS300Venc( ( cAliasQry )->CN9_TPCTO , ( cAliasQry )->CN9_FILIAL , STOD( ( cAliasQry )->CN9_DTFIM ) )
		
		If nDiasVenc >= -1 
			nQuant++			//-- Total de contratos a expirar
		EndIf
		
		( cAliasQry )->( DBSkip() )
	End
	
	RestArea( aArea )

Return nQuant

//-------------------------------------------------------------------
/*/{Protheus.doc}  WS300TotMd( cContra, cRev, cPlan, cFilCTR )
Retorna o valor total medido de uma determinada planilha

@param		cContra	, caracter	, numero do contrato
			cRev		, caracter , numero da revisao
			cPlan		, caracter , numero da planilha
			cFilCTR	, caracter , filial do contrato

@return 	nTotal		, numerico	, total medido

@author	jose.delmondes
@since		31/01/2018
@version	12.1.17 
/*/
//-------------------------------------------------------------------
Static Function WS300TotMd( cContra, cRev, cPlan, cFilCTR )
	
	Local aArea	:= GetArea()
	
	Local cAliasCNE	:= GetNextAlias()
	
	Local nTotal	:= 0
	
	//-------------------------------------------------------------------
	// Soma o valor total medido de uma planilha
	//-------------------------------------------------------------------
	BEGINSQL Alias cAliasCNE
	
		SELECT SUM( CNE_VLTOT ) AS TOTAL
		
		FROM 	%table:CNE% CNE
		
		INNER JOIN %table:CND% CND ON 	CND.CND_CONTRA = CNE.CNE_CONTRA AND
											CND.CND_REVISA = CNE.CNE_REVISA AND
											CND.CND_NUMMED = CNE.CNE_NUMMED AND
											CND.CND_FILIAL = CNE.CNE_FILIAL AND
											CND.CND_DTFIM <> '' AND
											CND.%NotDel%
		
		WHERE 	CNE.%NotDel% AND
				CNE.CNE_FILIAL = %exp:xFilial('CNE',cFilCTR)%  AND
				CNE.CNE_CONTRA = %exp:cContra% AND
				CNE.CNE_REVISA = %exp:cRev% AND
				CNE.CNE_NUMERO = %exp:cPlan% 
				
	ENDSQL
	
	nTotal := ( cAliasCNE )->TOTAL
	
	( cAliasCNE )->( DBCloseArea( ) )
	
	RestArea( aArea )

Return nTotal