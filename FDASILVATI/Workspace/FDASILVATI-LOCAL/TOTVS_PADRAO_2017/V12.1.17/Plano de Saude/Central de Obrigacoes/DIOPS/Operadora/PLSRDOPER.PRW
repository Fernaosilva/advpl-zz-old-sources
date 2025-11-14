#Include 'Protheus.ch'
#Include 'PLSRDIP.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt08C 		:= TFont():New("Arial",08,08,,.F., , , , .T., .F.)
STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.F., , , , .T., .F.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .T., .F.)
STATIC oFnt10L 		:= TFont():New("MS LineDraw Regular",10,10,,.F., , , , .T., .F.)
STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.F., , , , .T., .F.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.T., , , , .T., .F.)
STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",12,12,,.F., , , , .T., .F.)
STATIC oFnt12T 		:= TFont():New("MS LineDraw Regular",12,12,,.T., , , , .T., .F.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B8BDescri

Relatório de operadoras

@author Roger C
@since 14/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDOPER(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "Cadastro de Operadoras de Planos de Saúde"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "Cadastro_de_Operadoras_"+CriaTrab(NIL,.F.)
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

Processa( {|| aResult := PLSDOPER() }, "Cadastro de Operadoras de Planos de Saúde")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Operadoras de Planos de Saúde')
	Return
EndIf 

cTitulo 	:= "Cadastro de Operadoras de Planos de Saúde"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTOPER(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return


Static Function PRINTOPER(aValores)
// aValores[n,1] - Num Registro ANS
// aValores[n,2] - CNPJ
// aValores[n,3] - Nome Operadora
// aValores[n,4] - Nome Fantasia Operadora
// aValores[n,5] - Código Modalidade
// aValores[n,6] - Descrição Modalidade 

Local lRet		:= .T.
Local nI		:= 1
Local nLinha	:= 105
Local nCol1		:= 023
Local nCol2		:= 060
Local nCol3		:= 153
Local nCol4		:= 453
Local nCol5		:= 683 

oReport:Say(nLinha, nCol1, 'Reg.ANS', oFnt10N)		 
oReport:Say(nLinha, nCol2, 'CNPJ', oFnt10N)		 
oReport:Say(nLinha, nCol3, 'Razão Social', oFnt10N)		 
oReport:Say(nLinha, nCol4, 'Nome Fantasia', oFnt10N)		 
oReport:Say(nLinha, nCol5, 'Modalidade', oFnt10N)		 
nLinha += 15

For nI := 1 to Len( aValores )
	
	If nLinha >= 580
		oReport:EndPage()
		PlsRDCab("Cadastro de Operadoras de Planos de Saúde")		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLinha	:= 105
	EndIf

	oReport:Say(nLinha, nCol1, aValores[nI,1], oFnt10C)		 
	oReport:Say(nLinha, nCol2, Transform(aValores[nI,2],"@R 99.999.999/9999-99"), oFnt08C)	
	oReport:Say(nLinha, nCol3, Subs(aValores[nI,3],1,50), oFnt10C)		 
	oReport:Say(nLinha, nCol4, Subs(aValores[nI,4],1,35), oFnt10C)		 
	oReport:Say(nLinha, nCol5, IIf(aValores[nI,5]=='1','Demais Modalidades',IIf(aValores[nI,5]=='2','Cooperativas','Administradora')), oFnt10C)
	nLinha += 15	
		
Next

Return lRet


Static Function PLSDOPER()
Local nCount	:= 0
Local aRetOPER	:= 	{}
						
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT B2R_SUSEP, B2R_CGC, B2R_NOMINT, B2R_NOMFAN, B2R_MODOPE "
cSql += " FROM " + RetSqlName("B2R") + " B2R "
cSql += " WHERE B2R_FILIAL = '" + xFilial("B2R") + "' " 
cSql += " AND B2R.D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B2R_SUSEP "
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBOPE",.F.,.T.)

If !TRBOPE->(Eof())
	TRBOPE->(dbGoTop())
	Do While !TRBOPE->(Eof())
		nCount++
		aAdd( aRetOPER, { TRBOPE->B2R_SUSEP, TRBOPE->B2R_CGC, TRBOPE->B2R_NOMINT, TRBOPE->B2R_NOMFAN, TRBOPE->B2R_MODOPE} )
		TRBOPE->(DbSkip())		
	EndDo
EndIf
TRBOPE->(DbCloseArea())

Return( { nCount>0 , aRetOPER } )