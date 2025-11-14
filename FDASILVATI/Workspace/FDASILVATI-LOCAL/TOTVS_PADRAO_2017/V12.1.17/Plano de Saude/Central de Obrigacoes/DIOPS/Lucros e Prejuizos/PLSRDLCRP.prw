#Include "PROTHEUS.Ch"       
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt10L 		:= TFont():New("MS LineDraw Regular",10,10,,.F., , , , .t., .f.)
STATIC oFnt10T 		:= TFont():New("MS LineDraw Regular",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",12,12,,.t., , , , .t., .f.)
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDLCRP

Relatório de Lucros e Prejuízos

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDLCRP(lTodosQuadros)

Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - LUCROS OU PREJUÍZOS"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 	:= cCadastro
	PRIVATE oReport     := nil
	PRIVATE cFileName	:= "DIOPS_LCRP_"+CriaTrab(NIL,.F.)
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

Processa( {|| aResult := PLSDLCRP() }, "DIOPS - LUCROS OU PREJUÍZOS")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a LUCROS OU PREJUÍZOS')
	Return
EndIf 

cTitulo 	:= "LUCROS OU PREJUÍZOS"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTLCRP(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTLCRP

@description Imprime LUCROS OU PREJUÍZOS
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRINTLCRP(aValores)

LOCAL lRet		:= .T.
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local nLinha	:= 105
Local nVez		:= 0
Local nTotal	:= 0

oReport:Fillrect( {nLinha, 020, nLinha+15, 805 }, oBrush1)	
nLinha += 10	
oReport:Say(nLinha, 020, "Descrição", oFnt11N)	
oReport:Say(nLinha, 700, "Valor", oFnt11N)			

For nVez := 1 to Len(aValores)
	nLinha += 15
	nTotal		+= aValores[nVez,2]
	oReport:Say(nLinha , 020, aValores[nVez,1], oFnt10L)			
	oReport:Say(nLinha , 700, PADL(Transform(aValores[nVez,2], Moeda),20), oFnt10L)
Next	

// Total
nLinha += 5
oReport:Fillrect( {nLinha, 020, nLinha+15, 805 }, oBrush1)		
nLinha += 10
oReport:Say(nLinha, 020, "TOTAL", oFnt11N)			
oReport:Say(nLinha, 700, PADL(Transform(nTotal, Moeda),20), oFnt10T)

Return lRet



Static Function PLSDLCRP()
Local cSql 		:= ""
Local lRet 		:= .F.
Local aResult	:= {}

cSql := " SELECT B8E_DESCRI, B8E_VLRCON "
cSql += " FROM " + RetSqlName("B8E")
cSql += " WHERE B8E_FILIAL = '" + xFilial("B8E") + "' " 
cSql += " AND B8E_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8E_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8E_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8E_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8E_CONTA "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBLCR",.F.,.T.)
TcSetField("TRBLCR", "B8E_VLRCON", 	"N", 16, 2 )

TRBLCR->(dbGoTop())
If !TRBLCR->(Eof())
	lRet := .T.
	While !TRBLCR->(Eof())
		aAdd(aResult, { TRBLCR->B8E_DESCRI , TRBLCR->B8E_VLRCON  } )
		TRBLCR->(dbSkip())
	EndDo
EndIf
TRBLCR->(DbCloseArea())
	
Return( { lRet, aResult } )