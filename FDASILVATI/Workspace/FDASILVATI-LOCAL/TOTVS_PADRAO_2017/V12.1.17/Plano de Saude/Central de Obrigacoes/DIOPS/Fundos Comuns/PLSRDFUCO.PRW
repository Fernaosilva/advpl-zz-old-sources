#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 9,999,999,999,999.99"

STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",12,12,,.F., , , , .T., .F.)
STATIC oFnt12T 		:= TFont():New("MS LineDraw Regular",12,12,,.T., , , , .T., .F.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.f., , , , .t., .f.)
STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)
STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.F., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",14,14,,.t., , , , .t., .f.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSRDFUCO³ Autor ³Roger C                ³ Data ³22/01/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de arquivo PDF. DIOPS - Distribuição Saldos Pagar  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TOTVS - SIGAPLS			                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSRDFUCO(lTodosQuadros)
Local cCadastro		:= "DIOPS - Fundos Comuns"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Passivos_"+CriaTrab(NIL,.F.)
	PRIVATE nPagina		:= 0		// Já declarada PRIVATE na chamada de todos os quadros

	Pergunte(cPerg,.F.)

	oReport := FWMSPrinter():New(cFileName,IMP_PDF,.f.,nil,.t.,nil,@oReport,nil,nil,.f.,.f.,.t.)
	oReport:setDevice(IMP_PDF)
	oReport:setResolution(72)
	oReport:SetLandscape()
	oReport:SetPaperSize(9)
	oReport:setMargin(10,10,10,10)
	oReport:Setup()  //Tela de configurações

Else
	cTitulo := cCadastro
	nPagina	:= 0	// Já declarada PRIVATE na chamada de todos os quadros, necessário resetar a cada quadro
		
EndIf

Processa( {|| aResult := PLSDFUCO() }, "DIOPS - Fundos Comuns")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Fundos Comuns')
	Return
EndIf 

PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTFUCO(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

Static Function PRINTFUCO(aValores)

LOCAL lRet		:= .T.
Local nI		:= 0
Local nLinha	:= 095
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local nSubCrd	:= 0
Local nTotCrd	:= 0
Local nSubDeb	:= 0
Local nTotDeb	:= 0
Local lLastTit	:= .F.
Local cLastTit	:= ''
Local cCombo	:= ''		// Controle da combinação para subtotal e alteração de cabeçalho
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local lFill		:= .T.

// B6R_OPEINT, B6R_NOME, B6R_VENCTO, B6R_TIPCOB, B6R_SALDO, B6R_TIPO 
For nI := 1 to Len(aValores)

	If nLinha+15 >= 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		lLastTit := .F.			// Força reimpressão do cabeçalho			
		nLinha := 095
	EndIf
	
	If !lLastTit .or. cCombo <> aValores[nI,1]

		If nSubCrd+nSubDeb > 0 
			oReport:box(nLinha, 020, nLinha+15, 805)	//Box SubTotal
			nLinha += 10
			oReport:Say(nLinha, 400, "SubTotal", oFnt12N)  
			oReport:Say(nLinha, 500, PADL(Transform(nSubCrd, Moeda),20), oFnt12T)
			oReport:Say(nLinha, 650, PADL(Transform(nSubDeb, Moeda),20), oFnt12T)
			nSubCrd := 0
			nSubDeb := 0
			nLinha += 15
		EndIf

		If nLinha+55 >= 615
			oReport:EndPage()
			PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.			
			nLinha := 095
		EndIf
	 
		cCombo	:= aValores[nI,1]
		lLastTit:= .T.
		cLastTit:= IIf(aValores[nI,1]=='FCP', 'Participações em Programas ou Fundos Comuns de Despesas de Assistência Médico-Hospitalar', 'Programas ou Fundos Comuns de Despesas Assist.Médico-Hospitalar Administrados pela Operadora' ) 
				
		oReport:box(nLinha, 020, nLinha+20, 805)	//Box Titulo
		nLinha += 15
		oReport:Say(nLinha, 250, cLastTit, oFnt14N)  
		nLinha += 10

		oReport:box(nLinha, 020, nLinha+15, 805)	//Box Titulo das Colunas 
		nLinha += 10
		oReport:Say(nLinha, 025, "Operadora", oFnt12N)
		oReport:Say(nLinha, 110, "Nome", oFnt12N)
		oReport:Say(nLinha, 500, "Saldo Credor", oFnt12N)
		oReport:Say(nLinha, 650, "Saldo Devedor", oFnt12N)
		nLinha += 20
	
	EndIf
	
	If nLinha+15 >= 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		lLastTit := .F.			// Força reimpressão do cabeçalho			
		nLinha := 105
	EndIf

	If lFill
		oReport:Fillrect( {nLinha-11, 020, nLinha+3, 805 }, oBrush1)
		lFill := .F.
	Else
		lFill := .T.
	EndIf
			
	oReport:Say(nLinha, 025, aValores[nI,2], oFnt12C)		// Operadora
	oReport:Say(nLinha, 110, aValores[nI,3], oFnt12C)		// Nome
	oReport:Say(nLinha, 500, PADL(Transform(aValores[nI,4],Moeda),20), oFnt12L)		// Saldo Credor
	oReport:Say(nLinha, 650, PADL(Transform(aValores[nI,5],Moeda),20), oFnt12L)		// Saldo Devedor
	nLinha += 15
	nTotCrd += aValores[nI,4]
	nSubCrd += aValores[nI,4]
	nTotDeb += aValores[nI,5]
	nSubDeb += aValores[nI,5]
	
Next

If nSubDeb+nSubCrd > 0 .and. lLastTit
	If nLinha+30 > 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.			
		nLinha := 095
	EndIf


	oReport:box(nLinha, 020, nLinha+15, 805)	//Box SubTotal
	nLinha += 10
	oReport:Say(nLinha, 400, "SubTotal", oFnt12N)  
	oReport:Say(nLinha, 500, PADL(Transform(nSubCrd, Moeda),20), oFnt12T)
	oReport:Say(nLinha, 650, PADL(Transform(nSubDeb, Moeda),20), oFnt12T)
	nSubCrd := 0
	nSubDeb := 0
	nLinha += 15
EndIf

If nTotDeb+nTotCrd > 0 .and. lLastTit
	If nLinha+30 > 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.			
		nLinha := 095
	EndIf

	oReport:box(nLinha, 020, nLinha+15, 805)	//Box Total
	nLinha += 10
	oReport:Say(nLinha, 400, "Total", oFnt12N)  
	oReport:Say(nLinha, 500, PADL(Transform(nTotCrd, Moeda),20), oFnt12T)
	oReport:Say(nLinha, 650, PADL(Transform(nTotDeb, Moeda),20), oFnt12T)
EndIf

Return lRet



Static Function PLSDFUCO()
Local nCount	:= 0		
Local cSql 		:= ""
Local lRet 		:= .T.
Local aRetFUCO	:= {}

cSql := " SELECT B6R_TIPO, B6R_CNPJ, B6R_NOME, B6R_SLDCRD, B6R_SLDDEB "
cSql += " FROM " + RetSqlName("B6R")
cSql += " WHERE B6R_FILIAL = '" + xFilial("B6R") + "' " 
cSql += " AND B6R_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B6R_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B6R_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B6R_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B6R_TIPO, B6R_CNPJ " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBIEV",.F.,.T.)
TcSetField("TRBIEV", "B6R_SLDCRD",  "N", 16, 2 )
TcSetField("TRBIEV", "B6R_SLDDEB" , "N", 16, 2 )

If !TRBIEV->(Eof())
	Do While !TRBIEV->(Eof())
		nCount++
		aAdd( aRetFUCO, { TRBIEV->B6R_TIPO, TRBIEV->B6R_CNPJ, TRBIEV->B6R_NOME, TRBIEV->B6R_SLDCRD, TRBIEV->B6R_SLDDEB } )
		TRBIEV->(DbSkip())		
	EndDo
EndIf
TRBIEV->(DbCloseArea())
	
Return( { nCount>0 , aRetFUCO } )


