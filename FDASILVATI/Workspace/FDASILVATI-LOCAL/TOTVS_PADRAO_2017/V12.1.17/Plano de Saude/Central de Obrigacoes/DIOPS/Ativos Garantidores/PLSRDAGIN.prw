#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 9,999,999,999,999.99"

STATIC oFnt14C 		:= TFont():New("MS LineDraw Regular",14,14,,.F., , , , .t., .f.)
STATIC oFnt14N 		:= TFont():New("MS LineDraw Regular",14,14,,.T., , , , .t., .f.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDAGIN

Relatório do Quadro Ativos Garantidores - Investimento

@author Roger C
@since 22/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDAGIN(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Ativos Garantidores - Investimento"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Ativos_Garantidores_Investimento_"+CriaTrab(NIL,.F.)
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

Processa( {|| aResult := PLSDAGIN() }, "DIOPS - Ativos Garantidores - Investimento")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Ativos Garantidores - Investimento')
	Return
EndIf 

lRet := PRINTAGIN(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf

Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTAGIN

@description Imprime Ativos Garantidores - Investimento
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRINTAGIN(aValores)

LOCAL lRet			:= .T.
Local nCtItemPg		:= 0 // Contador de Itens por Página
Local nItem			:= 0
Local nLin			:= 105
Local cTitulo 		:= "Ativos Garantidores (Investimentos)"
Local aTpCust		:= { 'CBLC','SELIC','CETIP','OUTROS' }
Local nTotal		:= 0

For nItem	:= 1 to Len(aValores)

	nCtItemPg ++
	If nCtItemPG > 2
		oReport:EndPage()
		nCtItemPG := 1
	EndIf
	
	If nCtItemPg == 1 
		PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLin	:= 105
	EndIf
	
	oReport:box(nLin, 020, nLin+190, 805)		// Box de Cada Quadro 
	nLin += 15
	oReport:Say(nLin, 023, "Custódia:", oFnt14C)
	oReport:Say(nLin, 200, aTpCust[Val(aValores[nItem,1])+1], oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Código Ativo:", oFnt14N) 
	oReport:Say(nLin, 200, aValores[nItem,2], oFnt14N)
	nLin += 15 
	oReport:Say(nLin, 023, "Data Emissão:", oFnt14C) 
	oReport:Say(nLin, 200, DtoC(aValores[nItem,3]), oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Data Vencimento:", oFnt14C) 
	oReport:Say(nLin, 200, DtoC(aValores[nItem,4]), oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Tipo Outros:", oFnt14C) 
	oReport:Say(nLin, 200, aValores[nItem,5], oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Tipo do Bem:", oFnt14C) 
	oReport:Say(nLin, 200, Posicione('SX5',1,xFilial('SX5')+'GE'+aValores[nItem,6],'X5_DESCRI'), oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Quantidade:", oFnt14C) 
	oReport:Say(nLin, 200, PADL(Transform(aValores[nItem,7],Moeda),20), oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Preço Unitário:", oFnt14C) 
	oReport:Say(nLin, 200, PADL(Transform(aValores[nItem,8],Moeda),20), oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Valor Contábil:", oFnt14N) 
	oReport:Say(nLin, 200, PADL(Transform(aValores[nItem,9],Moeda),20), oFnt14N)
	nLin += 15 
	oReport:Say(nLin, 023, "Emissor:", oFnt14C) 
	oReport:Say(nLin, 200, aValores[nItem,10], oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "CNPJ Emissor:", oFnt14C) 
	oReport:Say(nLin, 200, Transform(aValores[nItem,11],"@R 99.999.999/9999-99"), oFnt14C)
	nLin += 15 
	oReport:Say(nLin, 023, "Vinculado à ANS:", oFnt14C) 
	oReport:Say(nLin, 200, IIf(aValores[nItem,12]=='1',"Sim","Não"), oFnt14C)
	nLin += 30 
	nTotal += aValores[nItem,9]
Next
oReport:Say(nLin, 023, "Total Contábil:", oFnt14N) 
oReport:Say(nLin, 200, PADL(Transform(nTotal,Moeda),20), oFnt14N)

Return lRet

Static Function PLSDAGIN()
Local nCount	:= 0
Local aRetAgIn	:= 	{ }	
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT B8D_TPCUST, B8D_CODATI, B8D_DATEMI, B8D_DATVEN, B8D_OUTBEM, B8D_TIPBEM, B8D_QUANTI, B8D_VLRUNI, B8D_VLRCON, B8D_NOMEMI, B8D_CNPJEM, B8D_VINANS "
cSql += " FROM " + RetSqlName("B8D")
cSql += " WHERE B8D_FILIAL = '" + xFilial("B8D") + "' " 
cSql += " AND B8D_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8D_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8D_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8D_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8D_TPCUST, B8D_CODATI " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBAIN",.F.,.T.)
TcSetField("TRBAIN", "B8D_QUANTI",  "N", 16, 2 )
TcSetField("TRBAIN", "B8D_VLRUNI",  "N", 16, 2 )
TcSetField("TRBAIN", "B8D_VLRCON",  "N", 16, 2 )
TcSetField("TRBAIN", "B8D_DATEMI",  "D", 08, 0 )
TcSetField("TRBAIN", "B8D_DATVEN",  "D", 08, 0 )

If !TRBAIN->(Eof())
	Do While !TRBAIN->(Eof())
		nCount++
		aAdd( aRetAgIn, { TRBAIN->B8D_TPCUST, TRBAIN->B8D_CODATI, TRBAIN->B8D_DATEMI, TRBAIN->B8D_DATVEN, TRBAIN->B8D_OUTBEM, TRBAIN->B8D_TIPBEM,;
				TRBAIN->B8D_QUANTI, TRBAIN->B8D_VLRUNI, TRBAIN->B8D_VLRCON, TRBAIN->B8D_NOMEMI, TRBAIN->B8D_CNPJEM, TRBAIN->B8D_VINANS } ) 			

		TRBAIN->(DbSkip())		

	EndDo

EndIf
TRBAIN->(DbCloseArea())
	
Return( { nCount>0 , aRetAgIn } )