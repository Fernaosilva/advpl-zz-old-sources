
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSR264 ³ Autor ³ Paulo Carnelossi        ³ Data ³ 29/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de juros sobre o Capital Social referente ao ano  ³±±
±±³          ³informado                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSR264()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR264()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL tamanho	:= "M"
LOCAL titulo	:= "RELATORIO DE JUROS SOBRE O CAPITAL SOCIAL"
LOCAL cDesc1	:= "Impressao do relatorio de juros sobre o capital social "
LOCAL cDesc2	:= ""
LOCAL cDesc3	:= " "

Local lPrinter	:= .T.

Local aArea		:= GetArea()
Local lOk		:= .F.
Local aSays     := {}, aButtons := {}, nOpca := 0

PRIVATE nomeprog	:="PLSR264"
PRIVATE nLastKey := 0
PRIVATE cPerg
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Objetos utilizados na impressao grafica                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oFont06n, oFont06 , oFont08n, oFont08 ,oFont10, oFont10n, oFont12,oFont12n
Private oFont15,oFont15n, oFont18n
Private oCourier08, oCourier08n, oCourier12, oCourier12n

Private oPrint
Private cCodRDA, cCodOpe := PLSINTPAD()
Private nRegBAU := BAU->(Recno())

cString  := "BZ4"
wnrel:="PLSR264"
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

oCourier10 	:= TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oCourier10n	:= TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.)		//negrito 

oCourier12 	:= TFont():New("Courier New",12,12,,.F.,,,,.T.,.F.)		//Font padrao utilizado para impressao de detalhe
oCourier12n	:= TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)		//negrito 

Pergunte(cPerg,.f.)

AADD(aSays,"Impressao do relatorio de juros sobre o capital social")

AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( Titulo, aSays, aButtons,, 160 )

If nOpca == 0
   Return
EndIf   

cCodOpe := mv_par01

//-- Objeto para impressao grafica
oPrint 	:=TMSPrinter():New("RELATORIO DE JUROS SOBRE O CAPITAL SOCIAL ")
oPrint  :SetPortrait()										//--Modo retrato

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| R264Imp(@lEnd,wnRel,cString)},Titulo)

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
±±³Fun‡…o    ³ R264IMP  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 29/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR264                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R264Imp(lEnd,wnRel,cString)

Local lImprLinha 	:= .F.
Local nPos          := 0
Local aSaldoAnt
Local nY := 1   
Local nX := 1 
Private nLinMax		:= 3050				//-- Numero maximo de Linhas
Private nColMax		:= 2400				//-- Numero maximo de Colunas
Private nColIni		:= 50               //-- Coluna Lateral (inicial) Esquerda
Private nColIniDet	:= 60               //-- Coluna Lateral (inicial) Esquerda
Private li 			:= 30 				//-- Contador de Linhas
Private nLin
Private nIncrLin      := 060
Private nPag          := 0
Private cPicMoeda     := "@E 99,999,999.99"
Private nTotLin 	:= 0
Private aTotGer 	:= { 0,0,0 }
Private aMovtos 	:= {}
Private nTxJuro 	:= SuperGetMv("MV_PLSJURO", .F., 6)
Private nVlrCota	:= SuperGetMv("MV_PLSCOTA", .F., 1)
Private nAliqIR		:= SuperGetMv("MV_PLSALIR", .F., 15)

DbSelectArea("BZ4")
dbSeek(xFilial("BZ4")+mv_par02, .T.)

While BZ4->(! Eof() .And. BZ4_FILIAL + BZ4_CODIGO <= xFilial("BZ4")+mv_par03)

	cCodRDA := BZ4->BZ4_CODIGO

	If BAU->(dbSeek(xFilial("BAU")+cCodRDA))
		lImprLinha := .T.
		If (nPos := ASCAN(aMovtos, {|x|x[1]==cCodRda})) == 0
			aAdd(aMovtos, { cCodRDA, BZ4->BZ4_FICMAT, BAU->BAU_NOME,;
		               		{0,0,0,0,0,0,0,0,0,0,0,0,0},;
		    				}) 
		 	nPos := Len(aMovtos)
		 	aSaldoAnt := A282SaldoBZ5(.F.,CTOD("31/12/"+Right(StrZero(Val(mv_par04)-1,4),2)))
		 	aMovtos[nPos][4][13] := (aSaldoAnt[1]-aSaldoAnt[2]) * nVlrCota
		EndIf
		R264ImpDet(nPos)
	EndIf
	
	BZ4->(dbSkip())

End

If lImprLinha
	R264Pag(@nPag)	
	
	For nX := 1 TO Len(aMovtos)
		If nLin > (nLinMax - 100)
			oPrint:EndPage() 		// Finaliza a pagina
			R264Pag(@nPag)
		EndIf
		lImprLinha := .F.
		For nY := 1 TO 13  
			If aMovtos[nX][4][nY] != 0
				lImprLinha := .T.
				Exit
			EndIf
		Next
	
		If lImprLinha 
		    //Nome do RDA
			oPrint:say(nLin, 0040,aMovtos[nX][1]+"/"+aMovtos[nX][2], oFont08n)
			oPrint:say(nLin, 0300,aMovtos[nX][3], oFont08n)
			nCol := 660
            nTotLin := aMovtos[nX][4][13] // saldo anterior
		    nJuros := aMovtos[nX][4][13] * (nTxJuro/100)  //juros s/ saldo anterior
			For nY := 1 TO 12  // juros sobre integralizacoes no ano 
				nTotLin += aMovtos[nX][4][nY]
			    nJuros += ( (aMovtos[nX][4][nY] * (nTxJuro/100)) * ( (12-nY)+1 ) ) / 12
			Next
			nCol := 1200
			oPrint:say(nLin, nCol,Transform(nTotLin,cPicMoeda), oCourier10n)
			nCol += 300
			oPrint:say(nLin, nCol,Transform(nJuros,cPicMoeda), oCourier10n)
			nCol += 300
			oPrint:say(nLin, nCol,Transform(nJuros * (nAliqIR/100),cPicMoeda), oCourier10n)
			nCol += 300
			oPrint:say(nLin, nCol,Transform(nJuros-(nJuros * (nAliqIR/100)),cPicMoeda), oCourier10n)
			nCol += 300
			nLin += nIncrLin
			//acumuladores total geral
			aTotGer[1] += nTotLin
			aTotGer[2] += nJuros
			aTotGer[3] += (nJuros * (nAliqIR/100))
			
	    EndIf
	Next

	nLin += nIncrLin
	oPrint:say(nLin, 0300," ***  Total  ***", oFont08n)
	nCol := 1200
	oPrint:say(nLin, nCol,Transform(aTotGer[1],cPicMoeda), oCourier10n)
	nCol += 300
	oPrint:say(nLin, nCol,Transform(aTotGer[2],cPicMoeda), oCourier10n)
	nCol += 300
	oPrint:say(nLin, nCol,Transform(aTotGer[3],cPicMoeda), oCourier10n)
	nCol += 300
	oPrint:say(nLin, nCol,Transform(aTotGer[2]-aTotGer[3],cPicMoeda), oCourier10n)
	nCol += 300
	nLin += nIncrLin

	oPrint:EndPage() 		// Finaliza a pagina
	
EndIf

Return .T.	


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R264IMPDET ³ Autor ³ Paulo Carnelossi    ³ Data ³ 29/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Detalhe do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR264                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R264ImpDet(nPos)

dbSelectArea("BZ5")
dbSeek(xFilial("BZ5")+cCodRDA+BZ4->BZ4_FICMAT)
While BZ5->(!Eof() .And. BZ5_FILIAL+BZ5_CODIGO+BZ5_FICMAT == ; 
		xFilial("BZ5")+cCodRDA+BZ4->BZ4_FICMAT)
	
	If Year(BZ5->BZ5_DATLCT) == Val(mv_par04)
	   	
	   	If BZ5->BZ5_TIPCLA == "1" //tipo do lancamento corresponde a integralizacoes
		    
			If BZ5->BZ5_TIPLCT=="1"
				aMovtos[nPos][4][Month(BZ5->BZ5_DATLCT)] += (BZ5->BZ5_VLRLCT*nVlrCota)
			Else
				aMovtos[nPos][4][Month(BZ5->BZ5_DATLCT)] -= (BZ5->BZ5_VLRLCT*nVlrCota)
			EndIf
			
		EndIf		

	EndIf

	BZ5->(dbSkip())

End

Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fDrawBox    ºAutor  ³Microsiga         º Data ³  03/06/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desenha Box                                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR264   ºAutor  ³Microsiga           º Data ³  03/26/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R264Pag(nPag)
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
cFileLogo := FisxLogo()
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

oPrint:say(200, 350,"RELATORIO DE JUROS SOBRE O CAPITAL SOCIAL DO ANO DE "+mv_par04, oFont15n)

oPrint:say(130, 2000,"Pagina: ", oFont12n)
oPrint:say(130, 2200,StrZero(nPag, 3), oFont12n)
//GRADE
nLin := 350
//linhas
While nLin < (nLinMax-50)
	oPrint:Line(nLin,0030,nLin,nColMax)
	nLin += nIncrLin 
End
//colunas
nLin := 350
nCol := 280
oPrint:Line(nLin,nCol,nLinMax,nCol)

nCol := 1200
For nX:=1 TO 4
	oPrint:Line(nLin,nCol,nLinMax,nCol)
   	nCol += 300
Next
//CABECALHO DA GRADE
nLin := 360
oPrint:say(nLin, 0060,"COD.RDA/FICHA" , oFont08n)
oPrint:say(nLin, 0600,"COOPERADO", oFont10n)
oPrint:say(nLin, 1240,"SALDO "+MV_PAR04, oFont10n)
oPrint:say(nLin, 1600,"JUROS", oFont10n)
oPrint:say(nLin, 1920,"IR", oFont10n)
oPrint:say(nLin, 2170,"LIQUIDO", oFont10n)
nLin += nIncrLin

oPrint:say(nLinMax+30,0050,"Valores em Reais (R$)", oFont08n)

Return	

