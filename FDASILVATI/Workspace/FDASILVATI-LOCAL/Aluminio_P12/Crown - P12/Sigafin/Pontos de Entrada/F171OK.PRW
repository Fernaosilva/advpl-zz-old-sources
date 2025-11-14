#Include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ F171OK   ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 07/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Exibe tela para inclusão de parcelas na inclusão de um con ³±±
±±³         :³ trato de empréstimo.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Ponto de Entreda FINA171          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Alex Borges  ³11/12/13³ Atendimento ao chamado 285349                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function F171OK(_lPar)

Default _lPar := .F.

If _lPar
	RegToMemory("SEH",.F.)
EndIf

Private nVlrEmp  := M->EH_VALOR
Private nVlrParc := 0
Private _lRet    := .F.
Private oDlg

If M->EH_APLEMP == "EMP"
	EmpParc(_lPar)
ElseIf M->EH_APLEMP == "APL" .AND. M->EH_A_TXESC == "1"
	AplTaxa(_lPar)
ElseIf M->EH_APLEMP == "APL" .AND. M->EH_A_TXESC == "2"
	_lRet := .T.
EndIf

Return(_lRet)

*************************
Static Function EmpParc(_lPar)
*************************

Local _nVlrCurto := 0
Local _nVlrTotal := 0

DEFINE MSDIALOG oDlg TITLE "Parcelas Emprestimo" FROM 000, 000  TO 360, 400 COLORS 0, 16777215 PIXEL
//EnchoiceBar(oDlg, {||bOk()}, {||bCancel()},,{})
fGetParc(_lPar)
@ 150, 025 SAY oSay1 PROMPT "Valor Total Empréstimo" SIZE 074, 007 OF oDlg COLORS 0, 16777215 PIXEL
@ 157, 024 MSGET oVlrEmp VAR nVlrEmp SIZE 060, 010 OF oDlg PICTURE "@E 999,999,999.99" COLORS 0, 16777215 READONLY PIXEL
@ 150, 100 SAY oSay2 PROMPT "Soma das Parcelas" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
@ 157, 100 MSGET oVlrParc VAR nVlrParc SIZE 060, 010 OF oDlg PICTURE "@E 999,999,999.99" COLORS 0, 16777215 READONLY PIXEL
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||bOk()}, {||bCancel()},,{}) VALID _lRet

PC1->(dbSetOrder(1))
If _lRet
	aCols := aClone(oGetParc:aCols)
	For _I := 1 To Len(aCols)
		_lRec := !PC1->(dbSeek(xFilial()+M->EH_NUMERO+M->EH_REVISAO+aCols[_I,1]))
		If !aCols[_I,Len(aCols[_I])]
			RecLock("PC1",_lRec)
			PC1->PC1_FILIAL	:= xFilial("PC1")
			PC1->PC1_A_NUM	:= M->EH_NUMERO+M->EH_REVISAO
			PC1->PC1_A_PARC	:= aCols[_I,1]
			PC1->PC1_A_VENC	:= aCols[_I,2]
			PC1->PC1_A_VLR 	:= aCols[_I,3]
			PC1->(MsUnLock())
			If aCols[_I,2] <= M->EH_DATA + 365
				_nVlrCurto := _nVlrCurto + aCols[_I,3]
			EndIf
			_nVlrTotal := _nVlrTotal + aCols[_I,3]
		ElseIf !_lRec
			RecLock("PC1",_lRec)
			PC1->(dbDelete())
			PC1->(MsUnLock())
		EndIf
	Next _I
	PC1->(dbGoTop())
	If PC1->(dbSeek(xFilial()+M->EH_NUMERO+M->EH_REVISAO))
		_cParc := "01"
		While PC1->(!EOF())	.AND. PC1->PC1_FILIAL == xFilial("PC1") .AND. PC1->PC1_A_NUM == M->EH_NUMERO+M->EH_REVISAO
			RecLock("PC1",.F.)
			PC1->PC1_A_PARC	:= _cParc
			PC1->(MsUnLock())
			PC1->(dbSkip())
			_cParc := Soma1(_cParc)
		EndDo
	EndIf
EndIf

If _nVlrCurto > 0
	M->EH_PERCPLP := Round( ( _nVlrCurto / _nVlrTotal ) * 100 , 2 )
Else
	M->EH_PERCPLP := 0
EndIf


Return(_lRet)


*************************
Static Function AplTaxa()
*************************

DEFINE MSDIALOG oDlg TITLE "Tabela Escalonada CDI" FROM 000, 000  TO 360, 400 COLORS 0, 16777215 PIXEL
//EnchoiceBar(oDlg, {||bOk()}, {||bCancel()},,{})
fGetTaxa()
ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||bOk()}, {||bCancel()},,{}) VALID _lRet

PC1->(dbSetOrder(1))
If _lRet
	aCols := aClone(oGetTaxa:aCols)
	For _I := 1 To Len(aCols)
		_lRec := !PC2->(dbSeek(xFilial()+M->EH_NUMERO+M->EH_REVISAO+Str(aCols[_I,1],3)))
		If !aCols[_I,Len(aCols[_I])]
			RecLock("PC2",_lRec)
			PC2->PC2_FILIAL	:= xFilial("PC1")
			PC2->PC2_A_NUM	:= M->EH_NUMERO+M->EH_REVISAO
			PC2->PC2_A_DIAS	:= aCols[_I,1]
			PC2->PC2_A_TAXA	:= aCols[_I,2]
			PC2->(MsUnLock())
		ElseIf !_lRec
			RecLock("PC2",_lRec)
			PC2->(dbDelete())
			PC2->(MsUnLock())
		EndIf
	Next _I
EndIf

Return(_lRet)

*********************
Static Function bOk()
*********************
If U_F171OKVL()
	If nVlrEmp == nVlrParc .OR. M->EH_APLEMP == "APL"
		_lRet := .T.
		oDlg:End()
	Else
		MsgStop("O somatorio das parcelas esta diferente do valor do emprestimo!")
	EndIf
EndIf
Return

*************************
Static Function bCancel()
*************************
oDlg:End()
Return

**************************
Static Function fGetParc(_lPar)
**************************
Local nX
Local aHeaderEx := {}
Local aColsEx := {}
Local aFieldFill := {}
Local aFields := {"PC1_A_PARC","PC1_A_VENC","PC1_A_VLR"}
Local aAlterFields := Iif(!_lPar,{"PC1_A_VENC","PC1_A_VLR"},{})
Static oGetParc

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nX := 1 to Len(aFields)
	If SX3->(DbSeek(aFields[nX]))
		Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
		SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
	Endif
Next nX

PC1->(dbGoTop())
If PC1->(dbSeek(xFilial()+M->EH_NUMERO+M->EH_REVISAO))
	While PC1->(!EOF())	.AND. PC1->PC1_FILIAL == xFilial("PC1") .AND. PC1->PC1_A_NUM == M->EH_NUMERO+M->EH_REVISAO
		Aadd(aColsEx, {PC1->PC1_A_PARC,PC1->PC1_A_VENC,PC1->PC1_A_VLR,.F.})
		PC1->(dbSkip())
	EndDo
Else
	For nX := 1 to Len(aFields)
		If aFields[nX] == "PC1_A_PARC"
			Aadd(aFieldFill, "01")
		Else
			If DbSeek(aFields[nX])
				Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
			Endif
		EndIf
	Next nX
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)
EndIf


oGetParc := MsNewGetDados():New( 015, 000, 140, 199, GD_INSERT+GD_DELETE+GD_UPDATE, "U_F171OKVL", "AllwaysTrue", "+PC1_A_PARC", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHeaderEx, aColsEx)

Return

**************************
Static Function fGetTaxa()
**************************
Local nX
Local aHeaderEx := {}
Local aColsEx := {}
Local aFieldFill := {}
Local aFields := {"PC2_A_DIAS","PC2_A_TAXA"}
Local aAlterFields := aClone(aFields)
Static oGetTaxa

DbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nX := 1 to Len(aFields)
	If SX3->(DbSeek(aFields[nX]))
		Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
		SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
	Endif
Next nX

PC2->(dbGoTop())
If PC2->(dbSeek(xFilial()+M->EH_NUMERO+M->EH_REVISAO))
	While PC2->(!EOF())	.AND. PC2->PC2_FILIAL == xFilial("PC2") .AND. PC2->PC2_A_NUM == M->EH_NUMERO+M->EH_REVISAO
		Aadd(aColsEx, {PC2->PC2_A_DIAS,PC2->PC2_A_TAXA,.F.})
		PC2->(dbSkip())
	EndDo
Else
	/*For nX := 1 to Len(aFields)
		If DbSeek(aFields[nX])
			Aadd(aFieldFill, CriaVar(SX3->X3_CAMPO))
		Endif
	Next nX
	
	Aadd(aFieldFill, .F.)
	Aadd(aColsEx, aFieldFill)*/  // Alex Borges 11/12/2013 - Chamado 285349
	
	DbSelectArea("SX5")
	DbSeek( xFilial("SX5")+"ZY")
	While xFilial("SX5")+"ZY" == X5_FILIAL+X5_TABELA
	    Aadd(aColsEx, {GetDtoVal(Alltrim(X5_CHAVE)),GetDtoVal(Alltrim(X5_DESCRI)),.F.})
		DbSkip()
	Enddo   //  Alex Borges 11/12/2013 - Chamado 285349 
	
EndIf


oGetTaxa := MsNewGetDados():New( 015, 000, 140, 199, GD_INSERT+GD_DELETE+GD_UPDATE, "U_F171OKVL", "AllwaysTrue", "", aAlterFields,, 999, "AllwaysTrue", "", "AllwaysTrue", oDlg, aHeaderEx, aColsEx)

Return

**********************
User Function F171OKVL
**********************
Local _lRet := .T.
Local aCols := aClone(IIf(M->EH_APLEMP == "EMP",oGetParc:aCols,oGetTaxa:aCols))
Local _dAnt := CToD("//")
Local _nAnt := 0
nVlrParc := 0
If M->EH_APLEMP == "EMP"
	For _I := 1 To Len(aCols)
		If !aCols[_I,Len(aCols[_I])]
			nVlrParc += aCols[_I,3]
			If aCols[_I,2] <= _dAnt
				MsgStop("Data de vencimento invalida!")
				Return(.F.)
			Else
				_dAnt := aCols[_I,2]
			EndIf
		EndIf
	Next _I
	oVlrParc:Refresh()
ElseIf M->EH_APLEMP == "APL"
	For _I := 1 To Len(aCols)
		If !aCols[_I,Len(aCols[_I])]
			If aCols[_I,1] <= _nAnt
				MsgStop("Campo Dias esta com um conteúdo invalido!")
				Return(.F.)
			Else
				_nAnt := aCols[_I,1]
			EndIf
		EndIf
	Next _I
EndIf
Return(_lRet)

