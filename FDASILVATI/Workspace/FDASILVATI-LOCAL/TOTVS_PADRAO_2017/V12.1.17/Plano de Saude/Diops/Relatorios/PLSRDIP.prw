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

If  Pergunte("PLSRDIPR",.T.)//nOpca == 1
	If Empty(MV_PAR01)
		MsgInfo(STR0002,STR0001) //"Parâmetro não informado, por favor informar."#"DIOPS - Distribuição dos Saldos de Contas a Pagar"
	else
		Processa( {|| aResult := PLSRDIQRP(LastDay(MV_PAR01),.T.)}, STR0001) //
		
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
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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



Function PLSRDIQRP(dDtVcto,lMsg)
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

Local nValorBD7 := 0
Local nValorPai := 0
Local cCodRda
Local nRecTr1 := 0
Local cConta := ""
Local nCount := 0
Local aRetSalPag	:= {;
{  0,0,0,0,0,0,0,0,0,0,0 },;
{ 30,0,0,0,0,0,0,0,0,0,0},;
{ 60,0,0,0,0,0,0,0,0,0,0},;
{ 90,0,0,0,0,0,0,0,0,0,0},;
{120,0,0,0,0,0,0,0,0,0,0},;
{121,0,0,0,0,0,0,0,0,0,0},;
{999,0,0,0,0,0,0,0,0,0,0} }

Local cLastSE2	:= 0
Local aContas	:= {}
// Array default das contas do DIOPS
Local aDefDiops	:= {'',;
					'21111902,21112902',;
					'21111903,21112903',;
					'2134',;
					'2135',;
					'2131,2138',;
					'216',;
					'2185',;
					'214',;
					'2186',;
					'2188' }

Local aFields 	:= {}
Local nPos		:= 0
Local nVar		:= 0
Local nCta		:= 0
Local cQuery	:= ''
Local lMsSql	:= "MSSQL" $ Upper(TcGetDb())  

Default dDtVcto	:= LastDay(dDataBase)
Default lMsg	:= .T.

// Loop de colunas para preenchimento do array principal de valores do DIOPS
// valores de 2 a 11 porque a var aRetSalPag tem 11 posicoes, a primeira é informacao da faixa de vencimento
For nVar := 2 to 11
	cStr	:= GetNewPar('MV_PLIP0'+AllTrim(StrZero(nVar,2)), aDefDiops[nVar] )
	For nPos := 1 to Len(cStr)
		If Subs(cStr,nPos,1) == ','
			aAdd(aContas, { cConta, nVar } )
			cConta := '' 
		Else
			cConta := cConta + Subs(cStr,nPos,1)
		EndIf   		
	Next nPos
	If !Empty(cConta)
		aAdd(aContas, { cConta, nVar } )
		cConta := '' 
	EndIf
Next nVar

// Query principal na Composição dos Itens da Guia
cQuery	+= "SELECT BD7.R_E_C_N_O_ AS BD7Recno, "
cQuery	+= "SE2.R_E_C_N_O_ AS SE2Recno " 
cQuery += " FROM " + PLSSQLNAME("SE2") + " SE2 " + Iif( lMsSql, ' (NOLOCK) ', '' ) 

// Composição dos Itens da Guia		
cQuery += " INNER JOIN " + PLSSQLNAME("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery += "    ON BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_CHKSE2 = E2_FILIAL || '|' || E2_PREFIXO || '|' || E2_NUM || '|' || E2_PARCELA || '|' || E2_TIPO || '|' || E2_FORNECE || '|' || E2_LOJA "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_DTDIGI  <= '" + DtoS(dDtVcto) + "' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "

cQuery += " WHERE E2_FILIAL  = '" + xFilial("SE2") + "' "	
cQuery += "   AND E2_TIPO NOT IN " + formatIn(MVABATIM+"|"+MVIRABT+"|"+MVINABT,"|") //AB-|FB-|FC-|FU-|IR-|IN-|IS-|PI-|CF-|CS-|FE-|IV-//IR-//IN- 
cQuery += "   AND ( E2_SALDO > 0 OR E2_BAIXA > '" + dtoS(dDtVcto) + "' ) "
cQuery += "   AND SE2.D_E_L_E_T_ = ' ' "

cQuery += "   AND BD7_FILIAL = '" + xFilial("BD7") + "' "
cQuery += "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery += "   AND BD7_DTDIGI  <= '" + DtoS(dDtVcto) + "' "
cQuery += "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery += "   AND BD7.D_E_L_E_T_ = ' ' "

cQuery += " UNION ALL "

cQuery	+= "SELECT BD7.R_E_C_N_O_ AS BD7Recno, "
cQuery	+= "0 AS SE2Recno " 
cQuery	+= "FROM " + RetSqlName("BD7") + " BD7 " + Iif( lMsSql, ' (NOLOCK) ', '' )
cQuery	+= " WHERE BD7_FILIAL   = '" + xFilial("BD7") + "' "

cQuery	+= "   AND BD7_DTDIGI  <= '" + DtoS(dDtVcto) + "' "
cQuery	+= "   AND BD7_SITUAC <> '2' " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
cQuery  += "   AND BD7_BLOPAG <> '1' "	// Pagamento liberado 
cQuery	+= "   AND BD7_CODLDP NOT IN( '" + PLSRETLDP(9) + "', '" + PLSRETLDP(4) + "') "
cQuery	+= "   AND BD7_CHKSE2 = ' ' "
cQuery	+= "   AND BD7.D_E_L_E_T_= ' ' "

cQuery	+= " ORDER BY SE2Recno, BD7Recno"

nHandle := FCREATE('QRYDISP.SQL',0)
FWRITE(nHandle, cQuery)
FCLOSE(nHandle)

If lMsg
	IncProc("Buscando dados contabilizados.")
EndIf
MPSysOpenQuery( changeQuery(cQuery), 'TRBBD7' )

aStruSQL := TRBBD7->( dbStruct() )
for nVar := 1 to len(aStruSQL)
	if aStruSQL[nVar][2] <> "C"
		tcSetField('TRBBD7' ,aStruSQL[nVar][1],aStruSQL[nVar][2],aStruSQL[nVar][3],aStruSQL[nVar][4])
	endIf
next nVar

TRBBD7->(dbGotop())
If lMsg
	TRBBD7->(dbEval({|| nRecTr1++ }))
	TRBBD7->(dbGotop())
	ProcRegua(nRecTr1)
EndIf

//-------------------
//Criação da Temporaria para Evitar recalculo de saldo do Titulo
//-------------------
aadd(aFields,{"CHAVE","C",40,0})
aadd(aFields,{"VALOR1","N",16,2})
aadd(aFields,{"VALOR2","N",16,2})
oTempTabl2 := FWTemporaryTable():New( "TITTMP", aFields )
oTempTabl2:AddIndex("INDCHV", {"CHAVE"} )
oTempTabl2:Create()

// Indice para busca: 
CV3->(dbSetOrder(3))	//filial + tabela + reg origem
//SE2->(DbSetOrder(1))	//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
cLastSE2 := TRBBD7->SE2Recno

While TRBBD7->(!Eof()) // Para cada registro vou verificar se possuí título e caso possua vou verificar se for negociado.

	nCount += 1
	If lMsg
		IncProc("Foram encontrados " + alltrim(str(nRecTr1)) + " registros. Processando registro " + alltrim(str(nCount) ))
	EndIf
	
	// Pesquisa se já calculou valor em aberto para este título
	If TRBBD7->SE2Recno > 0 .and. cLastSE2 <> TRBBD7->SE2Recno .and. !TITTMP->(dbSeek(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)+DTOS(dDtVcto),.F.) )
		cLastSE2 := TRBBD7->SE2Recno
		SE2->(msGoto(cLastSE2))	
		
		// Função que retona o Valor Recebido e Valor Total, mesmo que haja renegociação de títulos
		nSaldo:= SaldoTit(SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, 'P', SE2->E2_FORNECE, 1, , dDtVcto, SE2->E2_LOJA, xFilial('SE2'), , 2 )
		If nSaldo == 0 
			aRecTit	:= { 0, 0 }
			TRBBD7->(dbSkip())
			Loop
		EndIf

		aRecTit := { nSaldo, SE2->(E2_VALOR+E2_INSS+E2_IRRF+E2_ISS+E2_DESCONT) } 
		// aRecTit[1]	// Valor a Pagar	= E2_SALDO (calculado pela funcao retornando na data)
		// aRecTit[2]	// Valor Total		= E2_VALOR
		RecLock('TITTMP',.T.)
		TITTMP->CHAVE	:= SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)+DTOS(dDtVcto)
		TITTMP->VALOR1	:= aRecTit[1]
		TITTMP->VALOR2	:= aRecTit[2]
		TITTMP->(msUnlock())
	
	ElseIf TRBBD7->SE2Recno > 0 .and. cLastSE2 == TRBBD7->SE2Recno
		aRecTit := { TITTMP->VALOR1, TITTMP->VALOR2 }

	Else
		aRecTit	:= { 0, 0 }
	EndIf


	// Classifica e armazena os valores, se achou contabilização
	If CV3->(msSeek(xFilial('CV3')+'BD7'+AllTrim(Str(TRBBD7->BD7Recno)) ) )

		If aRecTit[2] > 0
			// Fator de representacao desse item no total do titulo
			nFator := IIf( CV3->CV3_VLR01 / TITTMP->VALOR2 >0, NoRound( CV3->CV3_VLR01 / TITTMP->VALOR2,16) , 1 )
		Else
			nFator := 1
		EndIf
		// Sobre o fator, aplica o saldo que há em aberto
		nValor := nFator * TITTMP->VALOR1
	
		// Se não houver valor a receber, vai para o próximo registro.
		If nValor <= 0 
			TRBBD7->(dbSkip())
			Loop
		EndIf		
				
		// Se Debito
		If CV3->CV3_DC == '1'
			cConta	:= CV3->CV3_DEBITO
			nVez	:= 1
		// Se Credito
		ElseIf CV3->CV3_DC == '2'
			cConta	:= CV3->CV3_CREDIT
			nVez	:= 1
		// Se Partida Dobrada
		ElseIf CV3->CV3_DC == '3'
			cConta	:= CV3->CV3_DEBITO		
			cConta2	:= CV3->CV3_CREDIT
			nVez	:= 2
		Else
			TRBBD7->(dbSkip())
			Loop
		EndIf

		If TRBBD7->SE2Recno > 0 
			nQtDias	:= dDtVcto - SE2->E2_VENCREA
		Else
			nQtDias	:= 0
		EndIf   
		
		For nVar := 1 to nVez
		
			cConta	:= AllTrim(IIf(nVar==1,cConta,cConta2))		
			For nCta := Len(cConta) to 1 Step -1
				nPos := aScan(aContas, {|x| x[1] == Subs(cConta,1,nCta)} )
				// Se achou, sai do loop
				If nPos > 0 
					Exit
				EndIf
			Next nCta
			
			// Se nao achou, pula registro
			If nPos == 0
				Loop
			EndIf
			
			// Se titulo a vencer
			If nQtDias <= 0
				// Se posicao do aContas[2] maior que 7, volta para menos 7 e inverte o valor, pois é conta redutora
				aRetSalPag[ 1, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor

			// Vencidos de 1 até 30 dias
			Elseif nQtDias <= 30
				aRetSalPag[ 2, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor

			// Vencidos de 31 até 60 dias	
			ElseIf nQtDias <= 60
				aRetSalPag[ 3, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor
	
			// Vencidos de 61 a 90 dias
			ElseIf nQtDias <= 90
				aRetSalPag[ 4, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor
	
			// Vencidos 91 a 120 dias
			Elseif nQtDias <= 120	
				aRetSalPag[ 5, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor
	
			// Vencidos a mais de 120 dias
			Elseif nQtDias > 120	
				aRetSalPag[ 6, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor

			EndIf

			// Adiciona na totalização
			aRetSalPag[ 7, aContas[IIf(nPos>7, nPos-7, nPos),2] ] += nValor
		
		Next nVar
		
	EndIf

	TRBBD7->(DbSkip())

EndDo

Return( { (nCount>0), aRetSalPag } )



function PLSRMNT(cContaDebito, cContaCredito, aRetSalPag, dDtReferencia, nTipTit /*0-Sem Titulo; 1 - Pai; 2 - Filho*/, cPrefixo, cNum, cParcela,; 
				 cTipo, cNatureza, cFornecedor, cLoja, nValorBD7, nValorPai, dDtVcto, cCodRda)
	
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
    Local nData := 0
    Local nValorTot
    Local nCateg	:= 0
    Local aPrestDat := {}
    Local aSaldo    := {}
    Local cSaldoPesq := ""
    Local cDatAux := ""

    // 1 - Eventos/ Sinistros a Liquidar SUS
    If Subs(cContaCredito,1,8) $ '21111902/21112902'
    	nCateg	:= 2
    elseIf Subs( cContaCredito ,1,8) $ '21111903/21112903' // 2- Eventos/ Sinistros a Liquidar - Contas 21111903/21112903
		nCateg	:= 3 
	ElseIf Subs(cContaCredito,1,4) $ '2134' // 3 - Comercialização sobre Operações - Conta 2134
		nCateg	:= 4 
	ElseIf Subs(cContaCredito,1,4) $ '2135' 	// 4- Débitos com Operadoras - Conta 2135
		nCateg	:= 5 
	ElseIf Subs(cContaCredito,1,4) $ '2131/2138' // 5- Outros Débitos de Operações com Planos - Contas 2131 /2138
		nCateg	:= 6 
	ElseIf Subs(cContaCredito,1,3) $ '216'   // 6 - Tributos e encargos
		nCateg	:= 7 
	ElseIf Subs(cContaCredito,1,4) $ '2185' // 7 - Depósitos de Beneficiários - Contraprest/ Seguros Recebidos - Conta 2185
		nCateg	:= 8 
	ElseIf Subs(cContaCredito,1,3) $ '214' // 8 - Prestadores de Serv. de Assistência a Sáude - Subgrupo 214
		nCateg	:= 9 
	ElseIf Subs(cContaCredito,1,4) $ '2186' // 9- Débitos com Aquisição de Carteira - Conta 2186
		nCateg	:= 10		 				
	ElseIf Subs(cContaCredito,1,4) $ '2188' // 10 - Outros Débitos a Pagar - Conta 2188
		nCateg	:= 11		 
	EndIf

	if nCateg <> 0
			
		if nTipTit > 0 //Se achou título 
			//msgalert("Antes procura Saldo","Verificacao")
			cSaldoPesq := fVerDtPre(cPrefixo + cNum + cParcela + cTipo + cNatureza + cFornecedor + cLoja, aSaldo)
			//msgalert("Após procura saldo","Verificacao")
			if cSaldoPesq = ""
			//msgalert("Antes saldotit","Verificacao")
				nSaldoTit	:= SaldoTit(cPrefixo, cNum, cParcela, cTipo, cNatureza, 'P', cFornecedor, 1, ,;
			   	  					    dDtReferencia,cLoja,,Nil,1) //Localizando saldo do título na data de referência.
			   	  					    
			    aadd(aSaldo, {cPrefixo + cNum + cParcela + cTipo + cNatureza + cFornecedor + cLoja, alltrim(str(nSaldoTit))})
			    
			  //  msgalert("pos saldotit","Verificacao")
			else
				nSaldoTit	:= val(cSaldoPesq)
			endif
			
			if nSaldoTit > 0 //Se na data de referência existir Saldo, significa que existe valor a ser pago.
				
				if nTipTit = 2 //Se for título filho, faz a conta proporcional
				 	if nValorBD7 > 0
				 		nValorTot := (nValorBD7/nValorPai)*nSaldoTit
				 	else
				 		nValorTot := nSaldoTit
				 	endif
				else 
					if nValorBD7 > 0
						nValorTot := nValorBD7
					else
						nValorTot := nSaldoTit
					endif
				endif
				
				nData := dDtReferencia - stod(dDtVcto)				
				
				if Valtype(nData) = "U"
					nData := 0 
				endif
			endif
		else //Caso não exista título, recupera como data de vencimento a data de pagamento do calendario.
			nValorTot := nValorBD7
			
			cDatAux := fVerDtPre(cCodRda, aPrestDat)
			 
			if cDatAux = ""
				//msgalert("pre calendario","Verificacao")
				aAux := PLSXVLDCAL(dDtReferencia/*Date()*/,cCodInt,lHelp,cCodPad,cCodPro,lRPC,cCodRda,lReembolso,lJob)			
				aadd(aPrestDat, {alltrim(cCodRda), alltrim(aAux[3])})
				
				if len(aAux) > 3 .and. alltrim(aAux[3]) <> ""
					cDatAux := aAux[3]
				endif
				//msgalert("pos calendario","Verificacao")
			endif
			
			
			if /*len(aAux) > 3 .and. alltrim(aAux[3]) <> ""*/ cDatAux <> ""
				nData := dDtReferencia - ctod(cDatAux) /*TRBSE2->E2_VENCREA */
				
				if Valtype(nData) = "U" .or. nData < 0
					nData := 0 
				endif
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
				
		If Valtype(nValorTot) <> "U" .and. nValorTot > 0 .and. nVenc > 0
			aRetSalPag[nVenc,nCateg] += nValorTot
			aRetSalPag[nVenc,nCateg] := val(TransForm(aRetSalPag[nVenc,nCateg],"@U 999,999,999.99" ) )
		EndIf
							
	endif
					
return aRetSalPag


function fVerDtPre(cChave, aArray)

	Local nI := 1
	Local cData := ""
	
	For nI := 1 To Len(aArray)
		if alltrim(cChave) = alltrim(aArray[nI][1])
			cData :=  aArray[nI][2]
		endif
	Next
	
return cData