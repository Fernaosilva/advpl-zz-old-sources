#INCLUDE "MNTA945.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 03 //Versao do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA945   ³ Autor ³ Felipe N. Welter      ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cadastro de Rotas do MNT                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMNT - Generico                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                      
Function MNTA945()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
Local nX

Private aRotina := MenuDef()
Private cCADASTRO := OemtoAnsi(STR0001) //"Cadastro de Rotas do MNT"

Private aChkSQL := NGRETSX9("TTT", {"TTS"})
Private bngGRAVA:= {||M945GRAVA()}
Private aCHKDEL := {}
Private aCHOICE := {}
Private aVARNAO := {}
Private aGETNAO := {{"TTS_CODROT","M->TTT_CODROT"},;
                    {"TTS_EMPROP","If(INCLUI,SM0->M0_CODIGO,M->TTT_EMPROP)"},;
                    {"TTS_FILPRO","If(INCLUI,xFilial('TTS'),M->TTT_FILPRO)"}}
Private cGETWHILE := "TTS_FILIAL == xFilial('TTS') .And. TTS_EMPROP == M->TTT_EMPROP .And. TTS_FILPRO == M->TTT_FILPRO .And. TTS_CODROT == M->TTT_CODROT"
Private cGETMAKE  := "TTT->TTT_EMPROP+TTT->TTT_FILPRO+TTT->TTT_CODROT"
Private cGETKEY   := "M->TTS_EMPROP+M->TTS_FILPRO+M->TTS_CODROT+M->TTS_CODIGO"
Private cGETALIAS := "TTS"
Private cTUDOOK   := "AllwaysTrue()"
Private cLINOK    := "M945LiOk()"

Private lStart := .T.
Private lMultEmp := GetNewPar("MV_NGMULEM","N") $ "S/P"
Private cMVEntIn := GetNewPar("MV_NGENTIN","")



aSM0Emp := NGArrayEmp({||.T.})
CursorWait()
For nX := 1 To Len(aSM0Emp)
	//Altera SX3
	NGABRESX("SX3",aSM0Emp[nX,1])
	If !Empty(Alias())
		dbSetOrder(02)
		If dbSeek("TTS_EMPESC") .And. (AllTrim(SX3->X3_RELACAO) != 'M945Relac("TTS_EMPESC")' .Or.;
										AllTrim(SX3->X3_F3) != 'YM0' .Or.;
										AllTrim(SX3->X3_VALID) != 'M945Valid("TTS_EMPESC")' .Or.;
										AllTrim(SX3->X3_WHEN) != 'M945When("TTS_EMPESC")')
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := 'M945Relac("TTS_EMPESC")'
			SX3->X3_F3      := 'YM0'
			SX3->X3_VALID   := 'M945Valid("TTS_EMPESC")'
			SX3->X3_WHEN    := 'M945When("TTS_EMPESC")'
			MsUnLock("SX3")
		EndIf
		If dbSeek("TTS_FILESC") .And. (AllTrim(SX3->X3_RELACAO) != 'M945Relac("TTS_FILESC")' .Or.;
										AllTrim(SX3->X3_F3) != 'EMPMUL' .Or.;
										AllTrim(SX3->X3_VALID) != 'M945Valid("TTS_FILESC")' .Or.;
										AllTrim(SX3->X3_WHEN) != 'M945When("TTS_FILESC")')
			RecLock("SX3",.F.)
			SX3->X3_RELACAO := 'M945Relac("TTS_FILESC")'
			SX3->X3_F3      := 'EMPMUL'
			SX3->X3_VALID   := 'M945Valid("TTS_FILESC")'
			SX3->X3_WHEN    := 'M945When("TTS_FILESC")'
			MsUnLock("SX3")
		EndIf
	EndIf
	
	If nX == Len(aSM0Emp)
		NGABRESX("SX3",SM0->M0_CODIGO)
	EndIf
Next nX
CursorArrow()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes basicas para iniciar a rotina                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !M945VLDIN()
	lStart := .F.
ElseIf Empty(cMVEntIn)
	APMSGINFO(STR0002+CHR(13)+; //"Para utilizacao da rotina é necessário configurar o parâmetro do SX6 MV_NGENTIN,"
				 STR0003,STR0004) //"que define o codigo da entrada inicial para o Controle de Portaria."###"ATENÇÃO"
	lStart := .F.
EndIf
		
If lStart
	dbSelectArea("TTT")
	dbSetOrder(1)
	dbSelectArea("TTS")
	dbSetOrder(1)
	mBrowse(6,1,22,75,"TTT")
EndIf

NGRETURNPRM(aNGBEGINPRM)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945GRAVA | Autor ³ Felipe N. Welter      ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realiza a validacao e gravacao de campos nas tabelas TTT/TTS³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M945GRAVA()
Local aOldArea := GetArea()
Local nE := nI := nS := 0
Local nMax := nMin := 2
Local nX, lRet := .T.
Local aSEQ := {}

For nX := 1 To Len(aCOLS)
	If !aCOLS[nX][Len(aCOLS[nX])]
		If aCOLS[nX][1] != "000"
			nMin := If(aCOLS[nX][1] < aCOLS[nMin][1],nX,nMin)
			nMax := If(aCOLS[nX][1] > aCOLS[nMax][1],nX,nMax)
		EndIf
	EndIf
Next nX

aEval(aCOLS,{|x|If(x[2] == '1' .And. !x[Len(x)],nS++,Nil)})
aEval(aCOLS,{|x|If(x[2] == '2' .And. !x[Len(x)],nI++,Nil)})
aEval(aCOLS,{|x|If(x[2] == '3' .And. !x[Len(x)],nE++,Nil)})

If (nS == 0) .Or. aCOLS[nMin][2] != '1'
	ShowHelpDlg("INVALIDO",{STR0005,""},2,{STR0006,""},2) //"É necessário que a primeira escala seja uma saída!"###"Informe uma escala válida, do tipo 'Saída'."
	lRet := .F.
ElseIf (nS >1)
	ShowHelpDlg("INVALIDO",{STR0007,""},2,{STR0008,""},2) //"Só é permitido informar 1 saída!"###"Altere a escala para tipo 'Intermediario'."
	lRet := .F.
EndIf

If lRet
	If (nE == 0) .Or. aCOLS[nMax][2] != '3'
		ShowHelpDlg("INVALIDO",{STR0009,""},2,{STR0010,""},2) //"É necessário que a última escala seja uma entrada!"###"Informe uma escala válida, do tipo 'Entrada'."
		lRet := .F.		
	ElseIf (nE >1)
		ShowHelpDlg("INVALIDO",{STR0011,""},2,{STR0012,""},2) //"Só é permitido informar 1 entrada!"###"Altere a escala para tipo 'Intermediário'."
		lRet := .F.
	EndIf
EndIf

If lRet .And. INCLUI
	M->TTT_EMPROP := SM0->M0_CODIGO
	M->TTT_FILPRO := xFilial("TTT")
EndIf

RestArea(aOldArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945LiOk  ³ Autor ³ Felipe N. Welter      ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao das linhas digitadas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M945LiOk()
Local nX

If !aCols[n][Len(aCols[n])]
	For nX := 1 to Len(aCols)
		If aCols[nX][1] == aCols[n][1] .AND. !aCols[nX][Len(aCols[nX])] .AND. nX != n
			HELP(" ",1,"JAGRAVADO")
			Return .f.
		Endif
	Next
Endif

If aCols[n][1] == "000" .And. aCols[n][Len(aCols[n])]
	APMSGINFO(STR0013,STR0004) //"A escala padrao nao-programada '000' não pode ser excluída!"###"ATENÇÃO"
	Return .F.
EndIf

dbSelectArea("TTS")
dbGoBottom()
dbSkip()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945SEQ   | Autor ³ Felipe N. Welter      ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o numero sequencia da chave para tabela TTS         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M945SEQ() 

Local cSeq
Local nX
Local xSeq := 0
Local aArray := {}, aSeque := {}

For nX := 1 To (Len(aCOLS)-1)
	If !aCOLS[nX][Len(aCOLS[nX])]
		cSeq := aCOLS[nX][1]
		aAdd(aArray,Val(cSeq))
	EndIf
	aAdd(aSeque,nX-1)
Next nX

ASORT(aArray)
For nX := 1 To Len(aArray)
	If aSeque[nX] != aArray[nX]
		xSeq := aSeque[nX]
		Exit
	EndIf
Next nX

xSeq := StrZero(If(xSeq == 0 .And. Len(aSeque) > 0,aSeque[Len(aArray)]+1,xSeq),3)

Return xSeq

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945CHAV  | Autor ³ Felipe N. Welter      ³ Data ³ 22/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da chave da tabela TTS                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M945CHAV()
Local aOldArea := GetArea()
Local lRet := .t.
Local nX

dbSelectArea("TTS")
dbSetOrder(01)
If dbSeek(xFilial("TTS")+SM0->M0_CODIGO+xFilial("TTS")+TTT->TTT_CODROT+M->TTS_CODIGO)
	HELP(" ",1,"JAGRAVADO")
	lRet := .F.
Else
	For nX := 1 to Len(aCols)
		If aCols[nX][1] == M->TTS_CODIGO .AND. !aCols[nX][Len(aCols[nX])] .AND. nX != n
			HELP(" ",1,"JAGRAVADO")
			lRet := .F.
		Endif
	Next
Endif

RestArea(aOldArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945When  ³ Autor ³ Felipe N. Welter      ³ Data ³ 22/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³X3_WHEN dos campos da tabela TTS                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M945When(cCampo)
Local lRet := .T.
Local nPosEmp := aSCan(aHeader,{|x| x[2] == "TTS_EMPESC"})
If (aCols[n][1] != "000")
	If !lMultEmp
		If cCampo $ "TTS_EMPESC"
			Return GetNewPar("MV_NGMULEM","N") $ "S/P"
		ElseIf cCampo $ "TTS_FILESC"
			Return !Empty(aCols[n,nPosEmp])
		EndIf
	EndIf
Else
	lRet := .F.
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945Relac ³ Autor ³ Felipe N. Welter      ³ Data ³ 22/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³X3_RELACAO dos campos da tabela TTS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M945Relac(cCampo)

Local cRet := ""

If (aCols[n][1] == "000")
	If cCampo == "TTS_TIPESC"
		cRet := "4"
	EndIf
	If cCampo == "TTS_EMPESC"
		cRet := Replicate("0",Len(TTS->TTS_EMPESC))
	EndIf
	If cCampo == "TTS_FILESC"
		cRet := Replicate("0",Len(TTS->TTS_FILESC))
	EndIf
	If cCampo == "TTS_DESCRI"
		cRet := STR0014 //"NAO-PROGRAMADO"
	EndIf
	If cCampo == "TTS_HORARI"
		cRet := "00:00"
	EndIf
Else
	If !lMultEmp .And. cCampo == "TTS_EMPESC"
		cRet := If(GetNewPar("MV_NGMULEM","N") $ "S/P",Space(Len(TTS->TTS_EMPESC)),cEmpAnt)
	EndIf
EndIf

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945Valid ³ Autor ³ Felipe N. Welter      ³ Data ³ 25/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³X3_VALID de alguns campos da tabela TTT/TTS                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA945                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M945Valid(cCampo)

Local lRet := .T.

Local nPosEmp := aSCan(aHeader,{|x| x[2] == "TTS_EMPESC"})
Local nPosFil := aSCan(aHeader,{|x| x[2] == "TTS_FILESC"})

If cCampo == "TTS_EMPESC"
	If lMultEmp
		lRet := EXISTCPO("SM0",M->TTS_EMPESC)
		If lRet
			If !Empty(M->TTS_EMPESC) .And. !Empty(aCols[n,nPosFil])
				If EXISTCPO("SM0",M->TTS_EMPESC+aCols[n,nPosFil])
					aCOLS[n][5]:= NGSEEKSM0(M->TTS_EMPESC+aCols[n,nPosFil],{"M0_NOME"})[1]
				Else
					aCOLS[n][4]:= Space(Len(aCols[n,nPosFil]))
				EndIf
			EndIf
		EndIf
	EndIf
ElseIf cCampo == "TTS_FILESC"
	If !lMultEmp .And. aCols[n,nPosEmp] != cEmpAnt
		ShowHelpDlg("INVALIDO",{STR0015,""},2,{STR0016,""},2) //"A filial selecionada não pertence à empresa corrente!"###"Informe uma filial da empresa corrente."
		lRet := .F.
	EndIf
	If lRet
		If !Empty(aCols[n,nPosEmp]) .And. !Empty(M->TTS_FILESC)
			If (lRet := EXISTCPO("SM0",aCols[n,nPosEmp]+M->TTS_FILESC))
				aCOLS[n][5]:= Padr( NGSEEKSM0(aCols[n,nPosEmp]+M->TTS_FILESC,{"M0_NOME"})[1] ,Len( aCOLS[n][5] ))
			EndIf
		EndIf
	EndIf
ElseIf cCampo == "TTT_CODROT"
	If M->TTT_CODROT == cMVEntIn
		ShowHelpDlg("INVALIDO",{STR0017,""},2,{STR0018,""},2) //"O codigo informado nao pode ser o mesmo definido para a entrada padrão do Controle de Portaria."###"Informe um código válido."
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA945FIL³ Autor ³ Felipe N. Welter      ³ Data ³ 26/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Filtro especifico para a consulta EMPMUL                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA945FIL()

Local lMultEmp := GetNewPar("MV_NGMULEM","N") $ "S/P"

If cPrograma == "MNTA945"
	If !lMultEmp
		Return SM0->M0_CODIGO == cEmpAnt
	Else
		Return SM0->M0_CODIGO == M->TTS_EMPESC
	EndIf
ElseIf cPrograma == "MNTA985"
	If !lMultEmp
		Return SM0->M0_CODIGO == cEmpAnt
	EndIf
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA945RET³ Autor ³ Felipe N. Welter      ³ Data ³ 26/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorno especifico para a consulta EMPMUL                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA945RET()

Local lMultEmp := GetNewPar("MV_NGMULEM","N") $ "S/P"

If cPrograma == "MNTA945"
	Return SM0->M0_CODFIL
ElseIf cPrograma == "MNTA985"
	If lMultEmp
		Return SM0->M0_CODIGO+SM0->M0_CODFIL
	Else
		Return SM0->M0_CODFIL
	EndIf
Else  //outros programas e SX1
	If lMultEmp
		Return SM0->M0_CODIGO+SM0->M0_CODFIL
	Else
		Return SM0->M0_CODFIL
	EndIf
EndIf

Return ""

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M945VLDIN ³ Autor ³ Felipe N. Welter      ³ Data ³ 04/06/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacoes basicas para iniciar a rotina                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MNTA945                                                     ³±±         
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M945VLDIN()

Local nX, nY
Local lRet := .T.
Local lMultEmp := If(GetNewPar("MV_NGMULEM","N")$"S/P",.T.,.F.) //Trabalha com Multiplas Empresas (TTM)
Local bBloc :=  {|| AllTrim(NGRETCPEMP("SX6",01,"X6_CONTEUD",Space(02)+"MV_NGMULEM",SM0->M0_CODIGO))=="S"}
Local aSM0Emp := NGArrayEmp(bBloc)

//TTT e TTS devem ser compartilhadas entre empresas (x2_arquivo e x2_modo)
If lMultEmp
	aTBLS := {"TTT","TTS"}
	cX2Emp := SubStr(NGRETCPEMP("SX2",01,"X2_ARQUIVO","TTT",SM0->M0_CODIGO),4,2)
	cX2Mod := NGRETCPEMP("SX2",01,"X2_MODO","TTT",SM0->M0_CODIGO)
	For nX := 1 To Len(aTBLS)
		For nY := 1 To Len(aSM0Emp)
			If (cX2Emp != SubStr(NGRETCPEMP("SX2",01,"X2_ARQUIVO",aTBLS[nX],aSM0Emp[nY,1]),4,2)) .Or.;
			   (cX2Mod != NGRETCPEMP("SX2",01,"X2_MODO",aTBLS[nX],aSM0Emp[nY,1]))
				lRet := .F.
			EndIf
		Next nY
	Next nX
	If !lRet
		MsgInfo(STR0019+CHR(13)+; //"Para utilizar a rotina no ambiente multiempresa é necessário que as"
				  STR0020+STR0021,STR0004) //"tabelas TTI/TTT/TTS "###"estejam compartilhada entre as empresas!"###"Atenção"
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Felipe N. Welter      ³ Data ³ 11/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de menu Funcional                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

Local aRotina := {{STR0022    ,"AxPesqui" , 0 , 1},; //"Pesquisar"
						{STR0023    ,"NGCAD02"  , 0 , 2},; //"Visualizar"
						{STR0024    ,"NGCAD02"  , 0 , 3},; //"Incluir"
						{STR0025    ,"NGCAD02"  , 0 , 4},; //"Alterar"
                        {STR0026    ,"NGCAD02"  , 0 , 5, 3}} //"Excluir"

Return(aRotina)