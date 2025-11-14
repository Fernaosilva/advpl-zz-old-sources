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

STATIC oFnt10C 		:= TFont():New("Arial",10,10,,.f., , , , .t., .f.)
STATIC oFnt10N 		:= TFont():New("Arial",10,10,,.T., , , , .t., .f.)
STATIC oFnt11N 		:= TFont():New("Arial",11,11,,.T., , , , .t., .f.)
STATIC oFnt12N 		:= TFont():New("Arial",14,14,,.T., , , , .t., .f.)
STATIC oFnt09C 		:= TFont():New("Arial",9,9,,.f., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("Arial",18,18,,.t., , , , .t., .f.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSRDIP³ Autor ³Roberto Arruda       	³ Data ³02/02/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geração de arquivo PDF. DIOPS - Distribuição Saldos Pagar  ³±±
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

Function PLSRDIP(lWeb,aParWeb,cDirPath,cBenefLog)

Local aResult := {}
Local nOpca			:= 0
Local aSays			:= {}
Local aButtons		:= {}
Local cCadastro		:= STR0001 //"DIOPS - Distribuição dos Saldos de Contas a Pagar"

DEFAULT lWeb			:= .f.
DEFAULT aParWeb		:= {}
DEFAULT cDirPath		:= lower(getMV("MV_RELT"))
DEFAULT cBenefLog	  	:= ""

PRIVATE cTitulo 		:= "Idade de Saldos - Pagar"
PRIVATE oReport     	:= nil
PRIVATE cFileName		:= "idade_saldos_pagar"+CriaTrab(NIL,.F.)

//aResult := PLSRDIQRP() //Executa Query e retorna array com resultado.


Private cPerg		:= "PLSRDIPR"


/*
aadd(aSays,STR0047 ) //"Esta rotina efetua a geração do arquivo PDF da DIOPS - Distribuição dos Saldos de Contas a Pagar."
aadd(aSays,STR0048 ) //"Informar o parâmetro antes de executar a rotina."
 

Aadd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
Aadd(aButtons, { 1,.T.,{|| nOpca:= 1, FechaBatch()}} )
Aadd(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch(cCadastro,aSays,aButtons)*/

If  Pergunte("PLSRDIPR",.T.)//nOpca == 1
	If Empty(MV_PAR01)
		MsgInfo(STR0002,STR0001) //"Parâmetro não informado, por favor informar."#"DIOPS - Distribuição dos Saldos de Contas a Pagar"
	else
		Processa( {|| aResult := PLSRDIQRP(nOpca)}, STR0001) //
		
		oReport := FWMSPrinter():New(cFileName,IMP_PDF,.f.,nil,.t.,nil,@oReport,nil,nil,.f.,.f.,.t.)
		
		oReport:lInJob  	:= lWeb
		oReport:lServer 	:= lWeb
		oReport:cPathPDF	:= cDirPath
		
		oReport:setDevice(IMP_PDF)
		oReport:setResolution(72)
		oReport:SetLandscape()
		oReport:SetPaperSize(9)
		oReport:setMargin(10,10,10,10)
		
		IF !lWeb
			oReport:Setup()  //Tela de configurações
		ENDIF
		
		lRet := PLSDIPRL(aResult) //Recebe Resultado da Query e Monta Relatório 
		
		//lRet := PLSDIDIDA(oReport,lWeb,aParWeb,cBenefLog)
		
		if lRet
			aRet := {cFileName+".pdf",""}
		else
			aRet := {"",""}
		endif
		
		IF (lRet)
			oReport:EndPage()
			oReport:Print()
		ENDIF	
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Checa se o arquivo PDF esta ponto para visualizacao na web 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		if lWeb
			PLSCHKRP(cDirPath, cFileName+".pdf")
		endIf
	endif
endif

return 

Function PLSDIPRL(aValores)

LOCAL cMsg			:= ""
LOCAL lRet			:= .T.
Local nI			:= 0
Local nSom			:= 0
Local nLinha		:= 0
Local cValor 		:= ""
Local oBrush1 	:= TBrush():New( , RGB(224,224,224))  //Cinza claro

Local aTotais       := {0,0,0,0,0,0,0,0,0,0,0,0}
//Local aTotais       := {1,2,3,4,5,6,7,8,9,10,11,12}
Local nValor 		:= 0

oReport:StartPage()

//Logotipo ANS
cBMP	:= "lgdiopsidr.bmp"

If File("lgdiopsidr" + FWGrpCompany() + FWCodFil() + ".bmp")
	cBMP :=  "lgdiopsidr" + FWGrpCompany() + FWCodFil() + ".bmp" 
ElseIf File("lgdiopsidr" + FWGrpCompany() + ".bmp")
	cBMP :=  "lgdiopsidr" + FWGrpCompany() + ".bmp" 
EndIf

oReport:SayBitmap(40, 25, cBMP, , 50,150)

oReport:box(30, 20, 375, 805 )  //Box principal
oReport:box(30, 20, 100, 805)	//Box Titulo
oReport:Say(75, 300, STR0001, oFnt14N)  //"DISTRIBUIÇÃO DOS SALDOS DE CONTAS A PAGAR"

oReport:SayBitmap(40, 25, cBMP, , 50,150)

oReport:box(100, 20, 200, 135) //Box Vencimento Financeiro
oReport:Say(160, 60, STR0042, oFnt11N)  //"Vencimento"
oReport:Say(175, 60, STR0043, oFnt11N)	 //"Financeiro"

oReport:box(100, 135, 175 , 580)   //580 Largura
oReport:Say(120, 250, STR0044, oFnt12N) //"Débitos de Operações com Planos de Saúde"

oReport:box(100, 580, 175 , 805)   
oReport:Say(112, 590, STR0045, oFnt12N) //"Outros Débitos Não Relacionados com"
oReport:Say(125, 650, STR0046, oFnt12N) //"Planos de Saúde"


oReport:box(130, 135, 200, 190) 
oReport:Say(155, 138, STR0003, oFnt10c)  //"Eventos/"
oReport:Say(165, 138, STR0004, oFnt10c)  //"Sinistros a"
oReport:Say(175, 138, STR0005, oFnt10c)  //"Liquidar"
oReport:Say(185, 138, STR0006, oFnt10c)  //"(SUS)"	


oReport:box(130, 190, 200, 245)
oReport:Say(155, 193, STR0003, oFnt10c)	//"Eventos/"
oReport:Say(165, 193, STR0004, oFnt10c)	//"Sinistros a"  
oReport:Say(175, 193, STR0005, oFnt10c)	//"Liquidar"


oReport:box(130, 245, 200, 300) 
oReport:Say(155, 248, STR0007, oFnt10c)  //"Comercializ"
oReport:Say(165, 248, STR0008, oFnt10c)  //"ação sobre"
oReport:Say(175, 248, STR0009, oFnt10c)  //"operações"	


oReport:box(130, 300, 200, 355) 
oReport:Say(155, 303, STR0010, oFnt10c)  //"Débitos"
oReport:Say(165, 303, STR0011, oFnt10c)  //"com"
oReport:Say(175, 303, STR0012, oFnt10c)  //"operadoras"

oReport:box(130, 355, 200, 410) 
oReport:Say(155, 358, STR0013, oFnt10c)  //"Outros"
oReport:Say(165, 358, STR0014, oFnt10c)  //"Débitos de"
oReport:Say(175, 358, STR0015, oFnt10c)  //"Operações"
oReport:Say(185, 358, STR0016, oFnt10c)  //"com Planos"


oReport:box(130, 410, 200, 465) 
oReport:Say(155, 413, STR0017, oFnt10c)  //"Tributos e"
oReport:Say(165, 413, STR0018, oFnt10c)  //"Encargos a"
oReport:Say(175, 413, STR0019, oFnt10c)  //"Recolher"


oReport:box(130, 465, 200, 520) 
oReport:Say(155, 468, STR0020, oFnt10c)  //"Depósitos de"
oReport:Say(165, 468, STR0021, oFnt10c)  //"Beneficiários -"
oReport:Say(175, 468, STR0022, oFnt10c)  //"Contraprest/"
oReport:Say(185, 468, STR0023, oFnt10c)  //"Seguros"
oReport:Say(195, 468, STR0024, oFnt10c)  //"Recebidos"

oReport:box(130, 520, 200, 580) 
oReport:Say(170, 540, STR0025, oFnt10c)  //"Total"


//Outros débitps não relacionados com Plano de Saúde

oReport:box(130, 580, 200, 635) 
oReport:Say(155, 583, STR0026, oFnt10c)  //"Prestadores"
oReport:Say(165, 583, STR0027, oFnt10c)  //"de Serv. de"
oReport:Say(175, 583, STR0028, oFnt10c)  //"Assistência"
oReport:Say(185, 583, STR0029, oFnt10c)  //"a Saúde"

oReport:box(130, 635, 200, 690) 
oReport:Say(155, 638, STR0030, oFnt10c)  //"Débitos com"
oReport:Say(165, 638, STR0031, oFnt10c)  //"Aquisição de"
oReport:Say(175, 638, STR0032, oFnt10c)  //"Carteira"

oReport:box(130, 690, 200, 745) 
oReport:Say(155, 693, STR0013, oFnt10c)  //"Outros"
oReport:Say(165, 693, STR0033, oFnt10c)  //"Débitos a"
oReport:Say(175, 693, STR0034, oFnt10c)  //"Pagar"

oReport:box(130, 745, 200, 805) 
oReport:Say(170, 765, STR0025, oFnt10c)  //"Total"

//Box Linha dos vencimentos
oReport:box(200, 20, 215, 805)
oReport:Fillrect( {201, 21, 216, 804 }, oBrush1)		
	
oReport:box(215, 20, 240, 805)
oReport:Say(228, 23, STR0035, oFnt10N) //"A vencer"


oReport:box(240, 20, 265, 805)
oReport:Say(253, 23, STR0036, oFnt10N) //"Vencidos de 1 a 30 dias"


oReport:box(265, 20, 290, 805)
oReport:Say(278, 23, STR0037, oFnt10N) //"Vencidos de 31 a 60 dias"

	
oReport:box(290, 20, 315, 805)
oReport:Say(303, 23, STR0038, oFnt10N)  //"Vencidos de 61 a 90 dias"

		
oReport:box(315, 20, 340, 805)
oReport:Say(328, 23, STR0039, oFnt10N)	 //"Vencidos de 91 a 120 dias"

oReport:box(340, 20, 365, 805)
oReport:Say(353, 23, STR0040, oFnt10N)	 //"Vencidos a mais de 120 dias"
	
			
oReport:box(365, 20, 390, 805)
oReport:Say(378, 90, STR0041, oFnt10N)  //Saldos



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
	oReport:Say(228, 136 + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(228, 136  + nSom, cValToChar(nValor), oFnt11N)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[1][nI]
	oReport:Say(228, nLinha + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor
Next

oReport:Say(228, nLinha  + nSom + 1, cValToChar(nValor), oFnt11N)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//**************** Linha dos "VENCIDOS de 1 a 30 dias" ********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[2][nI]
	oReport:Say(253, 136 + nSom, cValtoChar(cValor), oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(253, 136  + nSom, cValToChar(nValor), oFnt11N)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0


For nI := 9 To 11
	cValor := aValores[2][nI]
	oReport:Say(253, nLinha + nSom, cValtoChar(cValor), oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor
Next

oReport:Say(253, nLinha  + nSom + 1, cValToChar(nValor), oFnt11N)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//************************** Linha dos "VENCIDOS de 31 a 60 dias" ********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[3][nI]
	oReport:Say(278, 136 + nSom, cValtoChar(cValor), oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(278, 136  + nSom, cValToChar(nValor), oFnt11N)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[3][nI]
	oReport:Say(278, nLinha + nSom, cValtoChar(cValor), oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor	
	
Next

oReport:Say(278, nLinha  + nSom + 1, cValToChar(nValor), oFnt11N)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//************************** Linha dos "VENCIDOS de 61 a 90 dias" **************************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[4][nI]
	oReport:Say(303, 136 + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor	
Next

oReport:Say(303, 136  + nSom, cValToChar(nValor), oFnt11N)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[4][nI]
	oReport:Say(303, nLinha + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor	
Next

oReport:Say(303, nLinha  + nSom + 1, cValToChar(nValor), oFnt11N)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//************************** Linha dos "VENCIDOS a MAIS de 90 dias" *********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[5][nI]
	oReport:Say(328, 136 + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor
Next

oReport:Say(328, 136  + nSom, cValToChar(nValor), oFnt11N)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[5][nI]
	oReport:Say(328, nLinha + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor	
Next

oReport:Say(328, nLinha  + nSom + 1, cValToChar(nValor), oFnt11N)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//********************** Linha dos "VENCIDOS a MAIS de 90 dias" ***********************
nSom := 0
nValor:= 0
For nI := 2 to 8
	cValor := aValores[6][nI]
	oReport:Say(353, 136 + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI -1] := aTotais[nI - 1] + cValor				
Next

oReport:Say(353, 136  + nSom, cValToChar(nValor), oFnt11N)  //"Total"
nSom += 65
aTotais[nI-1] := aTotais[nI-1] + nValor

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0
nValor := 0

For nI := 9 To 11
	cValor := aValores[6][nI]
	oReport:Say(353, nLinha + nSom, cValtoChar(cValor)/*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
	nValor := nValor + cValor
	aTotais[nI] := aTotais[nI] + cValor
Next

oReport:Say(353, nLinha  + nSom + 1, cValToChar(nValor), oFnt11N)  //"Total"
aTotais[nI] := aTotais[nI] + nValor

//****************** Linha do SALDO ***********************
nSom := 0
For nI := 1 to 7
	oReport:Say(378, 136 +  nSom, cValToChar(aTotais[nI]) /*"1234567890123"*/, oFnt11N)  //"SALDO"
	nSom += 55
Next

oReport:Say(378, 136  + nSom, cValToChar(aTotais[8]), oFnt11N)  //"Total"
nSom += 65

nLinha := (136 + nSom - 5) //Diferença de 70 para 65
nSom := 0

For nI := 9 To 12
	oReport:Say(378, nLinha + nSom, cValToChar(aTotais[nI]), oFnt11N)  //"SALDO"
	nSom += 55
Next

return lRet



Function PLSRDIQRP(nOpca)
Local cCadastro		:= STR0001 //"DIOPS - Distribuição dos Saldos de Contas a Pagar"

Local nCateg := 0
Local nSaldo := 0
Local nData  := 0
Local nVenc  := 0	
local aAux   := {}
Local lReembolso:= .F.
Local lJob :=.T.
Local lRPC	:= .T.
Local lHelp := .F.
Local cCodInt := PLSINTPAD()
Local cCodPad := Subs(AllTrim(GetMv("MV_PLSCDCO")),1,2)
Local cCodPro := Subs(AllTrim(GetMv("MV_PLSCDCO")),3,16)
Local cBanco := Alltrim(Upper(TCGetDb()))
Local nTipTit := 0
		
Local aRetSalPag	:= {;
{  0,0,0,0,0,0,0,0,0,0,0 },;
{ 30,0,0,0,0,0,0,0,0,0,0},;
{ 60,0,0,0,0,0,0,0,0,0,0},;
{ 90,0,0,0,0,0,0,0,0,0,0},;
{120,0,0,0,0,0,0,0,0,0,0},;
{121,0,0,0,0,0,0,0,0,0,0},}

//If  nOpca == 1
	If Empty(MV_PAR01)
		MsgInfo(STR0002,STR0001) //"Parâmetro não informado, por favor informar."#"DIOPS - Distribuição dos Saldos de Contas a Pagar"
	Else
	
		// Query principal na Composição dos Itens da Guia
		
		cQuery	:= "SELECT BD7.BD7_CODRDA, BD7.BD7_ANOPAG, BD7.BD7_MESPAG,  BD7.BD7_OPELOT, BD7.BD7_NUMLOT, "
		cQuery	+= "		   SUM(ISNULL(BD7.BD7_VLRPAG, BD7.BD7_VLRAPR)) VALBD7,							"
		cQuery	+= "		   BMR_CODRDA, BMR_OPELOT, BMR_ANOLOT, BMR_MESLOT, BMR_NUMLOT,					"
		cQuery	+= "		   SUM(BMR_VLRPAG) VALBMR,														"
			
		cQuery	+= "		   BMS_CODRDA, BMS_OPELOT, BMS_ANOLOT, BMS_MESLOT, BMS_NUMLOT,					"
		cQuery	+= "		   SUM(BMS_VLRPAG) VALBMS,														"
			
		cQuery	+= "		   CT2_DEBITO,  CT2_CREDIT, CV3_TABORI,CV3_RECORI								"
						
		cQuery	+= "      FROM "+RetSqlName("CV3")+" CV3 "
		
		
		cQuery	+= "        INNER JOIN "+RetSqlName("CT2")+" CT2 "
		cQuery	+= "			ON CONVERT(Int,CV3_RECDES) = CT2.R_E_C_N_O_"
		cQuery	+= "            AND CT2_FILIAL='"+xFilial("CT2")+"' "
		
		cQuery	+= "            AND CT2_DATA <= '"+DtoS(MV_PAR01)+"' " 		
		cQuery	+= "			AND CT2.D_E_L_E_T_='' "
			
		cQuery	+= "        LEFT JOIN "+RetSqlName("BD7")+" BD7 "		
		cQuery	+= "			ON  BD7.R_E_C_N_O_  = CONVERT(Int,CV3_RECORI)"
		cQuery	+= "            AND BD7_FILIAL='"+xFilial("BD7")+"' "
		cQuery	+= "			AND	BD7_SITUAC='1' "
		cQuery	+= "			AND CV3.CV3_TABORI = 'BD7' "
		cQuery	+= "			AND (BD7_FASE < '4' OR ( BD7_FASE='4' AND BD7_VLRPAG > 0  )) " 
		cQuery	+= "			AND BD7.D_E_L_E_T_='' "
				
		cQuery	+= "        LEFT JOIN "+RetSqlName("BMR")+" BMR "
		cQuery	+= "			ON BMR.BMR_FILIAL ='"+xFilial("BMR")+"' "
		cQuery	+= "			AND BMR.R_E_C_N_O_  = CONVERT(Int,CV3_RECORI) "
		cQuery	+= "			AND CV3.CV3_TABORI = 'BMR' "
		cQuery	+= "			AND BMR.D_E_L_E_T_='' "
			
		cQuery	+= "        LEFT JOIN "+RetSqlName("BMS")+" BMS "
		cQuery	+= "			ON  BMS.BMS_FILIAL ='"+xFilial("BMS")+"' " 
		cQuery	+= "			AND BMS.R_E_C_N_O_  = CONVERT(Int,CV3_RECORI) "
		cQuery	+= "			AND CV3.CV3_TABORI = 'BMS' "
		cQuery	+= "			AND BMS.D_E_L_E_T_='' "
			
		cQuery	+= "	  WHERE CV3.CV3_FILIAL ='"+xFilial("CV3")+"' " 
		cQuery	+= "		AND	(CV3.CV3_TABORI = 'BD7' or CV3.CV3_TABORI = 'SE2' or CV3.CV3_TABORI = 'BMR' or CV3.CV3_TABORI = 'BMS') "
		cQuery	+= "		AND CV3.D_E_L_E_T_= '' "
		cQuery	+= "		AND (SUBSTRING(CT2.CT2_DEBITO, 1, 2) = '21'  or "
		cQuery	+= "			SUBSTRING(CT2.CT2_CREDIT, 1, 2) = '21') "
			
		cQuery	+= "	group by BD7_CODRDA, BD7_ANOPAG, BD7_MESPAG, BD7_OPELOT, BD7_NUMLOT, "
		cQuery	+= "			 BMR_CODRDA, BMR_OPELOT, BMR_ANOLOT, BMR_MESLOT, BMR_NUMLOT, "
		cQuery	+= "			 BMS_CODRDA, BMS_OPELOT, BMS_ANOLOT, BMS_MESLOT, BMS_NUMLOT, "
		cQuery	+= "			 CT2_DEBITO, CT2_CREDIT, CV3_TABORI, CV3_RECORI "
		
		
		cQuery := ChangeQuery(cQuery)

		If Select("TRBBD7") > 0
			TRBBD7->(DbCloseArea())
		EndIf
		
		TCQUERY cQuery New Alias "TRBBD7"
					
		DbSelectArea( "TRBBD7" )
		TRBBD7->(DbGoTop())
		
		ProcRegua(TRBBD7->(RECCOUNT()))
		
		While TRBBD7->(!Eof())
		
			cQuery	:= "   SELECT SE2PAI.E2_VENCREA, SE2PAI.E2_PREFIXO, SE2PAI.E2_NUM, SE2PAI.E2_PARCELA, SE2PAI.E2_TIPO," 
			cQuery	+= "          SE2PAI.E2_FORNECE, SE2PAI.E2_LOJA, SE2PAI.E2_VALOR, SE2PAI.E2_NATUREZ, "
			 
			cQuery	+= "          SE2FIL.E2_VENCREA VENCREAFIL, SE2FIL.E2_PREFIXO PREFIXOFIL, SE2FIL.E2_NUM NUMFIL, SE2FIL.E2_PARCELA PARCELAFIL,"
			cQuery	+= "          SE2FIL.E2_TIPO TIPOFIL, SE2FIL.E2_FORNECE FORNECEFIL, SE2FIL.E2_LOJA LOJAFIL, SE2FIL.E2_VALOR VALORFIL, SE2FIL.E2_NATUREZ NATUREZFIL"
			
			
			cQuery	+= "     from "+RetSqlName("SE2")+" SE2PAI"

			cQuery	+= " LEFT JOIN "+RetSqlName("FI8")+" FI8"
			cQuery	+= "   ON FI8.FI8_PRFORI = SE2PAI.E2_PREFIXO" 
			cQuery	+= "   AND FI8.FI8_NUMORI = SE2PAI.E2_NUM "
			cQuery	+= "   AND FI8.FI8_PARORI = SE2PAI.E2_PARCELA" 
			cQuery	+= "   AND FI8.FI8_TIPORI = SE2PAI.E2_TIPO "
			cQuery	+= "   AND FI8.FI8_LOJORI = SE2PAI.E2_LOJA" 
				
			cQuery	+= " LEFT JOIN "+RetSqlName("SE2")+" SE2FIL"
			cQuery	+= " ON SE2FIL.E2_PREFIXO  = FI8.FI8_PRFDES" 
			cQuery	+= " AND SE2FIL.E2_NUM  = FI8.FI8_NUMDES "
			cQuery	+= " AND SE2FIL.E2_PARCELA = FI8.FI8_PARDES"
			cQuery	+= " AND SE2FIL.E2_TIPO = FI8. FI8_TIPDES "
			cQuery	+= " AND SE2FIL.E2_LOJA = FI8.FI8_LOJDES "
			cQuery	+= " AND SUBSTRING(SE2FIL.E2_EMISSAO, 1, 6) <= '"+STRZERO(YEAR(MV_PAR01),4)+STRZERO(MONTH(MV_PAR01),2)+"' " 

 		    cQuery	+= "  AND SE2PAI.E2_TIPO NOT IN  ('AB-','FB-','FC-','IR-','IN-','IS-','PI-','CF-','CS-','FU-','FE-','PR ','PA ','TXA') "
			cQuery	+= " Where SUBSTRING(SE2PAI.E2_EMISSAO, 1, 6) <= '"+STRZERO(YEAR(MV_PAR01),4)+STRZERO(MONTH(MV_PAR01),2)+"' " 
 		    cQuery	+= "  AND SE2PAI.D_E_L_E_T_='' "
 		    
 		    if TRBBD7->CV3_TABORI = 'BD7'
 		    
 		    	cQuery	+= " AND SE2PAI.E2_ANOBASE='" +  TRBBD7->BD7_ANOPAG  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_MESBASE='" +  TRBBD7->BD7_MESPAG  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_PLOPELT='" +  TRBBD7->BD7_OPELOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_PLLOTE='"  +  TRBBD7->BD7_NUMLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_CODRDA='"  +  TRBBD7->BD7_CODRDA  + "'"
 		    
 		    elseif TRBBD7->CV3_TABORI = 'BMR'

 		    	cQuery	+= " AND SE2PAI.E2_ANOBASE='" +  TRBBD7->BMR_ANOLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_MESBASE='" +  TRBBD7->BMR_MESLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_PLOPELT='" +  TRBBD7->BMR_OPELOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_PLLOTE='"  +  TRBBD7->BMR_NUMLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_CODRDA='"  +  TRBBD7->BMR_CODRDA  + "'"

 		    elseif TRBBD7->CV3_TABORI = 'BMS'

 		    	cQuery	+= " AND SE2PAI.E2_ANOBASE='" +  TRBBD7->BMS_ANOLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_MESBASE='" +  TRBBD7->BMS_MESLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_PLOPELT='" +  TRBBD7->BMS_OPELOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_PLLOTE='"  +  TRBBD7->BMS_NUMLOT  + "'"
 		    	cQuery	+= " AND SE2PAI.E2_CODRDA='"  +  TRBBD7->BMS_CODRDA  + "'"

 		    elseif TRBBD7->CV3_TABORI = 'SE2'

 		    	cQuery	+= " AND SE2PAI.R_E_C_N_O_ ='" +  TRBBD7->CV3_RECORI  + "'"
 		    	 		    	 		    	 		    
 		    endif
 		    
 		    cQuery := ChangeQuery(cQuery)

 		    If Select("TRBSE2") > 0
 		    	TRBSE2->(DbCloseArea())
 		    EndIf
		
 		    TCQUERY cQuery New Alias "TRBSE2"
					
 		    DbSelectArea( "TRBSE2" )
 		    TRBSE2->(DbGoTop())
		
 		    if TRBSE2->(!Eof()) //Caso possua Títulos
	 		    While TRBSE2->(!Eof()) 
	 		    
	 		    	if TRBSE2->NUMFIL <> nil .and. alltrim(TRBSE2->NUMFIL) <> ""
	 		    		nTipTit := 2
	 		    		
	 		    		cPrefixo  	  := TRBSE2->PREFIXOFIL
	 		    		cNum      	  := TRBSE2->NUMFIL
	 		    		cParcela  	  := TRBSE2->PARCELAFIL
	 		    		cTipo     	  := TRBSE2->TIPOFIL
	 		    		cNatureza 	  := TRBSE2->NATUREZFIL
	 		    		cFornecedor   := TRBSE2->FORNECEFIL
	 		    		cLoja         := TRBSE2->LOJAFIL
	 		    		nValorPai	  := TRBSE2->E2_VALOR
	 		    		dDtVencimento := TRBSE2->VENCREAFIL
	 		    		
	 		    	else
	 		    	
	 		    		nTipTit := 1
	 		    		
	 		    		cPrefixo	  := TRBSE2->E2_PREFIXO
	 		    		cNum		  := TRBSE2->E2_NUM
	 		    		cParcela	  := TRBSE2->E2_PARCELA
	 		    		cTipo	 	  := TRBSE2->E2_TIPO
	 		    		cNatureza	  := TRBSE2->E2_NATUREZ
	 		    		cFornecedor	  := TRBSE2->E2_FORNECE
	 		    		cLoja		  := TRBSE2->E2_LOJA
	 		    		nValorPai	  := TRBSE2->E2_VALOR
	 		    		dDtVencimento := TRBSE2->E2_VENCREA
	 		    	
	 		    	endif
	 		    	
	 		    	if TRBBD7->BD7_CODRDA <> nil 
	 		    		nValorBD7 := TRBBD7->VALBD7
	 		    		cCodRda   := TRBBD7->BD7_CODRDA
	 		    	elseif TRBBD7->BMR_CODRDA <> nil
	 		    		nValorBD7 := TRBBD7->VALBMR
	 		    		cCodRda   := TRBBD7->BMR_CODRDA
	 		    	elseif TRBBD7->BMS_CODRDA <> nil
	 		    		nValorBD7 := TRBBD7->VALBMS
	 		    		cCodRda   := TRBBD7->BMS_CODRDA
	 		    	else
	 		    		nValorBD7 := TRBSE2->E2_VALOR 	  	
	 		    	endif
	 		    
	 		        aRetSalPag := PLSRMNT(TRBBD7->CT2_DEBITO, TRBBD7->CT2_CREDIT, aRetSalPag, MV_PAR01, nTipTit /*0-Sem Titulo; 1 - Pai; 2 - Filho*/, cPrefixo, cNum, cParcela,; 
				           cTipo, cNatureza, cFornecedor, cLoja, nValorBD7, nValorPai, dDtVencimento, cCodRda)
				           
				    TRBSE2->(DbSkip())
	 		    enddo
	 		else //Se não possuir títulos
	 		
	 			nTipTit := 0
	 			
		    	cPrefixo	  := ""
	 		    cNum		  := ""
	 		    cParcela	  := ""
	 		    cTipo	 	  := ""
	 		    cNatureza	  := ""
	 		    cFornecedor	  := ""
	 		    cLoja		  := ""
	 		    
	 		    
	 		    if TRBBD7->BD7_CODRDA <> nil 
	 		    	nValorBD7 := TRBBD7->VALBD7
	 		    	cCodRda   := TRBBD7->BD7_CODRDA
	 		    elseif TRBBD7->BMR_CODRDA <> nil
	 		    	nValorBD7 := TRBBD7->VALBMR
	 		    	cCodRda   := TRBBD7->BMR_CODRDA
	 		    elseif TRBBD7->BMS_CODRDA <> nil
 		    		nValorBD7 := TRBBD7->VALBMS
 		    		cCodRda   := TRBBD7->BMS_CODRDA
 		    	else
 		    		nValorBD7 := TRBSE2->E2_VALOR 	  	
 		    	endif
	 		    	 			
	 			//aRetSalPag := PLSRMNT(cContaDebito, cContaCredito, aRetSalPag, dDtReferencia, nTipTit /*0-Sem Titulo; 1 - Pai; 2 - Filho*/, cPrefixo, cNum, cParcela,; 
				//        cTipo, cNatureza, cFornecedor, cLoja, TRBBD7->, nValorPai, "" /*dDtVencimento*/, cCodRda) 		
				
	 		    aRetSalPag := PLSRMNT(TRBBD7->CT2_DEBITO, TRBBD7->CT2_CREDIT, aRetSalPag, MV_PAR01, nTipTit /*0-Sem Titulo; 1 - Pai; 2 - Filho*/, cPrefixo, cNum, cParcela,; 
				         cTipo, cNatureza, cFornecedor, cLoja, nValorBD7, nValorPai, dDtVencimento, cCodRda)				
				         
	 		endif
	 		TRBBD7->(DbSkip())
	 		IncProc()
 		enddo
 	endif    
//endif

return aRetSalPag

function PLSRMNT(cContaDebito, cContaCredito, aRetSalPag, dDtReferencia, nTipTit /*0-Sem Titulo; 1 - Pai; 2 - Filho*/, cPrefixo, cNum, cParcela,; 
				 cTipo, cNatureza, cFornecedor, cLoja, nValorBD7, nValorPai, dDtVencimento, cCodRda)
	
	Local lContaDebito := .F.
	Local nValorTot := 0
    Local aAux   := {}
    Local lReembolso:= .F.
    Local lJob :=.T.
    Local lRPC	:= .T.
    Local lHelp := .F.
    Local cCodInt := PLSINTPAD()
    Local cCodPad := Subs(AllTrim(GetMv("MV_PLSCDCO")),1,2)
    Local cCodPro := Subs(AllTrim(GetMv("MV_PLSCDCO")),3,16)
    Local nVenc
    Local nData
    Local nValorTot
    Local nCateg
	
	// 2- Eventos/ Sinistros a Liquidar - Contas 21111903/21112903
	If Subs(iif(alltrim(cContaDebito) <> "", cContaDebito, cContaCredito) ,1,8) $ '21111903/21112903'
		nCateg	:= 2
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 3- Comercialização sobre Operações - Conta 2134
	ElseIf Subs(cContaDebito,1,4) $ '2134'
		nCateg	:= 3
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 4- Débitos com Operadoras - Conta 2135
	ElseIf Subs(cContaDebito,1,4) $ '2135'
		nCateg	:= 4
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 5- Outros Débitos de Operações com Planos - Contas 2131 /2138
	ElseIf Subs(cContaDebito,1,4) $ '2131/2138'
		nCateg	:= 5
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 6 - Depósitos de Beneficiários - Contraprest/ Seguros Recebidos - Conta 2185
	ElseIf Subs(cContaDebito,1,4) $ '2185'
		nCateg	:= 6
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 7- Prestadores de Serv. de Assistência a Sáude - Subgrupo 214
	ElseIf Subs(cContaDebito,1,3) $ '214'
		nCateg	:= 7
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 8- Débitos com Aquisição de Carteira - Conta 2186
	ElseIf Subs(cContaDebito,1,4) $ '2186'
		nCateg	:= 8		
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 9- Outros Débitos a Pagar - Conta 2188				
	ElseIf Subs(cContaDebito,1,4) $ '2188'
		nCateg	:= 9		
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	// 10 - Eventos Sinistros a liquidar Sus
	ElseIf Subs(cContaDebito,1,8) $ '21111902/21112902'
		nCateg	:= 10
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	//11- Tributos e encargos
	ElseIf Subs(cContaDebito,1,3) $ '216'
		nCateg	:= 11
		lContaDebito := alltrim(cContaDebito) <> "" //Verifica se é conta de débito.
	EndIf

	if nCateg <> 0
			
		if nTipTit > 0 //Se achou título 
		
			nSaldoTit	:= SaldoTit(cPrefixo, cNum, cParcela, cTipo, cNatureza, 'P', cFornecedor, 1, ,;
			   					dDtReferencia,cLoja,,Nil,1) //Localizando saldo do título na data de referência.
			   					
			if nSaldoTit > 0 //Se na data de referência existir Saldo, significa que existe valor a ser pago.
				
				if nTipTit = 2 //Se for título filho, faz a conta proporcional
				 	if nValorBD7 > 0
				 		nValorTot := (nValorBD7/nValorPai)*nSaldoTit
				 	else
				 		nValorTot := nSaldoTit
				 	endif
				else 
					nValorTot := nSaldoTit
				endif
				
				nData := dDtReferencia - stod(dDtVencimento)
			endif
		else //Caso não exista título, recupera como data de vencimento a data de pagamento do calendario.
			nValorTot := nValorBD7
			
			aAux := PLSXVLDCAL(dDtReferencia/*Date()*/,cCodInt,lHelp,cCodPad,cCodPro,lRPC,cCodRda,lReembolso,lJob)
			
			if len(aAux) > 3 .and. alltrim(aAux[3]) <> ""
				nData := (dDtReferencia - ctod(aAux[3]) /*TRBSE2->E2_VENCREA */)
			else
				nData := 0 //Se não conseguir a data do calendário, joga como "A vencer". 
			endif
			
		Endif			
				
		If nData <= 0
			nVenc	:= 1		// Se ainda não venceu
		ElseIf nData <= 30 .and. nData >= 1
			nVenc	:= 2		// Vencidos de 1 a 30 dias
		ElseIf nData <= 60 .and. nData >= 31
			nVenc	:= 3		// Vencidos de 31 a 60 dias
		ElseIf nData <= 90 .and. nData >= 61
			nVenc	:= 4		// Vencidos de 61 a 90 dias
		ElseIf nData <= 120 .and. nData >= 91
			nVenc	:= 5		// Vencidos de 91 a 120 dias
		ElseIf nData >= 121
			nVenc 	:= 6		// Vencidos a mais de 120 dias
		EndIf				
				
		If nValorTot > 0 .and. nVenc > 0
		    if lContaDebito //Se for conta débito, soma no valor total. Se não, subtraí.
			   aRetSalPag[nVenc,nCateg] += nValorTot
			else
			   aRetSalPag[nVenc,nCateg] -= nValorTot
			endif
		EndIf
							
	endif
					
return aRetSalPag