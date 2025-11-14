#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.F., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",12,12,,.F., , , , .T., .F.)
STATIC oFnt12T 		:= TFont():New("MS LineDraw Regular",12,12,,.T., , , , .T., .F.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSPLSRDCOERDEVIN

Relatório do Quadro Contratos Estipulados

@author Roger C
@since 22/01/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDCOE(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Contratos Estipulados"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Contratos_Estipulados_"+CriaTrab(NIL,.F.)
	PRIVATE nPagina		:= 0		// Já declarada PRIVATE na chamada de todos os quadros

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

Processa( {|| aResult := PLSDCOE() }, "DIOPS - Contratos Estipulados")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Contratos Estipulados')
	Return
EndIf 

cTitulo 	:= "Contratos Estipulados"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTCOE(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

Static Function PRINTCOE(aValores)

Local lRet		:= .T.
Local nI		:= 1
Local nLinha	:= 105
Local nTotFat	:= 0
Local cTitulo 	:= 'Contratos Estipulados'
Local cCampo1	:= 'Núm.Registro Operadora' 
Local cCampo2	:= 'Total do Faturamento'
// Rede Própria (0) - Rede Contratada (1) - Reembolso (2) - Intercâmbio Eventual (3) - Outras Formas Pagamento (4)
Cabec1(@nLinha, cCampo1, cCampo2)

For nI := 1 to Len( aValores )
	
	If nLinha >= 580
		oReport:EndPage()
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLinha	:= 105
		Cabec1(@nLinha, cCampo1, cCampo2)
	EndIf
	
	oReport:Say(nLinha, 023, aValores[nI,1], oFnt12C)		// N.o Reg ANS 
	oReport:Say(nLinha, 200, PadL(Transform(aValores[nI,2], Moeda),20), oFnt12L)		// "Consulta Médica"
	nTotFat	+= aValores[nI,2]
	nLinha += 15	
		
Next

If nLinha >= 580
	oReport:EndPage()
	PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
	nLinha	:= 105
	Cabec1(@nLinha, cCampo1, cCampo2)
EndIf
	
oReport:Say(nLinha, 023, 'TOTAL', oFnt12N)		// N.o Reg ANS 
oReport:Say(nLinha, 200, PadL(Transform(nTotFat, Moeda),20), oFnt12T)		// "Consulta Médica"

Return lRet

Static Function PLSDCOE()
Local nCount	:= 0
Local aRetCOE	:= 	{}
						
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT BUP_OPECOE, BUP_VLRFAT "
cSql += " FROM " + RetSqlName("BUP")
cSql += " WHERE BUP_FILIAL = '" + xFilial("BUP") + "' " 
cSql += " AND BUP_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND BUP_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND BUP_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND BUP_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY BUP_OPECOE " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOE",.F.,.T.)
TcSetField("TRBCOE", "BUP_VLRFAT",  "N", 16, 2 )

If !TRBCOE->(Eof())
	TRBCOE->(dbGoTop())
	Do While !TRBCOE->(Eof())
		nCount++
		aAdd( aRetCOE, { TRBCOE->BUP_OPECOE, TRBCOE->BUP_VLRFAT } )
		TRBCOE->(DbSkip())		
	EndDo
EndIf
TRBCOE->(DbCloseArea())

Return( { nCount>0 , aRetCOE } )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Cabec1

Função para facilitar a impressão de cabeçalho

@author Roger C
@since 30/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Cabec1(nLinha, cCampo1, cCampo2)
Default nLinha	:= 105
Default cCampo1	:= ''
Default cCampo2 := ''

oReport:box(nLinha+5, 020, nLinha-10, 805) // Box

oReport:Say(nLinha, 023, cCampo1, oFnt12N)
oReport:Say(nLinha, 200, cCampo2, oFnt12N)
nLinha += 15 

Return