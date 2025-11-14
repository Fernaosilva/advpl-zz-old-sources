#Include 'Protheus.ch'
#Include 'PLSRDIP.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt09L 		:= TFont():New("MS LineDraw Regular",09,09,,.F., , , , .T., .F.)
STATIC oFnt09T 		:= TFont():New("MS LineDraw Regular",09,09,,.T., , , , .T., .F.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .T., .F.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .T., .F.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.T., , , , .T., .F.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.F., , , , .T., .F.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.T., , , , .T., .F.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRBCCC

Relatório do Quadro Conta Corrente Cooperado

@author timoteo.bega
@since 20/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRBCCC(lTodosQuadros)
	Local cCadastro         := "DIOPS - Conta Corrente Cooperado"
	Local aResult           := {}
	Default lTodosQuadros   := .F.

	If !lTodosQuadros
		Private cPerg       := "DIOPSINT"
		Private cTitulo     := cCadastro
		Private oReport     := Nil
		Private cFileName   := "DIOPS_ConCorCoo_"+CriaTrab(Nil,.F.)
		Private nPagina     := 0// Já declarada Private na chamada de todos os quadros

		Pergunte(cPerg,.F.)

		oReport := FWMSPrinter():New(cFileName,IMP_PDF,.F.,Nil,.T.,Nil,@oReport,Nil,Nil,.F.,.F.,.T.)
		oReport:setDevice(IMP_PDF)
		oReport:setResolution(72)
		oReport:SetLandscape()
		oReport:SetPaperSize(9)
		oReport:setMargin(10,10,10,10)
		oReport:Setup()  //Tela de configurações

	Else
		nPagina	:= 0	// Já declarada Private na chamada de todos os quadros, necessário resetar a cada quadro
	EndIf

	Processa( {|| aResult := PLSDCCC() }, "DIOPS - Conta Corrente Cooperado")

    // Se não há dados a apresentar
	If !aResult[1]
		MsgAlert('Não há dados a apresentar referente a Conta Corrente Cooperado')
		Return
	EndIf

	cTitulo := "CONTA CORRENTE COOPERADO"
	PlsRDCab(cTitulo)// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

	lRet := PRINTCCC(aResult[2]) //Recebe Resultado da Query e Monta Relatório

	If !lTodosQuadros .and. lRet
		oReport:EndPage()
		oReport:Print()
	EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PRINTCCC

Impressão do Quadro Conta Corrente Cooperado

@author timoteo.bega
@since 20/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function PRINTCCC(aValores)
	Local lRet		:= .T.
	Local nIndLin	:= 0
	Local nIndCol	:= 0
	Local aColuna   := {{20,55},{55,160},{160,210},{210,260},{260,320},{320,380},{380,440},{440,500},{500,560},{560,620},{620,680},{680,740},{740,805}}//Posições das Colunas
	Local nVlrFin	:= 0
	Local nVlrPag	:= 0
	Local nSldIni	:= 0
	Local nVlPgTr	:= 0
	Local nAtuMon	:= 0
	Local nSldFin	:= 0
	
	CabecItens()

    //Impressão das linhas de valores
	Li := 150
	Lf := 170

	For nIndLin := 1 TO Len(aValores)

		aAux := aValores[nIndLin]
		nVlrFin	+= aValores[nIndLin,6]//Valor Total Financiado 
		nVlrPag	+= aValores[nIndLin,7]//Valor Total Pago
		nSldIni	+= aValores[nIndLin,8]//Saldo Início Trimestre
		nVlPgTr	+= aValores[nIndLin,10]//Valor Pago no Trimestre
		nAtuMon	+= aValores[nIndLin,12]//Atualização Monetária
		nSldFin	+= aValores[nIndLin,13]//Saldo Final Trimestre

		For nIndCol := 1 TO Len(aAux)

			If nIndCol >= 1 .And. nIndCol <= 4//Ajusta Tipo, Denominação, Periodo de Competência, Data de Adesão Refis
				nTam := 2
			ElseIf nIndCol == 5 .Or. nIndCol == 9 .Or. nIndCol == 11//Centraliza Valor Total Financiado, Qtde Parcela Devida e Qtde Parcela Paga
				nTam := 30
				cTexto := " "
			Else
				nTam := 0//Valores numéricos não ajusta
			EndIf
		
			cTexto := GetTexto(aValores[nIndLin,nIndCol])
			oReport:box(Li,aColuna[nIndCol,1],Lf,aColuna[nIndCol,2])
			oReport:Say(Li+10,aColuna[nIndCol,1]+nTam,cTexto, oFnt09L)//Alterar a Posicao no acolunas
		
		Next nIndCol

		Li += 20
		Lf += 20
		
		If Li >= 580//Quebra de Pagina

			oReport:EndPage()
			PlsRDCab(cTitulo)
			CabecItens()
			Li := 150
			Lf := 170

		EndIf

	Next nIndLin

	//Totais
	For nIndCol := 1 TO Len(aAux)

		If nIndCol == 6
			cTexto := GetTexto(nVlrFin)
		ElseIf nIndCol == 7
			cTexto := GetTexto(nVlrPag)
		ElseIf nIndCol == 8
			cTexto := GetTexto(nSldIni)
		ElseIf nIndCol == 10
			cTexto := GetTexto(nVlPgTr)
		ElseIf nIndCol == 12
			cTexto := GetTexto(nAtuMon)
		ElseIf nIndCol == 13
			cTexto := GetTexto(nSldFin)
		Else
			cTexto := ""
		EndIf

		If !Empty(cTexto)
			oReport:box(Li,aColuna[nIndCol,1],Lf,aColuna[nIndCol,2])
			oReport:Say(Li+10,aColuna[nIndCol,1],cTexto, oFnt09T)
		EndIf
		
	Next nIndCol
	
	//Conta Contabil - Descricao da conta
	Li += 40
	Lf += 40
	aConta := RetConta()

	oReport:box(Li, 20, Lf, 805)
	oReport:Say(Li+15, 22, "Conta Contábil: " + aConta[1] + " - " + aConta[2] + " - Saldo Final: ", oFnt09T)
	oReport:Say(Li+15, 400, GetTexto(aConta[3]) , oFnt09T)
	
	//Saldo Final do Trimestre
	Li += 20
	Lf += 20

	oReport:box(Li, 20, Lf, 805)
	oReport:Say(Li+15, 22, "Saldo Final do Trimestre Acumulado: ", oFnt09T)
	oReport:Say(Li+15, 400, GetTexto(nSldFin), oFnt09T)

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetTexto

Retorna o texto formatado a ser impresso na célula do relatório

@author timoteo.bega
@since 21/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function GetTexto(cTexto)
	Default cTexto	:= ""

	If ValType( cTexto ) == "C"
		cTexto := AllTrim(cTexto)
	ElseIf ValType( cTexto ) == "N"
		cTexto := PADL(Transform(cTexto,Moeda),14)
	ElseIf ValType( cTexto ) == "D"
		cTexto := AllTrim(DTOS(cTexto))
		cTexto := Subs(cTexto,7,2) +"/"+ Subs(cTexto,5,2) +"/"+ Subs(cTexto,1,4)
	Else
		cTexto := "undefined"
	EndIf

Return cTexto

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSDCCC

Dados para o Relatório do Quadro Conta Corrente Cooperado

@author timoteo.bega
@since 20/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function PLSDCCC()
	Local nCount	:= 0
	Local cSql 		:= ""
	Local lRet 		:= .T.
	Local aRetCCC	:= 	{}

	cSql := "SELECT BUW_TIPO, BUW_DENOMI, BUW_DTCOMP, BUW_DTREFI, BUW_NUMPAR, BUW_VLRFIN, BUW_VLRPAG, BUW_SLDINI, BUW_QTPAIN, BUW_VLPGTR, BUW_QTPAPG, BUW_ATUMON, BUW_SLDFIN "
	cSql += "FROM " + RetSqlName("BUW") + " WHERE BUW_FILIAL = '" + xFilial("BUW") + "' "
	cSql += " AND BUW_CODOPE = '" + B3D->B3D_CODOPE + "' "
	cSql += " AND BUW_CODOBR = '" + B3D->B3D_CDOBRI + "' "
	cSql += " AND BUW_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += " AND BUW_ANOCMP = '" + B3D->B3D_ANO + "' "
	cSql += " AND D_E_L_E_T_ = ' ' "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCCC",.F.,.T.)

	If !TRBCCC->(Eof())

		Do While !TRBCCC->(Eof())

			nCount++

            aAdd(aRetCCC, {TRBCCC->BUW_TIPO,TRBCCC->BUW_DENOMI,STOD(TRBCCC->BUW_DTCOMP),STOD(TRBCCC->BUW_DTREFI),Str(TRBCCC->BUW_NUMPAR),;
				TRBCCC->BUW_VLRFIN,TRBCCC->BUW_VLRPAG,TRBCCC->BUW_SLDINI,Str(TRBCCC->BUW_QTPAIN),TRBCCC->BUW_VLPGTR,;
				Str(TRBCCC->BUW_QTPAPG),TRBCCC->BUW_ATUMON,TRBCCC->BUW_SLDFIN} )

			TRBCCC->(DbSkip())

		EndDo

	EndIf

	TRBCCC->(DbCloseArea())
	
Return( { nCount>0 , aRetCCC } )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} RetConta

Função que retorna a conta e a descrição a ser impressa no relatorio

@author timoteo.bega
@since 22/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function RetConta()
	Local cSql := ""
	Local aConta := {"1319","Provisão para Ações Tributárias",0}

	cSql := "SELECT B8A_SALFIN FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL = '" + xFilial("B8A") + "' AND B8A_CODOPE = '" + B3D->B3D_CODOPE + "' AND B8A_CODOBR = '" + B3D->B3D_CDOBRI + "' AND B8A_CDCOMP = '" + B3D->B3D_CODIGO + "' "
	cSql += "AND B8A_ANOCMP = '" + B3D->B3D_ANO + "' AND B8A_CONTA = '" + aConta[1] + "' AND D_E_L_E_T_ = ' ' "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"RETCON",.F.,.T.)

	If !RETCON->(Eof())
		aConta[3] := RETCON->B8A_SALFIN
	EndIf

	RETCON->(DbCloseArea())

Return aConta

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CabecItens

Função escreve o cabeçalho dos itens

@author timoteo.bega
@since 22/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function CabecItens()
	Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro

	//Cabeçalho dos itens
	oReport:box(100, 20, 135, 55)
	oReport:Say(120, 25, "Tipo", oFnt09C)

    oReport:box(100, 55, 135, 160)
	oReport:Say(120, 60, "Denominação", oFnt09C)

    oReport:box(100, 160, 135, 210)
	oReport:Say(110, 165, "Período de", oFnt09C)
	oReport:Say(120, 165, "Competência", oFnt09C)

    oReport:box(100, 210, 135, 260)
	oReport:Say(110, 215, "Data Adesão", oFnt09C)
	oReport:Say(120, 215, "Refis", oFnt09C)

    oReport:box(100, 260, 135, 320)
	oReport:Say(110, 265, "Número", oFnt09C)
	oReport:Say(120, 265, "Total de", oFnt09C)
	oReport:Say(130, 265, "Parcelas", oFnt09C)

    oReport:box(100, 320, 135, 380)
	oReport:Say(110, 325, "Valor", oFnt09C)
	oReport:Say(120, 325, "Total", oFnt09C)
	oReport:Say(130, 325, "Financiado", oFnt09C)

    oReport:box(100, 380, 135, 440)
	oReport:Say(110, 385, "Valor", oFnt09C)
	oReport:Say(120, 385, "Total", oFnt09C)
	oReport:Say(130, 385, "Pago", oFnt09C)

    oReport:box(100, 440, 135, 500)
	oReport:Say(110, 445, "Saldo", oFnt09C)
	oReport:Say(120, 445, "Início", oFnt09C)
	oReport:Say(130, 445, "Trimestre", oFnt09C)

    oReport:box(100, 500, 135, 560)
	oReport:Say(110, 505, "Qtde Parcelas", oFnt09C)
	oReport:Say(120, 505, "Devidas", oFnt09C)
	oReport:Say(130, 505, "Início Trimestre", oFnt09C)

    oReport:box(100, 560, 135, 620)
	oReport:Say(110, 565, "Valor", oFnt09C)
	oReport:Say(120, 565, "Pago no", oFnt09C)
	oReport:Say(130, 565, "Trimestre", oFnt09C)

    oReport:box(100, 620, 135, 680)
	oReport:Say(110, 625, "Qtde Parcelas", oFnt09C)
	oReport:Say(120, 625, "Pagas no", oFnt09C)
	oReport:Say(130, 625, "Trimestre", oFnt09C)

    oReport:box(100, 680, 135, 740)
	oReport:Say(110, 685, "Atualização", oFnt09C)
	oReport:Say(120, 685, "Monetária", oFnt09C)

    oReport:box(100, 740, 135, 805)
	oReport:Say(110, 745, "Saldo Final", oFnt09C)
	oReport:Say(120, 745, "Trimestre", oFnt09C)

	//Box cinza oReport:box(100, 20, 135, 80)
	oReport:box(135, 20, 150, 805)
	oReport:Fillrect({136, 21, 149, 804}, oBrush1)

Return