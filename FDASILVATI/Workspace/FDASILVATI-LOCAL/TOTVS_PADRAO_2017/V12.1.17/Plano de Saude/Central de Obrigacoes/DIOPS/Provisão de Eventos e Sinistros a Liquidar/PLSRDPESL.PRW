#Include "PROTHEUS.Ch"       
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 9,999,999,999,999.99"

STATIC oFnt10C 		:= TFont():New("Arial",12,12,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",12,12,,.t., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",12,12,,.t., , , , .t., .f.)
STATIC oFnt12C 		:= TFont():New("Arial",14,14,,.f., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.t., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.f., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.t., , , , .t., .f.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PLSRDPESL	³ Autor ³ Roger Cangianeli 	³ Data ³ 22.01.18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PROVISÃO DE EVENTOS E SINISTROS A LIQUIDAR - Inicio do processo				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function PLSRDPESL(lTodosQuadros)

Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - PROVISÃO DE EVENTOS E SINISTROS A LIQUIDAR"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 	:= cCadastro
	PRIVATE oReport     := nil
	PRIVATE cFileName	:= "DIOPS_PESL_"+CriaTrab(NIL,.F.)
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

Processa( {|| aResult := PLSDPESL() }, "DIOPS - PROVISÃO DE EVENTOS E SINISTROS A LIQUIDAR")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a PROVISÃO DE EVENTOS E SINISTROS A LIQUIDAR')
	Return
EndIf 

cTitulo 	:= "SEGREGAÇÃO PESL"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTPESL(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTPESL

@description Imprime PROVISÃO DE EVENTOS E SINISTROS A LIQUIDAR
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRINTPESL(aValores)

LOCAL lRet		:= .T.
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local cData		:= '31/12/'+Strzero(Val(B3D->B3D_ANO)-1, 4, 0)
Local nLin		:= 125
Local nTotal	:= 0

oReport:Say(nLin, 020, "Quantidade de Beneficiários em "+cData, oFnt10C)	//
oReport:Say(nLin, 500, Transform(aValores[1], "@E 99,999,999,999"), oFnt10C)			// Qtde Beneficiarios

nLin += 45
oReport:Say(nLin, 020, 'PESL - Atendimento dos Beneficiários', oFnt10N)	

nLin += 30
oReport:Say(nLin, 020, "Eventos/Sinistros conhecidos ou avisados nos últimos "+IIf(aValores[1] >= IIf(B3D->B3D_ANO<'2018',100000,20000),"30","60")+"(*) dias:", oFnt10C)			//
oReport:Say(nLin, 500, Transform(aValores[2], Moeda), oFnt10C)			// Eventos Anterior a 30/60 Dias

nLin += 30
oReport:Say(nLin, 020, "Eventos/Sinistros conhecidos ou avisados a mais de "+IIf(aValores[1]>= IIf(B3D->B3D_ANO<'2018',100000,20000),"30","60")+"(*) dias:", oFnt10C)			//
oReport:Say(nLin, 500, Transform(aValores[3], Moeda), oFnt10C)			// Eventos Posteriores

nLin += 30
oReport:Say(nLin, 020, "Subtotal da Provisão referente a Beneficiários: ", oFnt11N)			//
oReport:Say(nLin, 500, Transform(aValores[2]+aValores[3], Moeda), oFnt11N)		//

nTotal := aValores[2]+aValores[3]

// Normativa RN 430 insere campos a partir da competencia 2018
If B3D->B3D_ANO >= '2018'

	nLin += 45
	oReport:Say(nLin, 020, 'PESL - Atendimento Assumido por Corresponsabilidade', oFnt10N)	
	
	nLin += 30
	oReport:Say(nLin, 020, "Eventos/Sinistros conhecidos ou avisados nos últimos "+IIf(aValores[1]>= IIf(B3D->B3D_ANO<'2018',100000,20000),"30","60")+"(*) dias:", oFnt10C)			//
	oReport:Say(nLin, 500, Transform(aValores[4], Moeda), oFnt10C)			// Eventos Anterior a 30/60 Dias
	
	nLin += 30
	oReport:Say(nLin, 020, "Eventos/Sinistros conhecidos ou avisados a mais de "+IIf(aValores[1]>= IIf(B3D->B3D_ANO<'2018',100000,20000),"30","60")+"(*) dias:", oFnt10C)			//
	oReport:Say(nLin, 500, Transform(aValores[5], Moeda), oFnt10C)			// Eventos Posteriores

	nLin += 30
	oReport:Say(nLin, 020, "Subtotal da Provisão referente a Corresponsabilidade: ", oFnt11N)			//
	oReport:Say(nLin, 500, Transform(aValores[4]+aValores[5], Moeda), oFnt11N)		//

	nTotal += aValores[4]+aValores[5]

EndIf

nLin += 45
oReport:Say(nLin, 020, "Total da Provisão", oFnt11N)			//
oReport:Say(nLin, 500, Transform(nTotal, Moeda), oFnt11N)		//

nLin += 30
oReport:Say(nLin, 020, "(*) considerar os "+IIf(aValores[1]>= IIf(B3D->B3D_ANO<'2018',100000,20000),"30","60")+" dias que antecedem a data-base do fechamento do trimestre, inclusive o último dia.", oFnt10C)		//

Return lRet



Static Function PLSDPESL()
Local cSql 		:= ""
Local lRet 		:= .F.
Local aResult	:= {}

cSql := " SELECT B8J_QTDE, B8J_EVULTI, B8J_EVMAIS, B8J_CAULTI, B8J_CAMAIS "
cSql += " FROM " + RetSqlName("B8J")
cSql += " WHERE B8J_FILIAL = '" + xFilial("B8J") + "' " 
cSql += " AND B8J_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8J_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8J_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8J_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBPES",.F.,.T.)
TcSetField("TRBPES", "B8J_QTDE",  	"N", 16, 0 )
TcSetField("TRBPES", "B8J_EVULTI",  "N", 16, 2 )
TcSetField("TRBPES", "B8J_EVMAIS",  "N", 16, 2 )
TcSetField("TRBPES", "B8J_CAULTI",  "N", 16, 2 )
TcSetField("TRBPES", "B8J_CAMAIS",  "N", 16, 2 )

TRBPES->(dbGoTop())
If !TRBPES->(Eof())
	lRet := .T.
	While !TRBPES->(Eof())
		aAdd(aResult, { TRBPES->B8J_QTDE , TRBPES->B8J_EVULTI , TRBPES->B8J_EVMAIS , TRBPES->B8J_CAULTI , TRBPES->B8J_CAMAIS } )
		TRBPES->(dbSkip())
	EndDo
Else
	aResult	:= {0,0,0,0,0}
EndIf
TRBPES->(DbCloseArea())
	
Return( { lRet, aResult[1] } )

