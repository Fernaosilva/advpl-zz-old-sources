#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",12,12,,.F., , , , .T., .F.)
STATIC oFnt12T 		:= TFont():New("MS LineDraw Regular",12,12,,.T., , , , .T., .F.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.f., , , , .t., .f.)
STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)
STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.F., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",14,14,,.t., , , , .t., .f.)
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLVLDINTGe

Relatório do quadro Intercâmbio Eventual

@author Roger C
@since 22/01/2008
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDINEV(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - INTERCÂMBIO EVENTUAL"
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

Processa( {|| aResult := PLSDINEV() }, "DIOPS - INTERCÂMBIO EVENTUAL")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a INTERCÂMBIO EVENTUAL')
	Return
EndIf 

PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTINEV(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf
	

Return

Static Function PRINTINEV(aValores)

LOCAL cMsg		:= ""
LOCAL lRet		:= .T.
Local nI		:= 0
Local nSom		:= 0
Local nLinha	:= 095
Local cValor 	:= ""
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local nSubTotal	:= 0
Local nTotal	:= 0
Local nValor 	:= 0
Local lLastTit	:= .F.
Local cLastTit	:= ''
Local cCombo	:= ''		// Controle da combinação para subtotal e alteração de cabeçalho
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local lFill		:= .T.

// B8U_OPEINT, B8U_NOME, B8U_VENCTO, B8U_TIPCOB, B8U_SALDO, B8U_TIPO 
For nI := 1 to Len(aValores)

	If nLinha+15 >= 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		lLastTit := .F.			// Força reimpressão do cabeçalho			
		nLinha := 095
	EndIf
	
	If !lLastTit .or. cCombo <> aValores[nI,6]+aValores[nI,4]

		If nSubTotal > 0 
			oReport:box(nLinha, 020, nLinha+15, 805)	//Box SubTotal
			nLinha += 10
			oReport:Say(nLinha, 400, "SubTotal", oFnt12N)  
			oReport:Say(nLinha, 600, PADL(Transform(nSubTotal, Moeda),20), oFnt12T)
			nSubTotal := 0
			nLinha += 15
		EndIf

		If nLinha+55 >= 615
			oReport:EndPage()
			PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.			
			nLinha := 095
		EndIf
	 
		cCombo	:= aValores[nI,6]+aValores[nI,4]
		lLastTit:= .T.
		cLastTit:= IIf(aValores[nI,6]=='1', 'SALDO À RECEBER - ', IIf(aValores[nI,6]=='2', 'SALDO À PAGAR - ', 'SALDO A FATURAR - ') ) + 'ASSISTÊNCIA '+;
					IIf(aValores[nI,4]=='1', 'MÉDICO-HOSPITALAR', 'ODONTOLÓGICA' ) 
				
		oReport:box(nLinha, 020, nLinha+20, 805)	//Box Titulo
		nLinha += 15
		oReport:Say(nLinha, 250, cLastTit, oFnt14N)  
		nLinha += 10

		oReport:box(nLinha, 020, nLinha+15, 805)	//Box Titulo das Colunas 
		nLinha += 10
		oReport:Say(nLinha, 025, "Operadora", oFnt12N)
		oReport:Say(nLinha, 100, "Nome", oFnt12N)
		oReport:Say(nLinha, 500, "Dt.Vencto", oFnt12N)
		oReport:Say(nLinha, 600, "Saldo", oFnt12N)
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
			
	oReport:Say(nLinha, 025, aValores[nI,1], oFnt12C)		// Operadora
	oReport:Say(nLinha, 100, aValores[nI,2], oFnt12C)		// Nome
	oReport:Say(nLinha, 500, DtoC(aValores[nI,3]), oFnt12C)		// Vencimento
	oReport:Say(nLinha, 600, PADL(Transform(aValores[nI,5],Moeda),20), oFnt12L)		// Saldo
	nLinha += 15
	nTotal += aValores[nI,5]
	nSubTotal += aValores[nI,5]
	
Next

If nSubTotal > 0 .and. lLastTit
	If nLinha+30 > 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.			
		nLinha := 095
	EndIf


	oReport:box(nLinha, 020, nLinha+15, 805)	//Box SubTotal
	nLinha += 10
	oReport:Say(nLinha, 400, "SubTotal", oFnt12N)  
	oReport:Say(nLinha, 600, PADL(Transform(nSubTotal, Moeda),20), oFnt12T)
	nSubTotal := 0
	nLinha += 15
EndIf

If nTotal > 0 .and. lLastTit
	If nLinha+30 > 615
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.			
		nLinha := 095
	EndIf

	oReport:box(nLinha, 020, nLinha+15, 805)	//Box Total
	nLinha += 10
	oReport:Say(nLinha, 400, "Total", oFnt12N)  
	oReport:Say(nLinha, 600, PADL(Transform(nTotal, Moeda),20), oFnt12T)
	nSubTotal := 0
EndIf

Return lRet



Static Function PLSDINEV()
Local nCount	:= 0		
Local cSql 		:= ""
Local lRet 		:= .T.
Local aRetINEV	:= {}

cSql := " SELECT B8U_OPEINT, B8U_NOME, B8U_VENCTO, B8U_TIPCOB, B8U_SALDO, B8U_TIPO "
cSql += " FROM " + RetSqlName("B8U")
cSql += " WHERE B8U_FILIAL = '" + xFilial("B8U") + "' " 
cSql += " AND B8U_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8U_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8U_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8U_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8U_TIPO, B8U_TIPCOB, B8U_VENCTO, B8U_OPEINT " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBIEV",.F.,.T.)
TcSetField("TRBIEV", "B8U_VENCTO",  "D", 08, 0 )
TcSetField("TRBIEV", "B8U_SALDO" ,  "N", 16, 2 )

If !TRBIEV->(Eof())
	Do While !TRBIEV->(Eof())
		nCount++
		aAdd( aRetINEV, { TRBIEV->B8U_OPEINT, TRBIEV->B8U_NOME, TRBIEV->B8U_VENCTO, TRBIEV->B8U_TIPCOB, TRBIEV->B8U_SALDO, TRBIEV->B8U_TIPO } )
		TRBIEV->(DbSkip())		
	EndDo
EndIf
TRBIEV->(DbCloseArea())
	
Return( { nCount>0 , aRetINEV } )