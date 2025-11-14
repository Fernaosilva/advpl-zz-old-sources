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

	cCodDip:= SUBSTR(( cAliasQry )->LF0_CODIGO,8,2) 	

	cCodmun := Alltrim(( cAliasQry )->C07_MUNGIA)
						
	cCodmun2:= cCodmun
	
	While Alltrim(cCodmun2) == Alltrim(cCodmun) .And. cCodDip == SUBSTR(( cAliasQry )->LF0_CODIGO,8,2) .And. ( cAliasQry )->( !Eof() )

		If Substr(Alltrim(( cAliasQry )->LF0_CODIGO),8,1) == '3' .Or. (cCodmun == Alltrim(( cAliasQry )->C07_MUNGIA))   
			nValor+= ( cAliasQry )->BASE + ( cAliasQry )->ISENCAO + ( cAliasQry )->OUTROS
		Else
			nValor:= ( cAliasQry )->BASE + ( cAliasQry )->ISENCAO + ( cAliasQry )->OUTROS
		Endif
		
		( cAliasQry )->( dbSkip() )
		
	Enddo 	
	
	cStrTxt:= "30"
	cStrTxt+= cCodDip						   						         			// CódDIP
	cStrTxt+= padl(IIF(Left(cCodDip,1)=='3','00000',alltrim(cCodmun)),5,"0") 	// Município
	cStrTxt+= xConvGIA(nValor,15)		   						         			// Valor
	cStrTxt+= CRLF

	WrtStrTxt( nHandle, cStrTxt )
	
	if 	cCodDip <> SUBSTR(( cAliasQry )->LF0_CODIGO,8,2)
		nValor :=0
	Endif
	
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

Efetua query que busca os registros referentes ao A PERG-B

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
Local cDtiniRef := dtos(Firstday(stod(cAnoMesRef+'01'),1))
Local cDtFimRef := dtos(Lastday(stod(cAnoMesRef+'01'),0))


cSelect := "LF0.LF0_CODIGO, "
cSelect += "C2F.C2F_CODTRI, "
cSelect += "C07.C07_MUNGIA, "
cSelect += "SUM(C2F.C2F_BASE)BASE, "
cSelect += "SUM(C2F.C2F_VLISEN)ISENCAO, "
cSelect += "SUM(C2F.C2F_VLOUTR)OUTROS, "
cSelect += "C20.C20_INDOPE "

cFrom := RetSqlName("C2F") + " C2F "
cFrom += "INNER JOIN " + RetSqlName("C20") + " C20 ON C20.C20_FILIAL = C2F.C2F_FILIAL AND C2F.C2F_CHVNF = C20.C20_CHVNF AND C20.C20_DTES >='" + cDtiniRef + "' AND C20.C20_DTES <='" + cDtFimRef + "'	"
cFrom += "AND C20.C20_CODSIT NOT IN ('000003','000004','000005','000006') AND C20.D_E_L_E_T_ <> '*' "
cFrom += "INNER JOIN " + RetSqlName("C30") + " C30 ON C20.C20_FILIAL = C30.C30_FILIAL           AND C20.C20_CHVNF 	= C30.C30_CHVNF    AND C30.C30_CODIPA <> ''  AND C30.D_E_L_E_T_ <> '*' "
cFrom += "INNER JOIN " + RetSqlName("LF0") + " LF0 ON LF0.LF0_FILIAL = '" + xFilial("LF0") + "' AND LF0.LF0_ID    	= C30.C30_CODIPA   AND LF0.D_E_L_E_T_ <> '*' "
cFrom += "INNER JOIN " + RetSqlName("C1H") + " C1H ON C1H.C1H_FILIAL = '" + xFilial("C1H") + "' AND C1H.C1H_ID    	= C20.C20_CODPAR   AND C1H.D_E_L_E_T_ <> '*' AND C1H.C1H_UF = '000027' " 
cFrom += "INNER JOIN " + RetSqlName("C07") + " C07 ON C07.C07_FILIAL = '" + xFilial("C07") + "' AND C1H.C1H_CODMUN 	= C07.C07_ID       AND C07.C07_MUNGIA <> ''  AND C07.D_E_L_E_T_ <> '*' "

cWhere := "C2F.C2F_FILIAL = '" + xFilial("C2F") + "' AND C2F.C2F_CODTRI IN ('000002','000003','000017') "
cWhere += "AND C2F.D_E_L_E_T_ <> '*' "

cGroupBy := "LF0.LF0_CODIGO, C2F.C2F_CODTRI, C07.C07_MUNGIA, C20.C20_INDOPE "
cOrderBy := "LF0.LF0_CODIGO, C2F.C2F_CODTRI, C07.C07_MUNGIA, C20.C20_INDOPE "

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