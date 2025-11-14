#Include "PROTHEUS.Ch"       
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.f., , , , .T., .F.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.t., , , , .T., .F.)
STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",12,12,,.F., , , , .T., .F.)
STATIC oFnt12T 		:= TFont():New("MS LineDraw Regular",12,12,,.T., , , , .T., .F.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDFLCX

Relatório do Quadro Fluxo de Caixa

@author Roger C
@since 22/01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDFLCX(lTodosQuadros)

Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - FLUXO DE CAIXA"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 	:= cCadastro
	PRIVATE oReport     := nil
	PRIVATE cFileName	:= "DIOPS_FLCX_"+CriaTrab(NIL,.F.)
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
	nPagina	:= 0	// Já declarada PRIVATE na chamada de todos os quadros, necessário resetar a cada quadro
		
EndIf

Processa( {|| aResult := PLSDFLCX() }, "DIOPS - FLUXO DE CAIXA")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a FLUXO DE CAIXA')
	Return
EndIf 

cTitulo 	:= "FLUXO DE CAIXA TRIMESTRAL"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTFLCX(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTFLCX

@description Imprime FLUXO DE CAIXA
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRINTFLCX(aValores)

LOCAL lRet		:= .T.
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local nLinha	:= 105
Local nMemoLin	:= 0
Local nVez		:= 0
Local nPos		:= 0
Local nSubTotal	:= 0
Local nTotal	:= 0

oReport:Say(nLinha, 020, "Descrição", oFnt12N)	//
oReport:Say(nLinha, 650, "Valor", oFnt12N)			//
nLinha += 5
// ATIVIDADES OPERACIONAIS - 101 a 115
oReport:Fillrect( {nLinha, 020, nLinha+15, 805 }, oBrush1)		
nLinha += 15
nMemoLin := nLinha-5
For nVez := 101 to 115
	nLinha += 15
	If ( nPos := aScan( aValores, {|x| x[1] == AllTrim(StrZero(nVez,3,0) )  } ) ) == 0   
		Loop
	EndIf
	nSubTotal	+= aValores[nPos,2]
	nTotal		+= aValores[nPos,2]
	oReport:Say(nLinha , 020, B8HDescri(aValores[nPos,1]), oFnt12C)			
	oReport:Say(nLinha , 650, PadL(Transform(aValores[nPos,2], Moeda),20), oFnt12L)
Next	
oReport:Say(nMemoLin, 020, "ATIVIDADES OPERACIONAIS", oFnt12N)			
oReport:Say(nMemoLin, 650, PadL(Transform(nSubTotal, Moeda),20), oFnt12T)

nLinha += 15
nSubTotal := 0

// ATIVIDADES DE INVESTIMENTO - 201 a 210
oReport:Fillrect( {nLinha, 020, nLinha+15, 805 }, oBrush1)		
nLinha += 15
nMemoLin := nLinha-5
For nVez := 201 to 210
	nLinha += 15
	If ( nPos := aScan( aValores, {|x| x[1] == AllTrim(StrZero(nVez,3,0) )  } ) ) == 0   
		Loop
	EndIf
	nSubTotal	+= aValores[nPos,2]
	nTotal		+= aValores[nPos,2]
	oReport:Say(nLinha , 020, B8HDescri(aValores[nPos,1]), oFnt12C)			
	oReport:Say(nLinha , 650, PadL(Transform(aValores[nPos,2], Moeda),20), oFnt12L)
Next	
oReport:Say(nMemoLin, 020, "ATIVIDADES DE INVESTIMENTO", oFnt12N)			
oReport:Say(nMemoLin, 650, PadL(Transform(nSubTotal, Moeda),20), oFnt12T)
nSubTotal := 0

oReport:EndPage()
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
nLinha := 105

oReport:Say(nLinha, 020, "Descrição", oFnt12N)	//
oReport:Say(nLinha, 650, "Valor", oFnt12N)			//
nLinha += 5

// ATIVIDADES DE FINANCIAMENTO - 301 a 308
oReport:Fillrect( {nLinha, 020, nLinha+15, 805 }, oBrush1)		
nLinha += 15
nMemoLin := nLinha-5
For nVez := 301 to 308
	nLinha += 15
	If ( nPos := aScan( aValores, {|x| x[1] == AllTrim(StrZero(nVez,3,0) )  } ) ) == 0   
		Loop
	EndIf
	nSubTotal	+= aValores[nPos,2]
	nTotal		+= aValores[nPos,2]
	oReport:Say(nLinha , 020, B8HDescri(aValores[nPos,1]), oFnt12C)			
	oReport:Say(nLinha , 650, PadL(Transform(aValores[nPos,2], Moeda),20), oFnt12L)
Next	
oReport:Say(nMemoLin, 020, "ATIVIDADES DE FINANCIAMENTO", oFnt12N)			
oReport:Say(nMemoLin, 650, PadL(Transform(nSubTotal, Moeda),20), oFnt12T)

// CAIXA LIQUIDO
nLinha += 5
oReport:Fillrect( {nLinha, 020, nLinha+15, 805 }, oBrush1)		
nLinha += 10
oReport:Say(nLinha, 020, "CAIXA LIQUIDO", oFnt12N)			
oReport:Say(nLinha, 650, PadL(Transform(nTotal, Moeda),20), oFnt12T)

Return lRet



Static Function PLSDFLCX()
Local cSql 		:= ""
Local lRet 		:= .F.
Local aResult	:= {}

cSql := " SELECT B8H_CODIGO, B8H_VLRCON "
cSql += " FROM " + RetSqlName("B8H")
cSql += " WHERE B8H_FILIAL = '" + xFilial("B8H") + "' " 
cSql += " AND B8H_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8H_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8H_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8H_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8H_CODIGO "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBFLX",.F.,.T.)
TcSetField("TRBFLX", "B8H_VLRCON", 	"N", 16, 2 )

TRBFLX->(dbGoTop())
If !TRBFLX->(Eof())
	lRet := .T.
	While !TRBFLX->(Eof())
		aAdd(aResult, { TRBFLX->B8H_CODIGO , TRBFLX->B8H_VLRCON  } )
		TRBFLX->(dbSkip())
	EndDo
EndIf
TRBFLX->(DbCloseArea())
	
Return( { lRet, aResult } )