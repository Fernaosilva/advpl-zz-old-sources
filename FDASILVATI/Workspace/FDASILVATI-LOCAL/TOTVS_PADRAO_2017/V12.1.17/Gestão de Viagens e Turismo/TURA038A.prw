#INCLUDE "TURA038A.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWEDITPANEL.CH"

#DEFINE GRIDMAXLIN 99999

Static oTblHeader	:= nil //Tabela temporária com os campos referente a pesquisa
Static oTblDetail	:= nil //Tabela temporária com os campos referente aos DR's encontrados

Static nLinMark     := 0

/*/{Protheus.doc} ModelDef
Modelo de dados
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function ModelDef()
	Local bLoadCab	:= { |oField| T38ALoadCab( oField ) }
	Local bLoadGrid	:= { |oGrid| T38ALoadGrid( oGrid ) }

	Local oModel		:= MPFormModel():New( "TURA038A", /*bPreValidacao*/, /*bPosValid*/,{|oModel| TA038ACommit(oModel) }, {|oModel| FWFormCancel(oModel) } )

	Local oStructCab 	:= FWFormModelStruct():New()
	Local oStructDet 	:= FWFormModelStruct():New()

	TA038ACrTb()

	oStructCab:AddTable( oTblHeader:GetAlias(), , STR0070	, {|| oTblHeader:GetRealName() }) //"Dados comparação"
	oStructDet:AddTable( oTblDetail:GetAlias(), , STR0071 	, {|| oTblDetail:GetRealName() }) //"Documentos de reserva"

	AddFldCab( oStructCab, 1 )
	AddFldDet( oStructDet, 1 )

	AddGatilhos( oStructCab )

	oModel:AddFields( "TMP_MASTER", /*cOwner*/, oStructCab, /*<bPre >*/, /*<bPost >*/, bLoadCab )
	
	oModel:AddGrid( "TMP_DETAIL", "TMP_MASTER", oStructDet, {|oModelGrid, nLine, cAction, cField| TA038APre(oModelGrid, nLine, cAction, cField) }, /*bLinePost*/, /*bPre*/, /*bLinePost*/, bLoadGrid )
	oModel:GetModel("TMP_DETAIL"):SetOptional(.T.)
	oModel:SetRelation( "TMP_DETAIL", { {'THREADID', cValToChar(ThreadId())} }, ( oTblDetail:GetAlias() )->( IndexKey( 1 ) ) )
	oModel:GetModel( "TMP_DETAIL" ):SetMaxLine(GRIDMAXLIN)

	oModel:GetModel("TMP_DETAIL"):SetNoInsertLine(.T.)
	oModel:GetModel("TMP_DETAIL"):SetNoDeleteLine(.T.)

	oModel:SetPrimaryKey({})
	
	
Return oModel

/*/{Protheus.doc} ViewDef
ViewDef
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function ViewDef()
	Local oModel   	:= FWLoadModel( "TURA038A" )
	Local oView		:= FWFormView():New()
	Local oStructCab	:= FWFormViewStruct():New()
	Local oStructDet 	:= FWFormViewStruct():New()

	oView:SetModel( oModel )

	AddFldCab( oStructCab, 2 )
	AddFldDet( oStructDet, 2 )

	AddGroups( oStructCab )

	oView:AddField("VIEW_TMPM", oStructCab, "TMP_MASTER" )
	oView:AddGrid( "VIEW_TMPD", oStructDet, "TMP_DETAIL" )

	oView:AddUserButton(STR0049+"-F5", "CLIPS", {|oView| FwMsgRun(,{|| TA038AQry(oView) },,STR0001 ) },,VK_F5 )//"Pesquisar"##"Pesquisando documentos..."
	oView:AddUserButton(STR0048, "", { |oView| TA038AMark(oView),oView:Refresh()}) // "(Des)Marcar Todos"
	
	oView:CreateHorizontalBox( "SUPERIOR"	, 50 )
	oView:CreateHorizontalBox( "INFERIOR"	, 50 )

	oView:SetOwnerView( "VIEW_TMPM"	, "SUPERIOR" )
	oView:SetOwnerView( "VIEW_TMPD"	, "INFERIOR" )

	oView:SetFieldAction( 'TMP_OK', { |oView, cIDView, cField, xValue| oView:Refresh() } )

	oView:SetCloseOnOk( {|| .T.} )
	oView:ShowUpdateMsg(.F.)
	oView:ShowInsertMsg(.F.)

Return oView


Static Function TA038APre( oModelGrid, nLine, cAction, cField )
	Local aMdlTUR038	:= {}
	Local cMsgError   := STR0024 + CRLF //"Encontrada inconsistências abaixo: "
	Local lRet 		:= .T.
	Local nX			:= 0
	Local oModelTMP	:= Nil
	Local oTur038Mdl	:= Nil
	Local aVldDR		:= {}

	If !FwIsInCallStack("Ta38GIt")

		aMdlTUR038 	:= Tur038Modelo()
		oTur038Mdl 	:= aMdlTUR038[1]:GetModel('G6IDETAIL')
	
		If cField == 'TMP_OK'
			aVldDR		:=  T38CndAss( oTur038Mdl:GetValue( 'G6I_TIPOIT' ) ) 
			
			If Empty( aVldDR )
				FwAlertWarning( STR0047, STR0017) // "Não existe configuração para o tipo selecionado, não será possível associar o item."###"Atenção"
				lRet := .F.
			
			Else
			
				For nX := 1 to len( aVldDR )
					If oModelGrid:HasField( aVldDR[nX][1] )
						xTmpFld := oModelGrid:GetValue( aVldDR[nX][1] )
						
						If aScan( aVldDR[nX][2], {|x| x ==  xTmpFld }  ) == 0
							cMsgError += STR0021 + oModelGrid:GetStruct():GetProperty( aVldDR[nX][1], 1 ) + CRLF //"Campo: "
							cMsgError += STR0022 + T38DscCpo( cValToChar( xTmpFld ), aVldDR[nX][1] ) + CRLF //"Valor atual: " 
							cMsgError += STR0023 + T38DscCpo( aVldDR[nX][2], aVldDR[nX][1] ) + CRLF //"Valor(es) suportado(s): "
							
							FwAlertHelp(cMsgError,STR0069,'T38ADIVDOC') //"Realize o ajuste no item da fatura ou no registro de venda."
							lRet := .F.
							Exit
						EndIf
						
					EndIf
				Next
			EndIf
		EndIf
	
	EndIf

Return lRet

/*/{Protheus.doc} TA038AQry
Cria a consulta que retorna os documentos
de reserva a serem associados.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function TA038AQry()

	Local cAlias 			:= oTblDetail:GetAlias()
	Local cRealName			:= oTblDetail:GetRealName()
	Local cAliasHead		:= oTblHeader:GetAlias()
	Local cFilterSA1		:= ''
	Local cFilterSA2		:= ''
	Local cFilterG3Q		:= ''
	Local cFilterG3R		:= ''
	Local cFilterG3M		:= ''
	Local cFields			:= ""
	
	Local lNewLine			:= .F.
	Local nX				:= 0
	Local nTam				:= 0
	Local oView				:= FwViewActive()
	Local oModel			:= FwModelActive()
	Local oModelMaster		:= oView:GetModel("TMP_MASTER")
	Local oModelDetail		:= oView:GetModel("TMP_DETAIL")
	
	( cAlias )->( __dbZap() )
	( cAliasHead )->( __dbZap() )

	RecLock( cAliasHead, .T. )
		For nX := 1 To (oTblHeader:GetAlias())->( FCount() )
			(cAliasHead)->( FieldPut( nX, oModelMaster:GetValue( (cAliasHead)->( FieldName( nX ) ) ) ) ) 
		Next
	( cAliasHead )->( MsUnlock() )
	
	//Filtros Where da tabela G3R
	If !Empty(oModelMaster:GetValue("TMP_XEMIDE")) .AND. !Empty(oModelMaster:GetValue("TMP_XEMIAT"))
		cFilterG3R += " AND G3R_EMISS BETWEEN '" + DToS(oModelMaster:GetValue("TMP_XEMIDE")) + "' AND '" + DToS(oModelMaster:GetValue("TMP_XEMIAT")) + "' "
	ElseIf !Empty(oModelMaster:GetValue("TMP_XEMIDE")) .AND. Empty(oModelMaster:GetValue("TMP_XEMIAT"))
		cFilterG3R += " AND G3R_EMISS >= '" + DToS(oModelMaster:GetValue("TMP_XEMIDE")) + "' "
	ElseIf Empty(oModelMaster:GetValue("TMP_XEMIDE")) .AND. !Empty(oModelMaster:GetValue("TMP_XEMIAT"))
		cFilterG3R += " AND G3R_EMISS <= '" + DToS(oModelMaster:GetValue("TMP_XEMIAT")) + "' "
	Endif 
	
	If !Empty(oModelMaster:GetValue("TMP_XDOC"))
		cFilterG3R += " AND G3R_DOC LIKE '%" + AllTrim(oModelMaster:GetValue("TMP_XDOC")) + "%' "
	EndIf

	If !oModelMaster:GetValue("TMP_XCANC")
		cFilterG3R += " AND G3R_STATUS <> '4' "
	EndIf

	//Filtros Where da tabela SA2
	
	nTam := cExpFil( 'SA2' )
	If nTam > 0
		cFilterSA2 := " AND SA2_REP.A2_FILIAL = SUBSTRING( G3RDET.G3R_FILIAL, 1, " + cValToChar( nTam ) + " ) " 
	EndIf
	
	If !Empty(oModelMaster:GetValue("TMP_XFORND"))
		cFilterSA2 +=  " AND SA2_REP.A2_COD >= '" + oModelMaster:GetValue("TMP_XFORND") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XLOJAD"))
		cFilterSA2 += " AND SA2_REP.A2_LOJA >= '" + oModelMaster:GetValue("TMP_XLOJAD") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XFORNA"))
		cFilterSA2 += " AND SA2_REP.A2_COD <= '" + oModelMaster:GetValue("TMP_XFORNA") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XLOJAA"))
		cFilterSA2 += " AND SA2_REP.A2_LOJA <= '" + oModelMaster:GetValue("TMP_XLOJAA") + "' "
	EndIf

	//Filtros Where da tabala G3Q
	If !Empty(oModelMaster:GetValue("TMP_XPOSTD"))
		cFilterG3Q += " AND G3Q_POSTO >= '" + oModelMaster:GetValue("TMP_XPOSTD") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XPOSTA"))
		cFilterG3Q += " AND G3Q_POSTO <= '" + oModelMaster:GetValue("TMP_XPOSTA") + "' "
	EndIf
	
	If oModelMaster:GetValue("TMP_XREEMB") = '1' //Venda-> Emissão/Reemissão 
		cFilterG3Q += " AND G3Q_OPERAC <> '2' "
	ElseIf oModelMaster:GetValue("TMP_XREEMB") = '2' //Reembolso
		cFilterG3Q += " AND G3Q_OPERAC = '2' "
	EndIf
	
	//Filtros Where da tabela SA1
	
	nTam := cExpFil( 'SA1' )
	If nTam > 0
		cFilterSA1 := " AND SA1.A1_FILIAL = SUBSTRING( G3Q_FILIAL, 1, " + cValToChar( nTam ) + " ) " 
	EndIf
	
	If !Empty(oModelMaster:GetValue("TMP_XCLIDE"))
		cFilterSA1 += " AND A1_COD >= '" + oModelMaster:GetValue("TMP_XCLIDE") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XCLLJD"))
		cFilterSA1 += " AND A1_LOJA >= '" + oModelMaster:GetValue("TMP_XCLLJD") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XCLIAT"))
		cFilterSA1 += " AND A1_COD <= '" + oModelMaster:GetValue("TMP_XCLIAT") + "' "
	EndIf

	If !Empty(oModelMaster:GetValue("TMP_XCLLJA"))
		cFilterSA1 += " AND A1_LOJA <= '" + oModelMaster:GetValue("TMP_XCLLJA") + "' "
	EndIf
	
	If !Empty(oModelMaster:GetValue("TMP_XIATAD"))
		cFilterG3M += " AND G3M_DR.G3M_NIATA >= '" + oModelMaster:GetValue("TMP_XIATAD") + "' "
	EndIf
	
	If !Empty(oModelMaster:GetValue("TMP_XIATAA"))
		cFilterG3M += " AND G3M_DR.G3M_NIATA <= '" + oModelMaster:GetValue("TMP_XIATAA") + "' "
	EndIf
	
	If Empty(oModelMaster:GetValue("TMP_XIATAD")) .And. Empty(oModelMaster:GetValue("TMP_XIATAA"))
		nTam := cExpFil( 'G3M' )
		If nTam > 0
			cFilterG3M += " AND G3M_DR.G3M_FILIAL = SUBSTRING( G3R_MSFIL, 1, " + cValToChar( nTam ) + " ) " 
		EndIf
	EndIf
	
	cSts := "INSERT INTO " + cRealName + "( THREADID, TMP_OK,G3R_MSFIL,G3R_NUMID,G3R_IDITEM,G3R_NUMSEQ,G3R_DOC,G3R_CONJUG,G3R_EMISS,G3R_TARIFA,G3R_TAXA,G3R_EXTRAS,G3R_VLCOMI,G3R_TAXADU,G3R_VLINCE,G3R_TOTREC,G3R_VLFIM,G3R_TPSEG,G3R_FORNEC,G3R_LOJA,G3R_MOEDA,G3R_TXREE,A2_NOME,G3Q_POSTO,G3M_DESCR,G3Q_CLIENT,G3Q_LOJA,A1_NOME,G3R_CONCIL,G3R_OPERAC,G3R_TPDOC,G3R_FILIAL,G3R_POSTOR,G3R_STATUS,G3R_TXFORN,G3R_FORREP,G3R_LOJREP,G3R_NOMREP) "
	cSts +=		" SELECT " + cValToChar(ThreadId()) + " AS THREADID,'F',G3R_MSFIL,G3RDET.G3R_NUMID,G3RDET.G3R_IDITEM,G3RDET.G3R_NUMSEQ,G3R_DOC,G3R_CONJUG,G3R_EMISS,G3R_TARIFA,G3R_TAXA,G3R_EXTRAS,TMP2.G3R_VLCOMI,TMP2.G3R_TAXADU,TMP2.G3R_VLINCE,"
	cSts +=		" (TMP2.G3R_VLCOMI+TMP2.G3R_VLINCE+TMP2.G3R_TXFORN) G3R_TOTREC,"
	cSts +=		" ( G3R_VLFIM + (G3R_TOTREC - (TMP2.G3R_VLCOMI+TMP2.G3R_VLINCE+TMP2.G3R_TXFORN))) G3R_VLFIM ,G3R_TPSEG,G3R_FORNEC,G3R_LOJA,G3R_MOEDA,G3R_TXREE,A2_NOME,G3Q_POSTO,G3M_IV.G3M_DESCR,G3Q_CLIENT,G3Q_LOJA,A1_NOME,G3R_CONCIL,G3R_OPERAC,G3R_TPDOC,G3RDET.G3R_FILIAL,G3R_POSTOR,G3R_STATUS,(TMP2.G3R_TXFORN*-1) G3R_TXFORN,G3R_FORREP,G3R_LOJREP,SA2_REP.A2_NOME AS G3R_NOMREP " 
	cSts +=		" 	FROM ( "
	cSts +=		" SELECT G3R_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_NUMSEQ, ISNULL(SUM(COMISSAO),0) G3R_VLCOMI, ISNULL(SUM(INCENTIVO),0) G3R_VLINCE, ISNULL(SUM(TAXAFOR),0) G3R_TXFORN, ISNULL(SUM(TXDU),0) G3R_TAXADU FROM ( "
 	cSts +=			" SELECT G3R_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_NUMSEQ, G48_CLASS, G48_TPACD, "
	cSts +=			" CASE WHEN G48_CLASS = 'F01' AND G48_TPACD = '1' THEN SUM(G48.G48_VLACD) WHEN G48_CLASS = 'F01' AND G48_TPACD = '2' THEN SUM(G48.G48_VLACD*-1) END COMISSAO, "
	cSts +=			" CASE WHEN G48_CLASS = 'F02' AND G48_TPACD = '1' THEN SUM(G48.G48_VLACD) WHEN G48_CLASS = 'F02' AND G48_TPACD = '2' THEN SUM(G48.G48_VLACD*-1) END INCENTIVO, "
	cSts +=			" CASE WHEN G48_CLASS = 'F03' AND G48_TPACD = '1' THEN SUM(G48.G48_VLACD) WHEN G48_CLASS = 'F03' AND G48_TPACD = '2' THEN SUM(G48.G48_VLACD*-1) END TAXAFOR, "
	cSts +=			" CASE WHEN G48_CLASS IN ('F04','C11') AND G48_TPACD = '1' THEN SUM(G48.G48_VLACD) WHEN G48_CLASS IN ('F04','C11') AND G48_TPACD = '2' THEN SUM(G48.G48_VLACD*-1) END TXDU "
	cSts +=			" FROM " + RetSqlName( "G3R" ) + " G3R "
 	cSts +=			" LEFT JOIN " + RetSqlName( "G48" ) + " G48 "
	cSts +=				" ON G48.G48_FILIAL = G3R.G3R_FILIAL "
	cSts +=					" AND G48.G48_NUMID = G3R.G3R_NUMID "
 	cSts +=					" AND G48.G48_IDITEM = G3R.G3R_IDITEM "
 	cSts +=					" AND G48.G48_NUMSEQ = G3R.G3R_NUMSEQ "
 	cSts +=					" AND G48.G48_CLIFOR = '2' "
 	cSts +=					" AND G48.G48_STATUS = '1' "
 	cSts +=					" AND G48.G48_COMSER = '1'	"			
 	cSts +=					" AND G48.D_E_L_E_T_ = ' ' "
 	cSts +=					" WHERE G3R.G3R_NUMSEQ = '01' " 
 	cSts +=					" AND G3R.G3R_TPSEG = '1' "
 	cSts +=					" AND G3R.D_E_L_E_T_ = ' ' "
	cSts +=					" AND G3R.G3R_CONCIL = ' ' "
	cSts +=					cFilterG3R
 	cSts +=				" GROUP BY G3R_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_NUMSEQ, G48_CLASS, G48_TPACD) TMP1 "
 	cSts +=			" GROUP BY G3R_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_NUMSEQ) TMP2 "
	cSts +=			" INNER JOIN " + RetSqlName( "G3R" ) + " G3RDET "
	cSts +=				" ON G3RDET.G3R_FILIAL = TMP2.G3R_FILIAL "
	cSts +=					" AND G3RDET.G3R_NUMID = TMP2.G3R_NUMID "
	cSts +=					" AND G3RDET.G3R_IDITEM = TMP2.G3R_IDITEM "
	cSts +=					" AND G3RDET.G3R_NUMSEQ = TMP2.G3R_NUMSEQ "			
	cSts +=					" AND G3RDET.D_E_L_E_T_ = ' ' "
	cSts +=		"	INNER JOIN " + RetSqlName( "G3Q" ) + " G3Q "
	cSts +=			" ON G3Q.G3Q_NUMID = G3RDET.G3R_NUMID "
	cSts +=				" AND G3Q.G3Q_IDITEM = G3RDET.G3R_IDITEM "
	cSts +=				" AND G3Q.G3Q_NUMSEQ = G3RDET.G3R_NUMSEQ "			
	cSts +=				" AND G3Q.G3Q_FILIAL = G3RDET.G3R_FILIAL "
	cSts += 				" AND G3Q.D_E_L_E_T_ = ' ' "
	cSts +=				cFilterG3Q
	cSts +=		"	INNER JOIN " + RetSqlName( "G3M" ) + " G3M_IV "
	cSts +=			" ON G3M_IV.G3M_CODIGO = G3Q.G3Q_POSTO " 
	cSts +=				" AND G3M_IV.G3M_FILIAL = G3Q_FILPST "
	cSts +=				" AND G3M_IV.D_E_L_E_T_ = ' ' "
	cSts +=		"	INNER JOIN " + RetSqlName( "G3M" ) + " G3M_DR "
	cSts +=			" ON G3M_DR.G3M_CODIGO = G3RDET.G3R_POSTOR "
	cSts +=				" AND G3M_DR.D_E_L_E_T_ = ' ' "
	cSts +=				cFilterG3M
	cSts +=		" INNER JOIN " + RetSqlName( "SA1" ) + " SA1 "
	cSts +=			" ON SA1.A1_COD = G3Q.G3Q_CLIENT "
	cSts +=				" AND SA1.A1_LOJA = G3Q.G3Q_LOJA"
	cSts +=				" AND SA1.D_E_L_E_T_ = ' '"
	cSts +=				cFilterSA1
	cSts +=		" INNER JOIN " + RetSqlName( "SA2" ) + " SA2_REP "
	cSts +=			" ON SA2_REP.A2_COD = G3RDET.G3R_FORREP "
	cSts +=				" AND SA2_REP.A2_LOJA = G3RDET.G3R_LOJREP "
	cSts +=				" AND SA2_REP.D_E_L_E_T_ = ' '"
	cSts +=				cFilterSA2

	lRet := TCSQLExec( cSts ) >= 0
		
	oModel:DeActivate()	
	oModel:Activate()

	oView:Refresh()
Return lRet

/*/{Protheus.doc} TA038ACrTb
Cria os campos fakes.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function TA038ACrTb()

	Local aStruHeader	:= {}
	Local aStruDetail	:= {}
	Local aDRFields	:= {"G3R_MSFIL", "G3R_NUMID", "G3R_IDITEM", "G3R_NUMSEQ", "G3R_DOC", "G3R_CONJUG", "G3R_EMISS", "G3R_TARIFA", "G3R_TAXA", "G3R_EXTRAS", "G3R_VLCOMI", "G3R_TAXADU", "G3R_VLINCE", "G3R_TOTREC", "G3R_TPSEG","G3R_FORNEC","G3R_LOJA","G3R_MOEDA","G3T_ABCIA","A2_NOME","G3Q_POSTO","G3M_DESCR","G3Q_CLIENT","G3Q_LOJA","A1_NOME","G3R_CONCIL","G3R_OPERAC","G3R_STATUS","G3R_VLFIM","G3R_TPDOC","G3R_FILIAL","G3R_POSTOR","G3M_NIATA","G3R_TXREE","G3R_TXFORN","G3R_FORREP","G3R_LOJREP",'G3R_NOMREP'}

	Local nX	:= 0

	AAdd(aStruHeader,{"TMP_XGRPPR"	,"C",10						,0})
	AAdd(aStruHeader,{"TMP_XEMIDE"	,"D",08						,0})
	AAdd(aStruHeader,{"TMP_XEMIAT"	,"D",08						,0})
	AAdd(aStruHeader,{"TMP_XFORND"	,"C",TamSX3("A2_COD")[1]		,0})
	AAdd(aStruHeader,{"TMP_XLOJAD"	,"C",TamSX3("A2_LOJA")[1]	,0})
	AAdd(aStruHeader,{"TMP_XNOMFO"	,"C",TamSX3("A2_NOME")[1]	,0})
	AAdd(aStruHeader,{"TMP_XFORNA"	,"C",TamSX3("A2_COD")[1]		,0})
	AAdd(aStruHeader,{"TMP_XLOJAA"	,"C",TamSX3("A2_LOJA")[1]	,0})
	AAdd(aStruHeader,{"TMP_XNOMFA"	,"C",TamSX3("A2_NOME")[1]	,0})
	AAdd(aStruHeader,{"TMP_XPOSTD"	,"C",TamSX3("G3P_POSTO")[1]	,0})
	AAdd(aStruHeader,{"TMP_XNOMPD"	,"C",TamSX3("G3P_DESPST")[1],0})
	AAdd(aStruHeader,{"TMP_XPOSTA"	,"C",TamSX3("G3P_POSTO")[1]	,0})
	AAdd(aStruHeader,{"TMP_XNOMPA"	,"C",TamSX3("G3P_DESPST")[1],0})
	AAdd(aStruHeader,{"TMP_XCLIDE"	,"C",TamSX3("A1_COD")[1]		,0})
	AAdd(aStruHeader,{"TMP_XCLLJD"	,"C",TamSX3("A1_LOJA")[1]	,0})
	AAdd(aStruHeader,{"TMP_XCLNDE"	,"C",TamSX3("A1_NOME")[1]	,0})
	AAdd(aStruHeader,{"TMP_XCLIAT"	,"C",TamSX3("A1_COD")[1]		,0})
	AAdd(aStruHeader,{"TMP_XCLLJA"	,"C",TamSX3("A1_LOJA")[1]	,0})
	AAdd(aStruHeader,{"TMP_XCLINA"	,"C",TamSX3("A1_NOME")[1]	,0})
	AAdd(aStruHeader,{"TMP_XCANC"	,"L",1							,0})
	AAdd(aStruHeader,{"TMP_XDOC"	,"C",TamSX3("G3Q_DOC")[1]	,0})
	AAdd(aStruHeader,{"TMP_XREEMB"	,"C",1	,0})
	AAdd(aStruHeader,{"TMP_XIATAD"	,"C",TamSX3("G3M_NIATA")[1]	,0})
	AAdd(aStruHeader,{"TMP_XIATAA"	,"C",TamSX3("G3M_NIATA")[1]	,0})
	
	oTblHeader := FWTemporaryTable():New()

	oTblHeader:SetFields( aStruHeader )
	oTblHeader:AddIndex( "index1", {"TMP_XGRPPR"} )
	oTblHeader:Create()

	AAdd(aStruDetail,{"TMP_OK"	,"L", 1, 0})
	AAdd(aStruDetail,{"THREADID","C",10,0})

	SX3->( dbSetOrder(2) )
	For nX := 1 to len(aDRFields)
		If SX3->( dbSeek( aDRFields[nX] ) )
			AAdd(aStruDetail,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		EndIf
	Next

	oTblDetail := FWTemporaryTable():New()

	oTblDetail:SetFields( aStruDetail )
	oTblDetail:AddIndex( "index1", {"G3R_NUMID", "G3R_IDITEM", "G3R_NUMSEQ", "G3R_DOC"} )
	oTblDetail:Create()

Return

/*/{Protheus.doc} AddFldCab
Adiciona os campos do cabeçalho.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function AddFldCab( oStruct, nOpc )
Local aMdlTUR038 	:=  NIL
Local oTur038Mdl 	:= NIL
	If nOpc == 1
		oStruct:AddField(	; 						// Ord. Tipo Desc.
							STR0025	,; // [01] C Titulo do campo
							STR0025 	,; // [02] C ToolTip do campo
							"TMP_XGRPPR" 		,; // [03] C identificador (ID) do Field
							"C"					,; // [04] C Tipo do campo
							1 					,; // [05] N Tamanho do campo
							0 					,; // [06] N Decimal do campo
							{|| .T.}			,; // [07] B Code-block de validação do campo
							NIL 				,; // [08] B Code-block de validação When do campo
							{STR0026,STR0027} , ; // [09] A Lista de valores permitido do campo
							.T. 				,; // [10] L Indica se o campo tem preenchimento obrigatório
							FwBuildFeature( STRUCT_FEATURE_INIPAD, IIf(FWIsInCallStack("TURA042"),"1","2") ) , ; // [11] B Code-block de inicializacao do campo
							NIL 				,; // [12] L Indica se trata de um campo chave
							NIL 				,; // [13] L Indica se o campo pode receber valor em uma operação de update.
							.T. ) 				   // [14] L Indica se o campo é virtual


		oStruct:AddField(	STR0028,;
							"",;
							"TMP_XEMIDE",;
							"D",;
							08,;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0029,;
							"",;
							"TMP_XEMIAT",;
							"D",;
							08,;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0030,;
							"",;
							"TMP_XFORND",;
							"C",;
							TamSX3("A2_COD")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0031,;
							"",;
							"TMP_XLOJAD",;
							"C",;
							TamSX3("A2_LOJA")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0032,;
							"",;
							"TMP_XNOMFO",;
							"C",;
							TamSX3("A2_NOME")[1],;
							0,;
							{|| .T. },;
							{|| .T. },;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0033,;
							"",;
							"TMP_XFORNA",;
							"C",;
							TamSX3("A2_COD")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0034,;
							"",;
							"TMP_XLOJAA",;
							"C",;
							TamSX3("A2_LOJA")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0035,;
							"",;
							"TMP_XNOMFA",;
							"C",;
							TamSX3("A2_NOME")[1],;
							0,;
							{|| .T. },;
							{|| .T. },;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0036,;
							"",;
							"TMP_XPOSTD",;
							"C",;
							TamSX3("G3P_POSTO")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )


		oStruct:AddField(	STR0037,;
							"",;
							"TMP_XNOMPD",;
							"C",;
							TamSX3("G3P_DESPST")[1],;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0038,;
							"",;
							"TMP_XPOSTA",;
							"C",;
							TamSX3("G3P_POSTO")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0039,;
							"",;
							"TMP_XNOMPA",;
							"C",;
							TamSX3("G3P_DESPST")[1],;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0040,;
							"",;
							"TMP_XCLIDE",;
							"C",;
							TamSX3("A1_COD")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0041,;
							"",;
							"TMP_XCLLJD",;
							"C",;
							TamSX3("A1_LOJA")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0042,;
							"",;
							"TMP_XCLNDE",;
							"C",;
							TamSX3("A1_NOME")[1],;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0043,;
							"",;
							"TMP_XCLIAT",;
							"C",;
							TamSX3("A1_COD")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0044,;
							"",;
							"TMP_XCLLJA",;
							"C",;
							TamSX3("A1_LOJA")[1],;
							0,;
							{|| .T.},;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0045,;
							"",;
							"TMP_XCLINA",;
							"C",;
							TamSX3("A1_NOME")[1],;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(	STR0008,;//"Listar Cancelados"
							"",;
							"TMP_XCANC",;
							"L",;
							1,;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )

		oStruct:AddField(STR0046,;
							"",;
							"TMP_XDOC"	,;
							"C",;
							TamSX3("G3Q_DOC")[1],;
							0,;
							{|| .T. },;
							{|| .T.},;
							Nil,;
							.F.,;
							Nil,;
							.F.,;
							.F.,;
							.T. )
		oStruct:AddField(	; 						// Ord. Tipo Desc.
							STR0056				,; // [01] C Titulo do campo##"Venda/Reemb?"
							STR0056				,; // [02] C ToolTip do campo
							"TMP_XREEMB" 		,; // [03] C identificador (ID) do Field
							"C"					,; // [04] C Tipo do campo
							1 					,; // [05] N Tamanho do campo
							0 					,; // [06] N Decimal do campo
							{|| .T.}			,; // [07] B Code-block de validação do campo
							NIL 				,; // [08] B Code-block de validação When do campo
							{STR0057,STR0058,STR0059} , ; // [09] A Lista de valores permitido do campo --> "1=Venda"##"2=Reembolso"##"3=Ambos"
							.T. 				,; // [10] L Indica se o campo tem preenchimento obrigatório
							FwBuildFeature( STRUCT_FEATURE_INIPAD, "3" ) , ; // [11] B Code-block de inicializacao do campo
							NIL 				,; // [12] L Indica se trata de um campo chave
							NIL 				,; // [13] L Indica se o campo pode receber valor em uma operação de update.
							.T. ) 				   // [14] L Indica se o campo é virtual

		oStruct:AddField(	; 						// Ord. Tipo Desc.
							STR0060				,; // [01] C Titulo do campo "De IATA"
							STR0060				,; // [02] C ToolTip do campo
							"TMP_XIATAD" 		,; // [03] C identificador (ID) do Field
							"C"					,; // [04] C Tipo do campo
							TamSX3('G3M_NIATA')[1],; // [05] N Tamanho do campo
							0 					,; // [06] N Decimal do campo
							{|| .T.}			,; // [07] B Code-block de validação do campo
							NIL 				,; // [08] B Code-block de validação When do campo
							NIL 				,; // [09] A Lista de valores permitido do campo
							.F. 				,; // [10] L Indica se o campo tem preenchimento obrigatório
							NIL 				,; // [11] B Code-block de inicializacao do campo
							NIL 				,; // [12] L Indica se trata de um campo chave
							NIL 				,; // [13] L Indica se o campo pode receber valor em uma operação de update.
							.T. ) 				   // [14] L Indica se o campo é virtual

		oStruct:AddField(	; 						// Ord. Tipo Desc.
							STR0061				,; // [01] C Titulo do campo "Até IATA"
							STR0061				,; // [02] C ToolTip do campo
							"TMP_XIATAA" 		,; // [03] C identificador (ID) do Field
							"C"					,; // [04] C Tipo do campo
							TamSX3('G3M_NIATA')[1],; // [05] N Tamanho do campo
							0 					,; // [06] N Decimal do campo
							{|| .T.}			,; // [07] B Code-block de validação do campo
							NIL 				,; // [08] B Code-block de validação When do campo
							NIL 				,; // [09] A Lista de valores permitido do campo
							.F. 				,; // [10] L Indica se o campo tem preenchimento obrigatório
							NIL 				,; // [11] B Code-block de inicializacao do campo
							NIL 				,; // [12] L Indica se trata de um campo chave
							NIL 				,; // [13] L Indica se o campo pode receber valor em uma operação de update.
							.T. ) 				   // [14] L Indica se o campo é virtual
		If FwIsInCallStack('Ta38GIt')
			aMdlTUR038 	:= Tur038Modelo()
			oTur038Mdl 	:= aMdlTUR038[1]:GetModel('G6HMASTER')
	
			oStruct:SetProperty( "TMP_XFORND" , MODEL_FIELD_INIT  , {|| oTur038Mdl:GetValue('G6H_FORNEC')	})
			oStruct:SetProperty( "TMP_XLOJAD" , MODEL_FIELD_INIT  , {|| oTur038Mdl:GetValue('G6H_LOJA')	})
			oStruct:SetProperty( "TMP_XNOMFO" , MODEL_FIELD_INIT  , {|| Posicione("SA2",1,xFilial("SA2")+oTur038Mdl:GetValue('G6H_FORNEC')+oTur038Mdl:GetValue('G6H_LOJA'),"SA2->A2_NOME")})
			oStruct:SetProperty( "TMP_XFORNA" , MODEL_FIELD_INIT  , {|| oTur038Mdl:GetValue('G6H_FORNEC')	})
			oStruct:SetProperty( "TMP_XLOJAA" , MODEL_FIELD_INIT  , {|| oTur038Mdl:GetValue('G6H_LOJA')	})
			oStruct:SetProperty( "TMP_XNOMFA" , MODEL_FIELD_INIT  , {|| Posicione("SA2",1,xFilial("SA2")+oTur038Mdl:GetValue('G6H_FORNEC')+oTur038Mdl:GetValue('G6H_LOJA'),"SA2->A2_NOME")})
		Endif

	Else

		oStruct:AddField( ; // Ord. Tipo Desc.
							"TMP_XGRPPR" 		,; // [01] C Nome do Campo
							"01"				,; // [02] C Ordem
							STR0025 	,; // [03] C Titulo do campo
							STR0025 	,; // [04] C Descrição do campo
							{} 					,; // [05] A Array com Help
							"COMBO"			 		,; // [06] C Tipo do campo
							"@!" 				,; // [07] C Picture
							NIL 				,; // [08] B Bloco de Picture Var
							"" 					,; // [09] C Consulta F3
							.F. 				,; // [10] L Indica se o campo é editável
							NIL 				,; // [11] C Pasta do campo
							NIL 				,; // [12] C Agrupamento do campo
							{STR0026,STR0027} ,; // [13] A Lista de valores permitido do campo (Combo)
							NIL 				,; // [14] N Tamanho Máximo da maior opção do combo
							NIL 				,; // [15] C Inicializador de Browse
							.T. 				,; // [16] L Indica se o campo é virtual
							NIL ) 				// [17] C Picture Variável



		oStruct:AddField(	'TMP_XEMIDE',;
							'02',;
							STR0028,;
							STR0028,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,; 
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XEMIAT',;
							'03',;
							STR0029,;
							STR0029,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XFORND',;
							'04',;
							STR0030,;
							STR0030,;
							{},;
							'GET',;
							'',;
							Nil,;
							'SA2',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XLOJAD',;
							'05',;
							STR0031,;
							STR0031,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XNOMFO',;
							'06',;
							STR0032,;
							STR0032,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.F.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XFORNA',;
							'07',;
							STR0033,;
							STR0033,;
							{},;
							'GET',;
							'',;
							Nil,;
							'SA2',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XLOJAA',;
							'08',;
							STR0034,;
							STR0034,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XNOMFA',;
							'09',;
							STR0035,;
							STR0035,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.F.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XPOSTD',;
							'10',;
							STR0036,;
							STR0036,;
							{},;
							'GET',;
							'',;
							Nil,;
							'G3M',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XNOMPD',;
							'11',;
							STR0037,;
							STR0037,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.F.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XPOSTA',;
							'12',;
							STR0038,;
							STR0038,;
							{},;
							'GET',;
							'',;
							Nil,;
							'G3M',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XNOMPA',;
							'13',;
							STR0039,;
							STR0039,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.F.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCLIDE',;
							'14',;
							STR0040,;
							STR0040,;
							{},;
							'GET',;
							'',;
							Nil,;
							'SA1',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCLLJD',;
							'15',;
							STR0041,;
							STR0041,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCLNDE',;
							'16',;
							STR0042,;
							STR0042,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.F.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCLIAT',;
							'17',;
							STR0043,;
							STR0043,;
							{},;
							'GET',;
							'',;
							Nil,;
							'SA1',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCLLJA',;
							'18',;
							STR0044,;
							STR0044,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCLINA',;
							'19',;
							STR0045,;
							STR0045,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.F.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XDOC',;
							'20',;
							STR0046,;
							STR0046,;
							{},;
							'GET',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField(	'TMP_XCANC',;
							'21',;
							STR0009,;//"Listar Cancelados"
							STR0010,;//"Listar Cancelados"
							{},;
							'CHECK',;
							'',;
							Nil,;
							'',;
							.T.,;
							Nil,;
							Nil,;
							{},;
							Nil,;
							Nil,;
							.T.,;
							Nil)

		oStruct:AddField( ; // Ord. Tipo Desc.
							"TMP_XREEMB" 		,; // [01] C Nome do Campo
							"22"				,; // [02] C Ordem
							STR0056				,; // [03] C Titulo do campo -->"Venda/Reemb?"
							STR0056				,; // [04] C Descrição do campo -->"Venda/Reemb?"
							{} 					,; // [05] A Array com Help
							"COMBO"			 		,; // [06] C Tipo do campo
							"@!" 				,; // [07] C Picture
							NIL 				,; // [08] B Bloco de Picture Var
							"" 					,; // [09] C Consulta F3
							.T. 				,; // [10] L Indica se o campo é editável
							NIL 				,; // [11] C Pasta do campo
							NIL 				,; // [12] C Agrupamento do campo
							{STR0057,STR0058,STR0059} , ; // [13] A Lista de valores permitido do campo --> "1=Venda"##"2=Reembolso"##"3=Ambos"
							NIL 				,; // [14] N Tamanho Máximo da maior opção do combo
							NIL 				,; // [15] C Inicializador de Browse
							.T. 				,; // [16] L Indica se o campo é virtual
							NIL ) 				// [17] C Picture Variável

		oStruct:AddField( ; // Ord. Tipo Desc.
							"TMP_XIATAD" 		,; // [01] C Nome do Campo
							"23"				,; // [02] C Ordem
							STR0060				,; // [03] C Titulo do campo -->"De IATA"
							STR0060				,; // [04] C Descrição do campo -->"De IATA"
							{} 					,; // [05] A Array com Help
							"GET"		 		,; // [06] C Tipo do campo
							"@!" 				,; // [07] C Picture
							NIL 				,; // [08] B Bloco de Picture Var
							"" 					,; // [09] C Consulta F3
							.T. 				,; // [10] L Indica se o campo é editável
							NIL 				,; // [11] C Pasta do campo
							NIL 				,; // [12] C Agrupamento do campo
							NIL 				,; // [13] A Lista de valores permitido do campo (Combo)
							NIL 				,; // [14] N Tamanho Máximo da maior opção do combo
							NIL 				,; // [15] C Inicializador de Browse
							.T. 				,; // [16] L Indica se o campo é virtual
							NIL ) 				// [17] C Picture Variável
		
		oStruct:AddField( ; // Ord. Tipo Desc.
							"TMP_XIATAA" 		,; // [01] C Nome do Campo
							"24"				,; // [02] C Ordem
							STR0061				,; // [03] C Titulo do campo -->"Até IATA"
							STR0061				,; // [04] C Descrição do campo -->"Até IATA"
							{} 					,; // [05] A Array com Help
							"GET"		 		,; // [06] C Tipo do campo
							"@!" 				,; // [07] C Picture
							NIL 				,; // [08] B Bloco de Picture Var
							"" 					,; // [09] C Consulta F3
							.T. 				,; // [10] L Indica se o campo é editável
							NIL 				,; // [11] C Pasta do campo
							NIL 				,; // [12] C Agrupamento do campo
							NIL 				,; // [13] A Lista de valores permitido do campo (Combo)
							NIL 				,; // [14] N Tamanho Máximo da maior opção do combo
							NIL 				,; // [15] C Inicializador de Browse
							.T. 				,; // [16] L Indica se o campo é virtual
							NIL ) 				// [17] C Picture Variável
		

	EndIf

Return

/*/{Protheus.doc} AddFldDet
Adiciona as colunas da grid.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function AddFldDet( oStructDet, nOpc )
	Local aStruHis	:= ( oTblDetail:GetAlias() )->( dbStruct() )
	Local aFields	:= {}
	Local nX		:= 0
	Local bVldLine	:= Nil
	
	If FwIsInCallStack("Ta38GIt")
		bVldLine := Nil
	Else
		bVldLine := {|oMdl, cCampo, xValueNew, nLine, xValueOld| vldMark(oMdl, cCampo, xValueNew, nLine, xValueOld) }
	Endif 

	SX3->( dbSetOrder(2) )

	//Adiciona o campo OK
	If nOpc == 1
		oStructDet:AddField( ; // Ord. Tipo Desc.
								""			, ; // [01] C Titulo do campo
								"" 			, ; // [02] C ToolTip do campo
								"TMP_OK"	, ; // [03] C identificador (ID) do Field
								"L"			, ; // [04] C Tipo do campo
								1			, ; // [05] N Tamanho do campo
								0			, ; // [06] N Decimal do campo
								bVldLine, ; // bValid			, ; // [07] B Code-block de validação do campo
								NIL 		, ; // [08] B Code-block de validação When do campos
								NIL 		, ; // [09] A Lista de valores permitido do campo
								NIL 		, ; // [10] L Indica se o campo tem preenchimento obrigatório
								NIL			, ; // [11] B Code-block de inicializacao do campo
								NIL 		, ; // [12] L Indica se trata de um campo chave
								.F. 		, ; // [13] L Indica se o campo NÃO pode receber valor em uma operação de update.
								.F. 		) // [14] L Indica se o campo é virtual


	Else
		oStructDet:AddField( ; // Ord. Tipo Desc.
								"TMP_OK" 	, ; // [01] C Nome do Campo
								"00"		, ; // [02] C Ordem
								""			, ; // [03] C Titulo do campo
								""	, 		; // [04] C Descrição do campo
								NIL			, ; // [05] A Array com Help
								"CHECK" 		, ; // [06] C Tipo do campo
								"@!"		, ; // [07] C Picture
								NIL 		, ; // [08] B Bloco de Picture Var
								"" 			, ; // [09] C Consulta F3
								.T. 		, ; // [10] L Indica se o campo é editável
								NIL 		, ; // [11] C Pasta do campo
								NIL 		, ; // [12] C Agrupamento do campo
								NIL 		, ; // [13] A Lista de valores permitido do campo (Combo)
								NIL 		, ; // [14] N Tamanho Máximo da maior opção do combo
								NIL 		, ; // [15] C Inicializador de Browse
								.F. 		, ; // [16] L Indica se o campo é virtual
								NIL 		) 	// [17] C Picture Variável
	EndIf

	//Adiciona os demais campos da tabela
	For nX := 1 to len( aStruHis )
		If SX3->( dbSeek( aStruHis[nX][1] ) )

			If nOpc == 1
				oStructDet:AddField( ; // Ord. Tipo Desc.
										X3Titulo() , ; // [01] C Titulo do campo
										"" 				, ; // [02] C ToolTip do campo
										AllTrim(SX3->X3_CAMPO) , ; // [03] C identificador (ID) do Field
										SX3->X3_TIPO 	, ; // [04] C Tipo do campo
										SX3->X3_TAMANHO 	, ; // [05] N Tamanho do campo
										SX3->X3_DECIMAL 	, ; // [06] N Decimal do campo
										NIL				, ; // [07] B Code-block de validação do campo
										NIL 			, ; // [08] B Code-block de validação When do campoz
										NIL 			, ; // [09] A Lista de valores permitido do campo
										NIL 			, ; // [10] L Indica se o campo tem preenchimento obrigatório
										NIL				, ; // [11] B Code-block de inicializacao do campo
										NIL 			, ; // [12] L Indica se trata de um campo chave
										.T. 			, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
										.F. 			) // [14] L Indica se o campo é virtual


			ElseIf nOpc == 2
				If !Empty(X3CBOX())
					aCBox := Separa(X3CBOX(),";")
				Else
					aCBox := nil
				Endif
				oStructDet:AddField( ; // Ord. Tipo Desc.
										AllTrim(SX3->X3_CAMPO) 	, ; // [01] C Nome do Campo
										StrZero(nX, 2)			, ; // [02] C Ordem
										X3Titulo()	, ; // [03] C Titulo do campo
										X3Titulo()	, ; // [04] C Descrição do campo
										NIL			, ; // [05] A Array com Help
										SX3->X3_TIPO 		, ; // [06] C Tipo do campo
										SX3->X3_PICTURE	, ; // [07] C Picture
										NIL 			, ; // [08] B Bloco de Picture Var
										"" 				, ; // [09] C Consulta F3
										.T. 			, ; // [10] L Indica se o campo é editável
										NIL 			, ; // [11] C Pasta do campo
										NIL 			, ; // [12] C Agrupamento do campo
										aCBox 			, ; // [13] A Lista de valores permitido do campo (Combo)
										NIL 			, ; // [14] N Tamanho Máximo da maior opção do combo
										NIL 			, ; // [15] C Inicializador de Browse
										.F. 			, ; // [16] L Indica se o campo é virtual
										NIL 			) 	// [17] C Picture Variável


			EndIf
		EndIf
	Next

Return

/*/{Protheus.doc} VldMark
Permite a marcação de apenas um item no mark.
@type Static Function
@author Enaldo Cardoso Junior
@since 14/03/2016
@version 12.1.7
/*/

Static Function VldMark( oMdlBase, cCampo, xValueNew, nLine, xValueOld )

Local nLinAtual   := 0
Local lRet        := !Empty(oMdlBase:GetValue("G3R_NUMID"))

	If lRet .And. xValueNew
		nLinAtual   := oMdlBase:GetLine()
		
		If nLinAtual # nLinMark
		
			If nLinMark # 0
				oMdlBase:GoLine( nLinMark )
				oMdlBase:SetValue("TMP_OK", .F. ) // desmarca o item anterior
			EndIf
			
			oMdlBase:GoLine( nLinAtual )  // retorna ao item posicionado antes
			
		EndIf
		
		nLinMark := nLinAtual
	Else
		nLinMark := 0
	EndIf

Return lRet

/*/{Protheus.doc} AddGatilhos
Faz os gatilhos.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function AddGatilhos( oStruct )

	Local aAux := {}

	aAux := FwStruTrigger( 'TMP_XFORND', 'TMP_XLOJAD', '"  "', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XFORND', 'TMP_XLOJAD', 'SA2->A2_LOJA', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XLOJAD', 'TMP_XNOMFO', 'Posicione("SA2",1,xFilial("SA2")+FwFldGet("TMP_XFORND")+FwFldGet("TMP_XLOJAD"),"SA2->A2_NOME","")', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XFORNA', 'TMP_XLOJAA', '"  "', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XFORNA', 'TMP_XLOJAA', 'SA2->A2_LOJA', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XLOJAA', 'TMP_XNOMFA', 'Posicione("SA2",1,xFilial("SA2")+FwFldGet("TMP_XFORNA")+FwFldGet("TMP_XLOJAA"),"SA2->A2_NOME")', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XPOSTD', 'TMP_XNOMPD', 'Posicione("G3M",1,xFilial("G3M")+FwFldGet("TMP_XPOSTD"),"G3M->G3M_DESCR")', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XPOSTA', 'TMP_XNOMPA', 'Posicione("G3M",1,xFilial("G3M")+FwFldGet("TMP_XPOSTA"),"G3M->G3M_DESCR")', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XCLIDE', 'TMP_XCLLJD', '"  "', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XCLIDE', 'TMP_XCLLJD', 'SA1->A1_LOJA', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XCLLJD', 'TMP_XCLNDE', 'Posicione("SA1",1,xFilial("SA1")+FwFldGet("TMP_XCLIDE")+FwFldGet("TMP_XCLLJD"),"SA1->A1_NOME")', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XCLIAT', 'TMP_XCLLJA', '"  "', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XCLIAT', 'TMP_XCLLJA', 'SA1->A1_LOJA', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

	aAux := FwStruTrigger( 'TMP_XCLLJA', 'TMP_XCLINA', 'Posicione("SA1",1,xFilial("SA1")+FwFldGet("TMP_XCLIAT")+FwFldGet("TMP_XCLLJA"),"SA1->A1_NOME")', .F. )
	oStruct:AddTrigger( aAux[1], aAux[2], aAux[3], aAux[4])

Return

/*/{Protheus.doc} AddGroups
Cria os grupos dos campos.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function AddGroups( oStruct )

	oStruct:AddGroup( "GRUPO01", STR0063	, "", 1 )//"Grupo"
	oStruct:AddGroup( "GRUPO02", STR0064	, "", 1 )//"Emissão"
	oStruct:AddGroup( "GRUPO03", STR0065	, "", 1 )//"Fornecedor"	
	oStruct:AddGroup( "GRUPO04", STR0066	, "", 1 )//"Posto"		
	oStruct:AddGroup( "GRUPO05", STR0067	, "", 1 )//"Cliente"		
	oStruct:AddGroup( "GRUPO06", STR0011	, "", 1 )//"Bilhete/Cancelados"
	oStruct:AddGroup( "GRUPO07", STR0062	, "", 1 )//"Operação"
	
	oStruct:SetProperty( "TMP_XGRPPR" , MVC_VIEW_GROUP_NUMBER, "GRUPO01" )
	oStruct:SetProperty( "TMP_XEMIDE" , MVC_VIEW_GROUP_NUMBER, "GRUPO02" )
	oStruct:SetProperty( "TMP_XEMIAT" , MVC_VIEW_GROUP_NUMBER, "GRUPO02" )
	oStruct:SetProperty( "TMP_XFORND" , MVC_VIEW_GROUP_NUMBER, "GRUPO03" )
	oStruct:SetProperty( "TMP_XLOJAD" , MVC_VIEW_GROUP_NUMBER, "GRUPO03" )
	oStruct:SetProperty( "TMP_XNOMFO" , MVC_VIEW_GROUP_NUMBER, "GRUPO03" )
	oStruct:SetProperty( "TMP_XFORNA" , MVC_VIEW_GROUP_NUMBER, "GRUPO03" )
	oStruct:SetProperty( "TMP_XLOJAA" , MVC_VIEW_GROUP_NUMBER, "GRUPO03" )
	oStruct:SetProperty( "TMP_XNOMFA" , MVC_VIEW_GROUP_NUMBER, "GRUPO03" )
	oStruct:SetProperty( "TMP_XPOSTD" , MVC_VIEW_GROUP_NUMBER, "GRUPO04" )
	oStruct:SetProperty( "TMP_XNOMPD" , MVC_VIEW_GROUP_NUMBER, "GRUPO04" )
	oStruct:SetProperty( "TMP_XPOSTA" , MVC_VIEW_GROUP_NUMBER, "GRUPO04" )
	oStruct:SetProperty( "TMP_XNOMPA" , MVC_VIEW_GROUP_NUMBER, "GRUPO04" )
	oStruct:SetProperty( "TMP_XIATAD" , MVC_VIEW_GROUP_NUMBER, "GRUPO04" )
	oStruct:SetProperty( "TMP_XIATAA" , MVC_VIEW_GROUP_NUMBER, "GRUPO04" )
	oStruct:SetProperty( "TMP_XCLIDE" , MVC_VIEW_GROUP_NUMBER, "GRUPO05" )
	oStruct:SetProperty( "TMP_XCLLJD" , MVC_VIEW_GROUP_NUMBER, "GRUPO05" )
	oStruct:SetProperty( "TMP_XCLNDE" , MVC_VIEW_GROUP_NUMBER, "GRUPO05" )
	oStruct:SetProperty( "TMP_XCLIAT" , MVC_VIEW_GROUP_NUMBER, "GRUPO05" )
	oStruct:SetProperty( "TMP_XCLLJA" , MVC_VIEW_GROUP_NUMBER, "GRUPO05" )
	oStruct:SetProperty( "TMP_XCLINA" , MVC_VIEW_GROUP_NUMBER, "GRUPO05" )
	oStruct:SetProperty( "TMP_XCANC"  , MVC_VIEW_GROUP_NUMBER, "GRUPO06" )
	oStruct:SetProperty( "TMP_XDOC"   , MVC_VIEW_GROUP_NUMBER, "GRUPO06" )
	oStruct:SetProperty( "TMP_XREEMB" , MVC_VIEW_GROUP_NUMBER, "GRUPO07" )

Return

/*/{Protheus.doc} TA38AFat
Geração dos itens da fatura.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function TA38AFat(oModelPesq,oMdlPesqResult)

	Local aMdlTUR038 := Tur038Modelo()
	Local oMdlTUR038 := aMdlTUR038[1]
	Local oMdlG6I	 := oMdlTUR038:GetModel("G6IDETAIL")
	Local nX		 := 1
	Local nY		 := 0
	Local aDados	 := {}
	Local cConcil	 := ""
	Local cCodDoc	 := ""
	Local cNumId	 := ""
	Local lMarcou	 := .T.
	Local cItem		 := ""
	Local lSeek		 := ""
	Local cTipoIt	:= ''
	Local cTpFop	 := ''
	Local nValLiq	:= 0
	Local lGerItem	:= FwIsInCallStack("Ta38GIt")

	G9K->( DbSetOrder(1) )
		
	DbSelectArea("G6H")
	DbSetOrder(1)	//G6H_FILIAL+G6H_FATURA+DTOS(G6H_EMISSA)+G6H_FORNEC+G6H_LOJA

	//Efetua geração do item da fatura dentro do modelo.
	If oMdlTUR038:Activate()
	
		For nX := 1 To oModelPesq:GetModel("TMP_DETAIL"):Length()
		
			If lGerItem
				lSeek := oModelPesq:GetModel("TMP_DETAIL"):aDataModel[nX][1][1][1] == .T.  //era para ser oModelPesq:GetModel("TMP_DETAIL"):GetValue( 'TMP_OK' ) ???
				oModelPesq:GetModel("TMP_DETAIL"):GoLine(nX)
			Else
				lSeek := lMarcou
				If lMarcou == .F.
					Exit
				EndIf					
			EndIf
			
			//Se estiver marcado adiciona.
			If lSeek
				IF lGerItem.and. Empty(oMdlTUR038:GetModel("G6HMASTER"):GetValue('G6H_FORNEC')+oMdlTUR038:GetModel("G6HMASTER"):GetValue('G6H_LOJA'))
					oMdlTUR038:GetModel("G6HMASTER"):SetValue('G6H_FORNEC', oModelPesq:GetModel("TMP_DETAIL"):GetValue('G3R_FORREP') )
					oMdlTUR038:GetModel("G6HMASTER"):SetValue('G6H_LOJA', oModelPesq:GetModel("TMP_DETAIL"):GetValue('G3R_LOJREP') )
				Endif
				cItem := Tur038SeqIf()
				If oMdlG6I:AddLine()
					oMdlG6I:LoadValue("G6I_LEGCON",Tur038Leg(oMdlG6I))
					oMdlG6I:SetValue("G6I_FATURA",G6H->G6H_FATURA)
					oMdlG6I:SetValue("G6I_ITEM",cItem)
					
					If oMdlPesqResult:GetValue("G3R_STATUS") == "4"
						cTipoIt := '0'					
						
						oMdlG6I:SetValue("G6I_TARIFA",0)
						oMdlG6I:SetValue("G6I_TAXAS" ,0)
						oMdlG6I:SetValue("G6I_TAXADU",0)
						oMdlG6I:SetValue("G6I_VLRCOM",0)
						oMdlG6I:SetValue("G6I_VLRINC",0)
						oMdlG6I:SetValue("G6I_TXREE" ,0)
						
					Else
						cTipoIt := '1'					
						Do Case
	   						Case oMdlPesqResult:GetValue("G3R_OPERAC") == '1' //Emissão
	   							If oMdlPesqResult:GetValue('G3R_TPDOC') == '5' // ADM
	   							 	cTipoIt := '4' 
	   							ElseIf oMdlPesqResult:GetValue('G3R_TPDOC') == '7' // VMPD
	   							 	cTipoIt := '7' 	
	   							EndIf	       	
	   							 					
	   						Case oMdlPesqResult:GetValue("G3R_OPERAC") == '2' //Reembolso
				    			If oMdlPesqResult:GetValue('G3R_TPDOC') == '6' // ACM
	   							 	cTipoIt := '5' 	
	   							Else
				    				cTipoIt := '3'
				    			EndIf
				    				
				    		Case oMdlPesqResult:GetValue("G3R_OPERAC") == '3' //Reemissão
	   							If oMdlPesqResult:GetValue('G3R_TPDOC') == '7' // VMPD
	   							 	cTipoIt := '7' 	
	   							EndIf	       	
				    
				    	EndCase						
						
						oMdlG6I:SetValue("G6I_TIPOIT",cTipoIt)

						oMdlG6I:SetValue("G6I_TAXAS",oMdlPesqResult:GetValue("G3R_TAXA")+oMdlPesqResult:GetValue("G3R_EXTRAS"))
					
						If oMdlPesqResult:GetValue("G3R_OPERAC") == '2' 
							oMdlG6I:SetValue("G6I_TAXADU",oMdlPesqResult:GetValue("G3R_TAXADU") * -1)
							oMdlG6I:SetValue("G6I_VLRCOM",oMdlPesqResult:GetValue("G3R_VLCOMI") * -1)
							oMdlG6I:SetValue("G6I_VLRINC",oMdlPesqResult:GetValue("G3R_VLINCE") * -1)
							oMdlG6I:SetValue("G6I_TXCCDU", oMdlPesqResult:GetValue("G3R_TXFORN") * -1)						
						Else
							oMdlG6I:SetValue("G6I_TAXADU",oMdlPesqResult:GetValue("G3R_TAXADU"))
							oMdlG6I:SetValue("G6I_VLRCOM",oMdlPesqResult:GetValue("G3R_VLCOMI"))
							oMdlG6I:SetValue("G6I_VLRINC",oMdlPesqResult:GetValue("G3R_VLINCE"))
							oMdlG6I:SetValue("G6I_TXCCDU", oMdlPesqResult:GetValue("G3R_TXFORN"))
						EndIf
						
						
						If cTipoIt == "3"
							oMdlG6I:SetValue("G6I_TXREE",oMdlPesqResult:GetValue("G3R_TXREE"))
						EndIf
						
					EndIf
					
					oMdlG6I:SetValue("G6I_NUMCIA",Tur038Cia(oMdlPesqResult:GetValue("G3R_DOC"),cTipoIt,oMdlPesqResult:GetValue("G3R_FORNEC"),oMdlPesqResult:GetValue("G3R_LOJA"),oMdlPesqResult:GetValue("G3R_FILIAL")))
					If  oMdlPesqResult:GetValue("G3R_TPDOC")=='3'
						oMdlG6I:SetValue("G6I_LOCALI",AllTrim(oMdlPesqResult:GetValue("G3R_DOC")))
					Else
						oMdlG6I:SetValue("G6I_BILHET",AllTrim(oMdlPesqResult:GetValue("G3R_DOC")))
					EndIf	
					oMdlG6I:SetValue("G6I_EMISSA",oMdlPesqResult:GetValue("G3R_EMISS"))
					oMdlG6I:SetValue("G6I_MOEDA",oMdlPesqResult:GetValue("G3R_MOEDA"))
					
					oMdlG6I:SetValue("G6I_SITUAC","1")	//Não Associado
					oMdlG6I:SetValue("G6I_NUMID","")
					oMdlG6I:SetValue("G6I_IDITEM","")
					oMdlG6I:SetValue("G6I_NUMSEQ","")
				
					//Por ultimo para acertar FOP
					oMdlG6I:SetValue("G6I_TARIFA",oMdlPesqResult:GetValue("G3R_TARIFA"))
					
					cTpFop := T38ATpFop( oMdlPesqResult )

					If cTpFop == '1'
						nValLiq := + oMdlG6I:GetValue("G6I_TARIFA") + oMdlG6I:GetValue("G6I_TAXAS") - oMdlG6I:GetValue("G6I_TXREE") - oMdlG6I:GetValue("G6I_VLRCOM") - oMdlG6I:GetValue("G6I_VLRINC")				
					Else
						nValLiq := - oMdlG6I:GetValue("G6I_TAXADU") - oMdlG6I:GetValue("G6I_VLRCOM") - oMdlG6I:GetValue("G6I_VLRINC") + oMdlG6I:GetValue("G6I_TXCCDU")
					EndIf

					//Inverte o Liquido, pois sempre é positivo e a função TA038TpOper inverte a operação Credito / Debito 
					oMdlG6I:SetValue("G6I_VLRLIQ", IIf( nValLiq < 0, nValLiq *-1, nValLiq))
					
					//Como FOP Cartão pode ter valor zero o gatilho não é executado e a FOP fica como Desconhecida, portanto, chama a rotina diretamente
					If nValLiq == 0
						oMdlG6I:LoadValue("G6I_TPFOP", TA038TpFOP() )
					EndIf
					
					oMdlG6I:SetValue('G6I_TPOPER', TA038TpOper() )
					
				EndIf
				
				lMarcou := .F.
				
			EndIf
		
		Next nX
		oMdlG6I:GoLine(1)
	EndIf
	
Return


/*/{Protheus.doc} TA038ACommit
Commit, faz a gravação das associações manuais.
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function TA038ACommit( oModelPesq )
	Local aMdlTUR038 	 :=  Tur038Modelo()
	Local aConcil		 := {}
	Local aManAss		 := {}
	Local aItemG6I		 := {}
	Local oTur038Mdl 	 := aMdlTUR038[1]
	Local oMdlTUR038 	 := Nil
	Local oMdlG6I	 	 := Nil
	Local oMdlPesqResult := oModelPesq:GetModel("TMP_DETAIL")
	Local lRet       	 	:= .T.
	Local lGerItem		:= IsInCallStack("Ta38GIt")
	Local oModelConc		:= nil

	If lGerItem
		TA38AFat(oModelPesq,oMdlPesqResult)
	
	//Associação manual.
	Else
			
		BeginTran()
				
		oModelConc := FwLoadModel( "TURA038D" )
		oModelConc:SetOperation( MODEL_OPERATION_UPDATE )
		oModelConc:Activate()
		
		oMdlG6I := oModelConc:GetModel('G6I_ITENS')

		If oMdlPesqResult:SeekLine( { { 'TMP_OK', .T. } } )
		
			//Pesqisa se já existe uma conciliação aberta para este posto ou cria uma nova
			If T38AddConc( oModelConc, oMdlPesqResult:GetValue('G3R_OPERAC'), oMdlPesqResult:GetValue('G3R_POSTOR'), oMdlPesqResult:GetValue('G3M_NIATA'), '2'  )
				
				If oMdlG6I:SeekLine( { { 'G6I_ITEM', oTur038Mdl:GetValue('G6IDETAIL','G6I_ITEM') } } )

					aAdd( aItemG6I, oMdlG6I:GetValue('G6I_ITEM') )
					
					//Armazena as informações necessárias para a associação manual
					aManAss	:= {}
					aAdd( aManAss, { 	oMdlG6I:GetValue('G6I_ITEM')			,;
					 					oMdlPesqResult:GetValue('G3R_MSFIL')	,;
					 					oMdlPesqResult:GetValue('G3R_NUMID')	,;
					 					oMdlPesqResult:GetValue('G3R_IDITEM')	,;
					 					oMdlPesqResult:GetValue('G3R_NUMSEQ')	 }   ) 	

					lRet := T39IRunAsM( aManAss, oModelConc, oMdlG6I:GetLine() )
				
				EndIf
					
				If aScan( aConcil, {|x|  x == oModelConc:GetValue( 'G6J_ITENS', 'G6J_CONCIL' ) } ) == 0
					aAdd( aConcil, oModelConc:GetValue( 'G6J_ITENS', 'G6J_CONCIL' ) )
				EndIf
				
			Else
				lRet := .F.

			EndIf

		EndIf	
		
		If lRet .And. oModelConc:VldData()
			oModelConc:CommitData()	

			lRet := T38AutAcr( G6H->G6H_FATURA, aItemG6I )
	
			If lRet
				lRet := T38AtuNat( aConcil )
			EndIf	
		Else
			lRet := .F.
		EndIf
		
		
		
		If lRet	
			FwMsgRun(,{|| lRet := T38AtuSt(oModelConc:GetValue('G6H_MASTER','G6H_FATURA')) },,STR0068)	//"Atualizando status"
		Endif
		
		oModelConc:DeActivate()
		oModelConc:Destroy()	
		
		If lRet
			EndTran()
		Else
			DisarmTransaction()
		EndIf	

	EndIf

	FwModelActive( oModelPesq )

Return .T.


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur038SeqIf
Retorna a sequencia de item da fatura

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur038SeqIf()

Local aMdlTUR038 := Tur038Modelo()
Local oMdlTUR038 := aMdlTUR038[1]
Local oMdlG6I	 := oMdlTUR038:GetModel("G6IDETAIL")
Local cSequencia := ""
Local nX		 := 0
	
	oMdlG6I:GoLine(oMdlG6I:Length())
	cSequencia := oMdlG6I:GetValue("G6I_ITEM")	
	
	If ( !Empty(oMdlG6I:GetValue("G6I_TIPOIT")) )
		cSequencia := StrZero(Val(cSequencia)+1,6)
	Endif	

Return(cSequencia)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tur038Cia
Busca código da cia aérea

@since		10/06/2015
@version	P12
/*/
//------------------------------------------------------------------------------
Static Function Tur038Cia(cCodDoc,cTipoIt,cFoncec,cFornLoja,cFilDR)

Local cCodCia := ""
Local cQuery		:= GetNextAlias()
Local cQuery1   	:= GetNextAlias()
Local cQuery2   	:= GetNextAlias()

	If	cTipoIt == "3"	//Reembolso
	
		//Busca na G3Q - Item de venda, qual a cia aérea do documento origem.
		BeginSql Alias cQuery1
	
			SELECT G3Q_DOCORI FROM %Table:G3Q% G3Q
				WHERE G3Q_FILIAL = %Exp:cFilDR%
					AND G3Q_OPERAC = '2' 
					AND G3Q_DOC = %Exp:cCodDoc%
					AND G3Q.%NotDel%
		EndSql
	
	cCodDoc := (cQuery1)->G3Q_DOCORI
	(cQuery1)->(dbCloseArea())
	
	EndIf

	//Busca a maior sequencia do item da fatura
	BeginSql Alias cQuery2
		
		SELECT G3T_ABCIA FROM %Table:G3R% G3R
			INNER JOIN %Table:G3T% G3T ON
				G3R.G3R_FILIAL = G3T.G3T_FILIAL
					AND G3R.G3R_NUMID = G3T.G3T_NUMID
					AND G3R.G3R_IDITEM = G3T.G3T_IDITEM
					AND G3R.G3R_NUMSEQ = G3T.G3T_NUMSEQ
					AND G3R.D_E_L_E_T_=''
		WHERE 
			G3R_DOC = %Exp:cCodDoc% 
			AND G3R_FORNEC = %Exp:cFoncec% 
			AND G3R_LOJA = %Exp:cFornLoja% 
			AND G3R.%NotDel%
		
	EndSql

	cCodCia := (cQuery2)->G3T_ABCIA
	(cQuery2)->(dbCloseArea())

Return (cCodCia)

/*/{Protheus.doc} TA038MaxSq
Função para retornar a próxima sequência de um documento de reserva
@type function
@author Anderson Toledo
@since 15/03/2016
@version 1.0
@param oModel, objeto, Objeto do ModelDef instanciado
/*/
Function TA038MaxSq( oModel )
	Local aLines		:= FwSaveRows()
	Local cSeq 		:= ""
	Local cIdItem	:= ""
	Local cTmpAlias	:= GetNextAlias()
	Local nX			:= 1
	Local oModelG3Q	:= oModel:GetModel( "G3Q_ITENS" )
	
	//a consulta ao banco de dados serve para garantir que nenhum outro usuário gerou uma nova sequência em outra conciliação para o mesmo item de venda
	BeginSql Alias cTmpAlias
		SELECT MAX(G3Q_NUMSEQ) G3Q_NUMSEQ, MAX(G3Q_IDITEM) G3Q_IDITEM
			FROM %Table:G3Q%
			WHERE G3Q_FILIAL = %xFilial:G3Q%
				AND G3Q_NUMID =  %Exp:oModelG3Q:GetValue( "G3Q_NUMID" )%
				AND G3Q_IDITEM = %Exp:oModelG3Q:GetValue( "G3Q_IDITEM" )%
				AND %notDel%
				
	EndSql
	
	cSeqG3Q := ( cTmpAlias )->G3Q_NUMSEQ
	cIdItem	:= ( cTmpAlias )->G3Q_IDITEM
	
	//Verifica na conciliação atual se não houve novas sequências ainda não comitadas
	For nX := 1 to oModelG3q:Length()
		oModelG3q:GoLine( nX )
		
		If oModelG3Q:GetValue( "G3Q_IDITEM" ) == cIdItem .And. oModelG3q:GetValue( "G3Q_NUMSEQ" ) > cSeqG3Q
			cSeqG3Q := oModelG3q:GetValue( "G3Q_NUMSEQ" )
		EndIf
	Next
	
	FwRestRows( aLines )
	
Return Soma1( cSeqG3Q )


/*/{Protheus.doc} TA038ADestroy
Destroi os objetos.
@author Enaldo Cardoso Junior
@since 12/02/2015
@version 1.0
/*/
Function TA038ADestroy()

	//Verifica se o objeto FwTemporaryTable está instanciado
	If ValType( oTblHeader ) == "O"
		oTblHeader:Delete()
		FreeObj( oTblHeader )
	EndIf
	
	//Verifica se o objeto FwTemporaryTable está instanciado
	If ValType( oTblDetail ) == "O"
		oTblDetail:Delete()
		FreeObj( oTblDetail )
	EndIf
	
Return .T.


/*/{Protheus.doc} T38Arr2Str
Serializa um vetor para utilizar como busca no load filter
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
@param aValues, array, vetor com os tipos que serão filtrados
/*/
Static Function T38Arr2Str( aValues )
	Local cRet := ""
	Local nX		:= 0
	
	For nX := 1 to len(aValues)
		If nX > 1
			cRet += ','	
		EndIf
		
		cRet += cValToChar( aValues[nX] )
		
	Next
	
Return cRet

/*/{Protheus.doc} T38AtuNat
Função para atualização das naturezas da conciliação
@type function
@author Anderson Toledo
@since 14/09/2016
@version 1.0
/*/
Function T38AtuNat( aConcil )
	Local lExistFunc	:= Findfunction('U_TURNAT')
	Local lRet			:= .T.
	Local nX			:= 0
	Local nY			:= 0
	Local oModel 		:= FwLoadModel( 'TURA039MDL' )
	Local oModelG6I 	:= nil

	oModel:SetOperation( MODEL_OPERATION_UPDATE  )
	oModel:GetModel( 'G6I_ITENS' ):SetLoadFilter( { { 'G6I_SITUAC', "'5'", MVC_LOADFILTER_EQUAL } } )

	G6J->( dbSetOrder(1) )
	For nX := 1 to len( aConcil )
		G6J->( dbSeek( xFilial( 'G6J' ) + aConcil[nX] ) )

		oModel:Activate()
		oModelG6I := oModel:GetModel( 'G6I_ITENS' )

		For nY := 1 to oModelG6I:Length()
			oModelG6I:GoLine( nY )

			If oModelG6I:GetValue( 'G6I_SITUAC' ) == '5'
				//Realiza o ajuste dos acordos de fornecedor
				T38CAtuAco( oModel )

				If lExistFunc
					TA038AtNat( oModel )
				EndIf

				oModelG6I:LoadValue( 'G6I_SITUAC', '2' ) //Documento Associado

			EndIf

		Next

		If oModel:VldData()
			oModel:CommitData()
		Else
			JurShowErro( oModel:GetErrorMessage())
			lRet := .F.
		EndIf

		oModel:DeActivate()

	Next

	oModel:Destroy()

Return lRet


Static Function T38ATpFop( oModel )
	Local cAlias 	:= GetNextAlias()
	Local cRet		:= ''

	BeginSql Alias cAlias
		SELECT G9K_TPFOP, G9K_MODO
			FROM %Table:G9K% G9K
			WHERE G9K_NUMID = %Exp:oModel:GetValue( 'G3R_NUMID' )%
				AND G9K_IDITEM = %Exp:oModel:GetValue( 'G3R_IDITEM' )%
				AND G9K_NUMSEQ = %Exp:oModel:GetValue( 'G3R_NUMSEQ' )%
				AND G9K_CLIFOR = '2'
				AND G9K_TPFOP IN ( '1', '3' )
				AND G9K_FILIAL = %Exp:oModel:GetValue( 'G3R_FILIAL' )%
				AND G9K_VLPERC <> 0
				AND G9K.%notDel%
			ORDER BY G9K_TPFOP
	EndSql

	If (cAlias)->( !EOF() )
		If ( cAlias )->G9K_TPFOP == '1' .And. ( cAlias )->G9K_MODO == '4' //Cartão Agência
			cRet := '3'
		Else
			cRet := ( cAlias )->G9K_TPFOP
		EndIf
	EndIf

	( cAlias )->( dbCloseArea() )

Return cRet

Static Function TA038AMark(oView)
Local oModel		:= oView:GetModel()
Local oMdlDetail	:= oView:GetModel("TMP_DETAIL")
Local nX			:= 0
Local lOk			:= .T.

If FwAlertYesNo(STR0054,STR0055)//"Deseja marcar/desmarcar todos?"##"Marcar/Desmarcar"
		
	For nX := 1 to oMdlDetail:Length()
		oMdlDetail:GoLine( nX )
		If nX == 1
			lOk := If(oMdlDetail:GetValue( 'TMP_OK'),.F.,.T.)
		Endif
				
		oMdlDetail:SetValue( 'TMP_OK', lOk )
	
	Next
	
EndIf
oMdlDetail:GoLine( 1 )

Return

Static Function T38DscCpo( xValue, cField )
	Local aValues 	:= IIF( ValType(xValue) == "A", xValue, { xValue } )
	Local aVlrCBox	:= {}
	Local aTmpVlr	:= {}
	Local cRet		:= ""
	Local lRet		:= .T.	
	Local nX		:= 0
	
	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek( cField ) )
		If !Empty( X3CBox() )
			aTmpVlr := StrTokArr( X3CBox(), ";" )
			
			For nX := 1 to len( aTmpVlr )
				aAdd( aVlrCBox, StrTokArr( aTmpVlr[nX], "=" ) )
			Next
			
			For nX := 1 to len( aValues )
				If nX > 1
					cRet += ','
				EndIf
				
				nPos := aScan( aVlrCBox, {|x| x[1] == aValues[nX] } )

				If nPos > 0
					cRet += aVlrCBox[nPos][1] + '=' + aVlrCBox[nPos][2] 
				Else
					cRet += aValues[nX]
				EndIf
			Next
		Else
			lRet := .F.
		EndIf
		
	Else
		lRet := .F.
		
	EndIf

	If !lRet
		cRet := T38Arr2Str( aValues )
	EndIf

Return cRet

Function T38ALoadCab( oField )
	Local aLoad := FWLoadByAlias(oField, oTblHeader:GetAlias(), oTblHeader:GetRealName())

Return aLoad

Function T38ALoadGrid( oGrid )
	Local aLoad := FWLoadByAlias(oGrid, oTblDetail:GetAlias(), oTblDetail:GetRealName(),,.F.)

Return aLoad

Static Function cExpFil(cTabela)
	Local cCompE		:= FWModeAccess(cTabela,1)
	Local cCompU		:= FWModeAccess(cTabela,2)
	Local cCompF		:= FWModeAccess(cTabela,3)
	Local nTam			:= FWSizeFilial()
	Local cRet			:= '%%'
	
	If cCompE=='C' //Empresa Compartilhada
		nTam -= Len(FWSM0Layout(,1)) 
	EndIf
	
	If cCompU=='C' //Unidade Compartilhada
		nTam -= Len(FWSM0Layout(,2))
	EndIf
	
	If cCompF=='C' //Filial Compartilhada
		nTam -= Len(FWSM0Layout(,3))
	EndIf

Return nTam


