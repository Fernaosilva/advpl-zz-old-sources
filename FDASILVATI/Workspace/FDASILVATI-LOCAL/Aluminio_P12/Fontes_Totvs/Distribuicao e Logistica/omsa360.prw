#include "Protheus.ch"
#include "OMSA360.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMSA360  ³ Autor ³ Richard Anderson      ³ Data ³ 01/08/07   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Doc.Transporte x Doc.Saida                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMSA360                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMSA360()

Private cCadastro := STR0001 //-- Doc.Transporte x Doc.Saida
Private aRotina   := {	{ STR0002, "AxPesqui"  , 0, 1 },; //"Pesquisar"
						{ STR0003, "OMA360Mnt" , 0, 2 },; //"Visualizar"
						{ STR0007, "OMA360Mnt" , 0, 3 },; //"Incluir"
						{ STR0008, "OMA360Mnt" , 0, 4 },; //"Alterar"
						{ STR0005, "OMA360Mnt" , 0, 5 }}  //"Excluir"

AjustaSX3()

dbSelectArea("DFS")
dbSetOrder(1)
dbGoTop()

mBrowse(06,01,22,75,"DFS")

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA360Mnt³ Autor ³ Richard Anderson      ³ Data ³01.08.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Interface da Rotina                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Alias da tabela                                      ³±±
±±³          ³ ExpN2: Numero do Registro                                   ³±±
±±³          ³ ExpN3: Opcao do aRotina                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA360                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA360Mnt(cAlias, nReg, nOpcx)

Local nUsado    := 0
Local nOpcA     := 0
Local aAreaSF1  := SF1->(GetArea())
Local aAreaSF2  := SF2->(GetArea())

Local aGet      := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aRecno    := {}
Local aSize     := MsAdvSize()
Local nCntFor   := 0
Local aNoFields := {}
Local oDlg
Local lContinua := .T.
Local cSeekDFP  := ''

Private aHeader := {}
Private aCols   := {}
Private oGetD   := {}
Private oEnch
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0],aGETS[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa a Variaveis da Enchoice.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "DFS", nOpcx == 3, .F. )
Aadd(aNoFields,"DFP_DOCDCT")
Aadd(aNoFields,"DFP_SERDCT")
Aadd(aNoFields,"DFP_FORNEC")
Aadd(aNoFields,"DFP_LOJFOR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Array aHeader.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("DFP")

While !Eof() .And. SX3->X3_ARQUIVO == "DFP"
	If Ascan(aNoFields,AllTrim(SX3->X3_CAMPO)) > 0
		dbSkip()
		Loop
	EndIf

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		nUsado += 1
		Aadd(aHeader, { AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Array aCols.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx != 3
	DFP->(dbSetOrder(1))
	If DFP->(dbSeek(cSeekDFP := xFilial("DFP")+DFS->(DFS_DOCDCT+DFS_SERDCT+DFS_FORNEC+DFS_LOJFOR)))
		While DFP->(!Eof()) .And. DFP->(DFP_FILIAL+DFP_DOCDCT+DFP_SERDCT+DFP_FORNEC+DFP_LOJFOR) == cSeekDFP
			Aadd(aCols,Array(nUsado+1))
			For nCntFor := 1 To nUsado
				If ( aHeader[nCntFor][10] != "V" )
					aCols[Len(aCols)][nCntFor] := DFP->(FieldGet(FieldPos(aHeader[nCntFor][2])))
				Else
					aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor,2])
				EndIf
			Next
			aCols[Len(aCols)][nUsado+1] := .F.
			DFP->(dbSkip())
		EndDo
	Else
		MsgAlert(STR0011) //"Nao existem documentos de saida vinculados a este documento de transporte!"
		lContinua := .F.
	EndIf
Else
	If Empty(aCols)
		Aadd(aCols,Array(nUsado+1))

		For nCntFor := 1 To nUsado
			aCols[1][nCntFor] := CriaVar(aHeader[nCntFor][2])
		Next nCntFor

		aCols[Len(aCols)][nUsado+1] := .F.
	EndIf
EndIf

If lContinua
	If	Empty(GDFieldGet('DFP_ITEM',1))
		GDFieldPut('DFP_ITEM',StrZero(1,Len(DFP->DFP_ITEM)),1)
	EndIf

	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 50, .T., .F. } )
	AAdd( aObjects, { 100, 60, .T., .T. } )
	aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 2 }
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 to aSize[6],aSize[5] Of oMainWnd PIXEL

		oEnch := MsMGet():New( "DFS", nReg, nOpcx,,,,, aPosObj[1],, 3,,,,,,.T. )
		//        MsGetDados(                      nT ,                  nL,                 nB,                  nR,    nOpc,     cLinhaOk,      cTudoOk,cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
		oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"OMA360LOk()","OMA360TOk()","+DFP_ITEM",.T.,,,,9999)

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, If(oGetd:TudoOk(),oDlg:End(),nOpcA := 0)},{||oDlg:End()})

	If nOpcA == 1 .And. nOpcx <> 2
		Begin Transaction
			OMA360Grv(nOpcx)
		End Transaction
	EndIf
EndIf

RestArea(aAreaSF1)

Return NIL

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA360LOk³ Autor ³ Richard Anderson      ³ Data ³22.11.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de digitacao de linha                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAOMS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA360LOk()
Local lRet    := .T.
Local nPValFre:= aScan(aHeader,{|x| AllTrim(x[2])=="DFP_VALFRE"})
Local nValFre := 0
Local nX      := 0

//-- Nao avalia linhas deletadas.
If	!GDDeleted( n )
	If lRet := MaCheckCols(aHeader,aCols,n)
		//-- Analisa se ha itens duplicados na GetDados.
		lRet := GDCheckKey( { 'DFP_FILDCS', 'DFP_DOCDCS', 'DFP_SERDCS' }, 4 )
	EndIf
EndIf

For nX := 1 To Len(aCols)
	If	!GDDeleted(nX)
		nValFre += aCols[nX,nPValFre]
	EndIf
Next nX

M->DFS_VALDIF := ABS(M->DFS_VALOR-nValFre)
oEnch:Refresh()

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMA360TOk ³ Autor ³ Richard Anderson      ³ Data ³22.11.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de confirmacao para gravacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAOMS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA360TOk()

Local lRet      := .T.
Local lRetPE    := .F.
Local lOM360DIF := ExistBlock('OM360DIF')

//-- Analisa se os campos obrigatorios da GetDados foram informados.
If	lRet
	lRet := oGetD:ChkObrigat( n )
EndIf
//-- Analisa o linha ok.
If lRet
	lRet := OMA360LOk()
EndIf

//-- Analisa se todas os itens da GetDados estao deletados.
If lRet .And. Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0
	Help( ' ', 1, 'OBRIGAT2') //Um ou alguns campos obrigatorios nao foram preenchidos no Browse.
	lRet := .F.
EndIf

If lRet .And. M->DFS_VALDIF > 0
	If !lOM360DIF
		If !MsgYesNo(OemToAnsi(STR0009),OemToAnsi(STR0010)) //"Confirma a inclusao do Doc.Transporte x Doc.Saida, ha diferença nos valores?"###"Atencao"
			lRet := .F.
		EndIf
	Else
		lRetPE:= ExecBlock('OM360DIF',.F.,.F.)
		If ValType(lRetPE) == 'L'
			lRet := lRetPE
		EndIf
	EndIf
EndIf

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA360Vld³ Autor ³ Richard Anderson      ³ Data ³19.03.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Validacao de digitacao de campos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA360                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA360Vld(cCampo)

Local lRet    := .T.
Local cFilDCS := ''
Local cDocDCS := ''
Local cSerDCS := ''
Local nValFre := 0
Default cCampo  := AllTrim(Upper(ReadVar()))

If cCampo == 'M->DFP_FILDCS' .Or. cCampo == 'M->DFP_DOCDCS' .Or. cCampo == 'M->DFP_SERDCS'
	If cCampo  == 'M->DFP_FILDCS'
		cFilDCS := M->DFP_FILDCS
		cDocDCS := GdFieldGet('DFP_DOCDCS')
		cSerDCS := GdFieldGet('DFP_SERDCS')
	ElseIf cCampo == 'M->DFP_DOCDCS'
		cFilDCS := GdFieldGet('DFP_FILDCS')
		cDocDCS := M->DFP_DOCDCS
		cSerDCS := GdFieldGet('DFP_SERDCS')
	ElseIf cCampo == 'M->DFP_SERDCS'
		cFilDCS := GdFieldGet('DFP_FILDCS')
		cDocDCS := GdFieldGet('DFP_DOCDCS')
		cSerDCS := M->DFP_SERDCS
	EndIf
	If !Empty(cFilDCS) .And. !Empty(cDocDCS) .And. !Empty(cSerDCS)
		SF2->(dbSetOrder(1))
		If SF2->(dbSeek(cFilDCS+(padr(cDocDCS,Len(SF2->F2_DOC)))+cSerDCS)) 
			nValFre += SF2->F2_FRETE
			If DA3->(dbSeek(xFilial('DA3')+SF2->F2_VEICUL1))
				If DA3->DA3_CODFOR != M->DFS_FORNEC
					MsgAlert('Atencao, Nota não foi transportada por este fornecedor!')
					lRet := .F.
				EndIf
			Else
				MsgAlert('Atencao, Veiculo não encontrado!')
				lRet := .F.
			EndIf
		Else
			Help('',1,'REGNOIS')
			lRet := .F.
		EndIf
		If lRet .And. Empty(SF2->F2_CARGA)
			MsgAlert(STR0012) //"Documento nao esta vinculado ha alguma carga!"
			lRet := .F.
		EndIf
		If lRet
			DFP->(dbSetOrder(2))
			If DFP->(dbSeek(M->DFS_DOCDCT+M->DFS_DOCDCT+M->DFS_SERDCT+M->DFS_FORNEC+M->DFS_LOJFOR+cFilDCS+cDocDCS+cSerDCS))
				MsgAlert(STR0013+cFilDCT+" "+cDocDCT+"/"+cSerDCT) //"Documento ja esta vinculado ao documento de transporte: "
				lRet := .F.
			EndIf
		EndIf
		If lRet
			GdFieldPut('DFP_CODCLI',SF2->F2_CLIENTE)
			GdFieldPut('DFP_LOJCLI',SF2->F2_LOJA)
			GdFieldPut('DFP_NOMCLI',Posicione('SA1',1,xFilial('SA1')+SF2->(F2_CLIENTE+F2_LOJA),'A1_NOME'))
/*			DAI->(dbSetOrder(3))
			If DAI->(MsSeek(cSeekDAI := xFilial("DAI")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
				While DAI->(!Eof()) .And. DAI->(DAI_FILIAL+DAI_NFISCA+DAI_SERIE+DAI_CLIENT+DAI_LOJA) == cSeekDAI
					nValFre += DAI->DAI_VALFRE
					DAI->(dbSkip())
				EndDo
			EndIf*/
			GdFieldPut('DFP_VALFRE',nValFre)
		EndIf
	EndIf
EndIf
If cCampo == 'M->DFS_DOCDCT' .Or. cCampo == 'M->DFS_SERDCT' .Or. cCampo == 'M->DFS_FORNEC' .Or. cCampo == 'M->DFS_LOJFOR'
	If	cCampo == 'M->DFS_DOCDCT' .And. Empty(M->DFS_DOCDCT)
		Help('',1,'REGNOIS')
		Return (.F.)
	ElseIf cCampo == 'M->DFS_SERDCT' .And. Empty(M->DFS_SERDCT)
		Help('',1,'REGNOIS')
		Return (.F.)
	ElseIf cCampo == 'M->DFS_FORNEC' .And. Empty(M->DFS_FORNEC)
		Help('',1,'REGNOIS')
		Return (.F.)
	ElseIf cCampo == 'M->DFS_LOJFOR' .And. Empty(M->DFS_LOJFOR)
		Help('',1,'REGNOIS')
		Return (.F.)
	ElseIf cCampo == 'M->DFS_FORNEC' .Or. cCampo == 'M->DFS_LOJFOR'
		SF1->(dbSetOrder(1))
		If SF1->(MsSeek(xFilial("SF1")+Padr(M->DFS_DOCDCT,Len(SF1->F1_DOC))+M->DFS_SERDCT+M->DFS_FORNEC+M->DFS_LOJFOR))
			M->DFS_FORNEC := SF1->F1_FORNECE
			M->DFS_LOJFOR := SF1->F1_LOJA
			M->DFS_VALOR  := SF1->F1_VALBRUT
		EndIf
		SA2->(dbSetOrder(1))
		If SA2->(MsSeek(xFilial("SA2")+M->DFS_FORNEC+M->DFS_LOJFOR))
			M->DFS_NOMFOR := SA2->A2_NOME
		EndIf
	ElseIf cCampo == 'M->DFS_VALOR' .And. M->DFS_VALOR <= 0
		Help('',1,'REGNOIS')
		Return (.F.)
	EndIf
	If !Empty(M->DFS_DOCDCT) .And. !Empty(M->DFS_SERDCT) .And. !Empty(M->DFS_FORNEC) .And. !Empty(M->DFS_LOJFOR)
		If lRet
			lRet := ExistChav('DFS',M->DFS_DOCDCT+M->DFS_SERDCT+M->DFS_FORNEC+M->DFS_LOJFOR)
		EndIf
	EndIf
EndIf

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA360Ini³ Autor ³ Richard Anderson      ³ Data ³01.08.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Inicializador padrão                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA360                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA360Ini(cCampo)

Local   xRet   := ''
Local   cDocto := ''
Default cCampo := ''

If !INCLUI
	cDocto := padr(DFP->DFP_DOCDCS,Len(SF2->F2_DOC))

	If cCampo == 'M->DFP_CODCLI'
		xRet := Posicione('SF2',1,DFP->(DFP_FILDCS+cDocto+DFP_SERDCS),'F2_CLIENTE')
	ElseIf cCampo == 'M->DFP_LOJCLI'
		xRet := Posicione('SF2',1,DFP->(DFP_FILDCS+cDocto+DFP_SERDCS),'F2_LOJA')
	ElseIf cCampo == 'M->DFP_NOMCLI'
		SF2->(dbSetOrder(1))
		If SF2->(dbSeek(DFP->(DFP_FILDCS+cDocto+DFP_SERDCS)))
			xRet := Posicione('SA1',1,xFilial('SA1')+SF2->(F2_CLIENTE+F2_LOJA),'A1_NOME')
		EndIf
	ElseIf cCampo == 'M->DFS_NOMFOR'
		xRet := Posicione('SA2',1,xFilial('SA2')+DFS->(DFS_FORNEC+DFS_LOJFOR),'A2_NOME')
	EndIf
EndIf
Return(xRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OMA360Grv³ Autor ³ Richard Anderson      ³ Data ³22.11.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Gravacao                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAOMS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OMA360Grv(nOpcR)

Local nI     := 0
Local nCnt   := 0
Local nUsado := Len(aHeader)
Local bCampo := {|nCPO| Field(nCPO) }
Local cSeekDFP:=''

DFP->(dbSetOrder(1))
If nOpcR == 3 .Or. nOpcR == 4
	dbSelectArea("DFS")
	dbSetOrder(1)
	If MsSeek(cSeekDFP := xFilial("DFS")+M->DFS_DOCDCT+M->DFS_SERDCT+M->DFS_FORNEC+M->DFS_LOJFOR)
		RecLock("DFS",.F.)
	Else
		RecLock("DFS",.T.)
	EndIf
	For nCnt := 1 TO FCount()
		FieldPut(nCnt,M->&(EVAL(bCampo,nCnt)))
	Next nCnt
	DFS->DFS_FILIAL := xFilial("DFS")
	DFS->(FkCommit())

	For nCnt := 1 To Len(aCols)
		If !GdDeleted(nCnt)
			If DFP->(!dbSeek(cSeekDFP+GdFieldGet("DFP_ITEM",nCnt)))
				RecLock("DFP",.T.)
				DFP->DFP_FILIAL := xFilial("DFP")
				DFP->DFP_DOCDCT := DFS->DFS_DOCDCT
				DFP->DFP_SERDCT := DFS->DFS_SERDCT
				DFP->DFP_FORNEC := DFS->DFS_FORNEC
				DFP->DFP_LOJFOR := DFS->DFS_LOJFOR
				DFP->DFP_ITEM   := GdFieldGet("DFP_ITEM",nCnt)
			Else
				RecLock("DFP",.F.)
			EndIf
			For nI := 1 To nUsado
				If aHeader[nI,10] != 'V'
					DFP->(FieldPut(FieldPos(aHeader[nI,2]),GDFieldGet(aHeader[nI,2],nCnt)))
				EndIf
			Next
			MsUnlock()
		ElseIf DFP->(dbSeek(cSeekDFP+GdFieldGet("DFP_ITEM",nCnt)))
			RecLock("DFP",.F.)
			dbDelete()
			MsUnLock()
		EndIf
	Next nCnt
ElseIf nOpcR == 5
	dbSelectArea("DFS")
	dbSetOrder(1)
	If MsSeek(cSeekDFP := xFilial("DFS")+M->DFS_DOCDCT+M->DFS_SERDCT+M->DFS_FORNEC+M->DFS_LOJFOR)
		For nCnt := 1 To Len(aCols)
			If DFP->(dbSeek(cSeekDFP+GdFieldGet("DFP_ITEM",nCnt)))
				RecLock("DFP",.F.)
				dbDelete()
				MsUnLock()
			EndIf
		Next nCnt
		RecLock("DFS",.F.)
		dbDelete()
		MsUnlock()
	EndIf
EndIf
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³aJustaSx3 ºAutor  ³Katia               º Data ³  24/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera o tamanho do campo - Release Frete Embarcador        º±±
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

If SX3->(DbSeek("DFP_DOCDCT"))
	cUsado:=SX3->X3_USADO

	If SX3->(DbSeek("DFP_FILDCS"))
		RecLock('SX3', .F.)
		SX3->X3_USADO:=cUsado
		MsUnlock()
	EndIf
	If SX3->(DbSeek("DFS_NOMFOR")) .And. !Empty(SX3->X3_VALID)
		RecLock('SX3', .F.)
		SX3->X3_VALID:=" "
		SX3->X3_RELACAO:="OmA360Ini('M->DFS_NOMFOR')"
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)
Return(Nil)
