// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 31     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "Protheus.ch"
#Include "VEICM680.CH"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  11/10/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007844_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEICM680 ³ Autor ³ Andre Luis Almeida    ³ Data ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Oportunidade de Negocios                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Veiculos                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEICM680(_cCodCli,_cLojCli,_cCdPros,_cLjPros,_lInclui)
Local aCliAux     := {}
Local nRecVDL     := 0
Local cNome       := ""
Private cCadastro := STR0001 // Oportunidade de Negocios
Private aRotina   := MenuDef()
Private nUsado    := 0
Private aDelMotiv := {}
Private lVDM_OPCFAB := ( VDM->(FieldPos("VDM_OPCFAB")) > 0 )
/////////////////////////
// variaveis do filtro //
/////////////////////////
Private M->VDM_CAMPOP := space(TamSX3("VDM_CAMPOP")[1]) // VX5
Private cTipCon       := " "
Private aTipCon       := X3CBOXAVET("VDM_TIPCON","1")
Private cCodFas       := space(TamSX3("VDM_CODFAS")[1])
Private cCodVen       := space(TamSX3("VDM_CODVEN")[1])
Private M->VDM_TIPMID := space(TamSX3("VDM_TIPMID")[1]) // VX5
Private cCodMar       := space(TamSX3("VDM_CODMAR")[1])
Private cModVei       := space(TamSX3("VDM_MODVEI")[1])
Private cCorVei       := space(TamSX3("VDM_CORVEI")[1])
Private cOpcFab       := IIf(lVDM_OPCFAB,space(TamSX3("VDM_OPCFAB")[1]),"")
Private cCodBco       := space(TamSX3("VDM_CODBCO")[1])  
Private M->VDM_FASFIN := space(TamSX3("VDM_FASFIN")[1])  
Private cNomBco       := space(TamSX3("VDM_NOMBCO")[1])  
Private cCodAge       := space(TamSX3("VDM_CODAGE")[1])  
Private cNomGer       := space(TamSX3("VDM_NOMGER")[1])  
Private cNroTel       := space(TamSX3("VDM_NROTEL")[1])  
Private cNomCid       := space(TamSX3("VDM_NOMCID")[1])  
Private M->VDM_LINCRE := space(TamSX3("VDM_LINCRE")[1])  
Private cMotivo       := "000011" // Tipo de motivo - utilizado na consulta de Motivos de Cancelamentos
Private cMotCan       := space(TamSX3("VDM_MOTCAN")[1])
Private aFiltBrowse   := {M->VDM_CAMPOP,cTipCon,aTipCon,cCodFas,cCodVen,M->VDM_TIPMID,cCodMar,cModVei,cCorVei,cCodBco,cMotivo,cMotCan,M->VDM_FASFIN,cNomBco,cCodAge,cNomGer,cNroTel,cNomCid,M->VDM_LINCRE,cOpcFab}
Private cFilCodMar    := "" // Variavel uilizada no SXB do VV2SQL
//
Private aRecInter     := {}
Private cTipInter     := ""
//
/////////////////////////
Default _cCodCli      := ""
Default _cLojCli      := ""
Default _cCdPros      := ""
Default _cLjPros      := ""
Default _lInclui      := .f. // quando é chamado do VEICM500 e VEICM510 deve sempre incluir (.t.), mesmo se não houver Oportunidade
/////////////////////////
DbSelectArea("VDL")
If Empty(_cCodCli+_cLojCli+_cCdPros+_cLjPros) // SEM Cliente e SEM Prospect
	mBrowse( 6, 1,22,75,"VDL")
Else
	nOpc    := 2
	Inclui  := .f.
	Altera  := .f.	
	If !Empty(_cCodCli+_cLojCli) // Cliente
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+_cCodCli+_cLojCli))
		cNome   := SA1->A1_NOME 
		if GetNewPar("MV_MIL0069","0") == "0"
			nRecVDL := FM_SQL("SELECT VDL.R_E_C_N_O_ AS RECVDL FROM "+RetSqlName("VDL")+" VDL WHERE VDL.VDL_FILIAL='"+xFilial("VDL")+"' AND VDL.VDL_CODCLI='"+_cCodCli+"' AND VDL.VDL_LOJCLI='"+_cLojCli+"' AND VDL.D_E_L_E_T_=' '")
		Else          
			nRecVDL := 0
		Endif	
		If nRecVDL <= 0
			VCF->(DbSetOrder(1))
			VCF->(DbSeek(xFilial("VCF")+_cCodCli+_cLojCli))
			//
			DbSelectArea("VDL")
			RecLock("VDL",.t.)
				VDL->VDL_FILIAL := xFilial("VDL")
				VDL->VDL_CODOPO := GetSXENum("VDL","VDL_CODOPO")
				ConfirmSX8()
				VDL->VDL_CODCLI := _cCodCli
				VDL->VDL_LOJCLI := _cLojCli
				VDL->VDL_NOMCLI := SA1->A1_NOME
				VDL->VDL_DDDCLI := SA1->A1_DDD
				VDL->VDL_TELCLI := SA1->A1_TEL
				VDL->VDL_EMACLI := SA1->A1_EMAIL
				VDL->VDL_NIVIMP := VCF->VCF_NIVIMP
			MsUnLock()
			nRecVDL := VDL->(RecNo())
		EndIf
	ElseIf !Empty(_cCdPros+_cLjPros) // Prospect
		SUS->(DbSetOrder(1))
		SUS->(DbSeek(xFilial("SUS")+_cCdPros+_cLjPros))
		cNome   := SUS->US_NOME
		if GetNewPar("MV_MIL0069","0") == "0"
			nRecVDL := FM_SQL("SELECT VDL.R_E_C_N_O_ AS RECVDL FROM "+RetSqlName("VDL")+" VDL WHERE VDL.VDL_FILIAL='"+xFilial("VDL")+"' AND VDL.VDL_CDPROS='"+_cCdPros+"' AND VDL.VDL_LJPROS='"+_cLjPros+"' AND VDL.D_E_L_E_T_=' '")
		Else
			nRecVDL := 0		
		Endif	
		If nRecVDL <= 0
			//
			DbSelectArea("VDL")
			RecLock("VDL",.t.)
				VDL->VDL_FILIAL := xFilial("VDL")
				VDL->VDL_CODOPO := GetSXENum("VDL","VDL_CODOPO")
				ConfirmSX8()
				VDL->VDL_CDPROS := _cCdPros
				VDL->VDL_LJPROS := _cLjPros
				VDL->VDL_NOMCLI := SUS->US_NOME
				VDL->VDL_DDDCLI := SUS->US_DDD
				VDL->VDL_TELCLI := SUS->US_TEL
				VDL->VDL_EMACLI := SUS->US_EMAIL
			MsUnLock()
			nRecVDL := VDL->(RecNo())
		EndIf
	EndIf
	VDL->(DbGoTo(nRecVDL))
	nOpc    := 4
	Altera  := .t.
	//
	aCliAux := {_cCodCli,_cLojCli,cNome,nOpc,nRecVDL,_cCdPros,_cLjPros}
	//
	VCM680("VDL",nRecVDL,nOpc,aCliAux,_lInclui)
	//
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680   ³ Autor ³ Andre Luis Almeida    ³ Data ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de Cadastro das Oportunidades de Negocios             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680(cAlias, nReg, nOpc, aAux, _LInclui)
Local aObjects  := {}, aPos := {}, aInfo := {}
Local aSizeHalf := MsAdvSize(.t.) // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local bCampo := { |nCPO| Field(nCPO) }, nCntFor := 0, _ni := 0, _lRet := .t.
Local cTitulo, cAliasEnchoice, cAliasGetD, cLinOk, cFieldOk
Local nPosAcesso := 0
Local aAuxAcesso := {}
Local nVDMFILATE := 0
Local nVDMNUMATE := 0
Local nVDMITETRA := 0
Local nVDMSTAATE := 0
Local nVDMCODMAR := 0
Local nVDMMODVEI := 0
Local nVDMCORVEI := 0
Local nVDMMOTCAN := 0
Local oFont1     := TFont():New(,9, 18,, .F.,,,,,,,,,,,)
Local lOkTela    := .f.
Local lFoundVDM  := .f.

Private aNewBot   := {}
Private nLenaCols := 0
Private aCols := {}, aHeader := {}, aCpoEnchoice := {}
Private oAuxEnchoice
Private oAuxGetDados
Private oAuxDlg
Private aLimpaVDM := {}
Default aAux := {}
Default _lInclui := .f. // quando é chamado do VEICM500 e VEICM510 deve sempre incluir (.t.), mesmo se não houver Oportunidade

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes de acesso para a Modelo 3                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpcE := nOpc // 2-Visualizar / 3-Incluir / 4-Alterar
nOpcG := nOpc // 2-Visualizar / 3-Incluir / 4-Alterar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("VDL", .T.)

aCpoEnchoice :={}
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("VDL")

While !Eof() .And. (x3_arquivo == "VDL")
	If X3USO(x3_usado) .And. cNivel >= x3_nivel
		AADD(aCpoEnchoice, x3_campo)
		&("M->" + x3_campo) := CriaVar(x3_campo)
	EndIf

	dbSkip()
EndDo

If !(Inclui)
	DbSelectArea("VDL")
	For nCntFor := 1 TO FCount()
		M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)
	Next
EndIf

If len(aAux) > 0
	dbSelectArea("VDL")
	If aAux[5] > 0
		dbGoto(aAux[5])
		nOpcE := 2 // 2-Visualizar / 3-Incluir / 4-Alterar
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nUsado := 0

dbSelectArea("SX3")
dbSeek("VDM")

aHeader := {}
aAlter  := {}
aRepl   := {}

While !Eof() .And. (x3_arquivo == "VDM")
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .And. !(x3_campo $ "VDM_CODOPO/VDM_QTDINT/")
		nUsado := nUsado + 1
		aAdd(aHeader, { TRIM(X3Titulo()), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_f3, x3_context, x3cbox(), x3_relacao })
		&("M->" + x3_campo) := CriaVar(x3_campo)

		If SX3->X3_VISUAL <> "V"
			Aadd(aAlter, SX3->X3_CAMPO)
		EndIf

		If ( SX3->X3_VISUAL <> "V" ) .Or. (SX3->X3_VISUAL == "V" .And.;
			!(x3_campo $ "VDM_CODOPO/VDM_CODINT/VDM_FILATE/VDM_NUMATE/VDM_ITETRA/VDM_STAATE/"))
			Aadd(aRepl, SX3->X3_CAMPO)
		EndIf
	EndIf

	dbSkip()
EndDo

dbSelectArea("VDM")
ADHeadRec("VDM", aHeader)

nUsado := Len(aHeader)

VAI->(DbSetOrder(4))
VAI->(DbSeek(xFilial("VAI") + __cUserID))
If VAI->VAI_VABAON == "0"
	MsgStop(STR0054, STR0029) // Usuario sem permissao! / Atencao
	Return()
EndIf

aCols := {}

dbSelectArea("VDM")
dbSetOrder(1)

If dbSeek(xFilial("VDM") + M->VDL_CODOPO)
	lFoundVDM := .t.

	// Apenas rotinas VEICM500 e VEICM510 devem sempre carregar o aCols
	// Caso o aCols esteja em branco pela permissão para Visualização
	// Deve Incluir uma linha vazia
	If _lInclui
		OM680Acols(nOpc) // Carrega aCols com os Interesses de determinada Oportunidade
	EndIf
EndIf

If nOpc == 3 .Or. !lFoundVDM .Or. (_lInclui .And. Len(aCols) == 0)
	aCols := {Array(nUsado + 1)}
	aCols[1,nUsado + 1] := .F.	
	For _ni := 1 to nUsado
		&& verifica se e a coluna de controle do walk-thru
		If IsHeadRec(aHeader[_ni,2])
			aCols[Len(aCols),_ni] := 0
		ElseIf IsHeadAlias(aHeader[_ni,2])
			aCols[Len(aCols),_ni] := "VDM"
		Else
			aCols[1,_ni] := CriaVar(aHeader[_ni,2])
		EndIf
	Next
ElseIf !_lInclui // Demais rotinas e menu. Pode ter a aCols em branco.
	OM680Acols(nOpc) // Carrega aCols com os Interesses de determinada Oportunidade
EndIf

If Len(aCols) > 0
	If len(aLimpaVDM) > 0
		// Fator de reducao 80%
		For nCntFor := 1 to Len(aSizeHalf)
			aSizeHalf[nCntFor] := INT(aSizeHalf[nCntFor] * 0.80)
		Next

		aInfo := { aSizeHalf[1], aSizeHalf[2],aSizeHalf[3] ,aSizeHalf[4], 3, 3 } // Tamanho total da tela

		// Configura os tamanhos dos objetos
		aObjects := {}
		AAdd( aObjects, { 0, 15, .T., .f. } ) // Problema
		AAdd( aObjects, { 0,  0, .T., .T. } ) // Interesses
		AAdd( aObjects, { 0, 15, .T., .f. } ) // Pergunta
		aPos := MsObjSize( aInfo, aObjects )

		lOkTela := .f.

		DEFINE MSDIALOG oVEICM680 TITLE STR0001 FROM aSizeHalf[7], 0 TO aSizeHalf[6], aSizeHalf[5] OF oMainWnd PIXEL // Oportunidade de Negocios

		@ aPos[1,1] + 003, aPos[1,2] + 003 SAY (STR0055) FONT oFont1 OF oVEICM680 PIXEL COLOR CLR_RED // Os Interesses abaixo estao relacionados a Itens excluidos no Atendimento 

		@ aPos[2,1], aPos[2,2] LISTBOX oLboxVDM FIELDS HEADER;
			STR0022, ; // Marca
			STR0023, ; // Modelo
			STR0024, ; // Cor
			STR0056, ; // Filial
			STR0057, ; // Atendimento
			STR0058, ; // Item
			STR0059  ; // Status
			COLSIZES 25, 110, 70, 50, 40, 35, 50 SIZE aPos[2,4], aPos[2,3] - aPos[2,1] OF oVEICM680 PIXEL
			oLboxVDM:SetArray(aLimpaVDM)
			oLboxVDM:bLine := { || { aLimpaVDM[oLboxVDM:nAt,03],;
			aLimpaVDM[oLboxVDM:nAt,04],;
			aLimpaVDM[oLboxVDM:nAt,05],;
			aLimpaVDM[oLboxVDM:nAt,06],;
			aLimpaVDM[oLboxVDM:nAt,07],;
			aLimpaVDM[oLboxVDM:nAt,08],;
			aLimpaVDM[oLboxVDM:nAt,09]}}

		@ aPos[3,1] + 002, aPos[3,2] + 003 SAY (STR0060) FONT oFont1 OF oVEICM680 PIXEL COLOR CLR_RED // Deseja limpar os relacionamentos para utilizar os Interesses futuramente?

		ACTIVATE MSDIALOG oVEICM680 CENTER ON INIT (EnchoiceBar(oVEICM680, {|| lOkTela := .t., oVEICM680:End()}, {|| oVEICM680:End()},,))

		If lOkTela // Limpar relacionamento do VDM -> Sim
			For _ni := 1 to len(aLimpaVDM)
				DbSelectArea("VDM")
				DbGoTo(aLimpaVDM[_ni,1])

				RecLock("VDM", .f.)
				VDM->VDM_FILATE := ""
				VDM->VDM_NUMATE := ""
				If nVDMITETRA > 0
					VDM->VDM_ITETRA := ""
				EndIf
				MsUnLock()

				aCols[aLimpaVDM[_ni,2],nVDMFILATE] := M->VDM_FILATE := ""
				aCols[aLimpaVDM[_ni,2],nVDMNUMATE] := M->VDM_NUMATE := ""
				aCols[aLimpaVDM[_ni,2],nVDMSTAATE] := M->VDM_STAATE := ""

				If nVDMITETRA > 0
					aCols[aLimpaVDM[_ni,2],nVDMITETRA] := M->VDM_ITETRA := ""
				EndIf
			Next
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a Modelo 3                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo       := STR0001 // Oportunidade de Negocios
	cAliasEnchoice:= "VDL"
	cAliasGetD    := "VDM"
	cLinOk        := "FG_OBRIGAT()"
	cFieldOk      := "FG_MEMVAR().and.VCM680FOK()"
	//
	If (nOpcE == 3 .Or. nOpcE == 2) .And. len(aAux) > 0
		M->VDL_CODCLI := aAux[1] // Codigo Cliente
		M->VDL_LOJCLI := aAux[2] // Loja Cliente
		M->VDL_NOMCLI := aAux[3] // Nome
		M->VDL_CDPROS := aAux[6] // Codigo Prospect
		M->VDL_LJPROS := aAux[7] // Loja Prospect

		If !Empty(M->VDL_CODCLI + M->VDL_LOJCLI) // Cliente
			SA1->(dbSetOrder(1))
			If SA1->(dbSeek(xFilial("SA1") + M->VDL_CODCLI + M->VDL_LOJCLI))
				M->VDL_NOMCLI := SA1->A1_NOME
				If Empty(M->VDL_DDDCLI)
					M->VDL_DDDCLI := SA1->A1_DDD
				EndIf

				If Empty(M->VDL_TELCLI)
					M->VDL_TELCLI := SA1->A1_TEL
				EndIf

				If Empty(M->VDL_EMACLI)
					M->VDL_EMACLI := SA1->A1_EMAIL
				EndIf

				If Empty(M->VDL_NIVIMP)
					VCF->(dbSetOrder(1))
					If VCF->(dbSeek(xFilial("VCF") + M->VDL_CODCLI + M->VDL_LOJCLI))
						M->VDL_NIVIMP := VCF->VCF_NIVIMP
					EndIf
				EndIf
			EndIf
		ElseIf !Empty(M->VDL_CDPROS + M->VDL_LJPROS) // Prospect
			SUS->(dbSetOrder(1))
			If SUS->(dbSeek(xFilial("SUS") + M->VDL_CDPROS + M->VDL_LJPROS))
				M->VDL_NOMCLI := SUS->US_NOME
				If Empty(M->VDL_DDDCLI)
					M->VDL_DDDCLI := SUS->US_DDD
				EndIf

				If Empty(M->VDL_TELCLI)
					M->VDL_TELCLI := SUS->US_TEL
				EndIf

				If Empty(M->VDL_EMACLI)
					M->VDL_EMACLI := SUS->US_EMAIL
				EndIf
			EndIf
		EndIf
	EndIf

	If nOpcE > 0
		VCM680F4(nOpc, .T.)

		If nOpc == 3 .Or. nOpc == 4
			aAdd(aNewBot, {"PMSUSER", {|| VCM680F4(nOpc, .F.), VCM680PROS(), VCM680F4(nOpc, .T.)}, (STR0047)}) // Converter Prospect em Cliente
			aAdd(aNewBot, {"PCO_COINC", {|| VCM680F4(nOpc, .F.), VCM680REPL(nOpc), VCM680F4(nOpc, .T.)}, (STR0051 + " <F4>")}) // Replicar
		EndIf

		aAdd(aNewBot, {"BMPVISUAL", {|| VCM680F4(nOpc, .F.), VCM680VATE(), VCM680F4(nOpc, .T.)}, (STR0041)}) // Visual.Atendimento

		FM_Mod3(cTitulo, cAliasEnchoice, cAliasGetD, @aCpoEnchoice,, @aHeader, @aCols, cFieldOk, cLinOk;
			,,, nOpcE, nOpcG,, oMainWnd, @oAuxDlg, @oAuxEnchoice, @oAuxGetDados,,,,,,,, 20, aAlter)

		oAuxGetDados:oBrowse:bChange := {|| FG_MEMVAR(oAuxGetDados:aHeader, oAuxGetDados:aCols, oAuxGetDados:nAt), VCM680CHANGE()}
		oAuxGetDados:oBrowse:bDelete := {|| VCM680F4(nOpc, .F.), VCM680DEL(), VCM680F4(nOpc, .T.)}

		/////////////////////////////////////////////////////////////
		// Verificar se o usuario tem permissao para cadastrar SA1 //
		/////////////////////////////////////////////////////////////
		aAuxAcesso := FMX_LEVXNU(, "MATA030")
		nPosAcesso := aScan(aAuxAcesso, { |x| x[1] == "MATA030" })

		If nPosAcesso > 0 .And. SubStr(aAuxAcesso[nPosAcesso,2], 3, 1) == "x" // 3 = Inluir
			// Alterar F3 do campo "VDL_CODCLI" para possibilitar usuario cadastrar novo Cliente //
			oAuxEnchoice:oBox:Cargo[aScan(aCpoEnchoice, {|x| x == "VDL_CODCLI"})]:CF3 := "SA1" // SXB com o INCLUIR do SA1
		EndIf

		ACTIVATE MSDIALOG oAuxDlg ON INIT EnchoiceBar(oAuxDlg, {|| IIF(VCM680F4(nOpc, .F.) .And. VCM680TOK(nOpc);
			.And. VCM680GRV(nOpcG) .And. VCM680F4(nOpc, .T.), oAuxDlg:End(), .f.) }, {|| oAuxDlg:End()},, aNewBot)

		VCM680F4(nOpc, .F.)

		If Type("aRecInter") == "U"
			aRecInter := {}
		EndIf

		If len(aRecInter) > 0
			If cTipInter == "1"
				VXA018OPORT(aRecInter) // Abrir Atendimento com os Interesses desejados
			ElseIf cTipInter == "2"
				VXA030OPORT(aRecInter) // Abrir Faturamento Direto com os Interesses desejados
			EndIf

			aRecInter := {} // Limpar vetor para nao chamar novamente
		EndIf
	EndIf
Else
	// Se aCols em branco
	MsgStop(STR0065, STR0029) // "Não existem Interesses relacionados ao código de vendedor do usuário logado!" / Atencao
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680F4 ³ Autor ³  Andre Luis Almeida        ³ Data ³ 01/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seta tecla F4 (replicar linha aCols)                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680F4(nOpc,lF4)
If ( nOpc == 3 .or. nOpc == 4 ) .and. lF4
	SetKey(VK_F4,{|| VCM680REPL(nOpc) })
Else
	SetKey(VK_F4, Nil )
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680F4 ³ Autor ³  Andre Luis Almeida        ³ Data ³ 01/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seta tecla F4 (replicar linha aCols)                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680REPL(nOpc)
Local aRet      := {}
Local aParamBox := {}
Local ni        := 0
Local nX        := 0
Local nLinha    := 0
VCM680F4(nOpc,.F.)
AADD(aParamBox,{1,STR0052,1,"@R 999","MV_PAR01>0","",".T.",50,.f.}) // Qtd. a Replicar
If ParamBox(aParamBox,STR0051+" <F4>",@aRet,,,,,,,,.f.) // Replicar
	For ni := 1 to aRet[1]
		AADD(oAuxGetDados:aCols,Array(len(aHeader)+1))
		nLinha := len(oAuxGetDados:aCols)
		For nX := 1 to len(aHeader)
			If ascan(aRepl,aHeader[nX,2]) > 0 // Somente os campos que podem ser replicados
				oAuxGetDados:aCols[nLinha,nX] := oAuxGetDados:aCols[oAuxGetDados:nAt,nX]
			Else
				&& verifica se e a coluna de controle do walk-thru
				If IsHeadRec(aHeader[nX,2])
					oAuxGetDados:aCols[nLinha,nX] := 0
				ElseIf IsHeadAlias(aHeader[nX,2])
					oAuxGetDados:aCols[nLinha,nX] := "VDM"
				Else
					oAuxGetDados:aCols[nLinha,nX] := CriaVar(aHeader[nX,2])
				EndIf
			EndIf
			&("M->"+aHeader[nX,2]) := oAuxGetDados:aCols[nLinha,nX]
		Next		
		oAuxGetDados:aCols[nLinha,len(aHeader)+1] := .F.
	Next
	oAuxGetDados:Refresh()
EndIf
VCM680F4(nOpc,.T.)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VCM680PROS³ Autor ³  Andre Luis Almeida        ³ Data ³ 25/08/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Converter Prospect em Cliente                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680PROS()
If FGX_SUSSA1(M->VDL_CDPROS,M->VDL_LJPROS,.f.,.t.)
	M->VDL_CODCLI := SUS->US_CODCLI
	M->VDL_LOJCLI := SUS->US_LOJACLI
	M->VDL_CDPROS := space(TamSX3("VDL_CDPROS")[1])
	M->VDL_LJPROS := space(TamSX3("VDL_LJPROS")[1])
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680TOK³ Autor ³ Andre Luis Almeida    ³ Data ³ 16/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tudo Ok janela                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680TOK(nOpc)
Local lRet        := .t.
Local ni          := 0
Local nj          := 0
Local lVDK_OBRCLI := ( VDK->(FieldPos("VDK_OBRCLI")) > 0 )   
Local nRecSA1     := 0
if nOpc == 3 .or. nOpc == 4
	If !Empty(M->VDL_CODCLI+M->VDL_LOJCLI) // Cliente
		SA1->(DbSetOrder(1))
		If !SA1->(DbSeek(xFilial("SA1")+M->VDL_CODCLI+M->VDL_LOJCLI))
			MsgStop(STR0031+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0008+": "+M->VDL_CODCLI+CHR(13)+CHR(10)+STR0009+": "+M->VDL_LOJCLI,STR0029) // Cliente informado nao encontrado no cadastro de clientes! / Codigo / Loja / Atencao
			lRet := .f.
		EndIf
	ElseIf !Empty(M->VDL_CDPROS+M->VDL_LJPROS) // Prospect
		SUS->(dbSetOrder(1))
		If !SUS->(dbSeek(xFilial("SUS")+M->VDL_CDPROS+M->VDL_LJPROS))
			MsgStop(STR0044+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0008+": "+M->VDL_CDPROS+CHR(13)+CHR(10)+STR0009+": "+M->VDL_LJPROS,STR0029) // Prospect informado nao encontrado no cadastro de prospects! / Codigo / Loja / Atencao
			lRet := .f.
		Else
			If !Empty(SUS->US_CODCLI+SUS->US_LOJACLI) // Verificar se ja existe o Cliente SA1
				MsgInfo(STR0049,STR0029) // Este Prospect já foi convertido para Cliente! / Atencao
				M->VDL_CODCLI := SUS->US_CODCLI
				M->VDL_LOJCLI := SUS->US_LOJACLI
				nRecSA1 := FM_SQL("SELECT R_E_C_N_O_ AS RECSA1 FROM "+RetSQLName("SA1")+" WHERE A1_FILIAL='"+xFilial("SA1")+"' AND A1_COD='"+M->VDL_CODCLI+"' AND A1_LOJA='"+M->VDL_LOJCLI+"' AND D_E_L_E_T_=' '")
				If nRecSA1 > 0 // Existe Cliente
					DbSelectArea("SA1")
					DbGoTo(nRecSA1)
					M->VDL_NOMCLI := SA1->A1_NOME
					M->VDL_DDDCLI := SA1->A1_DDD
					M->VDL_TELCLI := SA1->A1_TEL
					M->VDL_EMACLI := SA1->A1_EMAIL
				EndIf
				M->VDL_CDPROS := space(TamSX3("VDL_CDPROS")[1])
				M->VDL_LJPROS := space(TamSX3("VDL_LJPROS")[1])
			EndIf
		EndIf
	Else
		MsgStop(STR0045,STR0029) // Necessario selecionar um Cliente ou Prospect! / Atencao
		lRet := .f.
	EndIf
	If lRet
		For ni := 1 to Len(aCpoEnchoice) // Verifica campos obrigatorios
			If X3Obrigat(aCpoEnchoice[ni]) .and. Empty(&("M->"+aCpoEnchoice[ni]))
				Help(" ",1,"OBRIGAT",,RetTitle(aCpoEnchoice[ni])+space(50),3,0 )
				lRet := .f.
				Exit
			EndIf
		Next
	EndIf
	If lRet
		For ni := 1 to len(oAuxGetDados:aCols)
			If !oAuxGetDados:aCols[ni,Len(oAuxGetDados:aCols[ni])]
				If lVDK_OBRCLI .and. Empty(M->VDL_CODCLI+M->VDL_LOJCLI)
					VDK->(DbSetOrder(1))
					If VDK->(DbSeek(xFilial("VDK")+oAuxGetDados:aCols[ni,FG_POSVAR("VDM_CODFAS")])) .and. VDK->VDK_OBRCLI == "1" // Cliente eh obrigatorio
						If MsgYesNo(STR0030+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0018+": "+oAuxGetDados:aCols[ni,FG_POSVAR("VDM_CODFAS")]+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0048,STR0029) // Os dados do cliente (Codigo Cliente / Loja) sao necessarios para a proxima fase da oportunidade! / Fase / Deseja converter o Prospect em Cliente? / Atencao
							VCM680PROS() // Converter Prospect em Cliente
						Else
							lRet := .f.
							Exit
						EndIf
					EndIf
				EndIf	
				For nj := 1 to len(aHeader)
					If X3Obrigat(aHeader[nj,2]) .and. Empty(oAuxGetDados:aCols[ni,FG_POSVAR(aHeader[nj,2])])
						Help(" ",1,"OBRIGAT",,RetTitle(aHeader[nj,2])+space(50),3,0 )
						lRet := .f.
						Exit
					EndIf
				Next
				If !lRet
					Exit
				EndIf
			EndIf
		Next
	EndIf    
	if lRet .and. ExistBlock("VCM680OK")
		lRet := ExecBlock("VCM680OK",.f.,.f.)
    Endif
Endif	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680FOK³ Autor ³ Andre Luis Almeida    ³ Data ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ FieldOk                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680FOK(cRVar)
Local lRet    := .t.
Local nRecSUS := 0
Local nRecSA1 := 0
Default cRVar := ReadVar()
Do Case
	Case cRVar == "M->VDL_CODCLI" .or. cRVar == "M->VDL_LOJCLI"
		If !Empty(M->VDL_CODCLI+M->VDL_LOJCLI)
			M->VDL_CDPROS := space(TamSX3("VDL_CDPROS")[1])
			M->VDL_LJPROS := space(TamSX3("VDL_LJPROS")[1])
			nRecSA1 := FM_SQL("SELECT R_E_C_N_O_ AS RECSA1 FROM "+RetSQLName("SA1")+" WHERE A1_FILIAL='"+xFilial("SA1")+"' AND A1_COD='"+M->VDL_CODCLI+"'"+IIf(!Empty(M->VDL_LOJCLI)," AND A1_LOJA='"+M->VDL_LOJCLI+"' ","")+" AND D_E_L_E_T_=' '")
			If nRecSA1 > 0 // Existe Cliente
				DbSelectArea("SA1")
				DbGoTo(nRecSA1)
				M->VDL_LOJCLI := SA1->A1_LOJA
				M->VDL_NOMCLI := SA1->A1_NOME
				M->VDL_DDDCLI := SA1->A1_DDD
				M->VDL_TELCLI := SA1->A1_TEL
				M->VDL_EMACLI := SA1->A1_EMAIL
			EndIf
		EndIf
	Case cRVar == "M->VDL_CDPROS" .or. cRVar == "M->VDL_LJPROS"
		If !Empty(M->VDL_CDPROS+M->VDL_LJPROS)
			M->VDL_CODCLI := space(TamSX3("VDL_CODCLI")[1])
			M->VDL_LOJCLI := space(TamSX3("VDL_LOJCLI")[1])
			nRecSUS := FM_SQL("SELECT R_E_C_N_O_ AS RECSUS FROM "+RetSQLName("SUS")+" WHERE US_FILIAL='"+xFilial("SUS")+"' AND US_COD='"+M->VDL_CDPROS+"'"+IIf(!Empty(M->VDL_LJPROS)," AND US_LOJA='"+M->VDL_LJPROS+"' ","")+" AND D_E_L_E_T_=' '")
			If nRecSUS > 0 // Existe Prospect
				DbSelectArea("SUS")
				DbGoTo(nRecSUS)
				M->VDL_LJPROS := SUS->US_LOJA
				M->VDL_NOMCLI := SUS->US_NOME
				M->VDL_DDDCLI := SUS->US_DDD
				M->VDL_TELCLI := SUS->US_TEL
				M->VDL_EMACLI := SUS->US_EMAIL
				If !Empty(SUS->US_CODCLI+SUS->US_LOJACLI)
					MsgInfo(STR0049,STR0029) // Este Prospect já foi convertido para Cliente! / Atencao
					M->VDL_CODCLI := SUS->US_CODCLI
					M->VDL_LOJCLI := SUS->US_LOJACLI
					nRecSA1 := FM_SQL("SELECT R_E_C_N_O_ AS RECSA1 FROM "+RetSQLName("SA1")+" WHERE A1_FILIAL='"+xFilial("SA1")+"' AND A1_COD='"+M->VDL_CODCLI+"' AND A1_LOJA='"+M->VDL_LOJCLI+"' AND D_E_L_E_T_=' '")
					If nRecSA1 > 0 // Existe Cliente
						DbSelectArea("SA1")
						DbGoTo(nRecSA1)
						M->VDL_NOMCLI := SA1->A1_NOME
						M->VDL_DDDCLI := SA1->A1_DDD
						M->VDL_TELCLI := SA1->A1_TEL
						M->VDL_EMACLI := SA1->A1_EMAIL
					EndIf
					M->VDL_CDPROS := space(TamSX3("VDL_CDPROS")[1])
					M->VDL_LJPROS := space(TamSX3("VDL_LJPROS")[1])
				EndIf
			EndIf
		EndIf
	Case cRVar == "M->VDL_NOMCLI"
		If !Empty(M->VDL_CODCLI+M->VDL_LOJCLI)
			DbSelectArea("SA1")
			DbSetOrder(1)
			If !DbSeek( xFilial("SA1") + M->VDL_CODCLI + M->VDL_LOJCLI ) .or. "["+SA1->A1_NOME+"]" <> "["+M->VDL_NOMCLI+"]"
				M->VDL_CODCLI := space(TamSX3("VDL_CODCLI")[1])
				M->VDL_LOJCLI := space(TamSX3("VDL_LOJCLI")[1])
				M->VDL_DDDCLI := space(TamSX3("VDL_DDDCLI")[1])
				M->VDL_TELCLI := space(TamSX3("VDL_TELCLI")[1])
				M->VDL_EMACLI := space(TamSX3("VDL_EMACLI")[1])
			EndIf
		ElseIf !Empty(M->VDL_CDPROS+M->VDL_LJPROS)
			DbSelectArea("SUS")
			DbSetOrder(1)
			If !DbSeek( xFilial("SUS") + M->VDL_CDPROS + M->VDL_LJPROS ) .or. "["+SUS->US_NOME+"]" <> "["+M->VDL_NOMCLI+"]"
				M->VDL_CDPROS := space(TamSX3("VDL_CODCLI")[1])
				M->VDL_LJPROS := space(TamSX3("VDL_LOJCLI")[1])
				M->VDL_DDDCLI := space(TamSX3("VDL_DDDCLI")[1])
				M->VDL_TELCLI := space(TamSX3("VDL_TELCLI")[1])
				M->VDL_EMACLI := space(TamSX3("VDL_EMACLI")[1])
			EndIf
		EndIf
	Case cRVar == "M->VDM_DATINT"
		M->VDM_DATLIM := M->VDM_DATINT
	Case cRVar == "M->VDM_CODMAR"
		cFilCodMar := M->VDM_CODMAR
		M->VDM_MODVEI := oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_MODVEI")] := space(TamSX3("VDM_MODVEI")[1])
		M->VDM_CORVEI := oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_CORVEI")] := space(TamSX3("VDM_CORVEI")[1])
EndCase
If ExistBlock("VCM680COK")
	lRet := ExecBlock("VCM680COK",.f.,.f.,{cRVar})
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680GRV³ Autor ³ Andre Luis Almeida    ³ Data ³ 15/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravacao                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680GRV(nOpc)
Local lVDN_CODOPO := ( VDN->(FieldPos("VDN_CODOPO")) > 0 )
Local cAuxCodC  := ""
Local cAuxLojC  := ""
Local cAuxNomC  := ""
Local cAuxCdPC  := ""
Local cAuxLjPC  := ""
Local ix1       := 0
Local ix2       := 0
Local nX        := 0
Local lVCM680GH := ExistBlock("VCM680GH")
Local aCpos     := {}
Local aVldCpos  := {}
Private lMsHelpAuto := .t., lMsFinalAuto := .f.

If lVCM680GH // Campos do VDM a serem gravados nos Historicos
	aCpos := ExecBlock("VCM680GH",.f.,.f.) // Retorno do PE "VCM680GH" deve ser um Vetor ( aCpos )
	// aCpos[1] = Campos do VDM a serem gravados nos Historicos das Fases do Interesse
	// aCpos[2] = Campos do VDM a serem gravados nos Historicos das Fases de Financiamento
	If ValType(aCpos) <> "A"
		aCpos := {,}
	EndIf
	aVldCpos := aClone(aCpos)
	aCpos := {{},{}}
	If len(aVldCpos) >= 1
		For nX := 1 to len(aVldCpos[1])
			If VDM->(FieldPos(aVldCpos[1,nX])) > 0
				aAdd(aCpos[1],aVldCpos[1,nX])
			EndIf
		Next
	EndIf
	If len(aVldCpos) >= 2
		For nX := 1 to len(aVldCpos[2])
			If VDM->(FieldPos(aVldCpos[2,nX])) > 0
				aAdd(aCpos[2],aVldCpos[2,nX])
			EndIf
		Next
	EndIf
EndIf

aRecInter := {} // Limpar vetor

Inclui := .f.
Altera := .f.
If nOpc == 3
	Inclui := .t.
ElseIf nOpc == 4
	Altera := .t.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executar processamento                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc != 2
	
	Begin Transaction
	
	If Empty(M->VDL_CODOPO)
		M->VDL_CODOPO := GetSXENum("VDL","VDL_CODOPO")
		ConfirmSX8()
	EndIf
	dbSelectArea("VDL")
	dbSetOrder(1)
	dbSeek(xFilial("VDL")+M->VDL_CODOPO)
	If Altera
		cAuxCodC := VDL->VDL_CODCLI
		cAuxLojC := VDL->VDL_LOJCLI
		cAuxNomC := VDL->VDL_NOMCLI
		cAuxCdPC := VDL->VDL_CDPROS
		cAuxLjPC := VDL->VDL_LJPROS
	EndIf
	If Inclui .or. Altera
		RecLock("VDL",!Found())
		FG_GRAVAR("VDL")
		MsUnlock()
	EndIf
	
	For ix1 := 1 to len(oAuxGetDados:aCols)
		If Empty(oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODINT")])
			oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODINT")] := M->VDM_CODINT := GetSXENum("VDM","VDM_CODINT")
			ConfirmSX8()
		EndIf
		dbselectArea("VDM")
		dbSetOrder(1)
		dbseek(xFilial("VDM")+M->VDL_CODOPO+oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODINT")])
		If (Inclui .or. Altera)
			//
			If Found()
				lCriaH1 := .f.
				lCriaH2 := .f.
				If !Empty(oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_OBSERV")]) .or. ;
					VDM->VDM_CODFAS <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODFAS")] .or. ;
					VDM->VDM_MOTCAN <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_MOTCAN")] .or. ;
					VDM->VDM_CODVEN <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODVEN")] .or. ;
					VDM->VDM_VLRMON <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_VLRMON")] .or. ;
					VDM->VDM_VLROFE <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_VLROFE")] .or. ;
					VDM->VDM_VLRCLI <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_VLRCLI")] .or. ;
					VDM->VDM_VLRVDA <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_VLRVDA")] .or. ;
					VDM->VDM_DATVDA <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_DATVDA")] .or. ;
					VDM->VDM_VLRCOM <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_VLRCOM")] .or. ;
					VDM->VDM_QTDUSA <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_QTDUSA")] .or. ;
					VDM->VDM_VLRUSA <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_VLRUSA")] .or. ;
					VDM->VDM_DECVDA <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_DECVDA")] .or. ;
					cAuxCodC <> VDL->VDL_CODCLI .or. ;
					cAuxLojC <> VDL->VDL_LOJCLI .or. ;
					cAuxNomC <> VDL->VDL_NOMCLI .or. ;
					cAuxCdPC <> VDL->VDL_CDPROS .or. ;
					cAuxLjPC <> VDL->VDL_LJPROS
					lCriaH1 := .t.
				ElseIf lVCM680GH // Campos do VDM a serem gravados nos Historicos das Fases do Interesse
					If len(aCpos) > 0 .and. len(aCpos[1]) > 0
						For nX := 1 to len(aCpos[1])
							If &("VDM->"+aCpos[1,nX]) <> oAuxGetDados:aCols[ix1,FG_POSVAR(aCpos[1,nX])]
								lCriaH1 := .t.
								Exit
							EndIf
						Next
					EndIf
				EndIf
				If VDM->VDM_FASFIN <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_FASFIN")] .or. ;
					VDM->VDM_CCLIBC+VDM->VDM_LCLIBC <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CCLIBC")]+oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_LCLIBC")] .or. ;
					VDM->VDM_CODBCO <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODBCO")] .or. ;
					VDM->VDM_NOMBCO <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_NOMBCO")] .or. ;
					VDM->VDM_CODAGE <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_CODAGE")] .or. ;
					VDM->VDM_NOMGER <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_NOMGER")] .or. ;
					VDM->VDM_NROTEL <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_NROTEL")] .or. ;
					VDM->VDM_NOMCID <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_NOMCID")] .or. ;
					VDM->VDM_LINCRE <> oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_LINCRE")]
					lCriaH2 := .t.
				ElseIf lVCM680GH // Campos do VDM a serem gravados nos Historicos das Fases de Financiamento
					If len(aCpos) > 0 .and. len(aCpos[2]) > 0
						For nX := 1 to len(aCpos[2])
							If &("VDM->"+aCpos[2,nX]) <> oAuxGetDados:aCols[ix1,FG_POSVAR(aCpos[2,nX])]
								lCriaH2 := .t.
								Exit
							EndIf
						Next
					EndIf
				EndIf
			Else
				lCriaH1 := .t.
				lCriaH2 := .t.
			EndIf
			//
			RecLock("VDM",!Found())
			FG_GRAVAR("VDM",oAuxGetDados:aCols,aHeader,ix1)
			VDM->VDM_FILIAL := xFilial("VDM")
			VDM->VDM_CODOPO := M->VDL_CODOPO
			VDM->VDM_QTDINT := 1 // Qtde fixa 1
			MsUnlock()
			///////////////////////////////////
			// Abrir Atendimento automatico  //
			///////////////////////////////////
			If oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_ABRATE")] $ "1/2" // 1=Atendimento / 2=Fat.Direto
				aAdd(aRecInter,VDM->(RecNo()))
				cTipInter := oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_ABRATE")]
			EndIf
			///////////////////////////////////
			// Gravar Motivo de Cancelamento //
			///////////////////////////////////
			If !Empty(VDM->VDM_MOTCAN)
				For ix2 := 1 to len(aDelMotiv)
					If aDelMotiv[ix2,1] == ix1 // Posicao na aCols
						OFA210VDT("000011",aDelMotiv[ix2,2,1],"6",VDM->VDM_FILIAL,VDM->VDM_CODINT,aDelMotiv[ix2,2,4])
					EndIf
				Next
			EndIf
			//
			If lCriaH1
				DbSelectArea("VDN")
				RecLock("VDN",.t.)
				VDN->VDN_FILIAL := xFilial("VDN")
				VDN->VDN_CODHIS := GetSXENum("VDN","VDN_CODHIS")
				VDN->VDN_TIPHIS := "1"
				If lVDN_CODOPO
					VDN->VDN_CODOPO := VDM->VDM_CODOPO
				EndIf
				VDN->VDN_CODINT := VDM->VDM_CODINT
				VDN->VDN_CODFAS := VDM->VDM_CODFAS
				VDN->VDN_CODCLI := VDL->VDL_CODCLI
				VDN->VDN_LOJCLI := VDL->VDL_LOJCLI
				VDN->VDN_NOMCLI := VDL->VDL_NOMCLI
				VDN->VDN_CDPROS := VDL->VDL_CDPROS
				VDN->VDN_LJPROS := VDL->VDL_LJPROS
				VDN->VDN_MOTCAN := VDM->VDM_MOTCAN
				VDN->VDN_CODVEN := VDM->VDM_CODVEN
				VDN->VDN_VLRMON := VDM->VDM_VLRMON
				VDN->VDN_VLROFE := VDM->VDM_VLROFE
				VDN->VDN_VLRCLI := VDM->VDM_VLRCLI
				VDN->VDN_VLRVDA := VDM->VDM_VLRVDA
				VDN->VDN_DATVDA := VDM->VDM_DATVDA
				VDN->VDN_VLRCOM := VDM->VDM_VLRCOM
				VDN->VDN_QTDUSA := VDM->VDM_QTDUSA
				VDN->VDN_VLRUSA := VDM->VDM_VLRUSA
				VDN->VDN_DECVDA := VDM->VDM_DECVDA
				VDN->VDN_DATHIS := IIf(!Empty(M->VDM_DTFASO),M->VDM_DTFASO,dDataBase)
				VDN->VDN_HORHIS := IIf(!Empty(M->VDM_HRFASO),M->VDM_HRFASO,val(substr(Time(),1,2)+substr(Time(),4,2)))
				VDN->VDN_USUHIS := __cUserId
				VDN->VDN_OBSERV := oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_OBSERV")] // Campo virtual digitado na aCols
				If lVCM680GH // Campos do VDM a serem gravados nos Historicos das Fases do Interesse
					If len(aCpos) > 0 .and. len(aCpos[1]) > 0
						For nX := 1 to len(aCpos[1])
							&("VDN->VDN_"+substr(aCpos[1,nX],5)) := &("VDM->"+aCpos[1,nX]) 
						Next
					EndIf
				EndIf
				MsUnlock()
				ConfirmSX8()
			EndIf
			If lCriaH2
				DbSelectArea("VDN")
				RecLock("VDN",.t.)
				VDN->VDN_FILIAL := xFilial("VDN")
				VDN->VDN_CODHIS := GetSXENum("VDN","VDN_CODHIS")
				VDN->VDN_TIPHIS  := "2"
				If lVDN_CODOPO
					VDN->VDN_CODOPO := VDM->VDM_CODOPO
				EndIf
				VDN->VDN_CODINT := VDM->VDM_CODINT 
				VDN->VDN_FASFIN := VDM->VDM_FASFIN  
				VDN->VDN_CCLIBC := VDM->VDM_CCLIBC
				VDN->VDN_LCLIBC := VDM->VDM_LCLIBC
				VDN->VDN_CODBCO := VDM->VDM_CODBCO
				VDN->VDN_NOMBCO := VDM->VDM_NOMBCO  
				VDN->VDN_CODAGE := VDM->VDM_CODAGE  
				VDN->VDN_CONCOR := VDM->VDM_CONCOR  
				VDN->VDN_NOMGER := VDM->VDM_NOMGER  
				VDN->VDN_NROTEL := VDM->VDM_NROTEL  
				VDN->VDN_NOMCID := VDM->VDM_NOMCID  
				VDN->VDN_LINCRE := VDM->VDM_LINCRE  
				VDN->VDN_DATHIS := IIf(!Empty(M->VDM_DTFASF),M->VDM_DTFASF,dDataBase)
				VDN->VDN_HORHIS := IIf(!Empty(M->VDM_HRFASF),M->VDM_HRFASF,val(substr(Time(),1,2)+substr(Time(),4,2)))
				VDN->VDN_USUHIS := __cUserId
				VDN->VDN_OBSERV := oAuxGetDados:aCols[ix1,FG_POSVAR("VDM_OBSERV")] // Campo virtual digitado na aCols
				If lVCM680GH // Campos do VDM a serem gravados nos Historicos das Fases de Financiamento
					If len(aCpos) > 0 .and. len(aCpos[2]) > 0
						For nX := 1 to len(aCpos[2])
							&("VDN->VDN_"+substr(aCpos[2,nX],5)) := &("VDM->"+aCpos[2,nX]) 
						Next
					EndIf
				EndIf
				MsUnlock()
				ConfirmSX8()
			EndIf
			//
		EndIf
	Next
	
	End Transaction

	lMsHelpAuto := .f.

Endif

Return( .t. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VCM680DELº Autor ³ Andre Luis Almeida º Data ³  16/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Delete - necessario informar motivo e exclui da aCols      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680DEL()
Local aRet       := {}
Local aParamBox  := {}
Local cMotCan    := space(6)
Local nPos       := 0
Local aMotCancel := {}
If !Empty(M->VDM_FILATE+M->VDM_NUMATE)
	MsgStop(STR0032,STR0029) // Impossivel Excluir o registro. Interesse ja relacionado no Atendimento! / Atencao
	Return()
EndIf
nPos := aScan(aDelMotiv,{|x| x[1] == oAuxGetDados:nAt })
If nPos <= 0
	aAdd(aDelMotiv,{oAuxGetDados:nAt,{}})
	nPos := len(aDelMotiv)
EndIf
If !oAuxGetDados:aCols[oAuxGetDados:nAt,Len(oAuxGetDados:aCols[oAuxGetDados:nAt])]
	aMotCancel := OFA210MOT("000011","6","","",.f.) // Filtro da consulta do motivo de Cancelamentos ( 000011 = Oportunidade )
	If len(aMotCancel) <= 0
		aDelMotiv[nPos,2] := {}
	Else
		cMotCan := aMotCancel[1]
		aDelMotiv[nPos,2] := aClone(aMotCancel)
	EndIf
EndIf
oAuxGetDados:aCols[oAuxGetDados:nAt,Len(oAuxGetDados:aCols[oAuxGetDados:nAt])] := !Empty(cMotCan)
oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_MOTCAN")] := M->VDM_MOTCAN := cMotCan
oAuxGetDados:oBrowse:Refresh()
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDef  º Autor ³ Andre Luis Almeida º Data ³  15/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ MenuDef monta aRotina                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := {	{ STR0002 ,"axPesqui", 0 , 1 },; 	// Pesquisar
					{ STR0003 ,"VCM680"  , 0 , 2 },;	// Visualizar
					{ STR0004 ,"VCM680I" , 0 , 3 },;	// Incluir
					{ STR0005 ,"VCM680"  , 0 , 4 },;	// Alterar
					{ STR0027 ,"VCM680F" , 0 , 1 }}    // Filtro
Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCM680CLI³ Autor ³  Thiago               ³ Data ³ 16/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cliente                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680CLI(nTp)
//variaveis controle de janela
Local aObjects   := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut   := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local aRet       := {"","","",0,0,"",""}
Local nCntTam    := 0
Local i          := 0
Local nOpcao     := 0
Private cCodC    := space(TamSX3("A1_COD")[1])
Private cLojC    := space(TamSX3("A1_LOJA")[1])
Private cCdPC    := space(TamSX3("US_COD")[1])
Private cLjPC    := space(TamSX3("US_LOJA")[1])
Private cNomC    := space(TamSX3("A1_NOME")[1])
Private cFonC    := space(TamSX3("A1_TEL")[1])
Private cEmaC    := space(TamSX3("A1_EMAIL")[1])
Private cCPFC    := space(TamSX3("A1_CGC")[1])
Private aCliente := {{.f.,"","","","","","",0,"",""}}
Private oNo      := LoadBitmap( GetResources(), "LBNO" )
Private oTik     := LoadBitmap( GetResources(), "LBTIK" )
Private lBotAlt  := .f.
//
aObjects := {}
AAdd( aObjects, { 000, 050 , .T. , .F. } )//cabecalho
AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox
AAdd( aObjects, { 000, 010 , .T. , .F. } )//Botoes
// Fator de reducao de 80%
for nCntTam := 1 to Len(aSizeAut)
	aSizeAut[nCntTam] := INT(aSizeAut[nCntTam] * 0.8)
next
aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPos  := MsObjSize (aInfo, aObjects,.F.)
DEFINE MSDIALOG oDlgCli FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE STR0006 OF oMainWnd PIXEL // Pesquisa Cliente
oDlgCli:lEscClose := .F.
@ aPos[1,1],aPos[1,2]+002 TO aPos[1,3],aPos[1,4] LABEL "" OF oDlgCli PIXEL
@ aPos[1,1]+004,aPos[1,2]+005 SAY STR0008 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // Codigo
@ aPos[1,1]+004,aPos[1,2]+035 MSGET oCodC VAR cCodC PICTURE "@!" F3 "SA1" SIZE 50,08 OF oDlgCli PIXEL COLOR CLR_HBLUE WHEN Empty(cCdPC)
@ aPos[1,1]+004,aPos[1,2]+200 SAY STR0009 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // Loja
@ aPos[1,1]+004,aPos[1,2]+230 MSGET oLojC VAR cLojC PICTURE "@!" SIZE 30,08 OF oDlgCli PIXEL COLOR CLR_HBLUE WHEN Empty(cCdPC)
@ aPos[1,1]+015,aPos[1,2]+005 SAY STR0046 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // Prospect
@ aPos[1,1]+015,aPos[1,2]+035 MSGET oCdPC VAR cCdPC PICTURE "@!" F3 "SUS" SIZE 50,08 OF oDlgCli PIXEL COLOR CLR_HBLUE WHEN Empty(cCodC)
@ aPos[1,1]+015,aPos[1,2]+200 SAY STR0009 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // Loja
@ aPos[1,1]+015,aPos[1,2]+230 MSGET oLjPC VAR cLjPC PICTURE "@!" SIZE 30,08 OF oDlgCli PIXEL COLOR CLR_HBLUE WHEN Empty(cCodC)
@ aPos[1,1]+026,aPos[1,2]+005 SAY STR0010 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // Nome
@ aPos[1,1]+026,aPos[1,2]+035 MSGET oNomC VAR cNomC PICTURE "@!" SIZE 120,08 OF oDlgCli PIXEL COLOR CLR_HBLUE
@ aPos[1,1]+026,aPos[1,2]+200 SAY STR0011 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // CNPJ/CPF
@ aPos[1,1]+026,aPos[1,2]+230 MSGET oCPFC VAR cCPFC PICTURE "@!" SIZE 80,08 OF oDlgCli PIXEL COLOR CLR_HBLUE
@ aPos[1,1]+037,aPos[1,2]+005 SAY STR0012 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // E-mail
@ aPos[1,1]+037,aPos[1,2]+035 MSGET oEmaC VAR cEmaC PICTURE "" SIZE 120,08 OF oDlgCli PIXEL COLOR CLR_HBLUE
@ aPos[1,1]+037,aPos[1,2]+200 SAY STR0013 SIZE 60,20 OF oDlgCli PIXEL COLOR CLR_BLUE // Telefone
@ aPos[1,1]+037,aPos[1,2]+230 MSGET oFonC VAR cFonC PICTURE "@!" SIZE 80,08 OF oDlgCli PIXEL COLOR CLR_HBLUE
@ aPos[1,1]+015,aPos[1,4]-070 BUTTON oFiltro PROMPT STR0014 OF oDlgCli SIZE 65,10 PIXEL  ACTION FS_CliFiltro(nTp) // <<< FILTRAR >>>
@ aPos[2,1]+001,aPos[2,2]+002 LISTBOX oLbx1 FIELDS HEADER "",STR0008,STR0009,STR0046,STR0009,STR0010,STR0011 COLSIZES 10,35,15,35,15,200,80 SIZE aPos[2,4]-aPos[2,2], aPos[2,3]-aPos[2,1]-5 OF oDlgCli PIXEL ON DBLCLICK (FS_CliTIK(oLbx1:nAt,nTp))
oLbx1:SetArray(aCliente)
oLbx1:bLine := { || {  IIf(aCliente[oLbx1:nAt,01],oTik,oNo),aCliente[oLbx1:nAt,02],aCliente[oLbx1:nAt,03],aCliente[oLbx1:nAt,09],aCliente[oLbx1:nAt,10],aCliente[oLbx1:nAt,04],aCliente[oLbx1:nAt,07]}}
If nTp == 1 // Inclusao / Alteracao
	@ aPos[3,1],((aPos[3,4]/2)-100) BUTTON oBotAlt PROMPT STR0005 OF oDlgCli SIZE 50,10 PIXEL ACTION ( nOpcao := 4 , oDlgCli:End() ) WHEN ( lBotAlt ) // Alterar
	@ aPos[3,1],((aPos[3,4]/2)-025) BUTTON oBotInc PROMPT STR0004 OF oDlgCli SIZE 50,10 PIXEL ACTION ( nOpcao := 3 , oDlgCli:End() ) // Incluir
	@ aPos[3,1],((aPos[3,4]/2)+050) BUTTON oBotSai PROMPT STR0015 OF oDlgCli SIZE 50,10 PIXEL ACTION ( nOpcao := 0 , oDlgCli:End() ) // Sair
ElseIf nTp == 2 // Consulta apenas
	@ aPos[3,1],((aPos[3,4]/2)-075) BUTTON oBotOk  PROMPT STR0016 OF oDlgCli SIZE 50,10 PIXEL ACTION ( nOpcao := 3 , oDlgCli:End() ) // OK
	@ aPos[3,1],((aPos[3,4]/2)+025) BUTTON oBotSai PROMPT STR0015 OF oDlgCli SIZE 50,10 PIXEL ACTION ( nOpcao := 0 , oDlgCli:End() ) // Sair
EndIf
ACTIVATE MSDIALOG oDlgCli CENTER
if nOpcao <> 0
	For i := 1 to Len(aCliente)
		if aCliente[i,1]
			aRet := { aCliente[i,2] , aCliente[i,3] , aCliente[i,4] , nOpcao , aCliente[i,8] , aCliente[i,9] , aCliente[i,10] }
			Exit
		Endif
	Next
	If nOpcao == 3 .and. Empty(aRet[3])
		aRet := { cCodC , cLojC , cNomC , nOpcao , 0 , cCdPC , cLjPC }
	EndIf
Endif
Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FS_CliFiltro³ Autor ³ Thiago					 ³ Data ³ 17/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtro do cliente.		                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CliFiltro(nTp)
Local cAliasVDL := "SQLVDL"
Local cAliasSA1 := "SQLSA1"
Local cAliasSUS := "SQLSUS"
aCliente := {}
if !Empty(cCodC) .or. !Empty(cCdPC) .or. !Empty(cNomC) .or. !Empty(cFonC) .or. !Empty(cEmaC)
	If Empty(cCPFC)
		cQuery := "SELECT VDL.R_E_C_N_O_ RECVDL , VDL.VDL_CODCLI , VDL.VDL_LOJCLI , VDL.VDL_CDPROS , VDL.VDL_LJPROS , VDL.VDL_NOMCLI , VDL.VDL_TELCLI , VDL.VDL_EMACLI , SA1.A1_CGC , SUS.US_CGC "
		cQuery += "FROM " + RetSqlName( "VDL" ) + " VDL "
		cQuery += "LEFT JOIN "+RetSqlName("SA1")+" SA1 ON (SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=VDL.VDL_CODCLI AND SA1.A1_LOJA=VDL.VDL_LOJCLI AND VDL.D_E_L_E_T_=' ') "
		cQuery += "LEFT JOIN "+RetSqlName("SUS")+" SUS ON (SUS.US_FILIAL='"+xFilial("SUS")+"' AND SUS.US_COD=VDL.VDL_CDPROS AND SUS.US_LOJA=VDL.VDL_LJPROS AND VDL.D_E_L_E_T_=' ') "
		cQuery += "WHERE VDL.VDL_FILIAL='"+ xFilial("VDL")+ "' AND "
		if !Empty(cCodC)
			cQuery += "VDL.VDL_CODCLI = '"+cCodC+"' AND "
		Endif
		if !Empty(cLojC)
			cQuery += "VDL.VDL_LOJCLI = '"+cLojC+"' AND "
		Endif		
		if !Empty(cCdPC)
			cQuery += "VDL.VDL_CDPROS = '"+cCdPC+"' AND "
		Endif
		if !Empty(cLjPC)
			cQuery += "VDL.VDL_LJPROS = '"+cLjPC+"' AND "
		Endif
		if !Empty(cNomC)
			cQuery += "VDL.VDL_NOMCLI LIKE '%"+Alltrim(cNomC)+"%' AND "
		Endif
		if !Empty(cFonC)
			cQuery += "VDL.VDL_TELCLI LIKE '%"+Alltrim(cFonC)+"%' AND "
		Endif
		if !Empty(cEmaC)
			cQuery += "UPPER(VDL.VDL_EMACLI) LIKE '%"+UPPER(Alltrim(cEmaC))+"%' AND "
		Endif
		cQuery += "VDL.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasVDL, .T., .T. )
		If !( cAliasVDL )->( Eof() )
			Aadd(aCliente,{.f.,( cAliasVDL )->VDL_CODCLI,( cAliasVDL )->VDL_LOJCLI,( cAliasVDL )->VDL_NOMCLI,( cAliasVDL )->VDL_TELCLI,( cAliasVDL )->VDL_EMACLI,IIf(!Empty(( cAliasVDL )->A1_CGC),( cAliasVDL )->A1_CGC,( cAliasVDL )->US_CGC),( cAliasVDL )->RECVDL,( cAliasVDL )->VDL_CDPROS,( cAliasVDL )->VDL_LJPROS})
		EndIf
		( cAliasVDL )->( dbCloseArea() )
	Endif
	If nTp == 1
		If !Empty(cCodC+cLojC+cNomC+cCPFC+cFonC+cEmaC)
			cQuery := "SELECT SA1.A1_COD,SA1.A1_LOJA,SA1.A1_NOME,SA1.A1_TEL,SA1.A1_EMAIL,SA1.A1_CGC "
			cQuery += "FROM " + RetSqlName( "SA1" ) + " SA1 "
			cQuery += "WHERE SA1.A1_FILIAL='"+ xFilial("SA1")+ "' AND "
			if !Empty(cCodC)
				cQuery += "SA1.A1_COD = '"+cCodC+"' AND "
			Endif
			if !Empty(cLojC)
				cQuery += "SA1.A1_LOJA = '"+cLojC+"' AND "
			Endif
			if !Empty(cNomC)
				cQuery += "SA1.A1_NOME LIKE '%"+Alltrim(cNomC)+"%' AND "
			Endif
			if !Empty(cCPFC)
				cQuery += "SA1.A1_CGC LIKE '%"+Alltrim(cCPFC)+"%' AND "
			Endif
			if !Empty(cFonC)
				cQuery += "SA1.A1_TEL LIKE '%"+Alltrim(cFonC)+"%' AND "
			Endif
			if !Empty(cEmaC)
				cQuery += "UPPER(SA1.A1_EMAIL) LIKE '%"+UPPER(Alltrim(cEmaC))+"%' AND "
			Endif
			cQuery += "SA1.D_E_L_E_T_=' '"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSA1, .T., .T. )
			Do While !( cAliasSA1 )->( Eof() )
				nPos := aScan(aCliente,{|x| x[2]+x[3] == ( cAliasSA1 )->A1_COD+( cAliasSA1 )->A1_LOJA })
				if nPos == 0
					Aadd(aCliente,{.f.,( cAliasSA1 )->A1_COD,( cAliasSA1 )->A1_LOJA,( cAliasSA1 )->A1_NOME,( cAliasSA1 )->A1_TEL,( cAliasSA1 )->A1_EMAIL,( cAliasSA1 )->A1_CGC,0,space(TamSX3("VDL_CDPROS")[1]),space(TamSX3("VDL_LJPROS")[1])})
				Endif
				dbSelectArea(cAliasSA1)
				( cAliasSA1 )->(dbSkip())
			Enddo
			( cAliasSA1 )->( dbCloseArea() )
		EndIf
		If !Empty(cCdPC+cLjPC+cNomC+cCPFC+cFonC+cEmaC)
			cQuery := "SELECT SUS.US_COD,SUS.US_LOJA,SUS.US_NOME,SUS.US_TEL,SUS.US_EMAIL,SUS.US_CGC "
			cQuery += "FROM " + RetSqlName( "SUS" ) + " SUS "
			cQuery += "WHERE SUS.US_FILIAL='"+ xFilial("SUS")+ "' AND "
			if !Empty(cCdPC)
				cQuery += "SUS.US_COD = '"+cCdPC+"' AND "
			Endif
			if !Empty(cLjPC)
				cQuery += "SUS.US_LOJA = '"+cLjPC+"' AND "
			Endif
			if !Empty(cNomC)
				cQuery += "SUS.US_NOME LIKE '%"+Alltrim(cNomC)+"%' AND "
			Endif
			if !Empty(cCPFC)
				cQuery += "SUS.US_CGC LIKE '%"+Alltrim(cCPFC)+"%' AND "
			Endif
			if !Empty(cFonC)
				cQuery += "SUS.US_TEL LIKE '%"+Alltrim(cFonC)+"%' AND "
			Endif
			if !Empty(cEmaC)
				cQuery += "UPPER(SUS.US_EMAIL) LIKE '%"+UPPER(Alltrim(cEmaC))+"%' AND "
			Endif
			cQuery += "SUS.D_E_L_E_T_=' '"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSUS, .T., .T. )
			Do While !( cAliasSUS )->( Eof() )
				nPos := aScan(aCliente,{|x| x[9]+x[10] == ( cAliasSUS )->US_COD+( cAliasSUS )->US_LOJA })
				if nPos == 0
					Aadd(aCliente,{.f.,space(TamSX3("VDL_CODCLI")[1]),space(TamSX3("VDL_LOJCLI")[1]),( cAliasSUS )->US_NOME,( cAliasSUS )->US_TEL,( cAliasSUS )->US_EMAIL,( cAliasSUS )->US_CGC,0,( cAliasSUS )->US_COD,( cAliasSUS )->US_LOJA})
				Endif
				dbSelectArea(cAliasSUS)
				( cAliasSUS )->(dbSkip())
			Enddo
			( cAliasSUS )->( dbCloseArea() )
		EndIf
	Endif
Endif
if Len(aCliente) <= 0
	aCliente := {{.f.,"","","","","","",0,"",""}}
Endif
oLbx1:SetArray(aCliente)
oLbx1:bLine := { || {  IIf(aCliente[oLbx1:nAt,01],oTik,oNo),aCliente[oLbx1:nAt,02],aCliente[oLbx1:nAt,03],aCliente[oLbx1:nAt,09],aCliente[oLbx1:nAt,10],aCliente[oLbx1:nAt,04],aCliente[oLbx1:nAt,07]}}
oLbx1:Refresh()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FS_CliTIK  ³ Autor ³ Thiago					 ³ Data ³ 17/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tik no ListBox do Cliente                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CliTIK(nLin,nTp)
Local i := 0
For i := 1 to Len(aCliente)
	If i <> nLin
		aCliente[i,1] := .f.
	EndIf
Next
If nTp == 1 // Inclusao / Alteracao
	lBotAlt := .f.
EndIf
If !Empty(aCliente[nLin,4])
	aCliente[nLin,1] := !aCliente[nLin,1]
	If nTp == 1 .and. aCliente[nLin,1] .and. aCliente[nLin,8] > 0 // Alteracao do VDL/VDM
		lBotAlt := .t.
	EndIf
EndIf
If nTp == 1 // Inclusao / Alteracao
	oBotAlt:Refresh()
	oBotAlt:SetFocus()
EndIf
oLbx1:Refresh()
oLbx1:SetFocus()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680I    ³ Autor ³ Andre Luis Almeida       ³ Data ³ 18/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cliente ( Inclui / Altera )                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680I()
Local aAux := VCM680CLI(1)
Local nReg := 0
nOpc := aAux[4] // nOpc
Inclui := .f.
Altera := .f.
If nOpc == 3
	Inclui := .t.
ElseIf nOpc == 4
	Altera := .t.
	VDL->(DbGoto(aAux[5]))
	nReg := aAux[5]
EndIf
VCM680("VDL",nReg,nOpc,aAux)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680F    ³ Autor ³ Andre Luis Almeida       ³ Data ³ 22/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra Browse                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680F()
Local lOk             := .f.
Local nLinha          := 0
Local nColuna         := 0
Local cCondic         := ""
//
nOpc := 1
//
M->VDM_CAMPOP := aFiltBrowse[01]
cTipCon := aFiltBrowse[02]
aTipCon := aFiltBrowse[03]
cCodFas := aFiltBrowse[04]
cCodVen := aFiltBrowse[05]
M->VDM_TIPMID := aFiltBrowse[06]
cCodMar := aFiltBrowse[07]
cModVei := aFiltBrowse[08]
cCorVei := aFiltBrowse[09]
cCodBco := aFiltBrowse[10]
cMotivo := aFiltBrowse[11]
cMotCan := aFiltBrowse[12]
M->VDM_FASFIN := aFiltBrowse[13]
cNomBco := aFiltBrowse[14]
cCodAge := aFiltBrowse[15]
cNomGer := aFiltBrowse[16]
cNroTel := aFiltBrowse[17]
cNomCid := aFiltBrowse[18]
M->VDM_LINCRE := aFiltBrowse[19]
cOpcFab := aFiltBrowse[20]
//
DEFINE MSDIALOG oFiltVCC680 FROM 0,0 TO 265,510 TITLE (STR0027) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS // Filtro
oFiltVCC680:lEscClose := .F.
//
nLinha  := 8
nColuna := 0
@ nLinha+001,nColuna+010 SAY STR0017 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Campanha
@ nLinha+000,nColuna+055 MSGET oCampOp VAR M->VDM_CAMPOP VALID ( vazio() .or. ExistCpo("VX5","026"+M->VDM_CAMPOP) ) F3 "VX5" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0018 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Fase
@ nLinha+000,nColuna+055 MSGET oCodFas VAR cCodFas VALID ( vazio() .or. ExistCpo("VDK",cCodFas) ) F3 "VDKFAS" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0019 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Vendedor
@ nLinha+000,nColuna+055 MSGET oCodVen VAR cCodVen VALID ( vazio() .or. ExistCpo("SA3",cCodVen) ) F3 "SA3" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0020 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Tipo de Contato
@ nLinha+000,nColuna+055 MSCOMBOBOX oTipCon VAR cTipCon ITEMS aTipCon SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0026 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Motivo Cancelamento
@ nLinha+000,nColuna+055 MSGET oMotCan VAR cMotCan VALID ( vazio() .or. FG_SEEK("VS0","'000011'+cMotCan",1,.f.) ) F3 "VS0" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0021 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Tipo de Midia
@ nLinha+000,nColuna+055 MSGET oTipMid VAR M->VDM_TIPMID VALID ( vazio() .or. ExistCpo("VX5","027"+M->VDM_TIPMID) ) F3 "VX5" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0033 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Fase Financiamento 
@ nLinha+000,nColuna+055 MSGET oFasFin VAR M->VDM_FASFIN VALID ( vazio() .or. ExistCpo("VX5","031"+M->VDM_FASFIN) ) F3 "VX5" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0025 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Banco
@ nLinha+000,nColuna+055 MSGET oCodBco VAR cCodBco VALID ( vazio() .or. ExistCpo("SA6",cCodBco) ) F3 "A62" SIZE 30,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0034 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Agencia
@ nLinha+000,nColuna+055 MSGET oNomBco VAR cNomBco  SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha  := 8
nColuna := 115
@ nLinha+001,nColuna+010 SAY STR0035 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Telefone
@ nLinha+000,nColuna+055 MSGET oTel VAR cNroTel SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0022 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Marca
@ nLinha+000,nColuna+055 MSGET oCodMar VAR cCodMar F3 "VE1" SIZE 30,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0023 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Modelo
@ nLinha+000,nColuna+055 MSGET oModVei VAR cModVei F3 "VV2SQL" SIZE 80,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0024 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Cor
@ nLinha+000,nColuna+055 MSGET oCorVei VAR cCorVei F3 "VVC" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0040 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Opcionais
@ nLinha+000,nColuna+055 MSGET oOpcFab VAR cOpcFab SIZE 80,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE WHEN lVDM_OPCFAB
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0036 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Linha de credito
@ nLinha+000,nColuna+055 MSGET oLinCre VAR M->VDM_LINCRE VALID ( vazio() .or. ExistCpo("VX5","032"+M->VDM_LINCRE) ) F3 "VX5" SIZE 45,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0037 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Nome Banco
@ nLinha+000,nColuna+055 MSGET oNomBco VAR cNomBco  SIZE 80,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0038 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Nome Gerente
@ nLinha+000,nColuna+055 MSGET oNomGer VAR cNomGer SIZE 80,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
nLinha += 12
@ nLinha+001,nColuna+010 SAY STR0039 SIZE 50,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE // Cidade
@ nLinha+000,nColuna+055 MSGET oNomCid VAR cNomCid SIZE 80,08 OF oFiltVCC680 PIXEL COLOR CLR_BLUE
//
ACTIVATE MSDIALOG oFiltVCC680 CENTER ON INIT EnchoiceBar(oFiltVCC680,{|| lOk := .t. , oFiltVCC680:End() },{|| oFiltVCC680:End() },,)
If lOk
	aFiltBrowse := {M->VDM_CAMPOP,cTipCon,aTipCon,cCodFas,cCodVen,M->VDM_TIPMID,cCodMar,cModVei,cCorVei,cCodBco,cMotivo,cMotCan,M->VDM_FASFIN,cNomBco,cCodAge,cNomGer,cNroTel,cNomCid,M->VDM_LINCRE,cOpcFab}
	dbSelectArea("VDL")
	dbClearFilter()
	FilBrowse("VDL",{},"VCM680FILTR()",.t.)
	VDL->(DbGoTop())
	If VDL->(Eof())
		MsgStop(STR0028,STR0029) // Nao existem dados para este pesquisa! / Atencao
		dbSelectArea("VDL")
		dbClearFilter()
	EndIf
	VDL->(DbGoTop())	
EndIf	
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680FILTR³ Autor ³ Andre Luis Almeida       ³ Data ³ 22/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Comparacao para o Filtro do Browse                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680FILTR()
Local lRet := .f.
Local cQuery := "SELECT VDM.R_E_C_N_O_ RECVDM FROM "+RetSqlName("VDM")+" VDM "
cQuery += "WHERE VDM.VDM_FILIAL='"+VDL->VDL_FILIAL+"' AND VDM.VDM_CODOPO='"+VDL->VDL_CODOPO+"' AND "
If !Empty(M->VDM_CAMPOP)
	cQuery += "VDM.VDM_CAMPOP='"+M->VDM_CAMPOP+"' AND "
EndIf
If !Empty(cCodFas)
	cQuery += "VDM.VDM_CODFAS='"+cCodFas+"' AND "
EndIf
If !Empty(cCodVen)
	cQuery += "VDM.VDM_CODVEN='"+cCodVen+"' AND "
EndIf
If !Empty(cTipCon)
	cQuery += "VDM.VDM_TIPCON='"+cTipCon+"' AND "
EndIf
If !Empty(M->VDM_TIPMID)
	cQuery += "VDM.VDM_TIPMID='"+M->VDM_TIPMID+"' AND "
EndIf
If !Empty(cCodMar)
	cQuery += "VDM.VDM_CODMAR='"+cCodMar+"' AND "
EndIf
If !Empty(cModVei)
	cQuery += "VDM.VDM_MODVEI='"+cModVei+"' AND "
EndIf
If !Empty(cCorVei)
	cQuery += "VDM.VDM_CORVEI='"+cCorVei+"' AND "
EndIf
If !Empty(cCodBco)
	cQuery += "VDM.VDM_CODBCO='"+cCodBco+"' AND "
EndIf
If !Empty(cMotCan)
	cQuery += "VDM.VDM_MOTCAN='"+cMotCan+"' AND "
EndIf
If !Empty(M->VDM_FASFIN)
	cQuery += "VDM.VDM_FASFIN='"+M->VDM_FASFIN+"' AND "
EndIf
If !Empty(cNomBco)
	cQuery += "VDM.VDM_NOMBCO LIKE '%" + AllTrim(cNomBco) + "%' AND "
EndIf
If !Empty(cCodAge)
	cQuery += "VDM.VDM_CODAGE='"+cCodAge+"' AND "
EndIf
If !Empty(cNomGer)
	cQuery += "VDM.VDM_NOMGER LIKE '%" + AllTrim(cNomGer) + "%' AND "
EndIf
If !Empty(cNroTel)
	cQuery += "VDM.VDM_NROTEL='"+cNroTel+"' AND "
EndIf
If !Empty(cNomCid)
	cQuery += "VDM.VDM_NOMCID LIKE '%" + AllTrim(cNomCid) + "%' AND "
EndIf
If !Empty(M->VDM_LINCRE)
	cQuery += "VDM.VDM_LINCRE='"+M->VDM_LINCRE+"' AND "
EndIf
If lVDM_OPCFAB .and. !Empty(cOpcFab)
	cQuery += "VDM.VDM_OPCFAB='"+cOpcFab+"' AND "
EndIf
cQuery += "VDM.D_E_L_E_T_=' '"
If FM_SQL(cQuery) > 0
	lRet := .t.
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VCM680CHANGE³ Autor ³ Andre Luis Almeida       ³ Data ³ 14/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Change no aCols                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680CHANGE()
cFilCodMar := M->VDM_CODMAR
If Empty(M->VDM_CODFAS)
	oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESFAS")] := M->VDM_DESFAS := ""
EndIf
If Empty(M->VDM_TIPMID)
	oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESMID")] := M->VDM_DESMID := ""
EndIf
oAuxGetDados:oBrowse:Refresh()
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VM680MDVE   ³ Autor ³ Thiago			         ³ Data ³ 06/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Descricao do modelo do veiculo.                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM680MDVE()  
VV2->(dbSetOrder(1))
VV2->(dbSeek(xFilial("VV2")+M->VDM_CODMAR+M->VDM_MODVEI))
M->VDM_DESMOD := VV2->VV2_DESMOD
oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESMOD")] := VV2->VV2_DESMOD
oAuxGetDados:oBrowse:Refresh()
Return(.t.)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VM680COR    ³ Autor ³ Thiago			         ³ Data ³ 06/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Descricao da cor do veiculo.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM680COR()  
VVC->(dbSetOrder(1))
VVC->(dbSeek(xFilial("VVC")+M->VDM_CODMAR+M->VDM_CORVEI))
M->VDM_DESCOR := VVC->VVC_DESCRI
oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESCOR")] := VVC->VVC_DESCRI
oAuxGetDados:oBrowse:Refresh()
Return(.t.)	
                 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VM680VEND   ³ Autor ³ Thiago			         ³ Data ³ 06/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Nome do vendedor. 			                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM680VEND()
Local lRet := .t.
VAI->(DbSetOrder(4))
VAI->(DbSeek(xFilial("VAI")+__cUserID))
If !Empty(M->VDM_CODVEN)
	SA3->(dbSetOrder(1))
	SA3->(dbSeek(xFilial("SA3")+M->VDM_CODVEN))
	If VAI->VAI_VABAON == "0" .or. ( VAI->VAI_VABAON == "1" .and. M->VDM_CODVEN <> VAI->VAI_CODVEN ) // 0=Oportunidade nao permitida ou 1=Somente do Vendedor
		oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
		MsgStop(STR0054,STR0029) // Usuario sem permissao! / Atencao
		lRet := .f.
	Else
		oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_NOMVEN")] := M->VDM_NOMVEN := SA3->A3_NOME
	EndIf
Else
	oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_NOMVEN")] := M->VDM_NOMVEN := ""
	oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
EndIf
oAuxGetDados:oBrowse:Refresh()
Return(lRet)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VM680FASE   ³ Autor ³ Thiago			         ³ Data ³ 06/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Descricao da fase. 			                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM680FASE()                                        	
VDK->(dbSetOrder(1))
VDK->(dbSeek(xFilial("VDK")+M->VDM_CODFAS))
oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESFAS")] := M->VDM_DESFAS := VDK->VDK_DESFAS
If VDK->VDK_FIMFAS <> "1" // Nao eh Fase Final - Nao pode abrir Atendimento automticamente
	oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
EndIf
oAuxGetDados:oBrowse:Refresh()
Return(.t.)	
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³VM680MID    ³ Autor ³ Thiago		             ³ Data ³ 06/12/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Descricao da midia. 			                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VM680MID()
VX5->(dbSetOrder(1))
VX5->(dbSeek(xFilial("VX5")+"027"+M->VDM_TIPMID))
M->VDM_DESMID := VX5->VX5_DESCRI
oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESMID")] := VX5->VX5_DESCRI
oAuxGetDados:oBrowse:Refresh()
Return(.t.)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680WHEN ³ Autor ³ Andre Luis Almeida       ³ Data ³ 30/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ WHEN dos campos (VDM)		                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680WHEN(nTp)
Local lRet        := .f.
Local cMV_MIL0040 := GetNewPar("MV_MIL0040","") // Fases finais de Financiamento que nao podem sofrer mais alteracoes
If nTp == 1
	VAI->(DbSetOrder(4))
	VAI->(DbSeek(xFilial("VAI")+__cUserID))
	If VAI->VAI_VABAON == "2" .or. ( VAI->VAI_VABAON == "1" .and. M->VDM_CODVEN == VAI->VAI_CODVEN ) // 2=Qualquer vendedor ou 1=Somente do Vendedor
		VDK->(DbSetOrder(1))
		If VDK->(DbSeek(xFilial("VDK")+M->VDM_CODFAS))
			///////////////////////////////////////////////////////////////////
			// Fase Final - Pode Mudar para abrir Atendimento automticamente //
			///////////////////////////////////////////////////////////////////
			If VDK->VDK_FIMFAS == "1" .and. Empty(M->VDM_NUMATE)
				lRet := .t.
			EndIf
		EndIf
	EndIf
ElseIf nTp == 2
	lRet := .t.
	If !Empty(M->VDM_CODINT)
		VDM->(DbSetOrder(2))
		If VDM->(DbSeek(xFilial("VDM")+M->VDM_CODINT))
			If !Empty(VDM->VDM_FASFIN) .and. Alltrim(VDM->VDM_FASFIN) $ cMV_MIL0040
				lRet := .f.
			EndIf
		EndIf
		VDM->(DbSetOrder(1))
	EndIf	
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680VLD  ³ Autor ³ Andre Luis Almeida       ³ Data ³ 25/08/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ VALID dos campos (VDM)		                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680VLD()
Local lVDK_ATIVO  := ( VDK->(FieldPos("VDK_ATIVO")) > 0 )
Local lVDK_SEQUEN := ( VDK->(FieldPos("VDK_SEQUEN")) > 0 )
Local lRet        := .t.
Local cVDK_SEQUEN := ""
If !Empty(M->VDM_CODINT)
	VDM->(DbSetOrder(2))
	If VDM->(DbSeek(xFilial("VDM")+M->VDM_CODINT))
		If !Empty(VDM->VDM_CODFAS)
			VDK->(DbSetOrder(1))
			If VDK->(DbSeek(xFilial("VDK")+VDM->VDM_CODFAS)) .and. VDK->VDK_FIMFAS == "1" // Fase Final
				lRet := .f.
				If !Empty(M->VDM_CODFAS)
					VDK->(DbSetOrder(1))
					If VDK->(DbSeek(xFilial("VDK")+M->VDM_CODFAS)) .and. VDK->VDK_FIMFAS == "1" // Somente retornar .T. se a fase digitada for final tambem
						lRet := .t.
					EndIf
				EndIf
				If !lRet
					MsgStop(STR0042,STR0029) // Impossivel alterar a Fase do interesse. A Fase digitada não é uma Fase Final! / Atencao
				EndIf
			EndIf
			If lVDK_SEQUEN .and. lRet
				VDK->(DbSetOrder(1))
				If VDK->(DbSeek(xFilial("VDK")+VDM->VDM_CODFAS)) .and. !Empty(VDK->VDK_SEQUEN)
					lRet := .f.
					cVDK_SEQUEN := VDK->VDK_SEQUEN
					VDK->(DbSetOrder(1))
					If VDK->(DbSeek(xFilial("VDK")+M->VDM_CODFAS)) .and. VDK->VDK_SEQUEN >= cVDK_SEQUEN // Somente SEQUENCIA maior ou igual a SEQUENCIA da Fase anterior
						lRet := .t.
					EndIf
					If !lRet
						MsgStop(STR0053,STR0029) // Impossivel alterar a Fase do interesse. Verifique a sequencia da Fase! / Atencao
					EndIf
				EndIf
			EndIf
		EndIf
		If lRet .and. !Empty(M->VDM_CODFAS)
			VDK->(DbSetOrder(1))
			If VDK->(DbSeek(xFilial("VDK")+M->VDM_CODFAS))
				If VDK->VDK_FIMFAS <> "1" // Caso nao seja Fase Final, limpar para abrir Atendimento
					oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
				EndIf
			EndIf
		EndIf
	EndIf
	VDM->(DbSetOrder(1))
Else
	If !Empty(M->VDM_CODFAS)
		VDK->(DbSetOrder(1))
		If VDK->(DbSeek(xFilial("VDK")+M->VDM_CODFAS))
			If VDK->VDK_FIMFAS <> "1" // Caso nao seja Fase Final, limpar para abrir Atendimento
				oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
			EndIf
		EndIf
	EndIf
EndIf
If lRet .and. ReadVar() == "M->VDM_CODFAS"
	VDK->(DbSetOrder(1))
	If VDK->(DbSeek(xFilial("VDK")+M->VDM_CODFAS))
		If !lVDK_ATIVO .or. VDK->VDK_ATIVO <> "0"
			oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_DESFAS")] := M->VDM_DESFAS := VDK->VDK_DESFAS
		Else
			MsgStop(STR0050,STR0029) // Fase do Interesse não esta ativa. Impossível continuar! / Atencao
			lRet := .f.
		EndIf
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680VATE ³ Autor ³ Andre Luis Almeida       ³ Data ³ 01/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza Atendimento (VV9)	                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680VATE()
If !Empty(M->VDM_NUMATE)
	DbSelectArea("VV9")
	DbSetOrder(1)
	If DbSeek(M->VDM_FILATE+M->VDM_NUMATE)
		VEIXX002(NIL,NIL,NIL,2,) // Visualizar
	EndIf
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VCM680TPA  ³ Autor ³ Andre Luis Almeida       ³ Data ³ 10/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o Tipo de Atendimento                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCM680TPA(cTpAtend)
Local lRet := .t.
Local ni   := 0
If !Empty(cTpAtend) .and. cTpAtend <> "0"
	For ni := 1 to len(oAuxGetDados:aCols)
		If oAuxGetDados:nAt <> ni
			If oAuxGetDados:aCols[ni,FG_POSVAR("VDM_ABRATE")] == "1" .and. cTpAtend == "2"
				MsgStop(STR0043,STR0029) // Impossivel abrir Atendimento e Faturamento Direto ao mesmo tempo! / Atencao
				lRet := .f.
				Exit
			ElseIf oAuxGetDados:aCols[ni,FG_POSVAR("VDM_ABRATE")] == "2" .and. cTpAtend == "1"
				MsgStop(STR0043,STR0029) // Impossivel abrir Atendimento e Faturamento Direto ao mesmo tempo! / Atencao
				lRet := .f.
				Exit
			EndIf
		EndIf
	Next
EndIf
If !lRet
	oAuxGetDados:aCols[oAuxGetDados:nAt,FG_POSVAR("VDM_ABRATE")] := M->VDM_ABRATE := "0" // 0=Nao
EndIf
Return(lRet)

//Carrega aCols com os Interesses de determinada Oportunidade
Static Function OM680Acols(nOpcFunc)

Local nVDMFILATE := FG_POSVAR("VDM_FILATE")
Local nVDMNUMATE := FG_POSVAR("VDM_NUMATE")
Local nVDMITETRA := FG_POSVAR("VDM_ITETRA")
Local nVDMSTAATE := FG_POSVAR("VDM_STAATE")
Local nVDMCODMAR := FG_POSVAR("VDM_CODMAR")
Local nVDMMODVEI := FG_POSVAR("VDM_MODVEI")
Local nVDMCORVEI := FG_POSVAR("VDM_CORVEI")
Local nVDMMOTCAN := FG_POSVAR("VDM_MOTCAN")
Local cTipFat    := ""
Local _ni        := 0
Default nOpcFunc := 2

dbSelectArea("VDM")
dbSetOrder(1)
dbSeek(xFilial("VDM") + M->VDL_CODOPO)

While !eof() .And. VDM->VDM_FILIAL == xFilial("VDM") .And. VDM->VDM_CODOPO == M->VDL_CODOPO
	// Permissão para Visualização (Vazio ou 2 = TODOS / 1 e do próprio Vendedor)
	If Empty(VDM->VDM_CODVEN) .Or. VAI->VAI_VABAON == "2" .Or. (VAI->VAI_VABAON == "1" .And. VDM->VDM_CODVEN == VAI->VAI_CODVEN)
		AADD(aCols, Array(nUsado + 1))

		For _ni := 1 to nUsado
			&& verifica se e a coluna de controle do walk-thru
			If IsHeadRec(aHeader[_ni,2])
				aCols[Len(aCols),_ni] := VDM->(RecNo())
			ElseIf IsHeadAlias(aHeader[_ni,2])
				aCols[Len(aCols),_ni] := "VDM"
			Else
				aCols[Len(aCols),_ni] := IIf(aHeader[_ni,10] # "V", FieldGet(FieldPos(aHeader[_ni,2])), CriaVar(aHeader[_ni,2]))
			EndIf
		Next

		aCols[Len(aCols),nUsado + 1] := .F.
		If !Empty(aCols[Len(aCols),nVDMMOTCAN])
			aCols[Len(aCols),nUsado + 1] := .T.
		EndIf

		If !Empty(aCols[Len(aCols),nVDMNUMATE])
			VV9->(DbSetOrder(1))
			If VV9->(DbSeek(aCols[Len(aCols),nVDMFILATE] + aCols[Len(aCols),nVDMNUMATE]))
				cTipFat := FM_SQL("SELECT VV0_TIPFAT FROM " + RetSqlName("VV0") + " WHERE VV0_FILIAL = '" + VV9->VV9_FILIAL +;
					"' AND VV0_NUMTRA = '" + VV9->VV9_NUMATE + "' AND D_E_L_E_T_=' '")
				If cTipFat <> "2"
					cTipFat := "1"
				EndIf
				aCols[Len(aCols),nVDMSTAATE] := M->VDM_STAATE := Alltrim(X3CBOXDESC("VDM_ABRATE",cTipFat))+" - "+Alltrim(X3CBOXDESC("VV9_STATUS",VV9->VV9_STATUS))
				If !(strzero(nOpcFunc,1) $ "125") .and. nVDMITETRA > 0
					If FM_SQL("SELECT R_E_C_N_O_ FROM "+RetSqlName("VVA")+" WHERE VVA_FILIAL='"+VV9->VV9_FILIAL+"' AND VVA_NUMTRA='"+VV9->VV9_NUMATE+"' AND VVA_ITETRA='"+aCols[Len(aCols),nVDMITETRA]+"' AND D_E_L_E_T_<>' '") > 0 // Verifica VVA deletado
						VV2->(dbSetOrder(1))
						VV2->(dbSeek(xFilial("VV2") + aCols[Len(aCols),nVDMCODMAR] + aCols[Len(aCols),nVDMMODVEI]))

						VVC->(dbSetOrder(1))
						VVC->(dbSeek(xFilial("VVC") + aCols[Len(aCols),nVDMCODMAR] + aCols[Len(aCols),nVDMCORVEI]))

						aAdd(aLimpaVDM, {VDM->(RecNo()),                                                ;
										len(aCols),                                                     ;
										aCols[Len(aCols),nVDMCODMAR],                                   ;
										Alltrim(aCols[Len(aCols),nVDMMODVEI]) + " - " + VV2->VV2_DESMOD,;
										Alltrim(aCols[Len(aCols),nVDMCORVEI]) + " - " + VVC->VVC_DESCRI,;
										VV9->VV9_FILIAL,                                                ;
										VV9->VV9_NUMATE,                                                ;
										aCols[Len(aCols),nVDMITETRA],                                   ;
										aCols[Len(aCols),nVDMSTAATE]})
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	dbSkip()
EndDo

	nLenaCols := Len(aCols)
Return