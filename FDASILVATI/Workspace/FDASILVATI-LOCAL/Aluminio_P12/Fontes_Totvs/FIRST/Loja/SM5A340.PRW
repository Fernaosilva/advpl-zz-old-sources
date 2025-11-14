#INCLUDE "SM5A340.CH"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SM5A340	³ Autor ³ Aline C. Vale 	    ³ Data ³ 23.10.97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Leitura da Mem¢ria Fiscal 		   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FirstLoja 	                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Loja180()
Local dDataIni 		:= MsDate()
Local dDataFim 		:= MsDate()
Local oFont, oDlgMF
Local aArea 		:= GetArea()
LOCAL nOpca 		:= 0
Local cImpressora 	:= LJGetStation("IMPFISC")
Local oDataIni,oDataFim
Local oReducIni,oReducFim,cReducIni:=cReducFim:=space(4)
Local oCheck1,nCheck 
Local cLock 		:= cUsuario()
Local cPorta		:= LJGetStation("PORTIF")

Private oMainWnd	:=GetMainWnd()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o controle via LockByName para evitar que um usuário acesse       ³
//³ 2 vezes uma rotina que use os periféricos de automação, evitando assim³
//³ a concorrência dos mesmos.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !LockByName( cLock )
	Return Nil
Endif

// Verifica se o Caixa e de Cupom Fiscal
lFiscal :=.T.
If !lFiscal
	// Para emitir o relat¢rio da Mem¢ria Fiscal da impressora
	// deve-se estar cadastrado como usu rio fiscal e com os parƒmetros da impressora corretos.
	// Aten‡„o
	MsgStop(Oemtoansi(STR0001) + Oemtoansi(STR0002),Oemtoansi(STR0003))
	Return .F.
EndIf

// Leitura de Mem¢ria Fiscal
DEFINE MSDIALOG oDlgMF FROM 39,85 TO 390,340 TITLE OemToAnsi(STR0004) PIXEL OF oMainWnd
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD
@ 7, 4 TO 60, 121 LABEL STR0005 OF oDlgMF  PIXEL // Objetivo do Programa

//               Este programa tem como objetivo
// efetuar  a  impress„o   da leitura  de   mem¢ria    fiscal   da
// impressora   fiscal
@ 19, 15 SAY OemToAnsi(STR0006 +STR0007 + STR0008 + cImpressora + ".") SIZE 100, 40 OF oDlgMF PIXEL FONT oFont
        @ 65,4 TO 88, 121 LABEL OemToAnsi(STR0012) OF oDlgMF  PIXEL // 'Leitura por data'
        @ 75,10  SAY OemToAnsi(STR0009) SIZE 48, 7 OF oDlgMF PIXEL  // Inicial:
        @ 75,70  SAY OemToAnsi(STR0010) SIZE 48, 7 OF oDlgMF PIXEL  // Final:

        @ 74, 30 MSGET oDataIni Var dDataIni SIZE 32, 8 OF oDlgMF PIXEL
        @ 74, 85 MSGET oDataFim Var dDataFim SIZE 32, 8 OF oDlgMF PIXEL

        @ 93,4 TO 117, 121 LABEL OemToAnsi(STR0013) OF oDlgMF  PIXEL //'Leitura por Reducao'

        @ 103,10  SAY OemToAnsi(STR0009) SIZE 48, 7 OF oDlgMF PIXEL  // Inicial:
        @ 103,70  SAY OemToAnsi(STR0010) SIZE 48, 7 OF oDlgMF PIXEL  // Final:

        @ 103, 30 MSGET oReducIni Var cReducIni PICTURE '@E 9999' WHEN empty(dDataIni).and.empty(dDataFim) SIZE 30, 8 OF oDlgMF PIXEL
        @ 103, 85 MSGET oReducFim Var cReducFim PICTURE '@E 9999' WHEN empty(dDataIni).and.empty(dDataFim) SIZE 30, 8 OF oDlgMF PIXEL

        @ 122,4 TO 155,121 LABEL OemToAnsi(STR0014) OF oDlgMF  PIXEL //'Saida da Leitura'
        @ 130,10 RADIO oCheck1 VAR nCheck 3D SIZE 60,10 PROMPT;
                OemToAnsi(STR0015), OemToAnsi(STR0016) OF oDlgMF PIXEL //'Impressora'/'Disco'

DEFINE SBUTTON FROM 160, 65 TYPE 1;
ACTION (nOpca := 1,IF(MsgYesNo(OemToAnsi(STR0011),OemToAnsi(STR0003)),oDlgMF:End(),nOpca:=0)) ENABLE OF oDlgMF
DEFINE SBUTTON FROM 160, 94 TYPE 2;
ACTION oDlgMF:End() ENABLE OF oDlgMF
ACTIVATE MSDIALOG oDlgMF CENTERED

nHdlECF := IFAbrir( cImpressora,cPorta )

If nOpca == 1
	Processa({|lEnd| IFMemFisc( nHdlECF, DTOC(dDataIni), DTOC(dDataFim),cReducIni,cReducFim,If(nCheck=1,'I','D') )})
Endif

oFont:End()
RestArea(aArea)
Return Nil
