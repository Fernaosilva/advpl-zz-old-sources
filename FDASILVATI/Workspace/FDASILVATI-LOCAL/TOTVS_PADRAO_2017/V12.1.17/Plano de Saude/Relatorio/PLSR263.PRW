
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSR263 ³ Autor ³ Paulo Carnelossi        ³ Data ³ 29/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio Tabela refer. pagtos cotas de capitais            ³±±
±±³          ³ref. jan a dez / ano informado                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSR263()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR263()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL tamanho	:= "M"
LOCAL titulo	:= FunDesc() //"Tabela de Pagamento para Cota do Capital Social"
LOCAL cDesc1	:= "Impressao do relatorio com tabela referente ao pagamento de"
LOCAL cDesc2	:= "cotas de capitais"
LOCAL cDesc3	:= " "

Local lPrinter	:= .T.

Local aArea		:= GetArea()
Local lOk		:= .F.
Local aSays     := {}, aButtons := {}, nOpca := 0

PRIVATE nomeprog	:="PLSR263"
PRIVATE nLastKey := 0
PRIVATE cPerg
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos utilizados na impressao grafica                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont06n, oFont06 , oFont08n, oFont08 ,oFont10, oFont10n, oFont12,oFont12n
Private oFont15,oFont15n, oFont18n
Private oCourier10, oCourier10n, oCourier12, oCourier12n

Private oPrint
Private cCodRDA, cCodOpe := PLSINTPAD()
Private nRegBAU := BAU->(Recno())

cString  := "BZ4"
wnrel:="PLSR263"
cPerg:="PLR263"
M->BE4_OPERDA := PLSINTPAD()   // PARA XB FUNCIONAR (BQW)

//--Altera o Set Epch para 1910
nEpoca := SET( 5,1910)

oFont06n	:= TFont():New("Tahoma",06,06,,.T.,,,,.T.,.F.)		//negrito
oFont06 	:= TFont():New("Tahoma",06,06,,.F.,,,,.T.,.F.)	
oFont08n	:= TFont():New("Tahoma",08,08,,.T.,,,,.T.,.F.)		//negrito
oFont08 	:= TFont():New("Tahoma",08,08,,.F.,,,,.T.,.F.)	
oFont10 	:= TFont():New("Tahoma",10,10,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oFont10n	:= TFont():New("Tahoma",10,10,,.T.,,,,.T.,.F.)		//negrito 
oFont12		:= TFont():New("Tahoma",12,12,,.F.,,,,.T.,.F.)		//Normal s/negrito
oFont12n	:= TFont():New("Tahoma",12,12,,.T.,,,,.T.,.F.)		//Negrito
oFont15 	:= TFont():New("Tahoma",15,15,,.F.,,,,.T.,.F.)		
oFont15n	:= TFont():New("Tahoma",15,15,,.T.,,,,.T.,.F.)		//Negrito
oFont18n	:= TFont():New("Tahoma",18,18,,.T.,,,,.T.,.F.)		//Negrito

oCourier10 	:= TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)		//negrito
oCourier10n	:= 	TFont():New("Courier New",08,08,,.T.,,,,.T.,.F.)	

oCourier12 	:= TFont():New("Courier New",12,12,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oCourier12n	:= TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)		//negrito 

Pergunte(cPerg,.f.)

AADD(aSays,"Impressao do relatorio do Capital Social")

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( Titulo, aSays, aButtons,, 160 )

If nOpca == 0
   Return
EndIf   

cCodOpe := mv_par01

//-- Objeto para impressao grafica
oPrint 	:=TMSPrinter():New("TABELA REFERENTE AOS PAGAMENTOS DE COTAS DE CAPITAIS ")
oPrint  :SetLandscape()										//--Modo retrato

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| R263Imp(@lEnd,wnRel,cString)},Titulo)

oPrint:Preview()  		// Visualiza impressao grafica antes de imprimir

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Restaura Area e Ordem de Entrada                              ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
//--Retornar Set Epoch Padrao
SET(5,nEpoca)
BAU->(dbGoto(nRegBAU))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R263IMP  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 29/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R263Imp(lEnd,wnRel,cString)

Local lImprLinha 	:= .F. ,ny,nx

Private nLinMax		:= 2350				//-- Numero maximo de Linhas
Private nColMax		:= 3150				//-- Numero maximo de Colunas
Private nColIni		:= 50               //-- Coluna Lateral (inicial) Esquerda
Private nColIniDet	:= 60               //-- Coluna Lateral (inicial) Esquerda
Private li 			:= 30 				//-- Contador de Linhas
Private nLin
Private nIncrLin    := 060
Private nPag        := 0
Private cPicMoeda   := "@EZ 999,999.99"
Private nTotLin 	:= 0
Private aTotGer 	
Private aMovtos 	:= {}
Private nTxJuro 	:= SuperGetMv("MV_PLSJURO", .F., 6)
Private nVlrCota	:= SuperGetMv("MV_PLSCOTA", .F., 1)
Private nAliqIR		:= SuperGetMv("MV_PLSALIR", .F., 15)

DbSelectArea("BZ4")
dbSeek(xFilial("BZ4")+mv_par02, .T. )  
While BZ4->(! Eof() .And. BZ4_FILIAL + BZ4_CODIGO <= xFilial("BZ4")+mv_par03)

	cCodRDA := BZ4->BZ4_CODIGO

	If BAU->(dbSeek(xFilial("BAU")+cCodRDA))
		lImprLinha := .T.
		R263ImpDet()
	EndIf
	
	BZ4->(dbSkip())

End

If lImprLinha
	//INTEGRALIZACOES
	aTotGer 	:= { 0,0,0,0,0,0,0,0,0,0,0,0 }
	R263Pag(@nPag)
	For nX := 1 TO Len(aMovtos)
		If nLin > (nLinMax - 100)
			oPrint:EndPage() 		// Finaliza a pagina
			R263Pag(@nPag)
		EndIf
		
		lImprLinha := .F.
		For nY := 1 TO 12
			If aMovtos[nX][4][nY] != 0
				lImprLinha := .T.
				Exit
			EndIf
		Next
	
		If lImprLinha 
		    //Nome do RDA
			oPrint:say(nLin, 0050,aMovtos[nX][3], oFont08n)
			nCol := 660
		    nTotLin := 0
			For nY := 1 TO 12
				oPrint:say(nLin, nCol,Transform(aMovtos[nX][4][nY],cPicMoeda), oCourier10n)
				nTotLin += aMovtos[nX][4][nY]
				aTotGer[nY] += aMovtos[nX][4][nY]
			   nCol += 190
			Next
			oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
			nLin += nIncrLin
	    EndIf
	Next
	
	nCol := 660
	nTotLin := 0
	
	lImprLinha := .F.
	For nX := 1 TO 12
		If aTotGer[nX] != 0
			lImprLinha := .T.
			Exit
		EndIf
	Next
	
	If lImprLinha 
	
		oPrint:say(nLin, 0050,"** Total Integralizacoes **", oFont08n)
		
		For nX := 1 TO Len(aTotGer)
			oPrint:say(nLin, nCol,Transform(aTotGer[nX],cPicMoeda), oCourier10n)
			nTotLin += aTotGer[nX]
			nCol += 190
		Next
		
		oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
		nLin += nIncrLin
	
	EndIf	
	
	//JUROS
	aTotGer 	:= { 0,0,0,0,0,0,0,0,0,0,0,0 }
	For nX := 1 TO Len(aMovtos)
		If nLin > (nLinMax - 100)
			oPrint:EndPage() 		// Finaliza a pagina
			R263Pag(@nPag)
		EndIf
		lImprLinha := .F.
		For nY := 1 TO 12
			If aMovtos[nX][4][nY] != 0
				lImprLinha := .T.
				Exit
			EndIf
		Next
	
		If lImprLinha 
		    //Nome do RDA
			oPrint:say(nLin, 0050,aMovtos[nX][3], oFont08n)
			nCol := 660
		    nTotLin := 0
			For nY := 1 TO 12
			    nJuros := ( (aMovtos[nX][4][nY] * (nTxJuro/100)) * ( (12-nY)+1 ) ) / 12
				oPrint:say(nLin, nCol,Transform(nJuros,cPicMoeda), oCourier10n)
				nTotLin += nJuros
				aTotGer[nY] += nJuros
			   nCol += 190
			Next
			oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
			nLin += nIncrLin
	    EndIf
	Next
	
	nCol := 660
	nTotLin := 0
	
	lImprLinha := .F.
	For nX := 1 TO 12
		If aTotGer[nX] != 0
			lImprLinha := .T.
			Exit
		EndIf
	Next
	
	If lImprLinha 
	
		oPrint:say(nLin, 0050,"** Total Juros **", oFont08n)
		
		For nX := 1 TO Len(aTotGer)
			oPrint:say(nLin, nCol,Transform(aTotGer[nX],cPicMoeda), oCourier10n)
			nTotLin += aTotGer[nX]
			nCol += 190
		Next
		
		oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
		nLin += nIncrLin
	
	EndIf
		
	//DEVOLUCOES
	oPrint:say(nLin, 0050,"Cooperado (Devolucoes)", oFont08n)
	nLin += nIncrLin
	
	aTotGer 	:= { 0,0,0,0,0,0,0,0,0,0,0,0 }
	For nX := 1 TO Len(aMovtos)
		If nLin > (nLinMax - 100)
			oPrint:EndPage() 		// Finaliza a pagina
			R263Pag(@nPag)
		EndIf
	
		lImprLinha := .F.
		For nY := 1 TO 12
			If aMovtos[nX][5][nY] != 0
				lImprLinha := .T.
				Exit
			EndIf
		Next
	
		If lImprLinha 
		    //Nome do RDA
			oPrint:say(nLin, 0050,aMovtos[nX][3], oFont08n)
			nCol := 660
		    nTotLin := 0
			For nY := 1 TO 12
				oPrint:say(nLin, nCol,Transform(aMovtos[nX][5][nY],cPicMoeda), oCourier10n)
				nTotLin += aMovtos[nX][5][nY]
				aTotGer[nY] += aMovtos[nX][5][nY]
			   nCol += 190
			Next
			oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
			nLin += nIncrLin
	    EndIf
	Next
	
	nCol := 660
	nTotLin := 0
	lImprLinha := .F.
	For nX := 1 TO 12
		If aTotGer[nX] != 0
			lImprLinha := .T.
			Exit
		EndIf
	Next
	
	If lImprLinha 
	
		oPrint:say(nLin, 0050,"** Total Devolucoes**", oFont08n)
		
		For nX := 1 TO Len(aTotGer)
			oPrint:say(nLin, nCol,Transform(aTotGer[nX],cPicMoeda), oCourier10n)
			nTotLin += aTotGer[nX]
			nCol += 190
		Next
		
		oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
		nLin += nIncrLin
	
	EndIf
		
	oPrint:EndPage() 		// Finaliza a pagina
	
EndIf

Return .T.	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R263IMPDET ³ Autor ³ Paulo Carnelossi    ³ Data ³ 29/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Detalhe do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR263                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R263ImpDet()
Local nPos

dbSelectArea("BZ5")
dbSeek(xFilial("BZ5")+cCodRDA+BZ4->BZ4_FICMAT)
While BZ5->(!Eof() .And. BZ5_FILIAL+BZ5_CODIGO+BZ5_FICMAT == ; 
		xFilial("BZ5")+cCodRDA+BZ4->BZ4_FICMAT)
	
	If Year(BZ5->BZ5_DATLCT) == Val(mv_par04)
	   	
	   	If BZ5->BZ5_TIPCLA == "1" //tipo do lancamento corresponde a integralizacoes
		    If (nPos := ASCAN(aMovtos, {|x|x[1]==cCodRda})) == 0
		    	aAdd(aMovtos, { cCodRDA, BZ4->BZ4_FICMAT, BAU->BAU_NOME,;
		    	              		{0,0,0,0,0,0,0,0,0,0,0,0},;
		    	              		{0,0,0,0,0,0,0,0,0,0,0,0},;
		    					}) 
		    	nPos := Len(aMovtos)
		    EndIf
		    
			If BZ5->BZ5_TIPLCT=="1"
				aMovtos[nPos][4][Month(BZ5->BZ5_DATLCT)] += (BZ5->BZ5_VLRLCT*nVlrCota)
			Else
				aMovtos[nPos][4][Month(BZ5->BZ5_DATLCT)] -= (BZ5->BZ5_VLRLCT*nVlrCota)
			EndIf
			
		ElseIf BZ5->BZ5_TIPCLA == "2"//tipo do lancamento corresponde a devolucoes

		    If (nPos := ASCAN(aMovtos, {|x|x[1]==cCodRda}))== 0
		    	aAdd(aMovtos, { cCodRDA, BZ4->BZ4_FICMAT, BAU->BAU_NOME,;
		    	              		{0,0,0,0,0,0,0,0,0,0,0,0},;
		    	              		{0,0,0,0,0,0,0,0,0,0,0,0},;
		    					})
		    	nPos := Len(aMovtos)
		    EndIf
		    
			If BZ5->BZ5_TIPLCT=="1"
				aMovtos[nPos][5][Month(BZ5->BZ5_DATLCT)] += (BZ5->BZ5_VLRLCT*nVlrCota)
			Else
				aMovtos[nPos][5][Month(BZ5->BZ5_DATLCT)] -= (BZ5->BZ5_VLRLCT*nVlrCota)
			EndIf

		EndIf		

	EndIf

	BZ5->(dbSkip())

End

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fLogoEmp  ºAutor  ³RH - Natie          º Data ³  02/18/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLogoEmp( cLogo,cTipo)
Local  cStartPath	:= GetSrvProfString("Startpath","")
cTipo 	:= If(cTipo == NIL, "1", cTipo)

//-- Logotipo da Empresa
If cTipo =="1"
	cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+SM0->M0_CODFIL+".BMP" 	// Empresa+Filial
	If !File( cLogo )
		cLogo := cStartPath + "LGRL"+SM0->M0_CODIGO+".BMP" 				// Empresa
	endif
Else
	cLogo := cStartPath + "LogoSiga.bmp"
Endif


Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR263   ºAutor  ³Microsiga           º Data ³  03/26/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R263Pag(nPag)
Local cFileLogo		:= ""
Local nX

oPrint	:StartPage()
nPag++ 										//--Inicia uma nova pagina
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box Principal                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Box( 030,030,nLinMax, nColMax )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega e Imprime Logotipo da Empresa                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fLogoEmp(@cFileLogo)
oPrint:Line(30,50,30,nColMax)
If File(cFilelogo)
	oPrint:SayBitmap(080,050, cFileLogo,242,194) 		//-- Tem que estar abaixo do RootPath
Endif 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nome da Operadora 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA0->(DbSetOrder(1))
BA0->(DbSeek(xFilial("BA0")+cCodOpe))
oPrint:say(040,350, PadR(BA0->BA0_NOMINT,50) , oFont15n)

oPrint:say(100, 2850,"Pagina: ", oFont12n)
oPrint:say(100, 3050,StrZero(nPag, 3), oFont12n)

oPrint:say(150, 750,"TABELA REFERENTE AOS PAGAMENTOS DAS COTAS DE CAPITAIS", oFont15n)
oPrint:say(260, 1050,"PERIODO: Janeiro a Dezembro/"+mv_par04, oFont15n)

nLin := 350

While nLin < (nLinMax-50)
	oPrint:Line(nLin,0030,nLin,nColMax)
	nLin += nIncrLin 
End

nLin := 350
nCol := 650
For nX:=1 TO 13
	oPrint:Line(nLin,nCol,nLinMax,nCol)
   	nCol += 190
Next

nLin := 365
oPrint:say(nLin,0050,"Cooperado (Integralizacoes)", oFont08n)
aMeses := {'Jan','Fev','Mar','Abr','Mai','Jun','Jul','Ago','Set','Out','Nov','Dez'}
nCol := 680
For nX:=1 TO 12
	oPrint:say(nLin,nCol,aMeses[nX]+"/"+mv_par04, oFont08n)
   	nCol += 190
Next
oPrint:say(nLin,nCol,"Total", oFont08n)
nCol += 190

nLin += nIncrLin

oPrint:say(nLinMax+30,0050,"Valores em Reais (R$)", oFont08n)

Return	
                                  

