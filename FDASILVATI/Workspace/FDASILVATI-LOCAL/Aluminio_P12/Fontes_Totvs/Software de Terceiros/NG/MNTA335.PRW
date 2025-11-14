#INCLUDE "MNTA335.ch"
#INCLUDE "COLORS.CH"
#Include "Protheus.ch"

#DEFINE _nVERSAO 6 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ MNTA335  ³ Autor ³ Elisangela Costa      ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao do Status da OS                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTA335()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private aRotina := MenuDef()
Private cCADASTRO := Oemtoansi(STR0001)  //"Alteração de Status da OS"

Private aCORES335 := {}, aCORESSTA := {}
Private aIndSTJ    := {}
Private bFiltraBrw := {|| Nil}
Private cRetPar := ""
aPOS1 := {15,1,95,315}
dbSelectArea("STJ")

ccondicao := 'STJ->TJ_FILIAL = "'+ xFilial("STJ")+'"'+'.And. '
ccondicao += 'STJ->TJ_LUBRIFI <> "S" .And. STJ->TJ_TERMINO = "N" .And.'
ccondicao += 'STJ->TJ_SITUACA = "P"  .And. STJ->TJ_ORDEPAI = "' +  Space(Len(STJ->TJ_ORDEPAI)) + '"'
ccondicao += '.And. MNT335FIL()'

MNT335GLE()

If Len(aCORESSTA) < 6
   MsgInfo(STR0018+CHR(13); //"Não foi cadastrado todos os tipos de status. Cadastre todos os tipos de status"
          +STR0019,STR0005)  //"na rotina de cadastramento de status da OS."# "NÃO CONFORMIDADE"
   Return .T.
EndIf

aCores := {{"TJ_STFOLUP = '"+aCORESSTA[1][1]+"'" ,aCORESSTA[1][2]},;
           {"TJ_STFOLUP = '"+aCORESSTA[2][1]+"'" ,aCORESSTA[2][2]},;
           {"TJ_STFOLUP = '"+aCORESSTA[3][1]+"'" ,aCORESSTA[3][2]},;
           {"TJ_STFOLUP = '"+aCORESSTA[4][1]+"'" ,aCORESSTA[4][2]},;
           {"TJ_STFOLUP = '"+aCORESSTA[5][1]+"'" ,aCORESSTA[5][2]},;
           {"TJ_STFOLUP = '"+aCORESSTA[6][1]+"'" ,aCORESSTA[6][2]}}

bFiltraBrw := {|| FilBrowse("STJ",@aIndSTJ,@cCondicao) }
Eval(bFiltraBrw)

nINDSTJ := INDEXORD()

mBrowse(6,1,22,75,"STJ",,,,,,aCores)
aEval(aIndSTJ,{|x| Ferase(x[1]+OrdBagExt())})
ENDFILBRW("STJ",aIndSTJ)

dbSelectArea("STJ")
Set Filter To
dbSelectArea("STJ")
dbSetOrder(01)
dbSeek(xFILIAL("STJ"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT335FIL ³ Autor ³Elisangela Costa       ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Filtra as OS de Aguardando Programacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA335                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT335FIL()

Local lRETOSFIL := .F.

dbSelectArea("TQW")
dbSetOrder(01)
If dbSeek(xFilial("TQW")+STJ->TJ_STFOLUP)
   If TQW->TQW_TIPOST <> "7 "
      lRETOSFIL := .T.
   EndIf
EndIf
dbSelectArea("STJ")

Return lRETOSFIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNT335BOTF ³ Autor ³Elisangela Costa      ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Filtra as OS do Browse conforme filtro                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA335                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT335BOTF()

dbSelectArea("STJ")
ENDFILBRW("STJ",aIndSTJ)
cRetPar   := BuildExpr("STJ",,cRetPar,.F.)
ccondicao := " "

If !Empty(cRetPar)

   ccondicao := 'STJ->TJ_FILIAL = "'+ xFilial("STJ")+'"'+'.And. '
   ccondicao += 'STJ->TJ_LUBRIFI <> "S" .And. STJ->TJ_TERMINO = "N" .And.'
   ccondicao += 'STJ->TJ_SITUACA = "P"  .And. STJ->TJ_ORDEPAI = "' +  Space(Len(STJ->TJ_ORDEPAI)) + '"'
   ccondicao += '.And. MNT335FIL() .And.'
   ccondicao +=  cRetPar

   dbSelectArea("STJ")
   Set Filter To
   bFiltraBrw := {|| FilBrowse("STJ",@aIndSTJ,@cCondicao) }
   Eval(bFiltraBrw)

Else

   ccondicao := 'STJ->TJ_FILIAL = "'+ xFilial("STJ")+'"'+'.And. '
   ccondicao += 'STJ->TJ_LUBRIFI <> "S" .And. STJ->TJ_TERMINO = "N" .And.'
   ccondicao += 'STJ->TJ_SITUACA = "P"  .And. STJ->TJ_ORDEPAI = "' +  Space(Len(STJ->TJ_ORDEPAI)) + '"'
   ccondicao += '.And. MNT335FIL()'

   dbSelectArea("STJ")
   bFiltraBrw := {|| FilBrowse("STJ",@aIndSTJ,@cCondicao) }
   Eval(bFiltraBrw)

EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA335ST ³ Autor ³Elisangela Costa       ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Permite alterar o campo de status e observacao da OS        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA335                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA335ST()

	Local oSize      := FwDefSize():New(.T.)
	Local nLinIniTla := oSize:aWindSize[1] // Linha  inicial da tela
	Local nColIniTla := oSize:aWindSize[2] // Coluna inicial da tela
	Local nLinFimTla := oSize:aWindSize[3] // Linha  final   da tela
	Local nColFimTla := oSize:aWindSize[4] -5 // Coluna final   da tela

	Private cDESCSTA, cSTATUS, cSTASALVO, cMOTALST

	dbSelectArea("TQ9")
	cMOTALST := CRIAVAR("TQ9_MOTALT")

	dbSelectArea("TQW")
	cSTATUS  := CRIAVAR("TQW_STATUS")
	cDESCSTA := CRIAVAR("TQW_DESTAT")

	dbSelectArea("STJ")
	cSTATUS   := STJ->TJ_STFOLUP
	cDESCSTA  := NGSEEK("TQW",STJ->TJ_STFOLUP,1,"SubStr(TQW_DESTAT,1,40)")
	cSTASALVO := STJ->TJ_STFOLUP

	nOpcc := 0

	Define MsDialog oDlgOS From nLinIniTla,nColIniTla TO nLinFimTla,nColFimTla Title STR0016 Pixel //"Alteracao do Status da OS:"

		@ 013,3 MSPANEL oPanel OF oDlgOS

		@ 05,007 say OemtoAnsi(STR0002) Size 60,10 Color CLR_HBLUE Of oDlgOS Pixel   //"Status OS"
		@ 15,007 MsGet cSTATUS Picture '@!' Size 21,07 F3 "TQW" Valid Naovazio() .And. MNT335VSTA(cSTATUS) Of oDlgOS Pixel HASBUTTON

		@ 05,075 say OemtoAnsi(STR0020) Size 60,10 Color CLR_HBLUE Of oDlgOS Pixel //"Descrição"
		@ 15,075 MsGet cDESCSTA Picture '@!' Size 120,07 when .F. Of oDlgOS Pixel

		If X3Obrigat("TQ9_MOTALT")
			@ 30,007 Say OemtoAnsi(STR0003) Color CLR_HBLUE Of oDlgOS Pixel   //"Motivo Alt. Status"
		Else
			@ 30,007 Say OemtoAnsi(STR0003) Of oDlgOS Pixel   //"Motivo Alt. Status"
		EndIf
		@ 40,007 Get oOBS Var cMOTALST Of oDlgOs Multiline Size 187,60 Pixel

	Activate Msdialog oDlgOS On Init EnchoiceBar(oDlgOS,{||nOpcc:=1,If(!MNTA335VAL(cSTATUS,cSTASALVO),nOpcc := 0,oDlgOS:End())},{||oDlgOS:End()})

	If nOpcc == 1

		dbSelectArea("STJ")
		RecLock("STJ",.F.)
		STJ->TJ_STFOLUP := cSTATUS
		STJ->(MsUnLock())

		dbSelectArea("TQ9")
		RecLock("TQ9",.T.)
		TQ9->TQ9_FILIAL := xFilial("TQ9")
		TQ9->TQ9_ORDEM  := STJ->TJ_ORDEM
		TQ9->TQ9_PLANO  := STJ->TJ_PLANO
		TQ9->TQ9_USUARI := cUserName
		TQ9->TQ9_STAORI := cSTASALVO
		TQ9->TQ9_STAALT := cSTATUS
		TQ9->TQ9_DATAAL := dDATABASE
		TQ9->TQ9_HRALTE := Substr(TIME(),1,5)
		TQ9->TQ9_MOTALT := cMOTALST
		TQ9->(MsUnLock())

		dbSelectArea("STJ")
		Set Filter To
		bFiltraBrw := {|| FilBrowse("STJ",@aIndSTJ,@cCondicao) }
		Eval(bFiltraBrw)

	EndIf
	If ExistBlock("MNTA3352")
		If cSTATUS <> cSTASALVO
			ExecBlock("MNTA3352",.F.,.F.,{TQ9->TQ9_ORDEM,TQ9->TQ9_PLANO,TQ9->TQ9_STAALT})
		EndIf
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT335VSTA³ Autor ³Elisangela Costa       ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o status da OS                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA335ST                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNT335VSTA(cSTATUS)

If !EXISTCPO("TQW",cSTATUS)
   dbSelectArea("STJ")
   Return .F.
Endif

dbSelectArea("TQW")
dbSetOrder(01)
If dbSeek(xFilial("TQW")+cSTATUS)
   cDESCSTA := SubStr(TQW->TQW_DESTAT,1,40)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTA335VAL³ Autor ³Elisangela Costa       ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida alteracao de status no botao de ok                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA335ST                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MNTA335VAL(cSTATUS,cSTATUSAL)

	If cSTATUSAL == cSTATUS
		MsgInfo(STR0004,STR0005) //"O Status da OS não foi alterado, altere o status."###"NÃO CONFORMIDADE"
		Return .F.
	EndIf

	If X3Obrigat("TQ9_MOTALT") .And. Empty(cMOTALST)
		MsgInfo(STR0021,STR0005) //"O motivo da alteração não foi informado."###"NÃO CONFORMIDADE"
		Return .F.
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MNT335GLE ³ Autor ³ Elisangela Costa      ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega a array com a informacoes de legenda e samafaro     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT335GLE()

Local xt

For xt := 1 To 6

  dbSelectArea("TQW")
  dbSetOrder(03)
  If dbSeek(xFilial("TQW")+Str(xt,1)+" ")

     If xt == 1
        cDESCSTA := STR0006 //"Programada com Alteração de Data"
     ElseIf xt == 2
        cDESCSTA := STR0007 //"Aguardando Material"
     ElseIf xt == 3
        cDESCSTA := STR0008 //"Aguardando Mão de Obra"
     ElseIf xt == 4
        cDESCSTA := STR0009 //"Aguardando Ferramenta"
     ElseIf xt == 5
        cDESCSTA := STR0010 //"Aguardando Equiptos Auxiliares"
     Else
	    cDESCSTA := STR0011 //"Aguardando Programacao"
     End

     If TQW->TQW_CORSTA = "1 "
        Aadd(aCORES335,{"BR_PINK",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_PINK"})
     ElseIf TQW->TQW_CORSTA = "2 "
        Aadd(aCORES335,{"BR_VERMELHO",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_VERMELHO"})
     ElseIf TQW->TQW_CORSTA = "3 "
        Aadd(aCORES335,{"BR_AMARELO",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_AMARELO"})
     ElseIf TQW->TQW_CORSTA = "4 "
        Aadd(aCORES335,{"BR_AZUL",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_AZUL"})
     ElseIf TQW->TQW_CORSTA = "5 "
        Aadd(aCORES335,{"BR_VERDE",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_VERDE"})
     ElseIf TQW->TQW_CORSTA = "6 "
        Aadd(aCORES335,{"BR_PRETO",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_PRETO"})
     ElseIf TQW->TQW_CORSTA = "7 "
        Aadd(aCORES335,{"BR_LARANJA",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_LARANJA"})
     ElseIf TQW->TQW_CORSTA = "8 "
        Aadd(aCORES335,{"BR_CINZA",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_CINZA"})
     ElseIf TQW->TQW_CORSTA = "9 "
        Aadd(aCORES335,{"BR_MARRON",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_MARRON"})
     Else
        Aadd(aCORES335,{"BR_BRANCO",cDESCSTA})
        Aadd(aCORESSTA,{TQW->TQW_STATUS,"BR_BRANCO"})
     EndIf
  EndIf

Next xt

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³Elisangela Costa       ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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

Local aRotina := {{STR0012  ,"PesqBrw"    ,0, 1},;   //"Pesquisar"
                   {STR0013 ,"NGCAD01"   ,0, 2},;   //"Visualizar"
                   {STR0014 ,"MNT335LEG"  ,0, 3},; //"Legenda"
                   {STR0015 ,"MNTA335ST"  ,0, 4}}    //"Alt. Status"

If ExistBlock("MNTA3351")
	_aRotina := ExecBlock("MNTA3351",.F.,.F.,{aRotina})
	If (ValType(_aRotina) == "A")
		aRotina := ACLONE(_aRotina)
	EndIf
EndIf

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MNT335LEG ³ Autor ³ Elisangela Costa      ³ Data ³27/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Monta a legenda                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNT335LEG()

NGLEGENDA(cCadastro,STR0014,aCORES335) //"Legenda"

Return .T.