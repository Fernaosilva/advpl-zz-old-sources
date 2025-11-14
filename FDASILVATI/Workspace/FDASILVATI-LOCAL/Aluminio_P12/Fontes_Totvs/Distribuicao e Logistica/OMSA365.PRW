#include "PROTHEUS.ch"
#include "OMSA365.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  OMSA365   º Autor º Richard Anderson   º Data º 05/08/07 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º               Conferência de Fatura de Transporte                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º  OMSA365()                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º SIGAOMS - Gestao de Distribuição                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Comentario º                                                           º±±
±±º            º                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OMSA365()

Local aCores      := {}
Private cCadastro := STR0001 //-- Conferência de Fatura de Transporte
Private aRotina   := {	{ STR0002  , "AxPesqui"  , 0, 1 },; //"Pesquisar"
						{ STR0003  , "OMA365Mnt" , 0, 2 },; //"Visualizar"
						{ STR0004  , "OMA365Mnt" , 0, 3 },; //"Incluir"
						{ STR0005  , "OMA365Mnt" , 0, 4 },; //"Alterar"
						{ STR0006  , "OMA365Mnt" , 0, 5 },; //"Excluir"
						{ STR0007  , "OMA365Mnt" , 0, 6 },; //"Autoriza &Pagto"
						{ STR0008  , "OMA365Leg" , 0, 7 } } //"Legenda"

Aadd(aCores,{"DFQ_STATUS=='1'",'BR_AMARELO'		})	//-- Em Aberto
Aadd(aCores,{"DFQ_STATUS=='2'",'BR_VERDE'		})	//-- Liberada p/ Pagto
Aadd(aCores,{"DFQ_STATUS=='3'",'BR_AZUL'		})	//-- Pagto Autorizado
Aadd(aCores,{"DFQ_STATUS=='4'",'BR_VERMELHO'	})	//-- Pagto Autorizado c/ Diferença

AjustaSX3()
OMSAtuSXB()

dbSelectArea("DFQ")
dbSetOrder(1)
dbGoTop()

mBrowse(06,01,22,75,"DFQ",,,,,,aCores)

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMA365Mnt ³ Autor ³ Richard Anderson      ³ Data ³05.08.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Interface da Rotina de Conferênci de Fatura de Transporte   ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Alias da tabela                                      ³±±
±±³          ³ ExpN2: Numero do Registro                                   ³±±
±±³          ³ ExpN3: Opcao do aRotina                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA365                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA365Mnt(cAlias, nReg, nOpcx)

Local aAreaAtu := GetArea()
Local aAreaDFR := DFR->(GetArea())
Local aAreaSM0 := SM0->(GetArea())
Local nTLinhas := 0
Local lContinua:= .T.

//-- EnchoiceBar
Local aVisual	:= {}
Local aAltera	:= {}
Local nOpcA		:= 0

//-- Dialog
Local oDlg
Local aNoFields		:= {}
Local aYesFields	:= {}

//-- Controle de dimensoes de objetos
Local aObjects		:= {}
Local aInfo			:= {}

//-- GetDados
Local nNumLinhas	:= 999

//-- Enchoice
Private oEnch

//-- EnchoiceBar
Private aTela[0][0]
Private aGets[0]

//-- GetDados
Private oGetD
Private aHeader	:= {}
Private aCols	:= {}
Private aPosObj	:= {}

Private lExclue := .T.

If (nOpcx == 4 .Or. nOpcx == 6) .And. DFQ->DFQ_STATUS $ '3|4'
	MsgAlert(STR0014) //"Pagamento autorizado para a fatura, nao sera possivel alterar ou autorizar pagamento"
	lContinua := .F.
EndIf

If lContinua
	//-- ALtera para bloquear alteracoes.
	If nOpcx == 6
		nOpcx := 5
		lExclue := .F.
	EndIf

	//-- Configura variaveis da Enchoice
	RegToMemory( cAlias, INCLUI )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define os campos que nao deverao aparecer na GetDados.                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aNoFields, "DFR_NUMFAT")

	//-- Configura variaveis da GetDados
	TMSFillGetDados( nOpcx, 'DFR', 1, xFilial('DFR') + M->DFQ_NUMFAT,	{ ||  DFR->(DFR_FILIAL + DFR_NUMFAT) },;
																		{ || .T. }, aNoFields,	aYesFields )
	nTLinhas := Len(aCols)

	If	Empty(GDFieldGet('DFR_ITEM',1))
		GDFieldPut('DFR_ITEM',StrZero(1,Len(DFR->DFR_ITEM)),1)
	EndIf

	//-- Dimensoes padroes
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 040, .T., .T. } )
	AAdd( aObjects, { 100, 060, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj := MsObjSize( aInfo, aObjects,.T.)

	DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] Of oMainWnd PIXEL
		//-- Monta a enchoice.
		oEnch := MsMGet():New( cAlias, nReg, nOpcx,,,,, aPosObj[1],, 3,,,,,,.T. )
		//        MsGetDados(                      nT ,                  nL,                 nB,                  nR,    nOpc,     cLinhaOk,      cTudoOk,cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
		oGetD := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"OMA365LOk()","OMA365TOk()","+DFR_ITEM",.T.,nil,nil,nil,nNumLinhas)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, If(oGetd:TudoOk(),oDlg:End(),nOpcA := 0)},{||nOpcA := 0,oDlg:End()})

	If nOpcx != 2 .And. nOpcA == 1
		OMA365Grv(nOpcx)
	EndIf
EndIf

RestArea(aAreaDFR)
RestArea(aAreaSM0)
RestArea(aAreaAtu)

Return nOpcA

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA360LOk³ Autor ³ Richard Anderson      ³ Data ³05.08.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de digitacao de linha                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA365                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA365LOk()
Local lRet   := .T.
Local nPValDCT:= aScan(aHeader,{|x| AllTrim(x[2])=="DFR_VALDCT"})
Local nQtdDCT:= 0
Local nValDCT:= 0
Local nX     := 0

//-- Nao avalia linhas deletadas.
If	!GDDeleted( n )
	If lRet := MaCheckCols(aHeader,aCols,n)
		//-- Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey( { 'DFR_FILDCT', 'DFR_DOCDCT', 'DFR_SERDCT' }, 4 )
	EndIf
EndIf

If	lRet
	For nX := 1 To Len(aCols)
		If	!GDDeleted(nX)
			nQtdDCT++
			nValDCT += aCols[nX,nPValDCT]
		EndIf
	Next nX

	M->DFQ_QTDDCT := nQtdDCT
	M->DFQ_VALDCT := nValDCT
	oEnch:Refresh()
EndIf

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMA360TOk ³ Autor ³ Richard Anderson      ³ Data ³05.08.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de confirmacao para gravacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA365                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA365TOk()

Local lRet := .T.

//-- Analisa se os campos obrigatorios da GetDados foram informados.
If	lRet
	lRet := oGetD:ChkObrigat( n )
EndIf
//-- Analisa o linha ok.
If lRet
	lRet := OMA365LOk()
EndIf

//-- Analisa se todas os itens da GetDados estao deletados.
If lRet .And. Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0
	Help( ' ', 1, 'OBRIGAT2') //Um ou alguns campos obrigatorios nao foram preenchidos no Browse.
	lRet := .F.
EndIf

If lRet	.And. M->DFQ_DATVEN < M->DFQ_DATEMI
	MsgAlert(STR0016) //"Data de vencimento inferior que data de emissao. Verificar."
	lRet := .F.
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA365Vld³ Autor ³ Richard Anderson      ³ Data ³05/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida antes de editar o campo.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA365                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMA365Vld(cCampo)

Local lRet     := .T.
Local aAreaSM0 := SM0->(GetArea())
Local aAreaSA2 := SA2->(GetArea())
Local cFilDCT  := ''
Local cDocDCT  := ''
Local cSerDCT  := ''
Default cCampo := AllTrim(ReadVar())

If cCampo == 'M->DFQ_NUMFAT' .Or. cCampo == 'M->DFQ_CODFOR' .Or. cCampo == 'M->DFQ_LOJFOR'
	If cCampo == 'M->DFQ_CODFOR' .Or. cCampo == 'M->DFQ_LOJFOR'
		SA2->(dbSetOrder(1))
		If SA2->(!dbSeek(xFilial('SA2')+M->DFQ_CODFOR+AllTrim(M->DFQ_LOJFOR)))
			Help('',1,'REGNOIS')
			lRet := .F.
		Else
			M->DFQ_LOJFOR := SA2->A2_LOJA
			M->DFQ_NOMFOR := SA2->A2_NOME
		EndIf
	EndIf
	If !Empty(M->DFQ_NUMFAT) .And. !Empty(M->DFQ_CODFOR) .And. !Empty(M->DFQ_LOJFOR)
		If lRet
			lRet := ExistChav('DFQ',M->DFQ_NUMFAT+M->DFQ_CODFOR+M->DFQ_LOJFOR)
		EndIf
	EndIf
ElseIf cCampo == 'M->DFR_FILDCT' .Or. cCampo == 'M->DFR_DOCDCT' .Or. cCampo == 'M->DFR_SERDCT'
	If cCampo  == 'M->DFR_FILDCT'
		cFilDCT := M->DFR_FILDCT
		cDocDCT := GdFieldGet('DFR_DOCDCT')
		cSerDCT := GdFieldGet('DFR_SERDCT')
	ElseIf cCampo == 'M->DFR_DOCDCT'
		cFilDCT := GdFieldGet('DFR_FILDCT')
		cDocDCT := M->DFR_DOCDCT
		cSerDCT := GdFieldGet('DFR_SERDCT')
	ElseIf cCampo == 'M->DFR_SERDCT'
		cFilDCT := GdFieldGet('DFR_FILDCT')
		cDocDCT := GdFieldGet('DFR_DOCDCT')
		cSerDCT := M->DFR_SERDCT
	EndIf
	If !Empty(cFilDCT) .And. !Empty(cDocDCT) .And. !Empty(cSerDCT)
		If lRet
			DFR->(dbSetOrder(2))
			If DFR->(dbSeek(xFilial('DFR')+cFilDCT+cDocDCT+cSerDCT))
				MsgAlert(STR0015+DFR->DFR_NUMFAT) //"Documento ja esta vinculado a Fatura: "
				lRet := .F.
			EndIf
		EndIf
		If lRet
			dbSelectArea("DFS")
			dbSetOrder(1)
			If MsSeek(cFilDCT+cDocDCT+cSerDCT+M->DFQ_CODFOR+M->DFQ_LOJFOR)
				GdFieldPut('DFR_VALDCT',DFS->DFS_VALOR)
			Else
				Help('',1,'REGNOIS')
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaSM0)
RestArea(aAreaSA2)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA365Grv³ Autor ³ Richard Anderson      ³ Data ³05/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA365                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMA365Grv(nOpcx)

Local aTitulo   := {}
Local cPrefDCT  := PadR(SuperGetMv("MV_PREFDCT"),Len(SE2->E2_PREFIXO))
Local cNatDCT   := PadR(SuperGetMv("MV_NATDCT"),Len(SE2->E2_NATUREZ))
Local cParcela  := Space(Len(SE2->E2_PARCELA))
Local cTitulo   := ""
Local nI        := 0
Local nCnt      := 0
Local nUsado    := Len(aHeader)
Local nValFat   := 0
Local nTam      := TamSx3("E2_NUM")[1]
Local lRetorno  := .T.

PRIVATE lMsErroAuto := .F.

Begin Transaction

If nOpcx == 3 .Or. nOpcx == 4
	RecLock( "DFQ", nOpcx == 3 )

	Aeval( dbStruct(), { |aFieldName, nI | FieldPut( nI, If('FILIAL' $ aFieldName[1],;
													   xFilial( "DFQ" ), M->&(aFieldName[1]) ) ) } )

	DFR->(dbSetOrder(1))
	For nCnt := 1 To Len(aCols)
		If !GdDeleted(nCnt)
			If DFR->(!dbSeek(xFilial('DFR')+M->DFQ_NUMFAT+GdFieldGet("DFR_ITEM",nCnt)))
				RecLock("DFR",.T.)
				DFR->DFR_FILIAL := xFilial('DFR')
				DFR->DFR_NUMFAT := M->DFQ_NUMFAT
				DFR->DFR_ITEM   := GdFieldGet("DFR_ITEM",nCnt)
			Else
				RecLock("DFR",.F.)
			EndIf
			For nI := 1 To nUsado
				If aHeader[nI,10] != 'V'
					DFR->(FieldPut(FieldPos(aHeader[nI,2]),GDFieldGet(aHeader[nI,2],nCnt)))
				EndIf
			Next
			MsUnlock()
		ElseIf DFR->(dbSeek(xFilial('DFR')+M->DFQ_NUMFAT+GdFieldGet("DFR_ITEM",nCnt)))
			RecLock("DFR",.F.)
			dbDelete()
			MsUnLock()
		EndIf
	Next nCnt
	RecLock( "DFQ",.F.)	
	If ((DFQ->DFQ_VALFAT	+DFQ->DFQ_ACRESC)-DFQ->DFQ_DECRES) <> DFQ->DFQ_VALDCT
		DFQ->DFQ_STATUS:='1'
	Else
		DFQ->DFQ_STATUS:='2'
	EndIf
	MsUnLock()
ElseIf nOpcx == 5
	If lExclue
		If DFQ->DFQ_STATUS $ '3|4'
			cTitulo := Padr(M->DFQ_NUMFAT,nTam)
			SE2->(dbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
			If SE2->(dbSeek(xFilial("SE2")+cPrefDCT+cTitulo+cParcela+"DP "+M->DFQ_CODFOR+M->DFQ_LOJFOR))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se titulo ja foi baixado total ou parcialmente                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SE2->E2_BAIXA) 
					Help(" ",1,"FA050BAIXA")
					lRetorno := .F.
				EndIf
				If SE2->E2_VALOR <> SE2->E2_SALDO .And. lRetorno
					Help(" ",1,"BAIXAPARC")
					lRetorno := .F.
				EndIf

				If lRetorno
					aTitulo := {}
					AADD(aTitulo , {"E2_PREFIXO",cPrefDCT		,NIL})
					AADD(aTitulo , {"E2_NUM"    ,cTitulo		,NIL})
					AADD(aTitulo , {"E2_PARCELA",cParcela		,NIL})
					AADD(aTitulo , {"E2_TIPO"   ,"DP "			,NIL})
					AADD(aTitulo , {"E2_NATUREZ",cNatDCT		,NIL})
					AADD(aTitulo , {"E2_FORNECE",M->DFQ_CODFOR	,NIL})
					AADD(aTitulo , {"E2_LOJA"   ,M->DFQ_LOJFOR	,NIL})
					AADD(aTitulo , {"E2_MOEDA"  ,1				,NIL})

					MSExecAuto({|x,y,z| FINA050(x,y,z)},aTitulo,,5)
					If !lMsErroAuto
						DFR->(dbSetOrder(1))
						For nCnt := 1 To Len(aCols)
							If DFR->(dbSeek(xFilial('DFR')+M->DFQ_NUMFAT+GdFieldGet("DFR_ITEM",nCnt)))
								RecLock("DFR",.F.)
								dbDelete()
								MsUnLock()
							EndIf
						Next nCnt

						RecLock('DFQ', .F.) // Exclui o Cabecalho
						DbDelete()
						MsUnLock()
					Else
						MostraErro()
					EndIf
				EndIf
			Else
				DFR->(dbSetOrder(1))
				For nCnt := 1 To Len(aCols)
					If DFR->(dbSeek(xFilial('DFR')+M->DFQ_NUMFAT+GdFieldGet("DFR_ITEM",nCnt)))
						RecLock("DFR",.F.)
						dbDelete()
						MsUnLock()
					EndIf
				Next nCnt
		
				RecLock('DFQ', .F.) // Exclui o Cabecalho
				DbDelete()
				MsUnLock()
			EndIf
		Else
			DFR->(dbSetOrder(1))
			For nCnt := 1 To Len(aCols)
				If DFR->(dbSeek(xFilial('DFR')+M->DFQ_NUMFAT+GdFieldGet("DFR_ITEM",nCnt)))
					RecLock("DFR",.F.)
					dbDelete()
					MsUnLock()
				EndIf
			Next nCnt

			RecLock('DFQ', .F.) // Exclui o Cabecalho
			DbDelete()
			MsUnLock()
		EndIf
	Else
		nValFat := (M->DFQ_VALFAT	+M->DFQ_ACRESC)-M->DFQ_DECRES
		aTitulo := {}
		AADD(aTitulo , {"E2_PREFIXO",cPrefDCT							,NIL})
		AADD(aTitulo , {"E2_NUM"    ,DFQ->DFQ_NUMFAT					,NIL})
		AADD(aTitulo , {"E2_PARCELA",cParcela							,NIL})
		AADD(aTitulo , {"E2_TIPO"   ,"DP "								,NIL})
		AADD(aTitulo , {"E2_NATUREZ",cNatDCT							,NIL})
		AADD(aTitulo , {"E2_FORNECE",DFQ->DFQ_CODFOR					,NIL})
		AADD(aTitulo , {"E2_LOJA"   ,DFQ->DFQ_LOJFOR					,NIL})
		AADD(aTitulo , {"E2_EMISSAO",DFQ->DFQ_DATEMI					,NIL})
		AADD(aTitulo , {"E2_VENCTO" ,DFQ->DFQ_DATVEN					,NIL})
		AADD(aTitulo , {"E2_VENCREA",DataValida(DFQ->DFQ_DATVEN,.T.)	,NIL})
		AADD(aTitulo , {"E2_VENCORI",DataValida(DFQ->DFQ_DATVEN,.T.) 	,NIL})
		AADD(aTitulo , {"E2_EMIS1"  ,DFQ->DFQ_DATEMI					,NIL})
		AADD(aTitulo , {"E2_MOEDA"  ,1									,NIL})
		AADD(aTitulo , {"E2_VALOR"  ,nValFat							,NIL})
		AADD(aTitulo , {"E2_VLCRUZ" ,nValFat							,NIL})

		MSExecAuto({|x,y,z| FINA050(x,y,z)},aTitulo,,3)

		If !lMsErroAuto
			RecLock( "DFQ",.F.)
			Aeval( dbStruct(), { |aFieldName, nI | FieldPut( nI, If('FILIAL' $ aFieldName[1],;
														   xFilial( "DFQ" ), M->&(aFieldName[1]) ) ) } )
			MsUnLock()
			If DFQ->DFQ_STATUS == '1'
				DFQ->DFQ_STATUS:='4'
			Else
				DFQ->DFQ_STATUS:='3'
			EndIf
		Else
			MostraErro()
		EndIf
	EndIf
EndIf

End Transaction
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA365Leg³ Autor ³ Richard Anderson      ³ Data ³05.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status da fatura                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function OMA365Leg()

BrwLegenda(	cCadastro,			STR0009, ;	//'Status'
			{{	'BR_AMARELO',	STR0010},;	//'Em Aberto'
			{	'BR_VERDE',		STR0011},;	//'Liberada p/ Pagto'
			{	'BR_AZUL',		STR0012},;	//'Pagto Autorizado'
			{	'BR_VERMELHO',	STR0013}})	//'Pagto Autorizado c/ Diferença'

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aJustaSx3 ºAutor  ³Katia               º Data ³  24/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera o tamanho do campo                                   º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
Local aArea := GetArea()
Local cUsado:=''
 
dbSelectArea('SX3')
dbSetOrder(2)
If SX3->(DbSeek("DFR_DOCDCT"))
	cUsado:=SX3->X3_USADO
	If SX3->(DbSeek("DFR_ITEM"))
		RecLock('SX3', .F.)
		SX3->X3_USADO:=cUsado
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OMSAtuSXB ³ Autor ³Katia                 ³ Data ³24/06/08   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OMS                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OMSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.
Local aArea := GetArea()

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

dbSelectArea("SXB")
dbSetOrder(1)

While SXB->( MsSeek("DFS") )
		RecLock("SXB",.F.)
		dbDelete()
		MsUnlock()
EndDo

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'1',;											//Tipo
			'01',;										//Sequencia
			'DB',;										//Coluna
			'Doc.TranspxDoc.Saida',;				//Descricao
			'Doc.TranspxDoc.Saida',;				//Descricao - Espanhol
			'Doc.TranspxDoc.Saida',;				//Descricao - Ingles
			'DFS'} )										//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'2',;											//Tipo
			'01',;										//Sequencia
			'01',;										//Coluna
			'Documento',;								//Descricao
			'Documento',;								//Descricao - Espanhol
			'Documento',;								//Descricao - Ingles
			'DFS'} )										//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'01',;										//Coluna
			'Documento',;								//Descricao
			'Documento',;								//Descricao - Espanhol
			'Documento',;								//Descricao - Ingles
			'DFS->DFS_DOCDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'02',;										//Coluna
			'Serie',;		 							//Descricao
			'Serie',;									//Descricao - Espanhol
			'Serie',;									//Descricao - Ingles
			'DFS->DFS_SERDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'03',;										//Coluna
			'Fornecedor',;		 						//Descricao
			'Fornecedor',;								//Descricao - Espanhol
			'Fornecedor',;								//Descricao - Ingles
			'DFS->DFS_FORNEC'} )						//Contem
			
AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'04',;										//Coluna
			'Loja',;		 				  				//Descricao
			'Loja',;						 				//Descricao - Espanhol
			'Loja',;						 				//Descricao - Ingles
			'DFS->DFS_LOJFOR'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'5',;											//Tipo
			'01',;										//Sequencia
			'',;											//Coluna
			'Documento',;								//Descricao
			'Documento',;								//Descricao - Espanhol
			'Documento',;								//Descricao - Ingles
			'DFS->DFS_DOCDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'5',;											//Tipo
			'02',;										//Sequencia
			'',;											//Coluna
			'Serie',;		 							//Descricao
			'Serie',;									//Descricao - Espanhol
			'Serie',;									//Descricao - Ingles
			'DFS->DFS_SERDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'5',;											//Tipo
			'03',;										//Sequencia
			'',;											//Coluna
			'Valor',;		 							//Descricao
			'Valor',;									//Descricao - Espanhol
			'Valor',;									//Descricao - Ingles
			'DFS->DFS_VALOR'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'6',;											//Tipo
			'01',;										//Sequencia
			'',;											//Coluna
			'',;				 							//Descricao
			'',;											//Descricao - Espanhol
			'',;											//Descricao - Ingles
			'DFS->DFS_FORNEC == M->DFQ_CODFOR .AND. DFS->DFS_LOJFOR == M->DFQ_LOJFOR'} )						//Contem

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0017) //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i

RestArea(aArea)
Return(Nil)
