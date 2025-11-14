#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt10C 		:= TFont():New("Arial",12,12,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",12,12,,.F., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.T., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.t., , , , .t., .f.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDAGCN

Relatório do Quadro Agrupamento de Contratos

@author Roger C
@since 22/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDAGCN(lTodosQuadros)
//Local nOpca			:= 0
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Agrupamento de Contratos"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Agrupamento_de_Contratos_"+CriaTrab(NIL,.F.)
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

Processa( {|| aResult := PLSDAGRP() }, cCadastro)

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Agrupamento de Contratos')
	Return
EndIf 

lRet := PRINTAGCN(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf
	
Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTAGCIN

@description Imprime Agrupamento de Contratos
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------
Static Function PRINTAGCN(aValores)

LOCAL lRet		:= .T.
Local nSom		:= 0
Local nI		:= 0
Local nVez		:= 0
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local cTitulo	:= "Rec/Desp.Contratos Agreg.Agrupamento (RN nº309/2012)"
Local nMemoLin	:= 0  

PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
nLin := 105
oReport:box(nLin, 20, 260, 805 )  //Box principal  290 original

oReport:box(nLin, 220, nLin+100, 580)
oReport:box(nLin, 480, nLin+100, 805)   

nLin += 20
oReport:Say(nLin, 225, "Planos Coletivos Adesão", oFnt12N) 
oReport:Say(nLin, 485, "Planos Coletivos por Empresariais", oFnt12N)

nLin += 10
oReport:Say(nLin, 023, "Cobertura Assistencial com", oFnt12N)
oReport:box(nLin, 220, nLin+70, 350)
oReport:box(nLin, 350, nLin+70, 480)
oReport:box(nLin, 480, nLin+70, 610) 
oReport:box(nLin, 610, nLin+70, 805) 

nLin += 15 
oReport:Say(nLin, 023, "Preço Pré depois da Lei", oFnt12N) 

nLin += 15
oReport:Say(nLin, 225, "Contraprestação", oFnt10c)
oReport:Say(nLin, 355, "Eventos/Sinistros", oFnt10c)
oReport:Say(nLin, 485, "Contraprestação", oFnt10c)
oReport:Say(nLin, 615, "Eventos/Sinistros", oFnt10c) 

nLin += 10
oReport:Say(nLin, 225, "Emitida", oFnt10c) 
oReport:Say(nLin, 355, "Conhecidos", oFnt10c) 
oReport:Say(nLin, 485, "Emitida", oFnt10c) 
oReport:Say(nLin, 615, "Conhecidos", oFnt10c) 

nLin += 10 
oReport:box(nLin, 20, nLin+15, 805)
oReport:Fillrect( {nLin+1, 21, nLin+14, 804 }, oBrush1)		
// Memoria da linha para impressão dos valores
nMemoLin := nLin

nLin += 15	
oReport:box(nLin, 20, nLin+25, 805)

nLin += 13
oReport:Say(nLin, 23, "Contratos Agregados ao Pool de Risco", oFnt10N)

nLin += 12 
oReport:box(nLin, 20, nLin+25, 805)

nLin += 13
oReport:Say(nLin, 23, "Demais Contratos", oFnt10N) 

nLin += 12
oReport:box(nLin, 20, nLin+25, 805)
oReport:Fillrect( {nLin+1, 21, nLin+24, 804 }, oBrush1)

nLin += 13	
oReport:Say(nLin, 23, "TOTAL", oFnt10N) 

//Line das colunas
nLin := nMemoLin
nSom := 0
For nI := 1 to 4
	oReport:Line(nLin, 220 + nSom, nLin+90, 220 + nSom)
	nSom += 130
Next

nLin += 3 
//****************************
//Impressão dos Valores
//****************************
nSom := 0
For nVez := 1 to 3
	For nI := 1 to 4
		cValor := IIf(nVez==1, aValores[nI], IIf(nVez==2, aValores[nI+4], aValores[nI]+aValores[nI+4] ) )  
		oReport:Say(nLin+(25*nVez), 225 + nSom, PADL(Transform(cValor,Moeda),20), oFnt12L) 
		nSom += 130
	Next
	nSom := 0
Next

Return lRet

Static Function PLSDAGRP()
Local nCount	:= 0
Local aRetAgCn	:= 	{ 0, 0, 0, 0, 0, 0, 0, 0 }	
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT B8K_TIPO, B8K_PLACE, B8K_PLAEV, B8K_PCECE, B8K_PCEEV   "
cSql += " FROM " + RetSqlName("B8K")
cSql += " WHERE B8K_FILIAL = '" + xFilial("B8K") + "' " 
cSql += " AND B8K_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8K_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8K_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8K_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8K_TIPO " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBAGCN",.F.,.T.)
TcSetField("TRBAGCN", "B8K_PLACE",  "N", 16, 2 )
TcSetField("TRBAGCN", "B8K_PLAEV",  "N", 16, 2 )
TcSetField("TRBAGCN", "B8K_PCECE",  "N", 16, 2 )
TcSetField("TRBAGCN", "B8K_PCEEV",  "N", 16, 2 )

If !TRBAGCN->(Eof())
	Do While !TRBAGCN->(Eof())
		nCount++		
		If TRBAGCN->B8K_TIPO == '1'
			aRetAgCn[1] += TRBAGCN->B8K_PLACE
			aRetAgCn[2] += TRBAGCN->B8K_PLAEV
			aRetAgCn[3] += TRBAGCN->B8K_PCECE
			aRetAgCn[4] += TRBAGCN->B8K_PCEEV
	
		Else
			aRetAgCn[5] += TRBAGCN->B8K_PLACE
			aRetAgCn[6] += TRBAGCN->B8K_PLAEV
			aRetAgCn[7] += TRBAGCN->B8K_PCECE
			aRetAgCn[8] += TRBAGCN->B8K_PCEEV
			
		EndIf
		TRBAGCN->(DbSkip())		

	EndDo
EndIf
TRBAGCN->(DbCloseArea())
	
Return( { nCount>0 , aRetAgCn } )