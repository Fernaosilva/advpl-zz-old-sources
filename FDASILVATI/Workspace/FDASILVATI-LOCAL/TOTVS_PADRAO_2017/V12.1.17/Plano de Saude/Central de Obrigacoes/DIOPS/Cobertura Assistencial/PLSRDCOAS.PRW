#Include 'Protheus.ch'
#Include 'PLSRDIP.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define _LF Chr(13)+Chr(10) // Quebra de linha.
#Define _BL 25
#Define __NTAM1  10
#Define __NTAM2  10
#Define __NTAM3  20
#Define __NTAM4  25
#Define __NTAM5  38
#Define __NTAM6  15
#Define __NTAM7  5
#Define __NTAM8  9
#Define __NTAM9  7
#Define __NTAM10 30
#Define __NTAM11 8
#Define Moeda "@E 999,999,999.99"

STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.F., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)
STATIC oFnt12C 		:= TFont():New("Arial",12,12,,.F., , , , .t., .f.)
STATIC oFnt12L 		:= TFont():New("MS LineDraw Regular",10,10,,.F., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",12,12,,.T., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.F., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",14,14,,.T., , , , .t., .f.)

//--------------------------------------------------------------------------------------------------
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSRDCOAS³ Autor ³Roger C                ³ Data ³22/01/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de arquivo PDF. DIOPS - Cobertura Assitencial  ³±±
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
Function PLSRDCOAS(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Cobertura Assistencial"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Cobertura_Assistencial_"+CriaTrab(NIL,.F.)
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

Processa( {|| aResult := PLSDCOAS() }, "DIOPS - Cobertura Assistencial")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Cobertura Assistencial')
	Return
EndIf 

cTitulo 	:= "Cobertura Assistencial"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTCOAS(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf
	
Return

Static Function PRINTCOAS(aValores)
// aValores[n,1] - Produto:
// 		IFAL
//		IFPL
// 		PLAL
//		PLAP
//		PCEA
//		PCEL
// aValores[n,2] - Origem: 
// 		Rede Própria (0)
// 		Rede Contratada (1)
// 		Reembolso (2)
// 		Intercâmbio Eventual (3)
// 		TOTAL - Não está no aValores{}
// 		Outras Formas Pagamento (4)
// aValores[n,3] - Valores em Consulta Médica 
// aValores[n,4] - Valores em Exames 
// aValores[n,5] - Valores em Terapias 
// aValores[n,6] - Valores em Internações 
// aValores[n,7] - Valores em Outros Atendimentos 
// aValores[n,8] - Valores em Demais Despesas

Local lRet		:= .T.
Local nI		:= 1
Local nLinha	:= 105
Local nTotCon	:= 0
Local nTotExa	:= 0
Local nTotTer	:= 0
Local nTotInt	:= 0
Local nTotOut	:= 0
Local nTotDem	:= 0
Local nTotLin	:= 0
Local cLastProd	:= ''
// Rede Própria (0) - Rede Contratada (1) - Reembolso (2) - Intercâmbio Eventual (3) - Outras Formas Pagamento (4)
Local aOrigem	:= { 'Rede Própria', 'Rede Contratada', 'Reembolso', 'Intercâmbio Eventual', 'Outras Formas Pagamento','Atendimento em Corresponsabilidade' } 
Cabec1(@nLinha, @cLastProd, aValores, nI)

For nI := 1 to Len( aValores )
	
	If nLinha >= 580
		oReport:EndPage()
		PlsRDCab("Cobertura Assistencial")		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLinha	:= 105
		Cabec1(@nLinha, @cLastProd, aValores, nI)
	EndIf

	If 	aValores[nI,1] <> cLastProd
		Cabec1(@nLinha, @cLastProd, aValores, nI, .F.)
	EndIf
		
	If nLinha >= 580
		oReport:EndPage()
		PlsRDCab("Cobertura Assistencial")		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.
		nLinha	:= 105
		Cabec1(@nLinha, @cLastProd, aValores, nI)
	EndIf

	// Se chegou em outras formas, emite o total por Produto e não é somado nos totais
	If aValores[nI,2] == '4'
		oReport:Say(nLinha, 023, 'TOTAL', oFnt12C)		//  
		oReport:Say(nLinha, 183, PadL(Transform(nTotCon, Moeda),20), oFnt12L)		// "Consulta Médica"
		oReport:Say(nLinha, 263, PadL(Transform(nTotExa, Moeda),20), oFnt12L)		// "Exames"
		oReport:Say(nLinha, 343, PadL(Transform(nTotTer, Moeda),20), oFnt12L)		// "Terapias"
		oReport:Say(nLinha, 423, PadL(Transform(nTotInt, Moeda),20), oFnt12L)		// "Internações"
		oReport:Say(nLinha, 503, PadL(Transform(nTotOut, Moeda),20), oFnt12L)		// "Outros Atend."
		oReport:Say(nLinha, 603, PadL(Transform(nTotDem, Moeda),20), oFnt12L)		// "Demais Despesas"
		nTotLin := nTotCon + nTotExa + nTotTer + nTotInt + nTotOut + nTotDem
		oReport:Say(nLinha, 703, PadL(Transform(nTotLin, Moeda),20), oFnt12L)		// "TOTAL"	
		nLinha += 15	
		// Zera Variáveis para a próxima totalização por Produto
		nTotCon	:= 0
		nTotExa	:= 0
		nTotTer := 0
		nTotInt := 0
		nTotOut := 0
		nTotDem := 0

	ElseIf aValores[nI,2] < '5'		// Inserido tratamento para excluir item '5' devido RN 430/2018
		nTotCon	+= aValores[nI,3]
		nTotExa	+= aValores[nI,4]
		nTotTer += aValores[nI,5]
		nTotInt += aValores[nI,6]
		nTotOut += aValores[nI,7]
		nTotDem += aValores[nI,8]
		
	EndIf
	oReport:Say(nLinha, 023, aOrigem[Val(aValores[nI,2])+1], oFnt12C)		// Origem 
	oReport:Say(nLinha, 183, PadL(Transform(aValores[nI,3], Moeda),20), oFnt12L)		// "Consulta Médica"
	oReport:Say(nLinha, 263, PadL(Transform(aValores[nI,4], Moeda),20), oFnt12L)		// "Exames"
	oReport:Say(nLinha, 343, PadL(Transform(aValores[nI,5], Moeda),20), oFnt12L)		// "Terapias"
	oReport:Say(nLinha, 423, PadL(Transform(aValores[nI,6], Moeda),20), oFnt12L)		// "Internações"
	oReport:Say(nLinha, 503, PadL(Transform(aValores[nI,7], Moeda),20), oFnt12L)		// "Outros Atend."
	oReport:Say(nLinha, 603, PadL(Transform(aValores[nI,8], Moeda),20), oFnt12L)		// "Demais Despesas"

	nTotLin := aValores[nI,3]+aValores[nI,4]+aValores[nI,5]+aValores[nI,6]+aValores[nI,7]+aValores[nI,8]
	oReport:Say(nLinha, 703, PadL(Transform(nTotLin, Moeda),20), oFnt12L)		// "TOTAL"
	
	nLinha += 15	
		
Next

Return lRet

Static Function PLSDCOAS()
Local nCount	:= 0
Local aRetCOAS	:= 	{}
						
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT B8I_PLANO, B8I_ORIGEM, B8I_CONSUL, B8I_EXAMES, B8I_TERAPI, B8I_INTERN, B8I_OUTROS, B8I_DEMAIS "
cSql += " FROM " + RetSqlName("B8I")
cSql += " WHERE B8I_FILIAL = '" + xFilial("B8I") + "' " 
cSql += " AND B8I_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8I_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8I_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8I_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8I_PLANO, B8I_ORIGEM " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCOA",.F.,.T.)
TcSetField("TRBCOA", "B8I_CONSUL",  "N", 16, 2 )
TcSetField("TRBCOA", "B8I_EXAMES",  "N", 16, 2 )
TcSetField("TRBCOA", "B8I_TERAPI",  "N", 16, 2 )
TcSetField("TRBCOA", "B8I_INTERN",  "N", 16, 2 )
TcSetField("TRBCOA", "B8I_OUTROS",  "N", 16, 2 )
TcSetField("TRBCOA", "B8I_DEMAIS",  "N", 16, 2 )

If !TRBCOA->(Eof())
	TRBCOA->(dbGoTop())
	Do While !TRBCOA->(Eof())
		nCount++
		aAdd( aRetCOAS, { TRBCOA->B8I_PLANO, TRBCOA->B8I_ORIGEM, TRBCOA->B8I_CONSUL, TRBCOA->B8I_EXAMES, TRBCOA->B8I_TERAPI, TRBCOA->B8I_INTERN, TRBCOA->B8I_OUTROS, TRBCOA->B8I_DEMAIS } )
		TRBCOA->(DbSkip())		
	EndDo
EndIf
TRBCOA->(DbCloseArea())

Return( { nCount>0 , aRetCOAS } )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Cabec1

Função para facilitar a impressão de cabeçalho

@author Roger C
@since 30/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function Cabec1(nLinha, cLastProd, aValores, nI, lCompleto)
Local cDesc	:= ''
Default nLinha	:= 105
Default cLastProd := ''
Default aValores := { 'IFAL', 'erro' }
Default nI 	:= 1
Default lCompleto := .T.

If lCompleto
	oReport:Say(nLinha, 60, "ASSISTÊNCIA MÉDICO-HOSPITALAR", oFnt14N)
	nLinha += 15 
	oReport:Say(nLinha, 60, "(Preenchimento com valores líquidos de Glosas, Recuperação por Co-Participação e Outras Recuperações)", oFnt12N)
	nLinha += 30
Else
	nLinha += 15
EndIf
 
If 	aValores[nI,1] <> cLastProd
	cLastProd := aValores[nI,1]
	Do Case
		Case aValores[nI,1] == 'IFAL' 
			cDesc := "Planos Individuais/Familiares antes da Lei: 41111101"
		Case aValores[nI,1] == 'IFPL'
			cDesc := "Planos Individuais/Familiares pós Lei: 41111102"
		Case aValores[nI,1] == 'PLAL'
			cDesc := "Planos Coletivos por Adesão antes da Lei: 41111103"
		Case aValores[nI,1] == 'PLAP'
			cDesc := "Planos Coletivos por Adesão pós Lei: 41111104"
		Case aValores[nI,1] == 'PCEA'
			cDesc := "Planos Coletivos Empresariais antes da Lei: 41111105"
		Case aValores[nI,1] == 'PCEL'
			cDesc := "Planos Coletivos Empresariais pós Lei: 41111106"		
	EndCase

	oReport:Say(nLinha, 020, cDesc, oFnt14N)
	nLinha += 15 
EndIf

oReport:box(nLinha+5, 020, nLinha-10, 200) // Box
oReport:Say(nLinha, 023, "Origem", oFnt12N)

oReport:box(nLinha+5, 200, nLinha-10, 280) // Box
oReport:Say(nLinha, 203, "Consulta Médica", oFnt12N)

oReport:box(nLinha+5, 280, nLinha-10, 360) // Box
oReport:Say(nLinha, 283, "Exames", oFnt12N)

oReport:box(nLinha+5, 360, nLinha-10, 440) // Box
oReport:Say(nLinha, 363, "Terapias", oFnt12N)

oReport:box(nLinha+5, 440, nLinha-10, 520) // Box
oReport:Say(nLinha, 443, "Internações", oFnt12N)

oReport:box(nLinha+5, 520, nLinha-10, 600) // Box
oReport:Say(nLinha, 523, "Outros Atend.", oFnt12N)

oReport:box(nLinha+5, 600, nLinha-10, 700) // Box
oReport:Say(nLinha, 603, "Demais Despesas", oFnt12N)

oReport:box(nLinha+5, 700, nLinha-10, 805) // Box
oReport:Say(nLinha, 703, "TOTAL", oFnt12N)

nLinha += 15

Return
