#Include "Protheus.ch"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFGS3O

Rotina de geração do registro CR=30 da GIA-SP - DIPAM-B

@Param cCNAE		->	CNAE da Filial que de geração
		cCNPJ   	->	Cnpj da Filial que de geração
		cInscEst  	->	Inscrição Estadual da Filial que de geração
		aWizard	->	Array com as informacoes da Wizard
		cFilSel	->	Filiais selecionadas para o processamento
		cJobAux	->	Responsável pelo controle de término do Bloco - Multi Thread

@Author Paulo V.B. Santana
@Since 17/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------
Function TAFGS30( aWizard, cFilSel, cJobAux, cInscEst, cCNPJ, cCNAE )
Local oError		:=	ErrorBlock( { |Obj| Alert( "Mensagem de Erro: " + Chr( 10 )+ Obj:Description ) } )
Local cREG 		:= "CR30" + cInscEst
Local cStrTxt 	:= ""
Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
Local nHandle    := MsFCreate( cTxtSys )
Local cAnoMesRef := Alltrim(aWizard[1][11]) + Alltrim(aWizard[1][9])
Local nValor		:= 0
Local cAliasQry   := GetNextAlias()
Local cCodmun		:= ""
Local cCodmun2    := ""
Local nQtd30      := 0
Local lFound     := .T.
Local cCodDip    := ""

//Tratamento para exibição de mensagem para o usuário final, caso ocorra erro durante o processamento
Begin Sequence

QryCR30(cAnoMesRef,cFilSel,cAliasQry)

While ( cAliasQry )->( !Eof() )
	nQtd30++
	If( cAliasQry )->C20_INDOPE == '1'
		cCodmun := ( cAliasQry )->C07_MUNGIA
		cCodmun2:= ( cAliasQry )->C07_MUNGIA
	Else
		cCodmun := Substr(Posicione('SM0',1,SM0->M0_CODIGO + cFilAnt,"M0_CODMUN"),3)
		cCodmun := Posicione("C07",1,xFilial("C07")+'000027' + cCodmun, "C07_MUNGIA")
		cCodmun2:= cCodMun
	Endif	
	
	cCodDip:= ( cAliasQry )->CW5_CODIGO
	
	While Alltrim(cCodmun2) == Alltrim(cCodmun) .And. cCodDip == ( cAliasQry )->CW5_CODIGO .And. ( cAliasQry )->( !Eof() )
		nValor+= ( cAliasQry )->BASE + ( cAliasQry )->ISENCAO + ( cAliasQry )->OUTROS
		( cAliasQry )->( dbSkip() )
		if ( cAliasQry )->( !Eof() )
			If( cAliasQry )->C20_INDOPE == '1'
				cCodmun2:= ( cAliasQry )->C07_MUNGIA
			Else
				cCodmun2:= Substr(Posicione('SM0',1,SM0->M0_CODIGO + cFilAnt,"M0_CODMUN"),3)
				cCodmun2 := Posicione("C07",1,xFilial("C07")+'000027' + cCodmun2, "C07_MUNGIA")
			Endif
		Endif	
	End
		
	cStrTxt:= "30"
	cStrTxt+= cCodDip						   						         // CódDIP
	cStrTxt+= padl(IIF(Left(cCodDip,1)=='3','00000',alltrim(cCodmun)),5,"0")  // Município
	cStrTxt+= xConvGIA(nValor,15)		   						         // Valor
	cStrTxt+= CRLF

	WrtStrTxt( nHandle, cStrTxt )
	
End

( cAliasQry )->( dbCloseArea())

cStrTxt:= "QTD" + STRZERO(nQtd30,4)
WrtStrTxt( nHandle, cStrTxt )

GerTxtGIA( nHandle, cTXTSys, cReg )

Recover
	lFound := .F.

End Sequence

//Tratamento para ocorrência de erros durante o processamento
ErrorBlock( oError )

If !lFound
	//Status 9 - Indica ocorrência de erro no processamento
	PutGlbValue( cJobAux , "9" )
	GlbUnlock()

Else
	//Status 1 - Indica que o bloco foi encerrado corretamente para processamento Multi Thread
	PutGlbValue( cJobAux , "1" )
	GlbUnlock()

EndIf

Return()


//---------------------------------------------------------------------
/*/{Protheus.doc} QueryCR30

Efetua query que busca os registros referentes ao DIPAM-B

@Param canoMEsRef-> Ano e mes referencia 
		cFilSel -> Filial selecionada

@Author Paulo V.B. Santana
@Since 17/04/2015
@Version 1.0
/*/
//---------------------------------------------------------------------

Static Function QryCR30(cAnoMesRef,cFilSel,cAliasQry)
Local cSelect   := ""
Local cWhere    := ""
Local cFrom     := ""
Local cGroupBy  := ""
Local cOrdeBy   := ""
Local cDtiniRef := dtos(Lastday(stod(cAnoMesRef+'01'),1))
Local cDtFimRef := dtos(Lastday(stod(cAnoMesRef+'01'),0))

cSelect := "CW5.CW5_CODIGO,C07.C07_MUNGIA,SUM(C2F.C2F_BASE)BASE, SUM(C2F.C2F_VLISEN)ISENCAO,SUM(C2F.C2F_VLOUTR)OUTROS, C20.C20_INDOPE "

cFrom := RetSqlName("C2F")+ " C2F "
cFrom += "INNER JOIN " + RetSqlName("C20") + " C20 ON C2F.C2F_FILIAL = C20.C20_FILIAL AND C2F.C2F_CHVNF = C20.C20_CHVNF AND C20.D_E_L_E_T_='' "
cFrom += "LEFT JOIN " + RetSqlName("C1H") + " C1H ON C20.C20_FILIAL = C1H.C1H_FILIAL AND C20.C20_CODPAR = C1H.C1H_ID AND C1H.D_E_L_E_T_='' "
cFrom += "LEFT JOIN " + RetSqlName("C07") + " C07 ON C1H.C1H_CODMUN = C07.C07_ID AND C07.D_E_L_E_T_ = '' "
cFrom += "LEFT  JOIN " + RetSqlName("CZQ") + " CZQ ON C2F.C2F_CFOP = CZQ.CZQ_IDCFOP AND CZQ.D_E_L_E_T_ = '' "
cFrom += "INNER JOIN " + RetSqlName("CW5") + " CW5 ON CZQ.CZQ_ID = CW5.CW5_ID AND CW5.D_E_L_E_T_ = '' "

cWhere := " C2F.C2F_FILIAL = '" + xFilial("C2F") + "' AND ( C20.C20_INDOPE = '1' AND C1H.C1H_UF ='000027' OR C20.C20_INDOPE='0') AND C20.C20_DTDOC >='"+cDtiniRef+"' AND C20.C20_DTDOC <='" + cDtFimRef + "' AND C2F.D_E_L_E_T_='' "

cGroupBy := " CW5.CW5_CODIGO, C07.C07_MUNGIA, C20.C20_INDOPE "
cOrderBy := " CW5.CW5_CODIGO, C07.C07_MUNGIA, C20.C20_INDOPE "

cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"
cGroupBy := "%" + cGroupBy + "%"
cOrderBy := "%" + cOrderBy + "%"

BeginSql Alias cAliasQry
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%EXP:cWhere%
	GROUP BY	
		%Exp:cGroupBy%
	ORDER BY
		%Exp:cOrderBy%
EndSql

Return