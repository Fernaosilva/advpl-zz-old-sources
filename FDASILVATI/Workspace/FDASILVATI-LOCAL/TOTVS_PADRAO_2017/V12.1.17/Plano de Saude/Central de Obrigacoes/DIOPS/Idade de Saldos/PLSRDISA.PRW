#Include 'Protheus.ch'
#Include 'PLSRDIP.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt09L 		:= TFont():New("MS LineDraw Regular",09,09,,.F., , , , .T., .F.)
STATIC oFnt09T 		:= TFont():New("MS LineDraw Regular",09,09,,.T., , , , .T., .F.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.T., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.f., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.t., , , , .t., .f.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSRDISP

Relatório do Quadro Idade dos Saldos Passivo

@author Roger C
@since 22/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSRDISA(lTodosQuadros)
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Idade de Saldos Passivo"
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
	nPagina	:= 0	// Já declarada PRIVATE na chamada de todos os quadros, necessário resetar a cada quadro
		
EndIf


Processa( {|| aResult := PLSDIDSP() }, "DIOPS - Idade de Saldos Passivo")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Idade de Saldos Passivo')
	Return
EndIf 

cTitulo 	:= "DISTRIBUIÇÃO DOS SALDOS DO CONTAS A PAGAR"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

lRet := PRINTIDSP(aResult[2]) //Recebe Resultado da Query e Monta Relatório 

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf
	

Return

Static Function PRINTIDSP(aValores)

LOCAL cMsg		:= ""
LOCAL lRet		:= .T.
Local nI		:= 0
Local nSom		:= 0
Local nLinha	:= 105
Local cValor 	:= ""
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local aTotais   := {0,0,0,0,0,0,0,0,0,0,0,0}
Local nValor 	:= 0

oReport:box(100, 20, 200, 135) //Box Vencimento Financeiro
oReport:Say(160, 60, STR0042, oFnt11N)  //"Vencimento"
oReport:Say(175, 60, STR0043, oFnt11N)	 //"Financeiro"

oReport:box(100, 135, 175 , 580)   //580 Largura
oReport:Say(120, 250, STR0044, oFnt12N) //"Débitos de Operações com Planos de Saúde"

oReport:box(100, 580, 175 , 805)   
oReport:Say(112, 590, STR0045, oFnt12N) //"Outros Débitos Não Relacionados com"
oReport:Say(125, 650, STR0046, oFnt12N) //"Planos de Saúde"


oReport:box(130, 135, 200, 190) 
oReport:Say(155, 138, STR0003, oFnt09C)  //"Eventos/"
oReport:Say(165, 138, STR0004, oFnt09C)  //"Sinistros a"
oReport:Say(175, 138, STR0005, oFnt09C)  //"Liquidar"
oReport:Say(185, 138, STR0006, oFnt09C)  //"(SUS)"	


oReport:box(130, 190, 200, 245)
oReport:Say(155, 193, STR0003, oFnt09C)	//"Eventos/"
oReport:Say(165, 193, STR0004, oFnt09C)	//"Sinistros a"  
oReport:Say(175, 193, STR0005, oFnt09C)	//"Liquidar"


oReport:box(130, 245, 200, 300) 
oReport:Say(155, 248, STR0007, oFnt09C)  //"Comercializ"
oReport:Say(165, 248, STR0008, oFnt09C)  //"ação sobre"
oReport:Say(175, 248, STR0009, oFnt09C)  //"operações"	


oReport:box(130, 300, 200, 355) 
oReport:Say(155, 303, STR0010, oFnt09C)  //"Débitos"
oReport:Say(165, 303, STR0011, oFnt09C)  //"com"
oReport:Say(175, 303, STR0012, oFnt09C)  //"operadoras"

oReport:box(130, 355, 200, 410) 
oReport:Say(155, 358, STR0013, oFnt09C)  //"Outros"
oReport:Say(165, 358, STR0014, oFnt09C)  //"Débitos de"
oReport:Say(175, 358, STR0015, oFnt09C)  //"Operações"
oReport:Say(185, 358, STR0016, oFnt09C)  //"com Planos"


oReport:box(130, 410, 200, 465) 
oReport:Say(155, 413, STR0017, oFnt09C)  //"Tributos e"
oReport:Say(165, 413, STR0018, oFnt09C)  //"Encargos a"
oReport:Say(175, 413, STR0019, oFnt09C)  //"Recolher"


oReport:box(130, 465, 200, 520) 
oReport:Say(155, 468, STR0020, oFnt09C)  //"Depósitos de"
oReport:Say(165, 468, STR0021, oFnt09C)  //"Beneficiários -"
oReport:Say(175, 468, STR0022, oFnt09C)  //"Contraprest/"
oReport:Say(185, 468, STR0023, oFnt09C)  //"Seguros"
oReport:Say(195, 468, STR0024, oFnt09C)  //"Recebidos"

oReport:box(130, 520, 200, 580) 
oReport:Say(170, 540, STR0025, oFnt09C)  //"Total"


//Outros débitps não relacionados com Plano de Saúde

oReport:box(130, 580, 200, 635) 
oReport:Say(155, 583, STR0026, oFnt09C)  //"Prestadores"
oReport:Say(165, 583, STR0027, oFnt09C)  //"de Serv. de"
oReport:Say(175, 583, STR0028, oFnt09C)  //"Assistência"
oReport:Say(185, 583, STR0029, oFnt09C)  //"a Saúde"

oReport:box(130, 635, 200, 690) 
oReport:Say(155, 638, STR0030, oFnt09C)  //"Débitos com"
oReport:Say(165, 638, STR0031, oFnt09C)  //"Aquisição de"
oReport:Say(175, 638, STR0032, oFnt09C)  //"Carteira"

oReport:box(130, 690, 200, 745) 
oReport:Say(155, 693, STR0013, oFnt09C)  //"Outros"
oReport:Say(165, 693, STR0033, oFnt09C)  //"Débitos a"
oReport:Say(175, 693, STR0034, oFnt09C)  //"Pagar"

oReport:box(130, 745, 200, 805) 
oReport:Say(170, 765, STR0025, oFnt09C)  //"Total"

//Box Linha dos vencimentos
oReport:box(200, 20, 215, 805)
oReport:Fillrect( {201, 21, 216, 804 }, oBrush1)		
	
oReport:box(215, 20, 240, 805)
oReport:Say(228, 23, STR0035, oFnt11N) //"A vencer"


oReport:box(240, 20, 265, 805)
oReport:Say(253, 23, STR0036, oFnt11N) //"Vencidos de 1 a 30 dias"


oReport:box(265, 20, 290, 805)
oReport:Say(278, 23, STR0037, oFnt11N) //"Vencidos de 31 a 60 dias"

	
oReport:box(290, 20, 315, 805)
oReport:Say(303, 23, STR0038, oFnt11N)  //"Vencidos de 61 a 90 dias"

		
oReport:box(315, 20, 340, 805)
oReport:Say(328, 23, STR0039, oFnt11N)	 //"Vencidos de 91 a 120 dias"

oReport:box(340, 20, 365, 805)
oReport:Say(353, 23, STR0040, oFnt10N)	 //"Vencidos a mais de 120 dias"
	
			
oReport:box(365, 20, 390, 805)
oReport:Say(378, 90, STR0041, oFnt11N)  //Saldos


//Line das colunas
nSom := 0
For nI := 1 to 13
	oReport:Line(200, 135 + nSom, 390, 135 + nSom)
	
	if nI <> 8 .and. nI <> 12
		nSom += 55
	else
		nSom += 60
	endif
Next

//****************************
//Impressão dos Valores
//****************************
//**** Linha dos "A VENCER" ******
nSom := 0
For nI := 2 to 8
	cValor := aValores[1][nI]
	oReport:Say(228, 121 + nSom, PADL(Transform(cValor,Moeda),16), oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(228, 125  + nSom, PADL(Transform(nValor,Moeda),16), oFnt09L)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[1][nI]
	oReport:Say(228, nColuna + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor
Next

oReport:Say(228, nColuna  + nSom + 3, PADL(Transform(nValor,Moeda),16), oFnt09T)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//**************** Linha dos "VENCIDOS de 1 a 30 dias" ********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[2][nI]
	oReport:Say(253, 121 + nSom, PADL(Transform(cValor,Moeda),16), oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(253, 125 + nSom, PADL(Transform(nValor,Moeda),16), oFnt09L)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0


For nI := 9 To 11
	cValor := aValores[2][nI]
	oReport:Say(253, nColuna + nSom, PADL(Transform(cValor,Moeda),16), oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor
Next

oReport:Say(253, nColuna  + nSom + 3, PADL(Transform(nValor,Moeda),16), oFnt09T)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//************************** Linha dos "VENCIDOS de 31 a 60 dias" ********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[3][nI]
	oReport:Say(278, 121 + nSom, PADL(Transform(cValor,Moeda),16), oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(278, 125  + nSom, PADL(Transform(nValor,Moeda),16), oFnt09L)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[3][nI]
	oReport:Say(278, nColuna + nSom, PADL(Transform(cValor,Moeda),16), oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor	
	
Next

oReport:Say(278, nColuna  + nSom + 3, PADL(Transform(nValor,Moeda),16), oFnt09T)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//************************** Linha dos "VENCIDOS de 61 a 90 dias" **************************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[4][nI]
	oReport:Say(303, 121 + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor	
Next

oReport:Say(303, 125  + nSom, PADL(Transform(nValor,Moeda),16), oFnt09L)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[4][nI]
	oReport:Say(303, nColuna + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor	
Next

oReport:Say(303, nColuna  + nSom + 3, PADL(Transform(nValor,Moeda),16), oFnt09T)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//************************** Linha dos "VENCIDOS de 90 a 120 dias" *********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[5][nI]
	oReport:Say(328, 121 + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(328, 125  + nSom, PADL(Transform(nValor,Moeda),16), oFnt09L)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[5][nI]
	oReport:Say(328, nColuna + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor	
Next

oReport:Say(328, nColuna  + nSom + 3, PADL(Transform(nValor,Moeda),16), oFnt09T)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//********************** Linha dos "VENCIDOS a MAIS de 120 dias" ***********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[6][nI]
	oReport:Say(353, 121 + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor				
Next

oReport:Say(353, 125  + nSom, PADL(Transform(nValor,Moeda),16), oFnt09L)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[6][nI]
	oReport:Say(353, nColuna + nSom, PADL(Transform(cValor,Moeda),16)/*"1234567890123"*/, oFnt09L)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor
Next

oReport:Say(353, nColuna  + nSom + 3, PADL(Transform(nValor,Moeda),16), oFnt09T)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//****************** Linha do SALDO ***********************
nSom := 0
For nI := 1 to 7
	oReport:Say(378, 121 +  nSom, PADL(Transform(aTotais[nI],Moeda),16) /*"1234567890123"*/, oFnt09T)  //"SALDO"
	nSom += 55
Next

oReport:Say(378, 125  + nSom, PADL(Transform(aTotais[8],Moeda),16), oFnt09T)  //"Total"
nSom += 65

nColuna := (121 + nSom - 5) //Diferença de 70 para 65
nSom := 0

For nI := 9 To 12
	oReport:Say(378, nColuna + nSom + 3, PADL(Transform(aTotais[nI],Moeda),16), oFnt09T)  //"SALDO"
	nSom += 55
Next

return lRet



Static Function PLSDIDSP()
Local nCount	:= 0
Local aRetIDSP	:= 	{	{'000', 0,0,0,0,0,0,0,0,0,0 },;		
						{'030', 0,0,0,0,0,0,0,0,0,0 },;
						{'060', 0,0,0,0,0,0,0,0,0,0 },;
						{'090', 0,0,0,0,0,0,0,0,0,0 },;
						{'099', 0,0,0,0,0,0,0,0,0,0 },;
						{'400', 0,0,0,0,0,0,0,0,0,0 } }	
						
Local cSql 		:= ""
Local lRet 		:= .T.

cSql := " SELECT B8F_VENCTO, B8F_EVESUS, B8F_EVENTO, B8F_COMERC, B8F_DEBOPE, B8F_OUDBOP, B8F_TITSEN, B8F_DEPBEN, B8F_SERASS, B8F_AQUCAR, B8F_OUDBPG "
cSql += " FROM " + RetSqlName("B8F")
cSql += " WHERE B8F_FILIAL = '" + xFilial("B8F") + "' " 
cSql += " AND B8F_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8F_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8F_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8F_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8F_VENCTO " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBISA",.F.,.T.)
TcSetField("TRBISA", "B8F_EVESUS",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_EVENTO",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_COMERC",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_DEBOPE",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_OUDBOP",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_TITSEN",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_DEPBEN",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_SERASS",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_AQUCAR",  "N", 16, 2 )
TcSetField("TRBISA", "B8F_OUDBPG",  "N", 16, 2 )

If !TRBISA->(Eof())
	Do While !TRBISA->(Eof())
		nCount++
		nLinha	:= 0		// Linha do array em que se encaixa o registro
		Do Case
			Case TRBISA->B8F_VENCTO = '000'
				nLinha := 1
			Case TRBISA->B8F_VENCTO = '030'
				nLinha := 2
			Case TRBISA->B8F_VENCTO = '060'
				nLinha := 3
			Case TRBISA->B8F_VENCTO = '090'
				nLinha := 4
			Case TRBISA->B8F_VENCTO = '120'
				nLinha := 5
			Case TRBISA->B8F_VENCTO = '999'
				nLinha := 6
		EndCase
		
		aRetIDSP[nLinha,2] := TRBISA->B8F_EVESUS
		aRetIDSP[nLinha,3] := TRBISA->B8F_EVENTO
		aRetIDSP[nLinha,4] := TRBISA->B8F_COMERC
		aRetIDSP[nLinha,5] := TRBISA->B8F_DEBOPE
		aRetIDSP[nLinha,6] := TRBISA->B8F_OUDBOP
		aRetIDSP[nLinha,7] := TRBISA->B8F_TITSEN
		aRetIDSP[nLinha,8] := TRBISA->B8F_DEPBEN
		aRetIDSP[nLinha,9] := TRBISA->B8F_SERASS
		aRetIDSP[nLinha,10]:= TRBISA->B8F_AQUCAR  			
		aRetIDSP[nLinha,11]:= TRBISA->B8F_OUDBPG  			
		TRBISA->(DbSkip())		

	EndDo
EndIf
TRBISA->(DbCloseArea())
	
Return( { nCount>0 , aRetIDSP } )