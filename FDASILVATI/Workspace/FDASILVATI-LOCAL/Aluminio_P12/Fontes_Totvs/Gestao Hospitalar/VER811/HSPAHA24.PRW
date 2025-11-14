#INCLUDE "HSPAHA24.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA24  º Autor ³ Manoel             º Data ³  27/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE PROFISSIONAIS                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAlteracoes³ L.Gustavo Caloi 28/03/06 -> Padronização da HS_MsgInf()    º±±
±±º          ³ Patricia Q. 23/05/06  -> Criacao da funcao HS_VldGD, para  º±±
±±º          ³                          evitar duplicidade de registros.  º±±
±±º          ³                          Correcao da funcao para gravacao  º±±
±±º          ³                          dos dados.                        º±±
±±º          ³                          Gravar o CPF na tabela SRA para   º±±
±±º          ³                          carregar a informacao no Browse.  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA24()
Private cCadastro := OemToAnsi(STR0001)                         //"Profissionais"
Private aRotina := {{OemtoAnsi(STR0002), "axPesqui" , 0, 1}, ; //"Pesquisar"
                    {OemtoAnsi(STR0003), "HS_MntA24", 0, 2}, ; //"Visualizar"
                    {OemtoAnsi(STR0004), "HS_MntA24", 0, 3}, ; //"Incluir"
                    {OemtoAnsi(STR0005), "HS_MntA24", 0, 4}, ; //"Alterar"
                    {OemtoAnsi(STR0006), "HS_MntA24", 0, 5}}   //"Excluir"

Private lGFR := HS_LocTab("GFR", .F.)

DbSelectArea("SRA")

mBrowse(06, 01, 22, 75, "SRA",,,,,,,,,,,,,, "RA_CODIGO <> '" + Space(Len(SRA->RA_CODIGO)) + "'")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAH241  º Autor ³ Manoel             º Data ³ 28/01/02    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Chama a Funcao de Cadastro de Profissionais                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_MntA24(cAliasA24, nRegA24, nOpcA24)
Local lAltPre := .F., nGDOpc := IIf(StrZero(aRotina[nOpcA24, 4], 2) $ "03/04", GD_INSERT + GD_UPDATE + GD_DELETE, 0)

Private aTela := {}, aGets := {}, aSTela := {{},{}}, aSGets := {{},{}}
Private aHGFB := {}, aCGFB := {}, nUGFB := 0, nLGFB := 0, oGFB
Private aHGFP := {}, aCGFP := {}, nUGFP := 0, nLGFP := 0, oGFP
Private aHGFE := {}, aCGFE := {}, nUGFE := 0, nLGFE := 0, oGFE
Private nGFBSeqFon := 0, nGFBNumTel := 0
Private nGFESeqCRM := 0, nGFECodLoc := 0, nGFECodPre := 0
Private nGFPSeqEsp := 0, nGFPCodEsp := 0, nQtdItens  := 0

DbSelectArea("SRA")
RegToMemory("SRA", aRotina[nOpcA24, 4] == 3)

If !(aRotina[nOpcA24, 4] == 3)
	DbSelectArea("GBJ")
	DbSetOrder(1) //GBJ_FILAL + GBJ_CRM
	DbSeek(xFilial("GBJ") + M->RA_CODIGO)
EndIf

RegToMemory("GBJ", aRotina[nOpcA24, 4] == 3)

HS_BDados("GFB", @aHGFB, @aCGFB, @nUGFB, 1, "", IIf(aRotina[nOpcA24, 4] # 3, "GFB->GFB_CODPRO == '" + M->RA_CODIGO + "'", Nil))
nGFBSeqFon := aScan(aHGFB, {| aVet | aVet[2] == "GFB_SEQFON"})
nGFBNumTel := aScan(aHGFB, {| aVet | aVet[2] == "GFB_NUMTEL"})

nQtdItens  := HS_BDados("GFP", @aHGFP, @aCGFP, @nUGFP, 1, "", IIf(aRotina[nOpcA24, 4] # 3, "GFP->GFP_CODCRM == '" + M->RA_CODIGO + "'", Nil))
nGFPSeqEsp := aScan(aHGFP, {| aVet | aVet[2] == "GFP_ITEESP"})
nGFPCodEsp := aScan(aHGFP, {| aVet | aVet[2] == "GFP_CODESP"})

If aRotina[nOpcA24, 4] == 3 .Or. nQtdItens == 0
	aCGFP[1, nGFPSeqEsp] := Soma1(aCGFP[1, nGFPSeqEsp], Len(aCGFP[1, nGFPSeqEsp]))
EndIf


If StrZero(aRotina[nOpcA24, 4], 2) $ "03/04"
	If EMPTY(aCGFB[1, nGFBSeqFon])
		aCGFB[1, nGFBSeqFon] := Soma1(aCGFB[1, nGFBSeqFon], Len(aCGFB[1, nGFBSeqFon]))
	EndIf
EndIf

HS_BDados("GFE", @aHGFE, @aCGFE, @nUGFE, 1, "", IIf(aRotina[nOpcA24, 4] # 3, "GFE->GFE_CODCRM == '" + M->RA_CODIGO + "'", Nil))
nGFESeqCRM := aScan(aHGFE, {| aVet | aVet[2] == "GFE_SEQCRM"})
nGFECodLoc := aScan(aHGFE, {| aVet | aVet[2] == "GFE_CODLOC"})
nGFECodPRe := aScan(aHGFE, {| aVet | aVet[2] == "GFE_CODPRE"})

If StrZero(aRotina[nOpcA24, 4], 2) $ "03/04"
	If EMPTY(aCGFE[1, nGFESeqCRM])
		aCGFE[1, nGFESeqCRM] := Soma1(aCGFE[1, nGFESeqCRM], Len(aCGFE[1, nGFESeqCRM]))
	EndIf
EndIf

nOpca := 0
aSize := MsAdvSize(.T.)
aObjects := {}
AAdd( aObjects, { 100, 030, .T., .T. } )
AAdd( aObjects, { 100, 070, .T., .T.,.T. } )

aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPObjs := MsObjSize( aInfo, aObjects, .T. )

aObjects := {}
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo := { aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], 0, 0 }
aPGDs := MsObjSize( aInfo, aObjects, .T. )


DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd
oSRA := MsMGet():New("SRA", nRegA24, nOpcA24,,,,, aPObjs[1],, 3,,,, oDlg,,, .F., "aSTela[1]", .F.)
oSRA:oBox:Align := CONTROL_ALIGN_ALLCLIENT
aSTela[1] := aClone(aTela)
aSGets[1] := aClone(aGets)
aGets := {}
aTela := {}

@ aPObjs[2, 1], aPObjs[2, 2] FOLDER oFolder2 SIZE aPObjs[2, 3], aPObjs[2, 4] Pixel OF oDlg Prompts STR0007, STR0008, STR0009, STR0010 //"Dados Complementares"###"Telefones"###"Prestadores"###"Especialidades Medicas"
oFolder2:Align := CONTROL_ALIGN_BOTTOM

oGBJ := MsMGet():New("GBJ", nRegA24, nOpcA24,,,,, aPGDs[1],, 3,,,, oFolder2:aDialogs[1],,, .F., "aSTela[2]", .F.)
oGBJ:oBox:align := CONTROL_ALIGN_ALLCLIENT
aSTela[2] := aClone(aTela)
aSGets[2] := aClone(aGets)

oGFB := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,, "+GFB_SEQFON",,,,,,, oFolder2:aDialogs[2], aHGFB, aCGFB)
oGFB:oBrowse:align := CONTROL_ALIGN_ALLCLIENT

oGFP := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,, "+GFP_ITEESP",,,,,,, oFolder2:aDialogs[4], aHGFP, aCGFP)
oGFP:oBrowse:align := CONTROL_ALIGN_ALLCLIENT
oGFP:oBrowse:bDelete := {|| IIF( oGFP:aCols[oGFP:oBrowse:nAt][Len(oGFP:aCols[oGFP:oBrowse:nAt])], HS_VldGD(oGFP:aCols[oGFP:oBrowse:nAt][nGFPCodEsp]), oGFP:DELLINE())}

oGFE := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,, "+GFE_SEQCRM",,,,,,, oFolder2:aDialogs[3], aHGFE, aCGFE)
oGFE:oBrowse:align   := CONTROL_ALIGN_ALLCLIENT
oGFE:oBrowse:bDelete := {|| IIf(FS_AltPre(2, .T.), oGfe:DELLINE(), .F.)}
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| IIf(HS_CpoObr(aSGets, aSTela, {"RA_CODIGO"}), (nOpcA := 1, oDlg:End()), .F.)}, ;
{|| nOpcA := 0, oDlg:End()})

If nOpca == 1
	Begin Transaction
	FS_GrvA24(nOpcA24, @lAltPre)
	FS_GrvGFB()
	FS_GrvGFP()
	FS_GrvGFE(@lAltPre)
	
	// Colocado para desabilitar a validacao da alteracao do prestador que por enquanto
	// nao sera feita e deveremos avaliar melhor essa situaçao, com vigencia ou algo parecido
	//If lAltPre
	// HS_GrvCPre(SRA->RA_CODIGO)
	//EndIf
	End Transaction
	
	While __lSx8
		ConfirmSx8()
	End
Else
	While __lSx8
		RollBackSx8()
	End
EndIf
Return(.T.)

Static Function FS_GrvA24(nOpcA24, lAltPre)
Local lAchouSra := .F., lAchouGbj := .F.

If aRotina[nOpcA24, 4] # 2 // nao for consulta
	DbselectArea("SRA")
	DbSetOrder(1) // RA_FILIAL + RA_MAT
	lAchouSra := DBSeek(xFilial("SRA") + M->RA_MAT)
	
	If Inclui .or. Altera
		//GRAVA CADASTRO DE FUNCIONARIOS  -- SRA
		RecLock("SRA", Inclui)
		HS_GRVCPO("SRA")
		SRA->RA_FILIAL := xFilial("SRA")
		SRA->RA_CIC := M->GBJ_CIC
		MsUnlock()
		
		If !Empty(AllTrim(M->RA_CODIGO))
			//GRAVA DADOS ADICIONAIS DO CADASTRO DE FUNCIONARIOS  -- GBJ
			DbSelectArea("GBJ")
			DbSetOrder(1)//GBJ_FILAL + GBJ_CRM
			lAchouGbj := DbSeek(xFilial("GBJ") + M->RA_CODIGO)
			
			If lAchouGbj .And. GBJ->GBJ_CODPRE <> M->GBJ_CODPRE
				lAltPre := .T.
			EndIf
			
			RecLock("GBJ", !lAchouGbj)
			HS_GRVCPO("GBJ")
			GBJ->GBJ_FILIAL := xFilial("GBJ")
			GBJ->GBJ_CRM    := M->RA_CODIGO
			MsUnlock()
			DbSelectArea("SRA")
		EndIf
	Else  // exclusao
		If lAchouSra
			// verifica se funcionario tem dados adicionais (GBJ) se tiver exclui
			DbSelectArea("GBJ")
			DbSetOrder(1)//GBJ_FILAL + GBJ_CRM
			If DbSeek(xFilial("GBJ") + M->RA_CODIGO)
				RecLock("GBJ", .F., .T.)
				DBDelete()
				MsUnlock()
				WriteSx2("GBJ")
			EndIf
			
			DbSelectArea("SRA")
			RecLock("SRA", .F., .T.)
			DBDelete()
			MsUnlock()
			WriteSx2("SRA")
		Endif
	Endif
Endif
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA24  ºAutor  ³Microsiga           º Data ³  28/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Hospitalar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_VldA24()
Local lRet := .T.
Local nPosACols := 0

If ReadVar() == "M->GBJ_CODPRE"
	If !Empty(M->GBJ_CODPRE) .And. !(lRet := FS_AltPre(1))
		HS_MsgInf(STR0012, STR0011, STR0018) //"Prestador não pode ser alterado porque ja existem depesas faturadas pra ele"###"Atenção"###"Cadastro de Profisionais"
	ElseIf !Empty(M->GBJ_CODPRE) .And. !(lRet := HS_SeekRet("GAZ", "M->GBJ_CODPRE", 1, .F., "GBJ_NOMPRE", "GAZ_FANPRE"))
		HS_MsgInf(STR0013, STR0011, STR0018) //"Prestador não cadastrado"###"Atenção"###"Cadastro de Profissionais"
	EndIf
	
ElseIf ReadVar() == "M->GBJ_CODPRO"
	If !Empty(M->GBJ_CODPRO) .And. !(lRet := HS_SeekRet("GA7", "M->GBJ_CODPRO", 1, .F., "GBJ_DESCPR", "GA7_DESC"))
		HS_MsgInf(STR0014, STR0011, STR0018) //"Procedimento não encontrado"###"Atenção"###"Cadastro de Profissionais"
	ElseIf !(lRet := GA7->GA7_CODESP $ M->GBJ_ESPEC1 + "/" + M->GBJ_ESPEC2 + "/" + M->GBJ_ESPEC3)
		HS_MsgInf(STR0015, STR0011, STR0018) //"Procedimento não permitido para a especialidade do médico"###"Atenção"###"Cadastro de Profissionais"
	EndIf
	
ElseIf ReadVar() == "M->GBJ_CPROPA"
	If !Empty(M->GBJ_CPROPA) .And. !(lRet := HS_SeekRet("GA7","M->GBJ_CPROPA",1,.f.,"GBJ_DPROPA","GA7_DESC"))
		HS_MsgInf(STR0014, STR0011, STR0018) //"Procedimento não encontrado"###"Atenção"###"Cadastro de Profissionais"
	EndIf
	
ElseIf ReadVar() == "M->GFE_CODLOC"
	If !Empty(M->GFE_CODLOC) .And. !(lRet := HS_SeekRet("GCS", "M->GFE_CODLOC", 1, .f., "GFE_NOMLOC", "GCS_NOMLOC"))
		HS_MsgInf(STR0016, STR0011, STR0018) //"Setor não encontrado"###"Atenção"###"Cadastro de Profissionais"
	ElseIf ((nPosACols := aScan(oGFE:aCols, {| aVet | aVet[nGFECodLoc] == M->GFE_CODLOC})) > 0)	.And. (nPosACols <> oGFE:nAt)
		HS_MsgInf(STR0017, STR0011, STR0018) //"Informacao ja cadastrada!"###"Atencao"###"Cadastro Profissional"
		lRet := .F.
	ElseIf !(lRet := FS_AltPre(2))
		HS_MsgInf(STR0019, STR0011, STR0018)  //"Relacionamento ja esta sendo utilizado em despesas faturadas"###"Atencao"###"Cadastro Profissional"
	EndIf
	
ElseIf ReadVar() == "M->GFE_CODPRE"
	If !Empty(M->GFE_CODPRE) .And. !(lRet := HS_SeekRet("GAZ", "M->GFE_CODPRE", 1, .f., "GFE_NOMPRE", "GAZ_FANPRE"))
		HS_MsgInf(STR0020, STR0011, STR0018) //"Prestador não encontrado"###"Atenção"###"Cadastro de Profissionais"
	ElseIf !(lRet := FS_AltPre(2))
		HS_MsgInf(STR0019, STR0011, STR0018) //"Relacionamento ja esta sendo utilizado em despesas faturadas"###"Atencao"###"Cadastro Profissional"
	EndIf
	
EndIf
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_GrvGFB ³ Autor ³ MARCELO JOSE          ³ Data ³ 31.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ GRAVA ARQUIVO DE TELEFONES DO PROFISSIONAL  NEWGET FOLDER 2³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GrvGFB()
Local nItem 				:= 0
Local cAliasOld := Alias(), lAchou := .F.
Local cGfbNumTel := ""

For nItem := 1 To Len(oGFB:aCols)
	cGfbNumTel := StrTran(oGFB:aCols[nItem, nGFBNumTel], "(", "")
	cGfbNumTel := StrTran(oGFB:aCols[nItem, nGFBNumTel], ")", "")
	cGfbNumTel := StrTran(oGFB:aCols[nItem, nGFBNumTel], "-", "")
	
	DbSelectArea("GFB")
	DbSetOrder(1)// GFB_FILIAL + GFB_CODPRO + GFB_SEQFON
	lAchou := IIf(!Empty(oGFB:aCols[nItem, nGFBSeqFon]), DbSeek(xFilial("GFB") + M->RA_CODIGO + oGFB:aCols[nItem, nGFBSeqFon]), .F.)
	If oGFB:aCols[nItem, Len(oGFB:aCols[nItem])] .And. lAchou /* exclusao */
		RecLock("GFB", .F., .T.)
		DbDelete()
		MsUnlock()
		WriteSx2("GFB")
	Else
		If !Empty(AllTrim(cGfbNumTel))
			RecLock("GFB", !lAchou)
			HS_GRVCPO("GFB", oGFB:aCols, oGFB:aHeader, nItem)
			GFB->GFB_FILIAL := xFilial("GFB")
			GFB->GFB_CODPRO := M->RA_CODIGO
			GFB->GFB_LOGARQ := HS_LogArq()
			MsUnlock()
		EndIf
	EndIf
Next

DbSelectArea(cAliasOld)
Return(Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_GrvGFP ³ Autor ³ MARCELO JOSE          ³ Data ³ 24.02.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ GRAVA ARQUIVO DE ESPECIALIDADES MEDICAS                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GrvGFP()
Local nItem 				:= 0
Local cAliasOld := Alias(), lAchou := .F.


For nItem := 1 To Len(oGFP:aCols)
	
	DbSelectArea("GFP")
	DbSetOrder(1)// GFP_FILIAL + GFP_CODCRM + GFP_ITEESP
	lAchou := IIf(!Empty(oGFP:aCols[nItem, nGFPSeqEsp]), DbSeek(xFilial("GFP") + M->RA_CODIGO + oGFP:aCols[nItem, nGFPSeqEsp]), .F.)
	If oGFP:aCols[nItem, Len(oGFP:aCols[nItem])] .And. lAchou /* exclusao */
		RecLock("GFP", .F., .T.)
		DbDelete()
		MsUnlock()
		WriteSx2("GFP")
	Else
		If !Empty(oGFP:aCols[nItem, nGFPCodEsp]) .and. !oGFP:aCols[nItem, Len(oGFP:aCols[nItem])] 
			RecLock("GFP", !lAchou)
			HS_GRVCPO("GFP", oGFP:aCols, oGFP:aHeader, nItem)
			GFP->GFP_FILIAL := xFilial("GFP")
			GFP->GFP_CODCRM := M->RA_CODIGO
			GFP->GFP_LOGARQ := HS_LogArq()
		EndIf
	EndIf
Next

DbSelectArea(cAliasOld)
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_GrvGFE ³ Autor ³ Daniel Peixoto        ³ Data ³ 19.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ GRAVA ARQUIVO DE PRESTADORES POR PROFISSIONAL              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GrvGFE(lAltPre)
Local nItem 				:= 0
Local cAliasOld := Alias()
Local lAchou    := .F.

For nItem := 1 To Len(oGFE:aCols)
	
	DbSelectArea("GFE")
	DbSetOrder(1)// GFE_FILIAL + GFE_CODCRM + GFE_SEQCRM
	lAchou := IIf(!Empty(oGFE:aCols[nItem, nGFESeqCRM]), DbSeek(xFilial("GFE") + M->RA_CODIGO + oGFE:aCols[nItem, nGFESeqCRM]), .F.)
	If oGFE:aCols[nItem, Len(oGFE:aCols[nItem])] .And. lAchou /* exclusao */
		lAltPre := .T.
		
		RecLock("GFE", .F., .T.)
		DbDelete()
		MsUnlock()
		WriteSx2("GFE")
	Else
		If !EMPTY(oGFE:aCols[nItem, nGFECodLoc]) .And. !EMPTY(oGFE:aCols[nItem, nGFECodPre])
			If !lAchou .Or. (GFE->GFE_CODLOC <> oGFE:aCols[nItem, nGFECodLoc] .Or. GFE->GFE_CODPRE <> oGFE:aCols[nItem, nGFECodPre])
				lAltPre := .T.
			EndIf
			
			RecLock("GFE", !lAchou)
			HS_GRVCPO("GFE", oGFE:aCols, oGFE:aHeader, nItem)
			GFE->GFE_FILIAL := xFilial("GFE")
			GFE->GFE_CODCRM := M->RA_CODIGO
			MsUnlock()
		EndIf
	EndIf
Next

DbSelectArea(cAliasOld)
Return(Nil)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_DescA24º Autor ³ Daniel Peixoto     º Data ³  19/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de validacao dos campos de descricao.               º±±
±±º          ³ Chamada do X3_RELACAO do campo de Acordo com o Parametro   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_DescA24(cAlias, nCpo)
Local cCodChave := ""
Local cDescri     := ""

If cAlias == "GFE"
	If nCpo == 1
		cCodChave := IIf(Inclui, "", IIf(Alias() == "TMPGFE", (Alias())->GFE_CODLOC, ""))
		If !EMPTY(cCodChave)
			cDescri := HS_IniPadr("GCS", 1, cCodChave, "GCS_NOMLOC")
		EndIf
	ElseIf  nCpo == 2
		cCodChave := IIf(Inclui, "", IIf(Alias() == "TMPGFE", (Alias())->GFE_CODPRE, ""))
		If !EMPTY(cCodChave)
			cDescri := HS_IniPadr("GAZ", 1, cCodChave, "GAZ_FANPRE")
		EndIf
	EndIf
	
EndIf

Return(cDescri)

Static Function FS_AltPre(nOpcAlt, lPressDel)
Local lRet := .T.
Local cSQL := ""
Local aArea := GetArea()
Local lAchouGfe := .F.

Default lPressDel := .F.

Return(lRet) // Colocado para desabilitar a validacao da alteracao do prestador que por enquanto
// nao sera feita e deveremos avaliar melhor essa situaçao, com vigencia ou algo parecido

If !Inclui
	
	If nOpcAlt == 2
		DbSelectArea("GFE")
		DbSetOrder(1)// GFE_FILIAL + GFE_CODCRM + GFE_SEQCRM
		lAchouGfe := DbSeek(xFilial("GFE") + M->RA_CODIGO + oGFE:aCols[oGFE:nAt, nGFESeqCrm])
		If lPressDel .And. !lAchouGfe
			RestArea(aArea)
			Return(.T.)
		EndIf
	EndIf
	
	cSQL := "SELECT 'GD' TIPO, COUNT(*) CNTDESP"
	cSQL += " FROM " + RetSQLName("GD7") + " GD7 "
	cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GD7.GD7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_STATUS > '3'"
	cSQL += " WHERE GD7.GD7_FILIAL = '" + xFilial("GD7") + "' AND GD7.D_E_L_E_T_ <> '*' "
	cSQL += " AND GD7.GD7_CODCRM = '" + M->RA_CODIGO + "' "
	
	If nOpcAlt == 1
		cSQL += " AND GD7.GD7_CODPRE = '" + GBJ->GBJ_CODPRE + "' "
	Else
		If lAchouGfe
			cSQL += " AND GD7.GD7_CODLOC = '" + GFE->GFE_CODLOC + "' "
			cSQL += " AND GD7.GD7_CODPRE = '" + GFE->GFE_CODPRE + "' "
		Else
			cSQL += " AND GD7.GD7_CODLOC = '" + oGFE:aCols[oGFE:nAt, nGFECodLoc] + "' "
		EndIf
	EndIf
	
	cSQL += "UNION ALL"
	cSQL += " SELECT 'GE' TIPO, COUNT(* ) CNTDESP"
	cSQL += " FROM " + RetSQLName("GE7") + " GE7 "
	cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GE7.GE7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' AND GCZ.GCZ_STATUS > '3'"
	cSQL += " WHERE GE7.GE7_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*' "
	cSQL += " AND GE7.GE7_CODCRM = '" + M->RA_CODIGO + "' "
	
	If nOpcAlt == 1
		cSQL += " AND GE7.GE7_CODPRE = '" + GBJ->GBJ_CODPRE + "' "
	Else
		If lAchouGfe
			cSQL += " AND GE7.GE7_CODLOC = '" + GFE->GFE_CODLOC + "' "
			cSQL += " AND GE7.GE7_CODPRE = '" + GFE->GFE_CODPRE + "' "
		Else
			cSQL += " AND GE7.GE7_CODLOC = '" + oGFE:aCols[oGFE:nAt, nGFECodLoc] + "' "
		EndIf
	EndIf
	
	cSQL := ChangeQuery(cSQL)
	
	DBUseArea(.T., "TOPCONN", TcGenQry(,, cSQL), "QRYDESP", .F., .T.)
	
	DbSelectArea("QRYDESP")
	DbGoTop()
	
	While !EOF()
		If QRYDESP->CNTDESP > 0
			lRet := .F.
		End
		DBSkip()
	EndDo
	
	DbCloseArea()
	
EndIf

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_GrvGFP ³ Autor ³ MARCELO JOSE          ³ Data ³ 24.02.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ GRAVA ARQUIVO DE ESPECIALIDADES MEDICAS                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_VLDE24()
Local lRet := .T.

If lGFR
	lRet := HS_SEEKRET("GFR","M->GFP_CODESP",1,.F.,"GFP_NOMESP","GFR_DSESPE")
Else
	lRet := HS_SEEKRET("SX5","'EM'+M->GFP_CODESP",1,.F.,"GFP_NOMESP","X5_DESCRI")
EndIf

If !lRet
	HS_MsgInf(STR0021, STR0011, STR0010) //"Especialidade NAO encontrada..."###"Atencao"###"Especialidades Medicas"
Else
	lRet := HS_VldGD(M->GFP_CODESP)
EndIf
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HS_VldGD  ³ Autor ³ Patricia Queiroz      ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a duplicidade de registros no aCols para            ³±±
±±³          ³ especialidade.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAHSP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_VldGD(cCodEsp)
Local nTot   := 0
Local nItem  := 0 

For nItem := 1 To Len(oGFP:aCols)
	If oGFP:aCols[nItem, nGFPCodEsp] == cCodEsp .And. !oGFP:aCols[nItem, Len(oGFP:aCols[nItem])]
		nTot++
	EndIf
Next nItem

If nTot > 0
	HS_MsgInf(STR0022, STR0011, STR0023) //"Especialidade já cadastrada!"###"Validação de Inclusão"
	lRet := .F.
Else
	lRet := .T.
EndIf
Return(lRet)
