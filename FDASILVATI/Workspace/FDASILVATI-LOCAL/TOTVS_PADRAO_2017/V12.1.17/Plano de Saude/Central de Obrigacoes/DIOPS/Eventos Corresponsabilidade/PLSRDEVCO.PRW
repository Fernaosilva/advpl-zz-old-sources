#Include "PROTHEUS.Ch"       
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 9,999,999,999,999.99"

STATIC oFnt10C 		:= TFont():New("Arial",12,12,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",12,12,,.t., , , , .t., .f.)
STATIC oFnt10L 		:= TFont():New("MS LineDraw Regular",10,10,,.F., , , , .T., .F.)
STATIC oFnt10T 		:= TFont():New("MS LineDraw Regular",10,10,,.T., , , , .T., .F.)
STATIC oFnt11N 		:= TFont():New("Arial",12,12,,.t., , , , .t., .f.)
STATIC oFnt12C 		:= TFont():New("Arial",14,14,,.f., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.t., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.f., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.t., , , , .t., .f.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSRDEVCO	³ Autor ³ Roger Cangianeli 	³ Data ³ 22.01.18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Eventos Corresponsabilidade - Inicio do processo				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function PLSRDEVCO(lTodosQuadros)

Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Eventos Corresponsabilidade"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 	:= cCadastro
	PRIVATE oReport     := nil
	PRIVATE cFileName	:= "DIOPS_EVCO_"+CriaTrab(NIL,.F.)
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
	nPagina		:= 0		// Já declarada PRIVATE na chamada de todos os quadros
	
EndIf

Processa( {|| aResult := PLSDEVCO() }, "DIOPS - Eventos Corresponsabilidade")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Eventos Corresponsabilidade')
	Return
EndIf 

cTitulo 	:= "Eventos Corresponsabilidade"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTEVCO(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTEVCO

@description Imprime Eventos Corresponsabilidade
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRINTEVCO(aValores)

LOCAL lRet		:= .T.
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local cData		:= '31/12/'+Strzero(Val(B3D->B3D_ANO)-1, 4, 0)
Local nLin		:= 125
Local nTotal	:= 0
Local nCol1		:= 020
Local nCol2		:= 250
Local nCol3		:= 500
Local nCol4		:= 805
Local nLinIni	:= 115
Local nLinFim	:= 340


oReport:box(nLinIni, nCol1, nLinFim, nCol4)	//Box Externo

oReport:Line(nLinIni, nCol2, nLinFim, nCol2)	
oReport:Line(nLinIni, nCol3, nLinFim, nCol3)	

oReport:Say(nLin, nCol1+2, 'Descrição', oFnt10N)	
oReport:Say(nLin, nCol2+2, 'Despesas com Eventos / Sinistros Avisados ', oFnt10N)	
oReport:Say(nLin, nCol3+3, "Glosas, Recuperações, Variação da PEONA e Outros", oFnt10N)			//
nLin += 15
oReport:Say(nLin, nCol2+070, '(em R$)', oFnt10N)	
oReport:Say(nLin, nCol3+070, '(em R$)', oFnt10N)	

nlin += 15
oReport:Line(nLin, nCol1, nLin, nCol4)	

nLin += 15
oReport:Say(nLin, nCol1+2, 'Eventos Indenizáveis Líquidos / ', oFnt10C)	
nLin += 15
oReport:Say(nLin, nCol1+2, 'Sinistros Retidos referentes aos', oFnt10C)	
oReport:Say(nLin, nCol2+50, Transform(aValores[1], Moeda), oFnt10L)			// B5R_EVEOPE 
oReport:Say(nLin, nCol3+50, Transform(aValores[2], Moeda), oFnt10L)			// B5R_OUTOPE 
nLin += 15
oReport:Say(nLin, nCol1+2, 'atendimentos de beneficiários da ', oFnt10C)	
nLin += 15
oReport:Say(nLin, nCol1+2, 'Operadora', oFnt10C)	

nlin += 15
oReport:Line(nLin, nCol1, nLin, nCol4)	

nLin += 15
oReport:Say(nLin, nCol1+2, 'Eventos Indenizáveis Líquidos / ', oFnt10C)	
nLin += 15
oReport:Say(nLin, nCol1+2, 'Sinistros Retidos referentes aos', oFnt10C)	
oReport:Say(nLin, nCol2+50, Transform(aValores[3], Moeda), oFnt10L)			// B5R_EVECOA 
oReport:Say(nLin, nCol3+50, Transform(aValores[4], Moeda), oFnt10L)			// B5R_OUTCOA 
nLin += 15
oReport:Say(nLin, nCol1+2, 'beneficiários atendidos por', oFnt10C)	
nLin += 15
oReport:Say(nLin, nCol1+2, 'Corresponsabilidade Assumida', oFnt10C)	

nlin += 15
oReport:Line(nLin, nCol1, nLin, nCol4)	

nLin += 15
oReport:Say(nLin, nCol1+2, 'Total de Eventos Indenizáveis', oFnt10N)	
nLin += 15
oReport:Say(nLin, nCol1+2, 'Líquidos / Sinistros Retidos', oFnt10N)	
oReport:Say(nLin, nCol2+50, Transform(aValores[1]+aValores[3], Moeda), oFnt10T)			// B5R_EVEOPE+B5R_EVECOA 
oReport:Say(nLin, nCol3+50, Transform(aValores[2]+aValores[4], Moeda), oFnt10T)			// B5R_OUTOPE+B5R_OUTCOA 

Return lRet



Static Function PLSDEVCO()
Local cSql 		:= ""
Local lRet 		:= .F.
Local aResult	:= {}

cSql := " SELECT B5R_EVEOPE, B5R_OUTOPE, B5R_EVECOA, B5R_OUTCOA"
cSql += " FROM " + RetSqlName("B5R")
cSql += " WHERE B5R_FILIAL = '" + xFilial("B5R") + "' " 
cSql += " AND B5R_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B5R_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B5R_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B5R_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBEVC",.F.,.T.)
TcSetField("TRBEVC", "B5R_EVEOPE",  "N", 16, 2 )
TcSetField("TRBEVC", "B5R_OUTOPE",  "N", 16, 2 )
TcSetField("TRBEVC", "B5R_EVECOA",  "N", 16, 2 )
TcSetField("TRBEVC", "B5R_OUTCOA",  "N", 16, 2 )

TRBEVC->(dbGoTop())
If !TRBEVC->(Eof())
	lRet := .T.
	While !TRBEVC->(Eof())
		aAdd(aResult, { TRBEVC->B5R_EVEOPE, TRBEVC->B5R_OUTOPE, TRBEVC->B5R_EVECOA, TRBEVC->B5R_OUTCOA } )
		TRBEVC->(dbSkip())
	EndDo
Else
	aResult	:= {0,0,0,0,0}
EndIf
TRBEVC->(DbCloseArea())
	
Return( { lRet, aResult[1] } )

