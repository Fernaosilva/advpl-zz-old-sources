#Include 'Protheus.ch'
#Include 'TopConn.ch'
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define Moeda "@E 999,999,999.99"

STATIC oFnt09L 		:= TFont():New("MS LineDraw Regular",09,09,,.F., , , , .T., .F.)
STATIC oFnt09T 		:= TFont():New("MS LineDraw Regular",09,09,,.T., , , , .T., .F.)
STATIC oFnt09C 		:= TFont():New("Arial",09,09,,.f., , , , .t., .f.)
STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSDAGI<³ Autor ³Roger C 			    ³ Data ³18/01/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressão de Dados DIOPS Idade de Saldos Ativos ³±±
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
Function PLSRDISP(lTodosQuadros)
//Local nOpca			:= 0
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= "DIOPS - Idade de Saldos Ativo"
Local aResult		:= {}

DEFAULT lTodosQuadros	:= .F.

If !lTodosQuadros
	Private cPerg		:= "DIOPSINT"
	PRIVATE cTitulo 		:= cCadastro
	PRIVATE oReport     	:= nil
	PRIVATE cFileName		:= "DIOPS_Ativos_Garantidores_Imobiliario_"+CriaTrab(NIL,.F.)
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


Processa( {|| aResult := PLSDIDSA() }, "DIOPS - Idade de Saldos Ativo")

// Se não há dados a apresentar
If !aResult[1]
	MsgAlert('Não há dados a apresentar referente a Idade de Saldos Ativo')
	Return
EndIf 

cTitulo 	:= "DISTRIBUIÇÃO DOS SALDOS DO CONTAS A RECEBER"
PlsRDCab(cTitulo)		// Chama função genérica que imprime cabeçalho e numera páginas, está no fonte PLSRDIOPS.PRW.

// Normativa RN 430 insere campos a partir da competencia 2018
If B3D->B3D_ANO < '2018'
	lRet := PRINTIDSA(aResult[2]) //Recebe Resultado da Query e Monta Relatório 
Else
	lRet := PRI18IDSA(aResult[2]) //Recebe Resultado da Query e Monta Relatório para DIOPS 2018	
EndIf

If !lTodosQuadros .and. lRet
	oReport:EndPage()
	oReport:Print()
EndIf
	

Return

//------------------------------------------------------------------
/*/{Protheus.doc} PRINTIDSA

@description Imprime Idade de Saldos Ativo
@author Roger C
@since 17/01/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRINTIDSA(aValores)

LOCAL lRet		:= .T.
Local nCtItemPg	:= 0 // Contador de Itens por Página
Local nItem		:= 0
Local nLin		:= 0
Local aSomaCols	:= { 0, 0, 0, 0, 0, 0, 0, 0, 0 }	// Somatorio das Colunas de Valores em todos os Vencimentos
Local nI		:= 0
Local nJ		:= 0
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local nTotlin	:= 0
Local nSubTotlin:= 0
Local nTotPDD	:= 0


oReport:box(100, 20, 365, 805 )  //Box principal
oReport:box(100, 20, 200, 135) //Box Vencimento Financeiro
oReport:Say(160, 60, "Vencimento", oFnt11N)  //"Vencimento"
oReport:Say(175, 60, "Financeiro", oFnt11N)	 //"Financeiro"

oReport:Line(120, 725, 120, 135)	
oReport:Say(115, 300, "Créditos de Operações com Planos de Saúde - (Subgrupo 123)", oFnt10c) //"Créditos de Operações com Planos de Saúde - (Subgrupo 123)"

oReport:Line(135, 500, 135, 135)	
oReport:Say(130, 160, "Contraprestação Pecuniária/Prêmios a Receber"	, oFnt10c)  //"Contraprestação Pecuniária/Prêmios a Receber"	

oReport:Say(145, 160, "Mensalidades/Faturas/Seguros a Receber"	, oFnt10c)  //"Mensalidades/Faturas/Seguros a Receber"	

oReport:box(150, 135, 175 , 275)   //144
oReport:Say(160, 140, "Planos Individuais/Familiares", oFnt10c)	//"Planos Individuais/Familiares"
oReport:Say(170, 140, "Mensalidades (Pess. Física)", oFnt10c)	//"Mensalidades (Pess. Física)"


oReport:box(150, 275, 175, 415) 
oReport:Say(160, 280, "Planos Coletivos", oFnt10c) //"Planos Coletivos"	
oReport:Say(170, 280, "Faturas (Pessoa Jurídica)"	, oFnt10c)  //"Faturas (Pessoa Jurídica)"		

                      
oReport:box(175, 135, 200, 205) 
oReport:Say(185, 136, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, 136, "Pré-Estabelecido", oFnt10c)  //"Pré-Estabelecido"	


oReport:box(175, 205, 200, 275)
oReport:Say(185, 206, "Preço" , oFnt10c)	//"Preço" 
oReport:Say(195, 206, "Pós-Estabelecido", oFnt10c)	//"Pós-Estabelecido"


oReport:box(175, 275, 200, 345) 
oReport:Say(185, 276, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, 276, "Pré-Estabelecido"	, oFnt10c)  //"Pré-Estabelecido"	


oReport:box(175, 345, 200, 415) 
oReport:Say(185, 346, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, 346, "Pós-Estabelecido", oFnt10c)  //"Pós-Estabelecido"


//Box Linha dos vencimentos
oReport:box(200, 20, 215, 805)
oReport:Fillrect( {201, 21, 216, 804 }, oBrush1)		

nSom := 0
cStr := ""
For nI := 1 To 6 //Seis linhas de vencimentos e subtotal
	oReport:box(215 + nSom, 20, 240 + nSom, 805)
	nSom += 25
Next
oReport:Say(230, 23, "A vencer", oFnt10C) //"A vencer"
oReport:Say(255, 23, "Vencidos de 1 a 30 dias", oFnt10C) //"Vencidos de 1 a 30 dias"	
oReport:Say(280, 23, "Vencidos de 31 a 60 dias", oFnt10C) //"Vencidos de 31 a 60 dias"
oReport:Say(305, 23, "Vencidos de 61 a 90 dias", oFnt10C)  //"Vencidos de 61 a 90 dias"
oReport:Say(330, 23, "Vencidos a mais de 90 dias", oFnt10C)	 //"Vencidos a mais de 90 dias"
oReport:Say(355, 90, "SubTotal", oFnt10N)  //SubTotal


//Box Créditos a Receber de Administradoras de Benefícios
oReport:box(120, 415, 200, 480)   
oReport:Say(135, 416, "Créditos Receber", oFnt10c)	//"Créditos Receber"
oReport:Say(145, 416, "Administradoras", oFnt10c)	//"Administradoras"
oReport:Say(155, 416, "de Benefícios", oFnt10c)     //"de Benefícios" 	


//Box Participação dos Beneficiários em Eventos/ Sinistros
oReport:box(120, 480, 200, 545)   
oReport:Say(135, 481, "Participação", oFnt10c)	  //"Participação"
oReport:Say(145, 481, "dos Beneficiários", oFnt10c)	//"dos Beneficiários"	
oReport:Say(155, 481, "Eventos/ Sinistros", oFnt10c)	//"Eventos/ Sinistros"


//Box Créditos de Operadoras
oReport:box(120, 545, 200, 610)   
oReport:Say(135, 546, "Créditos de", oFnt10c)		//"Créditos de"
oReport:Say(145, 546, "Operadoras", oFnt10c)		//"Operadoras"	


//Box Outros Créditos de Operações com Planos
oReport:box(120, 610, 200, 675)   
oReport:Say(135, 611, "Outros Créditos", oFnt10c)	//"Outros Créditos"
oReport:Say(145, 611, "de Operações", oFnt10c)	//"de Operações"
oReport:Say(155, 611, "com Planos", oFnt10c)	//"com Planos"


//Box Total
oReport:box(120, 675, 200, 740)  
oReport:Say(165, 690, "TOTAL", oFnt11N)	//TOTAL


//Box Outros Créditos Não Relacionados com Planos  (Subgrupo 124)
oReport:box(120, 740, 200, 805)   
oReport:Say(135, 741, "Outros Créditos", oFnt10c)	//"Outros Créditos"		
oReport:Say(145, 741, "Não Relacionados", oFnt10c)	//"Não Relacionados"
oReport:Say(155, 741, "com Planos", oFnt10c)	//"com Planos"

//Box PPSC
oReport:box(380, 20, 405, 805 )  //Box principal
oReport:Say(393, 30, "PPSC", oFnt11N)	//PPSC
	
oReport:box(405, 20, 415, 805)	
oReport:Fillrect( {406, 21, 414, 804 }, oBrush1)	

oReport:box(415, 20, 440, 805)		
oReport:Say(433, 90, "SALDO", oFnt11N)  //"SALDO"


//Line das colunas
nSom := 0
For nI := 1 to 5
	oReport:Line(200, 135 + nSom, 365, 135 + nSom)
	oReport:Line(380, 135 + nSom, 440, 135 + nSom) //BOX PPSC
	nSom += 70
Next

nLinha := (135 + nSom - 5) //Diferença de 70 para 65
nSom := 0

For nI := 1 To 5
	oReport:Line(200, nLinha + nSom, 365, nLinha + nSom)
	oReport:Line(380, nLinha + nSom, 440, nLinha + nSom)
	nSom += 65
Next


//****************************
//Impressão dos Valores
//****************************
//***********COLUNAS de 1 a 8 e 10	
nTamLi := 0
For nI := 1 To 9 
	nSom 	:= 0
//	nTamLi	+= Iif ((nI <= 5), 70, Iif((nI < 9), 65, 130)) //130 pois pulamos a total,
	nTamLi	+= Iif ((nI <= 5), 63, Iif((nI < 9), 68, 130)) //70 pois pulamos a total
	nIniL	:= 203
	For nJ := 1 To 6  //6 linhas para preenchimento, sendo que a 6 linha é a soma das 5 anteriores
		
		// A primeira coluna do array aValores identifica o vencimento, então o contador está sempre valendo um a menos da coluna que precisamos
		If nJ == 6		// Linha de totalização			
			oReport:Say(230 + nSom, 66 + IIf(nI==1,54,nTamLi), PADL(Transform(aSomaCols[nI], Moeda),20), oFnt09T)  		
		Else
			oReport:Say(230 + nSom, 66 + IIf(nI==1,54,nTamLi), PADL(Transform(aValores[nJ, nI+1], Moeda),20), oFnt09L)
			aSomaCols[nI] += aValores[nJ, nI+1]  
		EndIf
		nSom += 25
	Next
Next		

//**** 9ª Coluna TOTAL ******
nSom 		:= 0
For nI := 1 To 5 //Temos apenas 8 colunas para ser consideradas na somatório, excluindo a coluna Outros Créditos Não Relacionados com Planos  (Subgrupo 124)
	nTotLin	:= 0
	For nJ := 1 to 8 //8 colunas que precISPm ser somadas individualmente
		// A primeira coluna do array aValores identifica o vencimento, então o contador está sempre valendo um a menos da coluna que precisamos
		nTotLin += aValores[nI, nJ+1]  //"SALDO"
	Next
	oReport:Say(230 + nSom, 657, PADL(Transform(nTotLin, Moeda),20), oFnt09L)  
	nSom += 25
	nSubTotlin += nTotLin
Next
oReport:Say(230 + nSom, 657, PADL(Transform(nSubTotlin, Moeda),20), oFnt09T)


//Preenchimento do PPSC - é a sexta linha do array aValores
nTamLi := 0
For nI := 1 To 9
	nTamLi	+= Iif ((nI <= 5), 63, Iif((nI < 9), 68, 130)) //130 pois pulamos a coluna Total, 
	oReport:Say(393, 66 + IIf(nI==1,54,nTamLi), PADL(Transform(aValores[6, nI+1], Moeda),20), oFnt09L)  
	
	// Imprimir Linha do Saldo
	// Soma a coluna de PPSC porque o valor da conta PPSC é negativo
	nSaldo := aSomaCols[nI] + aValores[6, nI+1]
	oReport:Say(433, 66 + IIf(nI==1,54,nTamLi), PADL(Transform(nSaldo, Moeda),20), oFnt09T)  

	nTotPDD += Iif((nI<9), aValores[6, nI+1], 0)
	Iif ((nI == 9), oReport:Say(393, 66 + (nTamLi -63), PADL(Transform(nTotPDD, Moeda),20), oFnt09L), '')  //Tiro 65, pois está com valor de 130 e a impressão é na 9ª coluna
	Iif ((nI == 9), oReport:Say(433, 66 + (nTamLi -63), PADL(Transform((nSubTotlin + nTotPDD), Moeda),20), oFnt09T), '')  //Tiro 65, pois está com valor de 130 e a impressão é na 9ª coluna
Next	

Return lRet


//------------------------------------------------------------------
/*/{Protheus.doc} PRI18IDSA

@description Imprime Idade de Saldos Ativo para DIOPS 2018
@author Roger C
@since 22/03/18
@version P12
@return Logico - Imprimiu ou não.

/*/
//------------------------------------------------------------------

Static Function PRI18IDSA(aValores)

LOCAL lRet		:= .T.
Local nCtItemPg	:= 0 // Contador de Itens por Página
Local nItem		:= 0
Local nLin		:= 0
Local aSomaCols	:= { 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 }	// Somatorio das Colunas de Valores em todos os Vencimentos
Local nI		:= 0
Local nJ		:= 0
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro
Local nTotlin	:= 0
Local nSubTotlin:= 0
Local nTotPDD	:= 0

Local nCol01	:= 020
Local nCol02	:= 135
Local nCol03	:= 195
Local nCol04	:= 255
Local nCol05	:= 315
Local nCol06	:= 375
Local nCol07	:= 435
Local nCol08	:= 495
Local nCol09	:= 555
Local nCol10	:= 615
Local nCol11	:= 675
Local nCol12	:= 745
Local nCol13	:= 805


oReport:box(100, nCol01, 365, nCol13 )  //Box principal
oReport:box(100, nCol01, 200, nCol02) //Box Vencimento Financeiro
oReport:Say(160, nCol01+40, "Vencimento", oFnt11N)  //"Vencimento"
oReport:Say(175, nCol01+40, "Financeiro", oFnt11N)	 //"Financeiro"


oReport:Line(120, 725, 120, 020)	
oReport:Say(115, nCol04+25, "Créditos de Operações com Planos de Saúde - (Subgrupo 123)", oFnt10c) //"Créditos de Operações com Planos de Saúde - (Subgrupo 123)"


oReport:Line(135, 500, 135, 135)	
oReport:Say(130, nCol02+25, "Contraprestação Pecuniária/Prêmios a Receber"	, oFnt10c)  //"Contraprestação Pecuniária/Prêmios a Receber"	


oReport:Say(145, nCol02+25, "Mensalidades/Faturas/Seguros a Receber"	, oFnt10c)  //"Mensalidades/Faturas/Seguros a Receber"	


oReport:box(150, nCol02, 175 , nCol04)   //144
oReport:Say(160, nCol02+5, "Planos Individuais/Familiares", oFnt10c)	//"Planos Individuais/Familiares"
oReport:Say(170, nCol02+5, "Mensalidades (Pess. Física)", oFnt10c)	//"Mensalidades (Pess. Física)"


oReport:box(150, nCol04, 175, nCol06) 
oReport:Say(160, nCol04+5, "Planos Coletivos", oFnt10c) //"Planos Coletivos"	
oReport:Say(170, nCol04+5, "Faturas (Pessoa Jurídica)"	, oFnt10c)  //"Faturas (Pessoa Jurídica)"		

                      
oReport:box(175, nCol02, 200, nCol03) 
oReport:Say(185, nCol02+1, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, nCol02+1, "Pré-Estabelecido", oFnt09c)  //"Pré-Estabelecido"	


oReport:box(175, nCol03, 200, nCol04)
oReport:Say(185, nCol03+1, "Preço" , oFnt10c)	//"Preço" 
oReport:Say(195, nCol03+1, "Pós-Estabelecido", oFnt09c)	//"Pós-Estabelecido"


oReport:box(175, nCol04, 200, nCol05) 
oReport:Say(185, nCol04+1, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, nCol04+1, "Pré-Estabelecido"	, oFnt09c)  //"Pré-Estabelecido"	


oReport:box(175, nCol05, 200, nCol06) 
oReport:Say(185, nCol05+1, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, nCol05+1, "Pós-Estabelecido", oFnt09c)  //"Pós-Estabelecido"


//Box Linha dos vencimentos
oReport:box(200, nCol01, 215, nCol13)
oReport:Fillrect( {201, nCol01+1, 216, nCol13-1 }, oBrush1)		

nSom := 0
cStr := ""
For nI := 1 To 6 //Seis linhas de vencimentos e subtotal
	oReport:box(215 + nSom, nCol01, 240 + nSom, nCol13)
	nSom += 25
Next
oReport:Say(230, nCol01+3, "A vencer", oFnt10C) //"A vencer"
oReport:Say(255, nCol01+3, "Vencidos de 1 a 30 dias", oFnt10C) //"Vencidos de 1 a 30 dias"	
oReport:Say(280, nCol01+3, "Vencidos de 31 a 60 dias", oFnt10C) //"Vencidos de 31 a 60 dias"
oReport:Say(305, nCol01+3, "Vencidos de 61 a 90 dias", oFnt10C)  //"Vencidos de 61 a 90 dias"
oReport:Say(330, nCol01+3, "Vencidos a mais de 90 dias", oFnt10C)	 //"Vencidos a mais de 90 dias"
oReport:Say(355, nCol01+70, "SubTotal", oFnt10N)  //SubTotal


//Box Créditos a Receber de Administradoras de Benefícios
oReport:box(120, nCol06, 200, nCOl07)   
oReport:Say(135, nCol06+1, "Crédito Receber", oFnt10c)	//"Créditos Receber"
oReport:Say(145, nCol06+1, "Administradoras", oFnt10c)	//"Administradoras"
oReport:Say(155, nCol06+1, "de Benefícios", oFnt10c)     //"de Benefícios" 	


//Box Participação dos Beneficiários em Eventos/ Sinistros
oReport:box(120, nCol07, 200, nCol08)   
oReport:Say(135, nCol07+1, "Participação", oFnt10c)	  //"Participação"
oReport:Say(145, nCol07+1, "dos Beneficiários", oFnt10c)	//"dos Beneficiários"	
oReport:Say(155, nCol07+1, "Eventos/ Sinistros", oFnt10c)	//"Eventos/ Sinistros"


//Box Créditos de Operadoras
oReport:box(120, nCol08, 200, nCol10)   
oReport:Say(145, nCol08+1, "Créditos de Operadoras", oFnt10c)		//"Créditos de Operadoras"
//oReport:Say(145, 546, "Operadoras", oFnt10c)		//"Operadoras"	
                      
oReport:box(175, nCol08, 200, nCol09) 
oReport:Say(185, nCol08+1, "Preço", oFnt10c)  //"Preço"
oReport:Say(195, nCol08+1, "Pré-Estabelecido", oFnt09c)  //"Pré-Estabelecido"	


oReport:box(175, nCol09, 200, nCol10)
oReport:Say(185, nCol09+1, "Preço" , oFnt10c)	//"Preço" 
oReport:Say(195, nCol09+1, "Pós-Estabelecido", oFnt09c)	//"Pós-Estabelecido"

//Box Outros Créditos de Operações com Planos
oReport:box(120, nCol10, 200, nCol11)   
oReport:Say(135, nCol10+1, "Outros Créditos", oFnt10c)	//"Outros Créditos"
oReport:Say(145, nCol10+1, "de Operações", oFnt10c)	//"de Operações"
oReport:Say(155, nCol10+1, "com Planos", oFnt10c)	//"com Planos"


//Box Total
oReport:box(120, nCol11, 200, nCol12)  
oReport:Say(165, nCol11+15, "TOTAL", oFnt11N)	//TOTAL


//Box Outros Créditos Não Relacionados com Planos  (Subgrupo 124)
oReport:box(120, nCol12, 200, nCol13)   
oReport:Say(135, nCol12+1, "Outros Créditos", oFnt10c)	//"Outros Créditos"		
oReport:Say(145, nCol12+1, "Não Relacionado", oFnt10c)	//"Não Relacionados"
oReport:Say(155, nCol12+1, "com Planos", oFnt10c)	//"com Planos"

//Box PPSC
oReport:box(380, nCol01, 405, nCol13 )  //Box principal
oReport:Say(393, nCol01+10, "PPSC", oFnt11N)	//PPSC
	
oReport:box(405, nCol01, 415, nCol13)	
oReport:Fillrect( {406, nCOl01+1, 414, nCol13-1 }, oBrush1)	

oReport:box(415, nCol01, 440, nCOl13)		
oReport:Say(433, nCOl01+70, "SALDO", oFnt11N)  //"SALDO"


//Line das colunas
For nI := 2 to 12
	nCol := &('nCol'+StrZero(nI,2))
	oReport:Line(200, nCol, 365, nCol)
	oReport:Line(380, nCol, 440, nCol) //BOX PPSC
Next

//****************************
//Impressão dos Valores
//****************************
//***********COLUNAS de 1 a 9 e 11	
For nI := 1 To 10 

	// A primeira coluna do array aValores identifica o vencimento, então o contador está sempre valendo um a menos da coluna que precisamos imprimir
	// Quando o contador nI chegar em 10 pulará para a coluna 12, porque a coluna 11 é a totalizadora de linha
	nCol	:= &('nCol'+StrZero(nI+IIf(nI==10,2,1), 2))
	nLin	:= 230

	For nJ := 1 To 6  //6 linhas para preenchimento, sendo que a 6 linha é a soma das 5 anteriores
		
		If nJ == 6		// Linha de totalização			
			oReport:Say(nLin, nCol, PADL(Transform(aSomaCols[nI], Moeda),14), oFnt09T)  		

		Else
			oReport:Say(nLin, nCol, PADL(Transform(aValores[nJ, nI+1], Moeda),14), oFnt09L)
			aSomaCols[nI] += aValores[nJ, nI+1]  
		EndIf
		nLin += 25
		
	Next
	
Next		

//**** 10ª Coluna TOTAL ******
nLin	:= 230
For nI := 1 To 5 //Temos apenas 9 colunas para ser consideradas na somatório, excluindo a coluna Outros Créditos Não Relacionados com Planos  (Subgrupo 124)
	nTotLin	:= 0
	For nJ := 1 to 9 //9 colunas que precisam ser somadas individualmente
		// A primeira coluna do array aValores identifica o vencimento, então o contador está sempre valendo um a menos da coluna que precisamos
		nTotLin += aValores[nI, nJ+1]
	Next
	oReport:Say(nLin, nCol11+1, PADL(Transform(nTotLin, Moeda),14), oFnt09L)  
	nLin += 25
	nSubTotlin += nTotLin
Next
oReport:Say(nLin, nCol11+1, PADL(Transform(nSubTotlin, Moeda),14), oFnt09T)


//Preenchimento do PPSC - é a sexta linha do array aValores
For nI := 1 To 10
	// A primeira coluna do array aValores identifica o vencimento, então o contador está sempre valendo um a menos da coluna que precisamos imprimir
	// Quando o contador nI chegar em 10 pulará para a coluna 12, porque a coluna 11 é a totalizadora de linha
	nCol	:= &('nCol'+StrZero(nI+IIf(nI==10,2,1), 2))
	oReport:Say(393, nCol, PADL(Transform(aValores[6, nI+1], Moeda),14), oFnt09L)  
	
	// Imprimir Linha do Saldo
	// Soma a coluna de PPSC porque o valor da conta PPSC é negativo
	nSaldo := aSomaCols[nI] + aValores[6, nI+1]
	oReport:Say(433, nCol, PADL(Transform(nSaldo, Moeda),14), oFnt09T)  

	nCol	:= &('nCol'+StrZero(nI+1, 2))
	nTotPDD += Iif((nI<10), aValores[6, nI+1], 0)
	Iif ((nI == 10), oReport:Say(393, nCol, PADL(Transform(nTotPDD, Moeda),14), oFnt09L), '') 
	Iif ((nI == 10), oReport:Say(433, nCol, PADL(Transform((nSubTotlin + nTotPDD), Moeda),14), oFnt09T), '')
Next

Return lRet

Static Function PLSDIDSA()
Local nCount	:= 0
Local aRetIDSA	:= 	{}						
Local cSql 		:= ""
Local lRet 		:= .T.

// Normativa RN 430 insere campos a partir da competencia 2018
If B3D->B3D_ANO < '2018'

	aRetIDSA	:= 	{	{'000', 0,0,0,0,0,0,0,0,0,0 },;		
						{'030', 0,0,0,0,0,0,0,0,0,0 },;
						{'060', 0,0,0,0,0,0,0,0,0,0 },;
						{'090', 0,0,0,0,0,0,0,0,0,0 },;
						{'099', 0,0,0,0,0,0,0,0,0,0 },;
						{'400', 0,0,0,0,0,0,0,0,0,0 } }	

	cSql := " SELECT B8G_VENCTO, B8G_INDPRE, B8G_INDPOS, B8G_COLPRE, B8G_COLPOS, B8G_CREADM, B8G_PARBEN, B8G_OUCROP, B8G_OUCRPL, B8G_OUTCRE "

Else
	aRetIDSA	:= 	{	{'000', 0,0,0,0,0,0,0,0,0,0,0 },;		
						{'030', 0,0,0,0,0,0,0,0,0,0,0 },;
						{'060', 0,0,0,0,0,0,0,0,0,0,0 },;
						{'090', 0,0,0,0,0,0,0,0,0,0,0 },;
						{'099', 0,0,0,0,0,0,0,0,0,0,0 },;
						{'400', 0,0,0,0,0,0,0,0,0,0,0 } }	

	cSql := " SELECT B8G_VENCTO, B8G_INDPRE, B8G_INDPOS, B8G_COLPRE, B8G_COLPOS, B8G_CREADM, B8G_PARBEN, B8G_OUCROP, B8G_CROPPO, B8G_OUCRPL, B8G_OUTCRE "
EndIf

cSql += " FROM " + RetSqlName("B8G")
cSql += " WHERE B8G_FILIAL = '" + xFilial("B8G") + "' " 
cSql += " AND B8G_CODOPE = '" + B3D->B3D_CODOPE + "' "
cSql += " AND B8G_CODOBR = '" + B3D->B3D_CDOBRI + "' "
cSql += " AND B8G_ANOCMP = '" + B3D->B3D_ANO + "' "
cSql += " AND B8G_CDCOMP = '" + B3D->B3D_CODIGO + "' "
cSql += " AND D_E_L_E_T_ = ' ' "
cSql += " ORDER BY B8G_VENCTO " 	
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBISP",.F.,.T.)
TcSetField("TRBISP", "B8G_INDPRE",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_INDPOS",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_COLPRE",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_COLPOS",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_CREADM",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_PARBEN",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_OUCROP",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_OUCRPL",  "N", 16, 2 )
TcSetField("TRBISP", "B8G_OUTCRE",  "N", 16, 2 )
If B3D->B3D_ANO >= '2018'
	TcSetField("TRBISP", "B8G_CROPPO",  "N", 16, 2 )
EndIf

If !TRBISP->(Eof())
	Do While !TRBISP->(Eof())
		nCount++
		nLinha	:= 0		// Linha do array em que se encaixa o registro
		Do Case
			Case TRBISP->B8G_VENCTO = '000'
				nLinha := 1
			Case TRBISP->B8G_VENCTO = '030'
				nLinha := 2
			Case TRBISP->B8G_VENCTO = '060'
				nLinha := 3
			Case TRBISP->B8G_VENCTO = '090'
				nLinha := 4
			Case TRBISP->B8G_VENCTO = '099'
				nLinha := 5
			OtherWise	// Case TRBISP->B8G_VENCTO = '400'
				nLinha := 6
		EndCase
		
		aRetIDSA[nLinha,2] := TRBISP->B8G_INDPRE
		aRetIDSA[nLinha,3] := TRBISP->B8G_INDPOS
		aRetIDSA[nLinha,4] := TRBISP->B8G_COLPRE
		aRetIDSA[nLinha,5] := TRBISP->B8G_COLPOS
		aRetIDSA[nLinha,6] := TRBISP->B8G_CREADM
		aRetIDSA[nLinha,7] := TRBISP->B8G_PARBEN
		aRetIDSA[nLinha,8] := TRBISP->B8G_OUCROP
		If B3D->B3D_ANO < '2018'
			aRetIDSA[nLinha,9] := TRBISP->B8G_OUCRPL
			aRetIDSA[nLinha,10]:= TRBISP->B8G_OUTCRE  			
		Else
			aRetIDSA[nLinha,9] := TRBISP->B8G_CROPPO
			aRetIDSA[nLinha,10]:= TRBISP->B8G_OUCRPL
			aRetIDSA[nLinha,11]:= TRBISP->B8G_OUTCRE  			
		EndIf
		TRBISP->(DbSkip())		

	EndDo
EndIf
TRBISP->(DbCloseArea())
	
Return( { nCount>0 , aRetIDSA } )


