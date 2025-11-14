#INCLUDE "mt240tok.ch"
#include "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ MT240TOK ³ Autor ³ TI0941 - ANTONIO CORD.³ Data ³JULHO/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Ponto de entrada MT240TOK, para avaliar Digitacao de mov.  ³±±
±±³          ³ Interna.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Arquivos  ³ SD3                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Descri‡…o ³ PLANO DE MELHORIA CONTINUA        ³Programa   MT240TOK.PRW ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ITEM PMC  ³ Responsavel              ³ Data       	|BOPS             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      01  ³                          ³           	|                 ³±±
±±³      02  ³                          ³           	|                 ³±±
±±³      03  ³                          ³           	|                 ³±±
±±³      04  ³                          ³           	|                 ³±±
±±³      05  ³                          ³           	|                 ³±±
±±³      06  ³                          ³           	|                 ³±±
±±³      07  ³                          ³           	|                 ³±±
±±³      08  ³ Ricardo Berti            ³ 25/04/2006  	| 086323          ³±±
±±³      09  ³                          ³           	|                 ³±±
±±³      10  ³ Ricardo Berti            ³ 25/04/2006  	| 086323          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function MT240TOK()

Local _aArea        := GetArea()
Local _aAreaSD3     := SD3->(GetArea())
Local _lRet			:= .T.
Local _Mens			:= ""

If HasTemplate("DCLEST") .And. ;
	SD3->(FieldPos('D3_X_TMT')) > 0 .And. ;
	SD3->(FieldPos('D3_X_NF'))  > 0 .And. ;
	SD3->(FieldPos('D3_X_TQ'))  > 0

	If (M->D3_X_TMT == "PR" .OR. M->D3_X_TMT == "TR") .AND. ALLTRIM(FUNNAME())=="MATA240"
		
		If Empty(M->D3_X_NF) .AND. M->D3_X_TMT == "PR"
			_Mens:=_Mens+OemToAnsi(STR0001)+chr(13) //"-> Nr. da ORP deve existir "
			_lRet:=.F.
		EndIf
		SD3->(dbSetOrder(9))
		If M->D3_X_TMT == "PR"
			If (SD3->(msSeek(xFilial("SD3")+M->D3_X_NF)))
				_Mens:=_Mens+OemToAnsi(STR0002)+chr(13) //"-> Ja' existe esta ORP gravada "
				_lRet:=.F.
			EndIf
		EndIf
		SD3->(dbSetOrder(1))
		If Empty(M->D3_X_TQ)
			_Mens:=_Mens+OemToAnsi(STR0003)+chr(13) //"-> Codigo do Tanque deve ser informado "
			_lRet:=.F.
		Else
			If ! (LB2->(msSeek(xFilial("LB2")+M->D3_X_TQ+M->D3_COD)))
				_Mens:=_Mens+OemToAnsi(STR0004)+CHR(13) //"-> Tanque Nao cadastrado para este produto "
				_lRet:=.F.
			EndIf
		EndIf
		If ! _lRet
			MsgStop(_Mens,OemToAnsi(STR0005)) //"Gravacao nao sera' efetuada"
		EndIf

	EndIf

	
	//Posiciona na cessionaria
	IF !l240Auto .AND. _lRet  // Caso nao seja rotina automatica valida volume maximo.
		LB6->(dbSetOrder(1))
		If  LB6->(dbSeek(xFilial('LB6')+M->D3_LOCAL))
			_lRet:= T_TDCEA10VMAX (M->D3_COD,LB6->LB6_COD,LB6->LB6_LOJA,M->D3_LOCAL,"2",M->D3_QUANT)
		Endif
	Endif
	// Verifica se o saldo em estoque ficara negativo
	If _lRet .And. ((M->D3_TM > "500" .And. IsInCallStack("A240Inclui")))
		_lRet := T_ValEstDcl(M->D3_COD,M->D3_LOCAL,M->D3_QUANT,M->D3_EMISSAO,3)
	EndIf	

EndIf

SD3->(RestArea(_aAreaSD3))
RestArea(_aArea)

Return(_lRet)