#include "protheus.ch"
#include "loja510.ch"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LOJA510   ³ Autor ³ Fernando Machima      ³ Data ³ 24/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descric.  ³ Retorna o status da impressora Hasar                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HASAR (Loc. Argentina)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES EFETUADAS DESDE A CODIFICACAO INICIAL             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³         Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LOJA510(lNoAsk)

Local cPdv  := Space(4)
Local cRet  := ""
Local iRetorno 
Local aRet  := {}
Local nFiscal  := 0
Local nPrinter := 0
Local nRet     := 0
Local cFisA    := Space(13)
Local cFisBC   := Space(13)
Local cNFisA   := Space(13)
Local cNFisBC  := Space(13)
Local cRemito  := Space(13)
Local oDlgMF
Local oListBoxF, oListBoxP

Private aFiscal  := {}
Private aPrinter := {}

If !lFiscal
	//Para Checar o Status da Impressora fiscal, deve-se
	//estar cadastrado como usu rio fiscal e com os parƒmetros da impressora corretos.
	//Aten‡„o
	MsgStop(Oemtoansi(STR0033)+;
	Oemtoansi(STR0034),;
	Oemtoansi(STR0035))
	Return .F.
EndIf

If ValType( lNoAsk ) <> 'L'
	lNoAsk := .F.
EndIf

If !lNoAsk .And. !MsgYesNo(OemToAnsi(STR0001))  //"Deseja Checar o Status da Impressora Fiscal ?"
	Return
EndIf

iRetorno := IFPegPDV(nHdlECF, @cPdv)
If L010AskImp(.F.,iRetorno)
   Return (.F.)
EndIf

nRet     := IFStatus(nHdlECF, '17', @cRet)      

If nRet == 1 
   Return( .F. )
EndIf      
aRet     := LjStr2Array( cRet )
GeraStat( aRet[1], aRet[2] )

If Len( aPrinter ) > 0
	nPrinter := 1
EndIf

If Len( aFiscal ) > 0
	nFiscal := 1
EndIf

cFisA   := cPdv + "-" + StrZero( Val( aRet[5] ), 8 )
cFisBC  := cPdv + "-" + StrZero( Val( aRet[3] ), 8 )
cNFisA  := cPdv + "-" + StrZero( Val( aRet[8] ), 8 )
cNFisBC := cPdv + "-" + StrZero( Val( aRet[7] ), 8 )
cRemito := cPdv + "-" + StrZero( Val( aRet[9] ), 8 )

//"Estado da Impressora Fiscal"
DEFINE MSDIALOG oDlgMF FROM 25,40 TO 360,580 TITLE OemToAnsi(STR0002) PIXEL OF oMainWnd

@ 002, 002 TO 050, 130 LABEL STR0003 OF oDlgMF  PIXEL   //" Documentos Fiscais "		
@ 002, 135 TO 050, 263 LABEL STR0004 OF oDlgMF  PIXEL   //" Notas de Credito "		
@ 053, 002 TO 121, 130 LABEL STR0005 OF oDlgMF  PIXEL   //" Status Fiscal "
@ 053, 135 TO 121, 263 LABEL STR0006 OF oDlgMF  PIXEL   //" Status da Impressora "
@ 124, 002 TO 153, 130 LABEL STR0007 OF oDlgMF  PIXEL   //" Remitos "

@ 012,005  SAY OemToAnsi(STR0008) SIZE 50, 8 OF oDlgMF PIXEL  //"Ultimo A Emitido"
@ 027,005  SAY OemToAnsi(STR0009) SIZE 50, 8 OF oDlgMF PIXEL  //"Ultimo B/C Emitido"   
@ 012,138  SAY OemToAnsi(STR0010) SIZE 50, 8 OF oDlgMF PIXEL  //"Ultima A Emitida "
@ 027,138  SAY OemToAnsi(STR0011) SIZE 50, 8 OF oDlgMF PIXEL  //"Ultima B/C Emitida" 
@ 134,005  SAY OemToAnsi(STR0012) SIZE 50, 8 OF oDlgMF PIXEL  //"Ultimo Emitido"

@ 012,075 MSGET cFisA   Size 50,10 OF oDlgMF PIXEL WHEN .F.
@ 027,075 MSGET cFisBC  Size 50,10 OF oDlgMF PIXEL WHEN .F.
@ 012,208 MSGET cNFisA  Size 50,10 OF oDlgMF PIXEL WHEN .F.
@ 027,208 MSGET cNFisBC Size 50,10 OF oDlgMF PIXEL WHEN .F.
@ 134,075 MSGET cRemito Size 50,10 OF oDlgMF PIXEL WHEN .F.

@ 058,005 LISTBOX oListBoxF VAR nFiscal  SIZE 118,060  PIXEL ITEMS aFiscal  OF oDlgMF
@ 058,138 LISTBOX oListBoxP VAR nPrinter SIZE 118,060  PIXEL ITEMS aPrinter OF oDlgMF

DEFINE SBUTTON FROM 140, 220 TYPE 1;
ACTION oDlgMF:End() ENABLE OF oDlgMF

ACTIVATE MSDIALOG oDlgMF CENTERED

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GeraStat  ³ Autor ³ Fernando Machima      ³ Data ³ 25/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descric.  ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HASAR SMH/PL-8F                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraStat( cPrinter, cFiscal )

LOCAL cBinPrn := Hex2Bin( cPrinter )
LOCAL cBinFis := Hex2Bin( cFiscal  )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificacion de Status de la Impresora                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄDieghoÄÄÙ
If SubStr( cBinPrn, 14, 1 ) == '1'
	Aadd( aPrinter, STR0013 )   //"Erro de Impressora"		
EndIf

If SubStr( cBinPrn, 13, 1 ) == '1'
	Aadd( aPrinter, STR0014 )  //"Impressora Off-line"		
EndIf

If SubStr( cBinPrn, 12, 1 ) == '1'
	Aadd( aPrinter, STR0015 )  //"Falta Papel de Diario"
EndIf

If SubStr( cBinPrn, 10, 1 ) == '1'
	Aadd( aPrinter, STR0016 )  //"Buffer de Impressora Cheio"
EndIf

If SubStr( cBinPrn, 9, 1 ) == '1'
	Aadd( aPrinter, STR0017 )  //"Buffer de Impressora Vazio"
EndIf

If SubStr( cBinPrn, 8, 1 ) == '1'
	Aadd( aPrinter, STR0018 )  //"Tampa da Impressora Aberta"
EndIf

If SubStr( cBinPrn, 2, 1 ) == '1'
	Aadd( aPrinter, STR0019 )  //"Caixa de dinheiro fechado ou ausente"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificacion de Status Fiscal                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄDieghoÄÄÙ
If SubStr( cBinFis, 3, 1 ) == '1'
	Aadd( aFiscal, STR0020 )  //"Documento Aberto"
EndIf

If SubStr( cBinFis, 4, 1 ) == '1'
	Aadd( aFiscal, STR0021 )  //"Documento Fiscal Aberto"
EndIf

If SubStr( cBinFis, 5, 1 ) == '1'
	Aadd( aFiscal, STR0022 )  //"Erro na Entrada da Data"
EndIf

If SubStr( cBinFis, 6, 1 ) == '1'
	Aadd( aFiscal, STR0023 )  //"Terminal Fiscal Fiscalizada"		
EndIf

If SubStr( cBinFis, 7, 1 ) == '1'
	Aadd( aFiscal, STR0024 )  //"Terminal Fiscal Certificada"		
EndIf

If SubStr( cBinFis, 8, 1 ) == '1'
	Aadd( aFiscal, STR0025 )  //"Mem. Fiscal a Ponto de ser preenchida"		
EndIf

If SubStr( cBinFis, 9, 1 ) == '1'
	Aadd( aFiscal, STR0026 )  //"Mem. Fiscal Cheia, Bloqueada ou Baixada"		
EndIf

If SubStr( cBinFis, 10, 1 ) == '1'
	Aadd( aFiscal, STR0027 )  //"Ultrapassou o valor total"		
EndIf

If SubStr( cBinFis, 11, 1 ) == '1'
	Aadd( aFiscal, STR0028 )  //"Comando Nao Valido Para Estado Fiscal Atual" 
EndIf

If SubStr( cBinFis, 12, 1 ) == '1'
	Aadd( aFiscal, STR0029 )  //"Datos Nao Validos em um Campo"
EndIf

If SubStr( cBinFis, 13, 1 ) == '1'
	Aadd( aFiscal, STR0030 )  //"Comando Desconhecido"
EndIf

If SubStr( cBinFis, 14, 1 ) == '1'
	Aadd( aFiscal, STR0031 )  //"Erro no check de Memoria de Trabalho" 		
EndIf

If SubStr( cBinFis, 15, 1 ) == '1'
	Aadd( aFiscal, STR0032 )  //"Error no check de Memoria Fiscal"					
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Hex2Bin   ³ Autor ³ Fernando Machima      ³ Data ³ 25/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descric.  ³Converte hexadecimal em binario                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HASAR SMH/PL-8F                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Hex2Bin( cHex )

LOCAL nX, cChar, nPos
LOCAL cRet := ''
LOCAL cAux := '0123456789ABCDEF'
LOCAL aHex := { '0000', '0001', '0010', '0011', '0100', '0101', '0110', '0111', ;
                '1000', '1001', '1010', '1011', '1100', '1101', '1110', '1111' }

For nX := 1 To Len( cHex )
	cChar := SubStr( cHex, nX, 1 )
	nPos  := At( cChar, cAux )
	If nPos <> 0
		cRet += aHex[nPos]
	EndIf
Next

Return( cRet )
